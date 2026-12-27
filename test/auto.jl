using Test
using HOL

module AutoExamples
    using HOL

    @datatype AutoTree{A} begin
        AutoLeaf(value::A)
        AutoBranch(left::AutoTree{A}, right::AutoTree{A})
    end
    @define begin
        auto_mirror(AutoLeaf(x)) = AutoLeaf(x)
        auto_mirror(AutoBranch(l, r)) = AutoBranch(auto_mirror(r), auto_mirror(l))
    end

    @define begin
        auto_rev([], ys) = ys
        auto_rev([x; xs], ys) = auto_rev(xs, [x; ys])
    end
end

@testset "native automation" begin
    before = axioms()
    function checked(text, lemmas...; kwargs...)
        target = parse(Term, text)
        th = auto(target, lemmas...; kwargs...)
        @test isempty(hypotheses(th))
        @test alpha_equivalent(conclusion(th), target)
        return th
    end

    @testset "local reasoning and classical cases" begin
        checked(raw"((p ==> q) ==> p) ==> p")
        checked(raw"(p \/ q) /\ (p ==> r) /\ (q ==> r) ==> r")
        checked(raw"~(p /\ q) <=> ~p \/ ~q")
        checked(raw"(!x:A. P x) <=> ~(?x. ~P x)")
        checked(raw"(!x:A. P x /\ Q x) <=> ((!x. P x) /\ (!x. Q x))")
        checked(raw"(?x:A. P x /\ Q x) ==> (?y. Q y /\ P y)")
        checked(raw"P (a:A) /\ P b /\ Q b ==> (?x. P x /\ Q x)")
        checked(raw"(!x:A. P x \/ Q x) /\ ~P a ==> Q a")
        checked(raw"((p ==> p) ==> q) ==> q")
        checked(raw"(!x:A. ?y:B. P x y) ==> (?f:A->B. !x. P x (f x))")
    end

    @testset "congruence and instantiation" begin
        checked(raw"!(f:A->A) g a b c. (!x. f (g x) = x) /\ f a = b /\ a = g c ==> b = c")
        # Both x and y are needed, so matching g y alone cannot suffice.
        checked(raw"!(h:A->A->A) (g:A->A) a b c d. (!x y. h x (g y) = y) /\ h d a = b /\ a = g c ==> b = c")
        checked(raw"!f:A->B. !x y. x = y ==> ~(f x = f y) ==> F")
        checked(raw"!f:A->A g:A->A. (!x. f (g x) = x) ==> (!x y. g x = g y ==> x = y)")
        checked(raw"!f g:A->B. (!x. f x = g x) ==> (\x. f x) = g")
        checked(raw"!f g:A->B. !x y. f = g /\ y = x /\ P (f x) ==> P (g y)")
        checked(raw"(!x y z:A. R x y /\ R y z ==> R x z) /\ R a b /\ R b c /\ R c d ==> R a d")
        checked(raw"!f:A->A. (!x:A. P x ==> Q (f x)) /\ (!x. Q x ==> U x) /\ P a ==> U (f a)")
        checked(raw"!x:A. (\y:A. y) x = x")
        checked(raw"(\x:A. x) = (\y:A. y)")
    end

    @testset "induction from equations and key lemmas" begin
        checked("!n:num. n + 0 = n")
        checked("!m n:num. m + n = n + m", theorem("ADD_CLAUSES"))
        assoc = checked("!l m n:A list. APPEND l (APPEND m n) = APPEND (APPEND l m) n")
        nil = checked("!l:A list. APPEND l [] = l")
        dist = checked("!l m:A list. REVERSE (APPEND l m) = APPEND (REVERSE m) (REVERSE l)", assoc, nil)
        checked("!l:A list. REVERSE (REVERSE l) = l", dist)
        # Supply the statements in reverse dependency order. Reprove all
        # three without passing the checked theorems from the calls above.
        trace = IOBuffer()
        checked(
            "!l:A list. REVERSE (REVERSE l) = l",
            conclusion.([dist, nil, assoc]); trace
        )
        @test occursin("deferred", String(take!(trace)))
        checked(raw"!l m:A list. !x:A. MEM x (APPEND l m) <=> MEM x l \/ MEM x m")
        checked(raw"!l m:A list. !P:A->bool. ALL P (APPEND l m) <=> ALL P l /\ ALL P m")
        checked("!l m:A list. LENGTH (APPEND l m) = LENGTH l + LENGTH m")
        checked(raw"!l:A list. MAP (\x:A. x) l = l")
        checked("!f:B->C g:A->B l. MAP f (MAP g l) = MAP (f o g) l")
        checked("!t:(A)AutoTree. auto_mirror (auto_mirror t) = t")
        checked("!l ys:A list. auto_rev l ys = APPEND (REVERSE l) ys", assoc)
        checked("!l:A list. APPEND l [] = l", theorem("APPEND"); definitions = false)
    end

    @testset "boundaries and failures" begin
        @variables p::Bool q::Bool
        @test_throws ArgumentError auto(p, assume(p))
        @test_throws AutoFailure auto(p, [p])
        @test_throws AutoFailure auto(p ⟹ p, [q])
        @test_throws AutoFailure auto(p ⟹ p, [p ⟹ q, q ⟹ p])
        @test_throws ArgumentError auto(p, parse(Term, "0"))
        @test_throws ArgumentError auto(parse(Term, "0"))
        @test_throws ArgumentError auto(p; max_rounds = -1)
        @test_throws AutoFailure auto(p ⟹ p; max_steps = 0)
        @test_throws AutoFailure auto(p ⟹ q)
        @test_throws AutoFailure auto(parse(Term, "P (a:A) ==> P b"))
        @test_throws AutoFailure auto(parse(Term, raw"P (a:A) /\ Q b ==> (?x. P x /\ Q x)"))
        @test_throws AutoFailure auto(parse(Term, "!l:A list. APPEND l [] = l"); max_inductions = 0)
        @test_throws AutoFailure auto(parse(Term, "!l:A list. APPEND l [] = l"); definitions = false)
        @test_throws AutoFailure auto(parse(Term, raw"(!x:A. P x ==> P (f x)) /\ P a ==> Q (b:A)"))
        @test_throws AutoFailure auto(parse(Term, "(!x:A. P x) ==> P a"); max_instances = 0)
        # The first conjunct has no free p, but its underlying hypothesis
        # does. Opening the quantified variable must leave that p rigid.
        scoped = (∀(p, p) ∧ p) ⟹ q
        result = prove(scoped) do g
            h, _ = destruct(intro!(g))
            auto!(g, [h])
        end
        @test isempty(hypotheses(result))
        @test alpha_equivalent(conclusion(result), scoped)
        target = p ⟹ (p ∧ p)
        th = prove(target) do g
            h = intro!(g)
            a, b = split!(g)
            @test_throws AutoFailure auto!(a; max_steps = 0)
            @test_throws ArgumentError auto!(a, assume(q))
            auto!(a, h)
            auto!(b)
        end
        @test isempty(hypotheses(th))
        @test alpha_equivalent(conclusion(th), target)
    end
    @test axioms() == before
    @test check_axioms() === nothing
end
