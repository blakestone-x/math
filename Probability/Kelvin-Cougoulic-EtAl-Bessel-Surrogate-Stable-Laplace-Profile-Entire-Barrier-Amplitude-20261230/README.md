# Stable stochastic Laplace profiles and Bessel surrogate prefactor

**Status:** two independent internal analytic reviews for each of the two scoped theorems; external proof review and priority pending.

[Full proof](manuscript.pdf) · [Editable LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

The [December 29 Cougoulic–Ferdyan–Motyka–Munier–Sadzikowski paper](https://arxiv.org/abs/2612.46115) proposes an order-one prefactor in the rescaled **Bessel surrogate** of branching Brownian clusters. We establish it as a mixing limit, independent of the original surrogate minimum and minimizer.

The proof provides a general theorem for continuously confining processes whose compact-interval laws are Brownian-absolutely-continuous: the entire rescaled unnormalized local Laplace profile converges in L¹ distribution to two independent exponential BES(3) half-profiles. Both tails are controlled uniformly via Imhof's meander density, and the result localizes to noncompact intervals.

For the surrogate the limiting mass J/2 has the Laplace transform I₀(2√θ)⁻², mean 2 and variance 1. **This distribution identification follows from the prior Salminen–Yor identity**, not a first discovery of the law.

A separate theorem proves an entire barrier-amplitude expansion for smooth nonnegative Bessel barriers, gives exact all-order coefficient formulas, and rigorously recovers the source's already reported first two parabolic coefficients using Cameron–Martin.

Earlier work on local Bessel zooming and special polymer partition-mass and profile limits is credited. Neither result establishes the actual BBM cluster prefactor, a finite-Δ law, or convergence of moments. No claim of external validation.

Compile with `pdflatex manuscript.tex` twice. Proofs are analytical.

