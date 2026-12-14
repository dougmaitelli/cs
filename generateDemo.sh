#!/usr/bin/env bash

set -euo pipefail
cd "$(dirname "$0")"

cargo build --release --bin cs
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp target/release/cs demo.tape "$work/"

if [[ ${1:-} == --docker ]]; then
    docker run --rm --user "$(id -u):$(id -g)" -e HOME=/vhs \
        -v "$work:/vhs" ghcr.io/charmbracelet/vhs:latest demo.tape
else
    (cd "$work" && vhs demo.tape)
fi

mkdir -p assets
mv "$work/demo.gif" assets/demo.gif