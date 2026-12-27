# Run with julia --startup-file=no tools/bench_load.jl.
# Each invocation gets its own package cache. Never remove a user's cache.
let root = dirname(@__DIR__)
    mktempdir() do depot
        code = """
            elapsed = @elapsed using HOL
            check_axioms()
            println("using HOL on Julia ", VERSION, " took ", round(elapsed; digits=3),
                    " s (", length(axioms()), " axioms)")
        """
        cmd = `$(Base.julia_cmd()) --startup-file=no --project=$root -e $code`
        env = addenv(cmd, "JULIA_DEPOT_PATH" => depot,
                     "JULIA_LOAD_PATH" => "@:@stdlib",
                     "JULIA_PKG_OFFLINE" => "true", "HOLLIGHT_TIMED_LOAD" => "1")
        for label in ("Cold", "Cached")
            println(stderr, label, " load")
            flush(stderr)
            run(env)
        end
    end
end
