# A left inverse g(f x) = x lets us move an equality across f in either
# direction. Keep the two proofs, so no injectivity oracle is needed.
function move_equality(eq, inverse, x, charge)
    charge()
    a, b = Port.dest_eq(eq)
    types = Dict{String, HolType}()
    Port._matches_const_instance(type_of(x), type_of(a), types) || return nothing
    law(t) = instantiate(inverse, Match(Dict{Variable, Term}(x => t), types))
    left, right = law(a), law(b)
    lhs, rhs = conclusion(left).fn.arg, conclusion(right).fn.arg
    moved = lhs.arg ≐ rhs.arg
    forward = congruence(refl(lhs.arg.fn), assume(eq))
    back = congruence(refl(lhs.fn), assume(moved))
    backward = trans(sym(left), trans(back, right))
    return deduct_antisym(backward, forward)
end

# For example, an anti-homomorphism with a left inverse transports right
# cancellation into left cancellation. Only use equations supplied as facts.
function transport(
        target, context, lemmas; max_steps = 200_000, remaining = nothing,
        max_depth = 48, trace = nothing, kwargs...
    )
    all(h -> h isa Theorem, lemmas) || throw(AutoFailure("transport requires checked premises"))
    fuel = isnothing(remaining) ? Ref(max_steps) : remaining
    fuel[] = max_steps
    function charge()
        fuel[] > 0 || throw(AutoFailure("work budget exhausted"))
        fuel[] -= 1
        return nothing
    end
    goal = target
    opened = Variable[]
    while binder(goal, "!") && length(opened) < max_depth
        charge()
        x = fresh(goal, context, goal.arg.binder)
        push!(opened, x)
        goal = substitute(goal.arg.body, [goal.arg.binder => x])
    end
    Port.is_eq(goal) && Port.is_eq(goal.fn.arg) && Port.is_eq(goal.arg) ||
        throw(AutoFailure("no pair of equalities to transport"))
    rules = normalization_rules(lemmas)
    for r in rules
        charge()
        lhs, x = Port.dest_eq(conclusion(r.proof))
        lhs.arg isa Application && lhs.arg.arg == x && x in r.variables || continue
        Port.vfree_in(x, lhs.fn) && continue
        Port.vfree_in(x, lhs.arg.fn) && continue
        left = move_equality(goal.fn.arg, r, x, charge)
        isnothing(left) && continue
        right = move_equality(goal.arg, r, x, charge)
        isnothing(right) && continue
        function reduce_side(law)
            eq = normal_form(conclusion(law).arg, rules, Closure(), charge, Set{Term}(), max_depth)
            return trans(law, eq)
        end
        a, b = reduce_side(left), reduce_side(right)
        alpha_equivalent(conclusion(a).arg, conclusion(b).arg) || continue
        isnothing(trace) || println(trace, "transport via ", lhs.arg.fn)
        return foldr(gen, opened; init = trans(a, sym(b)))
    end
    throw(AutoFailure("no compatible injective map"))
end
