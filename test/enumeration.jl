using Test
using HOL

@testset "fair primitive proof enumeration" begin
    A = HOL.Auto
    @variables p::Bool q::Bool
    @test_throws ArgumentError auto(p; strategy = :unknown)
    @test_throws ArgumentError auto(p; strategy = :direct, max_steps = nothing)
    @test_throws ArgumentError auto(p, assume(p); strategy = :enumerate)
    @test_throws AutoFailure auto(p; strategy = :enumerate, max_steps = 1000)
    @test_throws AutoFailure auto(p ≐ p, [p]; strategy = :enumerate, max_steps = 1000)
    @test_throws AutoFailure auto(p ≐ p; strategy = :enumerate, max_steps = 0)

    # Generate a proof past the first several time slices. The two premises
    # are the only local assumptions and the target is their equivalence.
    e = A.Enumeration(p ≐ q, [assume(p), assume(q)], (), true)
    @test isnothing(A.advance!(e, 100, nothing))
    @test e.next == 100
    hit = A.advance!(e, 800, nothing)
    @test alpha_equivalent(conclusion(hit), p ≐ q)
    @test Set(hypotheses(hit)) == Set([p, q])
    @test e.next == 858
    th = prove(p ⟹ (q ⟹ (p ≐ q))) do g
        intro!(g)
        intro!(g)
        auto!(g; strategy = :enumerate, max_steps = nothing)
    end
    @test isempty(hypotheses(th))

    # Exercise multiple independent obligations in either input order.
    for (goal, claim) in ((p ≐ p, q ≐ q), (q ≐ q, p ≐ p))
        th = auto(goal, [claim]; strategy = :enumerate, max_steps = 1000)
        @test conclusion(th) == goal
        @test isempty(hypotheses(th))
    end

    # Here the first seed proves the claim before the REFLEXIVITY hit.
    th = auto(q ≐ q, refl(p), p ≐ p; strategy = :enumerate, max_steps = 1000)
    @test conclusion(th) == (q ≐ q)
    # Bound the heuristics to the root. A theory extension rule that
    # cannot be guessed by REFL must still appear on the enumeration lane.
    extension = first(HOL.Port._TYPE_DEFINITION_RULES)
    trace = IOBuffer()
    goal = conclusion(extension)
    @test_throws AutoFailure auto(goal; strategy = :direct, max_depth = 0)
    th = auto(goal; max_depth = 0, max_steps = nothing, trace)
    @test occursin("proved by enumeration", String(take!(trace)))
    @test alpha_equivalent(conclusion(th), goal)
    @test isempty(hypotheses(th))
    @test_throws AutoFailure auto(goal; strategy = :enumerate, definitions = false, max_steps = 100)
    @test check_axioms() === nothing
end

@testset "coverage of the code grammar" begin
    A = HOL.Auto
    @variables p::Bool q::Bool
    pair(x, y) = (big(x) + y) * (big(x) + y + 1) ÷ 2 + y
    cons(x, y) = 1 + pair(x, y)
    binary_code(tag, x, y) = tag + 11 * pair(x, y)
    list = cons(pair(0, 5), cons(pair(5, 0), 0))
    @test A.unpair(pair(big(2)^113, 8)) == (big(2)^113, 8)
    @test A.decode_name(big(98 + 256 * 99)) == "ab"
    x = Variable("a", TypeVariable("A"))
    f = lambda(p, p)
    redex = f(p)
    v = A.vocabulary([p, q, f, redex, x], Theorem[], (), true)
    @test v.subterms == [p, q, f, redex, x]
    proof(code) = A.decode_proof(v, big(code))
    @test conclusion(proof(1)) == (p ≐ p)
    @test hypotheses(proof(2)) == [p]
    @test conclusion(proof(3 + 11 * 15)) == (redex ≐ p)
    @test conclusion(proof(binary_code(4, 1, 0))) == (f ≐ f)
    subst = cons(pair(1 + 3 * 66, 0), 0)
    @test conclusion(proof(binary_code(5, 1 + 11 * 20, subst))) ==
        conclusion(refl(Variable("a", type_of(p))))
    @test conclusion(proof(binary_code(6, 1, list))) == (q ≐ q)
    @test conclusion(proof(binary_code(7, 1, 1))) == (p ≐ p)
    @test conclusion(proof(binary_code(8, 1 + 11 * 10, 1))) == (redex ≐ redex)
    @test conclusion(proof(binary_code(9, 1, 2))) == p
    @test isempty(hypotheses(proof(binary_code(10, 2, 2))))
    # No use of shortcut subterms in these encodings.
    var = 1 + 5 * pair(98, 0)
    abs = 4 + 5 * pair(var, var)
    app = 3 + 5 * pair(abs, var)
    a = Variable("a", type_of(p))
    @test A.decode_term(v, app) == lambda(a, a)(a)
    k = findfirst(==("T"), v.constants) - 1
    @test A.decode_term(v, 2 + 5 * pair(k, 0)) == Constant("T")
    j = findfirst(==(("fun", 2)), v.operators) - 1
    @test A.decode_type(v, big(2 + 3j)) == type_of(f)
end
