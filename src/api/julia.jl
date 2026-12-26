import Base: conj

export @variables, ∧, ∨, ¬, ⟹, ≐, ∀, ∃, imply, conj, destruct,
       ProofGoal, intro!, exact!, split!, simp!, arith!, rewrite!, meson!, solve!

Base.parse(::Type{Term}, s::AbstractString) = parse_term(s)
Base.parse(::Type{HolType}, s::AbstractString) = parse_type(s)
Variable(name::Symbol, ty::HolType) = variable(String(name), ty)
(f::Term)(x::Term, xs::Term...) = apply(f, x, xs...)
(f::Theorem)(x::Theorem) = mp(f, x)
(f::Theorem)(x::Term) = spec(x, f)

function _variable_type(mod, annotation)
    ctx = _Context(mod, :variables, _Ty[], _meta(), Dict{String,_Ty}())
    parse_type(_holty(_annotation(ctx, annotation)))
end

"""Declare local HOL variables, e.g. `@variables p::Bool n::Nat`."""
macro variables(decls...)
    names = Symbol[]
    block = Expr(:block)
    for d in decls
        d isa Expr && d.head === :(::) && length(d.args) == 2 &&
            d.args[1] isa Symbol || throw(ArgumentError("expected name::type"))
        name, ty = d.args
        name in names && throw(ArgumentError("duplicate variable $name"))
        push!(names, name)
        push!(block.args, :($(esc(name)) = Variable($(QuoteNode(name)),
            _variable_type($__module__, $(QuoteNode(ty))))))
    end
    push!(block.args, Expr(:tuple, esc.(names)...))
    block
end

const ∧ = conjunction
const ∨ = disjunction
const ¬ = negate
const ⟹ = implies
const ≐ = equals
const ∀ = forall
const ∃ = exists

function _natural(n::Integer)
    n isa Bool && throw(ArgumentError("expected a natural number"))
    n < 0 && throw(DomainError(n))
    parse_term("($(BigInt(n)):num)")
end

for (op, name) in ((:+, "+"), (:-, "-"), (:*, "*"), (:^, "EXP"),
                   (:<, "<"), (:<=, "<="), (:>, ">"), (:>=, ">="))
    @eval begin
        Base.$op(x::Term, y::Term) = constant($name)(x, y)
        Base.$op(x::Term, y::Integer) = Base.$op(x, _natural(y))
        Base.$op(x::Integer, y::Term) = Base.$op(_natural(x), y)
    end
end
equals(x::Term, y::Integer) = equals(x, _natural(y))
equals(x::Integer, y::Term) = equals(_natural(x), y)

# Match all argument types together before specializing a polymorphic constant.
function _symbolic_call(name, args::Term...)
    ty = type_of(constant(name))
    env = Dict{String,HolType}()
    for arg in args
        Port._matches_const_instance(ty.args[1], type_of(arg), env) ||
            throw(ArgumentError("incompatible HOL arguments to $name"))
        ty = ty.args[2]
    end
    constant(name, [TypeVariable(k) => v for (k,v) in env])(args...)
end

"""Discharge the assumption supplied to the callback, retaining any other hypotheses."""
imply(f, p::Term) = _port_apply("DISCH", p, f(assume(p))::Theorem)::Theorem
conj(a::Theorem, b::Theorem) = _port_apply("CONJ", a, b)::Theorem
destruct(h::Theorem) = (_port_apply("CONJUNCT1", h)::Theorem,
                        _port_apply("CONJUNCT2", h)::Theorem)

"""A single-use goal in a local proof. Its children share no interactive stack."""
mutable struct ProofGoal
    goal::Goal
    state::Union{Nothing,GoalState}
    children::Vector{ProofGoal}
    ProofGoal(g::Goal) = new(g, nothing, ProofGoal[])
end

function _focus(g::ProofGoal)
    while length(g.children) == 1
        g = only(g.children)
    end
    g
end

function _refine!(g::ProofGoal, tac, count)
    g = _focus(g)
    isnothing(g.state) || throw(ArgumentError("goal already refined"))
    state = tac(g.goal)::GoalState
    length(state.goals) in count || throw(ArgumentError(
        "expected $count subgoals, got $(length(state.goals))"))
    g.children = ProofGoal.(state.goals)
    g.state = state
    g.children
end

function _finish(g::ProofGoal)::Theorem
    isnothing(g.state) && throw(ArgumentError("unfinished goal: $(g.goal.target)"))
    g.state.justify(Instantiation(), Theorem[_finish(c) for c in g.children])
end

"""Run a local proof and check the reconstructed closed theorem against the goal."""
function prove(f::Function, target::Term)
    _with_big_stack() do
        root = ProofGoal(Goal(target))
        f(root)
        th = _finish(root)
        isempty(hypotheses(th)) || throw(ArgumentError("undischarged hypotheses"))
        prove(target, accept_tac(th))
    end
end

"""Introduce an implication or universal binder and return the hypothesis or fresh variable."""
function intro!(g::ProofGoal)
    g = _focus(g)
    t = g.goal.target
    if t isa Application && t.fn isa Constant && t.fn.name == "!"
        avoid = Term[t, (conclusion(h) for (_, h) in g.goal.assumptions)...]
        v = Port.variant(avoid, t.arg.binder)
        tac = _port_tactic_to_api(_port_apply("X_GEN_TAC", v))
        result = v
    else
        tac = disch_tac
        result = nothing
    end
    # Keep the old node for reconstruction; the caller's handle advances.
    child = only(_refine!(g, tac, 1))
    return isnothing(result) ? last(first(child.goal.assumptions)) : result
end

split!(g::ProofGoal) = Tuple(_refine!(g, conj_tac, 2))
function solve!(g::ProofGoal, tac)
    _refine!(g, tac, 0)
    nothing
end
exact!(g::ProofGoal, th::Theorem) = solve!(g, accept_tac(th))
arith!(g::ProofGoal) = solve!(g, arith_tac)
meson!(g::ProofGoal, ths::Theorem...) = solve!(g, meson_tac(collect(Theorem, ths)))

function simp!(g::ProofGoal, ths::Theorem...)
    _refine!(g, simp_tac(collect(Theorem, ths)), 0:1)
    nothing
end
function rewrite!(g::ProofGoal, ths::Theorem...)
    _refine!(g, rewrite_tac(collect(Theorem, ths)), 0:1)
    nothing
end
