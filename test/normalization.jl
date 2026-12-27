using HOL
using Test

@testset "closed rewrites under quantifiers" begin
    function normalize(text, hints...; kwargs...)
        goal = parse(Term, text)
        th = HOL.Auto.normalize_search(goal, Theorem[], hints; kwargs...)
        @test alpha_equivalent(conclusion(th), goal)
        @test isempty(hypotheses(th))
        return th
    end
    normalize("!l m n:A list. APPEND l m = APPEND l n <=> m = n", theorem("CONS_11"))
    normalize("!m n p:num. m+n=m+p <=> n=p", theorem("SUC_INJ"))
    normalize(raw"!(f:A->B) y l. MEM y (MAP f l) <=> ?x. MEM x l /\ y = f x")
    subset = theorem("SUBSET")
    normalize("!x:num->bool. x SUBSET x", subset)
    normalize("!s t:B->bool. s UNION t = t UNION s", theorem("EXTENSION"), theorem("IN_UNION"))
    @test_throws AutoFailure normalize("!s t:A->bool. s SUBSET t", subset)
    @test_throws AutoFailure normalize("!s:A->bool. s SUBSET s", subset, parse(Term, "F"))
    @test_throws AutoFailure normalize("!s:A->bool. s SUBSET s", subset; max_steps = 1)
end

@testset "case splits and injective transport" begin
    for name in ("COND_SWAP", "FILTER_APPEND", "MEM_FILTER")
        t = conclusion(theorem(name))
        th = auto(t, theorem("COND_CLAUSES"))
        @test alpha_equivalent(conclusion(th), t)
        @test isempty(hypotheses(th))
    end
    t = conclusion(theorem("APPEND_RCANCEL"))
    facts = theorem.(["REVERSE_APPEND", "REVERSE_REVERSE", "APPEND_LCANCEL"])
    th = HOL.Auto.transport(t, Theorem[], facts)
    @test alpha_equivalent(conclusion(th), t)
    @test isempty(hypotheses(th))
    @test_throws AutoFailure HOL.Auto.transport(t, Theorem[], facts[1:2])
end
