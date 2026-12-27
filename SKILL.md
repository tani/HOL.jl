---
name: hol-jl
description: Use HOL.jl to construct HOL Light terms, write and check proofs in Julia, find theorems, define executable functions and datatypes, and diagnose loading, typing or tactic failures.
---

# HOL.jl user manual

HOL.jl is a pure Julia port of HOL Light's standard higher-order logic library through `define.ml`. Use it to prove statements about typed terms and to run supported mathematical definitions as Julia functions. You do not need OCaml, an external prover, or a checkout of HOL Light.

## 1. Install and run

Use Julia 1.12 or 1.13. In a new project directory start `julia --project=.` and install once at the Julia prompt:

```julia
import Pkg
Pkg.add(url="https://github.com/tani/HOL.jl")
```

Save the remaining Julia blocks, in order, as `proof.jl`. Run `julia --startup-file=no --project=. proof.jl` from the same directory. Alternatively, in a HOL.jl source checkout skip installation and run `mise exec -- julia --startup-file=no --project=. proof.jl`. In a notebook use a Julia kernel and execute cells in order. Start a fresh process before replaying a modified declaration.

## 2. First proof: define once, prove generally, compute concretely

```julia
using HOL
HOL.load!(:arith)
@define double(n::Nat) = n + n
@variables n::Nat
target = ∀(n, double(n) ≐ n + n)
th = prove(target) do g
    rewrite!(g, definition(double))
end
@assert isempty(hypotheses(th))
@assert alpha_equivalent(conclusion(th), target)
@assert double(21) == 42
println(th)
check_axioms()
```

`double(n)` constructs syntax when `n` is a HOL variable. `definition(double)` is a checked equation; rewriting with it proves the claim for **every** natural number. `double(21)` executes Julia code. The example calculation is not the proof.

A theorem is a sequent: `H |- p` says that `p` follows from the hypotheses `H`. For a claim without assumptions, check that `hypotheses(th)` is empty and that `conclusion(th)` matches the intended target. An empty hypothesis list does not mean the conclusion has no free variables. Quantify variables explicitly when that matters.

## 3. Load only the theories you need

`using HOL` loads the core through natural-number recursion, including logic, parsing, tactics and pairs. `HOL.load!(:stage)` loads the entire prefix ending at that stage. Call it at **top level**, before using the new bindings. It returns `nothing`; repeated or earlier requests do not unload anything. `HOL.load!(:all)` includes every standard stage, not separate HOL Light developments.

| Stage | Typical use |
|---|---|
| `:arith`, `:wf` | Natural arithmetic, then well-founded recursion |
| `:calc_num`, `:normalizer`, `:grobner` | Numeral computations and polynomial methods |
| `:ind_types`, `:lists` | Inductive types and then list operations |
| `:realax`, `:calc_int`, `:realarith`, `:real`, `:calc_rat` | Real foundations, arithmetic and rational calculations |
| `:int` | Integer theory and `arith!` |
| `:sets`, `:iterate`, `:cart` | Sets, iterated operations, Cartesian products |
| `:define` | General symbolic `define!`; final stage |

The first import builds a Julia package image. Later stages replay once per process. The kernel checks recorded primitive inferences; it does not trust a file of theorem conclusions. First use of a tactic can still incur Julia compilation time.

## 4. Types, terms and notation

`HolType` describes a HOL type, `Term` describes syntax, and `Theorem` records a kernel-checked deduction. A proposition is a `Term` of HOL type `bool`, not a Julia `Bool`. Even a well-typed proposition can be false.

```julia
@variables p::Bool q::Bool x::Nat y::Nat
bool_ty = parse(HolType, "bool")
id_bool = parse(Term, raw"\b:bool. b")
@assert type_of(id_bool) == parse(HolType, "bool -> bool")
@assert type_of(id_bool) == TypeApplication("fun", (bool_ty, bool_ty))
@assert id_bool isa Abstraction
@assert id_bool(p) isa Application
@assert alpha_equivalent(id_bool, lambda(p, p))
@assert p == Variable("p", bool_ty)
@assert free_variables(lambda(p, q)) == [q]
@assert (p ∧ q ⟹ p) == parse(Term, raw"p /\ q ==> p")
@assert ∃(x, x ≐ 1) == parse(Term, "?x:num. x = 1")
```

| Meaning | Julia term builder | HOL parser input |
|---|---|---|
| Equality | `x ≐ y` | `x = y` |
| Negation | `¬p` | `~p` |
| And, or | `p ∧ q`, `p ∨ q` | `p /\ q`, `p \/ q` |
| Implication | `p ⟹ q` | `p ==> q` |
| Boolean equivalence | `p ≐ q` | `p <=> q` |
| For all, exists | `∀(x, body)`, `∃(x, body)` | `!x:num. body`, `?x:num. body` |
| Abstraction | `lambda(x, body)` | `\x:num. body` |
| Application | `f(x, y)` | `f x y` |
| Natural powers | `x ^ 2` | `x EXP 2` |

- Use `parse(Term, text)` for ASCII input or overloaded notation. Use `raw"..."` for backslashes. Strings are HOL syntax, not Julia expressions: there is no automatic substitution of Julia bindings. Annotate ambiguous terms, e.g. `(x:num) + 0`.
- `==` compares syntax, including binder names. `alpha_equivalent(a,b)` allows consistent renaming of bound variables only. Neither proves an equality. Use `≐` to build an equality goal. Parenthesize mixed operators; Julia and the HOL parser have different precedence rules.
- `@variables` binds local Julia names to HOL variables. It does not declare constants. `Variable(name, ty)` and `Constant("T")` construct individual terms. A term representing a function is callable: `f(x,y)` builds `f(x)(y)` with domain checks. `lambda` binds a variable; applying a lambda constructs a redex rather than reducing it.
- With natural-number terms use `+`, `-`, `*`, `^`, `<`, `<=`, `>`, `>=` and nonnegative Julia integer literals. For other numeric domains use the typed HOL parser, e.g. `parse(Term, "(x:real) < &1")` after loading `:real`.

### Inspect the syntax tree

`HolType` has two forms: `TypeVariable` (`name`) and `TypeApplication` (`name`, `args`). For example, the function type constructor is `fun` with domain and codomain as arguments. A `Term` is a `Variable` or `Constant` (`name`, `ty`), an `Application` (`fn`, `arg`), or an `Abstraction` (`binder`, `body`). Quantifiers are constants applied to abstractions. Use `isa` before accessing variant-specific fields. Treat the tree as immutable; rebuild it with the checked constructors or substitution operations.

### Substitution and polymorphism

Public substitutions are ordered `target => replacement` pairs, simultaneous rather than sequential. The first match wins. Term substitution targets free variables of the same type; bound variables are renamed to avoid capture. Type instantiation replaces type variables in types, terms or theorems.

```julia
A = TypeVariable("A")
u = Variable("u", A)
@assert instantiate_types(u, [A => bool_ty]) == Variable("u", bool_ty)
@assert substitute(p ∧ q, [p => q, q => p]) == (q ∧ p)
@assert free_variables(substitute(lambda(q, p), [p => q])) == [q]
eq_num = Constant("=", [A => type_of(x)])
@assert eq_num(x, y) == (x ≐ y)
@assert conclusion(substitute(refl(p), [p => q])) == (q ≐ q)
```

## 5. Find and apply theorems

`theorem("NAME")` returns an already loaded theorem by exact, case-sensitive upstream name. Inspect `hypotheses`, `conclusion`, and `type_of` before applying it. `println(th)` is for display, not a reliable equality test.

```julia
add_sym = theorem("ADD_SYM")
println(add_sym)
@assert conclusion(add_sym(x)(y)) == (x + y ≐ y + x)
add_zero = prove(∀(x, x + 0 ≐ x)) do g
    intro!(g)
    simp!(g, theorem("ADD_CLAUSES"))
end
@assert conclusion(add_zero(y)) == (y + 0 ≐ y)
```

Calling a universally quantified theorem with a `Term` specializes its outer binder. Calling an implication theorem with a `Theorem` proves its consequent by modus ponens. Do not pass a bare proposition as evidence. For polymorphic theorems, instantiate types before specializing if the argument type does not match.

## 6. Two ways to write a proof

### Build theorems directly

Use this when the argument is a small composition of rules. `imply(p) do h ... end` gives you a theorem assuming `p`. Return a theorem from the block; `imply` discharges `p` but preserves other assumptions.

```julia
swap_direct = imply(p ∧ q) do h
    hp, hq = destruct(h)
    conj(hq, hp)
end
id_th = imply(identity, p)
@assert conclusion(id_th(assume(p))) == p
@assert isempty(hypotheses(swap_direct))
```

### Refine a local goal

`prove(f, target)` calls `f` with a single-use `ProofGoal`. Julia's do-block form puts the callback first. Refine the handle rather than returning a theorem from the callback. The prover reconstructs the result from the finished branches, rejects leftover hypotheses and checks it against the original target.

```julia
swap_goal = prove((p ∧ q) ⟹ (q ∧ p)) do g
    hp, hq = destruct(intro!(g))
    left, right = split!(g)
    exact!(left, hq)
    exact!(right, hp)
end
@assert conclusion(swap_goal) == conclusion(swap_direct)
@assert isempty(hypotheses(prove(itaut!, p ⟹ p)))
```

| Operation | When to use it |
|---|---|
| `intro!(g)` | For `∀`, returns the fresh variable. For implication, returns the assumed theorem. Continue on `g`. |
| `split!(g)` | Conjunction: returns left and right handles. Close both, in either order. |
| `exact!(g, th)` | Close with a matching theorem justified by available assumptions. |
| `refl!(g)` | Close a reflexive equality. |
| `rewrite!(g, ths...)` | Rewrite using equations. If one goal remains, continue on the same handle. |
| `simp!(g, ths...)` | Simplify with standard and supplied rules. May also leave one goal. |
| `itaut!(g)`, `sat!(g)` | Try intuitionistic logic or propositional SAT respectively. |
| `meson!`, `metis!`, `leancop!`, `nanocop!` | First-order proof search. Call as `meson!(g, th1, th2)`; theorems are optional. |
| `smt!(g, ths...)` | Try the translated SMT tactic, for example for equality reasoning. |
| `arith!(g)` | Close a linear arithmetic goal after `HOL.load!(:int)`. |
| `solve!(g, tac)` | Run a raw port tactic that must leave zero subgoals. |

Pass individual theorems or splat a vector with `rules...`. Do not refine a closed goal again. If simplification already solves the goal, a subsequent tactic will fail. A failed search is not a proof of the negation.

## 7. Rule reference

These operations return `Theorem` values. Hypotheses propagate through rules unless explicitly discharged.

| Call | Result or side condition |
|---|---|
| `assume(p)` | `p ⊢ p`; requires a Boolean term. |
| `refl(t)` | `⊢ t = t`. |
| `sym(th)`, `trans(a,b)` | Reverse an equation or chain two equations with matching middle terms. |
| `congruence(fth,xth)` | From `f = g` and `x = y`, derive `f x = g y`. |
| `abstract_rule(v, th)` | Abstract both sides of an equation; `v` cannot occur free in the assumptions. |
| `beta(t)`, `beta_conv(t)` | Primitive beta requires `(λx. body) x`; use `beta_conv` for a general redex. |
| `eq_mp(eq, th)` | From `p = q` and a proof of `p`, infer `q`. |
| `deduct_antisym(a,b)` | Derive equality of the conclusions, discharging each conclusion from the other side's assumptions. |
| `gen(v, th)` | Universally generalize; `v` must not be free in hypotheses. |
| `rewrite([rule1, rule2], th)` | Rewrite a theorem, unlike `rewrite!`, which acts on a goal. |

```julia
reduction = beta_conv(lambda(p, ¬p)(q))
@assert conclusion(reduction) == (lambda(p, ¬p)(q) ≐ ¬q)
@assert conclusion(gen(x, refl(x))(y)) == (y ≐ y)
HOL.load!(:all)
@assert conclusion(prove(arith!, x < x + 1)) == (x < x + 1)
```

## 8. Executable definitions: `@datatype`, `@define`, `native_function!`

`@define` and `@datatype` use a single declaration to create a checked HOL definition and ordinary Julia methods or types. `native_function!` only binds Julia code to an existing theorem. Running a function computes a value and proves nothing; reason with `definition(f)` in a proof.

Use all three at module top level, not inside functions, loops or local scopes. Load the needed theory first (`:arith` naturals, `:lists` lists, `:ind_types` datatypes, `:int` integers, or `:all`).

### Types and inputs

| Annotation | HOL type | Accepted Julia input |
| --- | --- | --- |
| `Nat` | `num` | nonnegative `Integer` (not `Bool`) |
| `Int`, `BigInt` | `int` | `Integer` (not `Bool`) |
| `Bool` | `bool` | `Bool` |
| `Vector{T}` | `T list` | `AbstractVector` |
| `Tuple{A,B}` | `A#B` | 2-tuple |
| datatype `D{A}` | `(A)D` | a value of `D` |
| `A`, `B`, `A1`, ... | type variable | any value |

Arithmetic uses `BigInt` to avoid machine overflow. A negative natural throws `DomainError`; a `Bool` used as a number throws `ArgumentError`; use integer inputs rather than floating-point values. Unannotated types are inferred, and non-negative numerals default to `Nat`. Annotate when inference reports an ambiguous type. A return annotation (`f(x)::Nat = ...`) is allowed. A list result may be the same object as an input vector: copy before mutating.

Calling a defined function with HOL `Term`s for all arguments builds the HOL application instead of computing.

### `@define`

Forms: `@define f(args) = expr`, a single-expression `function ... end`, or `@define begin ... end` with several equations of the same name and arity.

- **Patterns:** variables, `_`, `true`/`false`, `0`, `suc(n)`, `(a, b)`, `[]`, `[x; xs]`, `[x, y]`, and constructor calls such as `Leaf(x)` or `Red()`. Clauses must be exhaustive **and non-overlapping**; this is not Julia first-match dispatch. No other numeric patterns.
- **Expressions:** variables, integer/Boolean literals, pairs, list literals and `[x; xs]`, `if`/`?:`, `&&`, `||`, `!`, `==`, `!=`, `<`, `<=`, `>`, `>=`, `+`, `-`, `*`, `^` (natural exponent), `div`, `mod`, `suc`, `isempty`, `length`, `first`, `last`, `reverse`, `vcat`, datatype constructors, previously defined DSL functions, and the function itself.
- **Not supported:** other Julia calls, local assignments, loops, lambdas, higher-order application, keyword/default/splat arguments, and equality of functions.
- **Recursion:** every recursive call must pass, in one common argument position, a strict constructor subterm of the pattern (`n` from `suc(n)`, `xs` from `[x; xs]`, a constructor field). As a special case, a single one-argument `Nat` equation `f(n) = n == 0 ? base : step` may recurse on `n - 1`.
- **HOL semantics:** natural subtraction truncates at zero; `div(a, 0) == 0` and `mod(a, 0) == a`; integer `mod` with a nonzero divisor is nonnegative. `first([])` and `last([])` throw `DomainError`.

### `@datatype`

```text
@datatype Name{A,B} begin
    Constructor(field::Type, ...)
    ...
end
```

Field types are those in the table, the declared parameters, earlier datatypes, and `Name{A,B}` itself (with the same parameters). Every parameter must occur in some field. `Name` becomes an abstract type and each constructor an immutable struct with structural `==`, `isequal` and `hash`. In patterns and expressions, always call a nullary constructor: `Red()`. If a constructor's fields do not determine all parameters, give them explicitly: `Empty{Int}()`. Do not mutate vectors stored in fields. `definition(Name)` returns `(induction, recursion)`.

### `native_function!(mod, name, theorem)`

The theorem must have no hypotheses and be one equation or a conjunction of equations, possibly universally quantified for **one** constant with fixed arity. The same pattern coverage and structural recursion rules apply, every right-hand variable must be bound on the left, and every operation must be executable: constructors, supported arithmetic/Boolean/list operations, previously registered DSL functions. Unlike `@define`, application of a function-valued argument is accepted. Quantifiers, choice (`@`), lambdas and partial definitions such as `theorem("HD")` (no `[]` clause) are rejected. The HOL theory is not extended. The binding is usable from the next top-level statement.

### Names and errors

Names must be fresh both as Julia bindings in the module and, for `@define`/`@datatype`, as HOL constants or types (`native_function!` only needs a fresh Julia name). Primitive names are reserved. Repeating an identical declaration returns the earlier result; a different one throws. Restart Julia to change a definition. Unsupported syntax or non-exhaustive/non-terminating equations throw `ArgumentError` before anything is evaluated or defined; a failed logical definition can throw `HolError`.

### Examples

Continue in the same session. The factorial definition uses a decreasing natural argument; the tree example uses constructor fields.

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
```

```julia
@define nat_difference(a::Nat, b::Nat) = a - b
@define signed_divmod(a::Int, b::Int) = (div(a, b), mod(a, b))

@assert nat_difference(2, 5) == 0
@assert signed_divmod(-7, -3) == (3, 2)
@assert signed_divmod(7, 0) == (0, 7)

nat_difference_thm = prove(parse(Term, "nat_difference 2 5 = 0")) do g
    rewrite!(g, definition(nat_difference))
    arith!(g)
end
@assert isempty(hypotheses(nat_difference_thm))
```

```julia
@datatype ManualTree{A} begin
    ManualLeaf(value::A)
    ManualNode(left::ManualTree{A}, right::ManualTree{A})
end
@define begin
    count_leaves(ManualLeaf(x)) = 1
    count_leaves(ManualNode(l, r)) = count_leaves(l) + count_leaves(r)
end

sample_tree = ManualNode(ManualLeaf(3), ManualLeaf(4))
@assert sample_tree isa ManualTree{Int}
@assert count_leaves(sample_tree) == 2

sample_tree_thm = prove(parse(Term, "count_leaves (ManualNode (ManualLeaf 3) (ManualLeaf 4)) = 2")) do g
    rewrite!(g, definition(count_leaves))
    arith!(g)
end
@assert isempty(hypotheses(sample_tree_thm))
```

```julia
native_function!(@__MODULE__, :hol_append, theorem("APPEND"))

@assert hol_append([1, 2], [3]) == [1, 2, 3]
@assert hol_append(Int[], [4]) == [4]
check_axioms()
```

## 9. Symbolic definitions and the upstream interface

Use `define_type!(spec)` to declare a type using HOL Light syntax when you do not need Julia constructors. It returns induction and recursion theorems. `define!(equations)` takes a Boolean **term**, not a string or arbitrary Julia code, and returns a defining theorem. It requires `:define`. These operations extend the logical theory, not the Julia namespace. In particular, do not turn a noncomputable choice into an arbitrary Julia value.

```julia
induction, recursion = define_type!("manual_color = Manual_red | Manual_blue")
color_def = define!(parse(Term, "manual_keep (c:manual_color) = c"))
@assert isempty(hypotheses(color_def))
@assert induction isa Theorem && recursion isa Theorem
```

For generated declarations, the programmatic forms are `declare_datatype!(mod, head, body)` and `declare_function!(mod, expr)`. Supply the same syntax trees as the macros, e.g. `declare_function!(@__MODULE__, :(manual_inc(n::Nat) = n + 1))` at top level. Prefer the macros for handwritten definitions.

`HOL.Port.binding("name")` resolves an exact upstream name, including operators and module-qualified paths. It can return a tactic, rule, reference or other value, not just a theorem. This interface uses ML conventions: `nothing` is unit, tuples are single arguments, and curried calls can be written `f(a)(b)`. Use `HOL.Port.plist(xs)` to pass a Julia vector as an ML list and `HOL.Port.pvector(xs)` to convert back. Raw substitutions use `(replacement, target)`, opposite to the public `=>` convention.

```julia
port_sym = HOL.Port.binding("SYM")
@assert conclusion(port_sym(refl(x))) == (x ≐ x)
via_port = prove(p ≐ p) do g
    solve!(g, HOL.Port.binding("REFL_TAC"))
end
@assert isempty(hypotheses(via_port))
```

Use `axioms()` and `definitions()` to inspect the kernel's declaration logs. `definitions()` is not a name-to-theorem index. `check_axioms()` verifies exactly `ETA_AX`, `SELECT_AX` and `INFINITY_AX`. It does not verify that your theorem says what you intended. Never add axioms or invoke cheat tactics to make a proof pass.

## 10. Diagnose failures

| Symptom | Action |
|---|---|
| `Package HOL not found` | Run Julia in the environment where you installed HOL. `Base.active_project()` shows the active project. |
| `ArgumentError` mentioning `load!` | Load the required stage at top level. Use `:all` when unsure. A `KeyError` instead means the exact binding name is unknown. |
| `theorem: ... is not a theorem` | Inspect `typeof(HOL.Port.binding(name))`. Apply a rule or tactic rather than treating it as a proved fact. |
| `HolError` while parsing or applying a rule | Check escaping, parentheses, `type_of`, type annotations and premise order. Compare terms with `alpha_equivalent`, not their printed strings. |
| `unfinished goal` or unexpected subgoal count | Inspect `g.target` before the failing step. Finish both children of `split!`. Use `solve!` only when the tactic closes the goal. |
| `goal already refined` | Do not reuse a closed handle. Remove any extra step after a successful simplification. |
| Undischarged hypotheses | Check `hypotheses`. Introduce or discharge assumptions explicitly. `assume(p)` is not an unconditional proof of `p`. |
| Declaration conflict or partial theory load | Declarations are global to the process even across Julia modules. Restart with a fresh process for incompatible changes; do not reset registries manually. |
| Stale proof data | Use source and proof records from the same package revision. Do not edit checksums or bypass replay. |

When building another Julia package, do not call `HOL.load!` or extend the theory during its precompilation. Perform loading at runtime before the code that needs it, or put `__precompile__(false)` **before** the package's `module` declaration if it contains top-level HOL declarations. Keep `@define`, `@datatype` and `native_function!` at module top level so Julia sees their newly installed methods.
