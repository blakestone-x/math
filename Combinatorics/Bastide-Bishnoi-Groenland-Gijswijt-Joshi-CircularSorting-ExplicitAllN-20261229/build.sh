#!/bin/sh
set -eu
export TEXINPUTS=/usr/share/texlive/texmf-dist/tex//:/usr/share/texmf/tex//:
export TEXFORMATS=/tmp/qtransport-science2100-20261228:
export TEXFONTMAPS=.:/usr/share/texlive/texmf-dist/fonts/map//:/usr/share/texmf/fonts/map//:
export TFMFONTS=/usr/share/texlive/texmf-dist/fonts/tfm//:/usr/share/texmf/fonts/tfm//:
export T1FONTS=/usr/share/texlive/texmf-dist/fonts/type1//:/usr/share/texmf/fonts/type1//:
export ENCFONTS=/usr/share/texlive/texmf-dist/fonts/enc//:/usr/share/texmf/fonts/enc//:
pdflatex -interaction=nonstopmode -halt-on-error paper.tex > pass1.txt
pdflatex -interaction=nonstopmode -halt-on-error paper.tex > pass2.txt
