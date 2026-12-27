# =============================================================================
# Integration glue between the handwritten runtime, stdlib, Format, Bignum,
# and the handwritten kernel.  Included into module `Port` after kernel.jl.
# =============================================================================

# Shared partial applications for generated binary and ternary functions.
# Do not specialize a new closure type on every captured parser or tactic.
struct _Bound2 <: Function
    f
    a
    _Bound2(@nospecialize(f), @nospecialize(a)) = new(f, a)
end
struct _Bound3 <: Function
    f
    a
    _Bound3(@nospecialize(f), @nospecialize(a)) = new(f, a)
end
struct _Bound3Pair <: Function
    f
    a
    b
    _Bound3Pair(@nospecialize(f), @nospecialize(a), @nospecialize(b)) = new(f, a, b)
end
(p::_Bound2)(@nospecialize(x)) = p.f(p.a, x)
(p::_Bound3)(@nospecialize(x)) = _Bound3Pair(p.f, p.a, x)
(p::_Bound3Pair)(@nospecialize(x)) = p.f(p.a, p.b, x)

# Generic unary-curried wrappers for raw Julia multi-argument runtime helpers.
struct CurriedCall
    f
    arity::Int
end
struct PartialCall
    f
    args::Tuple
    remaining::Int
end

ml_curried(f, arity::Int) = (@nospecialize f; CurriedCall(f, arity))
function (c::CurriedCall)(x)
    @nospecialize x
    c.arity <= 1 && return c.f(x)
    return PartialCall(c.f, (x,), c.arity - 1)
end
function (p::PartialCall)(x)
    @nospecialize x
    args = (p.args..., x)
    if p.remaining <= 1
        return p.f(args...)
    end
    return PartialCall(p.f, args, p.remaining - 1)
end

# -----------------------------------------------------------------------------
# Additional standard-library helpers referenced by generated code.
# -----------------------------------------------------------------------------

ml_bool_and(a::Bool, b::Bool) = a && b
ml_bool_or(a::Bool, b::Bool) = a || b
ml_list_cons(x, l::PList) = PCons(x, l)
ml_list_is_empty(l::PList) = l isa PNil
ml_gc_get(_) = nothing
ml_gc_set(_) = nothing
ml_sys_catch_break(_) = nothing
ml_string_from_bytes(v::Vector{UInt8}) = String(copy(v))

# Buffers implement Julia's IO interface so Format can print into them.
Base.isopen(::MLBuffer) = true
Base.close(::MLBuffer) = nothing
Base.flush(::MLBuffer) = nothing
function Base.write(b::MLBuffer, x::UInt8)
    push!(b.data, x)
    return 1
end
function Base.unsafe_write(b::MLBuffer, p::Ptr{UInt8}, n::UInt)
    nint = Int(n)
    old = length(b.data)
    resize!(b.data, old + nint)
    unsafe_copyto!(pointer(b.data, old + 1), p, nint)
    return nint
end
function Base.write(b::MLBuffer, s::Union{SubString{String},String})
    str = String(s)
    append!(b.data, codeunits(str))
    return ncodeunits(str)
end
Base.write(b::MLBuffer, s::AbstractString) = (append!(b.data, codeunits(String(s))); ncodeunits(String(s)))

# -----------------------------------------------------------------------------
# Format wrappers for the non-pp and missing standard API.
# -----------------------------------------------------------------------------

ml_format_formatter_of_buffer(b::MLBuffer) = MLFormatter(b)
ml_format_formatter_of_out_channel(ch) = MLFormatter(ch isa MLOutChannel ? ch.io : _pp_channel(ch))
ml_format_formatter_of_out_channel(ch::MLOutChannel) = MLFormatter(ch.io)
ml_format_stdbuf(other...) = ml_format_std_formatter()
stdfmt() = ml_format_std_formatter()
ml_format_print_text(s::String) = ml_format_pp_print_text(stdfmt(), s)
ml_format_print_break(spaces::Int, offset::Int) = ml_format_pp_print_break(stdfmt(), spaces, offset)
ml_format_pp_print_float(f::MLFormatter, x) = ml_format_pp_print_string(f, ml_string_of_float(Float64(x)))

# -----------------------------------------------------------------------------
# Kernel glue: unit-argument methods, hash methods, Match_failure, tyargs list.
# -----------------------------------------------------------------------------

types(::Nothing) = invoke(types, Tuple{})
axioms(::Nothing) = invoke(axioms, Tuple{})
definitions(::Nothing) = invoke(definitions, Tuple{})

function mk_eq(pair::Tuple)
    length(pair) == 2 || throw(HolError("mk_eq"))
    l, r = pair
    (l isa Term && r isa Term) || throw(HolError("mk_eq"))
    try
        _compare_type(type_of(r), type_of(l)) == 0 ||
            throw(HolError("mk_eq: types do not agree"))
        return _safe_mk_eq(l, r)
    catch e
        e isa MLException || rethrow()
        throw(HolError("mk_eq"))
    end
end

ml_tyarg_list(t::TypeApplication) = plist(collect(t.args))

struct Match_failure <: MLException
    file::String
    line::Int
    col::Int
end
Match_failure(file::AbstractString, line::Integer, col::Integer) =
    Match_failure(String(file), Int(line), Int(col))
struct Stack_overflow <: MLException end
struct Exit <: MLException end

function ml_hash_rec(t::HolType)::Int
    if t isa TypeVariable
        h = 101
        for b in codeunits(t.name)
            h = mod(h * 31 + Int(b), 0x3fffffff)
        end
        return h
    else
        h = 103
        for b in codeunits(t.name)
            h = mod(h * 31 + Int(b), 0x3fffffff)
        end
        for a in t.args
            h = mod(h * 1000003 + ml_hash_rec(a), 0x3fffffff)
        end
        return h
    end
end

function ml_hash_rec(t::Term)::Int
    h = 107
    if t isa Variable
        for b in codeunits(t.name); h = mod(h * 31 + Int(b), 0x3fffffff); end
        return mod(h * 1000003 + ml_hash_rec(t.ty), 0x3fffffff)
    elseif t isa Constant
        h = 109
        for b in codeunits(t.name); h = mod(h * 31 + Int(b), 0x3fffffff); end
        return mod(h * 1000003 + ml_hash_rec(t.ty), 0x3fffffff)
    elseif t isa Application
        return mod(ml_hash_rec(t.fn) * 1000003 + ml_hash_rec(t.arg), 0x3fffffff)
    else
        return mod(ml_hash_rec(t.binder) * 1000003 + ml_hash_rec(t.body), 0x3fffffff)
    end
end

ml_hash(t::HolType) = ml_hash_rec(t) & 0x3fffffff
ml_hash(t::Term) = ml_hash_rec(t) & 0x3fffffff
ml_hash(t::Theorem) = ml_hash_rec(t) & 0x3fffffff
