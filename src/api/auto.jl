using .Auto: AutoFailure
export auto, auto!, AutoFailure

"""
    auto(target::Term, lemmas...; kwargs...) -> Theorem

Prove a closed sequent with checked lemmas, definitions and structural
induction. Pass a vector or individual arguments. Each `Term` is a required
intermediate claim. Claims are retried after other claims succeed. Only
proved `Theorem`s become available as premises. Search failure throws
`AutoFailure`.
Bounds are `max_steps=200_000`, `max_rounds=8`, `max_instances=128`,
`max_depth=48` and `max_inductions=1`. Use `definitions=false` to disable
automatic definitions, `discovery=false` to suppress algebraic conjectures,
and `trace=stdout` to inspect attempts.

The default `strategy=:portfolio` interleaves bounded tactics with primitive
proof enumeration. Set `max_steps=nothing` to continue enumeration without a
cutoff. This semidecides derivability over the fixed theory (with definitions
enabled), assuming unlimited resources. A false goal or a false required
claim may run forever. Use `strategy=:enumerate` to isolate enumeration or
`strategy=:direct` for the original bounded search.
"""
function auto(target::Term, lemmas::Union{Term, Theorem}...; kwargs...)
    return _with_big_stack() do
        Auto.schedule(target, Theorem[], lemmas; kwargs...)
    end
end

"""
    auto!(g::ProofGoal, lemmas...; kwargs...)

Solve the focused goal with `auto` and its local hypotheses. The goal
remains unchanged if the search fails.
"""
function auto!(g::ProofGoal, lemmas::Union{Term, Theorem}...; kwargs...)
    return _with_big_stack() do
        goal = _focus(g)
        isnothing(goal.justify) || throw(ArgumentError("goal already refined"))
        context = Theorem[h for (_, h) in Port.pvector(goal.assumptions)]
        th = Auto.schedule(goal.target, context, lemmas; kwargs...)
        exact!(goal, th)
    end
end


auto(target::Term, lemmas::AbstractVector; kwargs...) = auto(target, lemmas...; kwargs...)
auto!(g::ProofGoal, lemmas::AbstractVector; kwargs...) = auto!(g, lemmas...; kwargs...)
