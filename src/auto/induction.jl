# Recognize a single motive by shape, including principles from define_type!.
# The cases need not be a conjunction (e.g. a one-constructor datatype).
function is_induction(scheme::Theorem)::Bool
    t = conclusion(scheme)
    _port_apply("is_forall", t) || return false
    predicate, body = _port_apply("dest_forall", t)
    _port_apply("is_imp", body) || return false
    cases, goal = _port_apply("dest_imp", body)
    _port_apply("is_forall", goal) || return false
    x, result = _port_apply("dest_forall", goal)
    return result isa Application && result.fn == predicate && result.arg == x &&
        predicate in free_variables(cases)
end

function contract_motive(th)
    convert = _port_apply("ONCE_DEPTH_CONV", Port.binding("BETA_CONV"))
    return _port_apply("CONV_RULE", convert, th)::Theorem
end

function induction_rule(target::Term, scheme::Theorem)::Union{Theorem, Nothing}
    _port_apply("is_forall", target) && is_induction(scheme) || return nothing
    motive = target.arg::Abstraction
    predicate = conclusion(scheme).arg.binder
    env = Dict{String, HolType}()
    Port._matches_const_instance(type_of(predicate), type_of(motive), env) || return nothing
    typed = instantiate_types(scheme, [TypeVariable(k) => v for (k, v) in env])

    # Contract the new applications of the motive, leaving any beta redexes
    # already present in the user's goal intact.
    rule = contract_motive(typed(motive))
    return alpha_equivalent(conclusion(rule).arg, target) ? rule : nothing
end
