# Weighted union. Each non-representative carries a checked equation to its
# representative. Failed queries never construct proofs. Terms under a binder
# are opaque, so an equality in the current context cannot capture a variable.
struct Closure
    nodes::Vector{Term}
    index::Dict{Term, Int}
    root::Vector{Int}
    classes::Vector{Vector{Int}}
    proof::Vector{Union{Nothing, Theorem}}
    uses::Vector{Vector{Int}}
    pending::Vector{Int}
    signatures::Dict{Tuple{Int, Int}, Int}
end

Closure() = Closure(
    Term[], Dict{Term, Int}(), Int[], Vector{Int}[], Union{Nothing, Theorem}[],
    Vector{Int}[], Int[], Dict{Tuple{Int, Int}, Int}()
)

terms(cc::Closure) = cc.nodes

function intern!(cc::Closure, t::Term)::Int
    id = get(cc.index, t, 0)
    id != 0 && return id
    children = t isa Application ? (intern!(cc, t.fn), intern!(cc, t.arg)) : nothing
    id = length(cc.nodes) + 1
    cc.index[t] = id
    push!(cc.nodes, t)
    push!(cc.root, id)
    push!(cc.classes, [id])
    push!(cc.proof, nothing)
    push!(cc.uses, Int[])
    if !isnothing(children)
        f, x = children
        push!(cc.uses[cc.root[f]], id)
        push!(cc.uses[cc.root[x]], id)
        push!(cc.pending, id)
    elseif t isa Abstraction
        for i in 1:(id - 1)
            u = cc.nodes[i]
            if u isa Abstraction && alpha_equivalent(t, u)
                merge!(cc, trans(refl(t), refl(u)))
                break
            end
        end
    end
    return id
end

function members(cc::Closure, t::Term)
    i = get(cc.index, t, 0)
    return i == 0 ? Term[t] : cc.nodes[cc.classes[cc.root[i]]]
end

function equivalent(cc::Closure, a::Term, b::Term)::Bool
    i, j = get(cc.index, a, 0), get(cc.index, b, 0)
    return i == 0 || j == 0 ? alpha_equivalent(a, b) : cc.root[i] == cc.root[j]
end

function explain(cc::Closure, a::Term, b::Term)::Union{Theorem, Nothing}
    equivalent(cc, a, b) || return nothing
    a == b && return refl(a)
    alpha_equivalent(a, b) && return trans(refl(a), refl(b))
    p, q = cc.proof[cc.index[a]], cc.proof[cc.index[b]]
    isnothing(q) && return p
    return isnothing(p) ? sym(q) : trans(p, sym(q))
end

function Base.merge!(cc::Closure, th::Theorem)
    a, b = Port.dest_eq(conclusion(th))
    i, j = intern!(cc, a), intern!(cc, b)
    r, s = cc.root[i], cc.root[j]
    r == s && return false

    # Compose r = a, a = b, b = s, then move the smaller class.
    p, q = cc.proof[i], cc.proof[j]
    isnothing(p) || (th = trans(sym(p), th))
    isnothing(q) || (th = trans(th, q))
    if length(cc.classes[r]) > length(cc.classes[s])
        r, s = s, r
        th = sym(th)
    end
    for k in cc.classes[r]
        cc.root[k] = s
        cc.proof[k] = k == r ? th : trans(cc.proof[k]::Theorem, th)
    end
    append!(cc.classes[s], cc.classes[r])
    empty!(cc.classes[r])
    append!(cc.pending, cc.uses[r])
    append!(cc.uses[s], cc.uses[r])
    empty!(cc.uses[r])
    return true
end

function close!(cc::Closure)
    changed = false
    # A retired root is never reused. Its old signatures therefore cannot
    # match again. Only applications referencing that root need revisiting.
    while !isempty(cc.pending)
        i = pop!(cc.pending)
        t = cc.nodes[i]::Application
        key = (cc.root[cc.index[t.fn]], cc.root[cc.index[t.arg]])
        j = get!(cc.signatures, key, i)
        cc.root[i] == cc.root[j] && continue
        u = cc.nodes[j]::Application
        # Equal signatures entail both equations by construction.
        feq = explain(cc, t.fn, u.fn)::Theorem
        xeq = explain(cc, t.arg, u.arg)::Theorem
        eq = congruence(feq, xeq)
        changed |= merge!(cc, eq)
    end
    return changed
end
