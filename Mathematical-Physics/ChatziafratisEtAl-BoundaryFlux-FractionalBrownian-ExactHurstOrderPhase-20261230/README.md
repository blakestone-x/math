# A Hurst–order phase diagram for centered quadratic boundary fluxes

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

For causal fractional-Brownian Volterra fluxes with a rescaled kernel whose tail is c t^(1/m−1), write β = H + 1/m. The integrated, centered square has three limiting regimes as the boundary distance x tends to zero:

- **β > 3/4:** centering alone gives a nonzero, non-Gaussian continuous second-chaos limit, with strong mean-square convergence in the uniform norm.
- **β = 3/4:** division by √log(1/x) gives a Brownian limit, with variance per unit time 4m C_R².
- **β < 3/4:** multiplication by x^(m(3/2−2β)) gives a Brownian limit, with variance per unit time 2∫ℝ R(s)² ds.

Here R is the stationary covariance integral and C_R is its large-lag coefficient. Both Gaussian limits are joint with, and independent of, the driving fractional Brownian path.

The theorem applies to all bounded continuous real kernels with the stated nonzero power tail, m ≥ 2, and 1/2 ≤ H < 1. For the linearized KdV and all even-order parabolic half-line equations we derive the transfer kernels and prove the prescribed boundary conditions in mean square. The even-order tail coefficient is 1/[Γ(1/m) sin(π/m)]; the KdV coefficient is 1/Γ(1/3).

The motivating final remark is in [Chatziafratis et al., arXiv:2612.10307v1](https://arxiv.org/abs/2612.10307v1). The Brownian fourth-order critical result, including its variance 32/π, was already proved by [Zixuan He, WRS-P004767-v1](https://worldresearchstate.com/research/papers/WRS-P004767/v/1/paper.pdf); the manuscript recovers it as a consistency check. General quadratic Gaussian limit theory is classical. The extension here is the causal Hurst–order phase diagram and the indicated boundary PDE realizations, not a first fourth-order result.
