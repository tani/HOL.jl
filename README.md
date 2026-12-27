# HOL.jl

[![CI](https://github.com/tani/HOL.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/tani/HOL.jl/actions/workflows/CI.yml)

[![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/tani/HOL.jl/blob/main/HOL.ipynb)

**Define a function once, prove properties about it, and call it from Julia.**
HOL.jl is a proof-of-concept port of [HOL Light](https://github.com/jrh13/hol-light)
written in pure Julia. The kernel, proof tactics and executable functions run
in Julia. You don't need OCaml or an external prover.

## Try it

Open the [interactive tutorial](HOL.ipynb) in Colab, choose the **Julia** CPU
runtime and select **Runtime → Run all**. Or install with Julia 1.12 or 1.13:

```julia
import Pkg
Pkg.add(url="https://github.com/tani/HOL.jl")
```

```julia
using HOL

@define double(n::Nat) = n + n
@variables n::Nat

th = prove(∀(n, double(n) ≐ n + n)) do goal
    rewrite!(goal, definition(double))
end
@assert isempty(hypotheses(th))

double(21)  # 42
```

`double(n)` builds a symbolic term when `n` is a HOL variable. The proof covers
**every natural number**, not just the input `21`. With a Julia integer,
`double(21)` runs ordinary Julia code without invoking the prover.

`using HOL` loads the whole library: logic, arithmetic, lists, real numbers,
sets and the rest of the standard stack. HOL.jl ships the primitive proof steps
recorded from the upstream OCaml HOL Light prover. The Julia kernel checks them
while the package precompiles, without repeating proof search. Each theory's
[proof record](src/library) is plain text, one instruction per line, so you can
review changes with `git diff`. The [notebook](HOL.ipynb)
walks through proofs, recursive functions and datatypes.

## Experimental proof search

Give `auto` the statement and the lemmas that matter. It discovers defining
equations, chooses induction variables and constructs a kernel-checked proof.
In this example it conjectures and proves the laws of concatenation and
the way reversal distributes over it.

```julia
using HOL

goal = parse(Term, "!xs:A list. REVERSE (REVERSE xs) = xs")
th = auto(goal)
@assert isempty(hypotheses(th)) && alpha_equivalent(conclusion(th), goal)
```

You can also supply a list of **unproved statements**. Each must be proved
before it can be used. See [the complete example](docs/auto.md) for the same
proof starting from three intermediate statements in reverse dependency
order. Use `auto!(g, lemmas...)` in an existing proof. The search is written
in Julia and defaults to a finite work budget. With `max_steps=nothing`
it continues enumerating primitive HOL proofs, which may never terminate on
unprovable inputs. See the [completeness argument](docs/auto.md#proof-enumeration)
and the [48-goal development benchmark](docs/auto-candidates.md).

## How much mathematics can it express?

HOL.jl uses HOL Light's full higher-order logic: you can quantify over
functions and predicates as well as numbers. The [formal proof of Fermat's
Last Theorem in HOL Light](https://github.com/hol-light-family/Fermat)
illustrates what that logic can express using just its three standard axioms.

The logic and the library are distinct. HOL.jl ports the [standard HOL Light
stack through `define.ml`](https://github.com/jrh13/hol-light/tree/2363e2280b480f751c65f1f1975070b42eec37a2)
with a [Julia kernel](src/port/kernel.jl). The separate Fermat development is
not bundled or verified by HOL.jl.

## Development

See the [standalone usage manual](SKILL.md) for the proof API and executable definitions. For development, run `mise install` then `mise run devtools`. Use `mise run lint` for JETLS diagnostics and Runic for formatting. The [developer guide](AGENTS.md) covers linting, formatting, translation and testing. These tools are optional for users.

Only contributors rebuilding the standard library need OCaml. Run `mise run setup` once, then `mise run generate` to rebuild the translated Julia sources and `.hol` files together. `mise run test` runs offline with Julia alone; `mise run parity` compares the result with the unmodified upstream prover.

## License

Original Julia contributions © 2026 Masaya Taniguchi, under the [BSD 2-Clause license](LICENSE).
The HOL Light translations and proof records retain the [upstream notices](LICENSE-HOL-Light).
The OCaml standard library adaptations in `src/port/format.jl` and `src/port/stdmap.jl`
are covered by [LGPL 2.1 with the OCaml linking exception](LICENSE-OCaml).
See [third-party notices](THIRD_PARTY_NOTICES) for source attribution.
