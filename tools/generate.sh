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
    upstream="$root/.cache/hol-light"
    build="$stage/recorder"
    mkdir "$build"
    # Instrument only a private build of the pinned upstream. The original
    # hol_lib.cmt and hol_lib.cma remain independent translation/parity inputs.
    {
        echo 'let proof_output = Unix.out_channel_of_descr (Unix.dup Unix.stdout);;'
        echo 'Unix.dup2 Unix.stderr Unix.stdout;;'
        awk '/^include Hol;;$/ { print; while ((getline line < "tools/trace.ml") > 0) print line; n++; next }
             /^  let gcounter = ref 1 in$/ { sub("ref 1","Trace.fresh"); g++ }
             /^  let tyv_num = ref 0 in$/ { sub("ref 0","Trace.invented"); t++ }
             /^let prove\(t,tac\) =$/ {
                 print "let prove(t,tac) = Trace.proving t (fun () ->"; p++; next
             }
             /failwith "prove: justification generated wrong theorem";;$/ {
                 sub(";;$",");;"); q++
             }
             { print }
             END { if (n != 1 || g != 1 || t != 1 || p != 1 || q != 1) exit 1 }' "$upstream/hol_lib_inlined.ml"
    } > "$build/recorded_hol.ml"
    cp tools/proof_server.ml "$build/"
    opam exec --switch=. -- ocamlfind ocamlc -package zarith,unix -I "$upstream" \
        -pp "camlp5r pa_lexer.cmo pa_extend.cmo q_MLast.cmo -I $upstream pa_j.cmo" \
        -c "$build/recorded_hol.ml"
    opam exec --switch=. -- ocamlfind ocamlc -package zarith,unix -linkpkg \
        -I "$upstream" -I "$build" bignum.cmo hol_loader.cmo \
        "$build/recorded_hol.cmo" "$build/proof_server.ml" -o "$build/record.byte"
    # Keep the checkout intact if either side rejects a proof or a binding.
    julia --startup-file=no -O0 --project=. tools/record.jl "$stage/library" "$build/record.byte" "$stage"
    mkdir -p src/generated src/library
    cp "$stage"/*.jl src/generated/
    cp "$stage"/library/*.hol src/library/
    # A translation can drop or rename stages when upstream changes.
    for path in src/generated/[0-9]*.jl src/library/[0-9]*.hol; do
        if [[ $path == *.hol ]]; then
            expected="$stage/library/${path##*/}"
        else
            expected="$stage/${path##*/}"
        fi
        [[ -f $expected ]] || rm -f -- "$path"
    done
fi
if [[ $check -eq 1 ]]; then
    echo "generate: complete (check mode)"
else
    echo "generate: complete"
fi
