#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD

# This host has GMP runtime libraries but no system development headers. Keep
# the matching Ubuntu libgmp-dev unpacked in the project cache; never touch the
# host package database or installation prefixes.
if [[ $(uname -s)/$(uname -m) != Linux/aarch64 ]]; then
    echo "tools/setup.sh only supports Linux ARM64 (Linux/aarch64); detected $(uname -s)/$(uname -m). Using the HOL Julia package requires only Julia." >&2
    exit 1
fi
fetch_deb() {
    local package=$1 version=$2 name=$3 sha=$4
    local deb=".cache/debs/$name"
    if [[ ! -f $deb ]]; then
        mkdir -p .cache/debs
        curl -fsSL "http://ports.ubuntu.com/ubuntu-ports/pool/main/${package:0:1}/$package/$name" -o "$deb.tmp"
        mv "$deb.tmp" "$deb"
    fi
    echo "$sha  $deb" | sha256sum -c -
    mkdir -p .cache/deps
    dpkg-deb -x "$deb" .cache/deps
    # The -dev archives contain SONAME symlinks whose targets come from the
    # already-installed runtime archives; link those local SONAME targets so
    # the linker never falls back to the non-PIC static archive in the -dev
    # package.
}
fetch_deb gmp 6.3.0 libgmp-dev_6.3.0+dfsg-2ubuntu6.1_arm64.deb f69fec9640bd3a21d1346aa15867b6f7c66a426a15ff902d29e5fb07e7844294
fetch_deb pcre2 10.42 libpcre2-dev_10.42-4ubuntu2.2_arm64.deb 1081629151e484aa09e77fc74c2f10b86ebc476295da80278f0c78d90b83e96a
depslib="$PWD/.cache/deps/usr/lib/aarch64-linux-gnu"
for soname in libgmp.so libpcre2-8.so; do
    if [[ ! -e $depslib/$soname ]]; then
        target=$(ldconfig -p | awk -v lib="${soname}.0" '$1 == lib || $1 ~ "^" lib "\\." { print $NF; exit }')
        [[ -n $target && -e $target ]] || {
            target=$(ldconfig -p | awk -v lib="$soname" 'index($1, lib) == 1 { print $NF; exit }')
        }
        [[ -n $target && -e $target ]] || { echo "Missing runtime library for $soname" >&2; exit 1; }
        ln -sfn "$target" "$depslib/$soname"
    fi
done
mkdir -p .cache/pkgconfig
for pc in gmp libpcre2-8; do
    sed -e "s|^prefix=/usr$|prefix=$PWD/.cache/deps/usr|" \
        -e "s|^includedir=.*|includedir=$PWD/.cache/deps/usr/include|" \
        -e "s|^libdir=.*|libdir=$PWD/.cache/deps/usr/lib/aarch64-linux-gnu|" \
        ".cache/deps/usr/lib/aarch64-linux-gnu/pkgconfig/$pc.pc" > ".cache/pkgconfig/$pc.pc"
done
export PKG_CONFIG_PATH="$PWD/.cache/pkgconfig:${PKG_CONFIG_PATH:-}"
export C_INCLUDE_PATH="$PWD/.cache/deps/usr/include:$PWD/.cache/deps/usr/include/aarch64-linux-gnu:${C_INCLUDE_PATH:-}"
export LIBRARY_PATH="$PWD/.cache/deps/usr/lib/aarch64-linux-gnu:${LIBRARY_PATH:-}"
pkg-config --exists gmp libpcre2-8 || { echo "pkg-config cannot find cached development libraries" >&2; exit 1; }
printf '#include <gmp.h>\n#define PCRE2_CODE_UNIT_WIDTH 8\n#include <pcre2.h>\n' | cc -E -x c - >/dev/null

export OPAMROOT="$root/.cache/opam"
export OPAMSWITCH=false

bash tools/fetch.sh
rev=$(<tools/hol-light.rev)
checkout="$root/.cache/hol-light"

if [[ ! -e $OPAMROOT/config ]]; then
    opam init --bare --no-setup --yes
fi
# bwrap cannot create namespaces on this host (checked explicitly with both
# installed binaries). Disable only opam's sandbox wrappers; do not change any
# shell startup files or global switch.
if ! bwrap --ro-bind / / --dev /dev --proc /proc --unshare-net /bin/true >/dev/null 2>&1; then
    opam config set-global wrap-build-commands [] wrap-install-commands [] wrap-remove-commands [] >/dev/null
fi

if [[ ! -e _opam ]]; then
    opam switch create . ocaml-base-compiler.5.5.2 --no-install -y
else
    version=$(opam exec --switch=. -- ocamlc -version)
    if [[ $version != 5.5.2 ]]; then
        echo "Existing _opam switch uses OCaml $version; refusing to replace it" >&2
        exit 1
    fi
fi
opam exec --switch=. -- ocamlc -version | grep -Fx 5.5.2

# xdot is an interactive graph viewer unrelated to compiling this stack; all
# compile-time C headers/libraries are staged above. Register that fact inside
# this local switch only.
opam install --switch=. -y --assume-depexts camlp5.8.05.03 zarith.1.14 ledit ocamlfind

if [[ ! -e $checkout/hol_lib.cmt ]]; then
    (cd "$checkout" && OCAMLPARAM='_,bin-annot=1' opam exec --switch="$root" -- make HOLLIGHT_USE_MODULE=1 hol.sh hol_lib.cma)
fi
for file in hol_lib.cmt hol_lib.cma pa_j.cmo; do
    [[ -f $checkout/$file ]] || { echo "Missing upstream build product $checkout/$file" >&2; exit 1; }
done
echo "Upstream pinned at $rev; OCaml $(opam exec --switch=. -- ocamlc -version)"
