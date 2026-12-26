module JuliaAPI
using Test, HOL
import ..NativeExamples

@define function twice_nat(n::Nat)::Nat
    n + n
end

@define function fact_nat(n::Nat)::Nat
    if n == 0
        1
    else
        n * fact_nat(n - 1)
    end
end

@testset "Julia expressions" begin
    @variables p::Bool q::Bool x::Nat y::Nat
    @test p == Variable(:p, parse(HolType, "bool"))
    @test (p ∧ q ⟹ p) == parse(Term, "p /\\ q ==> p")
    @test (¬p ∨ q) == parse(Term, raw"~p \/ q")
    @test ∃(x, x ≐ 1) == parse(Term, raw"?x:num. x = 1")
    @test (x ≤ y ⟹ x + 1 ≤ y + 1) == parse(Term, raw"x:num <= y ==> x + 1 <= y + 1")
    @test (2 * x - 1) == parse(Term, raw"2 * x - 1:num")
    @test_throws DomainError x + (-1)
    @test twice_nat(3) == 6
    @test fact_nat(5) == 120
    @test fact_nat(x) == parse(Term, raw"fact_nat x")
    @test definition(fact_nat) isa Theorem
    @test twice_nat(x) == parse(Term, raw"twice_nat x")
    @test_throws ArgumentError twice_nat(p)
    @variables xs::Vector{Nat}
    @test NativeExamples.hol_length(xs) == parse(Term, raw"LENGTH (xs:num list)")
    @test NativeExamples.list_size(xs) == parse(Term, raw"list_size (xs:num list)")
    @test (x ^ 2) == parse(Term, raw"x EXP 2")
    @test lambda(x, x)(y) == HOL.Port.mk_comb((lambda(x, x), y))
end

@testset "Natural deduction and local goals" begin
    @variables p::Bool q::Bool r::Bool x::Nat
    th = imply(p ⟹ q) do f
        imply(q ⟹ r) do g
            imply(p) do h
                g(f(h))
            end
        end
    end
    @test conclusion(th) == ((p ⟹ q) ⟹ ((q ⟹ r) ⟹ (p ⟹ r)))
    @test isempty(hypotheses(th))
    direct = imply(p ∧ q) do h
        a, b = destruct(h)
        conj(b, a)
    end
    swap = prove((p ∧ q) ⟹ (q ∧ p)) do g
        a, b = destruct(intro!(g))
        l, rgoal = split!(g)
        exact!(rgoal, a)
        exact!(l, b)
    end
    @test conclusion(swap) == conclusion(direct)
    @test isempty(hypotheses(swap))
    add_zero = prove(∀(x, x + 0 ≐ x)) do g
        @test intro!(g) isa Variable
        simp!(g, theorem("ADD_CLAUSES"))
    end
    @test conclusion(add_zero(x)) == (x + 0 ≐ x)
    @test conclusion(prove(arith!, x < x + 1)) == (x < x + 1)
    @test conclusion(prove(g -> rewrite!(g, theorem("ADD_0")), x + 0 ≐ x)) == (x + 0 ≐ x)
    @test conclusion(prove(meson!, p ⟹ p)) == (p ⟹ p)
    @test_throws ArgumentError prove(g -> split!(g), p ∧ q)
    @test_throws ArgumentError prove(g -> nothing, p)
    @test_throws ArgumentError prove(g -> exact!(g, assume(p)), p)
    @test_throws ArgumentError prove(p ⟹ p) do g
        h = intro!(g)
        exact!(g, h)
        exact!(g, h)
    end
end
end
