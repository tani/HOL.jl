using Test
using HOL

module FreshKernel end

function _has_const(name::AbstractString)
    try
        Port.get_const_type(name)
        return true
    catch e
        e isa HolError || rethrow()
        return false
    end
end

function _has_type(name::AbstractString)
    try
        Port.get_type_arity(name)
        return true
    catch e
        e isa HolError || rethrow()
        return false
    end
end

@testset "kernel primitives and negative checks" begin
    bool = parse(HolType, "bool")
    nat = parse(HolType, "num")
    A = TypeVariable("A")
    B = TypeVariable("B")
    x = Variable("x", bool)
    y = Variable("y", bool)
    p = Variable("p", bool)

    # Direct construction of an unchecked theorem is impossible.
    @test_throws MethodError Theorem([], p)
    @test_throws MethodError Theorem(Val(:TYPE_DEF1), Constant("SUC"),
                                     Constant("SUC"), Variable("a", nat))
    @test_throws MethodError Theorem(Val(:TYPE_DEF2), parse(Term, "T"),
                                     Constant("SUC"), Constant("SUC"),
                                     Variable("a", nat))

    # Valid primitive rules and structural behavior.
    r = refl(x)
    @test hypotheses(r) == Term[]
    @test alpha_equivalent(conclusion(r), ≐(x, x))
    @test !alpha_equivalent(x, y)
    @test x != y
    @test alpha_equivalent(lambda(x, x), lambda(y, y))
    @test lambda(x, x) != lambda(y, y)

    # Ill-typed application.
    @test_throws HolError Variable("f", nat)(Variable("a", bool))
    @test_throws HolError Port.mk_comb((Variable("f", nat), Variable("a", bool)))

    # Non-Boolean assumptions.
    @test_throws HolError assume(Variable("n", nat))
    @test_throws HolError Port.ASSUME(Variable("n", nat))

    # Non-variable binders.
    @test_throws HolError Port.mk_abs((Constant("T"), x))
    @test_throws HolError Port.ABS(Constant("T"), r)

    # Mismatched transitivity and congruence.
    @test_throws HolError trans(refl(x), refl(y))
    @test_throws HolError congruence(refl(Variable("f", parse(HolType, "bool->bool"))),
                                     refl(Variable("q", nat)))

    # Abstraction over a free variable of a hypothesis.
    hx = assume(x)
    @test_throws HolError Port.ABS(x, hx)

    # Primitive BETA only accepts the trivial redex (lambda x. body) x;
    # the general rule is derived by beta_conv.
    lx = lambda(x, x)
    lnot = lambda(x, ¬(x))
    nontrivial = lnot(y)
    trivial = lx(x)
    @test alpha_equivalent(conclusion(Port.BETA(trivial)), ≐(trivial, x))
    @test_throws HolError Port.BETA(nontrivial)
    bth = beta_conv(nontrivial)
    @test isempty(hypotheses(bth))
    @test alpha_equivalent(conclusion(bth), ≐(nontrivial, ¬(y)))

    # Capture-avoiding term substitution: x => y in \y. x keeps y free.
    lam = lambda(y, x)
    sub = substitute(lam, [x => y])
    fvs = free_variables(sub)
    @test any(v -> v.name == "y", fvs)
    @test alpha_equivalent(sub, lambda(Variable("y'", bool), y))

    # Capture-avoiding type instantiation: A,B -> bool in \x:A. x:B.
    # Initially the body x:B is free and distinct from binder x:A.
    xa = Variable("x", A)
    xb = Variable("x", B)
    tylam = lambda(xa, xb)
    tysub = instantiate_types(tylam, [A => bool, B => bool])
    @test any(v -> v.name == "x" && type_of(v) == bool,
              free_variables(tysub))
    @test alpha_equivalent(tysub, lambda(Variable("x'", bool),
                                         Variable("x", bool)))

    # Alpha-equivalent hypotheses merge in rule combination.
    t1 = ≐(lambda(x, x), lambda(x, x))
    t2 = ≐(lambda(y, y), lambda(y, y))
    @test alpha_equivalent(t1, t2)
    @test t1 != t2
    merged = deduct_antisym(assume(t1), assume(t2))
    @test isempty(hypotheses(merged))
    @test alpha_equivalent(conclusion(merged), ≐(t1, t2))

    # Detached vectors cannot mutate theorem/kernel state.
    h = assume(x)
    hs = hypotheses(h)
    push!(hs, y)
    @test length(hypotheses(h)) == 1
    fvs = free_variables(lambda(x, x))
    push!(fvs, Variable("injected", bool))
    @test isempty(free_variables(lambda(x, x)))

    # check_axioms and exact initial axioms.
    check_axioms()
    axs = axioms()
    @test length(axs) == 3
    push!(axs, refl(x))
    @test length(axioms()) == 3
    check_axioms()
end

@testset "kernel definition rejection and bijection witness" begin
    bool = parse(HolType, "bool")
    A = TypeVariable("A")
    x = Variable("x", A)
    id = lambda(x, x)
    idty = type_of(id)

    n_types = length(Port.pvector(Port.types()))
    n_consts = length(Port.pvector(Port.constants()))
    n_defs = length(definitions())
    n_type_rules = length(Port._TYPE_DEFINITION_RULES)

    # Open RHS is rejected without touching registries.
    @test_throws HolError Port.new_basic_definition(
        ≐(Variable("zz_test_open_def", bool),
               Variable("zz_test_free", bool)))
    @test !_has_const("zz_test_open_def")

    # Hidden type variable in the RHS is rejected.
    hidden_rhs = parse(Term, "?x:A. T")
    @test_throws HolError Port.new_basic_definition(
        ≐(Variable("zz_test_hidden_def", bool), hidden_rhs))
    @test !_has_const("zz_test_hidden_def")

    # Duplicate names in type definitions are rejected before publishing.
    @test_throws HolError Port.new_basic_type_definition(
        "zz_test_bad_ty1", ("T", "zz_test_bad_rep"), refl(x))
    @test !_has_type("zz_test_bad_ty1")
    @test !_has_const("zz_test_bad_abs")
    @test !_has_type("zz_test_bad_ty2")
    @test_throws HolError Port.new_basic_type_definition(
        "zz_test_bad_ty2", ("zz_test_bad_abs2", "zz_test_bad_abs2"), refl(x))
    @test !_has_type("zz_test_bad_ty2")
    @test !_has_const("zz_test_bad_abs2")

    # Bad witnesses: assumptions, non-closed predicate, and non-combination.
    @test_throws HolError Port.new_basic_type_definition(
        "zz_test_bad_ty3", ("zz_test_bad_abs3", "zz_test_bad_rep3"),
        assume(Variable("zz_test_q", bool)))
    @test !_has_type("zz_test_bad_ty3")
    @test_throws HolError Port.new_basic_type_definition(
        "zz_test_bad_ty4", ("zz_test_bad_abs4", "zz_test_bad_rep4"),
        refl(Variable("zz_test_freevar", bool)))
    @test !_has_type("zz_test_bad_ty4")
    @test_throws HolError Port.new_basic_type_definition(
        "zz_test_bad_ty5", ("zz_test_bad_abs5", "zz_test_bad_rep5"),
        theorem("TRUTH"))
    @test !_has_type("zz_test_bad_ty5")

    @test length(Port.pvector(Port.types())) == n_types
    @test length(Port.pvector(Port.constants())) == n_consts
    @test length(definitions()) == n_defs
    @test length(Port._TYPE_DEFINITION_RULES) == n_type_rules

    # Valid type-bijection witness: P is equality partially applied to the
    # closed identity; REFL(id) has conclusion P id.
    eqid = Constant("=", [Port.aty => idty])
    P = Port.mk_comb((eqid, id))
    witness = Port.REFL(id)
    @test alpha_equivalent(conclusion(witness),
                           Port.mk_comb((P, id)))
    tyname = "zz_test_bij_ty"
    absname = "zz_test_bij_abs"
    repname = "zz_test_bij_rep"
    th1, th2 = Port.new_basic_type_definition(tyname,
                                               (absname, repname), witness)
    @test Port._TYPE_DEFINITION_RULES[(n_type_rules + 1):end] == [th1, th2]
    @test isempty(hypotheses(th1))
    @test isempty(hypotheses(th2))
    c1 = conclusion(th1)
    c2 = conclusion(th2)
    l1, r1 = Port.dest_eq(c1)
    @test r1 isa Variable
    @test type_of(r1) == Port.mk_type(tyname, (A,))
    lhs2, rhs2 = Port.dest_eq(c2)
    p_part, r2 = Port.dest_comb(lhs2)
    @test alpha_equivalent(p_part, P)
    @test r2 isa Variable
    @test type_of(r2) == idty
    @test type_of(lhs2) == parse(HolType, "bool")
    r_lhs2, r_rhs2 = Port.dest_eq(rhs2)
    @test alpha_equivalent(r_rhs2, r2)
    abs_r = Port.mk_comb((Constant(absname), r2))
    @test alpha_equivalent(r_lhs2,
                           Port.mk_comb((Constant(repname), abs_r)))
    @test Port.get_type_arity(tyname) == 1
    check_axioms()
end

@testset "kernel error messages preserve HolError" begin
    bool = parse(HolType, "bool")
    @test_throws HolError Port.mk_type("zz_undeclared_type", ())
    @test_throws HolError Port.mk_type("bool", (bool,))
    @test_throws HolError Port.new_type("bool", 0)
    @test_throws HolError Port.Constant("SUC", bool)
    @test_throws HolError Port.new_constant("=", Port.get_const_type("="))
    @test_throws HolError Port.new_basic_definition(parse(Term, "T = T"))
    check_axioms()
end

@testset "fresh kernel axiom log" begin
    Base.include(FreshKernel, joinpath(@__DIR__, "..", "src", "port", "runtime.jl"))
    Base.include(FreshKernel, joinpath(@__DIR__, "..", "src", "port", "stdlib.jl"))
    Base.include(FreshKernel, joinpath(@__DIR__, "..", "src", "port", "bignum.jl"))
    Base.include(FreshKernel, joinpath(@__DIR__, "..", "src", "port", "format.jl"))
    Base.include(FreshKernel, joinpath(@__DIR__, "..", "src", "port", "kernel.jl"))
    Base.include(FreshKernel, joinpath(@__DIR__, "..", "src", "port", "glue.jl"))
    p = FreshKernel.mk_var(("p", FreshKernel.bool_ty))
    @test isempty(FreshKernel.pvector(FreshKernel.axioms()))
    th = FreshKernel.new_axiom(p)
    @test FreshKernel.concl(th) == p
    logged = FreshKernel.pvector(FreshKernel.axioms())
    @test length(logged) == 1
    @test FreshKernel.concl(logged[1]) == p
end
