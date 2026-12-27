# A statement proved in one slice remains available in later slices. Only
# replace an obligation with the checked proof of that very obligation.
function prepare_transport(target, context, lemmas; max_steps, remaining, kwargs...)
    remaining[] = max_steps
    facts = Theorem[h for h in lemmas if h isa Theorem]
    for claim in lemmas
        claim isa Term || continue
        proof = normalize_search(claim, context, facts; max_steps = remaining[], remaining, kwargs...)
        push!(facts, proof)
    end
    return transport(target, context, facts; max_steps = remaining[], remaining, kwargs...)
end

# A bounded portfolio interleaved with a persistent stream of proof codes.
# The heuristics finish after one pass. The stream has no depth/round bound.
function schedule(
        target, context, lemmas; max_steps::Union{Int, Nothing} = 200_000,
        max_rounds::Int = 8, max_instances::Int = 128, max_depth::Int = 48,
        max_inductions::Int = 1, definitions::Bool = true,
        trace::Union{Nothing, IO} = nothing, strategy::Symbol = :portfolio,
        discovery::Bool = true
    )
    strategy in (:portfolio, :enumerate, :direct) || throw(ArgumentError("unknown auto strategy"))
    bounded = !isnothing(max_steps)
    !bounded && strategy == :direct && throw(ArgumentError("direct search needs a finite budget"))
    budget = something(max_steps, 200_000)
    min(budget, max_rounds, max_instances, max_depth, max_inductions) >= 0 ||
        throw(ArgumentError("auto: bounds must be nonnegative"))
    type_of(target) == Port.bool_ty || throw(ArgumentError("auto: expected a proposition"))
    allowed = Term[p for h in context for p in hypotheses(h)]
    for h in lemmas
        if h isa Theorem
            all(p -> any(q -> alpha_equivalent(p, q), allowed), hypotheses(h)) ||
                throw(ArgumentError("auto: lemma has out-of-scope hypotheses"))
        elseif type_of(h) != Port.bool_ty
            throw(ArgumentError("auto: expected a proposition"))
        end
    end

    options = (; max_instances, max_depth, max_inductions, definitions, trace)
    if strategy == :direct
        return run(
            target, context, lemmas; max_steps = budget, max_rounds,
            extended = false, options...
        )
    end

    stream = Enumeration(target, context, lemmas, definitions)
    if strategy == :enumerate
        if bounded
            proof = advance!(stream, budget, trace)
            isnothing(proof) || return proof
            throw(AutoFailure("work budget exhausted"))
        end
    else
        # Reserve an increasing number of codes even for the finite API.
        # Increase without limit as max_steps grows. Each decode costs one
        # work unit, not one machine instruction.
        slice = budget ÷ 4096
        left = budget - 6slice
        proved = Dict{Term, Theorem}()
        failure = AutoFailure("work budget exhausted")
        short = any(h -> h isa Term, lemmas) ? 2 : 3
        for (engine, rounds, limit, enabled) in (
                (run, max_rounds, left - 2 * (left ÷ 5), true),
                (normalize_search, max_rounds, left ÷ 6, true),
                (run, short, left ÷ 8, max_rounds > short),
                (prepare_transport, max_rounds, left ÷ 10, !isempty(lemmas)),
                (unfold_search, max_rounds, left ÷ 32, definitions),
                (discover, max_rounds, left, discovery),
            )
            remaining = Ref(min(left, limit))
            grant = remaining[]
            if grant > 0 && enabled
                hints = Union{Term, Theorem}[h isa Term ? get(proved, h, h) : h for h in lemmas]
                extra = engine === run ? (; proved) : (;)
                isnothing(trace) || println(trace, "try ", engine, " rounds=", rounds, " steps=", grant)
                try
                    return engine(
                        target, copy(context), hints; max_steps = grant,
                        max_rounds = rounds, remaining, options..., extra...
                    )
                catch err
                    if err isa AutoFailure
                        engine === run && (failure = err)
                    elseif err isa HolError
                        # A rejected heuristic inference must never stop the
                        # complete stream. Keep interrupts and bugs visible.
                        isnothing(trace) || println(trace, "rejected ", engine, " ", err)
                    else
                        rethrow()
                    end
                end
                left -= grant - remaining[]
            end
            if slice > 0
                proof = advance!(stream, slice, trace)
                isnothing(proof) || return proof
            end
        end
        bounded && throw(failure)
    end

    while true
        yield()
        proof = advance!(stream, 256, trace)
        isnothing(proof) || return proof
    end
    return
end
