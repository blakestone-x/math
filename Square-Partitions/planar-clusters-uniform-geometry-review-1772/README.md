# Uniform regularity, connected chambers and pressure in planar clusters

[Read the 23-page paper](clusters.pdf) · [LaTeX source](clusters.tex) · [Bibliography](references.bib)

For a least-perimeter planar cluster of N unit areas, all but at most C√N prescribed labels form **one simply connected, six-sided region each**. The total integral of squared curvature over the interfaces has order √N. With zero exterior pressure, the mean squared deviation from the honeycomb pressure is at most C/√N, and a stronger exponential tail holds.

These are different statements. Curvature measures jumps across interfaces. A sharp lower bound from the outer boundary does not give a matching lower bound for fluctuations of the individual pressures.

## Reading guide

* Pages 1–3 state the results and distinguish them from the connectedness question in [Caroccia, DeMason and Maggi, Remark 1.4](https://cvgmt.sns.it/media/doc/paper/7294/CarocciaDeMasonMaggi_revised.pdf#page=5).
* Pages 4–7 control perimeter and normal-line discrepancy even when a prescribed label has many small pieces.
* Pages 8–15 repair all volume constraints at once, use a signed second variation to exclude small faces, then bound edge lengths and local pressure differences uniformly.
* Page 16 combines the two geometric arguments and proves the curvature bounds.
* Pages 17–22 distinguish stationary from minimizing clusters and derive exponential pressure concentration. Page 23 gives references and links to the detailed proofs.

The proofs use the original notes at these revisions: [metric excess](https://github.com/blakestone-x/math/tree/19f1461113a7c9d2c51657bc2281f0de33cab41b/Square-Partitions/planar-honeycomb-metric-stability-1736), [stationary pressures](https://github.com/blakestone-x/math/tree/8cc3b914bf52037748e07c639dacdee8e70d79b3/Square-Partitions/planar-honeycomb-pressure-concentration-1746), [uniform regularity](https://github.com/blakestone-x/math/tree/b95884665502b1a708742e3d0824dfa3b01fd230/Square-Partitions/planar-cluster-uniform-regularity-1757), [curvature](https://github.com/blakestone-x/math/tree/08e6049a2949c0df06b5e65855fa54f7d1e4f844/Square-Partitions/planar-honeycomb-sharp-curvature-energy-1759) and [exponential pressure tails](https://github.com/blakestone-x/math/tree/8f0fe299aea2d852cfc3f4b214178c1317574bf1/Square-Partitions/planar-minimizers-exponential-pressure-tails-1764). In particular the marked-curve proof, finite-perimeter density argument and scalar weak endpoint proof are incorporated by reference. No numerical simulation is needed.

**Status.** AI-assisted review manuscript, based on internally reviewed proofs. No claim of external peer review, formal verification or priority. The results do not settle connectedness of every chamber, give the numerical cutoff 1/100, prove an absolute bound on all pressures, or determine a unique limiting shape.

## Build

Use a full TeX Live installation with pdfLaTeX, BibTeX, Palatino/Pazo fonts and TikZ. All four figures are vector drawings within the source. From a clean directory containing the two source files:

```sh
export TZ=UTC SOURCE_DATE_EPOCH=1797120000 FORCE_SOURCE_DATE=1
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape clusters.tex
bibtex clusters
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape clusters.tex
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape clusters.tex
```

The review PDF was built with pdfTeX 1.40.26. Fonts and package versions can affect line breaks and binary hashes.
