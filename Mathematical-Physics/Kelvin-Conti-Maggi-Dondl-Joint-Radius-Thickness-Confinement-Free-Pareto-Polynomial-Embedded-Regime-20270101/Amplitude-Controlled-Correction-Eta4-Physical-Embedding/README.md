# Amplitude-controlled membrane correction improves the physical confinement range to order four

This companion strengthens the quantitative joint radius–thickness embedding estimate for the Conti–Maggi elastic confinement problem. Their recent source arXiv:2612.51065v1 proves the optimal logarithmic energy order at each fixed confinement ratio, but embedded estimates have constants depending on that ratio. The first joint companion established an explicit `eta^11` sufficient regime; the full spatial near-chord companion improved it to `eta^5`. Here the sufficient regime is `h/R < c_delta eta^4`, with bending improved from `eta^-10` to `eta^-8`.

For every fixed pointwise near-isometry tolerance 0 < δ < 1, all R > 0, 0 < η ≤ 1/4, and 0 < h < cδ η⁴ R, the theorem constructs a smooth short embedded mid-surface with the physical tangent condition at 2h, and a smooth embedded closed three-dimensional plate into the ball of radius ηR, with derivative distance to SO(3) bounded by δ. Stretching is at most Cδ h²η⁻⁶; bending at most Cδ η⁻⁸(1 + log(R/h)); both plate energy and normalized three-dimensional energy at most Cδ h²η⁻⁸(1 + log(R/h)).

The key is retaining source p. 25's explicitly stated local value increment estimates during the complete exact-pair iteration. Enlarging child admissibility constants to be no smaller than their parent preserves the source weighted residual budget. The global membrane value error is then O(b²/A₀), in addition to gradient error O(b). The prior near-chord inverse bound survives this combination even when the gradient error exceeds the global chord scale. Choosing b ∼ √η, N ∼ η⁻², weak Hessian scale H = O(η⁻³), and smoothing scale h/(R√η) yields the stronger theorem.

Sources and prior contributions:
- Conti–Maggi, [arXiv:2612.51065v1](https://arxiv.org/abs/2612.51065v1), especially (2.19)–(2.25), Lemma 2.14 and p. 25. The local value estimates and membrane construction are prior.
- [First joint confinement companion #1351](https://github.com/blakestone-x/math/tree/65ceda21fc66434e640bac44a3b29095f0b9d8a3/Mathematical-Physics/Kelvin-Conti-Maggi-Dondl-Joint-Radius-Thickness-Confinement-Free-Pareto-Polynomial-Embedded-Regime-20270101).
- [Full spatial near-chord companion](https://github.com/blakestone-x/math/tree/da350f9ec5d234fd0fc1a682fa011164ad95fe8c/Mathematical-Physics/Kelvin-Conti-Maggi-Dondl-Joint-Radius-Thickness-Confinement-Free-Pareto-Polynomial-Embedded-Regime-20270101/Full-Spatial-Near-Chord-Eta5-Physical-Embedding). Its geometric estimates are credited and reused; the capped covariance bound comes from the first companion.
- Conti–Dondl [arXiv:2612.37296v1](https://arxiv.org/abs/2612.37296v1) fixed-ratio lower bound.

The volume obstruction remains order η³, not a sufficient construction. No optimal joint regime, new fixed-ratio logarithmic theorem, or Lean formalization of the stronger quantitative refinement is claimed.
