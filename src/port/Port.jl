module Port

include("runtime.jl")
include("stdlib.jl")
include("bignum.jl")
include("format.jl")
include("kernel.jl")
include("glue.jl")
include("stdmap.jl")
include("exports.jl")
let mod = @__MODULE__
    load_path = normpath(joinpath(@__DIR__, "..", "generated", "load.jl"))
    task = Task(() -> Base.include(mod, load_path), 256 * 1024 * 1024)
    schedule(task)
    wait(task)
end

# Julia's package-image writer collects specializations for every method called
# while the module loads, even in a `compile=min` module. The generated `Slow`
# module has thousands of one-shot functions; clearing their cached
# specializations before image serialization keeps precompilation bounded.
# Their definitions and source remain in the image and specialize lazily later.
if ccall(:jl_generating_output, Cint, ()) != 0
    let slow = getfield(@__MODULE__, :Slow)
        Base.visit(Core.methodtable) do m
            if m isa Core.Method && m.module === slow
                try
                    s = m.specializations
                    if s isa Core.SimpleVector
                        n = length(s)
                        n == 0 || setfield!(m, :specializations,
                            Core.svec(ntuple(_ -> nothing, n)...))
                    elseif s isa Core.MethodInstance
                        setfield!(m, :specializations, Core.svec(nothing))
                    end
                    isdefined(m, :speckeyset) && m.speckeyset !== nothing &&
                        fill!(m.speckeyset, 0x00)
                catch
                end
            end
            return nothing
        end
    end
end

# Generated code is loaded under `compile=min` so loading the proof stack does not
# spend time compiling thousands of one-shot functions. At runtime, enable normal
# lazy compilation for the generated module: called functions then compile on
# demand instead of remaining interpreted (which makes large term parsing and
# printing orders of magnitude slower).
function _enable_generated_compilation!()
    isdefined(@__MODULE__, :Slow) || return nothing
    ccall(:jl_set_module_compile, Cvoid, (Any, Cint), getfield(@__MODULE__, :Slow), 1)
    return nothing
end

if ccall(:jl_generating_output, Cint, ()) == 0
    _enable_generated_compilation!()
end

# Generated unit-taking entry point plus the zero-argument kernel-facing form.
check_axioms() = binding("check_axioms")(nothing)

# Not run while HOLLight builds its own image, so generated output at this point
# means that a dependent package is being precompiled.
function __init__()
    _ml_throw_reset!()
    _PRECOMPILING_DEPENDENT[] = ccall(:jl_generating_output, Cint, ()) != 0
    _enable_generated_compilation!()
    return nothing
end

end
