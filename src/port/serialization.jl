# HOL3: one instruction per line. A reference like p7 is local to this file;
# p12.7 refers to proof 7 in stage 12. Only in-memory replay uses global IDs.
# Each opcode specifies the result table and operand kinds: y type, t term,
# p proof, o object, f factory. Uppercase denotes a counted list (pairs for
# INST and INST_TYPE). i and s are literal integers and strings.
const _proof_ops = [
    ("TYVAR",'y',"s"), ("TYPE",'y',"sY"), ("VAR",'t',"sy"), ("CONST",'t',"sy"),
    ("COMB",'t',"tt"), ("LAMBDA",'t',"tt"), ("REFL",'p',"t"), ("TRANS",'p',"pp"),
    ("MK_COMB",'p',"pp"), ("ABS",'p',"tp"), ("BETA",'p',"t"), ("ASSUME",'p',"t"),
    ("EQ_MP",'p',"pp"), ("DEDUCT_ANTISYM_RULE",'p',"pp"), ("INST_TYPE",'p',"pY"),
    ("INST",'p',"pT"), ("AXIOM",'p',"t"), ("DEFINITION",'p',"t"), ("TYPE_DEF",'p',"sssp"),
    ("NEW_TYPE",'-',"si"), ("NEW_CONSTANT",'-',"sy")]
const _value_ops = [
    ("proof",'o',"p"), ("term",'o',"t"), ("type",'o',"y"), ("ref",'o',""), ("atom",'o',"i"),
    ("string",'o',"s"), ("int",'o',"s"), ("tuple",'o',"O"), ("cons",'o',"oo"), ("global",'o',"is"),
    ("rational",'o',"ss"), ("byte",'o',"i"), ("vector",'o',"iO"), ("float",'o',"s"),
    ("arrow",'f',"sis"), ("closure",'o',"fO"), ("record",'o',"isO"), ("bind",'-',"so"),
    ("set",'-',"oo"), ("table",'o',"O"), ("symbol",'o',"s"), ("box",'o',"o"), ("formatter",'o',"o")]

struct LibraryIndex
    counts::Dict{Char,Int}
    bases::Dict{Char,Vector{Int}}
end
LibraryIndex() = LibraryIndex(Dict(k=>0 for k in "ytpof"), Dict(k=>Int[] for k in "ytpof"))

function _begin_stage!(index)
    for (k,bases) in index.bases
        push!(bases,index.counts[k])
    end
end

function _count_record!(index, op)
    name, result, _ = op
    result == '-' || (index.counts[result] += name == "TYPE_DEF" ? 2 : 1)
end

function _write_id(io, index, kind, n)
    bases = index.bases[kind]
    stage = searchsortedlast(bases,n-1)
    print(io,' ',kind)
    stage == length(bases) || print(io,stage,'.')
    print(io,n-bases[stage])
end

function _write_records(io, ops, bytes, index)
    buf = IOBuffer(bytes)
    integer() = Int(ltoh(read(buf, Int32)))
    while !eof(buf)
        op = ops[read(buf, UInt8)]
        name, _, fields = op
        _count_record!(index,op)
        write(io, name)
        for field in fields
            n = integer()
            if field == 's'
                # Percent-escape controls, non-ASCII, spaces and the escape
                # itself. Even an empty or non-UTF8 ML string is unambiguous.
                write(io, " :")
                for _ in 1:n
                    b = read(buf, UInt8)
                    0x21 <= b <= 0x7e && b != 0x25 ? write(io,b) :
                        write(io, '%', string(b; base=16, pad=2))
                end
            elseif field == 'i'
                print(io,' ',n)
            elseif isuppercase(field)
                print(io,' ',n)
                pairs = name == "INST" || name == "INST_TYPE"
                for _ in 1:(pairs ? 2n : n)
                    _write_id(io,index,lowercase(field),integer())
                end
            else
                _write_id(io,index,field,n)
            end
        end
        write(io, '\n')
    end
end

function write_library(io, checksum::UInt32, proofs, state, index=LibraryIndex())
    _begin_stage!(index)
    println(io, "HOL3 ", string(checksum; base=16, pad=8))
    _write_records(io, _proof_ops, proofs, index)
    println(io, "STATE")
    _write_records(io, _value_ops, state, index)
end

_opcodes(ops) = Dict(op[1] => UInt8(i) for (i,op) in enumerate(ops))
const _proof_codes = _opcodes(_proof_ops)
const _value_codes = _opcodes(_value_ops)
_bad_record() = throw(ArgumentError("malformed HOL3 library record"))

# Keep the hot integer path allocation-free. No Julia expressions are parsed
# from the certificate; only the translator's source supplies executable code.
function _read_operand!(out, token, index)
    isempty(token) && _bad_record()
    if first(token) == ':'
        bytes = codeunits(token)
        start = position(out)
        write(out,Int32(0))
        i = 2
        while i <= length(bytes)
            b = bytes[i]
            if b == 0x25
                i+2 <= length(bytes) || _bad_record()
                b = parse(UInt8,SubString(token,i+1,i+2);base=16)
                i += 2
            end
            write(out,b)
            i += 1
        end
        n = position(out)-start-4
        seek(out,start)
        write(out,htol(Int32(n)))
        seekend(out)
    elseif 'a' <= first(token) <= 'z'
        bases = get(index.bases,first(token),nothing)
        bases === nothing && _bad_record()
        base = last(bases)
        n = 0
        for i in 2:ncodeunits(token)
            c = codeunit(token,i)
            if c == 0x2e
                1 <= n < length(bases) || _bad_record()
                base = bases[n]
                n = 0
            else
                0x30 <= c <= 0x39 || _bad_record()
                n = 10n + (Int(c)-48)
                n <= typemax(Int32) || _bad_record()
            end
        end
        n > 0 || _bad_record()
        write(out,htol(Int32(base+n)))
    else
        write(out,htol(parse(Int32,token)))
    end
end

function decode_library(source::AbstractString, index=LibraryIndex())
    startswith(source,"HOL3 ") && endswith(source,'\n') || _bad_record()
    _begin_stage!(index)
    ncodeunits(source) >= 14 && source[14] == '\n' || _bad_record()
    checksum = parse(UInt32,SubString(source,6,13);base=16)
    out = IOBuffer(sizehint=ncodeunits(source))
    write(out,"HOL1",htol(checksum),Int32(0))
    codes = _proof_codes
    bytes = codeunits(source)
    start = 15
    opcode = true
    for i in start:length(bytes)
        c = bytes[i]
        c == 0x20 || c == 0x0a || continue
        start < i || _bad_record()
        token = SubString(source,start,i-1)
        if !opcode
            _read_operand!(out,token,index)
        elseif token == "STATE"
            codes === _proof_codes && c == 0x0a || _bad_record()
            codes = _value_codes
            n = position(out)-12
            seek(out,8)
            write(out,htol(Int32(n)))
            seekend(out)
        else
            op = get(codes,token,0x00)
            op == 0 && _bad_record()
            ops = codes === _proof_codes ? _proof_ops : _value_ops
            _count_record!(index,ops[op])
            write(out,op)
        end
        opcode = c == 0x0a
        start = i+1
    end
    codes === _value_codes || _bad_record()
    return take!(out)
end
decode_library(bytes::Vector{UInt8}, index=LibraryIndex()) = decode_library(String(copy(bytes)),index)
