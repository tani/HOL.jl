#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
rev=$(<tools/hol-light.rev)
dest=.cache/hol-light
if [[ -e $dest || -L $dest ]]; then
    if [[ ! -d $dest/.git ]] || [[ $(git -C "$dest" rev-parse HEAD) != "$rev" ]] ||
       ! git -C "$dest" diff --quiet HEAD --; then
        echo "Conflicting checkout at $dest; expected pristine $rev" >&2
        exit 1
    fi
    exit 0
fi
mkdir -p .cache
tmp=$(mktemp -d .cache/checkout.XXXXXXXX)
trap 'rm -rf -- "$tmp"' EXIT
git -C "$tmp" init -q
git -C "$tmp" fetch --depth=1 https://github.com/jrh13/hol-light.git "$rev"
git -C "$tmp" checkout --detach FETCH_HEAD
test "$(git -C "$tmp" rev-parse HEAD)" = "$rev"
mv -T "$tmp" "$dest"
