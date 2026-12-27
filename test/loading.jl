using Test
using HOL
const Port = HOL.Port

@testset "the whole theory stack is loaded by default" begin
    @test check_axioms() === nothing
    # From the first theories through the last one.
    for name in (:REFL, :SYM, :ADD_SYM, :WF_MEASURE, :CART_EQ, :CASEWISE_DEF)
        @test isconst(Port, name)
        @test getfield(Port, name) === Port.binding(String(name))
    end
    for name in ("SYM", "ADD_SYM", "WF_MEASURE", "CART_EQ", "CASEWISE_DEF")
        @test Port.binding(name) isa Union{Function,Theorem}
    end
    @test_throws KeyError Port.binding("no_such_binding")
end

# `define_type` also enters the constructors into `basic_rectype_net` and
# `constructors_distinct_net`, next to the entries of the standard theories.
@datatype LoadChoice begin
    LoadNone()
    LoadBox(value::Nat)
end

@testset "user and standard datatype rewrites" begin
    distinct = parse(Term, "LoadNone = LoadBox n")
    injective = parse(Term, "LoadBox m = LoadBox n")
    rectype = Port.binding("basic_rectype_net")[]
    rewrite = Port.binding("REWRITES_CONV")
    @test conclusion(Port.binding("CONSTRUCTORS_DISTINCT_CONV")(distinct)) ==
        parse(Term, "(LoadNone = LoadBox n) <=> F")
    @test conclusion(rewrite(rectype, distinct)) ==
        parse(Term, "(LoadNone = LoadBox n) <=> F")
    @test conclusion(rewrite(rectype, injective)) ==
        parse(Term, "(LoadBox m = LoadBox n) <=> (m:num) = n")
    @test conclusion(Port.binding("CONSTRUCTORS_DISTINCT_CONV")(
        parse(Term, "[] = CONS (h:A) t"))) == parse(Term, "([] = CONS (h:A) t) <=> F")
end
