# E-matching intentionally treats abstractions as opaque. A separate pass can
# safely rewrite under a binder using equations with no hypotheses. Each step
# constructs the equality to its input, including for nested quantifiers.
function normalization_rules(lemmas)
    db = Database()
    for h in lemmas
        h isa Theorem && isempty(hypotheses(h)) && compile!(db, h, true)
    end
    rules = Rule[]
    for r in [db.rules; [Rule(h, Set{Variable}(), false) for h in db.facts]]
        p = conclusion(r.proof)
        if unary(p, "~")
            r = Rule(_port_apply("EQF_INTRO", r.proof), r.variables, r.polymorphic)
            p = conclusion(r.proof)
        end
        Port.is_eq(p) || continue
        lhs = p.fn.arg
        lhs isa Application && all(x -> Port.vfree_in(x, lhs), r.variables) || continue
        push!(rules, r)
    end
    return rules
end

# Separate a known witness from the remaining existential search:
# (?x. (x = a \/ P x) /\ Q x) = (Q a \/ ?x. P x /\ Q x).
function extract_witness(t::Application)
    abs = t.arg::Abstraction
    x, body = abs.binder, abs.body
    binary(body, "/\\") && binary(body.fn.arg, "\\/") || return nothing
    d, q = body.fn.arg, (body::Application).arg
    e, p = d.fn.arg, d.arg
    Port.is_eq(e) && e.fn.arg == x && !Port.vfree_in(x, e.arg) || return nothing
    a = e.arg
    qa, rest = substitute(q, [x => a]), ∃(x, p ∧ q)

    # Eliminate x, splitting the disjunction in its specification.
    cases, qx = destruct(assume(body))
    eq = congruence(refl(lambda(x, q)), assume(e))
    lhs, rhs = Port.dest_eq(conclusion(eq))
    subst = trans(sym(beta_conv(lhs)), trans(eq, beta_conv(rhs)))
    yes = _port_apply("DISJ1", eq_mp(subst, qx), rest)
    no = _port_apply("DISJ2", qa, _port_apply("EXISTS", (rest, x), conj(assume(p), qx)))
    forward = _port_apply("CHOOSE", (x, assume(t)), _port_apply("DISJ_CASES", cases, yes, no))

    # Conversely, use either a or the witness to the residual existential.
    yes = _port_apply("DISJ1", refl(a), substitute(p, [x => a]))
    left = _port_apply("EXISTS", (t, a), conj(yes, assume(qa)))
    px, qx = destruct(assume(p ∧ q))
    no = _port_apply("DISJ2", e, px)
    witness = _port_apply("EXISTS", (t, x), conj(no, qx))
    right = _port_apply("CHOOSE", (x, assume(rest)), witness)
    backward = _port_apply("DISJ_CASES", assume(qa ∨ rest), left, right)
    return deduct_antisym(backward, forward)
end

function normal_form(t::Term, rules, cc, charge, active, depth)::Theorem
    charge()
    (depth < 1 || t in active) && return refl(t)
    push!(active, t)
    descend(x) = normal_form(x, rules, cc, charge, active, depth - 1)
    th = if t isa Abstraction
        abstract_rule(t.binder, descend(t.body))
    elseif t isa Application
        congruence(descend(t.fn), descend(t.arg))
    else
        refl(t)
    end
    u = conclusion(th).arg
    if Port.is_eq(u) && alpha_equivalent(u.fn.arg, u.arg)
        th = trans(th, _port_apply("EQT_INTRO", trans(refl(u.fn.arg), refl(u.arg))))
    elseif binder(u, "?")
        reduced = extract_witness(u)
        isnothing(reduced) || (th = trans(th, reduced))
    elseif u isa Application
        for rule in rules
            envs = Match[]
            lhs = conclusion(rule.proof).fn.arg
            matches!(envs, cc, rule, lhs, u, Match(), charge, true)
            isempty(envs) && continue
            eq = instantiate(rule, first(envs))
            a, b = Port.dest_eq(conclusion(eq))
            alpha_equivalent(a, u) && !alpha_equivalent(b, u) && !(b in active) || continue
            th = trans(trans(th, eq), descend(b))
            break
        end
    end
    delete!(active, t)
    return th
end

# Constructor injectivity can trigger a very large symmetric E-matching
# search. Instead reduce equations at the induction cases once and only
# send the resulting logical skeleton to the ground solver.
function constructor_rule(r)
    a = conclusion(r.proof).fn.arg
    return Port.is_eq(a) && a.fn.arg isa Application && a.arg isa Application
end

function has_existential(t)
    t isa Application && return binder(t, "?") || has_existential(t.fn) || has_existential(t.arg)
    return t isa Abstraction && has_existential(t.body)
end

function normalize_search(target, context, lemmas; max_steps = 200_000, remaining = nothing, max_inductions = 1, definitions = true, kwargs...)
    fuel = isnothing(remaining) ? Ref(max_steps) : remaining
    fuel[] = max_steps
    function charge()
        fuel[] <= 0 && throw(AutoFailure("work budget exhausted"))
        fuel[] -= 1
        return nothing
    end
    rules = normalization_rules(lemmas)
    rewrite_goal(t) = normal_form(t, rules, Closure(), charge, Set{Term}(), get(kwargs, :max_depth, 48))
    eq = isempty(rules) ? refl(target) : rewrite_goal(target)
    goal = conclusion(eq).arg
    if !alpha_equivalent(target, goal)
        th = run(goal, copy(context), lemmas; max_steps = fuel[], remaining = fuel, max_inductions, definitions, kwargs...)
        return eq_mp(sym(eq), th)
    end
    if max_inductions > 0 && binder(target, "!") && (any(constructor_rule, rules) || has_existential(target)) &&
            all(h -> h isa Theorem && isempty(hypotheses(h)), lemmas)
        eqs = Theorem[]
        definitions && definitions!(eqs, target, Set{String}())
        append!(rules, normalization_rules(eqs))
        schemes_in = Theorem[h for h in lemmas if is_induction(h)]
        opened = Variable[]
        while binder(goal, "!") && length(opened) < get(kwargs, :max_depth, 48)
            charge()
            for scheme in schemes((; schemes = schemes_in), type_of(goal.arg.binder))
                rule = induction_rule(goal, scheme)
                isnothing(rule) && continue
                cases = rewrite_goal(conclusion(rule).fn.arg)
                proof = run(
                    conclusion(cases).arg, copy(context), Theorem[]; max_steps = fuel[], remaining = fuel,
                    max_inductions = max_inductions - 1, definitions = false, kwargs...
                )
                return foldr(gen, opened; init = rule(eq_mp(sym(cases), proof)))
            end
            x = fresh(goal, context, goal.arg.binder)
            push!(opened, x)
            goal = substitute(goal.arg.body, [goal.arg.binder => x])
        end
    end
    throw(AutoFailure("no useful normalization"))
end
