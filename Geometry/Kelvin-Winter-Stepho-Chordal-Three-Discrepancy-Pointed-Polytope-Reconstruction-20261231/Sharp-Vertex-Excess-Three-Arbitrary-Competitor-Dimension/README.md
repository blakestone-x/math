# Sharp pointed reconstruction up to d+3 vertices, even across dimensions

A convex d-polytope with at most d+3 vertices is uniquely determined among convex polytopes of any dimension by its labeled edge graph, edge lengths, and vertex distances from an interior reference point. Consequently any counterexample requires n≥max(dim P,dim Q)+4. Stepho's same-day counterexample on nine vertices in dimension five, and his iterated pyramid extension, show sharpness for d≥5.

The proof uses Wotzlaw's older classification of graph complements at Gale dimension two, a five-label path obstruction, a positive-kernel sign argument for four disjoint missing pairs, and dimension-forcing simplex facets plus an affine cross-kernel identity for the other cases. The existing three-discrepancy result is linked immutably. No claim of sharpness below dimension five is made.

- [Winter's source](https://arxiv.org/abs/2302.14194)
- [Stepho's counterexample](https://hexagonmath.org/pdf/2612.12886v1)
- [Wotzlaw's classical classification](https://d-nb.info/994563116/34), Theorem 7.4.2
- [Immutable predecessor](https://github.com/blakestone-x/math/tree/3752974ea7d33ab66177b7d2b81d567917066d81/Geometry/Kelvin-Winter-Stepho-Chordal-Three-Discrepancy-Pointed-Polytope-Reconstruction-20261231)

The proof is analytic. Read paper.tex and VERIFICATION.md. Compile with pdflatex twice; no solver or external code is needed.


[Standalone proof PDF](paper.pdf) · [Verification record](VERIFICATION.md)
