#!/usr/bin/env bash
# Compare the Julia port with the pinned OCaml HOL Light.
# Run from anywhere through `mise run parity`.
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
upstream="$root/.cache/hol-light"

for file in hol.sh hol_lib.cma hol_lib.cmt pa_j.cmo database.ml; do
    if [[ ! -f $upstream/$file ]]; then
        echo "Missing $upstream/$file; run mise run setup first" >&2
        exit 1
    fi
done

export OPAMROOT="$root/.cache/opam"
export OPAMSWITCH=false
in_switch() { opam exec --switch="$root" -- "$@"; }

build="$root/.cache/parity"
rm -rf "$build" .cache/oracle.* .cache/ocaml.tsv
mkdir -p "$build"

# Visible theorem paths, derived from the compiled signature of Hol_lib.
cp tools/theorem_paths.ml "$build/"
in_switch ocamlfind ocamlc -package compiler-libs.common -linkpkg \
    "$build/theorem_paths.ml" -o "$build/theorem_paths"
zarith=$(in_switch ocamlfind query zarith)
in_switch "$build/theorem_paths" "$upstream/hol_lib.cmt" "$build/visible.ml" \
    "$upstream" "$zarith"

# The database is a test index only; its sole `needs` pulls in the toplevel
# help system, which is outside hol_lib.
if [[ $(head -n 1 "$upstream/database.ml") != 'needs "help.ml";;' ]]; then
    echo "Unexpected first line in pinned database.ml" >&2
    exit 1
fi
{
    echo 'open Hol_lib;;'
    echo 'let theorems = ref ([] : (string * thm) list);;'
    tail -n +2 "$upstream/database.ml"
    cat "$build/visible.ml" test/oracle.ml
} > .cache/oracle.ml

in_switch "$upstream/hol.sh" compile-byte .cache/oracle.ml
in_switch "$upstream/hol.sh" link-byte .cache/oracle.cmo -o .cache/oracle.byte
in_switch .cache/oracle.byte .cache/ocaml.tsv

julia --startup-file=no --project=. test/parity.jl .cache/ocaml.tsv
