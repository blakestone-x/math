#!/bin/sh
set -eu
pdflatex -interaction=batchmode -halt-on-error Heat-in-three-dimensions.tex
pdflatex -interaction=batchmode -halt-on-error Heat-in-three-dimensions.tex
