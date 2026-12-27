mutable struct Search
    extended::Bool
    remaining::Int
    rounds::Int
    instances::Int
    depth::Int
    trace::Union{Nothing, IO}
    hints::Vector{Theorem}
    schemes::Vector{Theorem}
    active::Set{Tuple{Term, Int, Int}}
end

include("conditionals.jl")

function (s::Search)()
    s.remaining -= 1
    return s.remaining < 0 && throw(AutoFailure("work budget exhausted"))
end

function report(s, label, goal)
    return isnothing(s.trace) || println(s.trace, label, " ", goal)
end

function fresh(goal, context, x)
    avoid = Term[goal]
    for h in context
        push!(avoid, conclusion(h))
        append!(avoid, hypotheses(h))
    end
    return Port.variant(avoid, x)
end

function schemes(s, ty)
    out = copy(s.schemes)
    ty isa TypeApplication || return out
    if ty.name == "num"
        push!(out, theorem("num_INDUCTION"))
    elseif ty.name == "list"
        push!(out, theorem("list_INDUCT"))
    elseif haskey(HOL._DATATYPES, ty.name)
        push!(out, HOL._DATATYPES[ty.name].induction)
    end
    return unique(out)
end

function search(s, goal::Term, context, inductions, depth = 0)::Union{Nothing, Theorem}
    s()
    depth > s.depth && return nothing
    key = (goal, length(context), inductions)
    key in s.active && return nothing
    push!(s.active, key)
    try
        return attempt(s, goal, context, inductions, depth)
    finally
        delete!(s.active, key)
    end
end

function attempt(s, goal::Term, context, inductions, depth)
    report(s, "goal", goal)
    for facts in (context, s.hints), h in facts
        alpha_equivalent(conclusion(h), goal) && return h
    end
    if Port.is_eq(goal) && alpha_equivalent(goal.fn.arg, goal.arg)
        return trans(refl(goal.fn.arg), refl(goal.arg))
    end
    if binder(goal, "!")
        abs = goal.arg::Abstraction
        x = fresh(goal, context, abs.binder)
        body = substitute(abs.body, [abs.binder => x])
        th = search(s, body, context, inductions, depth + 1)
        isnothing(th) || return gen(x, th)
        # Revisit the quantified conjecture, preserving all later binders
        # in its induction motive (e.g. a changing accumulator).
        if inductions > 0 && Port.vfree_in(x, body)
            for scheme in schemes(s, type_of(x))
                rule = induction_rule(goal, scheme)
                isnothing(rule) && continue
                report(s, "induction", goal)
                cases = search(s, conclusion(rule).fn.arg, context, inductions - 1, depth + 1)
                isnothing(cases) || return rule(cases)
            end
        end
        return nothing
    elseif binary(goal, "==>")
        p = goal.fn.arg
        th = search(s, goal.arg, [context; assume(p)], inductions, depth + 1)
        return isnothing(th) ? nothing : _port_apply("DISCH", p, th)
    elseif binary(goal, "/\\")
        a = search(s, goal.fn.arg, context, inductions, depth + 1)
        isnothing(a) && return nothing
        b = search(s, goal.arg, context, inductions, depth + 1)
        return isnothing(b) ? nothing : conj(a, b)
    end

    db = Database()
    for hint in s.hints
        compile!(db, hint, true)
    end
    for local_fact in context
        add!(db, local_fact)
    end
    th = saturate!(s, db, goal)
    isnothing(th) || return th
    s.extended && guard_congruences!(s, db)
    expanded = expose(db.cc, goal)
    rhs = conclusion(expanded).arg
    if rhs != goal
        proof = prop_proof(rhs, db.facts, s)
        isnothing(proof) || return eq_mp(sym(expanded), proof)
    end
    th = prop_proof(goal, db.facts, s)
    isnothing(th) || return th

    if s.extended && depth < s.depth
        th = split_conditional(s, db, goal, context, inductions, depth)
        isnothing(th) || return th
    end

    if unary(goal, "~")
        bot = search(s, Constant("F"), [context; assume(goal.arg)], inductions, depth + 1)
        isnothing(bot) || return prop_refute(goal.arg, bot)
    elseif Port.is_eq(goal)
        a, b = Port.dest_eq(goal)
        ty = type_of(a)
        if ty == Port.bool_ty
            left = search(s, a, [context; assume(b)], inductions, depth + 1)
            if !isnothing(left)
                right = search(s, b, [context; assume(a)], inductions, depth + 1)
                isnothing(right) || return deduct_antisym(left, right)
            end
        elseif ty isa TypeApplication && ty.name == "fun"
            ext = instantiate_types(
                theorem("FUN_EQ_THM"),
                [Port.aty => ty.args[1], Port.bty => ty.args[2]]
            )(a)(b)
            pointwise = search(s, conclusion(ext).arg, context, inductions, depth + 1)
            isnothing(pointwise) || return eq_mp(sym(ext), pointwise)
        end
    end

    # Ground backward application can require genuine proof search, e.g.
    # when an antecedent is itself an implication or an existential.
    for h in db.facts
        t = conclusion(h)
        binary(t, "==>") || continue
        eq = explain(db.cc, t.arg, goal)
        isnothing(eq) && continue
        a = search(s, t.fn.arg, context, inductions, depth + 1)
        isnothing(a) || return eq_mp(eq, h(a))
    end
    if binder(goal, "?")
        th = witnesses(s, db, goal, context, inductions, depth)
        isnothing(th) || return th
    elseif binary(goal, "\\/")
        a, b = goal.fn.arg, goal.arg
        left = search(s, a, context, inductions, depth + 1)
        isnothing(left) || return _port_apply("DISJ1", left, b)
        right = search(s, b, context, inductions, depth + 1)
        isnothing(right) || return _port_apply("DISJ2", a, right)
    end
    for h in db.facts
        t = conclusion(h)
        binary(t, "\\/") || continue
        a, b = t.fn.arg, t.arg
        isnothing(lookup(db, a)) && isnothing(lookup(db, b)) || continue
        left = search(s, goal, [context; assume(a)], inductions, depth + 1)
        isnothing(left) && continue
        right = search(s, goal, [context; assume(b)], inductions, depth + 1)
        isnothing(right) || return _port_apply("DISJ_CASES", h, left, right)
    end
    return nothing
end

function witnesses(s, db, goal, context, inductions, depth)
    v = goal.arg.binder
    body = (goal.arg::Abstraction).body
    # Include ground subterms of the body, without extracting terms from
    # beneath inner binders. HOL types are inhabited, even with no ground term.
    pool = Closure()
    intern!(pool, body)
    candidates = Term[t for t in terms(db.cc) if type_of(t) == type_of(v)]
    append!(
        candidates, (
            t for t in terms(pool) if type_of(t) == type_of(v) &&
                !Port.vfree_in(v, t)
        )
    )
    push!(candidates, fresh(goal, context, v))
    unique!(candidates)
    for quick in (true, false), x in candidates
        s()
        p = substitute(body, [v => x])
        h = quick ? lookup(db, p) : search(s, p, context, inductions, depth + 1)
        if !isnothing(h)
            report(s, "witness", x)
            return _port_apply("EXISTS", (goal, x), h)
        end
    end
    return nothing
end
