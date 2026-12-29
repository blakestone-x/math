# Stiffness barriers for higher-order residual-damped randomized Adams methods

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For three or more interpolation nodes, two strong stability properties fail for the scalar bounded nonnegative residual-damping architecture introduced in [Zhu–Zhang–Wang, arXiv:2612.44467v1](https://arxiv.org/abs/2612.44467).

1. At sufficiently large negative real test parameter, frozen-node instability occurs on a positive-measure interval of random nodes, uniformly over nonnegative damping.
2. Full-companion-state mean-square stiff decay is impossible, even when scalar damping depends on the test parameter under a fixed magnitude cap. A trace identity for independent random companion products forces all old coefficients to vanish in L² if covariance spectral radius tends to zero; distinct interpolation polynomial ratios contradict this.

The source's one- and two-node stable schemes, deterministic classical Dahlquist barrier and earlier stochastic numerical analysis are credited. No general mean-square A-stability impossibility or claim for special exact-start trajectories or other numerical architectures. Two independent audits passed. Run `node checker.js` and `node independent-checker.js` for exact companion and polynomial checks.