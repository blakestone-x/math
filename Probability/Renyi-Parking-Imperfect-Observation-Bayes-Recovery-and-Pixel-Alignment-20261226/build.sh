#!/bin/sh
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d .paper-build.XXXXXXXX)
export SOURCE_DATE_EPOCH=1798243200
export FORCE_SOURCE_DATE=1
export TZ=UTC
if ! latexmk -pdf -halt-on-error -interaction=nonstopmode -outdir="$out" paper.tex >"$out/build.log" 2>&1; then
    tail -40 "$out/build.log"
    exit 1
fi
if grep -E 'Overfull|undefined references|Citation .* undefined|^! ' "$out/paper.log"; then
    exit 1
fi
cp "$out/paper.pdf" paper.pdf
rm -r -- "$out"
