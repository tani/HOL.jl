# Convert a one-point existential to a substitution using CHOOSE and EXISTS.
# Useful after unfolding comprehensions, but independent of set syntax.
function one_point(t::Application)
    abs = t.arg::Abstraction
    x, body = abs.binder, abs.body
    binary(body, "/\\") || return nothing
    for right in (true, false)
        p, e = right ? (body.fn.arg, body.arg) : (body.arg, body.fn.arg)
        Port.is_eq(e) || continue
        a, b = Port.dest_eq(e)
        v = a == x ? b : b == x ? a : continue
        Port.vfree_in(x, v) && continue
        h, eq = destruct(assume(body))
        right || ((h, eq) = (eq, h))
        a == x || (eq = sym(eq))
        subst = congruence(refl(lambda(x, p)), eq)
        lhs, rhs = Port.dest_eq(conclusion(subst))
        step = trans(sym(beta_conv(lhs)), trans(subst, beta_conv(rhs)))
        forward = _port_apply("CHOOSE", (x, assume(t)), eq_mp(step, h))
        q = assume(conclusion(forward))
        witness = right ? conj(q, refl(v)) : conj(refl(v), q)
        backward = _port_apply("EXISTS", (t, v), witness)
        return deduct_antisym(backward, forward)
    end
    return nothing
end

# Reduce equality of two explicit abstractions to equality of their bodies.
# No functional extensionality theorem is needed for this conversion.
function lambda_equality(t)
    x = fresh(t, Theorem[], t.fn.arg.binder)
    applied = congruence(assume(t), refl(x))
    lhs, rhs = Port.dest_eq(conclusion(applied))
    eq = trans(sym(beta_conv(lhs)), trans(applied, beta_conv(rhs)))
    forward = gen(x, eq)
    backward = abstract_rule(x, assume(conclusion(forward))(x))
    return deduct_antisym(backward, forward)
end

# Only unfold transparent lambda definitions. Leave logical connectives for
# the propositional solver and choice-based recursion for induction.
function unfold_conv(t::Term, defs::Dict{String, Theorem}, charge, depth)::Theorem
    charge()
    depth <= 0 && return refl(t)
    descend(x) = unfold_conv(x, defs, charge, depth - 1)
    if t isa Constant && haskey(defs, t.name)
        h = defs[t.name]
        env = Dict{String, HolType}()
        Port._matches_const_instance(type_of(conclusion(h).fn.arg), type_of(t), env) || return refl(t)
        eq = instantiate_types(h, type_pairs(env))
        return trans(eq, descend(conclusion(eq).arg))
    elseif t isa Abstraction
        return abstract_rule(t.binder, descend(t.body))
    elseif t isa Application
        th = congruence(descend(t.fn), descend(t.arg))
        u = conclusion(th).arg::Application
        if u.fn isa Abstraction
            eq = beta_conv(u)
            return trans(th, trans(eq, descend(conclusion(eq).arg)))
        elseif binder(u, "?")
            eq = one_point(u)
            isnothing(eq) || return trans(th, eq)
        elseif Port.is_eq(u) && u.fn.arg isa Abstraction && u.arg isa Abstraction
            return trans(th, lambda_equality(u))
        end
        return th
    end
    return refl(t)
end

function unfold_search(
        target, context, lemmas; max_steps = 200_000, remaining = nothing,
        max_depth = 48, definitions = true, kwargs...
    )
    fuel = isnothing(remaining) ? Ref(max_steps) : remaining
    fuel[] = max_steps
    function charge()
        fuel[] <= 0 && throw(AutoFailure("work budget exhausted"))
        fuel[] -= 1
        return nothing
    end
    definitions || throw(AutoFailure("unfolding disabled"))
    defs = Dict{String, Theorem}()
    for h in HOL.definitions()
        charge()
        c, rhs = Port.dest_eq(conclusion(h))
        c isa Constant && rhs isa Abstraction || continue
        c.name in ("=", "!", "?", "/\\", "\\/", "==>", "~", "T", "F") && continue
        defs[c.name] = h
    end

    # First prove any outstanding claims from definitions and the local
    # context alone. Replay the original goal with the resulting checked facts.
    facts = Theorem[h for h in lemmas if h isa Theorem]
    function solve(t)
        eq = unfold_conv(t, defs, charge, max_depth)
        goal = conclusion(eq).arg
        alpha_equivalent(t, goal) && throw(AutoFailure("no useful unfolding"))
        proof = run(
            goal, copy(context), Theorem[]; max_steps = fuel[], remaining = fuel,
            max_depth, definitions = false, kwargs...
        )
        return eq_mp(sym(eq), proof)
    end
    trace = get(kwargs, :trace, nothing)
    for p in lemmas
        p isa Term || continue
        push!(facts, solve(p))
        isnothing(trace) || println(trace, "proved by unfolding ", p)
    end
    if any(p -> p isa Term, lemmas)
        try
            return run(
                target, copy(context), facts; max_steps = fuel[], remaining = fuel,
                max_depth, definitions, kwargs...
            )
        catch err
            err isa AutoFailure || rethrow()
        end
    end
    return solve(target)
end
