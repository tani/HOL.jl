# Developing HOL.jl

Run commands from the repository root. For writing proofs and using the Julia API, see [SKILL.md](SKILL.md) and [HOL.ipynb](HOL.ipynb).

## Setup

- `mise install` installs the tools pinned in `mise.toml`. Run `mise trust ./mise.toml` first if required, after reviewing the file.
- `mise run test` exercises the checked-in port offline. Ordinary Julia use and tests need neither OCaml nor an upstream checkout.
- `mise run setup` prepares the local opam switch and builds the HOL Light revision in `tools/hol-light.rev`. This is needed for translation, OCaml parity and comparative benchmarks. Keep build artifacts in `.cache/` or `_opam/`; do not commit compiler outputs such as `tools/emit.cm[io]`.

## Julia linting and formatting

Run `mise run devtools` from the checkout after `mise install`. This installs [JETLS.jl](https://github.com/aviatesk/JETLS.jl) and [Runic.jl](https://github.com/fredrikekre/Runic.jl) under `.cache/devtools/`, not as dependencies of `using HOL`. The first installation needs network access and precompiles both tools. Rerun it after clearing the cache or changing the pins in `tools/devtools.sh`.

Use both tools as standalone [Pkg apps](https://pkgdocs.julialang.org/v1/apps/). Keep them out of HOL's `Project.toml`: they are neither library dependencies nor packages imported by the test suite. Pkg manages their isolated manifests; do not edit the root `Manifest.toml` to install tools.

- **Lint:** `mise run lint` runs `jetls check src/HOL.jl`. For a specific file use `mise exec -- jetls check path/to/file.jl`. The package check excludes tests; pass `test/runtests.jl` explicitly to analyze them. Keep the default warning threshold and fix warnings at their source. Static diagnostics do not replace proof tests.
- **Formatting:** use `mise exec -- runic --check path/to/file.jl` to check a handwritten file, or `mise exec -- runic --inplace path/to/file.jl` to format it. Review the diff. Avoid unrelated formatting changes.
- **Generated code:** never run a recursive formatter over the checkout. Exclude `src/generated/`, `src/library/` and `src/port/stdmap.jl` from automatic formatting. Changes to translated source or `src/port/stdmap.jl` invalidate the recorded checksums and require regeneration.

## Where to change code

- `src/port/kernel.jl` owns the single monotonic theory. Only checked inference rules and theory extensions may create theorems. Never import conclusions as facts, add axioms to pass tests, or bypass premise checks.
- `tools/emit.ml` translates OCaml Typedtree into `src/generated/`. Fix translation problems in the emitter or the handwritten Julia runtime, never by patching numbered files. Preserve upstream order, attribution and licenses.
- `tools/generate.sh` instruments a private build of the pinned OCaml HOL Light with `tools/trace.ml`. `tools/proof_server.ml` emits kernel steps for requested sequents. `tools/record.jl` checks those steps in Julia and `tools/record_values.jl` captures the translated closures and mutable state. `src/port/serialization.jl` writes both to `src/library/*.hol`. Keep the format deterministic, with one instruction per line and theory-local references. Do not hand-edit records.
- `src/port/replay.jl` checks primitive steps; `library.jl` restores translated state; `theories.jl` loads the whole theory stack eagerly, so `using HOL` makes everything available. Keep startup pure Julia.
- `src/api/` provides the public Julia interface. Keep macros thin and compile executable functions from checked equations. Julia evaluation is not a proof rule.

## Regeneration and verification

Run `mise run setup` once before generating records. `mise run generate` uses OCaml for proof search and Julia for checked replay and state capture. Neither process needs the previous `.hol` files. Keep the upstream checkout unmodified so that parity tests use the original prover, not the instrumented build.

If a `prove` request fails, check the goal and the fresh-variable and invented-type counters. Skipping tactic execution in Julia must still advance both counters as it did upstream. A declaration mismatch means the two initializers disagree on the order or content of theory extensions. Do not work around either failure by importing theorem conclusions.

To check reproducibility after a successful generation, run:

```sh
sha256sum src/library/*.hol > .cache/library.sha256
mise run generate
sha256sum -c .cache/library.sha256
```

### Registering HOL in General

Keep the package name `HOL`, the repository `HOL.jl` and the existing UUID. For a new release, check `Project.toml` and refresh `THIRD_PARTY_NOTICES` against the pinned sources. Merge workflow changes before the release commit. Wait for both Julia versions to pass CI on the exact commit being registered.

1. Confirm the [Registrator app](https://github.com/apps/juliateam-registrator/installations/new) has access to `tani/HOL.jl`. Comment `@JuliaRegistrator register` on the release commit, not on a moving branch.
2. The first registration needs manual review: `HOL` is shorter than five characters and has no lowercase letter. In the [General](https://github.com/JuliaRegistries/General) pull request explain: “HOL is the established abbreviation for Higher-Order Logic and the name of a family of theorem provers, including HOL Light. We request manual review to keep the conventional spelling HOL.” Check the actual registry diagnostics for any other issues.
3. After General merges the registration, verify that TagBot created the matching tag and release. In a fresh Julia project, try `import Pkg; Pkg.add("HOL"); using HOL; check_axioms()` before switching installation examples from the Git URL to the registered name.

### Release checks

1. After changing translation or recording, run `mise run generate`. This reruns proof search and can take several minutes. Review and commit affected generated sources and `.hol` files with their generator changes.
2. `mise exec -- bash tools/generate.sh --check` compares translated Julia sources only. It does not regenerate proof records.
3. Run `mise run test` for the Julia API, kernel, serialization and dependent precompilation. For loader changes, run these in a fresh process.
4. Run `mise run parity` for kernel, translator, runtime or library changes. It compares the complete standalone port against the pinned OCaml prover, including named theorems, declarations, axioms and tactic outcomes. Investigate mismatches rather than removing cases.
5. For startup changes, run `mise exec -- bash tools/bench_full.sh` without concurrent heavy jobs. The cold measurement includes package precompilation, `using HOL` and `check_axioms()`. Keep it within 110% of the OCaml bytecode time; report warm startup separately.
