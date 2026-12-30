# Compact comb: actual metric and quantitative essential-mark obstruction in Lean

This formalization accompanies the [paper](../../manuscript.pdf) on unbounded Carathéodory numbers in two-dimensional CAT(0) unit-square complexes. It constructs the angular tree and clipped cosine-cone metric directly, gives its finite union of unit-square charts as a compact metric subtype, and establishes the arbitrary-size essential-mark obstruction for genuine metric betweenness and closed geodesic hulls.

The principal theorem is `Comb.compact_comb_essential`: for every positive integer m and every proper subset of the m+1 distinct specified marks, the constructed endpoint belongs to the metric-geodesic hull of all marks and has distance at least rad(m) sqrt(2)/2 from every point in the proper subset's closed geodesic hull. The square charts have exact Euclidean distance and are surjective onto the square coordinates. The quantitative radius recurrence is formalized.

The five modules cover the angular metric, cone algebra, actual metric space, directional equality and hull obstruction, and compact unit-square sector union. The source's CAT(0) curvature/dimension gluing theorem and single compact infinite-wedge extension remain analytic arguments in the manuscript, not claims of this Lean package.

## Reproduce

Use Lean 4.30.0-rc1 (commit 714601b) and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, with Mathlib dependencies built. Run:

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```

The script compiles the five sources and their separately importing check files in a fresh temporary directory and compares the exact axiom reports.
