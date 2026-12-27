# =============================================================================
# Native Julia DSL: `@datatype`, `@define` and `native_function!`.
#
# A declaration is validated completely (syntax, names, types, coverage,
# termination) before the HOL theory is extended, and Julia bindings are only
# installed after the logical definition succeeded.  The installed methods are
# compiled from the validated equation tree; they never construct terms or call
# the prover.
# =============================================================================

export @datatype, @define, declare_datatype!, declare_function!, definition,
    native_function!

_bad(message) = throw(ArgumentError(message))

# -----------------------------------------------------------------------------
# DSL types
# -----------------------------------------------------------------------------

# head: :bool :num :int :list :prod :fun :data :var :meta
mutable struct _Ty
    head::Symbol
    args::Vector{_Ty}
    name::String                  # type variable name
    info::Any                     # `_DatatypeInfo` of a :data type
    link::Union{Nothing,_Ty}      # solution of a :meta
    numeric::Bool                 # :meta restricted to num/int
end

_Ty(head::Symbol, args::Vector{_Ty}=_Ty[]; name="", info=nothing,
    numeric=false) = _Ty(head, args, name, info, nothing, numeric)

_meta(; numeric=false) = _Ty(:meta; numeric)
_listty(elem) = _Ty(:list, _Ty[elem])

mutable struct _DatatypeInfo
    name::Symbol
    type::Any                     # Julia abstract type
    params::Vector{String}
    holorder::Vector{Int}         # HOL type argument i is Julia parameter holorder[i]
    ctors::Vector{Any}
    nested::Bool                  # recursion through another type operator
    induction::Any
    recursion::Any
end

struct _CtorInfo
    name::Symbol
    type::Any                     # Julia struct
    datatype::_DatatypeInfo
    fieldtys::Vector{_Ty}
end

struct _FunInfo
    holname::String
    fn::Any
    worker::Any                   # takes already validated values
    argtys::Vector{_Ty}
    retty::_Ty
    equations::Theorem
end

const _DATATYPES = Dict{String,_DatatypeInfo}()
const _DATATYPES_BY_TYPE = IdDict{Any,_DatatypeInfo}()
const _CTORS_BY_HOL = Dict{String,_CtorInfo}()
const _CTORS_BY_TYPE = IdDict{Any,_CtorInfo}()
const _FUNCTIONS = IdDict{Any,_FunInfo}()
const _FUNCTIONS_BY_HOL = Dict{String,_FunInfo}()
# (module, name) => (declaration key, bound object, declaration result)
const _DECLARED = Dict{Tuple{Module,Symbol},Tuple{Any,Any,Any}}()

function _resolve(t::_Ty)
    link = t.link
    link === nothing && return t
    # Return the local root: rereading the field would widen it to `Nothing`.
    root = _resolve(link)
    t.link = root
    return root
end

function _tystr(t::_Ty)
    t = _resolve(t)
    t.head === :meta && return t.numeric ? "number" : "?"
    t.head === :var && return t.name
    base = t.head === :data ? String(t.info.name) : String(t.head)
    return isempty(t.args) ? base : base * "{" * join(map(_tystr, t.args), ",") * "}"
end

_occurs(m::_Ty, t::_Ty) = (t = _resolve(t); t === m || any(a -> _occurs(m, a), t.args))

function _bindmeta!(m::_Ty, t::_Ty)
    _occurs(m, t) && _bad("recursive type")
    if m.numeric
        if t.head === :meta
            t.numeric = true
        elseif !(t.head === :num || t.head === :int)
            _bad("expected a number, got $(_tystr(t))")
        end
    end
    m.link = t
    return nothing
end

function _unify!(a::_Ty, b::_Ty)
    a = _resolve(a)
    b = _resolve(b)
    a === b && return nothing
    if a.head === :meta
        _bindmeta!(a, b)
    elseif b.head === :meta
        _bindmeta!(b, a)
    else
        (a.head === b.head && a.name == b.name && a.info === b.info &&
         length(a.args) == length(b.args)) ||
            _bad("type mismatch: $(_tystr(a)) and $(_tystr(b))")
        foreach(_unify!, a.args, b.args)
    end
    return nothing
end

function _subst(t::_Ty, theta::Dict{String,_Ty})
    t = _resolve(t)
    t.head === :var && return get(theta, t.name, t)
    isempty(t.args) && return t
    return _Ty(t.head, _Ty[_subst(a, theta) for a in t.args], t.name, t.info,
               nothing, false)
end

function _vars!(out::Set{String}, t::_Ty)
    t = _resolve(t)
    t.head === :var && push!(out, t.name)
    foreach(a -> _vars!(out, a), t.args)
    return out
end

_contains_head(t::_Ty, head) =
    (t = _resolve(t); t.head === head || any(a -> _contains_head(a, head), t.args))
_contains_data(t::_Ty, info) =
    (t.head === :data && t.info === info) || any(a -> _contains_data(a, info), t.args)

function _ctor_instance(c::_CtorInfo)
    args = _Ty[_meta() for _ in c.datatype.params]
    theta = Dict{String,_Ty}(zip(c.datatype.params, args))
    fields = _Ty[_subst(t, theta) for t in c.fieldtys]
    return fields, _Ty(:data, args; info=c.datatype)
end

# HOL concrete syntax of a ground type. `self` is printed bare, as required by
# `define_type`.
function _holty(t::_Ty, self=nothing)
    t = _resolve(t)
    h = t.head
    h === :var && return t.name
    h === :list && return "(" * _holty(t.args[1], self) * ")list"
    h === :prod &&
        return "((" * _holty(t.args[1], self) * ")#(" * _holty(t.args[2], self) * "))"
    h === :fun &&
        return "((" * _holty(t.args[1], self) * ")->(" * _holty(t.args[2], self) * "))"
    if h === :data
        info = t.info
        (info === self || isempty(t.args)) && return String(info.name)
        args = join((_holty(t.args[i], self) for i in info.holorder), ",")
        return "(" * args * ")" * String(info.name)
    end
    return String(h)
end

_holfun(args, ret) = join(("(" * _holty(t) * ")" for t in Iterators.flatten((args, (ret,)))), "->")

# Julia type used for values built by generated code; an unknown element type
# is `Union{}` so that the first element determines the container type.
function _jtype(t::_Ty, unknown=Union{})
    t = _resolve(t)
    h = t.head
    h === :bool && return Bool
    (h === :num || h === :int) && return BigInt
    h === :list && return Vector{_jtype(t.args[1])}
    h === :prod && return Tuple{_jtype(t.args[1], Any),_jtype(t.args[2], Any)}
    h === :data && return t.info.type
    h === :fun && return Any
    return unknown
end

# -----------------------------------------------------------------------------
# Runtime support of the generated methods
# -----------------------------------------------------------------------------

struct _NatShape end
struct _IntShape end
struct _BoolShape end
struct _AnyShape end
struct _ListShape{E}
    elem::E
end
struct _PairShape{A,B}
    a::A
    b::B
end
struct _DataShape{T} end

function _shape(t::_Ty)
    t = _resolve(t)
    h = t.head
    h === :num && return _NatShape()
    h === :int && return _IntShape()
    h === :bool && return _BoolShape()
    h === :list && return _ListShape(_shape(t.args[1]))
    h === :prod && return _PairShape(_shape(t.args[1]), _shape(t.args[2]))
    h === :data && return _DataShape{t.info.type}()
    return _AnyShape()
end

_nat(v::Integer) = v isa Bool ? _bad("Bool is not a natural number") :
    v < 0 ? throw(DomainError(v, "natural numbers are nonnegative")) : BigInt(v)
_nat(v) = _bad("expected a natural number, got $(typeof(v))")
_int(v::Integer) = v isa Bool ? _bad("Bool is not an integer") : BigInt(v)
_int(v) = _bad("expected an integer, got $(typeof(v))")
_bool(v) = v isa Bool ? v : _bad("expected a Bool, got $(typeof(v))")
_list(v) = v isa AbstractVector ? v : _bad("expected a vector, got $(typeof(v))")
_pair(v) = v isa Tuple{Any,Any} ? v : _bad("expected a pair, got $(typeof(v))")

# Normalize a value taken out of a container (lists are normalized lazily,
# element by element, on extraction).
_bind(::_NatShape, v) = _nat(v)
_bind(::_IntShape, v) = _int(v)
_bind(s::_PairShape, v) = (p = _pair(v); (_bind(s.a, p[1]), _bind(s.b, p[2])))
_bind(_, v) = v
_needs_bind(::Union{_NatShape,_IntShape}) = true
_needs_bind(s::_PairShape) = _needs_bind(s.a) || _needs_bind(s.b)
_needs_bind(_) = false

# Deep validation at the public boundary.
_check(::_NatShape, v) = _nat(v)
_check(::_IntShape, v) = _int(v)
_check(::_BoolShape, v) = _bool(v)
_check(::_AnyShape, v) = v
_check(::_DataShape{T}, v) where {T} = v isa T ? v : _bad("expected $T, got $(typeof(v))")
function _check(s::_ListShape, v)
    _list(v)
    s.elem isa _AnyShape || foreach(x -> (_check(s.elem, x); nothing), v)
    return v
end
_check(s::_PairShape, v) = (p = _pair(v); (_check(s.a, p[1]), _check(s.b, p[2])))

# Public results are vectors, not internal tail views.
_export(_, v) = v
function _export(s::_ListShape, v)
    s.elem isa Union{_ListShape,_PairShape} && return map(x -> _export(s.elem, x), v)
    return v isa Vector ? v : collect(v)
end
_export(s::_PairShape, v) = (_export(s.a, v[1]), _export(s.b, v[2]))

# Validation of constructor fields.
_field(::_NatShape, v) = _nat(v)
_field(::_IntShape, v) = _int(v)
_field(::_BoolShape, v) = _bool(v)
_field(::_AnyShape, v) = v
_field(s::_ListShape, v) =
    s.elem isa _AnyShape ? _list(v) : map(x -> _field(s.elem, x), _list(v))
_field(s::_PairShape, v) = (p = _pair(v); (_field(s.a, p[1]), _field(s.b, p[2])))

# Convert a value to another instantiation of the datatype parameters.
function _retype(v, ::Type{T}) where {T}
    v isa T && return v
    if v isa Tuple && T <: Tuple
        return ntuple(i -> _retype(v[i], fieldtype(T, i)), length(v))
    elseif v isa AbstractVector && T <: Vector
        E = eltype(T)
        return E[_retype(x, E) for x in v]
    end
    ctor = get(_CTORS_BY_TYPE, Base.typename(typeof(v)).wrapper, nothing)
    if ctor !== nothing && T isa DataType && T <: ctor.datatype.type
        C = ctor.type{T.parameters...}
        return C(ntuple(i -> _retype(getfield(v, i), fieldtype(C, i)), nfields(v))...)
    end
    return convert(T, v)
end

# Learn datatype parameters from the Julia types of constructor arguments.
function _params!(found, names, t::_Ty, T)
    T === Union{} && return nothing
    if t.head === :var
        i = findfirst(==(t.name), names)
        i === nothing ||
            (found[i] = found[i] === nothing ? T : promote_type(found[i], T))
    elseif t.head === :list && T <: AbstractVector
        _params!(found, names, t.args[1], eltype(T))
    elseif t.head === :prod && T <: Tuple && T isa DataType && length(T.parameters) == 2
        _params!(found, names, t.args[1], T.parameters[1])
        _params!(found, names, t.args[2], T.parameters[2])
    elseif t.head === :data && !isempty(t.args)
        D = T isa DataType && supertype(T) !== Any ? supertype(T) : T
        if D isa DataType && length(D.parameters) == length(t.args)
            for (a, P) in zip(t.args, D.parameters)
                _params!(found, names, a, P)
            end
        end
    end
    return nothing
end

# Construct a parametric datatype value from generated code.
function _construct(c::_CtorInfo, fallback::Tuple, args...)
    names = c.datatype.params
    found = Any[nothing for _ in names]
    for (t, v) in zip(c.fieldtys, args)
        _params!(found, names, t, typeof(v))
    end
    params = ntuple(i -> found[i] === nothing ? fallback[i] : found[i], length(names))
    C = c.type{params...}
    return C(ntuple(i -> _retype(args[i], fieldtype(C, i)), length(args))...)
end

function _data_equal(eq, a, b)
    Base.typename(typeof(a)) === Base.typename(typeof(b)) || return false
    for i in 1:nfields(a)
        eq(getfield(a, i), getfield(b, i)) || return false
    end
    return true
end

function _data_hash(a, h::UInt)
    h = hash(nameof(typeof(a)), h)
    for i in 1:nfields(a)
        h = hash(getfield(a, i), h)
    end
    return h
end

# HOL semantics of the arithmetic primitives.
_natsub(a, b) = a > b ? a - b : big(0)
_natdiv(a, b) = iszero(b) ? big(0) : div(a, b)
_natmod(a, b) = iszero(b) ? a : mod(a, b)
_intrem(a, b) = iszero(b) ? a : mod(a, abs(b))
_intdiv(a, b) = iszero(b) ? big(0) : div(a - mod(a, abs(b)), b)

_head(xs) = isempty(xs) ? throw(DomainError(xs, "first element of an empty list")) : first(xs)
_last(xs) = isempty(xs) ? throw(DomainError(xs, "last element of an empty list")) : last(xs)
_tail(xs) = view(xs, firstindex(xs)+1:lastindex(xs))
_len(xs) = BigInt(length(xs))
_append(xs, ys) = vcat(xs, ys)
function _cons(x, xs)
    out = Vector{promote_type(typeof(x), eltype(xs))}(undef, length(xs) + 1)
    out[1] = x
    copyto!(out, 2, xs, firstindex(xs), length(xs))
    return out
end

_unmatched(name) = _bad("$name: no clause matches the arguments")

# -----------------------------------------------------------------------------
# Name resolution and HOL namespace checks
# -----------------------------------------------------------------------------

_defined(mod::Module, s::Symbol) = Base.invokelatest(isdefined, mod, s)::Bool
_global(mod::Module, s::Symbol) = Base.invokelatest(getglobal, mod, s)

# Resolve a (possibly module-qualified) name without evaluating anything else.
function _lookup(mod::Module, ex)
    ex isa Symbol && return _defined(mod, ex) ? _global(mod, ex) : nothing
    ex isa GlobalRef && return _lookup(ex.mod, ex.name)
    if ex isa Expr && ex.head === :. && length(ex.args) == 2 &&
       ex.args[2] isa QuoteNode && ex.args[2].value isa Symbol
        base = _lookup(mod, ex.args[1])
        base isa Module && return _lookup(base, ex.args[2].value)
    end
    return nothing
end

_ctor_of(mod, ex) = (obj = _lookup(mod, ex); obj === nothing ? nothing : get(_CTORS_BY_TYPE, obj, nothing))
_datatype_of(mod, ex) = (obj = _lookup(mod, ex); obj === nothing ? nothing : get(_DATATYPES_BY_TYPE, obj, nothing))

function _can(f)
    try
        f()
        return true
    catch e
        e isa Port.MLException || rethrow()
        return false
    end
end

function _plist_any(pred, l)
    while l isa Port.PCons
        pred(l.head) && return true
        l = l.tail
    end
    return false
end

_hol_ident(s) = occursin(r"^(?:[A-Za-z][A-Za-z0-9_]*|_[A-Za-z0-9_]+)$", s)
_hol_special(s) =
    _port_apply("is_reserved_word", s) || _port_apply("is_prefix", s) ||
    _port_apply("parses_as_binder", s) ||
    _can(() -> _port_apply("get_infix_status", s)) ||
    _plist_any(p -> p[1] == s, Port.binding("the_interface")[])
_const_exists(s) = _can(() -> Port.get_const_type(s))
_type_exists(s) =
    _can(() -> Port.get_type_arity(s)) ||
    _plist_any(p -> p[1] == s, _port_apply("type_abbrevs", nothing))

const _RESERVED_NAMES = Set{Symbol}((:Nat, :Int, :BigInt, :Bool, :Vector, :Tuple,
    :suc, :div, :mod, :isempty, :length, :first, :last, :reverse, :vcat, :_))

function _check_julia_name(mod::Module, name::Symbol)
    Base.isidentifier(name) || _bad("$(repr(name)) is not a valid identifier")
    name in _RESERVED_NAMES && _bad("$name is reserved by the DSL")
    _defined(mod, name) && _bad("$name is already bound in module $mod")
    return nothing
end

function _check_hol_constant(name::Symbol)
    s = String(name)
    (_hol_ident(s) && !_hol_special(s)) || _bad("$name is not a valid HOL identifier")
    _const_exists(s) && _bad("HOL constant $name already exists")
    return nothing
end

function _check_hol_type(name::Symbol)
    s = String(name)
    (_hol_ident(s) && !_hol_special(s)) || _bad("$name is not a valid HOL type name")
    _type_exists(s) && _bad("HOL type $name already exists")
    return nothing
end

_strip(x) = x
_strip(e::Expr) =
    Expr(e.head, Any[_strip(a) for a in e.args if !(a isa LineNumberNode)]...)

# Result of an identical earlier declaration, `nothing` for a new name.
function _previous(mod::Module, name::Symbol, key)
    d = get(_DECLARED, (mod, name), nothing)
    d === nothing && return nothing
    (_defined(mod, name) && _global(mod, name) === d[2] &&
     typeof(d[1]) === typeof(key) && d[1] == key) && return Some(d[3])
    _bad("$name is already declared differently")
end

# -----------------------------------------------------------------------------
# Equation trees
# -----------------------------------------------------------------------------

# Patterns and expressions share one node type.
struct _Node
    op::Symbol
    args::Vector{_Node}
    ty::_Ty
    data::Any   # variable index, literal value, `_CtorInfo` or `_FunInfo`
    _Node(op::Symbol, args::Vector{_Node}, ty::_Ty, data) = new(op, args, ty, data)
end

_Node(op::Symbol, ty::_Ty, args::_Node...; data=nothing) =
    _Node(op, _Node[args...], ty, data)

struct _Clause
    pats::Vector{_Node}
    rhs::_Node
    vars::Vector{Tuple{Symbol,_Ty}}
end

# -----------------------------------------------------------------------------
# Parsing restricted Julia syntax
# -----------------------------------------------------------------------------

struct _Context
    mod::Module
    name::Symbol
    argtys::Vector{_Ty}
    retty::_Ty
    tyvars::Dict{String,_Ty}
end

mutable struct _Scope
    vars::Vector{Tuple{Symbol,_Ty}}
    index::Dict{Symbol,Int}
end

_unblock(ex) =
    ex isa Expr && ex.head === :block && length(ex.args) == 1 ? _unblock(ex.args[1]) : ex

function _literal(ex)
    ex isa Bool && return nothing
    ex isa Integer && return BigInt(ex)
    if ex isa Expr && ex.head === :macrocall
        f = ex.args[1]
        name = f isa GlobalRef ? f.name : f
        if name in (Symbol("@int128_str"), Symbol("@uint128_str"), Symbol("@big_str")) &&
           ex.args[end] isa AbstractString
            return tryparse(BigInt, ex.args[end])
        end
    end
    return nothing
end

function _annotation(ctx::_Context, ex)
    ex === :Nat && return _Ty(:num)
    (ex === :Int || ex === :BigInt) && return _Ty(:int)
    ex === :Bool && return _Ty(:bool)
    ex isa Symbol && haskey(ctx.tyvars, String(ex)) && return ctx.tyvars[String(ex)]
    curly = ex isa Expr && ex.head === :curly
    base = curly ? ex.args[1] : ex
    params = curly ? ex.args[2:end] : Any[]
    if base === :Vector
        length(params) == 1 || _bad("expected Vector{T}")
        return _listty(_annotation(ctx, params[1]))
    elseif base === :Tuple
        length(params) == 2 || _bad("only pairs Tuple{A,B} are supported")
        return _Ty(:prod, _Ty[_annotation(ctx, p) for p in params])
    end
    info = _datatype_of(ctx.mod, base)
    if info !== nothing
        curly && length(params) != length(info.params) &&
            _bad("$(info.name) expects $(length(info.params)) type parameters")
        args = curly ? _Ty[_annotation(ctx, p) for p in params] :
            _Ty[_meta() for _ in info.params]
        return _Ty(:data, args; info)
    end
    # Single capital letters (optionally numbered) denote type variables.
    if ex isa Symbol && occursin(r"^[A-Z][0-9_]*$", String(ex))
        return _type_variable!(ctx.tyvars, String(ex))
    end
    _bad("unsupported type annotation $ex")
end

function _type_variable!(tyvars, s)
    return get!(tyvars, s) do
        (_hol_ident(s) && !_hol_special(s) && !_type_exists(s)) ||
            _bad("$s is not a valid type variable")
        _Ty(:var; name=s)
    end
end

function _newvar!(scope::_Scope, name::Symbol, ty::_Ty)
    push!(scope.vars, (name, ty))
    i = length(scope.vars)
    name === :_ || (scope.index[name] = i)
    return _Node(:var, ty; data=i)
end

function _cons_chain(items::Vector{_Node}, tail::_Node)
    node = tail
    for item in Iterators.reverse(items)
        node = _Node(:cons, tail.ty, item, node)
    end
    return node
end

function _pattern(ctx::_Context, scope::_Scope, ex, ty::_Ty)
    ex = _unblock(ex)
    if ex isa Symbol
        ex === :_ && return _newvar!(scope, ex, ty)
        _ctor_of(ctx.mod, ex) === nothing || _bad("write the constructor pattern as $ex()")
        (ex === ctx.name || haskey(scope.index, ex)) &&
            _bad("pattern variable $ex is not linear or shadows the function")
        ex === :nothing && _bad("unsupported pattern nothing")
        return _newvar!(scope, ex, ty)
    elseif ex isa Bool
        _unify!(ty, _Ty(:bool))
        return _Node(ex ? :tt : :ff, ty)
    end
    lit = _literal(ex)
    if lit !== nothing
        iszero(lit) || _bad("only 0 and suc(n) are numeric patterns, got $lit")
        _unify!(ty, _Ty(:num))
        return _Node(:zero, ty)
    end
    ex isa Expr || _bad("unsupported pattern $(repr(ex))")
    if ex.head === :(::) && length(ex.args) == 2
        _unify!(ty, _annotation(ctx, ex.args[2]))
        return _pattern(ctx, scope, ex.args[1], ty)
    elseif ex.head === :vect || (ex.head === :vcat && !isempty(ex.args))
        elem = _meta()
        _unify!(ty, _listty(elem))
        heads = ex.head === :vect ? ex.args : ex.args[1:end-1]
        items = _Node[_pattern(ctx, scope, a, elem) for a in heads]
        tail = ex.head === :vect ? _Node(:nil, ty) : _pattern(ctx, scope, ex.args[end], ty)
        return _cons_chain(items, tail)
    elseif ex.head === :tuple && length(ex.args) == 2
        a, b = _meta(), _meta()
        _unify!(ty, _Ty(:prod, _Ty[a, b]))
        return _Node(:pair, ty, _pattern(ctx, scope, ex.args[1], a),
                     _pattern(ctx, scope, ex.args[2], b))
    elseif ex.head === :call
        f = ex.args[1]
        if f === :suc && length(ex.args) == 2
            _unify!(ty, _Ty(:num))
            return _Node(:suc, ty, _pattern(ctx, scope, ex.args[2], _Ty(:num)))
        end
        c = _ctor_of(ctx.mod, f)
        if c !== nothing
            fields, dty = _ctor_instance(c)
            length(ex.args) - 1 == length(fields) ||
                _bad("constructor $(c.name) expects $(length(fields)) fields")
            _unify!(ty, dty)
            args = _Node[_pattern(ctx, scope, a, t) for (a, t) in zip(ex.args[2:end], fields)]
            return _Node(:ctor, args, ty, c)
        end
    end
    _bad("unsupported pattern $ex")
end

const _COMPARISONS = Dict{Symbol,Symbol}(:< => :lt, :<= => :le, :≤ => :le,
    :> => :gt, :>= => :ge, :≥ => :ge)
const _PRIMITIVES = Set{Symbol}((:+, :-, :*, :^, :div, :÷, :mod, :(==), :!=, :≠,
    :<, :<=, :≤, :>, :>=, :≥, :!, :isempty, :length, :first, :last, :reverse,
    :vcat, :suc))

# A primitive name means the DSL operation only if the caller did not rebind it.
_is_primitive(mod::Module, f::Symbol) =
    f in _PRIMITIVES &&
    (!_defined(mod, f) || (isdefined(Base, f) && _global(mod, f) === getfield(Base, f)))

function _typed(ctx, scope, ex, ty::_Ty)
    node = _expr(ctx, scope, ex)
    _unify!(node.ty, ty)
    return node
end

function _expr(ctx::_Context, scope::_Scope, ex)::_Node
    ex = _unblock(ex)
    if ex isa Symbol
        i = get(scope.index, ex, 0)
        i == 0 && _bad("unbound variable $ex (constructors and functions must be called)")
        return _Node(:var, scope.vars[i][2]; data=i)
    elseif ex isa Bool
        return _Node(:bool, _Ty(:bool); data=ex)
    end
    lit = _literal(ex)
    lit === nothing || return _Node(:lit, lit < 0 ? _Ty(:int) : _meta(numeric=true); data=lit)
    ex isa Expr || _bad("unsupported expression $(repr(ex))")
    head, args = ex.head, ex.args
    if head === :tuple && length(args) == 2
        a, b = _expr(ctx, scope, args[1]), _expr(ctx, scope, args[2])
        return _Node(:pair, _Ty(:prod, _Ty[a.ty, b.ty]), a, b)
    elseif head === :vect || (head === :vcat && !isempty(args))
        elem = _meta()
        ty = _listty(elem)
        heads = head === :vect ? args : args[1:end-1]
        items = _Node[_typed(ctx, scope, a, elem) for a in heads]
        tail = head === :vect ? _Node(:nil, ty) : _typed(ctx, scope, args[end], ty)
        return _cons_chain(items, tail)
    elseif (head === :&& || head === :||) && length(args) == 2
        a = _typed(ctx, scope, args[1], _Ty(:bool))
        b = _typed(ctx, scope, args[2], _Ty(:bool))
        return _Node(head === :&& ? :and : :or, _Ty(:bool), a, b)
    elseif (head === :if || head === :elseif) && length(args) == 3
        c = _typed(ctx, scope, args[1], _Ty(:bool))
        a = _expr(ctx, scope, args[2])
        b = _typed(ctx, scope, args[3], a.ty)
        return _Node(:if, a.ty, c, a, b)
    elseif head === :comparison && isodd(length(args)) && length(args) >= 3
        parts = [_expr(ctx, scope, Expr(:call, args[i+1], args[i], args[i+2]))
                 for i in 1:2:length(args)-2]
        return foldr((a, b) -> _Node(:and, _Ty(:bool), a, b), parts)
    elseif head === :call && !isempty(args)
        return _call(ctx, scope, args[1], args[2:end])
    end
    _bad("unsupported expression $ex")
end

function _call(ctx::_Context, scope::_Scope, f, args)::_Node
    any(a -> a isa Expr && a.head in (:kw, :parameters, :...), args) &&
        _bad("keyword and splat arguments are not supported")
    arity(n) = length(args) == n || _bad("wrong number of arguments to $f")
    if f isa Symbol
        if f === ctx.name
            arity(length(ctx.argtys))
            nodes = _Node[_typed(ctx, scope, a, t) for (a, t) in zip(args, ctx.argtys)]
            return _Node(:rec, nodes, ctx.retty, nothing)
        end
        haskey(scope.index, f) && _bad("higher-order application of $f is not supported")
        _is_primitive(ctx.mod, f) && return _primitive(ctx, scope, f, args)
    end
    explicit = f isa Expr && f.head === :curly
    base = explicit ? f.args[1] : f
    c = _ctor_of(ctx.mod, base)
    if c !== nothing
        fields, dty = _ctor_instance(c)
        arity(length(fields))
        if explicit
            length(f.args) - 1 == length(dty.args) || _bad("wrong type parameters in $f")
            foreach((a, p) -> _unify!(a, _annotation(ctx, p)), dty.args, f.args[2:end])
        end
        nodes = _Node[_typed(ctx, scope, a, t) for (a, t) in zip(args, fields)]
        return _Node(:ctor, nodes, dty, c)
    end
    obj = explicit ? nothing : _lookup(ctx.mod, f)
    info = obj === nothing ? nothing : get(_FUNCTIONS, obj, nothing)
    info === nothing && _bad("$f is not a DSL operation, constructor or defined function")
    arity(length(info.argtys))
    names = Set{String}()
    foreach(t -> _vars!(names, t), info.argtys)
    _vars!(names, info.retty)
    theta = Dict{String,_Ty}(n => _meta() for n in names)
    nodes = _Node[_typed(ctx, scope, a, _subst(t, theta)) for (a, t) in zip(args, info.argtys)]
    return _Node(:call, nodes, _subst(info.retty, theta), info)
end

function _primitive(ctx::_Context, scope::_Scope, f::Symbol, args)::_Node
    arity(n) = length(args) == n || _bad("wrong number of arguments to $f")
    operand(i, ty) = _typed(ctx, scope, args[i], ty)
    if f === :- && length(args) == 1
        lit = _literal(_unblock(args[1]))
        lit === nothing || return _Node(:lit, _Ty(:int); data=-lit)
        return _Node(:neg, _Ty(:int), operand(1, _Ty(:int)))
    elseif f === :+ || f === :*
        length(args) >= 2 || _bad("wrong number of arguments to $f")
        # Captured by closures: single-assignment names avoid boxing.
        numty = _meta(numeric=true)
        fold_op = f === :+ ? :add : :mul
        return foldl((a, b) -> _Node(fold_op, numty, a, b),
                     _Node[operand(i, numty) for i in eachindex(args)])
    elseif f === :- || f === :div || f === :÷ || f === :mod
        arity(2)
        ty = _meta(numeric=true)
        op = f === :- ? :sub : f === :mod ? :mod : :div
        return _Node(op, ty, operand(1, ty), operand(2, ty))
    elseif f === :^
        arity(2)
        ty = _meta(numeric=true)
        return _Node(:pow, ty, operand(1, ty), operand(2, _Ty(:num)))
    elseif haskey(_COMPARISONS, f)
        arity(2)
        ty = _meta(numeric=true)
        return _Node(_COMPARISONS[f], _Ty(:bool), operand(1, ty), operand(2, ty))
    elseif f === :(==) || f === :!= || f === :≠
        arity(2)
        a = _expr(ctx, scope, args[1])
        return _Node(f === :(==) ? :eq : :ne, _Ty(:bool), a, operand(2, a.ty))
    elseif f === :!
        arity(1)
        return _Node(:not, _Ty(:bool), operand(1, _Ty(:bool)))
    elseif f === :suc
        arity(1)
        return _Node(:suc, _Ty(:num), operand(1, _Ty(:num)))
    elseif f === :vcat
        length(args) >= 2 || _bad("vcat expects at least two lists")
        listty = _listty(_meta())
        return foldr((a, b) -> _Node(:append, listty, a, b),
                     _Node[operand(i, listty) for i in eachindex(args)])
    end
    arity(1)
    elem = _meta()
    list = operand(1, _listty(elem))
    f === :isempty && return _Node(:isempty, _Ty(:bool), list)
    f === :length && return _Node(:length, _Ty(:num), list)
    f === :first && return _Node(:first, elem, list)
    f === :last && return _Node(:last, elem, list)
    return _Node(:reverse, list.ty, list)
end

function _parse_equation(ex)
    (ex isa Expr && (ex.head === :(=) || ex.head === :function) && length(ex.args) == 2) ||
        _bad("expected an equation `f(patterns) = expression`")
    sig, body = ex.args
    tyvars = Symbol[]
    while sig isa Expr && sig.head === :where
        for v in sig.args[2:end]
            v isa Symbol || _bad("unsupported type variable $v")
            push!(tyvars, v)
        end
        sig = sig.args[1]
    end
    ret = nothing
    if sig isa Expr && sig.head === :(::) && length(sig.args) == 2
        sig, ret = sig.args
    end
    (sig isa Expr && sig.head === :call && sig.args[1] isa Symbol) ||
        _bad("unsupported function signature $sig")
    args = sig.args[2:end]
    any(a -> a isa Expr && a.head in (:parameters, :kw, :..., :(=)), args) &&
        _bad("keyword, default and vararg arguments are not supported")
    body = _unblock(body)
    if body isa Expr && body.head === :return && length(body.args) == 1
        body = body.args[1]
    end
    return (name=sig.args[1]::Symbol, args=args, body=body, ret=ret, tyvars=tyvars)
end

function _ground!(t::_Ty, fresh)
    r = _resolve(t)
    if r.head === :meta
        r.link = r.numeric ? _Ty(:num) : _Ty(:var; name=fresh())
    else
        foreach(a -> _ground!(a, fresh), r.args)
    end
    return nothing
end

function _each_node(f, node::_Node)
    f(node)
    foreach(a -> _each_node(f, a), node.args)
    return nothing
end

function _parse_clauses(mod::Module, name::Symbol, equations)
    arity = length(equations[1].args)
    all(e -> e.name === name && length(e.args) == arity, equations) ||
        _bad("all equations must define $name with the same number of arguments")
    ctx = _Context(mod, name, _Ty[_meta() for _ in 1:arity], _meta(), Dict{String,_Ty}())
    for e in equations, v in e.tyvars
        _type_variable!(ctx.tyvars, String(v))
    end
    clauses = map(equations) do e
        scope = _Scope(Tuple{Symbol,_Ty}[], Dict{Symbol,Int}())
        pats = _Node[_pattern(ctx, scope, a, t) for (a, t) in zip(e.args, ctx.argtys)]
        e.ret === nothing || _unify!(ctx.retty, _annotation(ctx, e.ret))
        rhs = _typed(ctx, scope, e.body, ctx.retty)
        _Clause(pats, rhs, scope.vars)
    end

    counter = Ref(0)
    function fresh()
        while true
            counter[] += 1
            s = "Z$(counter[])"
            haskey(ctx.tyvars, s) || _type_exists(s) || return s
        end
    end
    each_type(f) = begin
        foreach(f, ctx.argtys)
        f(ctx.retty)
        for cl in clauses
            foreach(v -> f(v[2]), cl.vars)
            foreach(p -> _each_node(n -> f(n.ty), p), cl.pats)
            _each_node(n -> f(n.ty), cl.rhs)
        end
    end
    each_type(t -> _ground!(t, fresh))

    visible = Set{String}()
    foreach(t -> _vars!(visible, t), ctx.argtys)
    _vars!(visible, ctx.retty)
    used = Set{String}()
    each_type(t -> _vars!(used, t))
    issubset(used, visible) ||
        _bad("$name: ambiguous type; annotate the expressions whose type is not determined by $name's type")
    for cl in clauses
        _each_node(cl.rhs) do n
            (n.op === :eq || n.op === :ne) && _contains_head(n.args[1].ty, :fun) &&
                _bad("equality of functions is not executable")
        end
    end
    return clauses, ctx.argtys, ctx.retty
end

# -----------------------------------------------------------------------------
# Coverage and termination
# -----------------------------------------------------------------------------

function _family(ty::_Ty)
    ty = _resolve(ty)
    h = ty.head
    none = _Ty[]
    h === :bool && return [(:tt, nothing, none), (:ff, nothing, none)]
    h === :num && return [(:zero, nothing, none), (:suc, nothing, _Ty[ty])]
    h === :list && return [(:nil, nothing, none), (:cons, nothing, _Ty[ty.args[1], ty])]
    h === :prod && return [(:pair, nothing, ty.args)]
    if h === :data
        theta = Dict{String,_Ty}(zip(ty.info.params, ty.args))
        return [(:ctor, c, _Ty[_subst(t, theta) for t in c.fieldtys]) for c in ty.info.ctors]
    end
    _bad("cannot match patterns on $(_tystr(ty))")
end

# The pattern rows must partition all values of the column types.
function _coverage(rows::Vector{Vector{_Node}}, tys::Vector{_Ty})
    j = findfirst(j -> any(r -> r[j].op !== :var, rows), eachindex(tys))
    if j === nothing
        isempty(rows) && _bad("missing clause: the patterns are not exhaustive")
        length(rows) > 1 && _bad("overlapping clauses")
        return nothing
    end
    for (op, c, subtys) in _family(tys[j])
        sub = Vector{_Node}[]
        for r in rows
            p = r[j]
            if p.op === :var
                push!(sub, _Node[r[1:j-1]; [_Node(:var, t) for t in subtys]; r[j+1:end]])
            elseif p.op === op && p.data === c
                push!(sub, _Node[r[1:j-1]; p.args; r[j+1:end]])
            end
        end
        isempty(sub) &&
            _bad("missing clause for $(c === nothing ? op : c.name): the patterns are not exhaustive")
        _coverage(sub, _Ty[tys[1:j-1]; subtys; tys[j+1:end]])
    end
    return nothing
end

# Is expression `e` the value matched by pattern `p`?
function _same(p::_Node, e::_Node)
    p.op === :var && return e.op === :var && p.data == e.data
    p.op === :zero && return e.op === :lit && iszero(e.data)
    (p.op === :tt || p.op === :ff) &&
        return e.op === :bool && e.data == (p.op === :tt)
    return p.op === e.op && p.data === e.data && length(p.args) == length(e.args) &&
        all(i -> _same(p.args[i], e.args[i]), eachindex(p.args))
end

_strict_part(p::_Node, e::_Node) = any(s -> _same(s, e) || _strict_part(s, e), p.args)

# Argument positions on which every recursive call descends; `nothing` for a
# nonrecursive definition.
function _descent(name, clauses, arity)
    candidates = trues(arity)
    recursive = false
    for cl in clauses
        _each_node(cl.rhs) do n
            n.op === :rec || return
            recursive = true
            for k in 1:arity
                candidates[k] && (candidates[k] = _strict_part(cl.pats[k], n.args[k]))
            end
        end
    end
    recursive || return nothing
    any(candidates) ||
        _bad("$name: every recursive call must decrease a common argument to a constructor child")
    return candidates
end

function _validate_equations(name, clauses, argtys)
    _coverage(Vector{_Node}[cl.pats for cl in clauses], argtys)
    return _descent(name, clauses, length(argtys))
end

# -----------------------------------------------------------------------------
# HOL rendering and definition
# -----------------------------------------------------------------------------

struct _Render
    name::String
    ftype::String
    names::Vector{String}                  # variables of the current clause
    constants::Set{Tuple{String,String}}   # expected (constant, type)
end

_app(head, args) = isempty(args) ? head : "($head $(join(("($a)" for a in args), " ")))"

function _constant!(r::_Render, name, ty)
    push!(r.constants, (name, ty))
    return "($name:$ty)"
end

const _NUM_INFIX = Dict(:add => "+", :sub => "-", :mul => "*", :div => "DIV",
    :mod => "MOD", :pow => "EXP", :lt => "<", :le => "<=", :gt => ">", :ge => ">=")
const _INT_FUNCTIONS = Dict(:add => "int_add", :sub => "int_sub", :mul => "int_mul",
    :pow => "int_pow", :lt => "int_lt", :le => "int_le", :gt => "int_gt", :ge => "int_ge")
const _LIST_FUNCTIONS = Dict(:isempty => "NULL", :length => "LENGTH", :first => "HD",
    :last => "LAST", :reverse => "REVERSE", :append => "APPEND", :cons => "CONS")

function _int_literal(r::_Render, n::BigInt)
    abs_term = "($(_constant!(r, "int_of_num", "(num)->(int)")) $(abs(n)))"
    n < 0 || return abs_term
    return "($(_constant!(r, "int_neg", "(int)->(int)")) $abs_term)"
end

function _render(r::_Render, n::_Node)::String
    op = n.op
    ty = _resolve(n.ty)
    op === :var && return r.names[n.data]
    op === :zero && return "0"
    op === :tt && return "T"
    op === :ff && return "F"
    op === :bool && return n.data ? "T" : "F"
    op === :lit && return ty.head === :int ? _int_literal(r, n.data) : string(n.data)
    a = String[_render(r, x) for x in n.args]
    argtys = _Ty[x.ty for x in n.args]
    if haskey(_NUM_INFIX, op)
        operand = _resolve(n.args[1].ty)
        if operand.head === :num
            s = _NUM_INFIX[op]
            push!(r.constants, (s, _holfun(argtys, ty)))
            return "(($(a[1])) $s ($(a[2])))"
        elseif op === :div || op === :mod
            s = op === :div ? "div" : "rem"
            push!(r.constants, (s, _holfun(argtys, ty)))
            return "(($(a[1])) $s ($(a[2])))"
        end
        return _app(_constant!(r, _INT_FUNCTIONS[op], _holfun(argtys, ty)), a)
    end
    op === :neg && return _app(_constant!(r, "int_neg", _holfun(argtys, ty)), a)
    op === :suc && return _app(_constant!(r, "SUC", _holfun(argtys, ty)), a)
    op === :eq && return "(($(a[1])) = ($(a[2])))"
    op === :ne && return "(~(($(a[1])) = ($(a[2]))))"
    op === :not && return "(~($(a[1])))"
    op === :and && return "(($(a[1])) /\\ ($(a[2])))"
    op === :or && return "(($(a[1])) \\/ ($(a[2])))"
    op === :if && return "(if ($(a[1])) then ($(a[2])) else ($(a[3])))"
    op === :pair && return "(($(a[1])),($(a[2])))"
    op === :nil && return _constant!(r, "NIL", _holty(ty))
    haskey(_LIST_FUNCTIONS, op) &&
        return _app(_constant!(r, _LIST_FUNCTIONS[op], _holfun(argtys, ty)), a)
    op === :ctor &&
        return _app(_constant!(r, String(n.data.name), _holfun(argtys, ty)), a)
    op === :call && return _app(_constant!(r, n.data.holname, _holfun(argtys, ty)), a)
    op === :rec && return _app("($(r.name):$(r.ftype))", a)
    error("internal: cannot render $op")
end

function _variable_names(vars, fname)
    taken = Set{String}((fname,))
    return map(vars) do (name, _)
        s = String(name)
        if !_hol_ident(s) || s in taken || _hol_special(s) || _const_exists(s)
            i = 0
            while true
                i += 1
                s = "u$i"
                s in taken || _const_exists(s) || _hol_special(s) || break
            end
        end
        push!(taken, s)
        s
    end
end

const _LOGICAL_CONSTANTS = Set(("=", "/\\", "\\/", "~", "!", "COND", ",", "T",
    "F", "NUMERAL", "BIT0", "BIT1", "_0"))

function _verify_term(tm::Term, name, ftype::HolType, expected)
    fv = free_variables(tm)
    (length(fv) == 1 && fv[1].name == name && fv[1].ty == ftype) ||
        throw(HolError("define: $name was not typed as inferred"))
    stack = Term[tm]
    while !isempty(stack)
        t = pop!(stack)
        if t isa Application
            push!(stack, t.fn, t.arg)
        elseif t isa Abstraction
            push!(stack, t.body)
        elseif t isa Constant
            (t.name in _LOGICAL_CONSTANTS || (t.name, t.ty) in expected) ||
                throw(HolError("define: unexpected constant $(t.name) in $name"))
        end
    end
    return nothing
end

# The single parsed conjunction of universally quantified equations.
function _equation_term(name::String, clauses, argtys, retty)
    ftype = isempty(argtys) ? _holty(retty) : _holfun(argtys, retty)
    constants = Set{Tuple{String,String}}()
    equations = IOBuffer()
    for (i, cl) in enumerate(clauses)
        i > 1 && print(equations, " /\\ ")
        r = _Render(name, ftype, _variable_names(cl.vars, name), constants)
        lhs = _app("($name:$ftype)", String[_render(r, p) for p in cl.pats])
        if !isempty(cl.vars)
            print(equations, "(!")
            join(equations, ("($v:$(_holty(t)))" for (v, (_, t)) in zip(r.names, cl.vars)), " ")
            print(equations, ". ")
        end
        print(equations, '(', lhs, " = ", _render(r, cl.rhs), ')')
        isempty(cl.vars) || print(equations, ')')
    end
    tm = parse(Term, String(take!(equations)))
    expected = Set{Tuple{String,HolType}}((c, parse(HolType, t)) for (c, t) in constants)
    _verify_term(tm, name, parse(HolType, ftype), expected)
    return tm
end

# Recursion theorem if the clauses are exactly one constructor split.
function _recursion_theorem(clauses, argtys, candidates)
    for k in eachindex(argtys)
        candidates === nothing || candidates[k] || continue
        all(clauses) do cl
            all(eachindex(cl.pats)) do i
                p = cl.pats[i]
                i == k ? p.op !== :var && all(a -> a.op === :var, p.args) : p.op === :var
            end
        end || continue
        ty = _resolve(argtys[k])
        ty.head === :num && return Port.binding("num_RECURSION")
        ty.head === :list && return Port.binding("list_RECURSION")
        ty.head === :prod && return Port.binding("pair_RECURSION")
        ty.head === :bool && return Port.binding("bool_RECURSION")
        ty.head === :data && !ty.info.nested && return ty.info.recursion
    end
    return nothing
end

function _define_hol(name::String, clauses, argtys, retty, candidates)
    return _with_big_stack() do
        tm = _equation_term(name, clauses, argtys, retty)
        result = if candidates === nothing && length(clauses) == 1 &&
                    all(p -> p.op === :var, clauses[1].pats)
            _port_apply("new_definition", tm)
        else
            recth = _recursion_theorem(clauses, argtys, candidates)
            recth === nothing ? define!(tm) :
                _port_apply("new_recursive_definition", recth, tm)
        end
        (result isa Theorem && isempty(hypotheses(result))) ||
            throw(HolError("define: $name did not yield a hypothesis-free theorem"))
        return result
    end
end

# -----------------------------------------------------------------------------
# Julia code generation
# -----------------------------------------------------------------------------

_bound(ty::_Ty, ex) =
    (s = _shape(ty); _needs_bind(s) ? :($_bind($s, $ex)) : ex)

# Append the tests and bindings for pattern `p` against the value `path`.
function _match!(conds, binds, p::_Node, path, vars)
    op = p.op
    if op === :var
        name = vars[p.data][1]
        name === :_ || push!(binds, Expr(:(=), name, path))
    elseif op === :zero
        push!(conds, :($iszero($path)))
    elseif op === :suc
        push!(conds, :($(!)($iszero($path))))
        _match!(conds, binds, p.args[1], :($(-)($path, $(big(1)))), vars)
    elseif op === :tt
        push!(conds, path)
    elseif op === :ff
        push!(conds, :($(!)($path)))
    elseif op === :nil
        push!(conds, :($isempty($path)))
    elseif op === :cons
        push!(conds, :($(!)($isempty($path))))
        _match!(conds, binds, p.args[1], _bound(p.args[1].ty, :($first($path))), vars)
        _match!(conds, binds, p.args[2], :($_tail($path)), vars)
    elseif op === :pair
        _match!(conds, binds, p.args[1], :($getfield($path, 1)), vars)
        _match!(conds, binds, p.args[2], :($getfield($path, 2)), vars)
    elseif op === :ctor
        push!(conds, :($isa($path, $(p.data.type))))
        for (i, a) in enumerate(p.args)
            _match!(conds, binds, a, _bound(a.ty, :($getfield($path, $i))), vars)
        end
    else
        error("internal: unknown pattern $op")
    end
    return nothing
end

const _NUM_OPS = Dict{Symbol,Any}(:add => +, :sub => _natsub, :mul => *,
    :div => _natdiv, :mod => _natmod, :pow => ^)
const _INT_OPS = Dict{Symbol,Any}(:add => +, :sub => -, :mul => *,
    :div => _intdiv, :mod => _intrem, :pow => ^)
const _UNIFORM_OPS = Dict{Symbol,Any}(:neg => -, :eq => ==, :lt => <, :le => <=,
    :gt => >, :ge => >=, :not => !, :cons => _cons, :isempty => isempty,
    :length => _len, :reverse => reverse, :append => _append)

function _emit(n::_Node, vars, self)
    op = n.op
    ty = _resolve(n.ty)
    op === :var && return vars[n.data][1]
    (op === :lit || op === :bool) && return n.data
    a = Any[_emit(x, vars, self) for x in n.args]
    if haskey(_NUM_OPS, op)
        return Expr(:call, (ty.head === :int ? _INT_OPS : _NUM_OPS)[op], a...)
    end
    haskey(_UNIFORM_OPS, op) && return Expr(:call, _UNIFORM_OPS[op], a...)
    op === :suc && return Expr(:call, +, a[1], big(1))
    op === :int_of_num && return a[1]
    op === :ne && return :($(!)($(==)($(a[1]), $(a[2]))))
    op === :and && return Expr(:&&, a[1], a[2])
    op === :or && return Expr(:||, a[1], a[2])
    op === :implies && return Expr(:||, :($(!)($(a[1]))), a[2])
    op === :if && return Expr(:if, a[1], a[2], a[3])
    op === :pair && return Expr(:tuple, a[1], a[2])
    op === :fst && return :($getfield($(a[1]), 1))
    op === :snd && return :($getfield($(a[1]), 2))
    op === :nil && return :($(Vector{_jtype(ty.args[1])})())
    op === :first && return _bound(ty, :($_head($(a[1]))))
    op === :last && return _bound(ty, :($_last($(a[1]))))
    if op === :ctor
        isempty(ty.args) && return Expr(:call, n.data.type, a...)
        fallback = Tuple(_jtype(t) for t in ty.args)
        return Expr(:call, _construct, n.data, fallback, a...)
    end
    op === :rec && return Expr(:call, self, a...)
    if op === :call
        call = Expr(:call, n.data.worker, a...)
        polymorphic = !isempty(_vars!(Set{String}(), n.data.retty))
        return polymorphic ? _bound(ty, call) : call
    end
    op === :apply && return _bound(ty, Expr(:call, vars[n.data][1], a...))
    error("internal: unknown operation $op")
end

function _signature(t::_Ty)
    t = _resolve(t)
    h = t.head
    (h === :num || h === :int) && return Integer
    h === :bool && return Bool
    h === :list && return AbstractVector
    h === :prod && return Tuple{Any,Any}
    h === :data && return t.info.type
    return Any
end

# Define the worker and the checked public method in `mod`.
function _install_function(mod::Module, name::Symbol, holname, clauses, argtys, retty)
    worker = gensym(Symbol(:hol_, name))
    params = Symbol[gensym(Symbol(:a, i)) for i in eachindex(argtys)]
    body = Expr(:block)
    for cl in clauses
        conds, binds = Any[], Any[]
        for (p, a) in zip(cl.pats, params)
            _match!(conds, binds, p, a, cl.vars)
        end
        branch = Expr(:let, Expr(:block, binds...),
                      Expr(:block, Expr(:return, _emit(cl.rhs, cl.vars, worker))))
        push!(body.args, isempty(conds) ? branch :
              Expr(:if, foldr((x, y) -> Expr(:&&, x, y), conds), branch))
    end
    push!(body.args, Expr(:call, _unmatched, QuoteNode(name)))

    signature = Any[Expr(:(::), a, _signature(t)) for (a, t) in zip(params, argtys)]
    checked = map(params, argtys) do a, t
        s = _shape(t)
        s isa Union{_AnyShape,_DataShape} ? a : :($_check($s, $a))
    end
    result = Expr(:call, worker, checked...)
    rs = _shape(retty)
    rs isa Union{_ListShape,_PairShape} && (result = :($_export($rs, $result)))

    definitions_ = Expr(:toplevel,
        Expr(:function, Expr(:call, worker, params...), body),
        Expr(:function, Expr(:call, name, signature...), Expr(:block, Expr(:return, result))),
        Expr(:tuple, worker, name))
    if !isempty(params)
        symbolic = Expr(:call, name, (Expr(:(::), a, Term) for a in params)...)
        call = Expr(:call, _symbolic_call, holname, params...)
        insert!(definitions_.args, 3, Expr(:function, symbolic, Expr(:block, call)))
    end
    return Core.eval(mod, definitions_)
end

function _register_function!(mod, name, key, holname, worker, fn, argtys, retty, equations, result)
    info = _FunInfo(holname, fn, worker, argtys, retty, equations)
    _FUNCTIONS[fn] = info
    get!(_FUNCTIONS_BY_HOL, holname, info)
    _DECLARED[(mod, name)] = (key, fn, result)
    return nothing
end

# -----------------------------------------------------------------------------
# Function declarations
# -----------------------------------------------------------------------------

# Lower a unary natural-number zero test to constructor equations. Do this
# after typing, so subtraction is known to be natural subtraction, and before
# the usual coverage and structural descent checks.
function _lower_nat_guard(clauses)
    length(clauses) == 1 || return clauses
    cl = only(clauses)
    length(cl.pats) == 1 && cl.rhs.op === :if || return clauses
    n = only(cl.pats)
    n.op === :var && _resolve(n.ty).head === :num || return clauses
    guard, base, step = cl.rhs.args
    guard.op === :eq || return clauses
    x, z = guard.args
    x.op === :var && z.op === :lit && iszero(z.data) || return clauses

    successor = _Node(:suc, n.ty, n)
    function replace_n(t, value)
        t.op === :var && return value
        if value === successor && t.op === :sub
            a, b = t.args
            a.op === :var && b.op === :lit && isone(b.data) && return n
        end
        _Node(t.op, _Node[replace_n(a, value) for a in t.args], t.ty, t.data)
    end
    [_Clause([_Node(:zero, n.ty)], replace_n(base, z), empty(cl.vars)),
     _Clause([successor], replace_n(step, successor), cl.vars)]
end

"""
    declare_function!(mod, expr) -> Theorem

Define the HOL function described by the restricted Julia equations `expr` and
bind an executable method of the same name in `mod`. Use at module top level.
"""
function declare_function!(mod::Module, expr::Expr)
    ex = _strip(expr)
    raw = ex.head === :block ? ex.args : Any[ex]
    isempty(raw) && _bad("empty definition")
    equations = map(_parse_equation, raw)
    name = equations[1].name
    key = repr(raw)
    previous = _previous(mod, name, key)
    previous === nothing || return something(previous)
    _check_julia_name(mod, name)
    _check_hol_constant(name)

    clauses, argtys, retty = _parse_clauses(mod, name, equations)
    clauses = _lower_nat_guard(clauses)
    candidates = _validate_equations(name, clauses, argtys)
    holname = String(name)
    th = _define_hol(holname, clauses, argtys, retty, candidates)
    worker, fn = _install_function(mod, name, holname, clauses, argtys, retty)
    _register_function!(mod, name, key, holname, worker, fn, argtys, retty, th, th)
    return th
end
declare_function!(::Module, expr) = _bad("unsupported definition $(repr(expr))")

# -----------------------------------------------------------------------------
# Executable bindings for existing HOL equations
# -----------------------------------------------------------------------------

function _split_app(t::Term)
    args = Term[]
    while t isa Application
        push!(args, t.arg)
        t = t.fn
    end
    return t, reverse!(args)
end

function _binary(t::Term, name)
    head, args = _split_app(t)
    return head isa Constant && head.name == name && length(args) == 2 ?
        (args[1], args[2]) : nothing
end

function _conjuncts!(out, t::Term)
    parts = _binary(t, "/\\")
    parts === nothing && return push!(out, t)
    _conjuncts!(out, parts[1])
    return _conjuncts!(out, parts[2])
end

function _numeral_bits(t::Term)
    t isa Constant && t.name == "_0" && return big(0)
    if t isa Application && t.fn isa Constant
        bit = t.fn.name == "BIT0" ? 0 : t.fn.name == "BIT1" ? 1 : return nothing
        n = _numeral_bits(t.arg)
        return n === nothing ? nothing : 2n + bit
    end
    return nothing
end

function _numeral(t::Term)
    t isa Constant && t.name == "_0" && return big(0)
    t isa Application && t.fn isa Constant && t.fn.name == "NUMERAL" &&
        return _numeral_bits(t.arg)
    return nothing
end

function _hol_type(t::HolType)::_Ty
    t isa TypeVariable && return _Ty(:var; name=t.name)
    name, n = t.name, length(t.args)
    if (n == 0 && name in ("bool", "num", "int")) || (n == 1 && name == "list") ||
       (n == 2 && (name == "prod" || name == "fun"))
        return _Ty(Symbol(name), _Ty[_hol_type(a) for a in t.args])
    end
    info = get(_DATATYPES, name, nothing)
    (info === nothing || n != length(info.params)) &&
        _bad("HOL type $name is not executable")
    args = Vector{_Ty}(undef, n)
    for (i, a) in enumerate(t.args)
        args[info.holorder[i]] = _hol_type(a)
    end
    return _Ty(:data, args; info)
end

struct _HolContext
    head::Constant
    arity::Int
    vars::Vector{Tuple{Symbol,_Ty}}
    index::Dict{Variable,Int}
end

function _hol_pattern(ctx::_HolContext, t::Term)::_Node
    ty = _hol_type(type_of(t))
    if t isa Variable
        haskey(ctx.index, t) && _bad("nonlinear pattern: $(t.name)")
        push!(ctx.vars, (gensym(t.name), ty))
        ctx.index[t] = length(ctx.vars)
        return _Node(:var, ty; data=length(ctx.vars))
    end
    n = _numeral(t)
    if n !== nothing
        iszero(n) || _bad("unsupported numeral pattern $n")
        return _Node(:zero, ty)
    end
    head, args = _split_app(t)
    head isa Constant || _bad("unsupported pattern")
    name, k = head.name, length(args)
    sub() = _Node[_hol_pattern(ctx, a) for a in args]
    k == 0 && name == "T" && return _Node(:tt, ty)
    k == 0 && name == "F" && return _Node(:ff, ty)
    k == 0 && name == "NIL" && return _Node(:nil, ty)
    k == 1 && name == "SUC" && return _Node(:suc, sub(), ty, nothing)
    k == 2 && name == "CONS" && return _Node(:cons, sub(), ty, nothing)
    k == 2 && name == "," && return _Node(:pair, sub(), ty, nothing)
    c = get(_CTORS_BY_HOL, name, nothing)
    c !== nothing && k == length(c.fieldtys) && return _Node(:ctor, sub(), ty, c)
    _bad("$name is not a constructor")
end

# HOL constant => (DSL operation, arity)
const _HOL_OPERATIONS = Dict{String,Tuple{Symbol,Int}}(
    "SUC" => (:suc, 1), "CONS" => (:cons, 2), "," => (:pair, 2),
    "FST" => (:fst, 1), "SND" => (:snd, 1),
    "+" => (:add, 2), "-" => (:sub, 2), "*" => (:mul, 2), "DIV" => (:div, 2),
    "MOD" => (:mod, 2), "EXP" => (:pow, 2),
    "int_add" => (:add, 2), "int_sub" => (:sub, 2), "int_mul" => (:mul, 2),
    "div" => (:div, 2), "rem" => (:mod, 2), "int_pow" => (:pow, 2),
    "int_neg" => (:neg, 1), "int_of_num" => (:int_of_num, 1),
    "<" => (:lt, 2), "<=" => (:le, 2), ">" => (:gt, 2), ">=" => (:ge, 2),
    "int_lt" => (:lt, 2), "int_le" => (:le, 2), "int_gt" => (:gt, 2),
    "int_ge" => (:ge, 2),
    "=" => (:eq, 2), "~" => (:not, 1), "/\\" => (:and, 2), "\\/" => (:or, 2),
    "==>" => (:implies, 2), "COND" => (:if, 3),
    "NULL" => (:isempty, 1), "LENGTH" => (:length, 1), "HD" => (:first, 1),
    "LAST" => (:last, 1), "REVERSE" => (:reverse, 1), "APPEND" => (:append, 2))

function _hol_expr(ctx::_HolContext, t::Term)::_Node
    ty = _hol_type(type_of(t))
    n = _numeral(t)
    n === nothing || return _Node(:lit, ty; data=n)
    head, args = _split_app(t)
    sub() = _Node[_hol_expr(ctx, a) for a in args]
    if head isa Variable
        i = get(ctx.index, head, 0)
        i == 0 && _bad("variable $(head.name) is not bound by the left-hand side")
        isempty(args) && return _Node(:var, ty; data=i)
        return _Node(:apply, sub(), ty, i)
    end
    head isa Constant || _bad("lambda abstractions are not executable")
    name, k = head.name, length(args)
    if name == ctx.head.name
        (head == ctx.head && k == ctx.arity) || _bad("unsupported recursive use of $name")
        return _Node(:rec, sub(), ty, nothing)
    end
    k == 0 && (name == "T" || name == "F") && return _Node(:bool, ty; data=name == "T")
    k == 0 && name == "NIL" && return _Node(:nil, ty)
    operation = get(_HOL_OPERATIONS, name, nothing)
    if operation !== nothing
        op, arity = operation
        k == arity || _bad("partial or higher-order use of $name is not executable")
        nodes = sub()
        op === :eq && _contains_head(nodes[1].ty, :fun) &&
            _bad("equality of functions is not executable")
        return _Node(op, nodes, ty, nothing)
    end
    c = get(_CTORS_BY_HOL, name, nothing)
    c !== nothing && k == length(c.fieldtys) && return _Node(:ctor, sub(), ty, c)
    info = get(_FUNCTIONS_BY_HOL, name, nothing)
    info !== nothing && k == length(info.argtys) && return _Node(:call, sub(), ty, info)
    _bad("HOL constant $name is not executable")
end

function _theorem_clauses(equations::Theorem)
    parts = _conjuncts!(Term[], conclusion(equations))
    head = nothing
    arity = 0
    argtys = _Ty[]
    retty = _Ty(:bool)
    clauses = map(parts) do t
        while t isa Application && t.fn isa Constant && t.fn.name == "!" &&
              t.arg isa Abstraction
            t = t.arg.body
        end
        eq = _binary(t, "=")
        eq === nothing && _bad("expected a conjunction of equations")
        lhs, rhs = eq
        h, args = _split_app(lhs)
        h isa Constant || _bad("each left-hand side must apply a constant")
        if head === nothing
            head = h
            arity = length(args)
            argtys = _Ty[_hol_type(type_of(a)) for a in args]
            retty = _hol_type(type_of(lhs))
        elseif h != head || length(args) != arity
            _bad("the equations must define a single constant with a fixed arity")
        end
        ctx = _HolContext(h, arity, Tuple{Symbol,_Ty}[], Dict{Variable,Int}())
        pats = _Node[_hol_pattern(ctx, a) for a in args]
        _Clause(pats, _hol_expr(ctx, rhs), ctx.vars)
    end
    return head::Constant, clauses, argtys, retty
end

"""
    native_function!(mod, name, equations) -> Function

Bind an executable function `name` in `mod` that computes by the hypothesis-free
HOL equations `equations`. The theory is not extended.
"""
function native_function!(mod::Module, name::Symbol, equations::Theorem)
    previous = _previous(mod, name, equations)
    previous === nothing || return something(previous)
    _check_julia_name(mod, name)
    isempty(hypotheses(equations)) || _bad("the equations must not have hypotheses")
    head, clauses, argtys, retty = _theorem_clauses(equations)
    _validate_equations(name, clauses, argtys)
    worker, fn = _install_function(mod, name, head.name, clauses, argtys, retty)
    _register_function!(mod, name, equations, head.name, worker, fn, argtys, retty,
                        equations, fn)
    return fn
end

# -----------------------------------------------------------------------------
# Datatype declarations
# -----------------------------------------------------------------------------

function _parse_datatype_head(head)
    head isa Symbol && return head, Symbol[]
    (head isa Expr && head.head === :curly && length(head.args) >= 2 &&
     all(a -> a isa Symbol, head.args)) || _bad("unsupported datatype head $head")
    params = Symbol[head.args[2:end]...]
    allunique(params) || _bad("duplicate type parameters")
    return head.args[1]::Symbol, params
end

function _parse_constructor(ex)
    ex isa Symbol && return ex, Tuple{Symbol,Any}[]
    (ex isa Expr && ex.head === :call && ex.args[1] isa Symbol) ||
        _bad("unsupported constructor $ex")
    fields = map(ex.args[2:end]) do f
        (f isa Expr && f.head === :(::) && length(f.args) == 2 && f.args[1] isa Symbol) ||
            _bad("constructor fields must be written name::Type, got $f")
        (f.args[1]::Symbol, f.args[2])
    end
    allunique(first.(fields)) || _bad("duplicate field names in $(ex.args[1])")
    return ex.args[1]::Symbol, Tuple{Symbol,Any}[fields...]
end

function _field_type(mod::Module, ex, self::_DatatypeInfo)::_Ty
    ex === :Nat && return _Ty(:num)
    (ex === :Int || ex === :BigInt) && return _Ty(:int)
    ex === :Bool && return _Ty(:bool)
    ex isa Symbol && String(ex) in self.params && return _Ty(:var; name=String(ex))
    curly = ex isa Expr && ex.head === :curly
    base = curly ? ex.args[1] : ex
    args = curly ? ex.args[2:end] : Any[]
    sub() = _Ty[_field_type(mod, a, self) for a in args]
    if base === self.name
        curly && args != Symbol.(self.params) &&
            _bad("recursive occurrences of $(self.name) must use its own parameters")
        return _Ty(:data, _Ty[_Ty(:var; name=p) for p in self.params]; info=self)
    elseif base === :Vector
        length(args) == 1 || _bad("expected Vector{T}")
        return _Ty(:list, sub())
    elseif base === :Tuple
        length(args) == 2 || _bad("only pairs Tuple{A,B} are supported")
        return _Ty(:prod, sub())
    end
    info = _datatype_of(mod, base)
    info === nothing && _bad("unsupported field type $ex")
    length(args) == length(info.params) ||
        _bad("$(info.name) expects $(length(info.params)) type parameters")
    return _Ty(:data, sub(); info)
end

# Julia field type, evaluated inside the datatype definition.
function _field_jexpr(t::_Ty, self::_DatatypeInfo)
    h = t.head
    h === :var && return Symbol(t.name)
    h === :bool && return Bool
    (h === :num || h === :int) && return BigInt
    args = Any[_field_jexpr(a, self) for a in t.args]
    h === :list && return Expr(:curly, Vector, args...)
    h === :prod && return Expr(:curly, Tuple, args...)
    base = t.info === self ? self.name : t.info.type
    return isempty(args) ? base : Expr(:curly, base, args...)
end

# Argument type of the parameter-inferring constructor.
function _signature_jexpr(t::_Ty, self::_DatatypeInfo)
    h = t.head
    h === :var && return Symbol(t.name)
    h === :bool && return Bool
    (h === :num || h === :int) && return Integer
    if h === :list
        elem = _signature_jexpr(t.args[1], self)
        return Expr(:curly, AbstractVector,
                    t.args[1].head === :var ? elem : Expr(:<:, elem))
    end
    h === :prod &&
        return Expr(:curly, Tuple, (_signature_jexpr(a, self) for a in t.args)...)
    base = t.info === self ? self.name : t.info.type
    isempty(t.args) && return base
    return Expr(:curly, base,
                (a.head === :var ? Symbol(a.name) : Expr(:<:, Any) for a in t.args)...)
end

function _inferable_vars!(out, t::_Ty)
    if t.head === :var
        push!(out, t.name)
    elseif t.head === :data
        for a in t.args
            a.head === :var && push!(out, a.name)
        end
    else
        foreach(a -> _inferable_vars!(out, a), t.args)
    end
    return out
end

# Shape used to validate a constructor field; datatype values are checked by
# the conversion to the field type.
function _field_shape(t::_Ty)
    h = t.head
    h === :list && return _ListShape(_field_shape(t.args[1]))
    h === :prod && return _PairShape(_field_shape(t.args[1]), _field_shape(t.args[2]))
    h === :data && return _AnyShape()
    return _shape(t)
end

function _datatype_code(self::_DatatypeInfo, ctors)
    name = self.name
    params = Symbol.(self.params)
    parametric = !isempty(params)
    applied(x) = parametric ? Expr(:curly, x, params...) : x
    code = Expr(:toplevel, Expr(:abstract, applied(name)))
    for (cname, fields, tys) in ctors
        args = Symbol[gensym(f) for (f, _) in fields]
        values = Any[:($_retype($_field($(_field_shape(t)), $a), $(_field_jexpr(t, self))))
                     for (a, t) in zip(args, tys)]
        signature = Expr(:call, applied(cname), args...)
        parametric && (signature = Expr(:where, signature, params...))
        new_ = parametric ? Expr(:curly, :new, params...) : :new
        inner = Expr(:function, signature,
                     Expr(:block, Expr(:return, Expr(:call, new_, values...))))
        members = Any[Expr(:(::), f, _field_jexpr(t, self))
                      for ((f, _), t) in zip(fields, tys)]
        push!(code.args, Expr(:struct, false, Expr(:<:, applied(cname), applied(name)),
                              Expr(:block, members..., inner)))
        if parametric && !isempty(tys)
            found = Set{String}()
            foreach(t -> _inferable_vars!(found, t), tys)
            if issubset(self.params, found)
                typed = Any[Expr(:(::), a, _signature_jexpr(t, self))
                            for (a, t) in zip(args, tys)]
                push!(code.args, Expr(:function,
                    Expr(:where, Expr(:call, cname, typed...), params...),
                    Expr(:block, Expr(:return, Expr(:call, applied(cname), args...)))))
            end
        end
    end
    a, b, h = gensym(:a), gensym(:b), gensym(:h)
    for f in (:(==), :isequal)
        push!(code.args, Expr(:function,
            Expr(:call, Expr(:., Base, QuoteNode(f)), Expr(:(::), a, name), Expr(:(::), b, name)),
            Expr(:block, Expr(:return, Expr(:call, _data_equal, getfield(Base, f), a, b)))))
    end
    push!(code.args, Expr(:function,
        Expr(:call, Expr(:., Base, QuoteNode(:hash)), Expr(:(::), a, name), Expr(:(::), h, UInt)),
        Expr(:block, Expr(:return, Expr(:call, _data_hash, a, h)))))
    push!(code.args, Expr(:tuple, name, (c[1] for c in ctors)...))
    return code
end

"""
    declare_datatype!(mod, head, body) -> (induction, recursion)

Define a HOL inductive type and the corresponding Julia types in `mod`. Use at
module top level.
"""
function declare_datatype!(mod::Module, head, body::Expr)
    body.head === :block || _bad("expected a begin/end block of constructors")
    head_ = _strip(head)
    body_ = _strip(body)
    name, params = _parse_datatype_head(head_)
    isempty(body_.args) && _bad("a datatype needs at least one constructor")
    parsed = map(_parse_constructor, body_.args)
    cnames = Symbol[c[1] for c in parsed]
    key = repr((head_, body_))
    previous = _previous(mod, name, key)
    previous === nothing || return something(previous)

    allunique([name; cnames]) || _bad("duplicate constructor names")
    foreach(s -> _check_julia_name(mod, s), [name; cnames])
    _check_hol_type(name)
    foreach(_check_hol_constant, cnames)
    for p in params
        s = String(p)
        (p !== name && !(p in cnames) && !(p in _RESERVED_NAMES) && _hol_ident(s) &&
         !_hol_special(s) && !_type_exists(s)) || _bad("invalid type parameter $p")
    end

    info = _DatatypeInfo(name, nothing, String.(params), Int[], Any[], false, nothing, nothing)
    ctors = [(cname, fields, _Ty[_field_type(mod, ex, info) for (_, ex) in fields])
             for (cname, fields) in parsed]
    used = Set{String}()
    for (_, _, tys) in ctors, t in tys
        _vars!(used, t)
        t.head === :data && t.info === info || (info.nested |= _contains_data(t, info))
    end
    issubset(info.params, used) ||
        _bad("every type parameter of $name must occur in some constructor field")

    spec = String(name) * " = " * join(
        (join([String(cname); ["(" * _holty(t, info) * ")" for t in tys]], " ")
         for (cname, _, tys) in ctors), " | ")
    code = _datatype_code(info, ctors)

    info.induction, info.recursion = define_type!(spec)

    cty = Port.get_const_type(String(cnames[1]))
    while cty isa TypeApplication && cty.name == "fun"
        cty = cty.args[2]
    end
    order = [a isa TypeVariable ? findfirst(==(a.name), info.params) : nothing
             for a in cty.args]
    (cty.name == String(name) && length(order) == length(params) && !any(isnothing, order)) ||
        throw(HolError("define_type: unexpected type of constructor $(cnames[1])"))
    append!(info.holorder, order)

    objects = Core.eval(mod, code)
    info.type = objects[1]
    _DATATYPES[String(name)] = info
    _DATATYPES_BY_TYPE[info.type] = info
    for ((cname, _, tys), type) in zip(ctors, objects[2:end])
        c = _CtorInfo(cname, type, info, tys)
        push!(info.ctors, c)
        _CTORS_BY_HOL[String(cname)] = c
        _CTORS_BY_TYPE[type] = c
    end
    result = (info.induction, info.recursion)
    _DECLARED[(mod, name)] = (key, info.type, result)
    return result
end
declare_datatype!(::Module, head, body) = _bad("expected a begin/end block of constructors")

# -----------------------------------------------------------------------------
# Lookup and macros
# -----------------------------------------------------------------------------

"""
    definition(x)

Defining theorem of a DSL function (or its HOL name), or the
`(induction, recursion)` pair of a DSL datatype.
"""
function definition(x)
    if x isa Union{Symbol,AbstractString}
        s = String(x)
        d = get(_DATATYPES, s, nothing)
        d === nothing || return (d.induction, d.recursion)
        f = get(_FUNCTIONS_BY_HOL, s, nothing)
        f === nothing || return f.equations
    elseif x isa Type
        d = get(_DATATYPES_BY_TYPE, Base.typename(x).wrapper, nothing)
        d === nothing || return (d.induction, d.recursion)
    else
        f = get(_FUNCTIONS, x, nothing)
        f === nothing || return f.equations
    end
    _bad("no DSL definition for $x")
end

# A runtime declaration call followed by a top-level world-age boundary, so the
# new bindings are usable by the next expression.
function _declaration(source::LineNumberNode, declare, args...)
    result = gensym(:declared)
    block = Expr(:block, source, Expr(:(=), result, Expr(:call, declare, args...)))
    isdefined(Core, Symbol("@latestworld")) &&
        push!(block.args, Expr(:macrocall, GlobalRef(Core, Symbol("@latestworld")), source))
    push!(block.args, result)
    return block
end

"""
    @datatype Name{A} begin Constructor(field::Type) ... end
"""
macro datatype(head, body)
    _declaration(__source__, declare_datatype!, __module__, QuoteNode(head), QuoteNode(body))
end

"""
    @define f(patterns) = expression
    @define begin equations... end
"""
macro define(expr)
    _declaration(__source__, declare_function!, __module__, QuoteNode(expr))
end
