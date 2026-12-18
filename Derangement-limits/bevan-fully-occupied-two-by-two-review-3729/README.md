# Exact enumeration and bases of fully occupied two-by-two monotone grid classes

[Read the 16-page review manuscript](review.pdf).

This manuscript puts the four exact generating-function proofs and the five basis completeness proofs in one place. It states the scope, explains the cut-complex method, gives all pattern lists in a single signing convention, and links the exact verification records. It credits Atkinson's skew-merged result and the separately established double-chevron enumeration.

The paper is an internally checked review draft, not a journal submission or external peer review. It covers fully occupied two-by-two monotone grids only.

## Build and reproduce

With XeTeX-compatible LaTeX and DejaVu Serif installed, place `review.tex` and `review-body.tex` together; run `tectonic review.tex` (or run `xelatex review.tex` twice). The supplied TeX is directly editable. The corresponding Markdown source and reference BibTeX are included. The manuscript's Verification records section links immutable checker source, exact replays and earlier proof writeups for all eight component packets.

The `3729.sha256` manifest verifies the distributed bytes; independently rebuilt PDFs may differ in metadata or font packaging.
