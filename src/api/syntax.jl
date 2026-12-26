# =============================================================================
# Hygienic HOL literal and proof-block syntax.
#
# The macros expand to ordinary calls into `HOLLight`; parsing happens at
# execution time so declarations and notation visible at that point apply.
# =============================================================================

export @hol_str, @holtype_str, @prove

const _HOLLIGHT_MODULE = @__MODULE__

macro hol_str(s)
    s isa String ||
        throw(ArgumentError("@hol_str expects a string literal"))
    isempty(strip(s)) &&
        throw(ArgumentError("@hol_str requires a nonempty HOL term literal"))
    return Expr(:call, GlobalRef(_HOLLIGHT_MODULE, :parse_term), s)
end

macro holtype_str(s)
    s isa String ||
        throw(ArgumentError("@holtype_str expects a string literal"))
    isempty(strip(s)) &&
        throw(ArgumentError("@holtype_str requires a nonempty HOL type literal"))
    return Expr(:call, GlobalRef(_HOLLIGHT_MODULE, :parse_type), s)
end

macro prove(goal, block)
    block isa Expr && block.head == :block ||
        throw(ArgumentError("@prove requires a begin/end block of tactics"))
    steps = Any[]
    for ex in block.args
        ex isa LineNumberNode && continue
        push!(steps, ex)
    end
    isempty(steps) &&
        throw(ArgumentError("@prove requires at least one tactic step"))
    args = Any[esc(goal)]
    for st in steps
        push!(args, esc(st))
    end
    return Expr(:call, GlobalRef(_HOLLIGHT_MODULE, :prove), args...)
end
