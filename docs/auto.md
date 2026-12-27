# Proving from a list of lemmas

`auto` is an experimental Julia search procedure. The author specifies a
goal and any intermediate mathematics worth naming. Search chooses the
induction variables, instantiates the lemmas and constructs a checked HOL
theorem.

## A proof with no tactic script

```julia
using HOL

goal = parse(Term, "!xs:A list. REVERSE (REVERSE xs) = xs")
claims = [
    parse(Term, "!xs ys:A list. REVERSE (APPEND xs ys) = APPEND (REVERSE ys) (REVERSE xs)"),
    parse(Term, "!xs:A list. APPEND xs [] = xs"),
    parse(Term, "!xs ys zs:A list. APPEND xs (APPEND ys zs) = APPEND (APPEND xs ys) zs"),
]
th = auto(goal, claims)
@assert isempty(hypotheses(th)) && alpha_equivalent(conclusion(th), goal)
```

The first claim needs the other two. Search defers it, proves the two
append identities, then retries it. Nothing in this list is assumed. With
`trace=stdout` the `deferred`, `induction` and `proved` lines show this
sequence. The trace includes unsuccessful attempts.

If the distribution lemma is already available, the entire call becomes
`auto(goal, theorem("REVERSE_APPEND"))`. You can mix proved theorems and
statements. Every supplied statement must be proved, even if the final
goal happens to be trivial. A cycle of unsupported claims fails.

Use `auto!` inside an existing proof to include its local hypotheses.

```julia
@variables p::Bool q::Bool
th = prove(((p ⟹ q) ∧ p) ⟹ q) do g
    intro!(g)
    auto!(g)
end
@assert isempty(hypotheses(th))
```

If the search throws `AutoFailure`, the goal is still open and unchanged.
An ill-typed goal or a theorem relying on out-of-scope hypotheses raises
`ArgumentError`.

## How the search works

1. Discover checked equations for reachable `@define` functions. A small
   explicit table also covers natural addition, multiplication, exponentiation,
   identity, composition, APPEND, MAP, REVERSE, LENGTH, MEM, ALL, EX, FILTER
   and ITLIST. Disable this step with `definitions=false`.
2. Introduce universal binders and implications, and prove both sides of a
   conjunction. At a leaf, build a fresh congruence closure for that branch.
   Each merge has a proof of equality. Applications of lambdas contribute
   checked beta equations. Abstractions stay opaque during matching.
3. Match typed patterns against equivalence classes. For example, a premise
   `a = g c` lets the pattern `f (g x)` match `f a` with `x = c`.
   Repeated variables must agree modulo equality. A rule with several
   premises can join substitutions from several facts, as in transitivity.
   Propagate implications and contradictions after each round.
4. Try bounded classical case analysis on Boolean formulas and reconstruct
   the successful branches with excluded middle and disjunction elimination.
   Other alternatives include backward implication application, function
   extensionality, disjunction cases and typed existential witnesses. Each
   witness is substituted in the entire body before any conjunct is proved.
5. If structural reasoning stalls, revisit universal goals with an additional
   induction available. Specialize a checked induction principle to the
   whole remaining predicate and prove all its cases. Later binders stay in
   the motive. For example, quantify the input **before** the accumulator
   in a proof about a tail-recursive function. The induction hypothesis
   then holds for every accumulator.

Automatic induction covers naturals, lists and compatible single-predicate
principles from `@datatype`. You can pass a compatible induction theorem
explicitly. The [tests](../test/auto.jl) include a polymorphic tree mirror
and an accumulator-based reverse.

## Trust boundary and limits

The search lives in [src/auto](../src/auto). It uses the existing Julia
kernel and checked derived rules for such operations as specialization,
choice, discharge and beta conversion. It does not call the ported tactic
search engines or an external prover. The public `auto!` adapter hands a
completed theorem to `exact!`. No theory extension is needed for search.

Free variables of closed lemmas are schematic. Free variables of local
facts stay rigid. Both intermediate and final proofs must have the requested
conclusion up to alpha conversion and may only depend on hypotheses
available at the start of the call. In particular, `auto(p, assume(p))`
is rejected.

| Keyword | Default | Scope |
| --- | ---: | --- |
| `max_steps` | 200000 | Shared work budget across claims, retries, recursive goals, matching, beta reductions and branch decisions |
| `max_rounds` | 8 | Quantifier instantiation rounds per saturated goal |
| `max_instances` | 128 | Distinct instantiated formulas per saturated goal |
| `max_depth` | 48 | Recursion depth from each root goal |
| `max_inductions` | 1 | Inductions along one branch, with iterative deepening from zero |

These bounds control search choices. They do not impose wall-clock or
memory limits. The propositional solver branches on at most six atoms per
path. Individual pattern matches and partial joins retain up to 32
alternatives. Search is incomplete, especially for higher-order unification,
inventing invariants, arithmetic decision problems and mutually recursive
induction. A failed search gives no evidence that the goal is false.

## Research behind the design

| Source | Idea used here | Scope of this implementation |
| --- | --- | --- |
| [Waterfall](https://samth.github.io/waterfall/) | Try ordinary reasoning before committing to structural induction. Revisit stalled obligations. | Bounded depth-first search with concrete witnesses and deepening over induction count. |
| [Aesop, CPP 2023](https://doi.org/10.1145/3573105.3575671) and [its rule documentation](https://github.com/leanprover-community/aesop) | Separate deterministic steps from choices that require backtracking. | Fixed rule order. No learned scores or best-first queue. |
| [Morrison and de Moura, grind](https://kim-em.github.io/papers/grind/) | Share proof-producing congruence closure with E-matching. Limit term generation. | Simply typed HOL applications, guarded joins and propositional reasoning. No arithmetic plug-ins. |
| [Metis 2.4](https://gilith.com/software/metis/) and [Isabelle replay](https://isabelle.in.tum.de/library/HOL/HOL/ISABELLE_HOME/src/HOL/Tools/Metis/metis_reconstruct.ML.html) | Account for every inference with a proof. | Direct HOL inferences during search and Boolean replay. No external resolution certificate or full superposition calculus. |
| [LeanHammer, ICLR 2026](https://proceedings.iclr.cc/paper_files/paper/2026/hash/cf6501108fced72ee5c47e2151c4e153-Abstract-Conference.html) | Treat premise selection as a separate problem. | User statements and checked equations reachable from the problem. No model or global theorem search. |

## Reproduction

Run `julia --startup-file=no --project=. tools/bench_auto.jl` from this
checkout. It compares three settings on the same hand-picked goals.
The first disables induction, the second enables induction, and the third
adds intermediate statements that must themselves be proved. All settings
discover definitions. The program checks every returned sequent and the
axiom registry. The examples measure coverage of these features, not
relative strength against another prover.

On Julia 1.13.5 on Linux, this revision produced the following counts.

| Search setting | Proved |
| --- | ---: |
| Equations and logical reasoning, no induction | 6/16 |
| Add structural induction | 13/16 |
| Also give intermediate statements | 16/16 |

The three additional successes were reversal over append, double reversal
and commutativity of natural addition. The last uses the right-zero and
right-successor identities as intermediate claims.
