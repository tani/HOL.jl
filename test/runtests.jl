using Test
using HOL
const Port = HOL.Port

include("tape.jl")
include("lazy.jl")
HOL.load!(:all)
@test isempty(Port._pending_names)

include("generated.jl")
include("kernel.jl")
include("proofs.jl")
include("native.jl")
include("julia.jl")
include("precompile.jl")
