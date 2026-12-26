using Test
using HOLLight

@testset "public term constructors and rules" begin
    bool = parse_type("bool")
    nat = parse_type("num")
    p = variable("p", bool)
    q = variable("q", bool)
    n = variable("n", nat)
    x = variable("x", nat)
    y = variable("y", nat)

    @test type_of(p) == bool
    @test apply(constant("=", [Port.aty => nat]), n, y) isa Term
    @test alpha_equivalent(lambda(variable("z", nat), variable("z", nat)),
                           lambda(x, x))
    @test equals(p, q) isa Term
    ipq = implies(p, q)
    @test isempty(free_variables(ipq)) == false
    @test alpha_equivalent(conjunction(p, q), Port.mk_comb(
        (Port.mk_comb((constant("/\\"), p)), q)))
    @test alpha_equivalent(disjunction(p, q), Port.mk_comb(
        (Port.mk_comb((constant("\\/"), p)), q)))
    @test alpha_equivalent(negate(p), apply(constant("~"), p))
    @test alpha_equivalent(forall(n, equals(apply(constant("+"), n, x), n)),
                           forall(variable("n", nat),
                                  equals(apply(constant("+"),
                                               variable("n", nat), x),
                                         variable("n", nat))))
    @test exists(n, equals(n, n)) isa Term

    # Primitive and derived rule wrappers.
    @test alpha_equivalent(conclusion(sym(refl(p))), equals(p, p))
    bconv = beta_conv(apply(lambda(x, x), y))
    @test alpha_equivalent(conclusion(bconv), equals(apply(lambda(x, x), y), y))
    imp_th = assume(implies(p, q))
    p_th = assume(p)
    mp_th = mp(imp_th, p_th)
    @test alpha_equivalent(conclusion(mp_th), q)
    gen_th = gen(x, refl(x))
    @test alpha_equivalent(conclusion(gen_th), forall(x, equals(x, x)))
    spec_th = spec(y, gen_th)
    @test alpha_equivalent(conclusion(spec_th), equals(y, y))

    # Substitution and type instantiation APIs reverse target => replacement
    # once into the ML (replacement,target) convention.
    A = TypeVariable("A")
    tx = variable("tx", A)
    tlam = lambda(tx, tx)
    tinst = instantiate_types(tlam, [A => bool])
    @test alpha_equivalent(tinst, lambda(variable("tx", bool),
                                         variable("tx", bool)))
    thinst = instantiate_types(refl(tx), [A => bool])
    @test alpha_equivalent(conclusion(thinst),
                           equals(variable("tx", bool),
                                  variable("tx", bool)))
    termsub = substitute(lambda(variable("z", bool), p), [p => q])
    @test any(v -> v.name == "q", free_variables(termsub))
    @test all(v -> v.name != "p", free_variables(termsub))

    # rewrite uses REWRITE_RULE on a theorem.
    t0 = parse_term("(x:num) + 0")
    rw = rewrite([theorem("ADD_0")], refl(t0))
    @test isempty(hypotheses(rw))
    @test alpha_equivalent(conclusion(rw), parse_term("T"))
    # define! and define_type! are reachable; native tests exercise them
    # concretely. Here check benign lookups and type declarations.
    check_axioms()
end

@testset "direct and macro proof API" begin
    p = variable("p", parse_type("bool"))
    direct = prove(implies(p, p), disch_tac, first_assum(accept_tac))
    block = @prove hol"p ==> p" begin
        disch_tac
        first_assum(accept_tac)
    end
    for th in (direct, block)
        @test th isa Theorem
        @test isempty(hypotheses(th))
        @test alpha_equivalent(conclusion(th), implies(p, p))
        @test typeof(th) == typeof(Port.REFL(p))
    end
    @test alpha_equivalent(conclusion(direct), conclusion(block))

    # Caller-local tactic closure.
    hits = Ref(0)
    local_tac = g -> begin
        hits[] += 1
        disch_tac(g)
    end
    th_local = prove(implies(p, p), local_tac, first_assum(accept_tac))
    @test hits[] == 1
    @test alpha_equivalent(conclusion(th_local), implies(p, p))

    # Single left-to-right evaluation of @prove inputs.
    events = Int[]
    th_once = @prove hol"p ==> p" begin
        (push!(events, 1); disch_tac)
        (push!(events, 2); first_assum(accept_tac))
    end
    @test events == [1, 2]
    @test alpha_equivalent(conclusion(th_once), implies(p, p))

    # literal macros: types, terms, empty/malformed rejection.
    idty = holtype"bool -> bool"
    lx = hol"\x:bool. x"
    @test idty == type_of(lx)
    @test_throws ArgumentError macroexpand(@__MODULE__, :(hol""))
    @test_throws ArgumentError macroexpand(@__MODULE__, :(holtype""))
    term_err = try parse_term("("); nothing catch e; e end
    @test term_err isa HolError && term_err.message == "parse_term: Noparse"
    type_err = try parse_type("("); nothing catch e; e end
    @test type_err isa HolError && type_err.message == "parse_type: Noparse"
    @test_throws Exception macroexpand(@__MODULE__, :(@prove p begin end))

    # Shorthand `hol"..."` and malformed literal at execution.
    @test_throws HolError hol"("

    # Binder shadowing a declared constant; free occurrence stays constant.
    shadow_tm = parse_term("\\(T:num). T > 0")
    @test alpha_equivalent(shadow_tm,
                           parse_term("\\(x:num). x > 0"))
    @test Port.is_const(parse_term("T"))

    # Printer output for a list term.
    lt = parse_term("[1;2;3]:num list")
    @test sprint(show, lt) == "[1; 2; 3]"

    # Branching and orelse.
    conj_goal = implies(p, conjunction(p, p))
    # Branch form: two separate subgoals after disch_tac THEN conj_tac.
    br2 = prove(conj_goal,
                branches(sequence(disch_tac, conj_tac),
                         [first_assum(accept_tac),
                          first_assum(accept_tac)]))
    @test alpha_equivalent(conclusion(br2), conj_goal)
    fail_tac = g -> throw(HolError("expected failure"))
    alt = prove(implies(p, p), or_else(fail_tac, disch_tac),
                first_assum(accept_tac))
    @test alpha_equivalent(conclusion(alt), implies(p, p))

    # Unsolved and incorrect proofs fail.
    @test_throws HolError prove(implies(p, p), disch_tac)
    @test_throws Exception prove(implies(p, p), accept_tac(refl(p)))

    # Interactive stack: set, undo, retry, discharge, top goal/theorem.
    stack = set_goal!(implies(p, p))
    @test stack isa Vector
    @test length(stack) >= 1
    @test top_goal().target == implies(p, p)
    stack = step!(disch_tac)
    @test length(stack) >= 1
    stack = undo!()
    @test top_goal().target == implies(p, p)
    stack = step!(disch_tac)
    stack = step!(first_assum(accept_tac))
    top = top_theorem()
    @test top isa Theorem
    @test isempty(hypotheses(top))
    @test alpha_equivalent(conclusion(top), implies(p, p))
    check_axioms()
end

@testset "public parse_term handles large realarith term" begin
    src = read(joinpath(@__DIR__, "realarith_term.txt"), String)
    @test !isempty(src)
    tm = parse_term(src)
    @test tm isa Term
    @test type_of(tm) == parse_type("bool")
end
