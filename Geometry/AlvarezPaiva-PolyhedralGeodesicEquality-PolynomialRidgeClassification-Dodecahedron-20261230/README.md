# Polyhedral geodesic equality metrics: canonical polynomial ridge decomposition

Every finite semimetric preserving the triangle equalities of a given polyhedral norm has a unique decomposition into bounded-degree polynomial vertex potentials and normalized univariate residuals exactly in Minkowski segment-summand directions of the dual polytope. The exact criterion is edgewise monotonicity. No continuity or metric comparison is required.

The regular dodecahedron has no segment summand, yet an explicit cubic edge construction gives a nontranslation-invariant metric with exactly the original norm's triangle equalities. This contrasts with the separate Thompson-component theorem, where metrics are translation invariant when no segment summands exist.

- [Compiled proof](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)

Source: [Álvarez Paiva, MathOverflow 162901 (2014)](https://mathoverflow.net/questions/162901/geometry-of-the-metric-cone), which asks specifically for the Thompson component of the maximum norm and credits taxicab/hypermetric results. This companion concerns the larger one-way-geodesic-equality class; the related-metric question is treated separately. Classical Hilbert fourth, support functions and polyhedral normal-fan methods are antecedents. No minimality of the polynomial degree bound is claimed.

## Rigidity criterion and algorithm

[Appendix (PDF)](appendix.pdf) · [LaTeX source](appendix.tex): exact two-way equality iff every edge ridge is strictly increasing; a finite cubic linear program decides translation rigidity and an additional finite cone decides scalar rigidity. Every centrally symmetric simplicial dual polytope in dimension at least three is scalar-rigid.

[Lean 4 cubic metric construction](Lean/CubicPotential/README.md): actual metric and nontranslation theorem under the explicit finite graph conditions.
