# Random global seeds in hierarchical percolation

This resolves the finite-volume threshold and critical-exponent questions in the shared-level random-seed model of [Alves–Baldasso–Moreira–Teixeira, Section 12, Open Problem 4](https://arxiv.org/abs/2606.11503), with an essential distinction between two composition orders.

- **Literal chronological edge replacement:** when the seed fixed points differ, crossing probabilities almost surely oscillate from zero to one at every density strictly between the extreme fixed points. The finite-volume threshold has a stationary nonatomic limiting distribution, not an almost-sure limit.
- **Reverse (outer-layer) coupling:** the same finite-volume distributions have an almost-sure random critical threshold, with deterministic subcritical and supercritical logarithmic rate exponents.
- **Both orders:** moving threshold-window widths shrink with the same almost-sure Lyapunov exponent. The annealed literal crossing tends uniformly to the CDF of the reverse random threshold.

The proof combines known Russo–Poincaré strict logit expansion for seed reliabilities (Neroli, 2026) with contraction theory for iterated random functions and exact metric/cut products. The result concerns finite-volume crossing under globally shared iid seed choices; it does not claim an infinite-volume percolation threshold or every cluster exponent.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Technical audit and literature record](VERIFICATION.md)
