# The package and standalone Port replay the same complete theory stack.
const _GENERATED = normpath(joinpath(@__DIR__, "..", "generated"))
const _BINDINGS = Dict{String,Any}()

binding(name::AbstractString) = _BINDINGS[name]

# All translated definitions are visible in the latest world after replay.
function _publish!()
    for row in eachsplit(_BINDING_TABLE, '\n')
        name, owner, alias, expr = eachsplit(row, '\t')
        scope = owner == "S" ? Slow : @__MODULE__
        value = Base.isidentifier(expr) ? getfield(scope, Symbol(expr)) :
                Core.eval(scope, Meta.parse(expr))
        _BINDINGS[name] = value
        if alias == "+"
            sym = Symbol(name)
            isdefined(@__MODULE__, sym) || isdefined(Base, sym) || isdefined(Core, sym) ||
                _bind_const!(@__MODULE__, sym, value)
        end
    end
    return nothing
end

function _replay(files, epilogue)
    state = LibraryState()
    timed = get(ENV, "HOLLIGHT_TIMED_LOAD", "") == "1"
    for file in files
        t0 = time()
        _load_segment!(state, Slow, file)
        timed && println(stderr, "TIMED ", file, " ", time() - t0)
    end
    Base.include(Slow, joinpath(_GENERATED, epilogue))
    Base.invokelatest(_publish!)
end

function _load_stack!()
    files = split(_SEGMENTS, '\n')
    # The epilogue defines check_axioms and has no proof record.
    epilogue = pop!(files)
    for file in files
        Base.include_dependency(joinpath(_GENERATED, file))
        Base.include_dependency(_library_path(file))
    end
    # Replay recurses deeply, so it runs on a task with a large stack.
    wait(schedule(Task(() -> _replay(files, epilogue), 256 * 1024 * 1024)))
end
