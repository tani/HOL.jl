using Test
using HOLLight

module NativeExamples
using HOLLight

@datatype BTree{A} begin
    Leaf(value::A)
    Node(left::BTree{A}, right::BTree{A})
end

@define double(n::Nat) = n + n
@define begin
    leaves(Leaf(x)) = 1
    leaves(Node(l, r)) = leaves(l) + leaves(r)
end
@define begin
    list_size([]) = 0
    list_size([x; xs]) = 1 + list_size(xs)
end
@define nat_sub(a::Nat, b::Nat) = a - b
@define nat_divmod(a::Nat, b::Nat) = (div(a, b), mod(a, b))
@define int_divmod(a::Int, b::Int) = (div(a, b), mod(a, b))

native_function!(@__MODULE__, :hol_length, theorem("LENGTH"))

end # module NativeExamples

module RejectModule end
module RejectHD end

@testset "native datatypes and checked functions" begin
    B = NativeExamples.BTree
    leaf = NativeExamples.Leaf(3)
    leaf4 = NativeExamples.Leaf(4)
    node1 = NativeExamples.Node(leaf, NativeExamples.Leaf(4))
    node2 = NativeExamples.Node(leaf, leaf4)
    tree = node1

    @test leaf isa NativeExamples.Leaf{Int}
    @test leaf isa B{Int}
    @test node1 isa NativeExamples.Node{Int}
    @test node1 isa B{Int}
    @test tree.left == leaf
    @test tree.right == leaf4
    @test tree.left.value == 3
    @test leaf != leaf4
    @test node1 == node2
    @test hash(node1) == hash(node2)
    @test isequal(NativeExamples.Leaf(3), NativeExamples.Leaf(3))

    # Native datatypes are ordinary Julia dispatchable types.
    kind = x -> x isa NativeExamples.Leaf ? :leaf :
               x isa NativeExamples.Node ? :node : :other
    @test kind(leaf) == :leaf
    @test kind(node1) == :node

    @test NativeExamples.leaves(tree) == 2
    @test NativeExamples.leaves(leaf) == 1
    @test NativeExamples.list_size(Int[]) == 0
    @test NativeExamples.list_size([2, 3, 4]) == 3
    @test NativeExamples.double(4) == 8
    @test map(NativeExamples.double, [1, 2, 3]) == [2, 4, 6]
    bigval = Base.big(2)^100
    @test NativeExamples.double(bigval) == 2 * bigval
    @test_throws DomainError NativeExamples.double(-1)

    @test NativeExamples.nat_sub(2, 5) == 0
    @test NativeExamples.nat_sub(5, 2) == 3
    @test NativeExamples.nat_divmod(7, 0) == (0, 7)
    @test NativeExamples.nat_divmod(7, 3) == (2, 1)
    @test NativeExamples.int_divmod(7, 0) == (0, 7)
    @test NativeExamples.int_divmod(-7, -3) == (3, 2)

    @test NativeExamples.hol_length([4, 5, 6]) == 3
    @test NativeExamples.hol_length(Int[]) == 0

    # Stored checked definition theorems and pairs.
    tdef = NativeExamples.definition(NativeExamples.double)
    @test tdef isa Theorem
    @test isempty(hypotheses(tdef))
    bdef = NativeExamples.definition(B)
    @test bdef isa Tuple
    @test length(bdef) == 2
    @test all(x -> x isa Theorem, bdef)
    @test all(x -> isempty(hypotheses(x)), bdef)

    # Logical proofs from the checked definitions.
    th_double = prove(hol"!n:num. double n = n + n",
                      rewrite_tac([tdef]))
    @test isempty(hypotheses(th_double))
    @test alpha_equivalent(conclusion(th_double),
                           parse_term("!n:num. double n = n + n"))
    th_tree = prove(hol"leaves (Node (Leaf 3) (Leaf 4)) = 2",
                    rewrite_tac([NativeExamples.definition(NativeExamples.leaves)]),
                    arith_tac)
    @test isempty(hypotheses(th_tree))
    th_list = prove(hol"list_size [2;3;4] = 3",
                    rewrite_tac([NativeExamples.definition(NativeExamples.list_size)]),
                    arith_tac)
    @test isempty(hypotheses(th_list))

    # Benign identical repeat returns existing theorem without new axioms.
    n_axioms = length(axioms())
    repeated = HOLLight.declare_function!(NativeExamples,
                                          :(double(n::Nat) = n + n))
    @test repeated isa Theorem
    @test alpha_equivalent(conclusion(repeated), conclusion(tdef))
    @test length(axioms()) == n_axioms
    @test NativeExamples.double(5) == 10

    # Conflicting repeat / missing branch / nondecreasing recursion.
    @test_throws ArgumentError HOLLight.declare_function!(
        NativeExamples, :(double(n::Nat) = n * n))
    @test_throws ArgumentError HOLLight.declare_function!(
        NativeExamples, :(bad_leaves(Leaf(x)) = 1))
    @test !isdefined(NativeExamples, :bad_leaves)
    @test_throws ArgumentError HOLLight.declare_function!(
        NativeExamples,
        quote
            bad_rec(0) = 0
            bad_rec(suc(n)) = bad_rec(suc(n))
        end)
    @test !isdefined(NativeExamples, :bad_rec)
    @test length(axioms()) == n_axioms

    # Rejection happens before evaluating RHS expressions.
    marker = Any[]
    evil_rhs = Expr(:block, Expr(:call, :push!, marker, 1), :x)
    evil_expr = Expr(:(=), :(unsupported_fn(x::Nat)), evil_rhs)
    @test_throws ArgumentError HOLLight.declare_function!(NativeExamples,
                                                          evil_expr)
    @test isempty(marker)
    @test !isdefined(NativeExamples, :unsupported_fn)
    @test length(axioms()) == n_axioms

    # Extracting a partial theorem (HD lacks the NIL clause) rejects and
    # creates no binding.
    @test_throws ArgumentError native_function!(RejectHD, :bad_hd,
                                                 theorem("HD"))
    @test !isdefined(RejectHD, :bad_hd)

    # Symbolic choice stays a HOL term; no fabricated native value.
    @test parse_term("(@x:num. x = 0)") isa Term
    @test_throws ArgumentError native_function!(RejectHD, :bad_choice,
                                                 theorem("SELECT_AX"))
    @test !isdefined(RejectHD, :bad_choice)

    check_axioms()
end
