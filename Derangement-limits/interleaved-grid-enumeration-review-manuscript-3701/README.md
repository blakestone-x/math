# Counting distinct permutations in interleaved monotone grids

The seven-page [expert-review draft](interleaved-grids.pdf) combines the one-giant condensation, tight decorations and signed end-anchor counting theorems. It gives the limiting constants and effective enclosure method with fully interleaved examples. It leaves critical overlapping slopes and generic marked laws outside scope. The author line is intentionally unset; no external submission or peer review.

Rebuild the checked-in TeX with `tectonic --untrusted interleaved-grids.tex` (DejaVu Serif). To regenerate TeX use `pandoc interleaved-grids.md -f markdown+tex_math_single_backslash --standalone --toc --toc-depth=1 --pdf-engine=xelatex -V mainfont='DejaVu Serif' -o interleaved-grids.tex`. `references.bib` records primary references.
