# Developing HOL.jl

Run commands from the repository root. For writing proofs and using the Julia API, see [SKILL.md](SKILL.md) and [HOL.ipynb](HOL.ipynb).

## Setup

- `mise install` installs the tools pinned in `mise.toml`. Run `mise trust ./mise.toml` first if required, after reviewing the file.
- `mise run test` exercises the checked-in port offline. Ordinary Julia use and tests need neither OCaml nor an upstream checkout.
- `mise run setup` prepares the local opam switch and builds the HOL Light revision in `tools/hol-light.rev`. This is needed for translation, OCaml parity and comparative benchmarks. Keep build artifacts in `.cache/` or `_opam/`; do not commit compiler outputs such as `tools/emit.cm[io]`.

## Where to change code

- `src/port/kernel.jl` owns the single monotonic theory. Only checked inference rules and theory extensions may create theorems. Never import conclusions as facts, add axioms to pass tests, or bypass premise checks.
- `tools/emit.ml` translates OCaml Typedtree into `src/generated/`. Fix translation problems in the emitter or the handwritten Julia runtime, never by patching numbered files. Preserve upstream order, attribution and licenses.
- `tools/record.jl` and `tools/record_values.jl` execute the translated scripts at development time. `src/port/serialization.jl` encodes their proof steps and library state as `src/library/*.hol`. Keep the format deterministic, with one instruction per line and theory-local references. Do not hand-edit records.
- `src/port/replay.jl` checks primitive steps; `library.jl` restores translated state; `theories.jl` loads stages. Keep startup pure Julia. Preserve user declarations and tactic behavior across `HOL.load!` calls.
- `src/api/` provides the public Julia interface. Keep macros thin and compile executable functions from checked equations. Julia evaluation is not a proof rule.

## Regeneration and verification

1. After changing translation or recording, run `mise run generate`. This reruns proof search and can take several minutes. Review and commit affected generated sources and `.hol` files with their generator changes.
2. `mise exec -- bash tools/generate.sh --check` compares translated Julia sources only. It does not regenerate proof records.
3. Run `mise run test` for the Julia API, kernel, serialization, lazy loading and dependent precompilation. For loader changes, exercise proofs and user definitions between stages in a fresh process; loading `:all` first can hide regressions.
4. Run `mise run parity` for kernel, translator, runtime or library changes. It compares the complete standalone port against the pinned OCaml prover, including named theorems, declarations, axioms and tactic outcomes. Investigate mismatches rather than removing cases.
5. For startup changes, run `mise exec -- bash tools/bench_full.sh` without concurrent heavy jobs. The cold measurement includes package precompilation, `HOL.load!(:all)` and `check_axioms()`. Keep it within 110% of the OCaml bytecode time; report warm startup separately.
