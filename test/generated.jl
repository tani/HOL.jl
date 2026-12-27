@testset "Array and bytes structural semantics" begin
    array(xs...) = Port.MLArray(Any[xs...])
    bytes(s) = Port.ml_bytes_of_string(s)
    # Arrays order by length first; bytes order lexicographically.
    @test Port.ml_compare(array(2), array(1, 1)) == -1
    @test Port.ml_compare(array(1, 2), array(1, 3)) == -1
    @test Port.ml_compare(bytes("b"), bytes("aa")) == 1
    @test Port.ml_equal(array("a", array(1)), array("a", array(1)))
    @test !Port.ml_equal(array(1), array(1, 2))
    @test Port.ml_hash(array(1, "a")) == Port.ml_hash(array(1, "a"))
    @test Port.ml_hash(bytes("abc")) == Port.ml_hash("abc")
end

@testset "Typedtree translation" begin
    parse_term = Port.binding("parse_term")
    sym = Port.binding("SYM")
    list_mk_comb = Port.binding("list_mk_comb")
    type_match = Port.binding("type_match")
    p = parse_term("p:bool")
    ty = type_of(p)
    th = Port.REFL(p)

    @test !applicable(parse_term, p)
    @test !applicable(sym, p)
    @test sym(th) isa Theorem
    @test list_mk_comb((p, Port.NIL)) === p
    @test !applicable(list_mk_comb, (Port.NIL, p))
    @test !applicable(type_match, p, ty, Port.NIL)
    @test type_match(ty)(ty)(Port.NIL) === type_match(ty, ty, Port.NIL)

    # Partially applied functions can escape, be reused with different
    # argument types, and call back into recursively translated code.
    keep = Port.binding("K")(th)
    @test keep(p) === keep(1) === th
    fold = Port.binding("itlist")
    digits = x -> y -> 10y + x
    xs = Port.plist([1, 2, 3])
    @test fold(digits)(xs)(0) == fold(digits, xs, 0) == 321
    @test Port.binding("map")(keep)(xs) == Port.plist([th, th, th])
    @test Port.binding("tryfind")(Port.binding("hd"))(Port.plist([Port.NIL, xs])) == 1
    @test_throws HolError Port.binding("last")(Port.NIL)
    @test check_axioms() === nothing
end
