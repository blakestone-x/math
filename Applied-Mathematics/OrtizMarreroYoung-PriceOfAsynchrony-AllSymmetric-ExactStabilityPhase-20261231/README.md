# Exact fixed-delay stability thresholds for real symmetric linear iterations

For a real symmetric stable matrix of synchronous spectral radius λ, with ℓ≥2 coordinate blocks and a single positive remote communication delay, every admissible iteration remains stable exactly when

**λ < ℓ/(3ℓ−4).**

When the block count is unrestricted, every finite partition is stable for λ≤1/3, but a uniform strict bound below one exists exactly for λ<1/3.

The exact finite-block worst delayed radius is obtained for a rank-one perturbation of the lower spectral endpoint. With two or more allowed positive remote delays, the worst spectral radius in dimension n is asymptotic to √(λ/2)n^(1/4). Both results extend to every stable real symmetric spectral interval.

This extends the [positive semidefinite companion](https://github.com/blakestone-x/math/tree/d25c0ac000c5ad6968ba82478c68e4ad6f26ed62/Applied-Mathematics/OrtizMarreroYoung-PriceOfAsynchrony-SPD-ExactOneDelay-SharpDimensionLaw-20261231). The original Price of Asynchrony question is in [§6 of arXiv:2303.11464](https://arxiv.org/abs/2303.11464); the earlier unrestricted negative answer by [TrureTuring](https://www.trureturing.org/research/aksoy-et-al-2023-asynchronous-iteration-spectral-radius-refutation/) is credited.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Complete frozen proof and source scope](freeze.md)
- [Technical checks](VERIFICATION.md)
