# Uniform functional Gaussian limit for all temporal intervals

This companion upgrades the exact density-square variance theorem and overlapping-strip finite-dimensional Gaussian law to an entire compact window of shrinking temporal intervals, with both endpoints moving.

For an interior time and a fixed compact microscopic window, normalize the centered explained conditional mean by the strip scale to the power `−2/3`. The limiting process is a continuous interval-indexed Gaussian field with covariance

**Cov(Gᵢ(I), Gⱼ(J)) = κ ⟨wᵢ, wⱼ⟩ |I ∩ J|^(4/3).**

Here the signed response densities and universal coefficient are from the previously verified exact variance theorem.

The precise topology is ordinary weak convergence in the separable space of continuous functions on the two-dimensional interval-index rectangle for bilinear interpolants on **any deterministic dyadic mesh tending to zero**. Their uniform discrepancy from a jointly measurable bounded-path modification of the actual field tends to zero in probability. This includes every interval in the compact window, not only one nested family.

The proof uses commuting temporal noise projections, an iterated Doob maximal bound and truncated terminal increments, without a uniform fourth-moment increment hypothesis. Classical multiparameter maximal bounds are credited to Cairoli; temporal factorization is due to Himwich–Parekh.

**Scope:** all intervals within a fixed compact microscopic window. No assertion of finite-scale joint continuity, of a Borel realization in nonseparable bounded-function space, or of a change in the original directed landscape's black-noise character.

- [Manuscript](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)
- [Exact density-square parent](https://github.com/blakestone-x/math/tree/6194474c42cd4e6678ebe83f549425c172f852b5/Probability/Kelvin-Himwich-Directed-Landscape-Exact-Temporal-Boundary-Variance-Scaling-20261231/Exact-Interior-Leading-Variance-Density-Square)
- [Overlapping-strip finite-dimensional Gaussian parent](https://github.com/blakestone-x/math/tree/3cfc2f407f880a79f61f8a47506669bde905aff1/Probability/Kelvin-Himwich-Directed-Landscape-Exact-Temporal-Boundary-Variance-Scaling-20261231/Joint-Temporal-Strip-Gaussian-Pair-Time-Field)

