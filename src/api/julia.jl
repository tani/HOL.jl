import Base: conj

export @variables, ∧, ∨, ¬, ⟹, ≐, ∀, ∃, imply, conj, destruct,
       ProofGoal, intro!, exact!, split!, simp!, arith!, rewrite!, meson!, solve!,
       itaut!, sat!, refl!, metis!, leancop!, nanocop!, smt!

function _variable_type(mod, annotation)
    ctx = _Context(mod, :variables, _Ty[], _meta(), Dict{String,_Ty}())
    parse(HolType, _holty(_annotation(ctx, annotation)))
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

function _natural(n::Integer)
    n isa Bool && throw(ArgumentError("expected a natural number"))
    n < 0 && throw(DomainError(n))
    parse(Term, "($(BigInt(n)):num)")
end

for (op, name) in ((:+, "+"), (:-, "-"), (:*, "*"), (:^, "EXP"),
                   (:<, "<"), (:<=, "<="), (:>, ">"), (:>=, ">="))
    @eval begin
        Base.$op(x::Term, y::Term) = Constant($name)(x, y)
        Base.$op(x::Term, y::Integer) = Base.$op(x, _natural(y))
        Base.$op(x::Integer, y::Term) = Base.$op(_natural(x), y)
    end
end
≐(x::Term, y::Integer) = ≐(x, _natural(y))
≐(x::Integer, y::Term) = ≐(_natural(x), y)

# Match all argument types together before specializing a polymorphic constant.
function _symbolic_call(name, args::Term...)
    ty = type_of(Constant(name))
    env = Dict{String,HolType}()
    for arg in args
        Port._matches_const_instance(ty.args[1], type_of(arg), env) ||
            throw(ArgumentError("incompatible HOL arguments to $name"))
        ty = ty.args[2]
    end
    Constant(name, [TypeVariable(k) => v for (k,v) in env])(args...)
end

"""Discharge the assumption supplied to the callback, retaining any other hypotheses."""
imply(f, p::Term) = _port_apply("DISCH", p, f(assume(p))::Theorem)::Theorem
conj(a::Theorem, b::Theorem) = _port_apply("CONJ", a, b)::Theorem
destruct(h::Theorem) = (_port_apply("CONJUNCT1", h)::Theorem,
                        _port_apply("CONJUNCT2", h)::Theorem)

"""A single-use goal in a local proof. Its children share no interactive stack."""
mutable struct ProofGoal
    assumptions::Port.PList
    target::Term
    justify::Any
    children::Vector{ProofGoal}
    ProofGoal(asl, target) = new(asl, target, nothing, ProofGoal[])
end

function _focus(g::ProofGoal)
    while length(g.children) == 1
        g = only(g.children)
    end
    g
end

function _refine!(g::ProofGoal, tac, count)
    g = _focus(g)
    isnothing(g.justify) || throw(ArgumentError("goal already refined"))
    _, goals, justify = tac((g.assumptions, g.target))
    subgoals = Port.pvector(goals)
    length(subgoals) in count || throw(ArgumentError(
        "expected $count subgoals, got $(length(subgoals))"))
    g.children = ProofGoal[ProofGoal(asl, t) for (asl, t) in subgoals]
    g.justify = justify
    g.children
end

function _finish(g::ProofGoal)::Theorem
    isnothing(g.justify) && throw(ArgumentError("unfinished goal: $(g.target)"))
    # The justification takes the instantiation supplied by subsequent steps.
    # Local proofs reconstruct concrete children with no pending substitutions.
    empty_inst = (Port.NIL, Port.NIL, Port.NIL)
    g.justify(empty_inst)(Port.plist(Theorem[_finish(c) for c in g.children]))
end

"""Run a local proof and check the reconstructed closed theorem against the goal."""
function prove(f::Function, target::Term)
    _with_big_stack() do
        root = ProofGoal(Port.NIL, target)
        f(root)
        th = _finish(root)
        isempty(hypotheses(th)) || throw(ArgumentError("undischarged hypotheses"))
        _port_apply("prove", (target, _port_apply("ACCEPT_TAC", th)))::Theorem
    end
end

"""Introduce an implication or universal binder and return the hypothesis or fresh variable."""
function intro!(g::ProofGoal)
    g = _focus(g)
    t = g.target
    if t isa Application && t.fn isa Constant && t.fn.name == "!"
        avoid = Term[t, (conclusion(h) for (_, h) in Port.pvector(g.assumptions))...]
        v = Port.variant(avoid, t.arg.binder)
        tac = _port_apply("X_GEN_TAC", v)
        result = v
    else
        tac = Port.binding("DISCH_TAC")
        result = nothing
    end
    # Keep the old node for reconstruction; the caller's handle advances.
    child = only(_refine!(g, tac, 1))
    return isnothing(result) ? child.assumptions.head[2]::Theorem : result
end

split!(g::ProofGoal) = Tuple(_refine!(g, Port.binding("CONJ_TAC"), 2))
function solve!(g::ProofGoal, tac)
    _refine!(g, tac, 0)
    nothing
end
exact!(g::ProofGoal, th::Theorem) = solve!(g, _port_apply("ACCEPT_TAC", th))

for (method, name) in ((:arith!, "ARITH_TAC"), (:itaut!, "ITAUT_TAC"),
                       (:sat!, "SAT_TAC"), (:refl!, "REFL_TAC"))
    @eval $method(g::ProofGoal) = solve!(g, Port.binding($name))
end

for (method, name) in ((:meson!, "MESON_TAC"), (:metis!, "METIS_TAC"),
                       (:leancop!, "LEANCOP_TAC"), (:nanocop!, "NANOCOP_TAC"),
                       (:smt!, "SMT_TAC"))
    @eval $method(g::ProofGoal, ths::Theorem...) =
        solve!(g, _port_apply($name, Port.plist(ths)))
end

for (method, name) in ((:simp!, "SIMP_TAC"), (:rewrite!, "REWRITE_TAC"))
    @eval function $method(g::ProofGoal, ths::Theorem...)
        _refine!(g, _port_apply($name, Port.plist(ths)), 0:1)
        nothing
    end
end
