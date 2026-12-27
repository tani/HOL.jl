# A finite code for every primitive derivation over a fixed theory. Decode
# one tree at a time, so dead ends never occupy a frontier or block siblings.
# Nothing here reads the named theorem database.
struct Vocabulary
    operators::Vector{Tuple{String, Int}}
    constants::Vector{String}
    subterms::Vector{Term}
    seeds::Vector{Theorem}
end

function vocabulary(goals, context, lemmas, use_definitions)
    subterms = Term[]
    function visit(t)
        push!(subterms, t)
        if t isa Application
            visit(t.fn)
            visit(t.arg)
        elseif t isa Abstraction
            visit(t.binder)
            visit(t.body)
        end
        return nothing
    end
    foreach(visit, goals)
    seeds = [context; Theorem[h for h in lemmas if h isa Theorem]; axioms()]
    if use_definitions
        append!(seeds, Port._TYPE_DEFINITION_RULES)
        append!(seeds, definitions())
    end
    return Vocabulary(
        Port.pvector(Port.types()), String[p[1] for p in Port.pvector(Port.constants())],
        unique!(subterms), seeds
    )
end

# Inverse Cantor pairing. Each component is at most n. Tags and list
# constructors consume a positive part of the code before recursion.
function unpair(n::BigInt)
    d = (isqrt(8n + 1) - 1) ÷ 2
    y = n - (d * (d + 1)) ÷ 2
    return d - y, y
end

function decode_name(n)
    bytes = UInt8[]
    while n > 0
        n, b = divrem(n - 1, 256)
        push!(bytes, UInt8(b))
    end
    return String(bytes)
end

function decode_type(v, code)::HolType
    n, tag = divrem(code, 3)
    tag == 0 && return Port.bool_ty
    tag == 1 && return TypeVariable(decode_name(n))
    n, k = divrem(n, length(v.operators))
    name, arity = v.operators[Int(k) + 1]
    args = HolType[]
    for _ in 1:arity
        x, n = unpair(n)
        push!(args, decode_type(v, x))
    end
    return TypeApplication(name, args)
end

function decode_term(v, code)::Term
    n, tag = divrem(code, 5)
    # The shortcut for input terms is additional to the full grammar.
    tag == 0 && return v.subterms[Int(mod(n, length(v.subterms))) + 1]
    a, b = unpair(n)
    tag == 1 && return Variable(decode_name(a), decode_type(v, b))
    if tag == 2
        name = v.constants[Int(mod(a, length(v.constants))) + 1]
        return Constant(name, decode_type(v, b))
    end
    f, x = decode_term(v, a), decode_term(v, b)
    return tag == 3 ? Application(f, x) : Abstraction(f, x)
end

# Encode simultaneous substitutions, including swaps and capture avoidance.
function decode_pairs(decode, v, n)
    pairs = Pair[]
    while n > 0
        head, n = unpair(n - 1)
        a, b = unpair(head)
        push!(pairs, decode(v, a) => decode(v, b))
    end
    return pairs
end

function decode_proof(v, code)::Theorem
    n, tag = divrem(code, 11)
    tag == 0 && return v.seeds[Int(mod(n, length(v.seeds))) + 1]
    tag == 1 && return refl(decode_term(v, n))
    tag == 2 && return assume(decode_term(v, n))
    tag == 3 && return beta(decode_term(v, n))
    a, b = unpair(n)
    h = decode_proof(v, a)
    if tag == 4
        x = decode_term(v, b)
        x isa Variable || throw(HolError("ABS: expected variable"))
        return abstract_rule(x, h)
    elseif tag == 5
        return instantiate_types(h, decode_pairs(decode_type, v, b))
    elseif tag == 6
        return substitute(h, decode_pairs(decode_term, v, b))
    end
    g = decode_proof(v, b)
    tag == 7 && return trans(h, g)
    tag == 8 && return congruence(h, g)
    tag == 9 && return eq_mp(h, g)
    return deduct_antisym(h, g)
end

mutable struct Enumeration
    vocab::Vocabulary
    next::BigInt
    pending::Vector{Term}
    allowed::Vector{Term}
    result::Union{Nothing, Theorem}
end

function Enumeration(target, context, lemmas, use_definitions)
    goals = [target; Term[p for p in lemmas if p isa Term]]
    allowed = Term[p for h in context for p in hypotheses(h)]
    return Enumeration(
        vocabulary(goals, context, lemmas, use_definitions),
        big(0), goals, allowed, nothing
    )
end

# Retain hits across slices. A proof of a claim can always be inlined into
# a proof of the target. Neither ordering nor cyclic input creates any seeds.
function advance!(e::Enumeration, count, trace)
    isnothing(trace) || println(trace, "enumerate ", e.next, " + ", count)
    for _ in 1:count
        code = e.next
        e.next += 1
        h = try
            decode_proof(e.vocab, code)
        catch err
            err isa HolError || rethrow()
            continue
        end
        # Internal ASSUMEs may be discharged by a later inference.
        # Check scope only at the root of the complete candidate.
        all(p -> any(q -> alpha_equivalent(p, q), e.allowed), hypotheses(h)) || continue
        t = conclusion(h)
        if isnothing(e.result) && alpha_equivalent(t, first(e.pending))
            e.result = h
        end
        filter!(p -> !alpha_equivalent(t, p), e.pending)
        if isempty(e.pending)
            isnothing(trace) || println(trace, "proved by enumeration ", code)
            return e.result::Theorem
        end
    end
    return nothing
end
