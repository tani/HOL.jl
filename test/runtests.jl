using Test
using HOL
const Port = HOL.Port

include("lazy.jl")
HOL.load!(:all)
@test isempty(Port._pending_names)
@test isempty(Port._pending_exports)

include("generated.jl")
include("kernel.jl")
include("proofs.jl")
include("native.jl")
include("julia.jl")
include("precompile.jl")
