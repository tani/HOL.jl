using Test
using HOL

module DiscoveryExamples
    using HOL

    @define begin
        discovery_cat([], ys) = ys
        discovery_cat([x; xs], ys) = [x; discovery_cat(xs, ys)]
    end
    @define begin
        discovery_rev([]) = []
        discovery_rev([x; xs]) = discovery_cat(discovery_rev(xs), [x])
    end
end

@testset "discovery of equational lemmas" begin
    for text in (
            "!xs:A list. discovery_rev (discovery_rev xs) = xs",
            "!xs:A list. REVERSE (REVERSE xs) = xs",
            "!f:A->B xs. REVERSE (MAP f xs) = MAP f (REVERSE xs)",
            "!m n:num. m * n = n * m",
            "!m n p:num. m * (n * p) = (m * n) * p",
        )
        goal = parse(Term, text)
        trace = IOBuffer()
        th = auto(goal; trace)
        @test isempty(hypotheses(th))
        @test alpha_equivalent(conclusion(th), goal)
        @test occursin("discovered ", String(take!(trace)))
    end

    # A conjecture is never available to prove itself, and even when the
    # target is discovered independently all explicit claims remain required.
    add_comm = parse(Term, "!m n:num. m + n = n + m")
    @test_throws AutoFailure auto(add_comm, parse(Term, "F"))
    @test_throws AutoFailure auto(add_comm; discovery = false)
    @test_throws AutoFailure auto(add_comm; definitions = false)
    @test_throws AutoFailure auto(parse(Term, "!m n:num. m + n = m"))
    @test check_axioms() === nothing
end
