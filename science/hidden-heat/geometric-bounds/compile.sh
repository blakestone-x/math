#!/bin/sh
set -eu
pdflatex -interaction=batchmode -halt-on-error Conduction-and-peak.tex
pdflatex -interaction=batchmode -halt-on-error Conduction-and-peak.tex
