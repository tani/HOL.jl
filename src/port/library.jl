# The development recorder stores captures, not executable code or Julia
# object layouts. Rebuild callable values from the original Julia arrows.
# Most translated tactics aren't called during a session. Keep their typed
# signatures, but only lower each body on first use. One body serves every
# environment of the same source arrow.
mutable struct Arrow
    scope::Module
    source::Expr
    signature::Type
    @atomic method::Any
end

struct Captured{Args} <: Function
    code::Arrow
    fields::Vector{Any}
end

# An arrow created *inside* an on-demand method can escape to an older
# world (e.g. a parser returning another parser). Bridge that boundary too.
struct Nested{Args} <: Function
    f::Function
end

# Julia 1.12 lacks Core.declare_const. Bind the value itself, even if it
# happens to be a Symbol or Expr, just as we do when restoring globals.
@static if isdefined(Core, :declare_const)
    const _bind_const! = Core.declare_const
else
    function _bind_const!(mod::Module, name::Symbol, @nospecialize(value))
        Core.eval(mod, :(const $name = $(QuoteNode(value))))
    end
end

# While precompiling a consumer Julia closes the dependency's modules to
# eval. Read-only operations such as parsing still work: lower the method
# in a temporary module with the same globals, not in the package image.
const _contexts = IdDict{Module,Module}()
function _context(scope)
    Base.generating_output(true) || return scope
    get!(_contexts,scope) do
        # The package being compiled owns the open module in this worker.
        # A detached Module() would itself be closed to incremental eval.
        owner = Base.root_module(only(keys(Base.package_locks)))
        m = Core.eval(owner,Expr(:module,true,gensym(:Translated),Expr(:block)))
        _bind_const!(m, :Port, @__MODULE__)
        Core.eval(m, :(using .Port))
        Core.eval(m, :(import .Port: ml_tag, ml_fields, ml_exn_name, rand, throw))
        for name in names(scope; all=true)
            Base.isidentifier(name) && isdefined(scope,name) && !isdefined(m,name) &&
                _bind_const!(m, name, getfield(scope, name))
        end
        m
    end
end

const _code_lock = ReentrantLock()
function _lower(code::Arrow)
    lock(_code_lock) do
        f = @atomic code.method
        f === nothing || return f
        f = Core.eval(_context(code.scope), _bridge_arrows(code.source))
        @atomic code.method = f
        return f
    end
end

const _MAX_ARITY = 6
for n in 0:_MAX_ARITY
    ts = [Symbol(:T,i) for i in 1:n]
    xs = [Symbol(:x,i) for i in 1:n]
    args = [:($x::$T) for (x,T) in zip(xs,ts)]
    @eval function (c::Captured{Tuple{$(ts...)}})($(args...)) where {$(ts...)}
        f = @atomic c.code.method
        return Base.invokelatest(f === nothing ? _lower(c.code) : f, c.fields, $(xs...))
    end
    @eval function (c::Nested{Tuple{$(ts...)}})($(args...)) where {$(ts...)}
        return Base.invokelatest(c.f, $(xs...))
    end
end

function _signature(params)
    length(params) <= _MAX_ARITY || error("unsupported translated arity")
    types = [p isa Symbol ? :Any : p.args[2] for p in params]
    return Expr(:curly,:Tuple,types...)
end

_params(args) = Meta.isexpr(args,:tuple) ? args.args : Any[args]

function _bridge_arrows(ex)
    ex isa Expr || return ex
    body = Expr(ex.head, map(_bridge_arrows, ex.args)...)
    ex.head === :(->) || return body
    sig = _signature(_params(ex.args[1]))
    return :($Nested{$sig}($body))
end

mutable struct LibraryState
    tape::ProofTape
    objects::Vector{Any}
    factories::Vector{Arrow}
    previous::IdDict{MLRef,Any}
    index::LibraryIndex
    checksum::UInt32
end
LibraryState() = LibraryState(ProofTape(), Any[], Arrow[], IdDict{MLRef,Any}(), LibraryIndex(),
                              Base._crc32c(read(joinpath(@__DIR__, "stdmap.jl"))))
const _library = Ref{Union{LibraryState,Nothing}}(LibraryState())
const _arrows = Dict{String,Dict{Int,Expr}}()

function _index_arrows!(index, ex)
    ex isa Expr || return
    if ex.head === :(->)
        line = ex.args[2].args[1]
        line isa LineNumberNode && (index[line.line] = ex)
    end
    for arg in ex.args
        _index_arrows!(index, arg)
    end
end

function _factory(mod, file, line, fields)
    file == "stdmap.jl" || file in _files || _tape_corrupt("unknown closure source")
    index = get!(_arrows, file) do
        dir = file == "stdmap.jl" ? (@__DIR__) : _GENERATED
        idx = Dict{Int,Expr}()
        _index_arrows!(idx, Meta.parseall(read(joinpath(dir,file),String); filename=file))
        idx
    end
    lambda = index[line]
    names = Symbol.(split(fields, ','; keepempty=false))
    env = gensym(:captures)
    scope = file == "stdmap.jl" ? (@__MODULE__) : mod
    params = _params(lambda.args[1])
    sig = Core.eval(scope, _signature(params))
    bindings = [:( $v = $env[$i] ) for (i,v) in enumerate(names)]
    body = Expr(:block, bindings..., lambda.args[2].args...)
    source = Expr(:function, Expr(:tuple,env,params...), body)
    return Arrow(scope,source,sig,nothing)
end

function _arglist(objects, buf)
    Any[_tape_ref(objects,buf) for _ in 1:_tape_count(buf,4)]
end

# The term nets (nets.ml) that `define_type` extends. `_net_delta` keeps only
# the entries of `current` that are not (physically) in `old`, so that they can
# be merged back into the recorded net. Unchanged subtrees are skipped.
function _net_delta(current, old, empty)
    current === old && return empty
    r = current.f1
    o = old.f1
    vnet = r.f1 === nothing ? nothing :
        Some(_net_delta(r.f1.value, o.f1 === nothing ? empty : o.f1.value, empty))
    cnets = _net_map_delta(r.f2, o.f2, empty)
    lcnets = _net_map_delta(r.f3, o.f3, empty)
    lnets = _net_map_delta(r.f4, o.f4, empty)
    previous = pvector(o.f5)
    tips = plist(filter(x -> !any(y -> y === x, previous), pvector(r.f5)))
    return typeof(current)(typeof(r)(vnet, cnets, lcnets, lnets, tips))
end

function _net_map_delta(m, old, empty)
    (m === old || m isa StdMapEmpty) && return STD_MAP_EMPTY
    previous = _std_map_find_node(k -> (k2 -> ml_compare(k, k2)), m.k, old)
    child = _net_delta(m.v, previous === nothing ? empty : previous.v, empty)
    return StdMapNode(_net_map_delta(m.l, old, empty), m.k, child,
                      _net_map_delta(m.r, old, empty), m.h)
end

# Theory registries live in the kernel, never in the value stream. Translated
# code also has its own mutable bookkeeping (definition lists, fresh-name
# counters, etc.). Apply the stage change without undoing intervening additions.
function _update_cell!(previous, ref::MLRef, value)
    old = get(previous, ref, nothing)
    previous[ref] = value
    current = ref.contents
    if current !== old
        if old isa Int && current isa Int && value isa Int
            value += current - old
        elseif old isa PList && current isa PList && value isa PList
            additions = Any[]
            while current !== old && current isa PCons
                push!(additions,current.head)
                current = current.tail
            end
            # A persistent registry retains its old tail. MESON instead
            # resets its search tables, so those entries are not additions.
            if current === old
                for entry in Iterators.reverse(additions)
                    value = PCons(entry,value)
                end
            end
        else
            empty = get(_BINDINGS, "empty_net", nothing)
            if empty !== nothing && old isa typeof(empty) &&
                    current isa typeof(empty) && value isa typeof(empty)
                value = _BINDINGS["merge_nets"]((_net_delta(current,old,empty),value))
            end
        end
    end
    ref.contents = value
    return nothing
end

# Only the translated datatypes and runtime records occur here. In
# particular, no kernel constructor or private kernel token is a record.
const _records = (Some, _Bound2, _Bound3, _Bound3Pair, CurriedCall, PartialCall,
                  MLArray, MLBuffer, LazyVal, StdMapCurry2, StdMapCurry2A,
                  StdMapNode, StdSetNode, StdMapEmpty, StdSetEmpty)

function _record(mod,buf,objects)
    generated = _tape_int(buf) == 1
    name = _tape_string(buf)
    T = getfield(generated ? mod : (@__MODULE__),Symbol(name))
    if generated
        occursin(r"^_[RC]\d+$",name) && parentmodule(T) === mod ||
            _tape_corrupt("unknown translated record")
    else
        T in _records || _tape_corrupt("unknown runtime record")
    end
    return T(_arglist(objects,buf)...)
end

function _object!(s, mod, buf, globals)
    objects = s.objects
    tag = read(buf, UInt8)
    obj = if tag == 1
        _tape_ref(s.tape.proofs,buf)
    elseif tag == 2
        _tape_ref(s.tape.terms,buf)
    elseif tag == 3
        _tape_ref(s.tape.types,buf)
    elseif tag == 4
        MLRef(nothing)
    elseif tag == 5
        (nothing,true,false,NIL)[_tape_int(buf)+1]
    elseif tag == 6
        _tape_string(buf)
    elseif tag == 7
        parse(Int,_tape_string(buf))
    elseif tag == 8
        Tuple(_arglist(objects,buf))
    elseif tag == 9
        PCons(_tape_ref(objects,buf),_tape_ref(objects,buf))
    elseif tag == 10
        scope = _tape_int(buf) == 1 ? mod : (@__MODULE__)
        v = getfield(scope,Symbol(_tape_string(buf)))
        v isa Function || v === _PP_STD || v === _PP_ERR || v === _PP_STR ||
            _tape_corrupt("invalid global reference")
        v
    elseif tag == 11
        parse(BigInt,_tape_string(buf)) // parse(BigInt,_tape_string(buf))
    elseif tag == 12
        UInt8(_tape_int(buf))
    elseif tag == 13
        bytes = _tape_int(buf) == 1
        args = _arglist(objects,buf)
        bytes ? UInt8[args...] : args
    elseif tag == 14
        parse(Float64,_tape_string(buf))
    elseif tag == 15
        f = _factory(mod,_tape_string(buf),_tape_int(buf),_tape_string(buf))
        push!(s.factories,f)
        return
    elseif tag == 16
        code = _tape_ref(s.factories,buf)
        Captured{code.signature}(code,_arglist(objects,buf))
    elseif tag == 17
        _record(mod,buf,objects)
    elseif tag == 18
        name = Symbol(_tape_string(buf))
        globals[name] = _tape_ref(objects,buf)
        return
    elseif tag == 19
        ref = _tape_ref(objects,buf)::MLRef
        _update_cell!(s.previous,ref,_tape_ref(objects,buf))
        return
    elseif tag == 20
        items = _arglist(objects,buf)
        table = ml_hashtbl_create(length(items))
        for (key,v) in items
            ml_hashtbl_add(table,key,v)
        end
        table
    elseif tag == 21
        Symbol(_tape_string(buf))
    elseif tag == 22
        _tape_ref(objects,buf)
    elseif tag == 23
        MLFormatter(_tape_ref(objects,buf))
    else
        error("unknown library object tag $tag")
    end
    push!(objects,obj)
    return nothing
end

function _restore!(s, mod, buf, pending)
    globals = Dict{Symbol,Any}()
    while !eof(buf)
        _object!(s,mod,buf,globals)
    end
    for ex in pending.args
        name,rhs = ex.args[1].args
        if Meta.isexpr(rhs,:let)
            ex.args[1].args[2] = QuoteNode(globals[name])
        end
    end
    Core.eval(mod,pending)
end

_library_path(file) = joinpath(@__DIR__, "..", "library", splitext(file)[1]*".hol")

# A rolling checksum couples the library data to its entire translated
# prefix (IDs span stages). Check freshness before making irreversible
# declarations. It is not a substitute for checking the proofs.
function _segment!(s::LibraryState, file, source, text)
    bytes = decode_library(text,s.index)
    buf = IOBuffer(bytes)
    _tape_int(buf) == 0x314c4f48 || _tape_corrupt("bad library version")
    expected = ltoh(read(buf,UInt32))
    length(bytes) >= 12 || throw(EOFError())
    crc = Base._crc32c(@view(bytes[13:end]),Base._crc32c(source,s.checksum))
    crc == expected || error("stale library data for $file; run mise run generate")
    read_proofs!(s.tape,buf)
    s.checksum = crc
    return buf
end

function _load_segment!(mod,file)
    path = joinpath(_GENERATED,file)
    source = read(path,String)
    s = _library[]::LibraryState
    buf = _segment!(s,file,source,read(_library_path(file),String))
    ex = Meta.parseall(source;filename=path)
    index = _arrows[file] = Dict{Int,Expr}()
    _index_arrows!(index,ex)
    pending = Expr(:toplevel)
    filter!(ex.args) do node
        if Meta.isexpr(node,:const) && startswith(String(node.args[1].args[1]),"t")
            push!(pending.args,node)
            return false
        end
        true
    end
    Core.eval(mod,ex)
    Base.invokelatest(_restore!,s,mod,buf,pending)
    return nothing
end
