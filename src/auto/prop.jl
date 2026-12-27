# A partial valuation returns the first undecided atom, or a Boolean and
# (during replay only) a proof of the formula or its negation, respectively.
# Quantifiers, predicates and equalities at non-Boolean types stay opaque.
function prop_op(t::Term)
    t isa Constant && t.name in ("T", "F") && return t.name
    t isa Application || return ""
    t.fn isa Constant && t.fn.name == "~" && return "~"
    t.fn isa Application && t.fn.fn isa Constant || return ""
    op = t.fn.fn.name
    op in ("/\\", "\\/", "==>") && return op
    return op == "=" && type_of(t.arg) == Port.bool_ty ? op : ""
end

function prop_atoms!(atoms, t::Term)
    op = prop_op(t)
    if op == ""
        push!(atoms, t)
    elseif t isa Application && op == "~"
        prop_atoms!(atoms, t.arg)
    elseif t isa Application
        prop_atoms!(atoms, t.fn.arg)
        prop_atoms!(atoms, t.arg)
    end
    return atoms
end

# Search the component of the goal first. Keep disconnected premises too,
# since they may themselves be inconsistent (also useful when proving F).
function prop_prioritize(target, pending)
    length(pending) < 2 && return pending
    atoms = [prop_atoms!(Term[], conclusion(h)) for h in pending]
    uses = Dict{Term, Vector{Int}}()
    for (i, terms) in enumerate(atoms), t in terms
        push!(get!(Vector{Int}, uses, t), i)
    end
    order = Int[]
    seen = falses(length(pending))
    queue = prop_atoms!(Term[], target)
    while !isempty(queue)
        for i in pop!(uses, pop!(queue), ())
            seen[i] && continue
            seen[i] = true
            push!(order, i)
            append!(queue, atoms[i])
        end
    end
    return pending[append!(order, findall(!, seen))]
end

prop_absurd(n, p) = _port_apply("NOT_ELIM", n)(p)
prop_refute(t, h) = _port_apply("NOT_INTRO", _port_apply("DISCH", t, h))

function prop_eval(t::Term, env, replay::Bool)::Tuple{Union{Bool, Missing}, Union{Nothing, Term, Theorem}}
    op = prop_op(t)
    if op == "T"
        return true, replay ? theorem("TRUTH") : nothing
    elseif op == "F"
        return false, replay ? _port_apply("EQF_ELIM", refl(t)) : nothing
    elseif !(t isa Application) || op == ""
        known = get(env, t, nothing)
        isnothing(known) && return (missing, t)
        return first(known), replay ? last(known) : nothing
    elseif op == "~"
        v, h = prop_eval(t.arg, env, replay)
        (!replay || ismissing(v) || !v) && return (!v, h)
        return false, prop_refute(t, prop_absurd(assume(t), h))
    end

    a, b = t.fn.arg, t.arg
    x, hx = prop_eval(a, env, replay)
    y, hy = prop_eval(b, env, replay)
    v = op == "/\\" ? x & y : op == "\\/" ? x | y : op == "==>" ? !x | y : x == y
    ismissing(v) && return (missing, ismissing(x) ? hx : hy)
    replay || return (v, nothing)

    if op == "/\\"
        v && return (true, conj(hx, hy))
        left = x === false
        h = _port_apply(left ? "CONJUNCT1" : "CONJUNCT2", assume(t))
        return false, prop_refute(t, prop_absurd(left ? hx : hy, h))
    elseif op == "\\/"
        x === true && return (true, _port_apply("DISJ1", hx, b))
        y === true && return (true, _port_apply("DISJ2", a, hy))
        h = _port_apply(
            "DISJ_CASES", assume(t),
            prop_absurd(hx, assume(a)), prop_absurd(hy, assume(b))
        )
        return false, prop_refute(t, h)
    elseif op == "==>"
        if v
            h = y === true ? hy : _port_apply("CONTR", b, prop_absurd(hx, assume(a)))
            return true, _port_apply("DISCH", a, h)
        end
        return false, prop_refute(t, prop_absurd(hy, assume(t)(hx)))
    end
    # Equality has a definite truth value only when both sides do.
    left_true = x::Bool
    if v
        intro = left_true ? "EQT_INTRO" : "EQF_INTRO"
        return true, trans(_port_apply(intro, hx), sym(_port_apply(intro, hy)))
    else
        p = left_true ? eq_mp(assume(t), hx) : eq_mp(sym(assume(t)), hy)
        return false, prop_refute(t, prop_absurd(left_true ? hy : hx, p))
    end
end

function prop_proof(target::Term, facts::Vector{Theorem}, charge)::Union{Theorem, Nothing}
    # Unit literals are already justified. Never branch on unrelated units.
    env = Dict{Term, Tuple{Bool, Theorem}}()
    pending = Theorem[]
    for h in facts
        t = conclusion(h)
        op = prop_op(t)
        if op == "" || (op == "~" && prop_op(t.arg) == "")
            a = op == "" ? t : t.arg
            if haskey(env, a) && env[a][1] != (op == "")
                other = env[a][2]
                bot = op == "" ? prop_absurd(other, h) : prop_absurd(h, other)
                return _port_apply("CONTR", target, bot)
            end
            env[a] = (op == "", h)
        else
            push!(pending, h)
        end
    end

    ordered = prop_prioritize(target, pending)
    return prop_branch(target, ordered, env, charge, 0)
end

function prop_branch(target::Term, ordered, env, charge, depth)::Union{Theorem, Nothing}
    value, atom = prop_eval(target, env, false)
    value === true && return last(prop_eval(target, env, true))
    for h in ordered
        t = conclusion(h)
        v, next = prop_eval(t, env, false)
        if v === false
            bot = prop_absurd(last(prop_eval(t, env, true)), h)
            return _port_apply("CONTR", target, bot)
        end
        isnothing(atom) && ismissing(v) && (atom = next)
    end
    (isnothing(atom) || depth >= 6) && return nothing
    # The valuation-only pass returns the next atom, never a proof.
    atom isa Term || error("expected a propositional decision variable")
    charge()
    env[atom] = (true, assume(atom))
    yes = prop_branch(target, ordered, env, charge, depth + 1)
    isnothing(yes) && return nothing
    env[atom] = (false, assume(¬atom))
    no = prop_branch(target, ordered, env, charge, depth + 1)
    isnothing(no) && return nothing
    delete!(env, atom)
    return _port_apply("DISJ_CASES", theorem("EXCLUDED_MIDDLE")(atom), yes, no)
end

# Expose Boolean structure discovered by congruence, e.g. a predicate
# applied to an equal constructor value. Cut cyclic definitions and keep
# the original term when the local expansion allowance runs out.
function expose(cc, t, seen = Set{Term}(), fuel = Ref(64))
    (t in seen || fuel[] == 0) && return refl(t)
    fuel[] -= 1
    push!(seen, t)
    op = prop_op(t)
    if op == ""
        for u in members(cc, t)
            (u in seen || prop_op(u) == "") && continue
            return trans(explain(cc, t, u)::Theorem, expose(cc, u, seen, fuel))
        end
    elseif t isa Application && op == "~"
        return congruence(refl(t.fn), expose(cc, t.arg, seen, fuel))
    elseif t isa Application
        a = expose(cc, t.fn.arg, seen, fuel)
        b = expose(cc, t.arg, seen, fuel)
        return congruence(congruence(refl(t.fn.fn), a), b)
    end
    return refl(t)
end
