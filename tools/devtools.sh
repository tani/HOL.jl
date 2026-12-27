#!/usr/bin/env bash
# Install the JETLS CLI linter and the Runic formatter into a
# project-local depot. They are development tools, not dependencies of HOL.
set -euo pipefail
cd "$(dirname "$0")/.."

# New files go to the first depot; ~/.julia only supplies already downloaded
# packages and registries, and the trailing ':' adds the bundled depots.
export JULIA_DEPOT_PATH="$PWD/.cache/devtools:$HOME/.julia:"
unset JULIA_LOAD_PATH JULIA_PROJECT

# JETLS is not registered; this is the commit of its 2026-12-09 release.
julia --startup-file=no -e '
    using Pkg
    Pkg.Apps.add(; url = "https://github.com/aviatesk/JETLS.jl", rev = "1be817af54b80c9eca4aaf2ca1d336ad0def24bc")
    Pkg.Apps.add(; name = "Runic", version = "1.13.0")
'
