using Test
using HOL

@testset "public term constructors and rules" begin
    bool = parse(HolType, "bool")
    nat = parse(HolType, "num")
    p = Variable("p", bool)
    q = Variable("q", bool)
    n = Variable("n", nat)
    x = Variable("x", nat)
    y = Variable("y", nat)

    @test type_of(p) == bool
    @test Constant("=", [Port.aty => nat])(n, y) isa Term
    @test alpha_equivalent(lambda(Variable("z", nat), Variable("z", nat)),
                           lambda(x, x))
    @test ≐(p, q) isa Term
    ipq = ⟹(p, q)
    @test isempty(free_variables(ipq)) == false
    @test alpha_equivalent(∧(p, q), Port.mk_comb(
        (Port.mk_comb((Constant("/\\"), p)), q)))
    @test alpha_equivalent(∨(p, q), Port.mk_comb(
        (Port.mk_comb((Constant("\\/"), p)), q)))
    @test alpha_equivalent(¬(p), Constant("~")(p))
    @test alpha_equivalent(∀(n, n + x ≐ n), parse(Term, "!k:num. k + x = k"))
    @test ∃(n, ≐(n, n)) isa Term

    # Primitive and derived rule wrappers.
    @test alpha_equivalent(conclusion(sym(refl(p))), ≐(p, p))
    bconv = beta_conv(lambda(x, x)(y))
    @test alpha_equivalent(conclusion(bconv), ≐(lambda(x, x)(y), y))
    imp_th = assume(⟹(p, q))
    p_th = assume(p)
    mp_th = imp_th(p_th)
    @test alpha_equivalent(conclusion(mp_th), q)
    gen_th = gen(x, refl(x))
    @test alpha_equivalent(conclusion(gen_th), ∀(x, ≐(x, x)))
    spec_th = gen_th(y)
    @test alpha_equivalent(conclusion(spec_th), ≐(y, y))

    # Substitution and type instantiation APIs reverse target => replacement
    # once into the ML (replacement,target) convention.
    A = TypeVariable("A")
    tx = Variable("tx", A)
    tlam = lambda(tx, tx)
    tinst = instantiate_types(tlam, [A => bool])
    @test alpha_equivalent(tinst, lambda(Variable("tx", bool),
                                         Variable("tx", bool)))
    thinst = instantiate_types(refl(tx), [A => bool])
    @test alpha_equivalent(conclusion(thinst),
                           ≐(Variable("tx", bool),
                                  Variable("tx", bool)))
    termsub = substitute(lambda(Variable("z", bool), p), [p => q])
    @test any(v -> v.name == "q", free_variables(termsub))
    @test all(v -> v.name != "p", free_variables(termsub))

    # rewrite uses REWRITE_RULE on a theorem.
    t0 = parse(Term, "(x:num) + 0")
    rw = rewrite([theorem("ADD_0")], refl(t0))
    @test isempty(hypotheses(rw))
    @test alpha_equivalent(conclusion(rw), parse(Term, "T"))
    # define! and define_type! are reachable; native tests exercise them
    # concretely. Here check benign lookups and type declarations.
    check_axioms()
end

@testset "local proof callbacks and parsing" begin
    @variables p::Bool
    direct = imply(identity, p)
    events = Int[]
    block = prove(p ⟹ p) do g
        push!(events, 1)
        h = intro!(g)
        push!(events, 2)
        exact!(g, h)
    end
    @test events == [1, 2]
    for th in (direct, block)
        @test th isa Theorem
        @test isempty(hypotheses(th))
        @test alpha_equivalent(conclusion(th), p ⟹ p)
        @test typeof(th) == typeof(Port.REFL(p))
    end
    @test alpha_equivalent(conclusion(direct), conclusion(block))

    idty = parse(HolType, "bool -> bool")
    @test idty == type_of(parse(Term, raw"\x:bool. x"))
    term_err = try parse(Term, "("); nothing catch e; e end
    @test term_err isa HolError && term_err.message == "parse_term: Noparse"
    type_err = try parse(HolType, "("); nothing catch e; e end
    @test type_err isa HolError && type_err.message == "parse_type: Noparse"
    # Binder shadowing a declared constant; free occurrence stays constant.
    shadow_tm = parse(Term, "\\(T:num). T > 0")
    @test alpha_equivalent(shadow_tm,
                           parse(Term, "\\(x:num). x > 0"))
    @test Port.is_const(parse(Term, "T"))

    # Printer output for a list term.
    lt = parse(Term, "[1;2;3]:num list")
    @test sprint(show, lt) == "[1; 2; 3]"

    target = p ⟹ (p ∧ p)
    th = prove(target) do g
        h = intro!(g)
        a, b = split!(g)
        exact!(a, h)
        exact!(b, h)
    end
    @test conclusion(th) == target
    @test_throws ArgumentError prove(intro!, p ⟹ p)
    @test_throws Exception prove(g -> exact!(g, refl(p)), p ⟹ p)
    @test isempty(hypotheses(prove(refl!, p ≐ p)))
    @test isempty(hypotheses(prove(itaut!, p ⟹ p)))
    check_axioms()
end

@testset "removed compatibility API" begin
    removed = split("""
        @prove @hol_str @holtype_str parse_type parse_term variable constant apply
        equals implies conjunction disjunction negate forall exists mp spec
        Goal GoalState Instantiation sequence branches or_else first_assum
        disch_tac gen_tac refl_tac conj_tac arith_tac itaut_tac sat_tac
        accept_tac rewrite_tac simp_tac meson_tac metis_tac leancop_tac
        nanocop_tac smt_tac set_goal! step! undo! top_goal top_theorem
    """)
    for name in Symbol.(removed)
        @test !isdefined(HOL, name)
    end
    @test !applicable(prove, parse(Term, "T"), identity)
end

@testset "parse(Term, …) handles large realarith term" begin
    src = read(joinpath(@__DIR__, "realarith_term.txt"), String)
    @test !isempty(src)
    tm = parse(Term, src)
    @test tm isa Term
    @test type_of(tm) == parse(HolType, "bool")
end
