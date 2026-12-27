# =============================================================================
# Replay of recorded proof tapes. A tape is a sequence of chunks (Int32 byte
# length followed by instructions); every instruction applies one checked kernel
# constructor, rule or theory extension. The input is untrusted: replay holds no
# way to build a type, term or theorem other than the kernel's own.
#
# All integers are signed little-endian Int32, strings are a byte length followed
# by the bytes, and IDs are 1-based positions in the append-only tables below.
# =============================================================================

struct ProofTape
    proofs::Vector{Theorem}
    terms::Vector{Term}
    types::Vector{HolType}
end
ProofTape() = ProofTape(Theorem[], Term[], HolType[])

_tape_corrupt(what::String) = throw(ArgumentError("corrupt proof tape: " * what))

@inline _tape_int(buf::IOBuffer) = Int(ltoh(read(buf, Int32)))

# A count of items of at least `itemsize` bytes each, bounded by the remaining
# input so that a corrupt count cannot trigger a huge allocation.
@inline function _tape_count(buf::IOBuffer, itemsize::Int)
    n = _tape_int(buf)
    0 <= n <= bytesavailable(buf) ÷ itemsize || _tape_corrupt("invalid count")
    return n
end

@inline _tape_string(buf::IOBuffer) = String(read(buf, _tape_count(buf, 1)))

@inline function _tape_ref(table::Vector, buf::IOBuffer)
    id = _tape_int(buf)
    1 <= id <= length(table) || _tape_corrupt("invalid ID")
    return @inbounds table[id]
end

# Ordered `(replacement, target)` substitution list.
function _tape_theta(table::Vector, buf::IOBuffer)
    n = _tape_count(buf, 8)
    theta = Vector{Any}(undef, n)
    for i in 1:n
        theta[i] = (_tape_ref(table, buf), _tape_ref(table, buf))
    end
    return plist(theta)
end

function _tape_step!(t::ProofTape, buf::IOBuffer)
    proofs, terms, types = t.proofs, t.terms, t.types
    tag = read(buf, UInt8)
    if tag == 1
        push!(types, TypeVariable(_tape_string(buf)))
    elseif tag == 2
        name = _tape_string(buf)
        n = _tape_count(buf, 4)
        args = Tuple(HolType[_tape_ref(types, buf) for _ in 1:n])
        push!(types, mk_type(name, args))
    elseif tag == 3
        name = _tape_string(buf)
        push!(terms, Variable(name, _tape_ref(types, buf)))
    elseif tag == 4
        name = _tape_string(buf)
        push!(terms, Constant(name, _tape_ref(types, buf)))
    elseif tag == 5
        push!(terms, mk_comb((_tape_ref(terms, buf), _tape_ref(terms, buf))))
    elseif tag == 6
        push!(terms, mk_abs((_tape_ref(terms, buf), _tape_ref(terms, buf))))
    elseif tag == 7
        push!(proofs, REFL(_tape_ref(terms, buf)))
    elseif tag == 8
        push!(proofs, TRANS(_tape_ref(proofs, buf), _tape_ref(proofs, buf)))
    elseif tag == 9
        push!(proofs, MK_COMB((_tape_ref(proofs, buf), _tape_ref(proofs, buf))))
    elseif tag == 10
        push!(proofs, ABS(_tape_ref(terms, buf), _tape_ref(proofs, buf)))
    elseif tag == 11
        push!(proofs, BETA(_tape_ref(terms, buf)))
    elseif tag == 12
        push!(proofs, ASSUME(_tape_ref(terms, buf)))
    elseif tag == 13
        push!(proofs, EQ_MP(_tape_ref(proofs, buf), _tape_ref(proofs, buf)))
    elseif tag == 14
        push!(proofs, DEDUCT_ANTISYM_RULE(_tape_ref(proofs, buf),
                                          _tape_ref(proofs, buf)))
    elseif tag == 15
        th = _tape_ref(proofs, buf)
        push!(proofs, INST_TYPE(_tape_theta(types, buf), th))
    elseif tag == 16
        th = _tape_ref(proofs, buf)
        push!(proofs, INST(_tape_theta(terms, buf), th))
    elseif tag == 17
        push!(proofs, new_axiom(_tape_ref(terms, buf)))
    elseif tag == 18
        push!(proofs, new_basic_definition(_tape_ref(terms, buf)))
    elseif tag == 19
        tyname = _tape_string(buf)
        absname = _tape_string(buf)
        repname = _tape_string(buf)
        th1, th2 = new_basic_type_definition(tyname, absname, repname,
                                             _tape_ref(proofs, buf))
        push!(proofs, th1, th2)
    elseif tag == 20
        name = _tape_string(buf)
        arity = _tape_int(buf)
        arity >= 0 || _tape_corrupt("negative type arity")
        new_type(name, arity)
    elseif tag == 21
        name = _tape_string(buf)
        new_constant(name, _tape_ref(types, buf))
    else
        _tape_corrupt("unknown instruction tag")
    end
    return nothing
end

# Consume one chunk from `buf`. Instructions preceding a rejected one stay
# applied, as the theory is monotonic.
function read_proofs!(t::ProofTape, buf::IOBuffer)
    len = _tape_int(buf)
    len >= 0 || _tape_corrupt("negative chunk length")
    len <= bytesavailable(buf) || throw(EOFError())
    stop = position(buf) + len
    while position(buf) < stop
        _tape_step!(t, buf)
    end
    position(buf) == stop || _tape_corrupt("truncated proof instruction")
    return t
end
