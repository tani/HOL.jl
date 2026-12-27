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
    for name in ("ADD_SYM", "WF_MEASURE")
        msg = _deferred_error(name)
        @test msg !== nothing && occursin("load!", msg)
    end
    @test_throws ArgumentError HOL.load!(:no_such_stage)
end

@test HOL.load!(:arith) === nothing

@testset "load! stops after its target" begin
    @test Port.binding("ADD_SYM") isa Theorem
    @test _deferred_error("WF_MEASURE") !== nothing
end

const _ADD_SYM = Port.binding("ADD_SYM")
const _AXIOMS = Port.axioms()
@test HOL.load!(:arith) === nothing

@testset "repeated load! does nothing" begin
    @test Port.binding("ADD_SYM") === _ADD_SYM
    @test Port.axioms() === _AXIOMS
end

@test HOL.load!(:wf) === nothing

@testset "a segment stem extends the loaded prefix" begin
    @test Port.binding("WF_MEASURE") isa Theorem
    @test Port.binding("ADD_SYM") === _ADD_SYM
end
