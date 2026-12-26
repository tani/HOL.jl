# =============================================================================
# OCaml standard-library primitives used by the generated HOL Light layers.
# Included into `Port` after runtime.jl and before kernel.jl.
#
# Function arguments coming from ML code are unary (curried) callables, so a
# binary ML function `f` is applied as `f(x)(y)`.
# =============================================================================

using Printf: @sprintf

struct End_of_file <: MLException end
struct Assert_failure <: MLException
    file::String
    line::Int
end
Base.showerror(io::IO, e::Assert_failure) = print(io, ml_printexc_to_string(e))

# -----------------------------------------------------------------------------
# Exceptions
# -----------------------------------------------------------------------------

ml_failwith(msg::AbstractString) = throw(HolError(msg))
ml_invalid_arg(msg::AbstractString) = throw(Invalid_argument(msg))
ml_raise(e) = throw(e)
ml_assert_failure(file, line) = throw(Assert_failure(file, line))

_ml_quoted(s::String) = string('"', ml_string_escaped(s), '"')
_ml_exn_arg(x::String) = _ml_quoted(x)
_ml_exn_arg(x::Int) = string(x)
_ml_exn_arg(x) = "_"

ml_printexc_to_string(e::HolError) = string("Failure(", _ml_quoted(e.message), ")")
ml_printexc_to_string(::Z_Overflow) = "Z.Overflow"
ml_printexc_to_string(e::Assert_failure) =
    string("File \"", e.file, "\", line ", e.line, ": Assertion failed")
# Generated exception types override this with their OCaml constructor name.
ml_exn_name(e::MLException) = String(nameof(typeof(e)))
function ml_printexc_to_string(e::MLException)
    name = ml_exn_name(e)
    n = nfields(e)
    n == 0 && return name
    string(name, '(', join((_ml_exn_arg(getfield(e, i)) for i in 1:n), ", "), ')')
end
ml_printexc_to_string(e) = sprint(showerror, e)

# -----------------------------------------------------------------------------
# Booleans and polymorphic operations
# -----------------------------------------------------------------------------

ml_not(x::Bool) = !x
ml_ignore(x) = (@nospecialize x; nothing)

ml_eq(a, b) = (@nospecialize(a, b); ml_equal(a, b))
ml_neq(a, b) = (@nospecialize(a, b); !ml_eq(a, b))
ml_lt(a, b) = (@nospecialize(a, b); ml_compare(a, b) < 0)
ml_le(a, b) = (@nospecialize(a, b); ml_compare(a, b) <= 0)
ml_gt(a, b) = (@nospecialize(a, b); ml_compare(a, b) > 0)
ml_ge(a, b) = (@nospecialize(a, b); ml_compare(a, b) >= 0)

# Specialized fast paths for the scalar primitives used in inner loops.
ml_compare(a::Bool, b::Bool) = a == b ? 0 : (a ? 1 : -1)
ml_equal(a::Bool, b::Bool) = a == b
ml_compare(a::Integer, b::Integer) = a < b ? -1 : (a > b ? 1 : 0)
ml_equal(a::Integer, b::Integer) = a == b
ml_compare(a::String, b::String) = ocaml_compare_string(a, b)
ml_equal(a::String, b::String) = a == b
ml_compare(a::UInt8, b::UInt8) = cmp(a, b)
ml_equal(a::UInt8, b::UInt8) = a == b
for T in (Bool, Integer, String, UInt8)
    @eval @inline ml_eq(a::$T, b::$T) = ml_equal(a, b)
    @eval @inline ml_neq(a::$T, b::$T) = !ml_equal(a, b)
    @eval @inline ml_lt(a::$T, b::$T) = ml_compare(a, b) < 0
    @eval @inline ml_le(a::$T, b::$T) = ml_compare(a, b) <= 0
    @eval @inline ml_gt(a::$T, b::$T) = ml_compare(a, b) > 0
    @eval @inline ml_ge(a::$T, b::$T) = ml_compare(a, b) >= 0
end
@inline ml_eq(a::PList, b::PList) = ml_equal(a, b)
@inline ml_neq(a::PList, b::PList) = !ml_equal(a, b)
@inline ml_lt(a::PList, b::PList) = ml_compare(a, b) < 0
@inline ml_le(a::PList, b::PList) = ml_compare(a, b) <= 0
@inline ml_gt(a::PList, b::PList) = ml_compare(a, b) > 0
@inline ml_ge(a::PList, b::PList) = ml_compare(a, b) >= 0
# Float relations follow IEEE semantics (unlike `compare`).
ml_eq(a::Float64, b::Float64) = a == b
ml_lt(a::Float64, b::Float64) = a < b
ml_le(a::Float64, b::Float64) = a <= b
ml_gt(a::Float64, b::Float64) = a > b
ml_ge(a::Float64, b::Float64) = a >= b

ml_phys_eq(a, b) = a === b
ml_phys_neq(a, b) = a !== b

ml_fst(t) = (@nospecialize t; t[1])
ml_snd(t) = (@nospecialize t; t[2])
ml_max(a, b) = ml_ge(a, b) ? a : b
ml_min(a, b) = ml_le(a, b) ? a : b

# -----------------------------------------------------------------------------
# Floats, integers, characters, strings
# -----------------------------------------------------------------------------

ml_fadd(a::Float64, b::Float64) = a + b
ml_fsub(a::Float64, b::Float64) = a - b
ml_fmul(a::Float64, b::Float64) = a * b
ml_fdiv(a::Float64, b::Float64) = a / b
# C semantics: domain errors produce NaN rather than throwing.
ml_fpow(a::Float64, b::Float64) = a < 0 && isfinite(b) && !isinteger(b) ? NaN : a^b
ml_fneg(a::Float64) = -a
ml_fabs(a::Float64) = abs(a)
ml_ffloor(a::Float64) = floor(a)
ml_fsqrt(a::Float64) = a < 0 ? NaN : sqrt(a)
ml_flog(a::Float64) = a < 0 ? NaN : log(a)
ml_float_of_int(n::Int) = Float64(n)

function ml_int_of_float(x::Float64)
    n = isnan(x) ? Int64(0) :
        x >= 9.223372036854775807e18 ? typemax(Int64) :
        x <= -9.223372036854775808e18 ? typemin(Int64) : unsafe_trunc(Int64, x)
    Int(int63(n))
end

function ml_string_of_float(x::Float64)
    isnan(x) && return "nan"
    isinf(x) && return x > 0 ? "inf" : "-inf"
    s = @sprintf("%.12g", x)
    all(c -> isdigit(c) || c == '-', s) ? string(s, '.') : s
end

ml_string_of_int(n::Int) = string(n)

_ml_digit(c::UInt8) =
    UInt8('0') <= c <= UInt8('9') ? Int(c - UInt8('0')) :
    UInt8('a') <= c <= UInt8('f') ? Int(c - UInt8('a')) + 10 :
    UInt8('A') <= c <= UInt8('F') ? Int(c - UInt8('A')) + 10 : -1

# Mirrors the OCaml runtime's parse_intnat for 63-bit ints: decimal literals are
# range-checked as signed, prefixed literals as unsigned 63-bit.
function ml_int_of_string(s::String)
    fail() = throw(HolError("int_of_string"))
    cu = codeunits(s)
    n = length(cu)
    i = 1
    negative = false
    if i <= n && (cu[i] == UInt8('-') || cu[i] == UInt8('+'))
        negative = cu[i] == UInt8('-')
        i += 1
    end
    base = UInt64(10)
    signed = true
    if i < n && cu[i] == UInt8('0')
        p = cu[i + 1] | 0x20
        b = p == UInt8('x') ? 16 : p == UInt8('o') ? 8 :
            p == UInt8('b') ? 2 : p == UInt8('u') ? 10 : 0
        if b != 0
            base = UInt64(b)
            signed = false
            i += 2
        end
    end
    (i <= n && 0 <= _ml_digit(cu[i]) < base) || fail()
    res = UInt64(_ml_digit(cu[i]))
    for j in (i + 1):n
        c = cu[j]
        c == UInt8('_') && continue
        d = _ml_digit(c)
        0 <= d < base || fail()
        res > div(typemax(UInt64) - UInt64(d), base) && fail()
        res = base * res + UInt64(d)
    end
    limit = signed ? (UInt64(1) << 62) - (negative ? 0 : 1) : (UInt64(1) << 63) - 1
    res > limit && fail()
    v = reinterpret(Int64, res)
    Int(int63(negative ? -v : v))
end

function ml_string_make(n::Int, c::UInt8)
    n < 0 && throw(Invalid_argument("String.make"))
    String(fill(c, n))
end

function ml_string_concat_list(sep::String, l::PList)
    io = IOBuffer()
    first = true
    while l isa PCons
        first || write(io, sep)
        write(io, l.head::String)
        first = false
        l = l.tail
    end
    String(take!(io))
end

function ml_string_escaped(s::String)
    all(b -> 0x20 <= b <= 0x7e && b != UInt8('"') && b != UInt8('\\'), codeunits(s)) && return s
    io = IOBuffer()
    for b in codeunits(s)
        if b == UInt8('"') || b == UInt8('\\')
            write(io, UInt8('\\'), b)
        elseif b == UInt8('\n')
            write(io, "\\n")
        elseif b == UInt8('\t')
            write(io, "\\t")
        elseif b == UInt8('\r')
            write(io, "\\r")
        elseif b == UInt8('\b')
            write(io, "\\b")
        elseif 0x20 <= b <= 0x7e
            write(io, b)
        else
            write(io, '\\', string(b; pad = 3))
        end
    end
    String(take!(io))
end

function ml_string_get_char(s::String, i::Int)::UInt8
    0 <= i < ncodeunits(s) || throw(Invalid_argument("index out of bounds"))
    codeunit(s, i + 1)
end

ml_string_compare(a::String, b::String) = cmp(a, b)

# -----------------------------------------------------------------------------
# References
# -----------------------------------------------------------------------------

ml_incr(r::MLRef) = (r.contents = ml_iadd(r.contents, 1); nothing)
ml_decr(r::MLRef) = (r.contents = ml_isub(r.contents, 1); nothing)

# -----------------------------------------------------------------------------
# Lists. All traversals are iterative.
# -----------------------------------------------------------------------------

# Cons the elements of `v`, in order, onto `tail`.
function _ml_list_prepend(v::Vector{Any}, tail::PList)
    for i in length(v):-1:1
        tail = PCons(v[i], tail)
    end
    tail
end

function ml_append_list(l1::PList, l2::PList)
    l1 isa PNil && return l2
    l2 isa PNil && return l1
    _ml_list_prepend(pvector(l1), l2)
end

function ml_list_length(l::PList)
    n = 0
    while l isa PCons
        n += 1
        l = l.tail
    end
    n
end

function ml_list_map(f, l::PList)
    @nospecialize f
    out = Any[]
    while l isa PCons
        push!(out, f(l.head))
        l = l.tail
    end
    _ml_list_prepend(out, NIL)
end

function ml_list_mapi(f, l::PList)
    @nospecialize f
    out = Any[]
    i = 0
    while l isa PCons
        push!(out, f(i)(l.head))
        i += 1
        l = l.tail
    end
    _ml_list_prepend(out, NIL)
end

function ml_list_map2(f, l1::PList, l2::PList)
    @nospecialize f
    out = Any[]
    while l1 isa PCons && l2 isa PCons
        push!(out, f(l1.head)(l2.head))
        l1 = l1.tail
        l2 = l2.tail
    end
    (l1 isa PNil && l2 isa PNil) || throw(Invalid_argument("List.map2"))
    _ml_list_prepend(out, NIL)
end

function ml_list_rev_append(l::PList, acc::PList)
    while l isa PCons
        acc = PCons(l.head, acc)
        l = l.tail
    end
    acc
end
ml_list_rev(l::PList) = ml_list_rev_append(l, NIL)

function ml_list_rev_map(f, l::PList)
    @nospecialize f
    acc = NIL
    while l isa PCons
        acc = PCons(f(l.head), acc)
        l = l.tail
    end
    acc
end

function ml_list_exists(f, l::PList)
    @nospecialize f
    while l isa PCons
        f(l.head) && return true
        l = l.tail
    end
    false
end

function ml_list_for_all(f, l::PList)
    @nospecialize f
    while l isa PCons
        f(l.head) || return false
        l = l.tail
    end
    true
end

function ml_list_for_all2(f, l1::PList, l2::PList)
    @nospecialize f
    while l1 isa PCons && l2 isa PCons
        f(l1.head)(l2.head) || return false
        l1 = l1.tail
        l2 = l2.tail
    end
    (l1 isa PNil && l2 isa PNil) || throw(Invalid_argument("List.for_all2"))
    true
end

function ml_list_filter(f, l::PList)
    @nospecialize f
    out = Any[]
    while l isa PCons
        f(l.head) && push!(out, l.head)
        l = l.tail
    end
    _ml_list_prepend(out, NIL)
end

function ml_list_partition(f, l::PList)
    @nospecialize f
    yes = Any[]
    no = Any[]
    while l isa PCons
        push!(f(l.head) ? yes : no, l.head)
        l = l.tail
    end
    (_ml_list_prepend(yes, NIL), _ml_list_prepend(no, NIL))
end

function ml_list_find(f, l::PList)
    @nospecialize f
    while l isa PCons
        f(l.head) && return l.head
        l = l.tail
    end
    throw(Not_found())
end

function ml_list_fold_left(f, acc, l::PList)
    @nospecialize f
    while l isa PCons
        acc = f(acc)(l.head)
        l = l.tail
    end
    acc
end

function ml_list_fold_left2(f, acc, l1::PList, l2::PList)
    @nospecialize f
    while l1 isa PCons && l2 isa PCons
        acc = f(acc)(l1.head)(l2.head)
        l1 = l1.tail
        l2 = l2.tail
    end
    (l1 isa PNil && l2 isa PNil) || throw(Invalid_argument("List.fold_left2"))
    acc
end

function ml_list_fold_right(f, l::PList, acc)
    @nospecialize f
    v = pvector(l)
    for i in length(v):-1:1
        acc = f(v[i])(acc)
    end
    acc
end

ml_list_hd(l::PList) = l isa PCons ? l.head : throw(HolError("hd"))
ml_list_tl(l::PList) = l isa PCons ? l.tail : throw(HolError("tl"))

function ml_list_iter(f, l::PList)
    @nospecialize f
    while l isa PCons
        f(l.head)
        l = l.tail
    end
    nothing
end

function ml_list_concat(ll::PList)
    lists = pvector(ll)
    acc = NIL
    for i in length(lists):-1:1
        acc = ml_append_list(lists[i], acc)
    end
    acc
end

function ml_list_assoc(k, l::PList)
    @nospecialize k
    while l isa PCons
        pair = l.head
        ml_equal(pair[1], k) && return pair[2]
        l = l.tail
    end
    throw(Not_found())
end

function ml_list_mem(k, l::PList)
    @nospecialize k
    while l isa PCons
        ml_equal(l.head, k) && return true
        l = l.tail
    end
    false
end

function ml_list_mem_assoc(k, l::PList)
    @nospecialize k
    while l isa PCons
        ml_equal(l.head[1], k) && return true
        l = l.tail
    end
    false
end

function ml_list_nth(l::PList, n::Int)
    n < 0 && throw(Invalid_argument("List.nth"))
    while l isa PCons
        n == 0 && return l.head
        n -= 1
        l = l.tail
    end
    throw(HolError("nth"))
end
ml_list_nth(n::Int, l::PList) = ml_list_nth(l, n)

function ml_list_sort(cmp, l::PList)
    @nospecialize cmp
    v = sort!(pvector(l); alg = Base.Sort.MergeSort, lt = (x, y) -> cmp(x)(y) < 0)
    _ml_list_prepend(v, NIL)
end

# -----------------------------------------------------------------------------
# Arrays and bytes
# -----------------------------------------------------------------------------

function ml_array_init_ml(n::Int, f)
    @nospecialize f
    n < 0 && throw(Invalid_argument("Array.init"))
    ml_array_init(n, f)
end

ml_array_to_list(a::MLArray) = _ml_list_prepend(a.data, NIL)

function ml_array_iter(f, a::MLArray)
    @nospecialize f
    for x in a.data
        f(x)
    end
    nothing
end

function ml_array_iteri(f, a::MLArray)
    @nospecialize f
    for (i, x) in enumerate(a.data)
        f(i - 1)(x)
    end
    nothing
end

function ml_array_map(f, a::MLArray)
    @nospecialize f
    return MLArray(Any[f(x) for x in a.data])
end

function ml_array_fold_left(f, acc, a::MLArray)
    @nospecialize f
    for x in a.data
        acc = f(acc)(x)
    end
    acc
end

function ml_array_for_all(f, a::MLArray)
    @nospecialize f
    for x in a.data
        f(x) || return false
    end
    true
end

# Overlapping ranges within one array behave like memmove, as in OCaml.
function ml_array_blit(a1::MLArray, i1::Int, a2::MLArray, i2::Int, n::Int)
    (n >= 0 && 0 <= i1 <= length(a1.data) - n && 0 <= i2 <= length(a2.data) - n) ||
        throw(Invalid_argument("Array.blit"))
    copyto!(a2.data, i2 + 1, a1.data, i1 + 1, n)
    nothing
end

function ml_bytes_init_ml(n::Int, f)
    @nospecialize f
    n < 0 && throw(Invalid_argument("Bytes.init"))
    ml_bytes_init(n, f)
end

# -----------------------------------------------------------------------------
# Buffer
# -----------------------------------------------------------------------------

struct MLBuffer <: IO
    data::Vector{UInt8}
end

ml_buffer_create(n::Int) = MLBuffer(sizehint!(UInt8[], max(n, 0)))
ml_buffer_contents(b::MLBuffer) = String(copy(b.data))
ml_buffer_reset(b::MLBuffer) = (empty!(b.data); nothing)
ml_buffer_add_string(b::MLBuffer, s::String) = (append!(b.data, codeunits(s)); nothing)
ml_buffer_add_char(b::MLBuffer, c::UInt8) = (push!(b.data, c); nothing)

# -----------------------------------------------------------------------------
# Hashtbl: structural keys (`ml_hash`/`ml_equal`) with stacked bindings.
# Each bucket stores bindings oldest first.
# -----------------------------------------------------------------------------

mutable struct MLHashtbl
    buckets::Dict{Int,Vector{Tuple{Any,Any}}}
    count::Int
end

function ml_hashtbl_create(n::Int)
    buckets = Dict{Int,Vector{Tuple{Any,Any}}}()
    n > 0 && sizehint!(buckets, n)
    MLHashtbl(buckets, 0)
end

_ml_bucket(t::MLHashtbl, k) = get(t.buckets, ml_hash(k), nothing)

# Index of the newest binding of `k` in `bucket`, or 0.
function _ml_newest(bucket::Vector{Tuple{Any,Any}}, k)
    for i in length(bucket):-1:1
        ml_equal(bucket[i][1], k) && return i
    end
    0
end

function ml_hashtbl_add(t::MLHashtbl, k, v)
    @nospecialize k v
    push!(get!(() -> Tuple{Any,Any}[], t.buckets, ml_hash(k)), (k, v))
    t.count += 1
    nothing
end

function ml_hashtbl_replace(t::MLHashtbl, k, v)
    @nospecialize k v
    bucket = _ml_bucket(t, k)
    if bucket !== nothing
        i = _ml_newest(bucket, k)
        if i != 0
            bucket[i] = (k, v)
            return nothing
        end
    end
    ml_hashtbl_add(t, k, v)
end

function ml_hashtbl_find_opt(t::MLHashtbl, k)
    @nospecialize k
    bucket = _ml_bucket(t, k)
    bucket === nothing && return nothing
    i = _ml_newest(bucket, k)
    i == 0 ? nothing : Some(bucket[i][2])
end

function ml_hashtbl_find(t::MLHashtbl, k)
    @nospecialize k
    found = ml_hashtbl_find_opt(t, k)
    found === nothing && throw(Not_found())
    found.value
end

ml_hashtbl_mem(t::MLHashtbl, k) =
    (@nospecialize k; ml_hashtbl_find_opt(t, k) !== nothing)

function ml_hashtbl_find_all(t::MLHashtbl, k)
    @nospecialize k
    acc = NIL
    bucket = _ml_bucket(t, k)
    bucket === nothing && return acc
    for (key, v) in bucket
        ml_equal(key, k) && (acc = PCons(v, acc))
    end
    acc
end

function ml_hashtbl_remove(t::MLHashtbl, k)
    @nospecialize k
    h = ml_hash(k)
    bucket = get(t.buckets, h, nothing)
    bucket === nothing && return nothing
    i = _ml_newest(bucket, k)
    i == 0 && return nothing
    deleteat!(bucket, i)
    isempty(bucket) && delete!(t.buckets, h)
    t.count -= 1
    nothing
end

# Ascending hash order, newest first within a bucket: deterministic and
# independent of Dict internals.
function ml_hashtbl_fold(f, t::MLHashtbl, init)
    @nospecialize f
    acc = init
    for h in sort!(collect(keys(t.buckets)))
        bucket = get(t.buckets, h, nothing)
        bucket === nothing && continue
        for i in length(bucket):-1:1
            k, v = bucket[i]
            acc = f(k)(v)(acc)
        end
    end
    acc
end

ml_hashtbl_length(t::MLHashtbl) = t.count

function ml_hashtbl_clear(t::MLHashtbl)
    empty!(t.buckets)
    t.count = 0
    nothing
end
ml_hashtbl_reset(t::MLHashtbl) = ml_hashtbl_clear(t)

ml_hashtbl_copy(t::MLHashtbl) =
    MLHashtbl(Dict{Int,Vector{Tuple{Any,Any}}}(h => copy(b) for (h, b) in t.buckets), t.count)

# -----------------------------------------------------------------------------
# Time and random numbers (SplitMix64; deterministic until re-seeded)
# -----------------------------------------------------------------------------

ml_sys_time() = time()
ml_sys_time(::Nothing) = time()

const _ML_RANDOM_STATE = Ref{UInt64}(0)

function _ml_random_next()
    z = (_ML_RANDOM_STATE[] += 0x9e3779b97f4a7c15)
    z = (z ⊻ (z >> 30)) * 0xbf58476d1ce4e5b9
    z = (z ⊻ (z >> 27)) * 0x94d049bb133111eb
    z ⊻ (z >> 31)
end

ml_random_init(seed::Int) = (_ML_RANDOM_STATE[] = reinterpret(UInt64, Int64(seed)); nothing)
ml_random_bits() = Int(_ml_random_next() >> 34)
ml_random_bits(::Nothing) = ml_random_bits()

function ml_random_int(n::Int)
    0 < n <= 0x3fffffff || throw(Invalid_argument("Random.int"))
    while true
        r = ml_random_bits()
        v = r % n
        r - v <= 0x3fffffff - n + 1 && return v
    end
end

# -----------------------------------------------------------------------------
# Channels and standard output
# -----------------------------------------------------------------------------

struct MLInChannel
    io::IO
end
struct MLOutChannel
    io::IO
end

function _ml_open(path::String, mode::String)
    try
        open(path, mode)
    catch e
        e isa SystemError || rethrow()
        throw(Sys_error(string(path, ": ", Libc.strerror(e.errnum))))
    end
end

ml_open_in_bin(path::String) = MLInChannel(_ml_open(path, "r"))
ml_open_in(path::String) = ml_open_in_bin(path)
ml_open_out(path::String) = MLOutChannel(_ml_open(path, "w"))
ml_close_in(c::MLInChannel) = (close(c.io); nothing)
ml_close_out(c::MLOutChannel) = (close(c.io); nothing)

# Strips only the '\n' terminator, keeping any '\r'.
function ml_input_line(c::MLInChannel)
    eof(c.io) && throw(End_of_file())
    String(readuntil(c.io, 0x0a))
end

ml_in_channel_length(c::MLInChannel) = Int(filesize(c.io))

function ml_really_input_string(c::MLInChannel, n::Int)
    n < 0 && throw(Invalid_argument("really_input_string"))
    data = read(c.io, n)
    length(data) == n || throw(End_of_file())
    String(data)
end

ml_output_string(c::MLOutChannel, s::String) = (write(c.io, s); nothing)

function ml_print_endline(s::String)
    println(stdout, s)
    flush(stdout)
    nothing
end
