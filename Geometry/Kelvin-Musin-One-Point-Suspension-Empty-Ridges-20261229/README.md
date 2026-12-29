# Counterexamples to the separate extremal-sphere bound in every dimension

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For every d≥3 there is a generic convex simplicial d-polytope with exactly d−1 globally empty neighboring ridges. This disproves Schatteman's proposed separate lower bound d in every dimension. The new construction for d≥4 lifts the known three-dimensional counterexample iteratively by a controlled Delaunay one-point suspension.

The starting 8-vertex example is [Musin, arXiv:2612.44925v1](https://arxiv.org/abs/2612.44925), explicitly prior. The geometric proof tracks strict hull facets, Delaunay sphere powers, and an anchor vertex preserving the ear-count induction; a final generic perturbation preserves all relevant strict incidences.

No claim that d−1 is the actual global minimum for each d, or a result on the combined empty-plus-full total count. Two independent audits passed. Run `node checker.js` and `node independent-checker.js` for exact finite diagnostics through dimension eight.