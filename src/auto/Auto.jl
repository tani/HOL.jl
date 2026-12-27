# Native Julia proof search. This module only consumes checked theorems.
module Auto

using ..HOL
import ..HOL: Port, _port_apply

struct AutoFailure <: Exception
    reason::String
end
Base.showerror(io::IO, e::AutoFailure) = print(io, "auto: ", e.reason)

unary(t, op) = t isa Application && t.fn isa Constant && t.fn.name == op
binder(t, op) = unary(t, op) && t.arg isa Abstraction
binary(t, op) = t isa Application && unary(t.fn, op)

include("congruence.jl")
include("matching.jl")
include("saturation.jl")
include("prop.jl")
include("induction.jl")
include("search.jl")

# An explicit list of defining equations, never the theorem being sought
# by name. Only follow constants reachable from the input sequents.
const EQUATIONS = Dict(
    "+" => "ADD", "*" => "MULT", "EXP" => "EXP", "I" => "I_THM", "o" => "o_THM",
    (
        n => n for n in (
                "APPEND", "MAP", "REVERSE", "LENGTH", "MEM", "ALL", "EX",
                "FILTER", "ITLIST",
            )
    )...
)

function definitions!(hints, t, seen)
    return if t isa Application
        definitions!(hints, t.fn, seen)
        definitions!(hints, t.arg, seen)
    elseif t isa Abstraction
        definitions!(hints, t.body, seen)
    elseif t isa Constant && !(t.name in seen)
        push!(seen, t.name)
        info = get(HOL._FUNCTIONS_BY_HOL, t.name, nothing)
        eq = if !isnothing(info)
            info.equations
        elseif haskey(EQUATIONS, t.name)
            theorem(EQUATIONS[t.name])
        else
            return
        end
        push!(hints, eq)
        definitions!(hints, conclusion(eq), seen)
    end
end

function run(
        target, context, lemmas; max_steps::Int = 200_000, max_rounds::Int = 8,
        max_instances::Int = 128, max_depth::Int = 48, max_inductions::Int = 1,
        proved = nothing, extended::Bool = true, remaining::Union{Nothing, Ref{Int}} = nothing,
        definitions::Bool = true, trace::Union{Nothing, IO} = nothing
    )
    type_of(target) == Port.bool_ty || throw(ArgumentError("auto: expected a proposition"))
    min(max_steps, max_rounds, max_instances, max_depth, max_inductions) >= 0 ||
        throw(ArgumentError("auto: bounds must be nonnegative"))
    allowed = Term[p for h in context for p in hypotheses(h)]
    admissible(h) = all(p -> any(q -> alpha_equivalent(p, q), allowed), hypotheses(h))
    hints, principles = Theorem[], Theorem[]
    function remember!(th)
        admissible(th) || throw(ArgumentError("auto: lemma has out-of-scope hypotheses"))
        return if !isempty(hypotheses(th))
            push!(context, th)
        elseif is_induction(th)
            push!(principles, th)
        else
            push!(hints, th)
        end
    end
    pending = Term[]
    for lemma in lemmas
        if lemma isa Theorem
            remember!(lemma)
        else
            lemma isa Term && type_of(lemma) == Port.bool_ty ||
                throw(ArgumentError("auto: expected a theorem or proposition"))
            push!(pending, lemma)
        end
    end
    if definitions
        seen = Set{String}()
        definitions!(hints, target, seen)
        for p in pending
            definitions!(hints, p, seen)
        end
        for h in [context; hints]
            definitions!(hints, conclusion(h), seen)
        end
    end
    s = Search(
        extended, max_steps, max_rounds, max_instances, max_depth, trace,
        unique!(hints), principles, Set{Tuple{Term, Int, Int}}()
    )
    try
        function prove_one(goal)
            # Try the non-inductive search first, then deepen one induction
            # at a time. All attempts share the same work budget.
            for n in 0:max_inductions
                proof = search(s, goal, context, n)
                isnothing(proof) && continue
                alpha_equivalent(conclusion(proof), goal) && admissible(proof) ||
                    error("auto: invalid reconstructed sequent")
                report(s, "proved", goal)
                return proof
            end
            return nothing
        end

        # Statements are proof obligations. Only the checked result of an
        # earlier success enters the context, so even cyclic input is safe.
        while !isempty(pending)
            deferred = Term[]
            for p in pending
                th = prove_one(p)
                if isnothing(th)
                    report(s, "deferred", p)
                    push!(deferred, p)
                else
                    remember!(th)
                    isnothing(proved) || (proved[p] = th)
                end
            end
            length(deferred) == length(pending) &&
                throw(AutoFailure("could not prove intermediate lemma: $(first(deferred))"))
            pending = deferred
        end
        result = prove_one(target)
        isnothing(result) && throw(AutoFailure("no proof found within search limits"))
        return result
    finally
        isnothing(remaining) || (remaining[] = max(0, s.remaining))
    end
end

include("normalization.jl")
include("unfold.jl")
include("transport.jl")
include("numerals.jl")
include("discovery.jl")
include("enumeration.jl")
include("schedule.jl")
end
