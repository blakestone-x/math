# Quantitative Rajchman decay for prime-totient laws

A singular probability distribution can still have a Fourier transform that vanishes at infinity. This paper proves that Garcia's prime-pair totient-quotient law does so, with explicit upper bound of order `(log log |t|)^(-2)`, unconditionally for the random model. Garcia's earlier theorem shows all its convolution powers are singular continuous and no finite Fourier L^p norm is possible; the new decay does not contradict that.

The theorem extends to the full joint law of arbitrary finite collections of independent analytic prime kernels, including distinct positive real Jordan-totient powers. Every real scalar projection is either finite atomic (the kernel coefficient maps vanish) or singular continuous and Rajchman, with explicit label-dependent double-logarithmic exponent. General finite-alphabet rare-prime vector laws and all their finite convolutions are carried by Hausdorff-dimension-zero Borel sets. The arithmetic joint limiting law is unconditional for ordinary shifted integers, and conditional on Bateman–Horn for every fixed admissible prime tuple and its fixed admissible arithmetic progressions.

- **[Paper (PDF)](manuscript.pdf)** · [TeX source](manuscript.tex)
- Primary source: [Garcia, arXiv:2612.21505v1](https://arxiv.org/abs/2612.21505), Theorems 1.2–1.3.
- Earlier scalar rare-prime singularity: [Peled–Peres–Pitman–Tanaka, arXiv:1505.06428v2](https://arxiv.org/abs/1505.06428), Theorem 1.4, Remark 5.1.
- Distinct adjacent [repository covariance correction theorem](https://github.com/blakestone-x/math/blob/88d39249fe75f476b8e9e768671dd8c6eae6dfc1/Number-Theory/PrimeFactorCovariances-ExactAffineOmegaMinusOmegaDistinctCorrection-ShiftInterval-20261230/RajchmanAndAllConvolutionPowers/manuscript.tex) already establishes qualitative Rajchman and convolution singularity, with phase t/[p(p−1)], not this rate or the logarithmic totient process.

Analytic proof, no claimed Lean formalization or proof of Bateman–Horn.
