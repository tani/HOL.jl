using Test
using HOL

@testset "transparent definition expansion" begin
    function unfolded(goal, hints = Theorem[]; kwargs...)
        remaining = Ref(30_000)
        proof = HOL.Auto.unfold_search(goal, Theorem[], hints; max_steps = remaining[], remaining, kwargs...)
        @test isempty(hypotheses(proof))
        @test alpha_equivalent(conclusion(proof), goal)
        @test 0 < remaining[] < 30_000
        return proof
    end

    inter = parse(Term, "!s t:A->bool. s INTER t = t INTER s")
    disjoint = parse(Term, "!s t:A->bool. DISJOINT s t <=> DISJOINT t s")
    unfolded(parse(Term, "!f:B->C g:A->B x. (f o g) x = f (g x)"))
    unfolded(inter)
    unfolded(disjoint)
    unfolded(disjoint, Any[theorem("DISJOINT"), inter])
    trace = IOBuffer()
    unfolded(disjoint, [inter]; trace)
    @test occursin("proved by unfolding", String(take!(trace)))
    proof = auto(disjoint, [inter])
    @test alpha_equivalent(conclusion(proof), disjoint)
    @test isempty(hypotheses(proof))
    unfolded(parse(Term, "!x:num->bool. x SUBSET x"))
    unfolded(parse(Term, "!s t:num->bool. s UNION t = t UNION s"))
    # A local assumption about one element cannot justify every member.
    local_fact = assume(parse(Term, "(P:A->bool) x"))
    all_members = parse(Term, "!x:A. x IN P")
    @test_throws AutoFailure HOL.Auto.unfold_search(all_members, [local_fact], Theorem[])
    @test_throws AutoFailure unfolded(inter; definitions = false)
    @test_throws AutoFailure unfolded(inter, [parse(Term, "F")])
    @test_throws AutoFailure unfolded(parse(Term, "!s t:A->bool. s SUBSET t"))
    @test_throws AutoFailure HOL.Auto.unfold_search(inter, Theorem[], Theorem[]; max_steps = 1)
end
