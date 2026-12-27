#!/usr/bin/env bash
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
cd "$src"
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir="$build" paper.tex >"$build/build.log" || {
    tail -70 "$build/build.log"
    exit 1
}
if grep -nE 'Undefined control sequence|Overfull|LaTeX Warning|Package [^ ]+ Warning|^!' "$build/paper.log"; then
    exit 1
fi
cp "$build/paper.pdf" paper.pdf
pdfinfo paper.pdf | grep -E '^(Title|Pages|Page size):'
