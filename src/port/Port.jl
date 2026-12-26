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

# Generated unit-taking entry point plus the zero-argument kernel-facing form.
check_axioms() = binding("check_axioms")(nothing)

function __init__()
    _ml_throw_reset!()
    return nothing
end

end
