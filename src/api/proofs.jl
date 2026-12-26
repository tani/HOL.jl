# =============================================================================
# Public, Julia-standard proof and tactic API for `HOL`.
#
# All kernel objects and all proof construction stay in `HOL.Port`; this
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
    type_of, free_variables, alpha_equivalent,
    hypotheses, conclusion, theorem, axioms, definitions, check_axioms,
    lambda,
    substitute, instantiate_types,
    refl, trans, congruence, abstract_rule, beta, assume, eq_mp,
    deduct_antisym, sym, beta_conv, gen, rewrite,
    define_type!, define!,
    prove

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
Base.parse(::Type{HolType}, s::AbstractString)::HolType =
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
Base.parse(::Type{Term}, s::AbstractString)::Term =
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

Variable(name::Symbol, ty::HolType) = Variable(String(name), ty)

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

function Constant(name::AbstractString, substitutions::AbstractVector=Pair[])::Constant
    theta = _ml_substitution_pairs(substitutions, HolType, HolType, "constant")
    r = Port.mk_const((String(name), theta))
    r isa Constant || throw(HolError("constant: mk_const did not return a constant"))
    return r
end

function (f::Term)(x::Term, xs::Term...)::Term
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

function ≐(l::Term, r::Term)::Term
    Port.mk_eq((l, r))::Term
end

⟹(p::Term, q::Term)::Term = _port_apply("mk_imp", (p, q))::Term
∧(p::Term, q::Term)::Term = _port_apply("mk_conj", (p, q))::Term
∨(p::Term, q::Term)::Term = _port_apply("mk_disj", (p, q))::Term
(¬)(p::Term)::Term = _port_apply("mk_neg", p)::Term
∀(v::Variable, body::Term)::Term = _port_apply("mk_forall", (v, body))::Term
∃(v::Variable, body::Term)::Term = _port_apply("mk_exists", (v, body))::Term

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
(imp::Theorem)(th::Theorem)::Theorem = _port_apply("MP", imp, th)::Theorem
gen(v::Variable, th::Theorem)::Theorem = _port_apply("GEN", v, th)::Theorem
(th::Theorem)(t::Term)::Theorem = _port_apply("SPEC", t, th)::Theorem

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
