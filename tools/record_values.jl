# Record the non-proof state of a segment. Function bodies remain in the
# generated Julia files; closures refer to an arrow there and its captures.
const values = IOBuffer()
const library_index = P.LibraryIndex()
const seen = IdDict{Any,Int}()
const cells = P.MLRef[]
const contents = Any[]
const closures = Dict{Tuple{String,Int},Int}()
const nobjects = Ref(0)
function item(code, args...)
    write(values, UInt8(code))
    for arg in args
        if arg isa String
            write(values, htol(Int32(ncodeunits(arg))), arg)
        elseif arg isa Vector{Int}
            write(values, htol(Int32(length(arg))))
            foreach(x -> write(values, htol(Int32(x))), arg)
        else
            write(values, htol(Int32(arg)))
        end
    end
end
function value(@nospecialize(x))::Int
    id = get(seen,x,0)
    id != 0 && return id
    T = typeof(x)
    if x isa P.Theorem
        item(1,number(x))
    elseif x isa P.Term
        item(2,number(x))
    elseif x isa P.HolType
        item(3,number(x))
    elseif x isa P.MLRef
        item(4)
        push!(cells,x)
        push!(contents,cells)
    elseif x === nothing || x === true || x === false || x isa P.PNil
        item(5,x === nothing ? 0 : x === true ? 1 : x === false ? 2 : 3)
    elseif x isa String
        item(6,x)
    elseif x isa Int
        item(7,string(x))
    elseif x isa Tuple
        item(8,Int[value(v) for v in x])
    elseif x isa P.PCons
        item(9,value(x.head),value(x.tail))
    elseif x isa Function && Base.issingletontype(T) && isdefined(parentmodule(T),nameof(x)) && getfield(parentmodule(T),nameof(x)) === x && !Base.isgensym(nameof(x))
        item(10, parentmodule(T) === P.Slow ? 1 : 0, String(nameof(x)))
    elseif x isa P.BnNum
        item(11,string(numerator(x)),string(denominator(x)))
    elseif x isa UInt8
        item(12,x)
    elseif x isa AbstractVector
        item(13, x isa Vector{UInt8} ? 1 : 0,Int[value(v) for v in x])
    elseif x isa Float64
        item(14,string(x))
    elseif x isa P.MLHashtbl
        item(20,Int[value(v) for k in sort!(collect(keys(x.buckets))) for v in x.buckets[k]])
    elseif x isa Symbol
        item(21,String(x))
    elseif x isa Core.Box
        item(22,value(x.contents))
    elseif x === P._PP_STD || x === P._PP_ERR || x === P._PP_STR
        item(10,0,x === P._PP_STD ? "_PP_STD" : x === P._PP_ERR ? "_PP_ERR" : "_PP_STR")
    elseif x isa P.MLFormatter
        # Formatting starts with an empty buffer and its implicit outer box.
        x.curr_depth == 1 && x.left_total == x.right_total == 1 ||
            error("cannot record a formatter in use")
        item(23,value(x.io))
    else
        args = Int[value(getfield(x,k)) for k in 1:fieldcount(T)]
        if x isa Function && Base.isgensym(nameof(T))
            m = first(methods(x))
            file = basename(String(m.file))
            key = (file, Int(m.line))
            if !haskey(closures,key)
                closures[key] = length(closures)+1
                item(15,file,m.line,join(fieldnames(T),','))
            end
            item(16,closures[key],args)
        else
            name = String(nameof(T))
            item(17,parentmodule(T) === P.Slow ? 1 : 0, name, args)
        end
    end
    seen[x] = nobjects[] += 1
end
function capture(dir,file,mod,checksum)
    # Only let initializers create state which needs recording. Type and
    # function definitions and projections are retained as Julia code.
    for ex in Meta.parseall(read(joinpath(P.source,"generated",file),String)).args
        Meta.isexpr(ex,:const) || continue
        name, rhs = ex.args[1].args
        Meta.isexpr(rhs,:let) || continue
        item(18,String(name),value(getfield(mod,name)))
    end
    # Mutable cells also break cycles in recursive function environments.
    for (i, ref) in enumerate(cells)
        if contents[i] !== ref.contents
            item(19,seen[ref],value(ref.contents))
            contents[i] = ref.contents
        end
    end
    proofs = take!(buf)
    state = take!(values)
    checksum = Base._crc32c(state,Base._crc32c(proofs,checksum))
    open(joinpath(dir,splitext(file)[1]*".hol"),"w") do io
        P.write_library(io,checksum,proofs,state,library_index)
    end
    println(stderr,"$file: $(attempts[]) primitive calls, $(count[]) retained proofs")
    return checksum
end
