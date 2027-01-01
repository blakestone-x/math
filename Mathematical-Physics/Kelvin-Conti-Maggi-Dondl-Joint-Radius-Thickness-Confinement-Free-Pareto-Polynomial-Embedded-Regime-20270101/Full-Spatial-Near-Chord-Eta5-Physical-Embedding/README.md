# Full spatial near-chord separation improves embedded elastic confinement

This companion improves the explicit polynomial joint physical regime in the previously published Conti–Maggi/Dondl confinement result.

For 0<η≤1/4 and every prescribed pointwise three-dimensional near-isometry tolerance δ∈(0,1), smooth embedded disks and three-dimensional embeddings now exist with the stated logarithmic energy bound whenever

**h/R < cδ η⁵**

rather than the preceding sufficient h/R<cδ η¹¹ regime. The uniform estimates are

- stretching ≤ Cδ h²η⁻⁶;
- bending ≤ Cδ η⁻¹⁰(1+log(R/h));
- normalized 3D energy ≤ Cδ h²η⁻¹⁰(1+log(R/h));
- pointwise distance of the deformation gradient from SO(3) ≤ δ.

The main new mechanism is **full spatial chord separation** of the two-wave membrane architecture. Global chords have inverse bound of order η, but sufficiently small image chords have an absolute inverse bound. The spatial height cancels the fast-wave planar shear, and a genuine reversal of the fast-wave slope must expend a definite planar displacement. Both bounds survive the prior absolute membrane correction and mollification. This permits a larger correction scale and a better physical tangent-ball estimate than the earlier triangular planar-projection argument.

The previously established volume obstruction gives the necessary near-isometry scaling h/R≤Cδ η³. The gap between our η⁵ logarithmic-energy sufficient regime and this η³ necessary bound remains open. This paper does not claim the optimal physical phase, nor first mere existence of a confined embedding.

- [Original Conti–Maggi source, arXiv:2612.51065v1](https://arxiv.org/abs/2612.51065v1).
- [Conti–Dondl lower bound source, arXiv:2612.37296v1](https://arxiv.org/abs/2612.37296v1).
- [Immutable joint/free Pareto/physical predecessor #1351](https://github.com/blakestone-x/math/tree/65ceda21fc66434e640bac44a3b29095f0b9d8a3/Mathematical-Physics/Kelvin-Conti-Maggi-Dondl-Joint-Radius-Thickness-Confinement-Free-Pareto-Polynomial-Embedded-Regime-20270101).

The source's absolute membrane correction theorem, fixed-ratio logarithmic confinement, prior normal extension, and the preceding square-wave and capped covariance estimates are credited. The new proof is mathematical, not a new Lean formalization or engineering prescription.
