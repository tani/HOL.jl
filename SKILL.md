---
name: hol-jl
description: Use HOL.jl to write and check HOL Light proofs in Julia, find library theorems, define executable functions and datatypes, or diagnose theory loading and tactic failures.
---

# HOL.jl

Use Julia 1.12 or 1.13. From this checkout, run a script with `mise exec -- julia --startup-file=no --project=. proof.jl`. In another Julia project, install once with `import Pkg; Pkg.add(url="https://github.com/tani/HOL.jl")`. No OCaml setup is needed for proofs.

## Choose the theory first

Start with `using HOL`. Call `HOL.load!` at top level before using names from a later theory. Each stage includes its predecessors; repeated loads are harmless. Use `:arith` for natural numbers, `:ind_types` for `@datatype`, `:lists` for lists, `:real` for reals, `:int` for integers and `arith!`, or `:all` for the complete standard library through `define.ml`.

## Define, prove, and run

```julia
using HOL
HOL.load!(:arith)
@define double(n::Nat) = n + n
@variables n::Nat
target = ∀(n, double(n) ≐ n + n)
th = prove(target) do g
    rewrite!(g, definition(double))
end
@assert isempty(hypotheses(th)) && alpha_equivalent(conclusion(th), target)
@assert double(21) == 42
check_axioms()
```

- Use `≐` to construct a HOL equality; Julia `==` compares term structure. `double(n)` builds syntax, while `double(21)` computes a value. A successful computation is not a proof.
- Parse HOL Light notation with `parse(Term, "!n:num. n + 0 = n")`. Retrieve checked results with `theorem("ADD_CLAUSES")`. Use `HOL.Port.binding(name)` for exact upstream names, including tactics.
- Use `intro!` for a quantifier or implication, `split!` for conjunction, and `exact!`, `rewrite!`, `simp!` or `meson!` to close goals. Solve every branch. For a closed claim, check both the conclusion and the absence of hypotheses; never add an axiom to bypass a failed proof.
- For recursive functions, use exhaustive, disjoint patterns and recurse on a smaller constructor field. See [HOL.ipynb](HOL.ipynb) for datatypes, list recursion and proof examples.
- If a binding is unloaded, load its stage before retrying. Declarations persist in the process: restart Julia before changing a definition. In a dependent package, perform theory extensions at runtime or put `__precompile__(false)` before `module`.
