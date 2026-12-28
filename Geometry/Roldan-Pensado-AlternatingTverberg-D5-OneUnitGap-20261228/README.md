# Alternating Tverberg partitions in dimension five: one-unit gap

**Internally audited partial result.** Source [Roldán-Pensado, *Alternating Tverberg partitions with tolerance*](https://arxiv.org/html/2612.40327v1), Theorem 4 and §5. We give an exact rational moment-curve 44-point separating certificate for d=5,r=6. Thus the previous interval 41≤c0(5,6)≤46 contracts to 45≤c0(5,6)≤46. The source's extension method and tolerance insertion yield simultaneously r(t+8)−3≤c_t(5,r)≤r(t+8)−2 for every r≥6,t≥0. Upper bound is source's theorem; only lower is candidate new. No 45-point realization or proof of impossibility claimed.

[Proof](Proof.md) · [Exact Python checker](check.py) · [Independent BigInt audit 1](Audit-1.md) · [Independent BigInt audit 2](Audit-2.md) · [Director audit](Audit-Director.md).

The source's sign-array SAT 45-row result is not a geometric realization. Our checker establishes strict affine separation with rational polynomials and points after a continuity perturbation. General asymptotic Q3 is already addressed by December 26–27 Infinilux/Cinna Davis work, credited in proof, and not claimed here. Priority provisional; no external peer review.

**Lean verification:** [Actual all-r/t lower theorem](Lean-All-RT/README.md), independently replayed five modules and three standalone importers (57 declarations, 114 axiom reports). Exact rational base, tolerance insertion, arbitrary r extension, actual `convexHull ℝ` and monotone threshold lower verified. Source upper bound remains out of Lean. No 45-point witness/impossibility.
