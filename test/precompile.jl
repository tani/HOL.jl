using Test
using HOL
const Port = HOL.Port

@testset "theory extensions are rejected while precompiling a dependent" begin
    types, constants, axioms = Port.types(), Port.constants(), Port.axioms()
    flag = Port._PRECOMPILING_DEPENDENT[]
    try
        Port._PRECOMPILING_DEPENDENT[] = true
        for extend in (() -> Port.new_type("zz_precompile_ty", 0),
                       () -> Port.new_constant("zz_precompile_c", parse(HolType, "bool")),
                       () -> Port.new_axiom(parse(Term, "T")))
            err = try
                extend()
                nothing
            catch e
                e
            end
            @test err isa ErrorException &&
                  occursin("__precompile__(false)", err.msg)
        end
    finally
        Port._PRECOMPILING_DEPENDENT[] = flag
    end
    # The registries are persistent lists, so identity means nothing was added.
    @test Port.types() === types
    @test Port.constants() === constants
    @test Port.axioms() === axioms
end

# Run `code` in a fresh Julia that finds packages in `pkgs`.
function _run_dependent(pkgs::String, log::String, code::String)
    cmd = `$(Base.julia_cmd()) --startup-file=no --project=@stdlib -e $code $pkgs`
    proc = open(log, "w") do io
        run(pipeline(ignorestatus(cmd); stdout=io, stderr=io))
    end
    return proc.exitcode, read(log, String)
end

@testset "dependent package precompilation" begin
    mktempdir() do tmp
        pkgs = joinpath(tmp, "packages")
        mkpath(pkgs)
        symlink(normpath(joinpath(@__DIR__, "..")), joinpath(pkgs, "HOL"))

        # A unique name, so no cached image of the dependent can exist.
        stamp = time_ns()
        name = string("DepPrecompile", getpid(), "x", stamp)
        try
            id = string(UInt128(stamp) << 64 | getpid(); base=16, pad=32)
            uuid = join((id[1:8], id[9:12], id[13:16], id[17:20], id[21:32]), '-')
            mkpath(joinpath(pkgs, name, "src"))
            write(joinpath(pkgs, name, "Project.toml"), """
                name = "$name"
                uuid = "$uuid"
                version = "0.1.0"

                [deps]
                HOL = "e1eaf0bb-3946-4d91-b6fe-4b8d779f796c"
                """)
            source = joinpath(pkgs, name, "src", "$name.jl")
            body = """
                module $name
                using HOL
                HOL.load!(:arith)
                @define dep_double(n::Nat) = n + n
                end
                """
            log = joinpath(tmp, "julia.log")

            # Lowering a translated parser while building a consumer's image
            # must not attempt to add methods to the closed HOL module.
            write(source, """
                module $name
                using HOL
                const parsed = parse(Term, "p:bool")
                end
                """)
            code, output = _run_dependent(pkgs, log, """
                pushfirst!(LOAD_PATH, ARGS[1])
                using $name, HOL
                $name.parsed == parse(Term, "p:bool") && println("PARSE_OK")
                """)
            @test code == 0
            @test occursin("PARSE_OK", output)

            write(source, body)
            code, output = _run_dependent(pkgs, log, """
                pushfirst!(LOAD_PATH, ARGS[1])
                using $name
                """)
            @test code != 0
            @test occursin("__precompile__(false)", output)

            write(source, "__precompile__(false)\n" * body)
            code, output = _run_dependent(pkgs, log, """
                pushfirst!(LOAD_PATH, ARGS[1])
                using HOL
                using $name
                definition($name.dep_double) isa Theorem && println("DEF_OK")
                HOL.Port.is_const(parse(Term, "dep_double")) && println("CONST_OK")
                """)
            @test code == 0
            @test occursin("DEF_OK", output)
            @test occursin("CONST_OK", output)
        finally
            for depot in DEPOT_PATH
                cache = joinpath(depot, "compiled",
                                 "v$(VERSION.major).$(VERSION.minor)", name)
                rm(cache; recursive=true, force=true)
            end
        end
    end
end
