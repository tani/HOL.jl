# A branch owns its equality graph, ground facts and instantiation history.
# A failed alternative never leaves hypothetical equations in another branch.
struct Database
    cc::Closure
    facts::Vector{Theorem}
    known::Dict{Term, Theorem}
    rules::Vector{Rule}
    fired::Set{Term}
end
Database() = Database(Closure(), Theorem[], Dict{Term, Theorem}(), Rule[], Set{Term}())

function record!(db, th)
    t = conclusion(th)
    haskey(db.known, t) && return false
    db.known[t] = th
    push!(db.facts, th)
    intern!(db.cc, t)
    if Port.is_eq(t)
        merge!(db.cc, th)
    elseif unary(t, "~")
        merge!(db.cc, _port_apply("EQF_INTRO", th))
    end
    merge!(db.cc, _port_apply("EQT_INTRO", th))
    return true
end

function add!(db, th::Theorem)
    record!(db, th) || return
    t = conclusion(th)
    return if binary(t, "/\\")
        for part in destruct(th)
            add!(db, part)
        end
    elseif binder(t, "!")
        compile!(db, th, false)
        if binder(t.arg.body, "?")
            # Specialize the checked choice equivalence. The chosen
            # function may depend on the outer universally bound argument.
            x, abs = t.arg.binder, t.arg.body.arg
            skolem = instantiate_types(
                theorem("SKOLEM_THM"),
                [Port.aty => type_of(x), Port.bty => type_of(abs.binder)]
            )
            law = _port_apply("BETA_RULE", skolem(lambda(x, abs)))
            alpha_equivalent(conclusion(law).fn.arg, t) && add!(db, eq_mp(law, th))
        end
    elseif binder(t, "?")
        # A single checked choice term is shared by all conjuncts.
        add!(db, _port_apply("SELECT_RULE", th))
    elseif unary(t, "~") && unary(t.arg, "~")
        add!(db, _port_apply("CCONTR", t.arg.arg, prop_absurd(th, assume(t.arg))))
    elseif unary(t, "~") && (binder(t.arg, "!") || binder(t.arg, "?"))
        op = binder(t.arg, "!") ? "NOT_FORALL_THM" : "NOT_EXISTS_THM"
        abs = t.arg.arg
        law = instantiate_types(theorem(op), [Port.aty => type_of(abs.binder)])(abs)
        add!(db, eq_mp(contract_motive(law), th))
    end
end

# Open only explicit quantifiers in local facts. A closed theorem supplied
# by the user can additionally be instantiated in its free variables/types.
function compile!(db, th, schematic, rigid = schematic ? Variable[] : free_variables(conclusion(th)))
    t = conclusion(th)
    return if binary(t, "/\\")
        for part in destruct(th)
            compile!(db, part, schematic, rigid)
        end
    elseif binder(t, "!")
        x = Port.variant([rigid; free_variables(t); hypotheses(th)], t.arg.binder)
        compile!(db, th(x), schematic, rigid)
    else
        vars = setdiff(free_variables(t), rigid)
        poly = schematic && Port.type_vars_in_term(t) isa Port.PCons
        if isempty(vars) && !poly
            add!(db, th)
        else
            # Prevent distinct schematic variables of the same name from
            # collapsing when their types specialize to the same type.
            if poly && !allunique(v.name for v in vars)
                fresh = [Variable("_auto$i", v.ty) for (i, v) in enumerate(vars)]
                th = substitute(th, (v => w for (v, w) in zip(vars, fresh)))
                vars = fresh
            end
            push!(db.rules, Rule(th, Set(vars), poly))
        end
    end
end

function lookup(db, goal::Term)::Union{Theorem, Nothing}
    haskey(db.known, goal) && return db.known[goal]
    if Port.is_eq(goal)
        eq = explain(db.cc, Port.dest_eq(goal)...)
        isnothing(eq) || return eq
    elseif unary(goal, "~")
        eq = explain(db.cc, goal.arg, Constant("F"))
        isnothing(eq) || return _port_apply("EQF_ELIM", eq)
    end
    eq = explain(db.cc, goal, Constant("T"))
    isnothing(eq) || return _port_apply("EQT_ELIM", eq)
    if binary(goal, "/\\")
        a = lookup(db, goal.fn.arg)
        isnothing(a) && return nothing
        b = lookup(db, goal.arg)
        isnothing(b) || return conj(a, b)
    end
    return nothing
end

function propagate!(s, db, cursor)
    # Modus ponens can add more implications. Revisit earlier implications
    # after a merge, as their antecedents may have become true modulo equality.
    while true
        # Redexes can first appear after a higher-order instantiation.
        # Reduce once per node, retaining the original term for matching.
        while cursor <= length(terms(db.cc))
            t = terms(db.cc)[cursor]
            cursor += 1
            if t isa Application && t.fn isa Abstraction
                s()
                merge!(db.cc, beta_conv(t))
            elseif s.extended && Port.is_eq(t) && alpha_equivalent(t.fn.arg, t.arg)
                # A predicate definition may reduce its premise to x = x.
                s()
                merge!(db.cc, _port_apply("EQT_INTRO", trans(refl(t.fn.arg), refl(t.arg))))
            end
        end
        close!(db.cc)
        n = length(db.facts)
        for i in 1:n
            th = db.facts[i]
            t = conclusion(th)
            if unary(t, "~")
                positive = lookup(db, t.arg)
                isnothing(positive) || add!(db, prop_absurd(th, positive))
                continue
            end
            binary(t, "==>") || continue
            haskey(db.known, t.arg) && continue
            premise = lookup(db, t.fn.arg)
            isnothing(premise) || add!(db, th(premise))
        end
        length(db.facts) == n && break
    end
    return cursor
end

# Specialize choice only at predicates and arguments already present.
# Generating a new Hilbert term for every predicate would self-trigger.
function choice_instances!(s, db)
    nodes = terms(db.cc)
    any(t -> unary(t, "@"), nodes) || return
    candidates = copy(nodes)
    for t in candidates
        unary(t, "@") || continue
        ty = type_of(t)
        rule = instantiate_types(theorem("SELECT_AX"), [Port.aty => ty])(t.arg)
        for x in candidates
            s()
            length(db.fired) >= s.instances && return
            x != t && type_of(x) == ty || continue
            h = rule(x)
            push!(db.fired, conclusion(h))
            add!(db, h)
        end
    end
    return
end

function saturate!(s, db, goal)
    intern!(db.cc, goal)
    s.extended && s.rounds > 0 && choice_instances!(s, db)
    cursor = 1
    for round in 0:s.rounds
        cursor = propagate!(s, db, cursor)
        proof = lookup(db, goal)
        isnothing(proof) || return proof
        bot = lookup(db, Constant("F"))
        isnothing(bot) || return _port_apply("CONTR", goal, bot)
        (round == s.rounds || length(db.fired) >= s.instances) && break
        # No self-triggering within a round. The round bound controls the
        # generation of new terms, independently of the global work budget.
        before = length(db.facts)
        nodes = copy(terms(db.cc))
        facts = copy(db.facts)
        todo = Theorem[]
        for rule in db.rules
            for env in instances(rule, db.cc, nodes, facts, s)
                th = instantiate(rule, env)
                t = conclusion(th)
                t in db.fired && continue
                push!(db.fired, t)
                push!(todo, th)
                length(db.fired) >= s.instances && break
            end
            length(db.fired) >= s.instances && break
        end
        for th in todo
            add!(db, th)
        end
        length(db.facts) == before && break
    end
    return nothing
end
