# Load the translated theory stack. `generated/load.jl` declares the `Slow`
# module, the source segments in execution order and a flat binding table; the
# segments replay their recorded state (library.jl). The standalone Port (used
# by parity) loads every segment; the package defers those after `recursion`.
const _GENERATED = normpath(joinpath(@__DIR__, "..", "generated"))
const _stages = Symbol[]
const _files = String[]
const _through = Ref(0)
const _BINDINGS = Dict{String,Any}()
# Table rows whose value is not loaded yet: name => (in Slow, expression, alias).
const _pending_names = Dict{String,Tuple{Bool,String,Bool}}()
const _load_lock = ReentrantLock()
const _load_failed = Ref(false)

function binding(name::AbstractString)
    haskey(_pending_names, name) && throw(ArgumentError(
        "$name is not loaded; call HOL.load! with its theory or HOL.load!(:all) first"))
    return _BINDINGS[name]
end

# Publish every pending row whose value now exists, with its `Port` alias unless
# that would shadow an existing name. Call at the latest world age.
function _publish!()
    filter!(_pending_names) do (name, (in_slow, expr, alias))
        owner = in_slow ? Slow : @__MODULE__
        if Base.isidentifier(expr)
            sym = Symbol(expr)
            isdefined(owner, sym) || return true
            value = getfield(owner, sym)
        else
            value = Core.eval(owner, Meta.parse(expr))
        end
        _BINDINGS[name] = value
        if alias
            sym = Symbol(name)
            isdefined(@__MODULE__, sym) || isdefined(Base, sym) || isdefined(Core, sym) ||
                Core.declare_const(@__MODULE__, sym, value)
        end
        return false
    end
    return nothing
end

function _finish_batch!()
    empty!(_arrows)
    _through[] == length(_files) && (_library[] = nothing)
    return nothing
end

# Load the segments after `_through[]` up to `last`, then the optional plain
# source file, and publish what they define.
function _replay(last, epilogue=nothing)
    timed = get(ENV, "HOLLIGHT_TIMED_LOAD", "") == "1"
    for i in (_through[] + 1):last
        t0 = time()
        _load_segment!(Slow, _files[i])
        timed && println(stderr, "TIMED ", _files[i], " ", time() - t0)
    end
    epilogue === nothing || Base.include(Slow, joinpath(_GENERATED, epilogue))
    Base.invokelatest(_publish!)
    _through[] = last
    _finish_batch!()
end

# Replay recurses deeply, so it runs on a task with a large stack.
_replay_task(args...) = schedule(Task(() -> _replay(args...), 256 * 1024 * 1024))

# Called once, after `generated/load.jl`. The last segment is the epilogue: it
# only defines `check_axioms`, whose last dependency is in `nums`, so it is not a
# stage and is always loaded.
function _load_stack!()
    files = split(_SEGMENTS, '\n')
    epilogue = String(pop!(files))
    for file in files
        Base.include_dependency(joinpath(_GENERATED, file))
        Base.include_dependency(_library_path(file))
        push!(_files, file)
        push!(_stages, Symbol(split(splitext(file)[1], '_'; limit=2)[2]))
    end
    recursion = findfirst(==(:recursion), _stages)
    isnothing(recursion) && error("generated loader lacks the recursion stage")
    for row in eachsplit(_BINDING_TABLE, '\n')
        name, owner, alias, expr = eachsplit(row, '\t')
        _pending_names[name] = (owner == "S", expr, alias == "+")
    end
    wait(_replay_task(parentmodule(@__MODULE__) === Main ? length(_files) : recursion,
                      epilogue))
end

function load!(stage::Symbol)
    last = stage === :all ? length(_files) : findfirst(==(stage), _stages)
    isnothing(last) && throw(ArgumentError("unknown HOL theory: $stage"))
    lock(_load_lock) do
        _load_failed[] && error("HOL theory replay failed earlier; restart Julia")
        last <= _through[] && return nothing
        _reject_precompile_extension!("load!")
        task = _replay_task(last)
        try
            wait(task)
        catch e
            # Upstream declarations are irreversible. Never replay a partial file.
            _load_failed[] = true
            e isa TaskFailedException && throw(task.exception)
            rethrow()
        end
        return nothing
    end
end
