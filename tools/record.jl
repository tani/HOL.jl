# julia --startup-file=no -O0 --project=. tools/record.jl OUTPUT_DIRECTORY
# Run in a fresh process. This is the slow, authoritative execution of the
# generated Julia scripts, not a second theorem prover. Record the successful
# primitive calls, then keep only the derivations reachable from library state.
module Port
const source = joinpath(@__DIR__, "..", "src")
for file in ("runtime", "stdlib", "bignum", "format", "kernel", "glue", "stdmap", "exports")
    include(joinpath(source, "port", file * ".jl"))
end

include(joinpath(source, "port", "serialization.jl"))

module Trace
import ..Port
const P = Port
mutable struct Step
    op::Int
    a
    b
    id::Int
end
const derivations = IdDict{P.Theorem,Step}()
const attempts = Ref(0)
function record(th, op, a, b=nothing)
    attempts[] += 1
    if !haskey(derivations, th)
        derivations[th] = Step(op, a, b, 0)
    end
    th
end
REFL(t) = record(P.REFL(t), 7, t)
TRANS(a,b) = record(P.TRANS(a,b), 8, a,b)
MK_COMB(p) = record(P.MK_COMB(p), 9, p[1],p[2])
ABS(a,b) = record(P.ABS(a,b), 10, a,b)
BETA(t) = record(P.BETA(t), 11, t)
ASSUME(t) = record(P.ASSUME(t), 12, t)
EQ_MP(a,b) = record(P.EQ_MP(a,b), 13, a,b)
DEDUCT_ANTISYM_RULE(a,b) = record(P.DEDUCT_ANTISYM_RULE(a,b), 14, a,b)
INST_TYPE(s,t) = record(P.INST_TYPE(s,t), 15, t,s)
INST(s,t) = record(P.INST(s,t), 16, t,s)
for f in (:TRANS, :ABS, :EQ_MP, :DEDUCT_ANTISYM_RULE, :INST_TYPE, :INST)
    @eval $f(a) = P._Bound2($f, a)
end

# Number nodes in dependency order. Structural sharing keeps the certificate
# independent of Julia object addresses and the order of dictionary iteration.
const buf = IOBuffer()
put(n::Integer) = write(buf, htol(Int32(n)))
function put(s::String)
    put(ncodeunits(s))
    write(buf, s)
end
function emit(op, args...)
    write(buf, UInt8(op))
    for x in args
        put(x)
    end
end
const types = Dict{P.HolType,Int}()
const terms = Dict{P.Term,Int}()
function number(x::P.HolType)::Int
    i = get(types, x, 0)
    i != 0 && return i
    if x isa P.TypeVariable
        emit(1, x.name)
    else
        ids = Int[number(y) for y in x.args]
        emit(2, x.name, length(ids))
        foreach(put, ids)
    end
    types[x] = length(types)+1
end
function number(x::P.Term)::Int
    i = get(terms, x, 0)
    i != 0 && return i
    if x isa P.Variable || x isa P.Constant
        emit(x isa P.Variable ? 3 : 4, x.name, number(x.ty))
    elseif x isa P.Application
        emit(5, number(x.fn), number(x.arg))
    else
        emit(6, number(x.binder), number(x.body))
    end
    terms[x] = length(terms)+1
end
const count = Ref(0)
function declared(th)
    derivations[th] = Step(0, nothing, nothing, count[] += 1)
    th
end
function new_axiom(tm)
    th = P.new_axiom(tm)
    emit(17, number(tm))
    declared(th)
end
function new_basic_definition(tm)
    th = P.new_basic_definition(tm)
    emit(18, number(tm))
    declared(th)
end
function new_basic_type_definition(name, names, th)
    a,b = P.new_basic_type_definition(name,names,th)
    emit(19, name, names[1], names[2], number(th))
    (declared(a), declared(b))
end
function new_type(p)
    result = P.new_type(p)
    emit(20,p...)
    result
end
function new_constant(p)
    result = P.new_constant(p)
    emit(21,p[1],number(p[2]))
    result
end
const proofs = Dict{P.Theorem,Int}()
function number(th::P.Theorem)::Int
    step = derivations[th]
    step.id > 0 && return step.id
    shared = get(proofs, th, 0)
    if shared != 0
        return step.id = shared
    end
    a = number(step.a)
    if step.op in (15,16)
        args = Int[]
        s = step.b
        while s isa P.PCons
            push!(args, number(s.head[1]), number(s.head[2]))
            s = s.tail
        end
        emit(step.op,a,length(args) ÷ 2)
        foreach(put,args)
    elseif step.b === nothing
        emit(step.op,a)
    else
        emit(step.op,a,number(step.b))
    end
    step.id = count[] += 1
    proofs[th] = step.id
end

include("record_values.jl")
end

module Slow
Base.Experimental.@compiler_options compile=min
using ..Port
import ..Port: ml_tag, ml_fields, ml_exn_name, rand, throw
import ..Trace: REFL, TRANS, MK_COMB, ABS, BETA, ASSUME, EQ_MP, DEDUCT_ANTISYM_RULE,
    INST_TYPE, INST, new_axiom, new_basic_definition, new_basic_type_definition, new_type, new_constant
end

function build(dir)
    mkpath(dir)
    generated = joinpath(source, "generated")
    checksum = Base._crc32c(read(joinpath(source,"port","stdmap.jl")))
    for file in readdir(generated)
        occursin(r"^\d+_.*\.jl$",file) || continue
        path = joinpath(generated,file)
        Base.include(Slow,path)
        endswith(file,"_hol_lib_epilogue.jl") && continue
        checksum = Base._crc32c(read(path),checksum)
        checksum = Base.invokelatest(Trace.capture,dir,file,Slow,checksum)
    end
    table = read(joinpath(generated,"load.jl"),String)
    entry = match(r"^check_axioms\tS\t[+-]\t(\w+)$"m,table)
    check = Base.invokelatest(getfield,Slow,Symbol(only(entry.captures)))
    Base.invokelatest(check,nothing)
end
end
let t = Task(() -> Port.build(only(ARGS)), 256*1024*1024)
    schedule(t)
    wait(t)
end
