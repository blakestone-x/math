# Exact nonnegative unbiased mean factory characterization on every closed polyhedron

**Status:** candidate coherent full generalization of the earlier Jacob–Thiéry 2015 conjecture disproof, independently checked by two mathematical reviewers (fresh worker and director). Novelty provisional, not externally peer-reviewed or Lean verified; not a second original conjecture resolution.

Given iid integrable vectors in a known nonempty closed polyhedron D, the exact admissible class is finite nonnegative lower-semicontinuous targets that are monotone in recession directions and obey polynomial lower bounds in positive facet slacks of minimal active faces. Lineality directions are ignored. The result covers all nonrectangular unbounded polyhedra, bounded polytopes, affine subspaces and degenerate cases, and yields a measurable factory with input-law-independent finite expected sample count. Proof uses Borel vertex/ray representation, integrable clipping, Hoffman error bound for monotone continuous approximants, and positive Bernstein residuals.

Prior: the continuous bounded-polytope existence case follows from Paes Leme–Schneider Theorem 5.2 via normalized slack coins; their face-monomial and positive residual mechanism is explicitly credited. Minkowski–Weyl, Hoffman, Jacob–Thiéry contamination and countable sum closure are prior. Distinct new candidate scope: lsc, arbitrary unbounded nonrectangular support, recession monotonicity, and finite expected input count. No estimator variance or computational-time guarantee, no nonpolyhedral claim.

- [Exact audited proof](manuscript.md)
- [PDF](paper.pdf)
- [Fresh mathematical audit](audit-predual.md)
- [Director proof and primary-source audit](audit-director.md)
- [Exact rational regression](check.py): run with Python 3.
