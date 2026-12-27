using Test
using HOL
const Port = HOL.Port

# Must run before anything else loads deferred stages. `load!` is called at top
# level so that the following testsets see the new definitions.

function _deferred_error(name::String)
    try
        Port.binding(name)
    catch e
        e isa ArgumentError || rethrow()
        return e.msg
    end
    return nothing
end

@testset "only the eager prefix is loaded" begin
    @test check_axioms() === nothing
    @test Port.binding("REFL") === Port.REFL
    @test isconst(Port, :SYM)
    @test Port.SYM === Port.binding("SYM")
    for name in ("ADD_SYM", "WF_MEASURE")
        msg = _deferred_error(name)
        @test msg !== nothing && occursin("load!", msg)
    end
    @test_throws ArgumentError HOL.load!(:no_such_stage)
end

function _meson_between_loads()
    goal = parse(Term, raw"(!x:A. P x ==> Q x) /\ P (a:A) ==> Q a")
    @test conclusion(prove(meson!, goal)) == goal
end

_meson_between_loads()
@test HOL.load!(:arith) === nothing

@testset "load! stops after its target" begin
    _meson_between_loads()
    @test Port.binding("ADD_SYM") isa Theorem
    @test isconst(Port, :ADD_SYM)
    @test Port.ADD_SYM === Port.binding("ADD_SYM")
    @test _deferred_error("WF_MEASURE") !== nothing
end

const _ADD_SYM = Port.binding("ADD_SYM")
const _AXIOMS = Port.axioms()
@test HOL.load!(:arith) === nothing

@testset "repeated load! does nothing" begin
    @test Port.binding("ADD_SYM") === _ADD_SYM
    @test Port.axioms() === _AXIOMS
end

# Loading more of the recorded prefix must not undo user declarations.
@define before_wf(n::Nat) = n + n

@test HOL.load!(:wf) === nothing

@testset "a segment stem extends the loaded prefix" begin
    @test Port.binding("WF_MEASURE") isa Theorem
    @test definition(before_wf) in Port.pvector(Port.binding("the_definitions")[])
    @test before_wf(3) == 6
    @test Port.binding("ADD_SYM") === _ADD_SYM
end

@test HOL.load!(:ind_types) === nothing

# `define_type` also enters the constructors into `basic_rectype_net` and
# `constructors_distinct_net`, which later stages extend.
@datatype LazyChoice begin
    LazyNone()
    LazyBox(value::Nat)
end

function _uses_user_constructors()
    distinct = parse(Term, "LazyNone = LazyBox n")
    injective = parse(Term, "LazyBox m = LazyBox n")
    rectype = Port.binding("basic_rectype_net")[]
    rewrite = Port.binding("REWRITES_CONV")
    @test conclusion(Port.binding("CONSTRUCTORS_DISTINCT_CONV")(distinct)) ==
        parse(Term, "(LazyNone = LazyBox n) <=> F")
    @test conclusion(rewrite(rectype, distinct)) ==
        parse(Term, "(LazyNone = LazyBox n) <=> F")
    @test conclusion(rewrite(rectype, injective)) ==
        parse(Term, "(LazyBox m = LazyBox n) <=> (m:num) = n")
end

_uses_user_constructors()
@test HOL.load!(:lists) === nothing
_uses_user_constructors()
@test HOL.load!(:all) === nothing

@testset "load! keeps user datatype rewrites" begin
    _uses_user_constructors()
    # The recorded entries of the later stages are there too.
    @test conclusion(Port.binding("CONSTRUCTORS_DISTINCT_CONV")(
        parse(Term, "[] = CONS (h:A) t"))) == parse(Term, "([] = CONS (h:A) t) <=> F")
end
