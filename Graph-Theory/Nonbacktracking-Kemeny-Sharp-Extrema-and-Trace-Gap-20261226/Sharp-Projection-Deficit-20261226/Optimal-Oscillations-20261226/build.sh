#!/usr/bin/env bash
# Rebuild the manuscript and render the README figure from the same TikZ.
set -euo pipefail
cd "$(dirname "$0")"
export SOURCE_DATE_EPOCH=1798243200
export PYTHONDONTWRITEBYTECODE=1
python3 plot.py > curve.tex
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
tex() {
  pdflatex -halt-on-error -interaction=nonstopmode -output-directory="$out" "$1" \
    > "$out/transcript" || { tail -50 "$out/transcript"; return 1; }
}
tex paper.tex
tex paper.tex
if grep -E 'Warning|Overfull' "$out/paper.log"; then exit 1; fi
cp "$out/paper.pdf" paper.pdf
for pair in 'figure:residual'; do
  src="$(cut -d: -f1 <<< "$pair")"
  name="$(cut -d: -f2 <<< "$pair")"
  {
    echo '\documentclass[11pt,border=7pt]{standalone}'
    echo '\usepackage[T1]{fontenc}\usepackage{lmodern,amsmath,amssymb,tikz}'
    grep '^\\definecolor' paper.tex
    echo '\begin{document}'
    sed -n '/^\\begin{tikzpicture}/,/^\\end{tikzpicture}/p' "$src.tex"
    echo '\end{document}'
  } > "$out/$name.tex"
  tex "$out/$name.tex"
  pdftocairo -r 240 -png -singlefile "$out/$name.pdf" "$name"
done
pdfinfo paper.pdf | grep -E 'Pages|size'
