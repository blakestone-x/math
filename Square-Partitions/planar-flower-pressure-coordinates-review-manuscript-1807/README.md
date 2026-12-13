# Pressure coordinates for strictly stable planar bubble clusters

[Read the 19-page paper](pressure.pdf) · [LaTeX source](pressure.tex) · [Bibliography](references.bib)

Can one use the seven pressures as local coordinates for strictly stable seven-bubble clusters? **No.** In a six-petal flower, the central hexagon can grow continuously at the expense of the petals with no change in any of the pressures. Every member of this family has positive second variation at its own seven fixed areas, modulo rigid motions. This answers the pressure-coordinate question on [page 3 of Frank Morgan’s 2016 preprint](https://arxiv.org/pdf/1605.07423#page=3).

The ambiguity does not require equal pressures. With the petal order fixed, **five** is the sharp local count near this family for nonconstant pressures. An open set of vectors with all pressures distinct admits five regular realizations each. There are also distinct-pressure points where five solutions merge into a single quintic singularity. At such a point even local injectivity fails.

These conclusions are about equilibria. Their area vectors vary. They neither assert global perimeter minimality nor disprove uniqueness at fixed areas, the separate issue in Morgan’s Conjecture 1.5.

## Reading guide

* Pages 1–3 give the examples, the three theorems and the pressure convention.
* Pages 4–8 prove positivity for all compatible area-preserving normal fields and compute the rank of the pressure map.
* Pages 9–11 reconstruct nearby geometries from one scalar equation and reduce the upper bound to six polynomials.
* Pages 12–13 prescribe five simple roots and determine the alternating Hessian signatures on local perimeter branches.
* Pages 14–15 prove the quintic normal form and check the three independent unfolding directions.
* Pages 16–17 prove the real polynomial separation lemma. Page 18 gives an optional independent certificate over the complex numbers, counting distinct projective zeros without a scheme-multiplicity assertion. Page 19 gives references and links to the complete calculations.

The pinned proofs are [strict stability](https://github.com/blakestone-x/math/tree/d6cdfc1c10cf1f7238c7f8f189e10d4a13d00d7d/Square-Partitions/stable-planar-flowers-noninjective-pressure-coordinates-1792), [fivefold overlap](https://github.com/blakestone-x/math/tree/70958bc613e764d252a90d98e4d395136dcf7a28/Square-Partitions/fivefold-planar-flower-pressure-multiplicity-1798), [quintic singularity](https://github.com/blakestone-x/math/tree/b5bc6c5d2dd1c3e1dcd25e5989797675dcfa4353/Square-Partitions/quintic-planar-flower-pressure-singularity-1806) and [independent complex calculation](https://github.com/blakestone-x/math/tree/1db2f7f024df4cd385879e99bfd0ea759e3b599f/Square-Partitions/complex-sixfold-moment-elimination-1804). For Appendix A, run `python3 -IB check.py` with SymPy in the fivefold-overlap directory and compare `replay.txt`. All finite checks use exact arithmetic; they do not sample the range of pressures.

**Status.** AI-assisted manuscript for mathematical review, based on internally reviewed arguments. No claim of external peer review, formal verification or priority. The flower geometry itself has precedents in the foam literature cited in the paper.

## Build

Use TeX Live with pdfLaTeX, BibTeX, Palatino/Pazo fonts and TikZ. All four figures are vector drawings in the source. In a clean directory containing the two source files:

```sh
export TZ=UTC SOURCE_DATE_EPOCH=1797120000 FORCE_SOURCE_DATE=1
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape pressure.tex
bibtex pressure
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape pressure.tex
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape pressure.tex
```

This PDF used pdfTeX 1.40.26. Fonts and package versions can affect line breaks and binary hashes.
