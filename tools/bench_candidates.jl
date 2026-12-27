# julia --startup-file=no --project=. tools/bench_candidates.jl
using HOL

function attempt(t, hints, options)
    try
        th = auto(t, hints; options...)
        @assert isempty(hypotheses(th)) && alpha_equivalent(conclusion(th), t)
        return "Y"
    catch e
        e isa AutoFailure || rethrow()
        return occursin("exhausted", e.reason) ? "B" :
            occursin("intermediate lemma", e.reason) ? "L" : "-"
    end
end

facts(s) = Theorem[theorem(x) for x in split(s, ',') if x != "-"]

function main()
    mode = isempty(ARGS) ? "portfolio" : only(ARGS)
    mode in ("portfolio", "direct", "no-discovery") || error("expected portfolio, direct or no-discovery")
    options = (; strategy = mode == "direct" ? :direct : :portfolio, discovery = mode != "no-discovery")
    seen = Term[]
    counts = Dict{String, Int}()
    total, with_lemmas = zeros(Int, 4), zeros(Int, 4)
    n = 0
    println("group\ttarget\traw\tbase\tfacts\tclaims")
    for line in eachline(joinpath(@__DIR__, "auto_candidates.tsv"))
        group, name, _, background, lemmas = split(line, '\t')
        counts[group] = get(counts, group, 0) + 1
        target = theorem(name)
        t = conclusion(target)
        @assert isempty(hypotheses(target))
        @assert !any(x -> alpha_equivalent(t, x), seen)
        push!(seen, t)
        b, h = facts(background), facts(lemmas)
        for x in [b; h]
            @assert isempty(hypotheses(x)) && !alpha_equivalent(t, conclusion(x))
        end
        raw = attempt(t, Theorem[], options)
        base = isempty(b) ? raw : attempt(t, b, options)
        checked = isempty(h) ? base : attempt(t, [b; h], options)
        claims = isempty(h) ? base : attempt(t, Any[b; conclusion.(h)], options)
        println(join((group, name, raw, base, checked, claims), '\t'))
        scores = [raw, base, checked, claims] .== "Y"
        total .+= scores
        if !isempty(h)
            n += 1
            with_lemmas .+= scores
        end
        flush(stdout)
    end
    @assert length(counts) == 4 && all(==(12), values(counts)) && n == 12
    println(stderr, "Julia ", VERSION, " ", mode, " /48 ", total, " with lemmas /12 ", with_lemmas)
    return check_axioms()
end

main()
