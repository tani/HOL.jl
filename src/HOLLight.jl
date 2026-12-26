module HOLLight

include("port/Port.jl")
include("api/proofs.jl")
include("api/syntax.jl")
include("api/native.jl")

function __init__()
    Port._ml_throw_reset!()
    return nothing
end

end
