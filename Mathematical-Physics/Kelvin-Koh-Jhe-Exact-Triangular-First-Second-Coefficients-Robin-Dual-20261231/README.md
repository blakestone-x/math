# Exact first and second coefficients at the triangular endpoint

This resolves the explicit leading-coefficient question left open in Section 4.5 of [Koh–Jhe, arXiv:2612.48498v1](https://arxiv.org/html/2612.48498v1), and determines the next term as well.

For the entire nonnegative correlation class, normalize the first absolute spectral moment to one. Set `δ = m₂ − 3/2 > 0` and `b = (9δ/2)^(1/3)`. The optimal integral satisfies

**V(3/2 + δ) / π = 1/3 − b/9 + b²/9 + O(δ).**

In particular, the exact leading coefficient of `π/3 − V(3/2 + δ)` is `π / 162^(1/3)`. The exact probability-root restricted profile from the source is closer than previously established to the unrestricted optimum: its gap is at most `O(δ)`, although the source proves a strict gap at each positive deficit.

The proof builds a globally valid Fourier-positive mollified dual using Dirichlet–Robin eigenfrequencies, exact first-reflection positivity, and far-field quadratic domination. A central averaging/cusp cancellation controls the smaller second-order error.

**Prior credit:** the exact hyperbolic probability-root family is Koh–Jhe's Appendix D.3 theorem, not a new classification. Classical Robin Green-function and delayed-reflection techniques are credited to Bondurant–Fulling, and spectral sum methodology to Grebenkov.

**Scope:** the full abstract nonnegative correlation cone and its endpoint expansion; not a finite-deficit equality, an unrestricted minimizer classification, a plateau-width resolution, or a physical Hamiltonian realization.

- [Manuscript](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)

