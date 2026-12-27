#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
check=0
if [[ ${1:-} == "--check" ]]; then
    check=1
elif [[ $# -ne 0 ]]; then
    echo "usage: tools/generate.sh [--check]" >&2
    exit 2
fi
cmt="$root/.cache/hol-light/hol_lib.cmt"
if [[ ! -f $cmt ]]; then
    echo "Missing pinned upstream cmt at $cmt; run mise run setup first" >&2
    exit 1
fi
mkdir -p .cache
opam exec --switch=. -- ocamlfind ocamlc -package compiler-libs.common -linkpkg tools/emit.ml -o .cache/emit
stage=$(mktemp -d "$root/.cache/generated.XXXXXXXX")
trap 'rm -rf -- "$stage"' EXIT
# Empty directory is the output directory for emit.
opam exec --switch=. -- .cache/emit "$cmt" "$stage"
for expected in load.jl 001_hol_lib_prologue.jl 004_fusion.jl 049_define.jl 050_hol_lib_epilogue.jl; do
    if [[ ! -s $stage/$expected ]]; then
        echo "Generated output missing $expected" >&2
        exit 1
    fi
done
if ! grep -q 'const _BINDING_TABLE' "$stage/load.jl"; then
    echo "Generated binding index missing" >&2
    exit 1
fi
if grep -R -n -E '/home/|/Users/|/tmp/' "$stage" >/dev/null; then
    echo "Generated output contains an absolute path" >&2
    exit 1
fi
if [[ $check -eq 1 ]]; then
    if [[ ! -d src/generated ]]; then
        echo "Missing src/generated; run mise run generate" >&2
        exit 1
    fi
    diff -ru --exclude='*.orig' src/generated "$stage"
else
    rm -rf src/generated
    mkdir -p src/generated
    cp -R "$stage"/. src/generated/
    # Run the translated proof scripts once at development time. Publish only
    # after the entire recording (including check_axioms) has succeeded.
    julia --startup-file=no -O0 --project=. tools/record.jl "$stage/library"
    mkdir -p src/library
    cp "$stage"/library/*.hol src/library/
fi
if [[ $check -eq 1 ]]; then
    echo "generate: complete (check mode)"
else
    echo "generate: complete"
fi
