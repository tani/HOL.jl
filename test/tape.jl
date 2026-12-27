using Test
using HOL

# One chunk in the tape format; each instruction is `(tag, operands...)`.
function _tape_chunk(instructions...)
    body = IOBuffer()
    for (tag, operands...) in instructions
        write(body, UInt8(tag))
        for x in operands
            if x isa Integer
                write(body, htol(Int32(x)))
            else
                write(body, htol(Int32(ncodeunits(x))), x)
            end
        end
    end
    bytes = take!(body)
    io = IOBuffer()
    write(io, htol(Int32(length(bytes))), bytes)
    return seekstart(io)
end

# The library stores instruction bytes without the chunk's length prefix.
_tape_records(instructions...) = read(_tape_chunk(instructions...))[5:end]

_tape_theory() = (Port.types(), Port.constants(), Port.axioms(), Port.definitions())

# Types 1:bool 2:bool->bool 3:bool->bool->bool 4:A
# Terms 1:x 2:y 3:(=) 4:((=) x) 5:(x = y) 6:(\x. x) 7:((\x. x) x) 8:(z:A)
function _tape_preamble()
    return Port.read_proofs!(Port.ProofTape(), _tape_chunk(
        (2, "bool", 0), (2, "fun", 2, 1, 1), (2, "fun", 2, 1, 2), (1, "A"),
        (3, "x", 1), (3, "y", 1), (4, "=", 3), (5, 3, 1), (5, 4, 2),
        (6, 1, 1), (5, 6, 1), (3, "z", 4)))
end

@testset "proof tape replays checked rules" begin
    theory = _tape_theory()
    t = _tape_preamble()
    x, y, eq, z = t.terms[1], t.terms[2], t.terms[5], t.terms[8]
    bool = Port.bool_ty

    Port.read_proofs!(t, _tape_chunk(
        (12, 5),                # 1: x = y |- x = y
        (12, 1),                # 2: x |- x
        (13, 1, 2),             # 3: EQ_MP
        (7, 1),                 # 4: |- x = x
        (8, 4, 1)))             # 5: TRANS
    # IDs stay valid across chunks.
    Port.read_proofs!(t, _tape_chunk(
        (7, 6),                 # 6
        (9, 6, 1),              # 7: MK_COMB
        (10, 2, 4),             # 8: ABS
        (11, 7),                # 9: BETA
        (14, 2, 4),             # 10: DEDUCT_ANTISYM_RULE
        (7, 8),                 # 11: |- z = z
        (15, 11, 1, 1, 4),      # 12: A := bool
        (16, 1, 1, 2, 1)))      # 13: x := y
    p = t.proofs
    @test length(p) == 13
    a = Port.ASSUME(eq)
    @test p[3] == Port.EQ_MP(a, Port.ASSUME(x))
    @test p[5] == Port.TRANS(Port.REFL(x), a)
    @test p[7] == Port.MK_COMB((Port.REFL(t.terms[6]), a))
    @test p[8] == Port.ABS(y, Port.REFL(x))
    @test p[9] == Port.BETA(t.terms[7])
    @test p[10] == Port.DEDUCT_ANTISYM_RULE(Port.ASSUME(x), Port.REFL(x))
    @test p[12] == Port.REFL(Variable("z", bool))
    @test p[13] == Port.INST(Port.plist([(y, x)]), a)
    @test type_of(z) == TypeVariable("A")
    @test theory === _tape_theory()
end

@testset "library text codec roundtrips" begin
    records = _tape_records
    function roundtrip(checksum, proofs, state)
        encode() = (io = IOBuffer(); Port.write_library(io, checksum, proofs, state); take!(io))
        text = encode()
        @test text == encode()
        @test !(0x00 in text)
        @test last(text) == UInt8('\n')
        le(x) = collect(reinterpret(UInt8, [htol(x)]))
        @test Port.decode_library(text) ==
              vcat(codeunits("HOL1"), le(checksum), le(Int32(length(proofs))), proofs, state)
        @test_throws ArgumentError Port.decode_library(text[1:end-1])
    end
    odd = "a b\tc\nd\r\ne\0f\x1b\x7f\"\\"

    roundtrip(UInt32(0), UInt8[], UInt8[])
    roundtrip(0x12345678,
        records(
            (1, ""), (1, "α→β 𝔸"), (1, odd),
            (2, "bool", 0), (2, "fun", 2, 1, 1), (3, odd, 1), (4, "=", 3),
            (5, 3, 1), (7, 1), (15, 1, 0), (15, 1, 2, 1, 4, 2, 4),
            (16, 1, 1, 2, 1), (19, "ty", "abs", "rep", 1), (20, "", 0)),
        records(
            (4,), (5, 0), (6, ""), (6, "α→β 𝔸"), (6, odd), (7, "-42"),
            (8, 0), (8, 3, 1, 2, 3), (9, 1, 2), (11, "-1", "3"),
            (13, 1, 0), (13, 0, 2, 1, 2), (15, "file.jl", 7, ""),
            (16, 1, 0), (17, 0, "Some", 1, 1), (18, odd, 1), (19, 1, 2),
            (20, 2, 1, 2)))
    roundtrip(typemax(UInt32), records((1, "A")), UInt8[])
    roundtrip(0x00000001, UInt8[], records((6, odd)))
end

@testset "library text is stable under earlier additions" begin
    checksum = 0x12345678
    # Three stages of codec input. `e` is the number of extra entries of each
    # kind (type, term, proof, object, arrow) added by the first stage, which
    # shifts every later global ID by `e`.
    function stages(e)
        extra(instructions...) = e == 1 ? instructions : ()
        first_stage = (
            _tape_records((1, "A"), (3, "x", 1), (7, 1),
                          extra((1, "B"), (3, "w", 1), (7, 1))...),
            _tape_records((6, "a"), (15, "f.jl", 1, ""),
                          extra((6, "extra"), (15, "f.jl", 2, ""))...))
        second_stage = (
            _tape_records((1, "C"), (3, "y", 2 + e), (7, 2 + e)),
            _tape_records((6, "b"), (15, "g.jl", 1, "")))
        # All references below are to entries of stages 2 and 3.
        third_stage = (
            _tape_records(
                (1, "D"), (2, "fun", 2, 2 + e, 3 + e), (3, "z", 3 + e),
                (5, 2 + e, 3 + e), (7, 2 + e), (8, 2 + e, 3 + e),
                (15, 2 + e, 1, 2 + e, 3 + e), (16, 3 + e, 1, 2 + e, 3 + e)),
            _tape_records(
                (1, 2 + e), (2, 3 + e), (3, 3 + e),     # objects 3+e:5+e
                (15, "h.jl", 1, ""),                    # arrow 3+e
                (16, 2 + e, 1, 2 + e), (16, 3 + e, 1, 3 + e),
                (8, 2, 2 + e, 3 + e), (9, 3 + e, 4 + e), (22, 2 + e),
                (18, "t", 3 + e), (19, 2 + e, 3 + e)))
        return (first_stage, second_stage, third_stage)
    end
    function texts(e)
        writer, reader = Port.LibraryIndex(), Port.LibraryIndex()
        return map(stages(e)) do (proofs, state)
            io = IOBuffer()
            Port.write_library(io, checksum, proofs, state, writer)
            text = take!(io)
            binary = Port.decode_library(text, reader)
            @test binary == vcat(codeunits("HOL1"),
                                 reinterpret(UInt8, [htol(checksum)]),
                                 reinterpret(UInt8, [htol(Int32(length(proofs)))]),
                                 proofs, state)
            text
        end
    end
    @test texts(0)[3] == texts(1)[3]
end

@testset "proof tape rejects corrupt input" begin
    theory = _tape_theory()
    t = _tape_preamble()
    Port.read_proofs!(t, _tape_chunk((12, 1), (7, 1), (7, 2)))
    sizes() = (length(t.proofs), length(t.terms), length(t.types))
    before = sizes()
    rejects(E, ins) = @test_throws E Port.read_proofs!(t, _tape_chunk(ins))

    # Refuse a source mismatch or damaged value stream before replay.
    file = "001_hol_lib_prologue.jl"
    bytes = read(Port._library_path(file))
    source = read(joinpath(Port._GENERATED, file), String)
    state = Port.LibraryState()
    @test_throws ErrorException Port._segment!(state, file, source * " ", bytes)
    # Change one hex digit of the recorded checksum (`HOL2 xxxxxxxx`).
    bytes[6] = bytes[6] == UInt8('0') ? UInt8('1') : UInt8('0')
    @test_throws ErrorException Port._segment!(state, file, source, bytes)

    # Framing.
    frame(n, body...) =
        IOBuffer(vcat(collect(reinterpret(UInt8, [htol(Int32(n))])), UInt8[body...]))
    @test_throws ArgumentError Port.read_proofs!(t, frame(-1))
    @test_throws EOFError Port.read_proofs!(t, frame(typemax(Int32), 0x07))
    @test_throws EOFError Port.read_proofs!(t, frame(1, 0x07))
    @test_throws EOFError Port.read_proofs!(t, IOBuffer(UInt8[0x01, 0x00]))
    rejects(ArgumentError, (0,))
    rejects(ArgumentError, (22,))

    # IDs in every category, including zero and negative ones.
    rejects(ArgumentError, (3, "v", 0))
    rejects(ArgumentError, (3, "v", 5))
    rejects(ArgumentError, (2, "fun", 2, 1, -1))
    rejects(ArgumentError, (5, 3, 9))
    rejects(ArgumentError, (7, 0))
    rejects(ArgumentError, (8, 1, 4))
    rejects(ArgumentError, (15, 1, 1, 1, 5))

    # Counts and string lengths.
    rejects(ArgumentError, (1, -1))
    rejects(ArgumentError, (1, 1000))
    rejects(ArgumentError, (2, "fun", -1))
    rejects(ArgumentError, (15, 1, typemax(Int32)))
    rejects(ArgumentError, (16, 1, 1))

    # Ill-formed syntax is refused by the checked constructors.
    rejects(HolError, (2, "bool", 1, 1))
    rejects(HolError, (2, "zz_tape_type", 0))
    rejects(HolError, (4, "zz_tape_const", 1))
    rejects(HolError, (4, "=", 1))
    rejects(HolError, (5, 1, 1))
    rejects(HolError, (6, 3, 1))

    # Invalid inferences.
    rejects(HolError, (8, 2, 3))
    rejects(HolError, (10, 1, 1))
    rejects(HolError, (11, 1))
    rejects(HolError, (12, 8))
    rejects(HolError, (13, 1, 1))
    rejects(HolError, (16, 2, 1, 8, 1))

    # Theory extensions refused by the kernel leave the theory untouched.
    rejects(HolError, (17, 8))
    rejects(HolError, (18, 1))
    rejects(HolError, (19, "zz_tape_ty", "zz_tape_abs", "zz_tape_rep", 1))
    rejects(HolError, (20, "bool", 0))
    rejects(ArgumentError, (20, "zz_tape_type", -1))
    rejects(HolError, (21, "=", 1))

    @test sizes() == before
    @test theory === _tape_theory()
end
