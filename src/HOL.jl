module HOL

include("port/Port.jl")

"""Load the upstream theory prefix through `stage` (or `:all`) at top level."""
load!(stage::Symbol) = Port.load!(stage)
include("api/proofs.jl")
include("api/native.jl")
include("api/julia.jl")

end
