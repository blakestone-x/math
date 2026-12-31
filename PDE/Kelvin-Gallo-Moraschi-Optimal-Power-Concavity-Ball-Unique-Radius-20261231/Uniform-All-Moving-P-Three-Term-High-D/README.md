# Uniform high-dimensional power concavity for every moving p

The optimal positive power-concavity exponent of the first Dirichlet p-eigenfunction on a d-dimensional ball has the absolute-uniform three-term expansion

**α = 4ρ − 16ρ² + [64 + 16(2−u)²]ρ³ + O(ρ⁴),**

where u=(p−1)/p and ρ=p/[(d−1)(p−1)]. This holds simultaneously for all finite p>1 when ρ is sufficiently small, with no fixed-p lower bound away from one. The unique minimizing radial parameter obeys y_min=1/2+(2−u)ρ+O(ρ²), also uniformly.

The proof regularizes the radial flux equation at both endpoints of the p-range, establishes uniform stable-branch tracking with differentiated error estimates, uses the exact stationary identity to locate the actual global minimizer, and computes the correction to its location. It is analytic, not a numerical extrapolation.

This includes all fixed p and moving p→∞ or p↓1 with d(p−1)→∞. The finite-crossover and small-c regimes are treated in the earlier [research packet](https://github.com/blakestone-x/math/commit/7c95d79a); they are not reproved here. The p→∞ limiting finite-p exponent is not the optimal exponent of the limiting distance function. No general convex-domain optimization or resolution of the full Lindqvist shape conjecture is asserted.

## Primary sources

- P. Lindqvist, *A note on the nonlinear Rayleigh quotient* (1994), pp. 223–231. Classical ball power-concavity context.
- M. Gallo and R. Moraschi, [Best and worst concavity for the first eigenfunction](https://arxiv.org/abs/2612.48945v1), December 30, 2026, especially §1, Theorem 1.6.
- Rui Chen, [Two-point estimates for the logarithmic p-flux of the first Dirichlet p-eigenfunction](https://arxiv.org/html/2608.29195v2), revised September 5, 2026, §2.2, Lemmas 2.1–2.2. Exact radial-flux equation, origin expansion, and monotonicity are prior and explicitly credited.

The manuscript is in paper.tex. The analytical verification record accompanies it.

