# Critical Cauchy trees have an exponential dendron scaling limit

**Status:** independent internal AI-assisted audit PASS; no external peer review or Lean certification. Novelty remains provisional.

This answers the explicit dendron scaling question in Kortchemski's 2023 survey [On random trees and forests, §3.4](https://doi.org/10.1051/proc/202374019), in the stated local Cauchy mass class.

If a critical offspring law satisfies p_k=L(k)/k² for positive slowly varying L, rescale graph distances by b_n/n, where b_n is the known sublinear giant-degree scale. The sampling limit is a deterministic one-point-skeleton dendron with independent mean-one exponential radial distances. The empirical generation-depth law relative to the largest-degree vertex converges to Exp(1), uniformly at the distribution-function level; the root adds an independent Exp(1) hub distance in marked sampling.

The proof uses the established triangular breadth-first and lexicographic path limits of [Addario-Berry, Donderwinkel and Kortchemski (2025), Proposition 3.2](https://ahl.centre-mersenne.org/item/10.5802/ahl.231.pdf), and Kortchemski–Richier's established giant-depth theorem. The new contribution is an exact queue Euler recursion and branch separation argument producing the metric sampling limit. It does not claim general Cauchy domain of attraction without the local mass hypothesis.

[Proof PDF](Critical-Cauchy-Exponential-Dendron.pdf) · [LaTeX](Critical-Cauchy-Exponential-Dendron.tex) · [Internal audit](AUDIT.md)

Compile with pdflatex Critical-Cauchy-Exponential-Dendron.tex; run twice for reference resolution.

