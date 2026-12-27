# Adapt only the generated loader, never the translated proof scripts. The
# standalone Port (used by parity) still runs the entire upstream sequence.
const _GENERATED = normpath(joinpath(@__DIR__, "..", "generated"))
const _stages = Symbol[]
const _files = String[]
const _through = Ref(0)
const _pending_names = Dict{String,Symbol}()
const _pending_exports = Expr[]
const _load_lock = ReentrantLock()
const _load_failed = Ref(false)

# Each generated let wraps one include and its optional timing report. The
# epilogue only defines check_axioms, whose last dependency is in nums.
function _keep_segment(ex)
    Meta.isexpr(ex, :let) || return true
    call = only(x for x in ex.args[end].args if Meta.isexpr(x, :call) && x.args[1] === :include)
    file = call.args[2]::String
    stage = Symbol(split(splitext(file)[1], '_'; limit=2)[2])
    stage === :hol_lib_epilogue && return true
    push!(_stages, stage)
    push!(_files, file)
    if parentmodule(@__MODULE__) === Main || :recursion ∉ _stages || stage === :recursion
        _through[] = length(_files)
        return true
    end
    Base.include_dependency(joinpath(_GENERATED, file))
    return false
end

# load.jl publishes Slow globals, the exact-name dictionary and guarded aliases
# in that order. Postpone references to globals not yet defined in Slow.
function _available(ex)
    if Meta.isexpr(ex, :const)
        return isdefined(Slow, ex.args[1].args[1])
    end
    rhs = ex.args[2].args[end].args[1].args[2]
    return !(rhs isa Symbol) || isdefined(@__MODULE__, rhs)
end

# include's mapper may run in a world older than the Slow module it just created.
_stage_loader(ex) = Base.invokelatest(_select_loaded, ex)

function _select_loaded(ex)
    if Meta.isexpr(ex, :module)
        filter!(_keep_segment, ex.args[end].args)
        :recursion in _stages || error("generated loader lacks the recursion stage")
    elseif Meta.isexpr(ex, :const) && ex.args[1].args[1] === :_BINDINGS
        dict = ex.args[1].args[2]
        filter!(dict.args) do pair
            Meta.isexpr(pair, :call) && pair.args[1] === :(=>) || return true
            key, value = pair.args[2], pair.args[3]
            value isa Symbol && !isdefined(@__MODULE__, value) || return true
            _pending_names[key] = value
            return false
        end
    elseif Meta.isexpr(ex, :function) && ex.args[1].args[1] === :binding
        return nothing # replaced below to distinguish unknown and unloaded names
    elseif Meta.isexpr(ex, :const) || Meta.isexpr(ex, :if)
        if !_available(ex)
            push!(_pending_exports, ex)
            return nothing
        end
    end
    return ex
end

function binding(name::AbstractString)
    haskey(_pending_names, name) && throw(ArgumentError(
        "$name is not loaded; call HOL.load! with its theory or HOL.load!(:all) first"))
    return _BINDINGS[name]
end

function _publish!()
    filter!(_pending_exports) do ex
        Base.invokelatest(_available, ex) || return true
        Core.eval(@__MODULE__, ex)
        return false
    end
    filter!(_pending_names) do (name, sym)
        Base.invokelatest(isdefined, @__MODULE__, sym) || return true
        _BINDINGS[name] = Base.invokelatest(getfield, @__MODULE__, sym)
        return false
    end
end

function _replay(last)
    # Keep one-shot proof code interpreted, as in the original eager loader.
    ccall(:jl_set_module_compile, Cvoid, (Any, Cint), Slow, 3)
    try
        for i in (_through[] + 1):last
            Base.include(Slow, joinpath(_GENERATED, _files[i]))
        end
        Base.invokelatest(_publish!)
        _through[] = last
    finally
        _enable_generated_compilation!()
    end
end

function load!(stage::Symbol)
    last = stage === :all ? length(_files) : findfirst(==(stage), _stages)
    isnothing(last) && throw(ArgumentError("unknown HOL theory: $stage"))
    lock(_load_lock) do
        _load_failed[] && error("HOL theory replay failed earlier; restart Julia")
        last <= _through[] && return nothing
        _reject_precompile_extension!("load!")
        task = Task(() -> _replay(last), 256 * 1024 * 1024)
        schedule(task)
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
