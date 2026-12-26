using Test
using HOLLight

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
    bool = parse_type("bool")
    nat = parse_type("num")
    A = TypeVariable("A")
    B = TypeVariable("B")
    x = variable("x", bool)
    y = variable("y", bool)
    p = variable("p", bool)

    # Direct construction of an unchecked theorem is impossible.
    @test_throws MethodError Theorem([], p)
    @test_throws MethodError Theorem(Val(:TYPE_DEF1), constant("SUC"),
                                     constant("SUC"), variable("a", nat))
    @test_throws MethodError Theorem(Val(:TYPE_DEF2), parse_term("T"),
                                     constant("SUC"), constant("SUC"),
                                     variable("a", nat))

    # Valid primitive rules and structural behavior.
    r = refl(x)
    @test hypotheses(r) == Term[]
    @test alpha_equivalent(conclusion(r), equals(x, x))
    @test !alpha_equivalent(x, y)
    @test x != y
    @test alpha_equivalent(lambda(x, x), lambda(y, y))
    @test lambda(x, x) != lambda(y, y)

    # Ill-typed application.
    @test_throws HolError apply(variable("f", nat), variable("a", bool))
    @test_throws HolError Port.mk_comb((variable("f", nat), variable("a", bool)))

    # Non-Boolean assumptions.
    @test_throws HolError assume(variable("n", nat))
    @test_throws HolError Port.ASSUME(variable("n", nat))

    # Non-variable binders.
    @test_throws HolError Port.mk_abs((constant("T"), x))
    @test_throws HolError Port.ABS(constant("T"), r)

    # Mismatched transitivity and congruence.
    @test_throws HolError trans(refl(x), refl(y))
    @test_throws HolError congruence(refl(variable("f", holtype"bool->bool")),
                                     refl(variable("q", nat)))

    # Abstraction over a free variable of a hypothesis.
    hx = assume(x)
    @test_throws HolError Port.ABS(x, hx)

    # Primitive BETA only accepts the trivial redex (lambda x. body) x;
    # the general rule is derived by beta_conv.
    lx = lambda(x, x)
    lnot = lambda(x, negate(x))
    nontrivial = apply(lnot, y)
    trivial = apply(lx, x)
    @test alpha_equivalent(conclusion(Port.BETA(trivial)), equals(trivial, x))
    @test_throws HolError Port.BETA(nontrivial)
    bth = beta_conv(nontrivial)
    @test isempty(hypotheses(bth))
    @test alpha_equivalent(conclusion(bth), equals(nontrivial, negate(y)))

    # Capture-avoiding term substitution: x => y in \y. x keeps y free.
    lam = lambda(y, x)
    sub = substitute(lam, [x => y])
    fvs = free_variables(sub)
    @test any(v -> v.name == "y", fvs)
    @test alpha_equivalent(sub, lambda(variable("y'", bool), y))

    # Capture-avoiding type instantiation: A,B -> bool in \x:A. x:B.
    # Initially the body x:B is free and distinct from binder x:A.
    xa = variable("x", A)
    xb = variable("x", B)
    tylam = lambda(xa, xb)
    tysub = instantiate_types(tylam, [A => bool, B => bool])
    @test any(v -> v.name == "x" && type_of(v) == bool,
              free_variables(tysub))
    @test alpha_equivalent(tysub, lambda(variable("x'", bool),
                                         variable("x", bool)))

    # Alpha-equivalent hypotheses merge in rule combination.
    t1 = equals(lambda(x, x), lambda(x, x))
    t2 = equals(lambda(y, y), lambda(y, y))
    @test alpha_equivalent(t1, t2)
    @test t1 != t2
    merged = deduct_antisym(assume(t1), assume(t2))
    @test isempty(hypotheses(merged))
    @test alpha_equivalent(conclusion(merged), equals(t1, t2))

    # Detached vectors cannot mutate theorem/kernel state.
    h = assume(x)
    hs = hypotheses(h)
    push!(hs, y)
    @test length(hypotheses(h)) == 1
    fvs = free_variables(lambda(x, x))
    push!(fvs, variable("injected", bool))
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
    bool = parse_type("bool")
    A = TypeVariable("A")
    x = variable("x", A)
    id = lambda(x, x)
    idty = type_of(id)

    n_types = length(Port.pvector(Port.types()))
    n_consts = length(Port.pvector(Port.constants()))
    n_defs = length(definitions())

    # Open RHS is rejected without touching registries.
    @test_throws HolError Port.new_basic_definition(
        equals(variable("zz_test_open_def", bool),
               variable("zz_test_free", bool)))
    @test !_has_const("zz_test_open_def")

    # Hidden type variable in the RHS is rejected.
    hidden_rhs = parse_term("?x:A. T")
    @test_throws HolError Port.new_basic_definition(
        equals(variable("zz_test_hidden_def", bool), hidden_rhs))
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
        assume(variable("zz_test_q", bool)))
    @test !_has_type("zz_test_bad_ty3")
    @test_throws HolError Port.new_basic_type_definition(
        "zz_test_bad_ty4", ("zz_test_bad_abs4", "zz_test_bad_rep4"),
        refl(variable("zz_test_freevar", bool)))
    @test !_has_type("zz_test_bad_ty4")
    @test_throws HolError Port.new_basic_type_definition(
        "zz_test_bad_ty5", ("zz_test_bad_abs5", "zz_test_bad_rep5"),
        theorem("TRUTH"))
    @test !_has_type("zz_test_bad_ty5")

    @test length(Port.pvector(Port.types())) == n_types
    @test length(Port.pvector(Port.constants())) == n_consts
    @test length(definitions()) == n_defs

    # Valid type-bijection witness: P is equality partially applied to the
    # closed identity; REFL(id) has conclusion P id.
    eqid = constant("=", [Port.aty => idty])
    P = Port.mk_comb((eqid, id))
    witness = Port.REFL(id)
    @test alpha_equivalent(conclusion(witness),
                           Port.mk_comb((P, id)))
    tyname = "zz_test_bij_ty"
    absname = "zz_test_bij_abs"
    repname = "zz_test_bij_rep"
    th1, th2 = Port.new_basic_type_definition(tyname,
                                               (absname, repname), witness)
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
    @test type_of(lhs2) == parse_type("bool")
    r_lhs2, r_rhs2 = Port.dest_eq(rhs2)
    @test alpha_equivalent(r_rhs2, r2)
    abs_r = Port.mk_comb((constant(absname), r2))
    @test alpha_equivalent(r_lhs2,
                           Port.mk_comb((constant(repname), abs_r)))
    @test Port.get_type_arity(tyname) == 1
    check_axioms()
end

@testset "kernel error messages preserve HolError" begin
    bool = parse_type("bool")
    @test_throws HolError Port.mk_type("zz_undeclared_type", ())
    @test_throws HolError Port.mk_type("bool", (bool,))
    @test_throws HolError Port.new_type("bool", 0)
    @test_throws HolError Port.Constant("SUC", bool)
    @test_throws HolError Port.new_constant("=", Port.get_const_type("="))
    @test_throws HolError Port.new_basic_definition(parse_term("T = T"))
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
