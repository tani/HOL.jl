# =============================================================================
# Public, Julia-standard proof and tactic API for `HOLLight`.
#
# All kernel objects and all proof construction stay in `HOLLight.Port`; this
# file only adapts the generated port's tuple/curried boundary to ordinary
# Julia collections, callables, dispatchable types and checked entry points.
# =============================================================================

const HolType = Port.HolType
const TypeVariable = Port.TypeVariable
const TypeApplication = Port.TypeApplication
const Term = Port.Term
const Variable = Port.Variable
const Constant = Port.Constant
const Application = Port.Application
const Abstraction = Port.Abstraction
const Theorem = Port.Theorem
const HolError = Port.HolError

export HolType, TypeVariable, TypeApplication, Term, Variable, Constant,
    Application, Abstraction, Theorem, HolError,
    parse_type, parse_term, type_of, free_variables, alpha_equivalent,
    hypotheses, conclusion, theorem, axioms, definitions, check_axioms,
    variable, constant, apply, lambda, equals, implies, conjunction,
    disjunction, negate, forall, exists,
    substitute, instantiate_types,
    refl, trans, congruence, abstract_rule, beta, assume, eq_mp,
    deduct_antisym, sym, beta_conv, mp, gen, spec, rewrite,
    define_type!, define!,
    Goal, Instantiation, GoalState, sequence, branches, or_else, prove,
    disch_tac, gen_tac, refl_tac, conj_tac, arith_tac, itaut_tac, sat_tac,
    accept_tac, first_assum, rewrite_tac, simp_tac, meson_tac, metis_tac,
    leancop_tac, nanocop_tac, smt_tac,
    set_goal!, step!, undo!, top_goal, top_theorem

# Call a generated/bound port function by unary application. Generated port
# functions expose unary partial application entries for every arity.
function _port_apply(name::AbstractString, args...)
    f = Port.binding(name)
    for a in args
        f = f(a)
    end
    return f
end

const _BIG_STACK_BYTES = 256 * 1024 * 1024
const _BIG_STACK_TLS_KEY = :hollight_big_stack

# Generated code runs in the minimized interpreter module, whose recursive
# parser/printer/proof traversal can exhaust Julia's default 8 MB task stack.
# Public entry points therefore hop onto a 256 MB-stack task unless already
# running inside one. Exceptions are rethrown outside the task so callers still
# observe the original `HolError`/`MLException` type rather than a wrapper.
function _with_big_stack(f::F) where {F}
    get(task_local_storage(), _BIG_STACK_TLS_KEY, false) === true && return f()
    result = Ref{Any}()
    failure = Ref{Any}(nothing)
    task = Task(() -> begin
        task_local_storage(_BIG_STACK_TLS_KEY, true)
        try
            result[] = f()
        catch e
            failure[] = e
        end
        return nothing
    end, _BIG_STACK_BYTES)
    schedule(task)
    try
        wait(task)
    catch e
        if e isa TaskFailedException
            inner = e.task.exception
            inner === nothing || throw(inner)
        end
        rethrow()
    end
    err = failure[]
    err === nothing || throw(err)
    return result[]
end

const _STRING_OF_TYPE = "string_of_type"
const _STRING_OF_TERM = "string_of_term"
const _STRING_OF_THM = "string_of_thm"

function Base.show(io::IO, t::HolType)
    s = _with_big_stack(() -> _port_apply(_STRING_OF_TYPE, t))
    print(io, s::AbstractString)
end
function Base.show(io::IO, t::Term)
    s = _with_big_stack(() -> _port_apply(_STRING_OF_TERM, t))
    print(io, s::AbstractString)
end
function Base.show(io::IO, th::Theorem)
    s = _with_big_stack(() -> _port_apply(_STRING_OF_THM, th))
    print(io, s::AbstractString)
end

function _parse_type(s::AbstractString)::HolType
    r = try
        _port_apply("parse_type", String(s))
    catch e
        e isa Port.HolError && rethrow()
        e isa Port.MLException || rethrow()
        throw(HolError("parse_type: " * Port.ml_printexc_to_string(e)))
    end
    r isa HolType || throw(HolError("parse_type did not return a type"))
    return r
end
parse_type(s::AbstractString)::HolType =
    _with_big_stack(() -> _parse_type(s))

function _parse_term(s::AbstractString)::Term
    r = try
        _port_apply("parse_term", String(s))
    catch e
        e isa Port.HolError && rethrow()
        e isa Port.MLException || rethrow()
        throw(HolError("parse_term: " * Port.ml_printexc_to_string(e)))
    end
    r isa Term || throw(HolError("parse_term did not return a term"))
    return r
end
parse_term(s::AbstractString)::Term =
    _with_big_stack(() -> _parse_term(s))

function type_of(t::Term)::HolType
    r = Port.type_of(t)
    r isa HolType || throw(HolError("type_of did not return a type"))
    return r
end

function free_variables(t::Term)::Vector{Variable}
    out = Variable[]
    l = Port.frees(t)
    while l isa Port.PCons
        v = l.head
        v isa Variable || throw(HolError("free_variables: non-variable"))
        push!(out, v)
        l = l.tail
    end
    return out
end

alpha_equivalent(a::Term, b::Term)::Bool = Port.aconv(a, b)

function hypotheses(th::Theorem)::Vector{Term}
    out = Term[]
    l = Port.hyp(th)
    while l isa Port.PCons
        t = l.head
        t isa Term || throw(HolError("hypotheses: non-term"))
        push!(out, t)
        l = l.tail
    end
    return out
end

conclusion(th::Theorem)::Term = Port.concl(th)

function theorem(name::AbstractString)::Theorem
    value = Port.binding(String(name))
    value isa Theorem ||
        throw(ArgumentError("theorem: $(repr(String(name))) is not a theorem"))
    return value
end

function _theorems_from_plist(l)
    out = Theorem[]
    while l isa Port.PCons
        th = l.head
        th isa Theorem || throw(HolError("theory registry contains non-theorem"))
        push!(out, th)
        l = l.tail
    end
    return out
end

axioms()::Vector{Theorem} = _theorems_from_plist(Port.axioms())
definitions()::Vector{Theorem} = _theorems_from_plist(Port.definitions())

function check_axioms()
    # Run the upstream complete checked-axiom check first (it compares the
    # actual theory registry with the initial axioms).
    _port_apply("check_axioms", nothing)
    expected = (theorem("ETA_AX"), theorem("SELECT_AX"), theorem("INFINITY_AX"))
    axs = axioms()
    if length(axs) != 3 || length(expected) != 3
        throw(HolError("check_axioms: unexpected initial axiom set"))
    end
    matched = falses(3)
    for ax in axs
        isempty(hypotheses(ax)) ||
            throw(HolError("check_axioms: axiom has hypotheses"))
        idx = findfirst(e -> alpha_equivalent(conclusion(ax), conclusion(e)),
                        expected)
        (idx === nothing || matched[idx]) &&
            throw(HolError("check_axioms: unexpected initial axiom set"))
        matched[idx] = true
    end
    all(matched) || throw(HolError("check_axioms: missing initial axiom"))
    return nothing
end

# ---------------------------------------------------------------------------
# Term construction
# ---------------------------------------------------------------------------

function variable(name::AbstractString, ty::HolType)::Variable
    r = Port.mk_var((String(name), ty))
    r isa Variable || throw(HolError("variable: mk_var did not return a variable"))
    return r
end

function _ml_substitution_pairs(pairs, target_type, replacement_type, op)
    theta = Any[]
    for p in pairs
        p isa Pair ||
            throw(ArgumentError("$op expects target => replacement pairs"))
        p.first isa target_type ||
            throw(ArgumentError("$op: target has wrong type"))
        p.second isa replacement_type ||
            throw(ArgumentError("$op: replacement has wrong type"))
        push!(theta, (p.second, p.first))
    end
    return Port.plist(theta)
end

function constant(name::AbstractString, substitutions=Pair[])::Constant
    theta = _ml_substitution_pairs(substitutions, HolType, HolType, "constant")
    r = Port.mk_const((String(name), theta))
    r isa Constant || throw(HolError("constant: mk_const did not return a constant"))
    return r
end

function apply(f::Term, x::Term, xs::Term...)::Term
    r = Port.mk_comb((f, x))
    for a in xs
        r = Port.mk_comb((r, a))
    end
    r isa Term || throw(HolError("apply did not return a term"))
    return r
end

function lambda(v::Variable, body::Term)::Term
    r = Port.mk_abs((v, body))
    r isa Term || throw(HolError("lambda did not return a term"))
    return r
end

function equals(l::Term, r::Term)::Term
    Port.mk_eq((l, r))::Term
end

implies(p::Term, q::Term)::Term = _port_apply("mk_imp", (p, q))::Term
conjunction(p::Term, q::Term)::Term = _port_apply("mk_conj", (p, q))::Term
disjunction(p::Term, q::Term)::Term = _port_apply("mk_disj", (p, q))::Term
negate(p::Term)::Term = _port_apply("mk_neg", p)::Term
forall(v::Variable, body::Term)::Term = _port_apply("mk_forall", (v, body))::Term
exists(v::Variable, body::Term)::Term = _port_apply("mk_exists", (v, body))::Term

# ---------------------------------------------------------------------------
# Substitution and checked primitive rules
# ---------------------------------------------------------------------------

function substitute(x::Term, pairs)::Term
    theta = _ml_substitution_pairs(pairs, Term, Term, "substitute")
    Port.vsubst(theta, x)::Term
end

function substitute(th::Theorem, pairs)::Theorem
    theta = _ml_substitution_pairs(pairs, Term, Term, "substitute")
    Port.INST(theta, th)::Theorem
end

function instantiate_types(x::HolType, pairs)::HolType
    theta = _ml_substitution_pairs(pairs, HolType, HolType,
                                   "instantiate_types")
    Port.type_subst(theta, x)::HolType
end

function instantiate_types(x::Term, pairs)::Term
    theta = _ml_substitution_pairs(pairs, HolType, HolType,
                                   "instantiate_types")
    Port.inst(theta, x)::Term
end

function instantiate_types(x::Theorem, pairs)::Theorem
    theta = _ml_substitution_pairs(pairs, HolType, HolType,
                                   "instantiate_types")
    Port.INST_TYPE(theta, x)::Theorem
end

refl(t::Term)::Theorem = Port.REFL(t)
trans(th1::Theorem, th2::Theorem)::Theorem = Port.TRANS(th1, th2)
congruence(fth::Theorem, xth::Theorem)::Theorem =
    Port.MK_COMB((fth, xth))::Theorem
abstract_rule(v::Variable, th::Theorem)::Theorem = Port.ABS(v, th)::Theorem
beta(t::Term)::Theorem = Port.BETA(t)::Theorem
assume(t::Term)::Theorem = Port.ASSUME(t)::Theorem
eq_mp(eq::Theorem, th::Theorem)::Theorem = Port.EQ_MP(eq, th)::Theorem
deduct_antisym(th1::Theorem, th2::Theorem)::Theorem =
    Port.DEDUCT_ANTISYM_RULE(th1, th2)::Theorem

sym(th::Theorem)::Theorem = _port_apply("SYM", th)::Theorem
beta_conv(t::Term)::Theorem = _port_apply("BETA_CONV", t)::Theorem
mp(imp::Theorem, th::Theorem)::Theorem = _port_apply("MP", imp, th)::Theorem
gen(v::Variable, th::Theorem)::Theorem = _port_apply("GEN", v, th)::Theorem
spec(t::Term, th::Theorem)::Theorem = _port_apply("SPEC", t, th)::Theorem

function rewrite(ths, th::Theorem)::Theorem
    return _with_big_stack(() -> begin
        ml_ths = Port.plist(Any[x for x in ths])
        for x in Port.pvector(ml_ths)
            x isa Theorem || throw(ArgumentError("rewrite expects theorems"))
        end
        return _port_apply("REWRITE_RULE", ml_ths, th)::Theorem
    end)
end

function define_type!(spec::AbstractString)
    return _with_big_stack(() -> begin
        r = _port_apply("define_type", String(spec))
        (r isa Tuple && length(r) == 2 && r[1] isa Theorem && r[2] isa Theorem) ||
            throw(HolError("define_type! did not return an induction/recursion pair"))
        return (r[1]::Theorem, r[2]::Theorem)
    end)
end

function define!(equations::Term)
    return _with_big_stack(() -> begin
        r = _port_apply("define", equations)
        r isa Theorem || throw(HolError("define! did not return a theorem"))
        return r::Theorem
    end)
end

# ---------------------------------------------------------------------------
# Tactic boundary
# ---------------------------------------------------------------------------

struct Instantiation
    patterns::Vector{Pair{Int,Term}}
    terms::Vector{Pair{Term,Term}}
    types::Vector{Pair{HolType,HolType}}
end

function Instantiation(patterns::AbstractVector, terms::AbstractVector,
                       types::AbstractVector)
    ps = Pair{Int,Term}[Int(p.first) => (p.second::Term) for p in patterns]
    ts = Pair{Term,Term}[(p.first::Term) => (p.second::Term) for p in terms]
    tys = Pair{HolType,HolType}[(p.first::HolType) => (p.second::HolType)
                                for p in types]
    return Instantiation(ps, ts, tys)
end
Instantiation() = Instantiation(Pair{Int,Term}[], Pair{Term,Term}[],
                                Pair{HolType,HolType}[])

struct Goal
    assumptions::Vector{Pair{String,Theorem}}
    target::Term
end

function Goal(assumptions::AbstractVector, target::Term)
    asl = Pair{String,Theorem}[String(p.first) => (p.second::Theorem)
                               for p in assumptions]
    return Goal(asl, target)
end
Goal(target::Term) = Goal(Pair{String,Theorem}[], target)

struct GoalState{F}
    metavariables::Vector{Term}
    instantiation::Instantiation
    goals::Vector{Goal}
    justify::F
end

function _ml_inst_to_api(inst)::Instantiation
    inst isa Tuple && length(inst) == 3 ||
        throw(HolError("malformed port instantiation"))
    pats, terms, types = inst
    ps = Pair{Int,Term}[]
    l = pats
    while l isa Port.PCons
        p = l.head
        push!(ps, Int(p[1]) => (p[2]::Term))
        l = l.tail
    end
    ts = Pair{Term,Term}[]
    l = terms
    while l isa Port.PCons
        p = l.head
        push!(ts, (p[1]::Term) => (p[2]::Term))
        l = l.tail
    end
    tys = Pair{HolType,HolType}[]
    l = types
    while l isa Port.PCons
        p = l.head
        push!(tys, (p[1]::HolType) => (p[2]::HolType))
        l = l.tail
    end
    return Instantiation(ps, ts, tys)
end

function _api_inst_to_ml(inst::Instantiation)
    pats = Port.plist(Any[(p.first, p.second) for p in inst.patterns])
    terms = Port.plist(Any[(p.first, p.second) for p in inst.terms])
    tys = Port.plist(Any[(p.first, p.second) for p in inst.types])
    return (pats, terms, tys)
end

function _ml_goal_to_api(ml_goal)::Goal
    ml_goal isa Tuple && length(ml_goal) == 2 ||
        throw(HolError("malformed port goal"))
    ml_asl, target = ml_goal
    target isa Term || throw(HolError("malformed port goal target"))
    asl = Pair{String,Theorem}[]
    l = ml_asl
    while l isa Port.PCons
        p = l.head
        push!(asl, String(p[1]) => (p[2]::Theorem))
        l = l.tail
    end
    return Goal(asl, target)
end

function _api_goal_to_ml(g::Goal)
    asl = Port.plist(Any[(p.first, p.second) for p in g.assumptions])
    return (asl, g.target)
end

function _ml_goalstate_to_api(ml_gs)
    ml_gs isa Tuple && length(ml_gs) == 3 ||
        throw(HolError("malformed port goalstate"))
    meta, gls, just = ml_gs
    meta isa Tuple && length(meta) == 2 ||
        throw(HolError("malformed port goalstate metadata"))
    mvs_l, inst_l = meta
    mvs = Term[]
    l = mvs_l
    while l isa Port.PCons
        v = l.head
        v isa Term || throw(HolError("malformed port metavariable"))
        push!(mvs, v)
        l = l.tail
    end
    inst = _ml_inst_to_api(inst_l)
    goals = Goal[]
    l = gls
    while l isa Port.PCons
        push!(goals, _ml_goal_to_api(l.head))
        l = l.tail
    end
    justfn = (i::Instantiation, proofs::AbstractVector) -> begin
        ml_i = _api_inst_to_ml(i)
        ths = Theorem[]
        for th in proofs
            th isa Theorem ||
                throw(ArgumentError("justification expects theorems"))
            push!(ths, th)
        end
        r = just(ml_i)(Port.plist(Any[ths...]))
        r isa Theorem ||
            throw(HolError("port justification did not return a theorem"))
        return r::Theorem
    end
    return GoalState{typeof(justfn)}(mvs, inst, goals, justfn)
end

function _api_goalstate_to_ml(gs::GoalState)
    mvs = Port.plist(Any[gs.metavariables...])
    inst = _api_inst_to_ml(gs.instantiation)
    goals = Port.plist(Any[_api_goal_to_ml(g) for g in gs.goals])
    justfn = (ml_i) -> begin
        return (ml_proofs) -> begin
            i = _ml_inst_to_api(ml_i)
            proofs = Theorem[]
            l = ml_proofs
            while l isa Port.PCons
                th = l.head
                th isa Theorem ||
                    throw(HolError("malformed port justification premise"))
                push!(proofs, th)
                l = l.tail
            end
            r = gs.justify(i, proofs)
            r isa Theorem ||
                throw(HolError("justification did not return a theorem"))
            return r
        end
    end
    return ((mvs, inst), goals, justfn)
end

function _api_tactic_to_ml(tac)
    return (ml_goal) -> begin
        g = _ml_goal_to_api(ml_goal)
        gs = tac(g)
        gs isa GoalState ||
            throw(ArgumentError("tactic did not return a GoalState"))
        return _api_goalstate_to_ml(gs)
    end
end

function _port_tactic_to_api(ml_tac)
    return (g::Goal) -> _with_big_stack(() -> begin
        gs = ml_tac(_api_goal_to_ml(g))
        return _ml_goalstate_to_api(gs)
    end)
end

# ---------------------------------------------------------------------------
# Goal stack and tactic combinators
# ---------------------------------------------------------------------------

function _ml_stack_to_api(stack)::Vector{GoalState}
    out = GoalState[]
    l = stack
    while l isa Port.PCons
        push!(out, _ml_goalstate_to_api(l.head))
        l = l.tail
    end
    return out
end

function set_goal!(goal::Term, assumptions=Term[])::Vector{GoalState}
    return _with_big_stack(() -> begin
        items = Any[]
        for t in assumptions
            t isa Term || throw(ArgumentError("set_goal!: assumptions must be terms"))
            push!(items, t)
        end
        ml_asl = Port.plist(items)
        stack = _port_apply("set_goal", (ml_asl, goal))
        return _ml_stack_to_api(stack)
    end)
end

function step!(tac)::Vector{GoalState}
    return _with_big_stack(() -> begin
        ml_tac = _api_tactic_to_ml(tac)
        stack = _port_apply("e", ml_tac)
        return _ml_stack_to_api(stack)
    end)
end

function undo!()::Vector{GoalState}
    return _with_big_stack(() -> begin
        stack = _port_apply("b", nothing)
        return _ml_stack_to_api(stack)
    end)
end

function top_goal()::Goal
    return _with_big_stack(() -> begin
        g = _port_apply("top_realgoal", nothing)
        return _ml_goal_to_api(g)
    end)
end

function top_theorem()::Theorem
    return _with_big_stack(() -> begin
        r = _port_apply("top_thm", nothing)
        r isa Theorem || throw(HolError("top_thm did not return a theorem"))
        return r::Theorem
    end)
end

function sequence(first, rest...)
    ml_tac = _api_tactic_to_ml(first)
    for t in rest
        ml_tac = _port_apply("then_", ml_tac, _api_tactic_to_ml(t))
    end
    return _port_tactic_to_api(ml_tac)
end

function branches(tac, alternatives::AbstractVector)
    ml_tac = _api_tactic_to_ml(tac)
    alts = Port.plist(Any[_api_tactic_to_ml(t) for t in alternatives])
    ml_combined = _port_apply("thenl_", ml_tac, alts)
    return _port_tactic_to_api(ml_combined)
end

function or_else(first, second)
    ml_tac = _port_apply("orelse_", _api_tactic_to_ml(first),
                          _api_tactic_to_ml(second))
    return _port_tactic_to_api(ml_tac)
end

function prove(goal::Term, first, rest...)::Theorem
    return _with_big_stack(() -> begin
        tac = sequence(first, rest...)
        ml_tac = _api_tactic_to_ml(tac)
        r = _port_apply("prove", (goal, ml_tac))
        r isa Theorem || throw(HolError("prove did not return a theorem"))
        return r::Theorem
    end)
end

# ---------------------------------------------------------------------------
# Direct and theorem-list tactics
# ---------------------------------------------------------------------------

_port_direct_tactic(name::AbstractString) =
    _port_tactic_to_api(Port.binding(name))

const disch_tac = _port_direct_tactic("DISCH_TAC")
const gen_tac = _port_direct_tactic("GEN_TAC")
const refl_tac = _port_direct_tactic("REFL_TAC")
const conj_tac = _port_direct_tactic("CONJ_TAC")
const arith_tac = _port_direct_tactic("ARITH_TAC")
const itaut_tac = _port_direct_tactic("ITAUT_TAC")
const sat_tac = _port_direct_tactic("SAT_TAC")

function accept_tac(th::Theorem)
    ml_tac = _port_apply("ACCEPT_TAC", th)
    return _port_tactic_to_api(ml_tac)
end

function first_assum(th_tactic)
    port_ttac = (ml_th) -> begin
        ml_th isa Theorem ||
            throw(HolError("first_assum: malformed theorem"))
        tac = th_tactic(ml_th)
        return _api_tactic_to_ml(tac)
    end
    ml_tac = _port_apply("FIRST_ASSUM", port_ttac)
    return _port_tactic_to_api(ml_tac)
end

function _theorem_plist(ths)
    out = Any[]
    for th in ths
        th isa Theorem ||
            throw(ArgumentError("theorem-list tactic expects theorems"))
        push!(out, th)
    end
    return Port.plist(out)
end

rewrite_tac(ths=Theorem[]) =
    _port_tactic_to_api(_port_apply("REWRITE_TAC", _theorem_plist(ths)))
simp_tac(ths=Theorem[]) =
    _port_tactic_to_api(_port_apply("SIMP_TAC", _theorem_plist(ths)))
meson_tac(ths=Theorem[]) =
    _port_tactic_to_api(_port_apply("MESON_TAC", _theorem_plist(ths)))
metis_tac(ths=Theorem[]) =
    _port_tactic_to_api(_port_apply("METIS_TAC", _theorem_plist(ths)))
leancop_tac(ths=Theorem[]) =
    _port_tactic_to_api(_port_apply("LEANCOP_TAC", _theorem_plist(ths)))
nanocop_tac(ths=Theorem[]) =
    _port_tactic_to_api(_port_apply("NANOCOP_TAC", _theorem_plist(ths)))
smt_tac(ths=Theorem[]) =
    _port_tactic_to_api(_port_apply("SMT_TAC", _theorem_plist(ths)))
