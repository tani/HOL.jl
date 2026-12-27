# HOL.jl

[![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/tani/HOL.jl/blob/main/HOL.ipynb)

Open the notebook with the **Julia** CPU runtime and select **Runtime → Run all**. The first theory load can take 45 minutes or longer.

A native Julia implementation of the [HOL Light](https://github.com/jrh13/hol-light)
standard stack through `define.ml`.

The trusted kernel is handwritten in Julia (`src/port/kernel.jl`). The higher
layers—from `system.ml` through `define.ml`, including the automated provers and
standard theories—are generated from the pinned upstream source and executed as
Julia code. Loading and using the package requires only Julia and its `Printf`
standard library; OCaml is not used at runtime.

Upstream revision: `2363e2280b480f751c65f1f1975070b42eec37a2`.

## Installation

```julia
using Pkg
Pkg.add(url="https://github.com/tani/HOL.jl")
```

## Quick start

Declare typed variables in the current Julia scope. Write propositions as
expressions and use ordinary functions to build proofs.

```julia
using HOL
@variables p::Bool q::Bool r::Bool

swap = imply(p ∧ q) do h
    hp, hq = destruct(h)
    conj(hq, hp)
end
@assert isempty(hypotheses(swap))
@assert conclusion(swap) == ((p ∧ q) ⟹ (q ∧ p))

composition = imply(p ⟹ q) do f
    imply(q ⟹ r) do g
        imply(p) do x
            g(f(x))
        end
    end
end
@assert isempty(hypotheses(composition))
```

`imply` discharges its argument from the theorem returned by the callback.
Other hypotheses remain visible through `hypotheses`. Applying a theorem to a
theorem uses modus ponens. Applying it to a term specializes a universal
quantifier. Calling a function term builds an application.

### Local proofs

Use a `do` block to work backwards from a target. Each handle tracks one
branch. You can solve siblings in either order.

```julia
checked = prove((p ∧ q) ⟹ (q ∧ p)) do goal
    hp, hq = destruct(intro!(goal))
    left, right = split!(goal)
    exact!(right, hp)
    exact!(left, hq)
end
@assert conclusion(checked) == conclusion(swap)

@variables n::Nat
add_zero = prove(∀(n, n + 0 ≐ n)) do goal
    intro!(goal)
    simp!(goal, theorem("ADD_CLAUSES"))
end
@assert conclusion(add_zero(n)) == (n + 0 ≐ n)
```

| Operation | Effect |
| --- | --- |
| `intro!(g)` | Advance past an implication or universal quantifier and return the assumption theorem or fresh variable |
| `split!(g)` | Consume a conjunction goal and return two handles |
| `exact!(g, th)` | Close the goal with a theorem |
| `simp!(g, ths...)`, `rewrite!(g, ths...)` | Simplify or rewrite, keeping the handle for a remaining goal |
| `arith!(g)`, `meson!(g, ths...)`, `solve!(g, tac)` | Require the tactic to close the goal |

The callback's return value is ignored. The proof tree reconstructs the
theorem using tactic justifications. Unfinished branches, reused handles and
undischarged hypotheses are rejected. Each proof owns its goal tree.

### Expressions and definitions

Use `∧`, `∨`, `¬`, `⟹`, `∀(x, body)`, `∃(x, body)` and `≐` for HOL.
Julia's `==` compares kernel structures. Use `alpha_equivalent` to ignore
bound variable names. Parenthesize nested implications and avoid chained
comparisons. Natural terms support `+`, truncated `-`, `*`, `^` and order
comparisons with terms or nonnegative integer literals.

```julia
@define function fact_nat(n::Nat)::Nat
    if n == 0
        1
    else
        n * fact_nat(n - 1)
    end
end

@assert fact_nat(5) == 120
@assert fact_nat(n) == parse(Term, "fact_nat n")
@assert definition(fact_nat) isa Theorem
@assert Variable(:n, parse(HolType, "num")) == n
```

A unary natural definition guarded by `if n == 0` is lowered to zero and
successor equations before checking structural descent. Inside `@define`,
`==` is parsed as logical equality. Calls with all HOL term arguments build
a type-checked symbolic application. Calls on Julia values run generated
Julia code. To read HOL syntax with the current theory's notation, use
`parse(Term, "p ==> p")` or `parse(HolType, "bool -> bool")`.

## Public API

Version 0.2 removes the legacy proof macros, tactic combinators and global
goal stack from the Julia API. Write a local proof with `prove(target) do g`
or construct a theorem directly with `imply`. Use ordinary Julia functions
to share proof steps across proofs.

### Types, terms, and theorems

- `HolType`, `TypeVariable`, `TypeApplication`, `Term`, `Variable`, `Constant`,
  `Application`, `Abstraction`, `Theorem`, `HolError`
- `@variables`, `Variable(:p, ty)`, `Constant("SUC")`, `lambda(x, body)`,
  `f(x)`, `≐`, `⟹`, `∧`, `∨`, `¬`, `∀`, `∃`
- `type_of`, `free_variables`, `alpha_equivalent`, `hypotheses`, `conclusion`,
  `theorem`, `axioms`, `definitions`, `check_axioms`
- `substitute`, `instantiate_types`, `define_type!`, `define!`
- `imply`, `conj`, `destruct`, `assume`, `refl`, `trans`, `congruence`,
  `abstract_rule`, `beta`, `eq_mp`, `deduct_antisym`, `sym`, `beta_conv`,
  `gen`, `rewrite`

### Closing goals

In addition to the steps above, `refl!`, `itaut!` and `sat!` take a single
`ProofGoal`. The automated provers `metis!`, `leancop!`, `nanocop!` and
`smt!` also accept theorem arguments. For low-level integration,
`solve!(g, tac)` accepts a port tactic such as `HOL.Port.binding("REFL_TAC")`
and requires it to leave no subgoals.

### Native Julia DSL

`@datatype` and `@define` turn restricted Julia declarations into checked HOL
definitions and ordinary Julia code. Use them at module top level.

```julia
module Example
using HOL

@datatype BTree{A} begin
    Leaf(value::A)
    Node(left::BTree{A}, right::BTree{A})
end

@define double(n::Nat) = n + n
@define begin
    leaves(Leaf(x)) = 1
    leaves(Node(l, r)) = leaves(l) + leaves(r)
end
@define begin
    list_size([]) = 0
    list_size([x; xs]) = 1 + list_size(xs)
end

# Bind an ordinary callable to an already checked HOL recursive definition.
native_function!(@__MODULE__, :hol_length, theorem("LENGTH"))

end
```

The declared datatypes are dispatchable Julia types, and the functions execute
directly on Julia values without constructing terms or invoking the prover:

```julia
Example.leaves(Example.Node(Example.Leaf(3), Example.Leaf(4))) == 2
Example.list_size([2, 3, 4]) == 3
Example.double(Base.big(2)^100) == 2 * Base.big(2)^100
Example.hol_length([4, 5, 6]) == 3
```

The checked defining theorems and datatype induction/recursion theorem pair are
available through `definition(f)` and `definition(BTree)`. Repeating an
identical declaration is benign; conflicting names, unsupported syntax,
inexhaustive patterns, or non-decreasing recursive calls are rejected before
any theory or Julia binding is changed.

Supported native annotations and values include `Bool`/`bool`,
`Nat`/`num`, `Int`/`BigInt`/`int`, `Vector{T}`/`T list`, pairs/tuples, and
registered datatypes. Natural-number construction rejects negatives with
`DomainError`; partial list selectors on empty lists also raise `DomainError`.
Symbolic, noncomputable definitions remain available through `define!`.

## Low-level Port API

`src/port/Port.jl` is self-contained and owns the single kernel theory, syntax
tables, goal stack, and proof objects. Handwritten primitives use the upstream
ML-style tuple conventions:

```julia
include("src/port/Port.jl")
Port.check_axioms()
p = Port.mk_var(("p", Port.bool_ty))
th = Port.REFL(p)
```

The generated port is registered under final qualified names, including module
paths, operators, and names colliding with Julia/Base:

```julia
Port.binding("LENGTH")   # exact upstream binding index entry
```

The initial theory axioms are checked to be exactly `ETA_AX`, `SELECT_AX`, and
`INFINITY_AX`.

## Requirements and setup

The repository pins its toolchains through mise:

- Julia 1.12 or 1.13 (tested with 1.12.6 and 1.13.5)
- opam 2.6.1 and a local OCaml 5.5.2 switch (only for generating and parity
  checks against upstream HOL Light)

The OCaml tooling (`setup`, `generate`, and `parity`) currently supports only
Linux ARM64 (`Linux/aarch64`); `tools/setup.sh` exits with an explicit platform
error elsewhere. Using the `HOL` package requires only Julia and its standard
library; OCaml is needed only to regenerate the checked-in translation or run
the upstream parity oracle.

On a fresh checkout:

```sh
mise trust ./mise.toml
mise install
mise run setup      # fetch pinned HOL Light and build hol_lib.cmt
mise run generate   # regenerate src/generated from tools/emit.ml
```

`mise run setup` creates the local opam switch in `_opam/` and the upstream
checkout under `.cache/`. Both directories are ignored by Git. The generated
Julia sources under `src/generated/` are checked in.

Runtime execution never invokes OCaml, a subprocess, an external solver, the
upstream checkout, or the network.

## Precompilation and stack usage

The first `using HOL` builds the package image by running the proof scripts
through `define.ml`. Subsequent processes reuse that image. To measure both
loads in separate processes with an empty temporary depot, run

```sh
julia --startup-file=no tools/bench_load.jl
```

The timer covers `using HOL`, including precompilation on the first run.
Both processes run `check_axioms()` after the timer stops. For per-file times
without package image creation, run
`HOLLIGHT_TIMED_LOAD=1 julia --startup-file=no --project=. src/port/Port.jl`.

The generator reads OCaml Typedtree types for parameters, constructor fields
and records. It maps the kernel's `term`, `hol_type` and `thm` to `Term`,
`HolType` and `Theorem`. It preserves tuple shapes and uses the runtime's
`PList` for lists. Polymorphic values and callbacks stay generic. Local
functions used only in fully applied calls can take all arguments at once.
Partially applied functions keep their curried interface.

The accelerated exception path resolves `throw_internal` by parsing ELF symbol
tables and is therefore Linux-only. On macOS and Windows it falls back to
`Core.throw`, which is prohibitively slow for exception-heavy proof search.
This release supports Julia 1.12 and 1.13.

Generated code is loaded in a minimized-compilation module so that loading the
full proof stack does not compile thousands of one-shot functions. At runtime
the generated module is switched to normal lazy compilation, so called
functions compile on demand instead of remaining interpreted. Public entry
points such as `parse(Term, s)`, `parse(HolType, s)` and `prove` run in a
256 MB-stack task to accommodate deeply recursive terms and proofs; nested
public calls reuse the current big-stack task, and exceptions are rethrown with
their original type (`HolError`, `MLException`, etc.).

### Dependent packages

HOL itself is precompilable, but its theory is global state, and Julia does
not preserve changes to it made while precompiling another package. A package
that extends the theory at top level (`@datatype`, `@define`, `define_type!`,
`define!`, `new_type`, `new_constant`, `new_axiom`, or `native_function!`
registrations) must therefore disable its own precompilation:

```julia
__precompile__(false)

module MyTheory
using HOL
@define double(n::Nat) = n + n
end
```

Alternatively, make the declarations at runtime. Declaring a type, constant, or
axiom during dependent-package precompilation throws an error with this
instruction. `native_function!` does not extend the theory and so does not
throw, but its `definition` registration is still not preserved. Packages that
only call HOL from their functions can be precompiled as usual.

## Verification

```sh
mise run test
mise run parity
mise exec -- bash tools/generate.sh --check
```

- `mise run test` runs the kernel, public API/proof, native DSL, and
  dependent-package precompilation tests and needs no OCaml or upstream
  checkout.
- `mise run parity` builds and runs the pinned OCaml HOL Light stack, then
  compares every indexed theorem, definition, axiom, constant, and type with
  the Julia port.
- `tools/generate.sh --check` regenerates into a temporary directory and fails
  if checked-in generated output differs.

Standalone kernel check:

```sh
mise exec -- julia --startup-file=no --project=. -e '
  include("src/port/Port.jl")
  Port.check_axioms()
  @assert Port.concl(Port.REFL(Port.parse_term("T"))) == Port.parse_term("T = T")
'
```

## Repository layout

```text
src/
  HOL.jl                  package entry point
  port/                   runtime, checked kernel, and generated-port shim
  generated/              checked-in Julia translation through define.ml
  api/                    Julia proof API, macros, and native DSL
test/                     kernel/API/native tests and parity oracle
tools/                    setup, code generator, parity, and theorem indexer
mise.toml                 pinned toolchains and tasks
```

## License and attribution

Upstream HOL Light is licensed under the terms in `LICENSE`, which is retained
verbatim. Generated files carry the upstream copyright and licence notice and
source-location attribution. See `LICENSE` for details.
