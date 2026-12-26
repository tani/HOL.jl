# Julia side of the parity comparison; see tools/parity.sh and test/oracle.ml.
# The two files share the structural encoding, row names and test inputs. Only
# the standalone port is loaded, so the comparison does not depend on the
# public API layer.

include(joinpath(@__DIR__, "..", "src", "port", "Port.jl"))

length(ARGS) == 1 || error("usage: julia test/parity.jl <ocaml.tsv>")

const Row = Tuple{String,String}

fail(message...) = (println(stderr, "parity: ", message...); exit(1))

function read_snapshot(path)
    rows = Dict{Row,String}()
    for (number, line) in enumerate(eachline(path))
        fields = split(line, '\t')
        length(fields) == 3 && !any(isempty, fields) ||
            fail("malformed row at ", path, ":", number)
        key = (String(fields[1]), String(fields[2]))
        haskey(rows, key) && fail("duplicate OCaml row ", key)
        rows[key] = String(fields[3])
    end
    isempty(rows) && fail("empty OCaml snapshot ", path)
    return rows
end

# ---------------------------------------------------------------------------
# Structural syntax encoding: binder names are replaced by de Bruijn indices,
# every other name, type and constant is preserved.
# ---------------------------------------------------------------------------

const HEX = codeunits("0123456789abcdef")

encode_count(io, n) = print(io, n, ';')

function encode_string(io, s::String)
    print(io, ncodeunits(s), ':')
    for byte in codeunits(s)
        write(io, HEX[(byte >> 4) + 1], HEX[(byte & 0x0f) + 1])
    end
end

function encode_type(io, ty::Port.TypeVariable)
    write(io, 'V')
    encode_string(io, ty.name)
end
function encode_type(io, ty::Port.TypeApplication)
    write(io, 'T')
    encode_string(io, ty.name)
    encode_count(io, length(ty.args))
    foreach(arg -> encode_type(io, arg), ty.args)
end

function encode_term(io, env, tm::Port.Variable)
    position = findlast(==(tm), env)
    if position === nothing
        write(io, 'F')
        encode_string(io, tm.name)
        encode_type(io, tm.ty)
    else
        write(io, 'B')
        encode_count(io, length(env) - position)
    end
end
function encode_term(io, env, tm::Port.Constant)
    write(io, 'C')
    encode_string(io, tm.name)
    encode_type(io, tm.ty)
end
function encode_term(io, env, tm::Port.Application)
    write(io, 'A')
    encode_term(io, env, tm.fn)
    encode_term(io, env, tm.arg)
end
function encode_term(io, env, tm::Port.Abstraction)
    write(io, 'L')
    encode_type(io, tm.binder.ty)
    push!(env, tm.binder)
    encode_term(io, env, tm.body)
    pop!(env)
end

encode_term(tm) = sprint(io -> encode_term(io, Port.Variable[], tm))

function encode_thm(th::Port.Theorem)
    hyps = sort!(String[encode_term(h) for h in th.hyps])
    io = IOBuffer()
    write(io, 'S')
    encode_count(io, length(hyps))
    foreach(h -> write(io, h), hyps)
    encode_term(io, Port.Variable[], Port.concl(th))
    return String(take!(io))
end

# ---------------------------------------------------------------------------
# Snapshot of the theory before any test extends it.
# ---------------------------------------------------------------------------

function snapshot()
    rows = Dict{Row,String}()
    function add!(category, key, value)
        row = (category, String(key))
        haskey(rows, row) && fail("duplicate Julia row ", row)
        rows[row] = value
    end
    for (name, arity) in Port.pvector(Port.types())
        add!("type", name, sprint(encode_count, arity))
    end
    for (name, ty) in Port.pvector(Port.constants())
        add!("constant", name, sprint(encode_type, ty))
    end
    for (category, list) in (("definition", Port.definitions()),
                             ("axiom", Port.axioms()))
        for (i, th) in enumerate(Iterators.reverse(Port.pvector(list)))
            add!(category, string(i - 1), encode_thm(th))
        end
    end
    for (name, value) in Port._BINDINGS
        value isa Port.Theorem && add!("theorem", name, encode_thm(value))
    end
    return rows
end

# Why an OCaml theorem name is not among the Julia theorem bindings.
function describe_binding(name)
    haskey(Port._BINDINGS, name) || return "no binding"
    return string("binding of type ", typeof(Port.binding(name)))
end

function compare_snapshots(ocaml, julia)
    expected = sort!(collect(filter(key -> key[1] != "test", keys(ocaml))))
    missing_keys = filter(key -> !haskey(julia, key), expected)
    extra_keys = sort!(filter(key -> !haskey(ocaml, key), collect(keys(julia))))
    changed = filter(key -> haskey(julia, key) && julia[key] != ocaml[key], expected)
    isempty(missing_keys) && isempty(extra_keys) && isempty(changed) && return
    println(stderr, "parity: ", length(missing_keys), " missing, ",
            length(extra_keys), " extra, ", length(changed), " changed rows")
    for (label, list) in (("missing", missing_keys), ("extra", extra_keys),
                          ("changed", changed))
        isempty(list) && continue
        key = first(list)
        println(stderr, "parity: first ", label, " row ", key)
        println(stderr, "  OCaml: ", get(ocaml, key, "<absent>"))
        println(stderr, "  Julia: ", get(julia, key, "<absent>"))
        if label == "missing" && key[1] == "theorem"
            println(stderr, "  ", describe_binding(key[2]))
        end
    end
    exit(1)
end

# ---------------------------------------------------------------------------
# Matched operations. A logical failure is `Port.HolError`; anything else
# propagates and aborts the run.
# ---------------------------------------------------------------------------

const ocaml_rows = read_snapshot(ARGS[1])

Port.binding("check_axioms")(nothing)
compare_snapshots(ocaml_rows, snapshot())

const tested = Set{String}()

function expect(name, value)
    name in tested && fail("duplicate test ", name)
    push!(tested, name)
    expected = get(ocaml_rows, ("test", name), nothing)
    expected === nothing && fail("OCaml snapshot lacks test ", name)
    expected == value && return
    fail("test ", name, " differs\n  OCaml: ", expected, "\n  Julia: ", value)
end

function succeeds(run, name)
    th = try
        run()
    catch e
        e isa Port.HolError || (println(stderr, "parity: ", name, " raised"); rethrow())
        fail(name, " failed: ", e.message)
    end
    expect(name, encode_thm(th))
    return th
end

function rejects(run, name)
    th = try
        run()
    catch e
        e isa Port.HolError || (println(stderr, "parity: ", name, " raised"); rethrow())
        nothing
    end
    th === nothing || fail(name, " unexpectedly proved ", encode_thm(th))
    expect(name, "fail")
end

hol(name) = Port.binding(name)
term(s) = hol("parse_term")(s)
list(xs...) = isempty(xs) ? Port.NIL : Port.plist(collect(xs))
prove(goal, tactic) = hol("prove")((term(goal), tactic))
then(first, second) = hol("then_")(first)(second)
rewrite(ths...) = hol("REWRITE_TAC")(list(ths...))

function rewrites_to(run, name, expected)
    th = succeeds(run, name)
    Port.aconv(Port.rand(Port.concl(th)), term(expected)) ||
        fail(name, " does not have right-hand side ", expected)
end

function run_tests()
    identity_goal = "p ==> p"
    succeeds("identity.itaut") do
        hol("ITAUT")(term(identity_goal))
    end
    succeeds("identity.meson") do
        hol("MESON")(list())(term(identity_goal))
    end
    succeeds("identity.metis") do
        prove(identity_goal, hol("METIS_TAC")(list()))
    end
    succeeds("identity.leancop") do
        hol("LEANCOP")(list())(term(identity_goal))
    end
    succeeds("identity.nanocop") do
        hol("NANOCOP")(list())(term(identity_goal))
    end

    succeeds("sat.contrapositive") do
        hol("SAT_RULE")(term("(p ==> q) <=> (~q ==> ~p)"))
    end
    rejects("sat.invalid") do
        hol("SAT_RULE")(term("p ==> q"))
    end
    succeeds("smt.congruence") do
        hol("SMT")(list())(term("(f a = (a:A)) ==> (f(f a) = a)"))
    end
    rejects("smt.invalid") do
        hol("SMT")(list())(term("p ==> q"))
    end

    rewrites_to("conv.num_compute", "10") do
        hol("NUM_COMPUTE_CONV")(term("(\\x. x + (1 + 2)) (3 + 4)"))
    end
    rewrites_to("conv.length", "3") do
        hol("LENGTH_CONV")(term("LENGTH[1;2;3]"))
    end

    succeeds("real.transitive") do
        hol("REAL_ARITH")(term("x:real < y /\\ y < z ==> x < z"))
    end
    rejects("real.invalid") do
        hol("REAL_ARITH")(term("abs x < &1 ==> x < &0"))
    end

    # Benign repetition of a recursive definition (UnitTests/basic_tests.ml).
    benign() = hol("define")(term("""
        (h_benign:A list -> num) [] = 0 /\\
        h_benign (CONS _ t) = 1 + h_benign t"""))
    theory_size() = (length(Port.pvector(Port.definitions())),
                     length(Port.pvector(Port.constants())))
    first_benign = succeeds(benign, "define.benign")
    defined = theory_size()
    second_benign = succeeds(benign, "define.benign_repeat")
    defined == theory_size() && encode_thm(first_benign) == encode_thm(second_benign) ||
        fail("benign redefinition changed the theory")

    # Logical equivalents of the executable declarations of the Julia DSL.
    induction, recursion = hol("define_type")(
        "parity_tree = Parity_leaf A | Parity_node parity_tree parity_tree")
    succeeds(() -> induction, "datatype.induction")
    succeeds(() -> recursion, "datatype.recursion")

    double = succeeds("define.double") do
        hol("new_definition")(term("parity_double (n:num) = n + n"))
    end
    leaves = succeeds("define.leaves") do
        hol("new_recursive_definition")(recursion)(term("""
            parity_leaves (Parity_leaf (x:A)) = 1 /\\
            parity_leaves (Parity_node (l:(A)parity_tree) r) =
              parity_leaves l + parity_leaves r"""))
    end
    list_size = succeeds("define.list_size") do
        hol("define")(term("""
            parity_list_size ([]:(A)list) = 0 /\\
            parity_list_size (CONS x xs) = 1 + parity_list_size xs"""))
    end

    arith = hol("ARITH_TAC")
    succeeds("native.double_law") do
        prove("!n:num. parity_double n = n + n", rewrite(double))
    end
    succeeds("native.leaves_value") do
        prove("parity_leaves (Parity_node (Parity_leaf 3) (Parity_leaf 4)) = 2",
              then(rewrite(leaves), arith))
    end
    succeeds("native.list_size_value") do
        prove("parity_list_size [2;3;4] = 3", then(rewrite(list_size), arith))
    end
    succeeds("native.map_double") do
        prove("MAP parity_double [1;2;3] = [2;4;6]",
              then(rewrite(hol("MAP"), double), arith))
    end

    for (name, conversion, input) in (
            ("native.num_sub", "NUM_REDUCE_CONV", "2 - 5"),
            ("native.num_div_zero", "NUM_REDUCE_CONV", "7 DIV 0"),
            ("native.num_mod_zero", "NUM_REDUCE_CONV", "7 MOD 0"),
            ("native.int_div", "INT_REDUCE_CONV", "(-- &7:int) div (-- &3)"),
            ("native.int_rem", "INT_REDUCE_CONV", "(-- &7:int) rem (-- &3)"))
        succeeds(name) do
            hol(conversion)(term(input))
        end
    end
end

run_tests()

for (category, name) in keys(ocaml_rows)
    category == "test" && !(name in tested) && fail("Julia did not run test ", name)
end
Port.binding("check_axioms")(nothing)

let categories = Dict{String,Int}()
    for (category, _) in keys(ocaml_rows)
        categories[category] = get(categories, category, 0) + 1
    end
    println("parity: OK, ", join(("$(categories[c]) $c" for c in sort!(collect(keys(categories)))), ", "))
end
