#!/usr/bin/env bash
# Time a cold full load of the Julia port against the pinned OCaml HOL Light.
# Run after `mise run setup` as `mise exec -- bash tools/bench_full.sh`.
# Exits nonzero if theory counts differ or cold Julia exceeds 110% of OCaml.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
root=$PWD
upstream="$root/.cache/hol-light"

for file in hol.sh hol_lib.cma pa_j.cmo; do
    if [[ ! -f $upstream/$file ]]; then
        echo "Missing $upstream/$file; run mise run setup first" >&2
        exit 1
    fi
done
[[ -x /usr/bin/time ]] || { echo "Missing /usr/bin/time" >&2; exit 1; }

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT

# Run a command silently; show its output only if it fails.
quiet() {
    if ! "$@" >"$work/log" 2>&1; then
        cat "$work/log" >&2
        return 1
    fi
}

# measure NAME COMMAND...: record "seconds peak-RSS-KiB" in $work/NAME.time.
measure() {
    local name=$1
    shift
    quiet /usr/bin/time -f '%e %M' -o "$work/$name.time" "$@"
}

# ---------------------------------------------------------------------------
# OCaml bytecode executable. The switch environment is set up and the program
# built here, so neither opam nor the compiler is part of the measurement.
# ---------------------------------------------------------------------------

export OPAMROOT="$root/.cache/opam"
export OPAMSWITCH=false
switch_env=$(opam env --switch="$root" --set-switch)
eval "$switch_env"

cat >"$work/bench.ml" <<'EOF'
open Hol_lib;;
check_axioms ();;
let counts = List.length (axioms ()), List.length (definitions ()),
             List.length (types ()), List.length (constants ()) in
if counts <> (3, 263, 22, 303) then begin
  let a,d,t,c = counts in
  Printf.eprintf "OCaml: %d axioms, %d definitions, %d types, %d constants\n"
    a d t c;
  exit 1
end;;
EOF
quiet "$upstream/hol.sh" compile-byte "$work/bench.ml"
quiet "$upstream/hol.sh" link-byte "$work/bench.cmo" -o "$work/bench.byte"
ocamlrun=$(command -v ocamlrun)

measure ocaml "$ocamlrun" "$work/bench.byte"

# ---------------------------------------------------------------------------
# Julia with an empty private depot (plus the bundled stdlib caches, via the
# trailing colon). The cold run includes package precompilation; the warm run
# is a fresh process reusing that depot.
# ---------------------------------------------------------------------------

unset HOLLIGHT_TIMED_LOAD
export JULIA_DEPOT_PATH="$work/depot:"
export JULIA_LOAD_PATH="@:@stdlib"
export JULIA_PKG_OFFLINE=true
julia=(julia --startup-file=no --project="$root")
load='using HOL; HOL.load!(:all); check_axioms()'

measure julia_cold "${julia[@]}" -e "$load"
measure julia_warm "${julia[@]}" -e "$load"

# Untimed: the same named-theorem index that test/parity.jl compares.
quiet "${julia[@]}" -e "$load"'
    counts = (axioms = length(axioms()), definitions = length(definitions()),
              types = length(HOL.Port.pvector(HOL.Port.types())),
              constants = length(HOL.Port.pvector(HOL.Port.constants())),
              theorems = count(v -> v isa HOL.Theorem, values(HOL.Port._BINDINGS)))
    expected = (axioms = 3, definitions = 263, types = 22, constants = 303,
                theorems = 3002)
    counts == expected || error("Julia theory counts $counts, expected $expected")
'

# ---------------------------------------------------------------------------

read -r ocaml_s ocaml_kb <"$work/ocaml.time"
read -r cold_s cold_kb <"$work/julia_cold.time"
read -r warm_s warm_kb <"$work/julia_warm.time"

awk -v os="$ocaml_s" -v ok="$ocaml_kb" -v cs="$cold_s" -v ck="$cold_kb" \
    -v ws="$warm_s" -v wk="$warm_kb" 'BEGIN {
    printf "%-12s %9s %14s %12s\n", "run", "wall (s)", "peak RSS (MiB)", "wall/OCaml"
    row = "%-12s %9.2f %14.1f %12.3f\n"
    printf row, "OCaml cold", os, ok / 1024, 1
    printf row, "Julia cold", cs, ck / 1024, cs / os
    printf row, "Julia warm", ws, wk / 1024, ws / os
    pass = cs <= 1.10 * os
    printf "cold limit %.2f s (110%% of OCaml): %s\n", 1.10 * os, pass ? "PASS" : "FAIL"
    exit !pass
}'
