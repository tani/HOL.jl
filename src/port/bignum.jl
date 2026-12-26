# =============================================================================
# The `Num` interface of HOL Light's bignum_zarith.ml (Zarith `Q.t`).
#
# Derived from HOL Light at 2363e2280b480f751c65f1f1975070b42eec37a2.
# Copyright University of Cambridge 1998; John Harrison 1998-2024;
# Juneyoung Lee 2024. Distributed under the upstream LICENSE retained at the
# repository root. See LICENSE for the complete notice.
#
# Included into `Port` after runtime.jl. `num` is `Rational{BigInt}`, which has
# the same canonical form as a finite `Q.t`. Unlike `Q.div`, division by zero
# raises, so no operation here creates an infinite or undefined value.
# =============================================================================

const BnNum = Rational{BigInt}

as_num(x::BnNum) = x
as_num(x::Integer) = BnNum(BigInt(x))

# -----------------------------------------------------------------------------
# Conversions
# -----------------------------------------------------------------------------

bn_num_of_int(n::Integer) = as_num(n)
bn_num_of_big_int(b::BigInt) = as_num(b)

# Q.to_bigint truncates toward zero.
bn_big_int_of_num(r::BnNum) = isone(r.den) ? r.num : div(r.num, r.den)

function bn_int_of_num(r::BnNum)::Int
    z = bn_big_int_of_num(r)
    INT63_MIN <= z <= INT63_MAX || throw(HolError("Z.Overflow"))
    return z
end

# Round-to-nearest-even like Q.to_float; magnitudes outside the Float64 range
# become infinities or zeros. As in Zarith, a negative value that rounds to
# zero keeps its sign only below 2^-1079.
function bn_float_of_num(r::BnNum)::Float64
    p, q = r.num, r.den
    iszero(p) && return 0.0
    np, nq = ndigits(p; base = 2), ndigits(q; base = 2)
    # Both convert exactly, so IEEE division rounds correctly.
    np <= 53 && nq <= 53 && return Int64(p) / Int64(q)
    e = np - nq # |p/q| lies in (2^(e-1), 2^(e+1))
    e > 1024 && return signbit(p) ? -Inf : Inf
    e <= -1080 && return signbit(p) ? -0.0 : 0.0
    a = abs(p)
    (e >= 0 ? a < q << e : a << -e < q) && (e -= 1) # 2^e <= |p/q| < 2^(e+1)
    s = min(52 - e, 1074) # scale to a 53-bit (or subnormal) significand
    num, den = s >= 0 ? (a << s, q) : (a, q << -s)
    m, rest = divrem(num, den)
    twice = rest << 1
    (twice > den || (twice == den && isodd(m))) && (m += 1)
    v = ldexp(Float64(m), -s)
    return signbit(p) && !iszero(m) ? -v : v
end

bn_string_of_num(r::BnNum) = isone(r.den) ? string(r.num) : string(r.num, '/', r.den)

# Integers only: an optional sign followed by decimal digits.
function bn_num_of_string(s::AbstractString)
    occursin(r"\A[+-]?[0-9]+\z", s) || throw(HolError("num_of_string"))
    return BnNum(parse(BigInt, s; base = 10))
end

# -----------------------------------------------------------------------------
# Arithmetic
# -----------------------------------------------------------------------------

# Integer operands dominate; they need no gcd normalization.
_bn_integers(x::BnNum, y::BnNum) = isone(x.den) && isone(y.den)

bn_add_num(x::BnNum, y::BnNum) = _bn_integers(x, y) ? BnNum(x.num + y.num) : x + y
bn_sub_num(x::BnNum, y::BnNum) = _bn_integers(x, y) ? BnNum(x.num - y.num) : x - y
bn_mult_num(x::BnNum, y::BnNum) = _bn_integers(x, y) ? BnNum(x.num * y.num) : x * y

function bn_div_num(x::BnNum, y::BnNum)
    iszero(y.num) && throw(Division_by_zero())
    return x // y
end

bn_abs_num(r::BnNum) = abs(r)
bn_minus_num(r::BnNum) = -r
bn_sign_num(r::BnNum) = Int(cmp(r.num, 0))
bn_succ_num(r::BnNum) = BnNum(bn_big_int_of_num(r) + 1)
bn_is_integer_num(r::BnNum) = isone(r.den)

function bn_floor_num(r::BnNum)
    isone(r.den) && return r
    iszero(r.den) && throw(HolError("Division_by_zero"))
    return BnNum(fld(r.num, r.den))
end

function bn_ceiling_num(r::BnNum)
    isone(r.den) && return r
    iszero(r.den) && throw(HolError("Division_by_zero"))
    return BnNum(cld(r.num, r.den))
end

# Nearest integer, ties away from zero.
function bn_round_num(r::BnNum)
    isone(r.den) && return r
    iszero(r.den) && throw(HolError("Division_by_zero"))
    v, rest = divrem(abs(r.num), r.den)
    (rest << 1) >= r.den && (v += 1)
    return BnNum(signbit(r.num) ? -v : v)
end

# Z.ediv / Z.erem of the truncated operands: the remainder lies in [0, |b|).
function bn_quo_num(x::BnNum, y::BnNum)
    a, b = bn_big_int_of_num(x), bn_big_int_of_num(y)
    iszero(b) && throw(Division_by_zero())
    return BnNum(signbit(b) ? cld(a, b) : fld(a, b))
end

function bn_mod_num(x::BnNum, y::BnNum)
    a, b = bn_big_int_of_num(x), bn_big_int_of_num(y)
    iszero(b) && throw(Division_by_zero())
    return BnNum(mod(a, abs(b)))
end

bn_gcd_num(x::BnNum, y::BnNum) = BnNum(gcd(bn_big_int_of_num(x), bn_big_int_of_num(y)))
bn_numdom(r::BnNum) = (BnNum(r.num), BnNum(r.den))

# `exponent` is an OCaml int; `-exponent` overflows only at its minimum.
function bn_pow(base::BnNum, exponent::Int)::BnNum
    if exponent < 0
        if exponent == INT63_MIN
            half = bn_pow(base, INT63_MIN >> 1)
            return bn_mult_num(half, half)
        end
        return bn_div_num(bn_num_of_int(1), bn_pow(base, -exponent))
    end
    exponent == 0 && return bn_num_of_int(1)
    exponent == 1 && return base
    half = bn_pow(base, exponent ÷ 2)
    almostfull = bn_mult_num(half, half)
    return isodd(exponent) ? bn_mult_num(almostfull, base) : almostfull
end

bn_power_num(base::BnNum, exponent::BnNum) = bn_pow(base, bn_int_of_num(exponent))

# -----------------------------------------------------------------------------
# Comparison and hashing
# -----------------------------------------------------------------------------

function ml_compare(a::BnNum, b::BnNum)::Int
    a.den == b.den && return cmp(a.num, b.num)
    return cmp(a.num * b.den, b.num * a.den)
end
ml_equal(a::BnNum, b::BnNum) = a == b
ml_hash_rec(x::BnNum)::Int =
    mod(ml_hash_rec(x.num) * 1000003 + ml_hash_rec(x.den), 0x3fffffff)

bn_compare_num(x::BnNum, y::BnNum) = ml_compare(x, y)
bn_eq_num(x::BnNum, y::BnNum) = x == y
bn_lt_num(x::BnNum, y::BnNum) = x < y
bn_le_num(x::BnNum, y::BnNum) = x <= y
bn_gt_num(x::BnNum, y::BnNum) = x > y
bn_ge_num(x::BnNum, y::BnNum) = x >= y
bn_max_num(x::BnNum, y::BnNum) = x >= y ? x : y
bn_min_num(x::BnNum, y::BnNum) = x <= y ? x : y

# -----------------------------------------------------------------------------
# Printing (the formatter primitives are resolved at call time)
# -----------------------------------------------------------------------------

bn_pp_print_num(fmt, n::BnNum) =
    (ml_format_pp_print_string(fmt, bn_string_of_num(n)); nothing)
bn_print_num(n::BnNum) = bn_pp_print_num(ml_format_std_formatter(), n)

# -----------------------------------------------------------------------------
# Top-level Bignum bindings
# -----------------------------------------------------------------------------

const bn_eq_slash = bn_eq_num # =/
bn_neq_slash(x::BnNum, y::BnNum) = !bn_eq_num(x, y) # <>/
const bn_add_slash = bn_add_num # +/
const bn_sub_slash = bn_sub_num # -/
const bn_div_slash = bn_div_num # //
const bn_mul_slash = bn_mult_num # */
const bn_lt_slash = bn_lt_num # </
const bn_gt_slash = bn_gt_num # >/
const bn_le_slash = bn_le_num # <=/
const bn_ge_slash = bn_ge_num # >=/
const bn_pow_slash = bn_power_num # **/
const bn_num = bn_num_of_int

# Unary entries for partial application of the binary functions.
for f in (:bn_add_num, :bn_sub_num, :bn_mult_num, :bn_div_num, :bn_quo_num,
          :bn_mod_num, :bn_gcd_num, :bn_pow, :bn_power_num, :bn_compare_num,
          :bn_eq_num, :bn_neq_slash, :bn_lt_num, :bn_le_num, :bn_gt_num,
          :bn_ge_num, :bn_max_num, :bn_min_num, :bn_pp_print_num)
    @eval $f(x) = y -> $f(x, y)
end
