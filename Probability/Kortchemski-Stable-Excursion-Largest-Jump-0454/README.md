# Moments and two-sided asymptotic expansions of the largest jump of a normalized stable excursion

**Scope:** all three explicit largest-jump questions following Proposition 18 in Igor Kortchemski's paper [Sub-exponential tail bounds for conditioned stable Bienaymé–Galton–Watson trees](https://doi.org/10.1007/s00440-016-0704-6), published p20, also gathered in §5 p36. For every fixed 1 < α < 2, the result gives:

- An absolutely convergent real one-dimensional quadrature for every moment of order p > 1 (no numerical inversion of the CDF).
- Sharp upper-tail asymptotics as the largest jump tends to infinity, with explicit exponential rate, prefactor, and all-order coefficient prescriptions.
- Sharp lower-tail asymptotics near zero, again with explicit prefactor and all-order coefficients.

The normalized largest jump also determines the longest loop length in the stable looptree, and the distribution determines higher limiting maximum-offspring moments in the conditioned-tree model. The proof uses bridge Poisson insertion, a killed resolvent, and rigorous saddle-point expansions.

**Prior work:** The exact exceedance factorial moments, CDF Fourier representation, and point-process Laplace functional already appear in [Janson (2012), equations (19.95)–(19.99)](https://www2.math.uu.se/~svantejs/papers/sj264.pdf). The first moment is known from [Curien–Kortchemski (2014), Proposition 3.10](https://doi.org/10.1214/EJP.v19-2732), whose Remark 3.11 also credits the Janson CDF. Our first-moment calculation independently recovers that prior formula. The new claims concern the higher-moment quadrature and both all-order tail expansions.

- [Proof manuscript PDF](Stable-Excursion-Largest-Jump.pdf)
- [LaTeX source](Stable-Excursion-Largest-Jump.tex)
- [Independent claim-first cold audit](AUDIT.md)
- [Checksums](SHA256SUMS)

**Status:** independent claim-first derivation and full adversarial mathematical audit passed. Targeted literature and public-proof-repository search found no matching higher-moment quadrature or both-tail expansions; priority remains provisional. Not externally peer-reviewed or Lean-certified. Does not claim the adjacent supremum-of-path problem.
