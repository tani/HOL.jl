# julia --startup-file=no -O0 --project=. tools/record.jl OUTPUT_DIRECTORY OCAML_BYTECODE_PATH GENERATED_DIRECTORY
# Run in a fresh process. The generated Julia scripts rebuild the residual
# library state, but no Julia derivation is recorded: every serialized proof,
# term and type is requested from the instrumented upstream OCaml HOL Light and
# checked by replaying its reply through the kernel.
module Port
const source = joinpath(@__DIR__, "..", "src")
for file in ("runtime", "stdlib", "bignum", "format", "kernel", "glue", "stdmap", "exports",
             "replay", "serialization")
    include(joinpath(source, "port", file * ".jl"))
end

module Trace
import ..Port
const P = Port

# The curried forms must be serializable records, not kernel.jl closures.
for f in (:TRANS, :ABS, :EQ_MP, :DEDUCT_ANTISYM_RULE, :INST_TYPE, :INST)
    @eval $f(a, b) = P.$f(a, b)
    @eval $f(a) = P._Bound2($f, a)
end

const upstream = Ref{Base.Process}()
const tape = P.ProofTape()
# Instructions replayed since the last stage was written.
const buf = IOBuffer()
const types = Dict{P.HolType,Int}()
const terms = Dict{P.Term,Int}()
const proofs = Dict{P.Theorem,Int}()

put(io, n::Integer) = write(io, htol(Int32(n)))
put(io, s::AbstractString) = (put(io, ncodeunits(s)); write(io, s))
function put(io, x::P.HolType)
    if x isa P.TypeVariable
        write(io, 0x01)
        put(io, x.name)
    else
        write(io, 0x02)
        put(io, x.name)
        put(io, length(x.args))
        foreach(y -> put(io, y), x.args)
    end
end
function put(io, x::P.Term)
    if x isa P.Variable || x isa P.Constant
        write(io, x isa P.Variable ? 0x03 : 0x04)
        put(io, x.name)
        put(io, x.ty)
    elseif x isa P.Application
        write(io, 0x05)
        put(io, x.fn)
        put(io, x.arg)
    else
        write(io, 0x06)
        put(io, x.binder)
        put(io, x.body)
    end
end
function put_sequent(io, hyps, concl)
    put(io, length(hyps))
    foreach(h -> put(io, h), hyps)
    put(io, concl)
end
function message(op, args...)
    io = IOBuffer()
    write(io, UInt8(op))
    foreach(x -> put(io, x), args)
    return io
end

# Send one request and replay the reply. A declaration instruction is accepted
# only in reply to its request: `declaration(tag, io)` checks its operands and
# publishes the theorems the Julia kernel has already produced. Any failure is
# deliberately not an MLException, which translated handlers could swallow.
const fresh = Ref{P.MLRef}()
const invented = Ref{P.MLRef}()
function request(io::IOBuffer, declaration=nothing; counters=false)
    proc = upstream[]
    write(proc, take!(io))
    flush(proc)
    try
        id = Int(ltoh(read(proc, Int32)))
        size = Int(ltoh(read(proc, Int32)))
        bytes = read(proc, size)
        length(bytes) == size || throw(EOFError())
        reply = IOBuffer(bytes)
        if counters
            fresh[].contents = P._tape_int(reply)
            invented[].contents = P._tape_int(reply)
        end
        start = position(reply) + 1
        pending = declaration !== nothing
        while !eof(reply)
            if 17 <= Base.peek(reply) <= 21
                pending || error("unrequested declaration")
                declaration(read(reply, UInt8), reply)
                pending = false
            else
                P._tape_step!(tape, reply)
            end
        end
        pending && error("missing declaration")
        write(buf, @view bytes[start:end])
        return id
    catch e
        status = process_exited(proc) ? " (exit status $(proc.exitcode))" : ""
        error("upstream recorder request failed$status: ", sprint(showerror, e))
    end
end

function checked(table, id, x)
    checkbounds(Bool, table, id) && table[id] == x ||
        error("upstream recorder returned a different object for ", repr(x))
    return id
end
number(x::P.HolType)::Int = get!(() -> checked(tape.types, request(message(3, x)), x), types, x)
number(x::P.Term)::Int = get!(() -> checked(tape.terms, request(message(2, x)), x), terms, x)
function number(th::P.Theorem)::Int
    get!(proofs, th) do
        io = message(1)
        put_sequent(io, th.hyps, th.concl)
        checked(tape.proofs, request(io), th)
    end
end

# Replaces the translated `prove`: the tactic is not run in Julia.
function prove(goal::P.Term)
    io = message(4, fresh[].contents, invented[].contents, goal)
    id = request(io; counters=true)
    checkbounds(Bool, tape.proofs, id) || error("upstream recorder returned an invalid proof ID")
    th = tape.proofs[id]
    isempty(th.hyps) && th.concl == goal ||
        error("upstream recorder proved a different sequent than ", repr(goal))
    proofs[th] = id
    return th
end

# The Julia kernel declares first, so a rejected declaration fails as usual and
# never reaches upstream.
expect(ok) = ok || error("upstream recorder declared something else")
string_operand(io) = P._tape_string(io)
ref_operand(table, io) = P._tape_ref(table, io)
function declare_theorem(op, tm, th)
    id = request(message(op, tm), (tag, io) -> begin
        expect(tag == op && ref_operand(tape.terms, io) == tm)
        push!(tape.proofs, th)
    end)
    proofs[th] = checked(tape.proofs, id, th)
    return th
end
new_axiom(tm) = declare_theorem(17, tm, P.new_axiom(tm))
new_basic_definition(tm) = declare_theorem(18, tm, P.new_basic_definition(tm))
function new_basic_type_definition(name, names, th)
    a, b = P.new_basic_type_definition(name, names, th)
    io = message(19, name, names[1], names[2])
    put_sequent(io, th.hyps, th.concl)
    id = request(io, (tag, reply) -> begin
        expect(tag == 19 && string_operand(reply) == name &&
               string_operand(reply) == names[1] && string_operand(reply) == names[2] &&
               ref_operand(tape.proofs, reply) == th)
        push!(tape.proofs, a, b)
    end)
    proofs[a] = checked(tape.proofs, id, a)
    proofs[b] = checked(tape.proofs, id + 1, b)
    return (a, b)
end
function new_type(p)
    result = P.new_type(p)
    name, arity = p
    request(message(20, name, arity), (tag, io) ->
        expect(tag == 20 && string_operand(io) == name && P._tape_int(io) == arity))
    return result
end
function new_constant(p)
    result = P.new_constant(p)
    name, ty = p
    request(message(21, name, ty), (tag, io) ->
        expect(tag == 21 && string_operand(io) == name && ref_operand(tape.types, io) == ty))
    return result
end

# Run `f` against a live upstream process, then require a clean shutdown.
function with_upstream(f, bytecode)
    proc = upstream[] = open(Cmd([abspath(bytecode)]), "r+")
    try
        f()
        write(proc, 0x00)
        close(proc.in)
        eof(proc) || error("upstream recorder wrote unrequested output")
        wait(proc)
        success(proc) || error("upstream recorder failed (exit status $(proc.exitcode))")
    finally
        process_running(proc) && kill(proc)
    end
end

include("record_values.jl")
end

module Slow
Base.Experimental.@compiler_options compile=min
using ..Port
import ..Port: ml_tag, ml_fields, ml_exn_name, rand, throw
import ..Trace: TRANS, ABS, EQ_MP, DEDUCT_ANTISYM_RULE, INST_TYPE, INST,
    new_axiom, new_basic_definition, new_basic_type_definition, new_type, new_constant
end

function build(dir, generated)
    mkpath(dir)
    table = read(joinpath(generated,"load.jl"),String)
    symbol(name) = Symbol(only(match(Regex("^$name\tS\t[+-]\t(\\w+)\$", "m"), table).captures))
    prove = symbol("prove")
    replaced = Ref(0)
    # Keep the original MLRef in captured closures and in the serialized state.
    function counters!(ex)
        ex isa Expr || return
        if ex.head === :(=) && ex.args[1] isa Symbol
            name = String(ex.args[1])
            counter = endswith(name, "_tyv_num") ? Trace.invented :
                      endswith(name, "_gcounter") ? Trace.fresh : nothing
            if counter !== nothing
                rhs = ex.args[2]
                ex.args[2] = :($counter[] = $rhs)
            end
        end
        foreach(counters!, ex.args)
    end
    function override(ex)
        Meta.isexpr(ex,:function) && Meta.isexpr(ex.args[1],:call) &&
            ex.args[1].args[1] === prove || return ex
        replaced[] += 1
        goal = ex.args[1].args[2].args[1]
        return Expr(:function, ex.args[1], :($(Trace.prove)(getfield($goal, 1))))
    end
    checksum = Base._crc32c(read(joinpath(source,"port","stdmap.jl")))
    for file in readdir(generated)
        occursin(r"^\d+_.*\.jl$",file) || continue
        path = joinpath(generated,file)
        if occursin(r"_(basics|preterm)\.jl$", file)
            Base.include(ex -> (counters!(ex); ex), Slow, path)
        else
            Base.include(override, Slow, path)
        end
        endswith(file,"_hol_lib_epilogue.jl") && continue
        checksum = Base._crc32c(read(path),checksum)
        checksum = Base.invokelatest(Trace.capture,dir,path,Slow,checksum)
    end
    replaced[] == 1 || error("expected one translated definition of prove, found $(replaced[])")
    check = Base.invokelatest(getfield,Slow,symbol("check_axioms"))
    Base.invokelatest(check,nothing)
end
end
length(ARGS) == 3 ||
    error("usage: tools/record.jl OUTPUT_DIRECTORY OCAML_BYTECODE_PATH GENERATED_DIRECTORY")
let t = Task(() -> Port.Trace.with_upstream(() -> Port.build(ARGS[1], ARGS[3]), ARGS[2]), 256*1024*1024)
    schedule(t)
    wait(t)
end
