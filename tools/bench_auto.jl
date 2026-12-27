# Run with julia --startup-file=no --project=. tools/bench_auto.jl
# The cases were chosen to exercise the search, not sampled from a corpus.
using HOL

function examples()
    nil = "!xs:A list. APPEND xs [] = xs"
    assoc = "!xs ys zs:A list. APPEND xs (APPEND ys zs) = APPEND (APPEND xs ys) zs"
    dist = "!xs ys:A list. REVERSE (APPEND xs ys) = APPEND (REVERSE ys) (REVERSE xs)"
    return [
        ("Peirce", "((p ==> q) ==> p) ==> p", []),
        ("congruence", raw"!(f:A->A) g a b c. (!x. f (g x) = x) /\ f a = b /\ a = g c ==> b = c", []),
        ("relational join", raw"(!x y z:A. R x y /\ R y z ==> R x z) /\ R a b /\ R b c /\ R c d ==> R a d", []),
        ("shared witness", raw"P (a:A) /\ P b /\ Q b ==> (?x. P x /\ Q x)", []),
        ("choice", "(!x:A. ?y:B. P x y) ==> (?f:A->B. !x. P x (f x))", []),
        ("extensionality", raw"!f g:A->B. (!x. f x = g x) ==> (\x. f x) = g", []),
        ("add zero", "!n:num. n + 0 = n", []),
        ("append nil", nil, []),
        ("associativity", assoc, []),
        ("length append", "!xs ys:A list. LENGTH (APPEND xs ys) = LENGTH xs + LENGTH ys", []),
        ("membership", raw"!l m:A list. !x:A. MEM x (APPEND l m) <=> MEM x l \/ MEM x m", []),
        ("map identity", raw"!l:A list. MAP (\x:A. x) l = l", []),
        ("map composition", "!f:B->C g:A->B l. MAP f (MAP g l) = MAP (f o g) l", []),
        ("reverse append", dist, [nil, assoc]),
        ("reverse twice", "!xs:A list. REVERSE (REVERSE xs) = xs", [dist, nil, assoc]),
        ("add commutes", "!m n:num. m + n = n + m", ["!n:num. n + 0 = n", "!m n:num. m + SUC n = SUC (m + n)"]),
    ]
end

function solve(goal, claims, limit)
    try
        th = auto(goal, claims; max_inductions = limit)
        @assert isempty(hypotheses(th)) && alpha_equivalent(conclusion(th), goal)
        return true
    catch e
        e isa AutoFailure || rethrow()
        return false
    end
end

function main()
    solved = zeros(Int, 3)
    cases = examples()
    println("Julia ", VERSION)
    println("case\tno induction\tinduction\tinduction + claims")
    for (name, text, hints) in cases
        goal = parse(Term, text)
        claims = Term[parse(Term, s) for s in hints]
        scores = [solve(goal, Term[], 0), solve(goal, Term[], 1), solve(goal, claims, 1)]
        println(name, "\t", join(Int.(scores), "\t"))
        solved .+= scores
    end
    println("solved / ", length(cases), "\t", join(solved, "\t"))
    return check_axioms()
end

main()
