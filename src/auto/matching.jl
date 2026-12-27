# A rule is a proved sequent. Only its marked variables may be substituted.
# In particular, the x in a local hypothesis P x is rigid, even if P x
# happens to be the conclusion of a theorem with fewer hypotheses.
struct Rule
    proof::Theorem
    variables::Set{Variable}
    polymorphic::Bool
    triggers::Vector{Term}
    premises::Vector{Term}
end

function conjuncts(t::Term)
    binary(t, "/\\") || return Term[t]
    return [conjuncts(t.fn.arg); conjuncts(t.arg)]
end

function horn(t::Term)
    ps = Term[]
    while binary(t, "==>")
        append!(ps, conjuncts(t.fn.arg))
        t = t.arg
    end
    return ps, t
end

function Rule(th::Theorem, vars::Set{Variable}, poly::Bool)
    ps, result = horn(conclusion(th))
    # Fire equations on the application side. A bare variable or constant
    # on the other side would cause expanding instantiations (e.g. x + 0).
    patterns = Port.is_eq(result) ? Term[Port.dest_eq(result)...] : Term[result]
    if Port.is_eq(result)
        a, b = Port.dest_eq(result)
        for (outer, inner) in ((a, b), (b, a))
            if inner in vars && outer isa Application && outer.arg isa Application &&
                    outer.arg.fn isa Variable
                # Inverse laws f (g x) = x should fire on g x as well,
                # e.g. to derive injectivity from a left inverse.
                push!(patterns, outer.arg)
            end
        end
    end
    if binary(result, "\\/")
        append!(patterns, (result.fn.arg, result.arg))
    end
    for i in eachindex(patterns)
        while unary(patterns[i], "~")
            patterns[i] = patterns[i].arg
        end
    end
    filter!(p -> !(p in vars) && all(v -> Port.vfree_in(v, p), vars), patterns)
    return Rule(th, vars, poly, patterns, ps)
end

struct Match
    values::Dict{Variable, Term}
    types::Dict{String, HolType}
end
Match() = Match(Dict{Variable, Term}(), Dict{String, HolType}())

# The trigger is traversed against the e-class at *each* application node.
# For example f(g x) matches f a when a = g c, even if f(g c) was absent.
# The outer loop already enumerates the members of the root class.
function matches!(out, cc, rule, pat, t, env, charge, root = false)
    length(out) >= 32 && return
    charge()
    if pat in rule.variables && haskey(env.values, pat)
        equivalent(cc, env.values[pat], t) && push!(out, env)
        return
    end
    if pat isa Application
        for u in (root ? (t,) : members(cc, t))
            u isa Application || continue
            fs = Match[]
            matches!(fs, cc, rule, pat.fn, u.fn, env, charge)
            for m in fs
                matches!(out, cc, rule, pat.arg, u.arg, m, charge)
            end
            length(out) >= 32 && break
        end
        return
    end

    if pat isa Constant && t isa Constant && pat.name != t.name &&
            length(members(cc, t)) == 1
        return
    end
    types = env.types
    if rule.polymorphic
        types = copy(types)
        Port._matches_const_instance(type_of(pat), type_of(t), types) || return
    elseif type_of(pat) != type_of(t)
        return
    end
    if pat in rule.variables
        values = copy(env.values)
        values[pat] = t
        push!(out, Match(values, types))
    else
        # Binders are opaque. Matching under them would require checking
        # that a substitution does not let a bound variable escape.
        p = isempty(types) ? pat : instantiate_types(pat, type_pairs(types))
        equivalent(cc, p, t) && push!(out, Match(env.values, types))
    end
    return
end

type_pairs(env) = [TypeVariable(k) => v for (k, v) in env if TypeVariable(k) != v]

function instantiate(rule::Rule, env::Match)
    types = type_pairs(env.types)
    th = isempty(types) ? rule.proof : instantiate_types(rule.proof, types)
    args = Pair{Variable, Term}[]
    for (x, t) in env.values
        v = isempty(types) ? x : instantiate_types(x, types)
        push!(args, v => t)
    end
    return isempty(args) ? th : substitute(th, args)
end

# Multi-pattern joins are restricted to actual facts. Never guess arguments
# by taking the Cartesian product of all terms of a type.
function instances(rule::Rule, cc, nodes, facts, charge)
    found = Match[]
    # A conclusion such as !p:bool. p has no application to trigger on.
    # The two Boolean constants give a finite set of specializations.
    if isempty(rule.triggers) && length(rule.variables) == 1
        v = only(rule.variables)
        if type_of(v) == Port.bool_ty
            for t in (Constant("F"), Constant("T"))
                matches!(found, cc, rule, v, t, Match(), charge)
            end
        end
    end
    for p in rule.triggers, t in nodes
        batch = Match[]
        matches!(batch, cc, rule, p, t, Match(), charge, true)
        append!(found, batch)
    end
    partial = Match[Match()]
    for p in rule.premises
        next = Match[]
        for m in partial, th in facts
            matches!(next, cc, rule, p, conclusion(th), m, charge, true)
            length(next) >= 32 && break
        end
        partial = next
        isempty(partial) && break
    end
    if !isempty(rule.premises)
        append!(found, (m for m in partial if length(m.values) == length(rule.variables)))
    end
    return found
end
