module Port

include("runtime.jl")
include("stdlib.jl")
include("bignum.jl")
include("format.jl")
include("kernel.jl")
include("glue.jl")
include("stdmap.jl")
include("exports.jl")
include("replay.jl")
include("serialization.jl")
include("library.jl")
include("theories.jl")
include(joinpath(_GENERATED, "load.jl"))
_load_stack!()

# Generated unit-taking entry point plus the zero-argument kernel-facing form.
check_axioms() = binding("check_axioms")(nothing)

# Not run while HOL builds its own image, so generated output at this point
# means that a dependent package is being precompiled.
function __init__()
    _ml_throw_reset!()
    _PRECOMPILING_DEPENDENT[] = Base.generating_output()
    return nothing
end

end
