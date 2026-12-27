# =============================================================================
# Runtime support for the hand-ported HOL Light kernel and generated layers.
#
# Translations and generated code are derived from HOL Light at
# 2363e2280b480f751c65f1f1975070b42eec37a2.
# Copyright University of Cambridge 1998; John Harrison 1998-2024;
# Juneyoung Lee 2024. Distributed under the upstream LICENSE retained at the
# repository root. See LICENSE for the complete notice.
# =============================================================================

# Set by `Port.__init__` while Julia precompiles a dependent package; theory
# extensions are rejected then because they would not survive in its image.
const _PRECOMPILING_DEPENDENT = Ref{Bool}(false)

abstract type MLException <: Exception end

struct HolError <: MLException
    message::String
end
HolError(message::AbstractString) = HolError(String(message))
Base.showerror(io::IO, e::HolError) = print(io, "Failure(", repr(e.message), ")")

struct Not_found <: MLException end
struct Unchanged <: MLException end
struct Division_by_zero <: MLException end
struct Z_Overflow <: MLException end
struct Invalid_argument <: MLException
    message::String
end
Base.showerror(io::IO, e::Invalid_argument) = print(io, "Invalid_argument(", repr(e.message), ")")
struct Sys_error <: MLException
    message::String
end
Base.showerror(io::IO, e::Sys_error) = print(io, "Sys_error(", repr(e.message), ")")

# Julia 1.13 records a full libunwind backtrace for every thrown exception,
# making OCaml-style failure-based control flow (tactics, parser backtracking,
# MESON search) prohibitively slow. Call Julia's internal throw_internal entry
# directly after resolving it once from libjulia-internal, preserving Julia's
# native exception-handler restoration while skipping backtrace collection.
const _ML_THROW_STATE =
    Ref{Union{Nothing, Tuple{Ptr{Cvoid}, Ptr{Cvoid}}}}(nothing)

@inline function _ml_throw_reset!()
    _ML_THROW_STATE[] = nothing
    return nothing
end

function _ml_elf_symvals(bytes::Vector{UInt8}, wanted::Tuple{String, String})
    length(bytes) >= 64 || return nothing
    bytes[1] == 0x7f && bytes[2] == UInt8('E') && bytes[3] == UInt8('L') && bytes[4] == UInt8('F') || return nothing
    bytes[5] == 0x02 && bytes[6] == 0x01 || return nothing
    @inline u16(o::Int) = UInt16(bytes[o+1]) | (UInt16(bytes[o+2]) << 8)
    @inline u32(o::Int) = UInt32(u16(o)) | (UInt32(u16(o+2)) << 16)
    @inline u64(o::Int) = UInt64(u32(o)) | (UInt64(u32(o+4)) << 32)
    shoff = Int(u64(Int(0x28)))
    shentsize = Int(u16(Int(0x3a)))
    shnum = Int(u16(Int(0x3c)))
    shentsize >= 64 || return nothing
    found1 = UInt64(0)
    found2 = UInt64(0)
    w1 = codeunits(wanted[1])
    w2 = codeunits(wanted[2])
    for i in 0:(shnum - 1)
        off = shoff + i * shentsize
        off + 64 <= length(bytes) || return nothing
        typ = u32(off + 4)
        if typ != 2 && typ != 11
            continue
        end
        offset = Int(u64(off + 24))
        size = Int(u64(off + 32))
        link = Int(u32(off + 40))
        entsize = Int(u64(off + 56))
        entsize >= 24 || continue
        strsec = shoff + link * shentsize
        strsec + 64 <= length(bytes) || continue
        stroff = Int(u64(strsec + 24))
        for j in 0:(size ÷ entsize - 1)
            e = offset + j * entsize
            e + 24 <= length(bytes) || break
            sn = Int(u32(e))
            pos = stroff + sn + 1
            pos <= length(bytes) || continue
            stop = pos
            while stop <= length(bytes) && bytes[stop] != 0
                stop += 1
            end
            len = stop - pos
            if (found1 == 0 && len == length(w1)) ||
               (found2 == 0 && len == length(w2))
                ok = true
                target = (found1 == 0 && len == length(w1)) ? w1 : w2
                @inbounds for k in 1:len
                    if bytes[pos + k - 1] != target[k]
                        ok = false
                        break
                    end
                end
                if ok
                    val = u64(e + 8)
                    if found1 == 0 && len == length(w1)
                        found1 = val
                    elseif found2 == 0 && len == length(w2)
                        found2 = val
                    end
                end
            end
        end
    end
    (found1 == 0 || found2 == 0) && return nothing
    return (found1, found2)
end

function _ml_throw_init()
    fallback = (Ptr{Cvoid}(0), Ptr{Cvoid}(0))
    _ML_THROW_STATE[] = fallback
    try
        path = nothing
        for dir in (joinpath(dirname(Sys.BINDIR), "lib", "julia"),
                    joinpath(dirname(Sys.BINDIR), "lib"),
                    joinpath(Sys.BINDIR, "..", "lib", "julia"))
            isdir(dir) || continue
            for fn in readdir(dir)
                if startswith(fn, "libjulia-internal")
                    path = joinpath(dir, fn)
                    break
                end
            end
            path === nothing || break
        end
        path === nothing && return fallback
        bytes = read(path)
        vals = _ml_elf_symvals(bytes, ("throw_internal", "ijl_throw"))
        vals === nothing && return fallback
        off_internal, off_throw = vals
        handle = ccall(:dlopen, Ptr{Cvoid}, (Cstring, Cint), path, 2)
        handle == C_NULL && return fallback
        p_throw = ccall(:dlsym, Ptr{Cvoid}, (Ptr{Cvoid}, Cstring), handle, "ijl_throw")
        p_task = ccall(:dlsym, Ptr{Cvoid}, (Ptr{Cvoid}, Cstring), handle, "ijl_get_current_task")
        (p_throw == C_NULL || p_task == C_NULL) && return fallback
        base = UInt(p_throw) - UInt(off_throw)
        p_internal = Ptr{Cvoid}(base + UInt(off_internal))
        st = (p_internal, p_task)
        _ML_THROW_STATE[] = st
        return st
    catch
        return fallback
    end
end

@inline function throw(e)
    st = _ML_THROW_STATE[]
    if st === nothing
        st = _ml_throw_init()
    end
    p_internal, p_task = st::Tuple{Ptr{Cvoid}, Ptr{Cvoid}}
    if p_internal == C_NULL
        Core.throw(e)
    end
    task = ccall(p_task, Ptr{Cvoid}, ())
    ccall(p_internal, Cvoid, (Ptr{Cvoid}, Any), task, e)
    Core.throw(e)
end

# Ordered, persistent, immutable cons lists. Tails are always shared when an
# operation does not change them.
abstract type PList end
struct PNil <: PList end
const NIL = PNil()
mutable struct PCons <: PList
    head
    tail::PList
end
Base.:(==)(a::PList, b::PList) = ml_equal(a, b)
Base.isequal(a::PList, b::PList) = ml_equal(a, b)
Base.hash(a::PList, h::UInt) = hash(:PList, hash_list(a, h))

function hash_list(l::PList, h::UInt)
    if l isa PNil
        return hash(0x00, h)
    end
    acc = hash(l.head, h)
    return hash_list(l.tail, acc)
end

function plist(xs)
    acc = NIL
    for i in length(xs):-1:1
        acc = PCons(xs[i], acc)
    end
    acc
end
plist() = NIL

function pvector(l::PList)
    out = Any[]
    while l isa PCons
        push!(out, l.head)
        l = l.tail
    end
    out
end

# Mutable OCaml references.
mutable struct MLRef
    contents
end
ml_ref(x) = (@nospecialize x; MLRef(x))
ml_deref(r::MLRef) = r.contents
ml_assign!(r::MLRef, x) = (@nospecialize x; r.contents = x; nothing)
Base.getindex(r::MLRef) = r.contents
Base.setindex!(r::MLRef, x) = (@nospecialize x; r.contents = x)

# Mutable records are ordinary generated structs; arrays and bytes use Julia
# storage with zero-based OCaml indexing at their boundaries.
mutable struct MLArray
    data::Vector{Any}
end
function ml_array_from(xs::Vector{Any})
    MLArray(xs)
end
ml_array_make(n::Int, x) = MLArray(fill(x, n))
function ml_array_of_list(l::PList)
    data = Any[]
    while l isa PCons
        push!(data, l.head)
        l = l.tail
    end
    MLArray(data)
end
ml_array_length(a::MLArray) = length(a.data)
function ml_array_get(a::MLArray, i::Int)
    (0 <= i < length(a.data)) || throw(Invalid_argument("index out of bounds"))
    a.data[i + 1]
end
function ml_array_set!(a::MLArray, i::Int, x)
    @nospecialize x
    (0 <= i < length(a.data)) || throw(Invalid_argument("index out of bounds"))
    a.data[i + 1] = x
    nothing
end
function ml_array_init(n::Int, f)
    @nospecialize f
    return MLArray(Any[f(i) for i in 0:(n - 1)])
end

mutable struct MLBytes
    data::Vector{UInt8}
end
ml_bytes_of_vector(v::Vector{UInt8}) = MLBytes(copy(v))
ml_bytes_of_string(s::String) = MLBytes(Vector{UInt8}(codeunits(s)))
ml_bytes_to_string(b::MLBytes) = String(copy(b.data))
ml_bytes_length(b::MLBytes) = length(b.data)
ml_bytes_get(b::MLBytes, i::Int) = b.data[i + 1]
ml_bytes_set!(b::MLBytes, i::Int, c::UInt8) = (b.data[i + 1] = c; ())
ml_bytes_create(n::Int) = MLBytes(zeros(UInt8, n))
function ml_bytes_init(n::Int, f)
    @nospecialize f
    data = Vector{UInt8}(undef, n)
    for i in 0:(n - 1)
        data[i + 1] = UInt8(f(i))
    end
    MLBytes(data)
end

# Lazy cells memoize both values and failures.
mutable struct LazyVal
    thunk
    forced::Bool
    failed::Bool
    value
    error
end
ml_lazy(thunk) = (@nospecialize thunk; LazyVal(thunk, false, false, nothing, nothing))
function ml_force(l::LazyVal)
    if !l.forced
        l.forced = true
        try
            l.value = l.thunk()
            l.value
        catch e
            l.failed = true
            l.error = e
            rethrow()
        end
    elseif l.failed
        throw(l.error)
    else
        l.value
    end
end

# Structural comparison and hashing matching the representation order of OCaml
# values for the runtime types used by HOL Light. Generated variants and
# records add methods of ml_tag/ml_fields.

ml_tag(x::Bool) = x ? 1 : 0
ml_tag(x::UInt8) = Int(x)
ml_tag(x::PList) = x isa PNil ? 0 : 1
ml_tag(::Tuple) = 0
ml_tag(::Some) = 0

ml_fields(x::PCons) = (x.head, x.tail)
ml_fields(x::Tuple) = x
ml_fields(x::Some) = (x.value,)

ocaml_compare_string(a::String, b::String) = cmp(a, b)

function ml_compare(a, b)::Int
    @nospecialize a
    @nospecialize b
    if a isa Function || b isa Function
        throw(Invalid_argument("compare: functional value"))
    end
    a === b && return 0
    if a isa Bool && b isa Bool
        return cmp(a, b)
    elseif a isa Integer && b isa Integer && !(a isa Bool) && !(b isa Bool)
        return cmp(a, b)
    elseif a isa Float64 && b isa Float64
        if isnan(a) || isnan(b)
            return isnan(a) && isnan(b) ? 0 : (isnan(a) ? -1 : 1)
        end
        return cmp(a, b)
    elseif a isa UInt8 && b isa UInt8
        return cmp(a, b)
    elseif a isa String && b isa String
        return ocaml_compare_string(a, b)
    elseif a isa Tuple && b isa Tuple
        for i in 1:min(length(a), length(b))
            c = ml_compare(a[i], b[i])
            c != 0 && return c
        end
        return cmp(length(a), length(b))
    elseif a isa PList && b isa PList
        ta = ml_tag(a); tb = ml_tag(b)
        ta != tb && return cmp(ta, tb)
        return ta == 0 ? 0 : ml_compare(ml_fields(a), ml_fields(b))
    elseif a isa Some && b isa Some
        return ml_compare(a.value, b.value)
    elseif a === nothing && b === nothing
        return 0
    elseif a isa MLRef && b isa MLRef
        return ml_compare(a.contents, b.contents)
    elseif a isa MLArray && b isa MLArray
        return ml_compare(a.data, b.data)
    elseif a isa MLBytes && b isa MLBytes
        return ml_compare(a.data, b.data)
    elseif a isa Union{HolType, Term} || b isa Union{HolType, Term}
        # Same-kind kernel values dispatch to kernel.jl's methods.
        throw(ArgumentError("compare: mismatched kernel values"))
    end
    ta = ml_tag(a); tb = ml_tag(b)
    ta != tb && return cmp(ta, tb)
    return ml_compare(ml_fields(a), ml_fields(b))
end

function ml_equal(a, b)::Bool
    @nospecialize a
    @nospecialize b
    a === b && return true
    if a isa Tuple && b isa Tuple
        length(a) == length(b) || return false
        for i in 1:length(a)
            ml_equal(a[i], b[i]) || return false
        end
        return true
    elseif a isa PList && b isa PList
        ml_tag(a) == ml_tag(b) || return false
        return a isa PNil ? true : (ml_equal(a.head, b.head) && ml_equal(a.tail, b.tail))
    elseif a isa Some && b isa Some
        return ml_equal(a.value, b.value)
    elseif a === nothing || b === nothing
        return a === nothing && b === nothing
    elseif a isa MLRef && b isa MLRef
        return ml_equal(a.contents, b.contents)
    elseif a isa MLArray && b isa MLArray
        return ml_equal(a.data, b.data)
    elseif a isa MLBytes && b isa MLBytes
        return ml_equal(a.data, b.data)
    elseif a isa Function || b isa Function
        throw(Invalid_argument("compare: functional value"))
    end
    return ml_compare(a, b) == 0
end

function ml_compare(a::PList, b::PList)::Int
    @nospecialize a
    @nospecialize b
    while true
        ta = a isa PNil ? 0 : 1
        tb = b isa PNil ? 0 : 1
        ta != tb && return ta < tb ? -1 : 1
        ta == 0 && return 0
        c = ml_compare(a.head, b.head)
        c != 0 && return c
        a = a.tail
        b = b.tail
    end
end

function ml_equal(a::PList, b::PList)::Bool
    @nospecialize a
    @nospecialize b
    while true
        a isa PNil && return b isa PNil
        b isa PNil && return false
        ml_equal(a.head, b.head) || return false
        a = a.tail
        b = b.tail
    end
end

# Array storage orders by length first, then elementwise, as OCaml blocks do;
# byte storage orders lexicographically, as OCaml bytes do.
function ml_compare(a::Vector{Any}, b::Vector{Any})::Int
    a === b && return 0
    length(a) == length(b) || return cmp(length(a), length(b))
    for i in eachindex(a, b)
        c = ml_compare(a[i], b[i])
        c != 0 && return c
    end
    return 0
end
function ml_equal(a::Vector{Any}, b::Vector{Any})::Bool
    a === b && return true
    length(a) == length(b) || return false
    for i in eachindex(a, b)
        ml_equal(a[i], b[i]) || return false
    end
    return true
end
ml_compare(a::Vector{UInt8}, b::Vector{UInt8})::Int = cmp(a, b)
ml_equal(a::Vector{UInt8}, b::Vector{UInt8})::Bool = a == b

# 30-bit nonnegative structural hash used by lib.ml Patricia trees and Hashtbl.
function ml_hash(x)::Int
    @nospecialize x
    return ml_hash_rec(x) & 0x3fffffff
end
ml_hash_rec(x::Int)::Int = hash(Int(mod(x, 1 << 30))) & 0x3fffffff
function ml_hash_rec(x)::Int
    @nospecialize x
    if x === nothing
        return 1
    elseif x isa Bool
        return x ? 2 : 3
    elseif x isa Integer
        return hash(Int(mod(x, 1 << 30))) & 0x3fffffff
    elseif x isa Float64
        return hash(x) & 0x3fffffff
    elseif x isa UInt8
        return Int(x) + 7
    elseif x isa String
        return ml_hash_rec(codeunits(x))
    elseif x isa Tuple
        h = 17
        for y in x
            h = mod(h * 1000003 + ml_hash_rec(y), 0x3fffffff)
        end
        return h
    elseif x isa PList
        h = 19
        l = x
        while l isa PCons
            h = mod(h * 1000003 + ml_hash_rec(l.head), 0x3fffffff)
            l = l.tail
        end
        return h
    elseif x isa Some
        return mod(ml_hash_rec(x.value) * 1000003 + 23, 0x3fffffff)
    elseif x isa MLRef
        return ml_hash_rec(x.contents)
    elseif x isa MLArray
        return ml_hash_rec(x.data)
    elseif x isa MLBytes
        return ml_hash_rec(x.data)
    end
    h = 31 * ml_tag(x) + 1
    for y in ml_fields(x)
        h = mod(h * 1000003 + ml_hash_rec(y), 0x3fffffff)
    end
    return h
end
# Strings and bytes with the same contents hash alike; arrays hash as tuples.
function ml_hash_rec(x::Union{Vector{UInt8}, Base.CodeUnits{UInt8, String}})::Int
    h = 11
    for b in x
        h = mod(h * 1000003 + Int(b), 0x3fffffff)
    end
    return h
end
function ml_hash_rec(x::Vector{Any})::Int
    h = 17
    for y in x
        h = mod(h * 1000003 + ml_hash_rec(y), 0x3fffffff)
    end
    return h
end
Base.hash(x::MLArray, h::UInt) = hash(:MLArray, hash(x.data, h))

# OCaml string/character primitives. Strings are byte sequences; our Julia
# strings preserve UTF-8 bytes, and bytes are held in MLBytes.
ml_string_length(s::String) = ncodeunits(s)
function ml_string_get(s::String, i::Int)
    cu = codeunits(s)
    @boundscheck checkbounds(cu, i + 1)
    @inbounds cu[i + 1]
end
function ml_string_sub(s::String, pos::Int, len::Int)
    n = ncodeunits(s)
    (pos < 0 || len < 0 || pos + len > n) && throw(Invalid_argument("String.sub"))
    String(Vector{UInt8}(codeunits(s)[(pos + 1):(pos + len)]))
end
ml_string_concat(a::String, b::String) = string(a, b)
ml_char_code(c::UInt8) = Int(c)
function ml_char_chr(n::Int)
    (0 <= n <= 255) || throw(Invalid_argument("Char.chr"))
    UInt8(n)
end

# Integer helpers preserving signed 63-bit OCaml int semantics.
const INT63_MIN = -(Int64(1) << 62)
const INT63_MAX = (Int64(1) << 62) - 1
int63(x::Integer) = ((Int64(x) << 1) >> 1)
int63(x::Int64) = ((x << 1) >> 1)
ml_iadd(a::Int, b::Int) = Int(int63(reinterpret(Int64, Int64(a) + Int64(b))))
ml_isub(a::Int, b::Int) = Int(int63(reinterpret(Int64, Int64(a) - Int64(b))))
ml_imul(a::Int, b::Int) = Int(int63(reinterpret(Int64, Int64(a) * Int64(b))))
ml_ineg(a::Int) = Int(int63(reinterpret(Int64, -Int64(a))))
ml_iabs(a::Int) = a < 0 ? ml_ineg(a) : a
ml_isucc(a::Int) = ml_iadd(a, 1)
ml_ipred(a::Int) = ml_isub(a, 1)
ml_ilnot(a::Int) = ~a
ml_iland(a::Int, b::Int) = a & b
ml_ilor(a::Int, b::Int) = a | b
ml_ilxor(a::Int, b::Int) = xor(a, b)
ml_ilsl(a::Int, b::Int) = Int(int63(reinterpret(Int64, Int64(a) << (b & 63))))
ml_ilsr(a::Int, b::Int) = Int((reinterpret(UInt64, Int64(a)) >> (b & 63)) & reinterpret(UInt64, INT63_MAX))
ml_iasr(a::Int, b::Int) = Int(Int64(a) >> (b & 63))
function ml_idiv(a::Int, b::Int)
    b == 0 && throw(Division_by_zero())
    Int(div(Int64(a), Int64(b)))
end
function ml_imod(a::Int, b::Int)
    b == 0 && throw(Division_by_zero())
    Int(rem(Int64(a), Int64(b)))
end

# Utility conversions for the API and generated code.
function ml_list_get(l::PList, i::Int)
    while i > 0
        l = l.tail
        i -= 1
    end
    l
end
