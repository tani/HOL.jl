using Test
using HOL

@testset "checked binary numeral exposure" begin
    for n in (1, 2, 3, 4, 7, 8, 42, 256, 65536)
        term = parse(Term, string(n))
        rules = HOL.Auto.numeral_rules([term, term], 1, () -> nothing)
        @test length(rules) == 1
        h = only(rules)
        @test isempty(hypotheses(h))
        @test conclusion(h) == parse(Term, "$n = SUC $(n - 1)")
    end
    @test isempty(HOL.Auto.numeral_rules([parse(Term, "0")], 10, () -> nothing))
    @test isempty(HOL.Auto.numeral_rules([parse(Term, "42")], 0, () -> nothing))

    for text in ("!m:num. 2 * m = m + m", "!n:num. n * 1 = n", "!x:num. x EXP 2 = x * x", "8 = SUC 7")
        t = parse(Term, text)
        th = auto(t)
        @test alpha_equivalent(conclusion(th), t)
        @test isempty(hypotheses(th))
    end
    @test_throws AutoFailure auto(parse(Term, "8 = SUC 6"))
    @test_throws AutoFailure auto(parse(Term, "8 = SUC 7"); definitions = false)

    target = conclusion(theorem("EXP_ADD"))
    claims = conclusion.(theorem.(["MULT_ASSOC", "MULT_CLAUSES", "ADD_SUC"]))
    th = auto(target, claims)
    @test isempty(hypotheses(th))
    @test alpha_equivalent(conclusion(th), target)
    @test_throws AutoFailure auto(target, [claims; parse(Term, "F")])
end
