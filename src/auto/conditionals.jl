# A recursive equation can expose a conditional absent from the goal.
# The equality graph only interns applications outside binders, so these
# tests are safe to split in the current context.
function split_conditional(s, db, goal, context, inductions, depth)
    for t in terms(db.cc)
        t isa Application && binary(t.fn, "COND") || continue
        s()
        test = t.fn.fn.arg
        equivalent(db.cc, test, Constant("T")) && continue
        equivalent(db.cc, test, Constant("F")) && continue
        atom = unary(test, "~") ? test.arg : test
        report(s, "split", atom)
        positive = assume(atom)
        negative = assume(¬atom)
        denied = prop_refute(¬atom, prop_absurd(negative, positive))
        # A branch may collapse a recursive call onto its own argument,
        # giving E-matching unboundedly many equivalent expansions.
        rounds = s.rounds
        try
            s.rounds = min(rounds, 4)
            yes = search(s, goal, [context; positive; denied], inductions, depth + 1)
            isnothing(yes) && return nothing
            no = search(s, goal, [context; negative], inductions, depth + 1)
            isnothing(no) && return nothing
            return _port_apply("DISJ_CASES", theorem("EXCLUDED_MIDDLE")(atom), yes, no)
        finally
            s.rounds = rounds
        end
    end
    return nothing
end

# When P a is known, an equality x = a can decide P x. A purely
# propositional valuation misses that congruence in a disjunction.
function guard_congruences!(s, db)
    cc = db.cc
    for t in terms(cc)
        t isa Application && binary(t.fn, "COND") || continue
        p = t.fn.fn.arg
        p isa Application || continue
        equivalent(cc, p, Constant("T")) || equivalent(cc, p, Constant("F")) || continue
        for eq in terms(cc)
            Port.is_eq(eq) || continue
            s()
            a, b = Port.dest_eq(eq)
            p.arg in (a, b) || continue
            haskey(cc.index, p.fn(a == p.arg ? b : a)) || continue
            fact = congruence(refl(p.fn), assume(eq))
            push!(db.facts, _port_apply("DISCH", eq, fact))
        end
    end
    return nothing
end
