# HOL.jl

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
undischarged hypotheses are rejected. Local proofs leave the interactive
stack untouched.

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
Julia code. For raw HOL syntax, `hol"..."` and `holtype"..."` parse at
execution time with the currently registered notation.

## Public API

The package exports a Julia-first API rather than the full ML namespace. The
exact compatibility layer remains reachable through `HOL.Port` and
`Port.binding("name")`.

### Types, terms, and theorems

- `HolType`, `TypeVariable`, `TypeApplication`
- `Term`, `Variable`, `Constant`, `Application`, `Abstraction`
- `Theorem`, `HolError`
- `parse_type`, `parse_term`, `type_of`, `free_variables`,
  `alpha_equivalent`, `hypotheses`, `conclusion`, `theorem`
- `axioms`, `definitions`, `check_axioms`

Constructors and inference rules:

- `variable`, `constant`, `apply`, `lambda`
- `equals`, `implies`, `conjunction`, `disjunction`, `negate`, `forall`, `exists`
- `substitute`, `instantiate_types`
- `refl`, `trans`, `congruence`, `abstract_rule`, `beta`, `assume`, `eq_mp`,
  `deduct_antisym`, `sym`, `beta_conv`, `mp`, `gen`, `spec`, `rewrite`
- `define_type!`, `define!`

### Compatibility API and interactive goal stack

Existing tactic scripts and `@prove` blocks remain supported. Tactics are ordinary callables with signature `Goal -> GoalState`.
`prove(goal, first, rest...)` composes tactics and validates the resulting
theorem without modifying the interactive goal stack.

Available tactic combinators include `sequence`, `branches`, and `or_else`.
Built-in tactics include `disch_tac`, `gen_tac`, `refl_tac`, `conj_tac`,
`arith_tac`, `itaut_tac`, `sat_tac`, `accept_tac`, `first_assum`,
`rewrite_tac`, `simp_tac`, `meson_tac`, `metis_tac`, `leancop_tac`,
`nanocop_tac`, and `smt_tac`.

```julia
set_goal!(implies(p, p))
step!(disch_tac)
step!(first_assum(accept_tac))
th = top_theorem()
```

`set_goal!`, `step!`, `undo!`, `top_goal`, and `top_theorem` drive the
interactive stack.

### Literal and proof macros

- `hol"..."` parses a HOL term at execution time.
- `holtype"..."` parses a HOL type at execution time.
- `@prove goal begin ... end` expands its nonempty tactic block to a `prove`
  call; each tactic expression is evaluated once, left to right.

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

- Julia 1.13.5 (required at runtime and for tests)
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

Package precompilation is enabled. On Linux, the generated proof stack is
evaluated once while creating the package image, so the first `using HOL` after
a source change performs the full upstream load (about 10–11 minutes on the
reference Linux ARM64 environment); subsequent loads use the precompiled image
and take about one second.

The accelerated exception path resolves `throw_internal` by parsing ELF symbol
tables and is therefore Linux-only. On macOS and Windows it falls back to
`Core.throw`, which is prohibitively slow for exception-heavy proof search.
This release targets Julia 1.13 (`~1.13`).

Generated code is loaded in a minimized-compilation module so that loading the
full proof stack does not compile thousands of one-shot functions. At runtime
the generated module is switched to normal lazy compilation, so called
functions compile on demand instead of remaining interpreted. Public entry
points such as `parse_term`, `parse_type`, `prove`, and `step!` run in a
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
