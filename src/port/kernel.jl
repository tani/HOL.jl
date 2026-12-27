# =============================================================================
# Handwritten port of fusion.ml (the HOL Light kernel) at upstream pin
# 2363e2280b480f751c65f1f1975070b42eec37a2.
# Copyright University of Cambridge 1998; John Harrison 1998-2007.
# Distributed under the upstream LICENSE retained at the repository root.
# =============================================================================

abstract type HolType end
abstract type Term end

struct _KernelKey end
const _RAW = _KernelKey()

# `mutable` plus const fields gives each kernel value an identity for physical
# equality (`===`, matching OCaml `==`) while keeping every field immutable.
mutable struct TypeVariable <: HolType
    const name::String
    TypeVariable(name::AbstractString) = new(String(name))
end

mutable struct TypeApplication <: HolType
    const name::String
    const args::Tuple{Vararg{HolType}}
    TypeApplication(::_KernelKey, name::String, args::Tuple) = new(name, args)
end

mutable struct Variable <: Term
    const name::String
    const ty::HolType
    Variable(::_KernelKey, name::String, ty::HolType) = new(name, ty)
end

mutable struct Constant <: Term
    const name::String
    const ty::HolType
    Constant(::_KernelKey, name::String, ty::HolType) = new(name, ty)
end

mutable struct Application <: Term
    const fn::Term
    const arg::Term
    Application(::_KernelKey, fn::Term, arg::Term) = new(fn, arg)
end

mutable struct Abstraction <: Term
    const binder::Term
    const body::Term
    Abstraction(::_KernelKey, binder::Term, body::Term) = new(binder, body)
end

@inline is_exact_type(t) = (t isa TypeVariable) || (t isa TypeApplication)
@inline is_exact_term(t) = (t isa Variable) || (t isa Constant) ||
                           (t isa Application) || (t isa Abstraction)

# Structural equality: binder names are part of term structure.
Base.:(==)(a::TypeVariable, b::TypeVariable) = a.name == b.name
Base.:(==)(a::TypeApplication, b::TypeApplication) =
    a.name == b.name && length(a.args) == length(b.args) &&
    all(i -> a.args[i] == b.args[i], eachindex(a.args))
Base.:(==)(a::Variable, b::Variable) = a.name == b.name && a.ty == b.ty
Base.:(==)(a::Constant, b::Constant) = a.name == b.name && a.ty == b.ty
Base.:(==)(a::Application, b::Application) = a.fn == b.fn && a.arg == b.arg
Base.:(==)(a::Abstraction, b::Abstraction) =
    a.binder == b.binder && a.body == b.body

Base.isequal(a::TypeVariable, b::TypeVariable) = a == b
Base.isequal(a::TypeApplication, b::TypeApplication) = a == b
Base.isequal(a::Variable, b::Variable) = a == b
Base.isequal(a::Constant, b::Constant) = a == b
Base.isequal(a::Application, b::Application) = a == b
Base.isequal(a::Abstraction, b::Abstraction) = a == b

Base.hash(a::TypeVariable, h::UInt) = hash(:TypeVariable, hash(a.name, h))
function Base.hash(a::TypeApplication, h::UInt)
    h = hash(:TypeApplication, hash(a.name, h))
    for t in a.args
        h = hash(t, h)
    end
    return h
end
Base.hash(a::Variable, h::UInt) = hash(:Variable, hash(a.ty, hash(a.name, h)))
Base.hash(a::Constant, h::UInt) = hash(:Constant, hash(a.ty, hash(a.name, h)))
Base.hash(a::Application, h::UInt) = hash(:Application, hash(a.arg, hash(a.fn, h)))
Base.hash(a::Abstraction, h::UInt) = hash(:Abstraction, hash(a.body, hash(a.binder, h)))

function _ocmp_int(a::Integer, b::Integer)
    a < b ? -1 : (a > b ? 1 : 0)
end
_ocmp_int(a::Int, b::Int) = a < b ? -1 : (a > b ? 1 : 0)

# Structural compare with OCaml constructor tags: Tyvar < Tyapp and
# Var < Const < Comb < Abs.
function _compare_type(a::HolType, b::HolType)::Int
    a === b && return 0
    ta = a isa TypeVariable ? 0 : 1
    tb = b isa TypeVariable ? 0 : 1
    ta != tb && return _ocmp_int(ta, tb)
    if ta == 0
        return ocaml_compare_string(a.name, b.name)
    end
    c = ocaml_compare_string(a.name, b.name)
    c != 0 && return c
    na, nb = length(a.args), length(b.args)
    for i in 1:min(na, nb)
        c = _compare_type(a.args[i], b.args[i])
        c != 0 && return c
    end
    return _ocmp_int(na, nb)
end

function _compare_term(a::Term, b::Term)::Int
    a === b && return 0
    ta = a isa Variable ? 0 : (a isa Constant ? 1 : (a isa Application ? 2 : 3))
    tb = b isa Variable ? 0 : (b isa Constant ? 1 : (b isa Application ? 2 : 3))
    ta != tb && return _ocmp_int(ta, tb)
    if ta == 0
        c = ocaml_compare_string(a.name, b.name)
        return c != 0 ? c : _compare_type(a.ty, b.ty)
    elseif ta == 1
        c = ocaml_compare_string(a.name, b.name)
        return c != 0 ? c : _compare_type(a.ty, b.ty)
    elseif ta == 2
        c = _compare_term(a.fn, b.fn)
        return c != 0 ? c : _compare_term(a.arg, b.arg)
    else
        c = _compare_term(a.binder, b.binder)
        return c != 0 ? c : _compare_term(a.body, b.body)
    end
end

ml_compare(a::HolType, b::HolType) = _compare_type(a, b)
ml_compare(a::Term, b::Term) = _compare_term(a, b)
ml_equal(a::HolType, b::HolType) = _compare_type(a, b) == 0
ml_equal(a::Term, b::Term) = _compare_term(a, b) == 0
@inline ml_eq(a::HolType, b::HolType) = _compare_type(a, b) == 0
@inline ml_neq(a::HolType, b::HolType) = _compare_type(a, b) != 0
@inline ml_lt(a::HolType, b::HolType) = _compare_type(a, b) < 0
@inline ml_le(a::HolType, b::HolType) = _compare_type(a, b) <= 0
@inline ml_gt(a::HolType, b::HolType) = _compare_type(a, b) > 0
@inline ml_ge(a::HolType, b::HolType) = _compare_type(a, b) >= 0
@inline ml_eq(a::Term, b::Term) = _compare_term(a, b) == 0
@inline ml_neq(a::Term, b::Term) = _compare_term(a, b) != 0
@inline ml_lt(a::Term, b::Term) = _compare_term(a, b) < 0
@inline ml_le(a::Term, b::Term) = _compare_term(a, b) <= 0
@inline ml_gt(a::Term, b::Term) = _compare_term(a, b) > 0
@inline ml_ge(a::Term, b::Term) = _compare_term(a, b) >= 0

# -----------------------------------------------------------------------------
# Theory state (one monotonic instance per loaded Port module).
# -----------------------------------------------------------------------------

const _THE_TYPE_CONSTANTS = MLRef(plist([("bool", 0), ("fun", 2)]))

# A plain `ErrorException`, not a `HolError`: proof search must not swallow it.
function _reject_precompile_extension!(what::AbstractString)
    _PRECOMPILING_DEPENDENT[] && error(
        what, ": HOL theory extensions are not allowed during dependent-package ",
        "precompilation, because they would be lost from the package image; ",
        "add `__precompile__(false)` to the package module.")
    return nothing
end

function mk_type(tyop::AbstractString, args::Tuple)
    name = String(tyop)
    arity = _lookup_type_arity(name)
    arity === nothing &&
        throw(HolError("mk_type: type " * name * " has not been defined"))
    length(args) == arity ||
        throw(HolError("mk_type: wrong number of arguments to " * name))
    for a in args
        is_exact_type(a) ||
            throw(ArgumentError("mk_type: arguments must be concrete kernel types"))
    end
    return TypeApplication(_RAW, name, args)
end
function mk_type(tyop::AbstractString, args::AbstractVector)
    return mk_type(tyop, Tuple(args))
end
function mk_type(tyop::AbstractString, args::PList)
    return mk_type(tyop, Tuple(pvector(args)))
end
function mk_type(pair::Tuple)
    length(pair) == 2 || throw(ArgumentError("mk_type expects (name, args)"))
    return mk_type(pair[1], pair[2])
end
mk_type(pair::Tuple{<:AbstractString, <:Tuple}) = mk_type(pair[1], pair[2])
mk_type(pair::Tuple{<:AbstractString, <:AbstractVector}) = mk_type(pair[1], pair[2])

_mk_type_raw(name::String, args::Tuple) = TypeApplication(_RAW, name, args)
_mk_fun_ty_raw(a::HolType, b::HolType) =
    _mk_type_raw("fun", (a, b))
mk_fun_ty(ty1::HolType, ty2::HolType) = _mk_type_raw("fun", (ty1, ty2))

# Public TypeApplication constructor validates the current registry and arity.
function TypeApplication(name::AbstractString, args::Union{Tuple,AbstractVector,PList})
    targs = args isa Tuple ? args : Tuple(args isa PList ? pvector(args) : args)
    for a in targs
        is_exact_type(a) ||
            throw(ArgumentError("TypeApplication: arguments must be concrete kernel types"))
    end
    return mk_type(name, targs)
end

const bool_ty = _mk_type_raw("bool", ())
const aty = TypeVariable("A")
const bty = TypeVariable("B")

function _lookup_type_arity(name::String)
    l = _THE_TYPE_CONSTANTS.contents
    while l isa PCons
        pair = l.head
        ocaml_compare_string(name, pair[1]) == 0 && return pair[2]
        l = l.tail
    end
    return nothing
end
function get_type_arity(s::AbstractString)
    name = String(s)
    a = _lookup_type_arity(name)
    a === nothing && throw(HolError("find"))
    return a
end
types() = _THE_TYPE_CONSTANTS.contents
function _declare_type!(name::String, arity::Int)
    _reject_precompile_extension!("new_type")
    _lookup_type_arity(name) !== nothing &&
        throw(HolError("new_type: type " * name * " has already been declared"))
    _THE_TYPE_CONSTANTS.contents = PCons((name, arity), _THE_TYPE_CONSTANTS.contents)
    ()
end
function new_type(name::AbstractString, arity::Integer)
    _declare_type!(String(name), Int(arity))
end
function new_type(pair::Tuple{<:AbstractString,<:Integer})
    new_type(pair[1], pair[2])
end

function mk_vartype(v::AbstractString)
    TypeVariable(v)
end

function dest_type(t::HolType)
    t isa TypeApplication || throw(HolError("dest_type: type variable not a constructor"))
    return (t.name, plist(collect(t.args)))
end
function dest_vartype(t::HolType)
    t isa TypeVariable || throw(HolError("dest_vartype: type constructor not a variable"))
    return t.name
end
is_type(t::HolType) = t isa TypeApplication
is_vartype(t::HolType) = t isa TypeVariable
is_type(t) = false
is_vartype(t) = false

function tyvars(t::HolType)
    is_exact_type(t) ||
        throw(ArgumentError("tyvars expects concrete kernel types"))
    if t isa TypeVariable
        return plist([t])
    end
    acc = NIL
    for a in reverse(t.args)
        acc = _union_list(tyvars(a), acc)
    end
    return acc
end

# -----------------------------------------------------------------------------
# Structural collection helpers on PList (lib.ml semantics).
# -----------------------------------------------------------------------------

function _mem(x, l::PList)
    while l isa PCons
        ml_compare(x, l.head) == 0 && return true
        l = l.tail
    end
    return false
end

function _union_list(l1::PList, l2::PList)
    l1 isa PNil && return l2
    vals = Any[]
    while l1 isa PCons
        push!(vals, l1.head)
        l1 = l1.tail
    end
    acc = l2
    for i in length(vals):-1:1
        x = vals[i]
        if !_mem(x, acc)
            acc = PCons(x, acc)
        end
    end
    return acc
end

function _subtract_list(l1::PList, l2::PList)
    l1 isa PNil && return l1
    vals = Any[]
    while l1 isa PCons
        x = l1.head
        _mem(x, l2) || push!(vals, x)
        l1 = l1.tail
    end
    return plist(vals)
end

function _subset(l1::PList, l2::PList)
    while l1 isa PCons
        _mem(l1.head, l2) || return false
        l1 = l1.tail
    end
    return true
end

function _rev_assocd(a, l::PList, d)
    while l isa PCons
        pair = l.head
        ml_compare(pair[2], a) == 0 && return pair[1]
        l = l.tail
    end
    return d
end

function _assocd(a, l::PList, d)
    while l isa PCons
        pair = l.head
        ml_compare(pair[1], a) == 0 && return pair[2]
        l = l.tail
    end
    return d
end

# Non-variable type targets are ignored by type_subst, and the first binding
# wins.
function _type_subst(theta::PList, t::HolType)
    is_exact_type(t) ||
        throw(ArgumentError("type_subst expects concrete kernel types"))
    if t isa TypeApplication
        # Most applications are nullary or binary (the function type).
        args = t.args
        isempty(args) && return t
        if length(args) == 2
            a = _type_subst(theta, args[1])
            b = _type_subst(theta, args[2])
            a === args[1] && b === args[2] && return t
            return _mk_type_raw(t.name, (a, b))
        end
        newargs = nothing
        for i in eachindex(args)
            a = _type_subst(theta, args[i])
            a === args[i] && continue
            newargs === nothing && (newargs = HolType[args...])
            newargs[i] = a
        end
        return newargs === nothing ? t : _mk_type_raw(t.name, Tuple(newargs))
    end
    return _rev_assocd(t, theta, t)
end

type_subst(theta::PList, t::HolType) = _type_subst(theta, t)
type_subst(theta::PList) = t -> _type_subst(theta, t)

# -----------------------------------------------------------------------------
# Terms and their checked constructors.
# -----------------------------------------------------------------------------

function _lookup_const_type(name::String)
    l = _THE_TERM_CONSTANTS.contents
    while l isa PCons
        pair = l.head
        ocaml_compare_string(name, pair[1]) == 0 && return pair[2]
        l = l.tail
    end
    return nothing
end
const _THE_TERM_CONSTANTS = MLRef(NIL)
let
    eqty = _mk_type_raw("fun", (aty, _mk_type_raw("fun", (aty, bool_ty))))
    _THE_TERM_CONSTANTS.contents = PCons(("=", eqty), NIL)
end

function _matches_const_instance(generic::HolType, actual::HolType,
                                 env::Dict{String,HolType})::Bool
    if generic isa TypeVariable
        if haskey(env, generic.name)
            return _compare_type(env[generic.name], actual) == 0
        end
        env[generic.name] = actual
        return true
    end
    actual isa TypeApplication || return false
    generic.name == actual.name || return false
    length(generic.args) == length(actual.args) || return false
    for i in eachindex(generic.args)
        _matches_const_instance(generic.args[i], actual.args[i], env) || return false
    end
    return true
end

_mk_var_raw(name::String, ty::HolType) = Variable(_RAW, name, ty)
_mk_const_raw(name::String, ty::HolType) = Constant(_RAW, name, ty)
_mk_comb_raw(f::Term, a::Term) = Application(_RAW, f, a)
_mk_abs_raw(v::Term, b::Term) = Abstraction(_RAW, v, b)

function Variable(name::AbstractString, ty::HolType)
    is_exact_type(ty) ||
        throw(ArgumentError("Variable: type must be a concrete kernel type"))
    return _mk_var_raw(String(name), ty)
end

function Constant(name::AbstractString, ty::HolType)
    is_exact_type(ty) ||
        throw(ArgumentError("Constant: type must be a concrete kernel type"))
    s = String(name)
    gen = _lookup_const_type(s)
    gen === nothing && throw(HolError("mk_const: not a constant name"))
    _matches_const_instance(gen, ty, Dict{String,HolType}()) ||
        throw(HolError("mk_const: invalid instantiation of constant " * s))
    return _mk_const_raw(s, ty)
end

function Application(fn::Term, arg::Term)
    is_exact_term(fn) && is_exact_term(arg) ||
        throw(ArgumentError("Application: arguments must be concrete kernel terms"))
    return mk_comb((fn, arg))
end

function Abstraction(binder::Term, body::Term)
    is_exact_term(binder) && is_exact_term(body) ||
        throw(ArgumentError("Abstraction: arguments must be concrete kernel terms"))
    binder isa Variable || throw(HolError("mk_abs: not a variable"))
    return _mk_abs_raw(binder, body)
end

constants() = _THE_TERM_CONSTANTS.contents
function get_const_type(s::AbstractString)
    t = _lookup_const_type(String(s))
    t === nothing && throw(HolError("find"))
    return t
end
function _declare_constant!(name::String, ty::HolType)
    _reject_precompile_extension!("new_constant")
    _lookup_const_type(name) !== nothing &&
        throw(HolError("new_constant: constant " * name * " has already been declared"))
    _THE_TERM_CONSTANTS.contents = PCons((name, ty), _THE_TERM_CONSTANTS.contents)
    ()
end
new_constant(name::AbstractString, ty::HolType) =
    _declare_constant!(String(name), ty)
new_constant(pair::Tuple{<:AbstractString,HolType}) =
    new_constant(pair[1], pair[2])

function type_of(t::Term)
    is_exact_term(t) ||
        throw(ArgumentError("type_of expects a concrete kernel term"))
    if t isa Variable
        return t.ty
    elseif t isa Constant
        return t.ty
    elseif t isa Abstraction
        t.binder isa Variable || throw(HolError("type_of: malformed abstraction"))
        return _mk_type_raw("fun", (t.binder.ty, type_of(t.body)))
    else
        ft = type_of(t.fn)
        if ft isa TypeApplication && ft.name == "fun" && length(ft.args) == 2
            return ft.args[2]
        end
        throw(HolError("type_of: ill-typed application"))
    end
end

function mk_var(pair::Tuple)
    length(pair) == 2 || throw(ArgumentError("mk_var expects (name, type)"))
    name, ty = pair
    return Variable(name, ty)
end

function mk_const(name::AbstractString, theta::PList)
    s = String(name)
    uty = _lookup_const_type(s)
    uty === nothing && throw(HolError("mk_const: not a constant name"))
    return _mk_const_raw(s, _type_subst(theta, uty))
end
function mk_const(pair::Tuple)
    length(pair) == 2 || throw(ArgumentError("mk_const expects (name, substitutions)"))
    return mk_const(pair[1], pair[2])
end
mk_const(pair::Tuple{<:AbstractString,PList}) = mk_const(pair[1], pair[2])

function mk_abs(pair::Tuple)
    length(pair) == 2 || throw(ArgumentError("mk_abs expects (binder, body)"))
    return Abstraction(pair[1], pair[2])
end

function mk_comb(pair::Tuple)
    length(pair) == 2 || throw(ArgumentError("mk_comb expects (function, argument)"))
    f, a = pair
    (is_exact_term(f) && is_exact_term(a)) ||
        throw(ArgumentError("mk_comb: arguments must be concrete kernel terms"))
    ft = type_of(f)
    if ft isa TypeApplication && ft.name == "fun" && length(ft.args) == 2 &&
       _compare_type(ft.args[1], type_of(a)) == 0
        return _mk_comb_raw(f, a)
    end
    throw(HolError("mk_comb: types do not agree"))
end

function dest_var(t::Term)
    t isa Variable || throw(HolError("dest_var: not a variable"))
    return (t.name, t.ty)
end
function dest_const(t::Term)
    t isa Constant || throw(HolError("dest_const: not a constant"))
    return (t.name, t.ty)
end
function dest_comb(t::Term)
    t isa Application || throw(HolError("dest_comb: not a combination"))
    return (t.fn, t.arg)
end
function dest_abs(t::Term)
    t isa Abstraction || throw(HolError("dest_abs: not an abstraction"))
    return (t.binder, t.body)
end

is_var(t) = t isa Variable
is_const(t) = t isa Constant
is_abs(t) = t isa Abstraction
is_comb(t) = t isa Application

function rator(t::Term)
    t isa Application || throw(HolError("rator: Not a combination"))
    return t.fn
end
function rand(t::Term)
    t isa Application || throw(HolError("rand: Not a combination"))
    return t.arg
end

const _EQ_CONST_NAME = "="

function _safe_mk_eq(l::Term, r::Term)
    ty = type_of(l)
    eqty = _mk_type_raw("fun", (ty, _mk_type_raw("fun", (ty, bool_ty))))
    eq = _mk_const_raw("=", eqty)
    return _mk_comb_raw(_mk_comb_raw(eq, l), r)
end

function dest_eq(t::Term)
    if t isa Application && t.fn isa Application &&
       t.fn.fn isa Constant && t.fn.fn.name == "="
        return (t.fn.arg, t.arg)
    end
    throw(HolError("dest_eq"))
end
is_eq(t::Term) =
    t isa Application && t.fn isa Application &&
    t.fn.fn isa Constant && t.fn.fn.name == "="

# -----------------------------------------------------------------------------
# Free variables, substitution and instantiation.
# -----------------------------------------------------------------------------

function frees(t::Term)
    is_exact_term(t) || throw(ArgumentError("frees expects a concrete kernel term"))
    if t isa Variable
        return plist([t])
    elseif t isa Constant
        return NIL
    elseif t isa Abstraction
        return _subtract_list(frees(t.body), plist([t.binder]))
    else
        return _union_list(frees(t.fn), frees(t.arg))
    end
end

function freesl(ts::PList)
    vals = Any[]
    while ts isa PCons
        push!(vals, frees(ts.head))
        ts = ts.tail
    end
    acc = NIL
    for i in length(vals):-1:1
        acc = _union_list(vals[i], acc)
    end
    return acc
end
freesl(ts::AbstractVector) = freesl(plist(ts))

function freesin(acc::PList, t::Term)
    is_exact_term(t) || throw(ArgumentError("freesin expects a concrete kernel term"))
    if t isa Variable
        return _mem(t, acc)
    elseif t isa Constant
        return true
    elseif t isa Abstraction
        return freesin(PCons(t.binder, acc), t.body)
    else
        return freesin(acc, t.fn) && freesin(acc, t.arg)
    end
end

function vfree_in(v::Term, t::Term)
    if t isa Abstraction
        return ml_compare(v, t.binder) != 0 && vfree_in(v, t.body)
    elseif t isa Application
        return vfree_in(v, t.fn) || vfree_in(v, t.arg)
    else
        return ml_compare(t, v) == 0
    end
end

function type_vars_in_term(t::Term)
    is_exact_term(t) || throw(ArgumentError("type_vars_in_term expects a kernel term"))
    if t isa Variable || t isa Constant
        return tyvars(t.ty)
    elseif t isa Abstraction
        b = t.binder
        b isa Variable || throw(HolError("type_vars_in_term: malformed abstraction"))
        return _union_list(tyvars(b.ty), type_vars_in_term(t.body))
    else
        return _union_list(type_vars_in_term(t.fn), type_vars_in_term(t.arg))
    end
end

function variant(avoid::PList, v::Term)
    while true
        found = false
        l = avoid
        while l isa PCons
            if vfree_in(v, l.head)
                found = true
                break
            end
            l = l.tail
        end
        !found && return v
        v isa Variable || throw(HolError("variant: not a variable"))
        v = _mk_var_raw(v.name * "'", v.ty)
    end
end
variant(avoid::AbstractVector, v::Term) = variant(plist(avoid), v)

function _validate_vsubst(theta::PList)
    l = theta
    while l isa PCons
        e = l.head
        (e isa Tuple && length(e) == 2) ||
            throw(HolError("vsubst: Bad substitution list"))
        t, x = e[1], e[2]
        (x isa Variable && is_exact_term(t)) ||
            throw(HolError("vsubst: Bad substitution list"))
        _compare_type(type_of(t), x.ty) == 0 ||
            throw(HolError("vsubst: Bad substitution list"))
        l = l.tail
    end
end

# Reuse the substitution unchanged when the binder shadows no target.
function _without_binder(ilist::PList, v::Variable)
    l = ilist
    while l isa PCons
        if ml_compare(l.head[2], v) == 0
            kept = Any[]
            while ilist isa PCons
                ml_compare(ilist.head[2], v) == 0 || push!(kept, ilist.head)
                ilist = ilist.tail
            end
            return plist(kept)
        end
        l = l.tail
    end
    return ilist
end

function _vsubst_inner(ilist::PList, tm::Term)
    is_exact_term(tm) || throw(ArgumentError("vsubst expects a concrete kernel term"))
    if tm isa Variable
        return _rev_assocd(tm, ilist, tm)
    elseif tm isa Constant
        return tm
    elseif tm isa Application
        s = _vsubst_inner(ilist, tm.fn)
        t = _vsubst_inner(ilist, tm.arg)
        return (s === tm.fn && t === tm.arg) ? tm : _mk_comb_raw(s, t)
    else
        v = tm.binder
        v isa Variable || throw(HolError("vsubst: malformed abstraction"))
        filtered = _without_binder(ilist, v)
        filtered isa PNil && return tm
        s = tm.body
        s2 = _vsubst_inner(filtered, s)
        s2 === s && return tm
        capture = false
        l = filtered
        while l isa PCons
            e = l.head
            t, x = e[1], e[2]
            if vfree_in(v, t) && vfree_in(x, s)
                capture = true
                break
            end
            l = l.tail
        end
        if capture
            v2 = variant(plist([s2]), v)
            newilist = PCons((v2, v), filtered)
            return _mk_abs_raw(v2, _vsubst_inner(newilist, s))
        else
            return _mk_abs_raw(v, s2)
        end
    end
end

function _vsubst_fun(theta::PList)
    theta isa PList || throw(ArgumentError("vsubst expects a substitution list"))
    theta isa PNil && return identity
    _validate_vsubst(theta)
    return tm -> _vsubst_inner(theta, tm)
end
vsubst(theta::PList, tm::Term) = _vsubst_fun(theta)(tm)
vsubst(theta::PList) = _vsubst_fun(theta)

struct _Clash <: Exception
    term::Term
end

function _inst(env::PList, tyin::PList, tm::Term)
    is_exact_term(tm) || throw(ArgumentError("inst expects a concrete kernel term"))
    if tm isa Variable
        ty2 = _type_subst(tyin, tm.ty)
        tm2 = ty2 === tm.ty ? tm : _mk_var_raw(tm.name, ty2)
        if ml_compare(_rev_assocd(tm2, env, tm), tm) == 0
            return tm2
        end
        throw(_Clash(tm2))
    elseif tm isa Constant
        ty2 = _type_subst(tyin, tm.ty)
        return ty2 === tm.ty ? tm : _mk_const_raw(tm.name, ty2)
    elseif tm isa Application
        f = _inst(env, tyin, tm.fn)
        x = _inst(env, tyin, tm.arg)
        return (f === tm.fn && x === tm.arg) ? tm : _mk_comb_raw(f, x)
    else
        y = tm.binder
        y isa Variable || throw(HolError("inst: malformed abstraction"))
        y2 = _inst(NIL, tyin, y)
        env2 = PCons((y, y2), env)
        try
            t2 = _inst(env2, tyin, tm.body)
            return (y2 === y && t2 === tm.body) ? tm : _mk_abs_raw(y2, t2)
        catch e
            e isa _Clash || rethrow()
            w2 = e.term
            ml_compare(w2, y2) == 0 || rethrow()
            ifrees = NIL
            fs = frees(tm.body)
            vals = Any[]
            while fs isa PCons
                push!(vals, _inst(NIL, tyin, fs.head))
                fs = fs.tail
            end
            for i in length(vals):-1:1
                ifrees = PCons(vals[i], ifrees)
            end
            y3 = variant(ifrees, y2)
            y3 isa Variable || throw(HolError("inst: variant did not return a variable"))
            z = _mk_var_raw(y3.name, y.ty)
            subst = _vsubst_fun(plist([(z, y)]))
            return _inst(env, tyin, _mk_abs_raw(z, subst(tm.body)))
        end
    end
end

function _inst_fun(theta::PList)
    theta isa PList || throw(ArgumentError("inst expects a type substitution list"))
    theta isa PNil && return identity
    return tm -> _inst(NIL, theta, tm)
end
inst(theta::PList, tm::Term) = _inst_fun(theta)(tm)
inst(theta::PList) = _inst_fun(theta)
vfree_in(v::Term) = t -> vfree_in(v, t)
freesin(acc::PList) = t -> freesin(acc, t)

# -----------------------------------------------------------------------------
# Alpha-order equivalence, hypothesis sorting and use.
# -----------------------------------------------------------------------------

function _ordav(env::PList, x1::Term, x2::Term)::Int
    l = env
    while l isa PCons
        t1, t2 = l.head
        if ml_compare(x1, t1) == 0
            return ml_compare(x2, t2) == 0 ? 0 : -1
        elseif ml_compare(x2, t2) == 0
            return 1
        end
        l = l.tail
    end
    return _compare_term(x1, x2)
end

_alpha_tag(t::Term) = t isa Constant ? 0 : (t isa Variable ? 1 :
                      (t isa Application ? 2 : 3))

function _orda(env::PList, t1::Term, t2::Term)::Int
    if t1 === t2
        allsame = true
        l = env
        while l isa PCons
            if ml_compare(l.head[1], l.head[2]) != 0
                allsame = false
                break
            end
            l = l.tail
        end
        allsame && return 0
    end
    if t1 isa Variable && t2 isa Variable
        return _ordav(env, t1, t2)
    elseif t1 isa Constant && t2 isa Constant
        return _compare_term(t1, t2)
    elseif t1 isa Application && t2 isa Application
        c = _orda(env, t1.fn, t2.fn)
        return c != 0 ? c : _orda(env, t1.arg, t2.arg)
    elseif t1 isa Abstraction && t2 isa Abstraction
        b1, b2 = t1.binder, t2.binder
        (b1 isa Variable && b2 isa Variable) ||
            throw(HolError("alphaorder: malformed abstraction"))
        c = _compare_type(b1.ty, b2.ty)
        return c != 0 ? c : _orda(PCons((b1, b2), env), t1.body, t2.body)
    end
    ta, tb = _alpha_tag(t1), _alpha_tag(t2)
    if ta == tb
        # Equal tags not matched above cannot arise for concrete terms.
        return 0
    end
    return _ocmp_int(ta, tb)
end

alphaorder(t1::Term, t2::Term) = _orda(NIL, t1, t2)
alphaorder(t1::Term) = t2 -> _orda(NIL, t1, t2)
aconv(s::Term, t::Term) = _orda(NIL, s, t) == 0

function _term_union(a::Tuple, b::Tuple)
    # Hypothesis tuple lengths vary with the proof, not the merge algorithm.
    @nospecialize a b
    isempty(a) && return b
    isempty(b) && return a
    h1, h2 = a[1], b[1]
    t1, t2 = Base.tail(a), Base.tail(b)
    c = _orda(NIL, h1, h2)
    if c == 0
        return (h1, _term_union(t1, t2)...)
    elseif c < 0
        return (h1, _term_union(t1, b)...)
    else
        return (h2, _term_union(a, t2)...)
    end
end

function _term_remove(t::Term, l::Tuple)
    @nospecialize l
    isempty(l) && return l
    s = l[1]
    ss = Base.tail(l)
    c = _orda(NIL, t, s)
    if c > 0
        ss2 = _term_remove(t, ss)
        return ss2 === ss ? l : (s, ss2...)
    elseif c == 0
        return ss
    else
        return l
    end
end

function _term_image(f, l::Tuple)
    @nospecialize l
    if isempty(l)
        return l
    end
    h = l[1]; t = Base.tail(l)
    h2 = f(h)
    t2 = _term_image(f, t)
    if h2 === h && t2 === t
        return l
    end
    return _term_union((h2,), t2)
end
_term_image(f, l::PList) = _term_image(f, Tuple(pvector(l)))

function term_union(a, b)
    _term_union(a isa PList ? Tuple(pvector(a)) : Tuple(a),
                b isa PList ? Tuple(pvector(b)) : Tuple(b))
end
term_remove(t::Term, l) =
    _term_remove(t, l isa PList ? Tuple(pvector(l)) : Tuple(l))
term_image(f, l) =
    _term_image(f, l isa PList ? Tuple(pvector(l)) : Tuple(l))

# -----------------------------------------------------------------------------
# Theorems and checked rules. Only inner constructors below may invoke new.
# -----------------------------------------------------------------------------

struct Theorem
    hyps::Tuple
    concl::Term

    function Theorem(::Val{:REFL}, tm::Term)
        is_exact_term(tm) || throw(ArgumentError("REFL expects a concrete kernel term"))
        return new((), _safe_mk_eq(tm, tm))
    end

    function Theorem(::Val{:TRANS}, th1::Theorem, th2::Theorem)
        c1, c2 = th1.concl, th2.concl
        ok = c1 isa Application && c1.fn isa Application &&
             c1.fn.fn isa Constant && c1.fn.fn.name == "=" &&
             c2 isa Application && c2.fn isa Application &&
             c2.fn.fn isa Constant && c2.fn.fn.name == "="
        if ok
            eql, m1 = c1.fn, c1.arg
            m2, r = c2.fn.arg, c2.arg
            if _orda(NIL, m1, m2) == 0
                return new(_term_union(th1.hyps, th2.hyps), _mk_comb_raw(eql, r))
            end
        end
        throw(HolError("TRANS"))
    end

    function Theorem(::Val{:MK_COMB}, pair::Tuple)
        length(pair) == 2 || throw(HolError("MK_COMB: not both equations"))
        th1, th2 = pair[1], pair[2]
        (th1 isa Theorem && th2 isa Theorem) ||
            throw(HolError("MK_COMB: not both equations"))
        c1, c2 = th1.concl, th2.concl
        ok = c1 isa Application && c1.fn isa Application &&
             c1.fn.fn isa Constant && c1.fn.fn.name == "=" &&
             c2 isa Application && c2.fn isa Application &&
             c2.fn.fn isa Constant && c2.fn.fn.name == "="
        ok || throw(HolError("MK_COMB: not both equations"))
        l1, r1 = (c1::Application).fn.arg, c1.arg
        l2, r2 = (c2::Application).fn.arg, c2.arg
        rt = type_of(r1)
        if rt isa TypeApplication && rt.name == "fun" && length(rt.args) == 2 &&
           _compare_type(rt.args[1], type_of(r2)) == 0
            hyps = _term_union(th1.hyps, th2.hyps)
            return new(hyps, _safe_mk_eq(_mk_comb_raw(l1, l2), _mk_comb_raw(r1, r2)))
        end
        throw(HolError("MK_COMB: types do not agree"))
    end

    function Theorem(::Val{:ABS}, v::Term, th::Theorem)
        if v isa Variable && th.concl isa Application &&
           th.concl.fn isa Application && th.concl.fn.fn isa Constant &&
           th.concl.fn.fn.name == "="
            l, r = th.concl.fn.arg, th.concl.arg
            blocked = false
            for h in th.hyps
                if vfree_in(v, h)
                    blocked = true
                    break
                end
            end
            !blocked && return new(th.hyps, _safe_mk_eq(_mk_abs_raw(v, l), _mk_abs_raw(v, r)))
        end
        throw(HolError("ABS"))
    end

    function Theorem(::Val{:BETA}, tm::Term)
        is_exact_term(tm) || throw(HolError("BETA: not a trivial beta-redex"))
        if tm isa Application && tm.fn isa Abstraction &&
           ml_compare(tm.arg, tm.fn.binder) == 0
            return new((), _safe_mk_eq(tm, tm.fn.body))
        end
        throw(HolError("BETA: not a trivial beta-redex"))
    end

    function Theorem(::Val{:ASSUME}, tm::Term)
        is_exact_term(tm) || throw(HolError("ASSUME: not a proposition"))
        _compare_type(type_of(tm), bool_ty) == 0 ||
            throw(HolError("ASSUME: not a proposition"))
        return new((tm,), tm)
    end

    function Theorem(::Val{:EQ_MP}, eqth::Theorem, th::Theorem)
        eq = eqth.concl
        if eq isa Application && eq.fn isa Application &&
           eq.fn.fn isa Constant && eq.fn.fn.name == "="
            l, r = eq.fn.arg, eq.arg
            if _orda(NIL, l, th.concl) == 0
                return new(_term_union(eqth.hyps, th.hyps), r)
            end
        end
        throw(HolError("EQ_MP"))
    end

    function Theorem(::Val{:DEDUCT_ANTISYM_RULE}, th1::Theorem, th2::Theorem)
        c1, c2 = th1.concl, th2.concl
        a1 = _term_remove(c2, th1.hyps)
        a2 = _term_remove(c1, th2.hyps)
        return new(_term_union(a1, a2), _safe_mk_eq(c1, c2))
    end

    function Theorem(::Val{:INST_TYPE}, theta::PList, th::Theorem)
        instf = _inst_fun(theta)
        hyps = _term_image(instf, th.hyps)
        concl = instf(th.concl)
        return new(hyps, concl)
    end

    function Theorem(::Val{:INST}, theta::PList, th::Theorem)
        instf = _vsubst_fun(theta)
        hyps = _term_image(instf, th.hyps)
        concl = instf(th.concl)
        return new(hyps, concl)
    end

    function Theorem(::Val{:AXIOM}, tm::Term)
        _reject_precompile_extension!("new_axiom")
        is_exact_term(tm) || throw(HolError("new_axiom: Not a proposition"))
        _compare_type(type_of(tm), bool_ty) == 0 ||
            throw(HolError("new_axiom: Not a proposition"))
        th = new((), tm)
        _THE_AXIOMS.contents = PCons(th, _THE_AXIOMS.contents)
        return th
    end

    function Theorem(::Val{:DEFINITION}, tm::Term)
        is_exact_term(tm) || throw(HolError("new_basic_definition"))
        if tm isa Application && tm.fn isa Application &&
           tm.fn.fn isa Constant && tm.fn.fn.name == "="
            lhs, r = tm.fn.arg, tm.arg
            if lhs isa Variable
                cname, ty = lhs.name, lhs.ty
                fr = frees(r)
                if !(fr isa PNil)
                    names = String[]
                    l = fr
                    while l isa PCons
                        v = l.head
                        v isa Variable && push!(names, v.name)
                        l = l.tail
                    end
                    throw(HolError("new_definition: term not closed: " *
                                   join(names, ", ")))
                end
                _subset(type_vars_in_term(r), tyvars(ty)) ||
                    throw(HolError("new_definition: Type variables not reflected in constant"))
                _compare_type(type_of(r), ty) == 0 ||
                    throw(HolError("new_definition: RHS type mismatch"))
                _declare_constant!(cname, ty)
                c = _mk_const_raw(cname, ty)
                dth = new((), _safe_mk_eq(c, r))
                _THE_DEFINITIONS.contents = PCons(dth, _THE_DEFINITIONS.contents)
                return dth
            elseif lhs isa Constant
                throw(HolError("new_basic_definition: '" * lhs.name * "' is already defined"))
            end
        end
        throw(HolError("new_basic_definition"))
    end

    function Theorem(::Val{:TYPE_DEF}, tyname::AbstractString, names::Tuple,
                     th::Theorem)
        isempty(names) && throw(HolError("new_basic_type_definition"))
        length(names) == 2 || throw(HolError("new_basic_type_definition"))
        tyname_s = String(tyname)
        absname = String(names[1])
        repname = String(names[2])
        if _lookup_const_type(absname) !== nothing || _lookup_const_type(repname) !== nothing ||
           absname == repname
            throw(HolError("new_basic_type_definition: Constant(s) already in use"))
        end
        isempty(th.hyps) ||
            throw(HolError("new_basic_type_definition: Assumptions in theorem"))
        c = th.concl
        (c isa Application) ||
            throw(HolError("new_basic_type_definition: Not a combination"))
        P, x = c.fn, c.arg
        frees(P) isa PNil ||
            throw(HolError("new_basic_type_definition: Predicate is not closed"))
        _lookup_type_arity(tyname_s) === nothing ||
            throw(HolError("new_basic_type_definition: Type already defined"))
        pty = type_of(P)
        (pty isa TypeApplication && pty.name == "fun" && length(pty.args) == 2 &&
         _compare_type(pty.args[2], bool_ty) == 0) ||
            throw(HolError("new_basic_type_definition: Not a predicate"))
        tyvarslist = Any[]
        l = type_vars_in_term(P)
        while l isa PCons
            push!(tyvarslist, l.head)
            l = l.tail
        end
        sort!(tyvarslist; lt = (a, b) -> _compare_type(a, b) < 0)
        atyv = _mk_type_raw(tyname_s, Tuple(tyvarslist))
        rty = type_of(x)
        absty = _mk_fun_ty_raw(rty, atyv)
        repty = _mk_fun_ty_raw(atyv, rty)
        abs = _mk_const_raw(absname, absty)
        rep = _mk_const_raw(repname, repty)
        a = _mk_var_raw("a", atyv)
        r = _mk_var_raw("r", rty)
        aty_ = a.ty
        rr = _fun_parts(rep.ty)
        aa = _fun_parts(abs.ty)
        (rr !== nothing && aa !== nothing &&
         _compare_type(rr[1], aty_) == 0 &&
         _compare_type(rr[2], aa[1]) == 0 &&
         _compare_type(aa[2], aty_) == 0) ||
            throw(HolError("new_basic_type_definition"))
        fr = frees(P)
        fr isa PNil || throw(HolError("new_basic_type_definition: Predicate is not closed"))
        pt = type_of(P)
        if !(pt isa TypeApplication && pt.name == "fun" && length(pt.args) == 2 &&
             _compare_type(pt.args[1], rty) == 0 &&
             _compare_type(pt.args[2], bool_ty) == 0)
            throw(HolError("new_basic_type_definition: Not a predicate"))
        end
        th1 = new((), _safe_mk_eq(_mk_comb_raw(abs, _mk_comb_raw(rep, a)), a))
        lhs = _mk_comb_raw(P, r)
        rhs = _safe_mk_eq(_mk_comb_raw(rep, _mk_comb_raw(abs, r)), r)
        th2 = new((), _safe_mk_eq(lhs, rhs))
        _declare_type!(tyname_s, length(tyvarslist))
        _declare_constant!(absname, absty)
        _declare_constant!(repname, repty)
        push!(_TYPE_DEFINITION_RULES, th1, th2)
        return (th1, th2)
    end
end

function _fun_parts(t::HolType)
    if t isa TypeApplication && t.name == "fun" && length(t.args) == 2
        return (t.args[1], t.args[2])
    end
    return nothing
end

# Preserve the two checked results of each type extension for proof search.
# HOL Light's definitions() only exposes constant definitions.
const _TYPE_DEFINITION_RULES = Theorem[]
const _THE_AXIOMS = MLRef(NIL)
const _THE_DEFINITIONS = MLRef(NIL)

axioms() = _THE_AXIOMS.contents
definitions() = _THE_DEFINITIONS.contents

function new_axiom(tm::Term)
    return Theorem(Val(:AXIOM), tm)
end

function new_basic_definition(tm::Term)
    return Theorem(Val(:DEFINITION), tm)
end

function _frees_names(l::PList)
    names = String[]
    while l isa PCons
        v = l.head
        v isa Variable && push!(names, v.name)
        l = l.tail
    end
    names
end

new_basic_type_definition(tyname::AbstractString, names::Tuple, th::Theorem) =
    Theorem(Val(:TYPE_DEF), tyname, names, th)
new_basic_type_definition(tyname::AbstractString, absname::AbstractString,
                          repname::AbstractString, th::Theorem) =
    new_basic_type_definition(tyname, (absname, repname), th)

# -----------------------------------------------------------------------------
# Sequent interface.
# -----------------------------------------------------------------------------

hyp(th::Theorem) = plist(collect(th.hyps))
concl(th::Theorem) = th.concl
dest_thm(th::Theorem) = (plist(collect(th.hyps)), th.concl)
Base.:(==)(a::Theorem, b::Theorem) =
    length(a.hyps) == length(b.hyps) &&
    all(i -> a.hyps[i] == b.hyps[i], eachindex(a.hyps)) &&
    a.concl == b.concl
Base.isequal(a::Theorem, b::Theorem) = a == b
function Base.hash(th::Theorem, h::UInt)
    h = hash(:Theorem, hash(th.concl, h))
    for t in th.hyps
        h = hash(t, h)
    end
    return h
end
function ml_compare(a::Theorem, b::Theorem)::Int
    @nospecialize a
    @nospecialize b
    a === b && return 0
    na = length(a.hyps)
    nb = length(b.hyps)
    for i in 1:min(na, nb)
        c = ml_compare(a.hyps[i], b.hyps[i])
        c == 0 || return c
    end
    na == nb || return na < nb ? -1 : 1
    return ml_compare(a.concl, b.concl)
end
ml_equal(a::Theorem, b::Theorem) = ml_compare(a, b) == 0
function ml_hash_rec(th::Theorem)::Int
    h = ml_hash_rec(th.hyps)
    return mod(h * 1000003 + ml_hash_rec(th.concl), 0x3fffffff)
end
equals_thm(th1::Theorem, th2::Theorem) = th1 == th2

REFL(tm::Term) = Theorem(Val(:REFL), tm)
TRANS(th1::Theorem, th2::Theorem) = Theorem(Val(:TRANS), th1, th2)
TRANS(th1::Theorem) = th2 -> Theorem(Val(:TRANS), th1, th2)
MK_COMB(pair::Tuple) = Theorem(Val(:MK_COMB), pair)
ABS(v::Term, th::Theorem) = Theorem(Val(:ABS), v, th)
ABS(v::Term) = th -> Theorem(Val(:ABS), v, th)
BETA(tm::Term) = Theorem(Val(:BETA), tm)
ASSUME(tm::Term) = Theorem(Val(:ASSUME), tm)
EQ_MP(eqth::Theorem, th::Theorem) = Theorem(Val(:EQ_MP), eqth, th)
EQ_MP(eqth::Theorem) = th -> Theorem(Val(:EQ_MP), eqth, th)
DEDUCT_ANTISYM_RULE(th1::Theorem, th2::Theorem) =
    Theorem(Val(:DEDUCT_ANTISYM_RULE), th1, th2)
DEDUCT_ANTISYM_RULE(th1::Theorem) = th2 -> Theorem(Val(:DEDUCT_ANTISYM_RULE), th1, th2)
INST_TYPE(theta::PList, th::Theorem) = Theorem(Val(:INST_TYPE), theta, th)
INST_TYPE(theta::PList) = th -> Theorem(Val(:INST_TYPE), theta, th)
INST(theta::PList, th::Theorem) = Theorem(Val(:INST), theta, th)
INST(theta::PList) = th -> Theorem(Val(:INST), theta, th)
