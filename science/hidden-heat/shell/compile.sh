#!/bin/sh
set -eu
# Run from the directory holding the source in a standard TeX Live installation.
pdflatex -interaction=batchmode -halt-on-error Heat-shell.tex
pdflatex -interaction=batchmode -halt-on-error Heat-shell.tex
