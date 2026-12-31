# Verification

**Status:** the endpoint theorem and sharp exponent, and subsequently the exact prefactor extension, each passed two independent nonauthor analytic reviews. The pooled manuscript incorporates both. No computational experiments or formal proof-assistant validation are needed for these proofs; external peer review has not taken place.

## Base endpoint and exponent checks

- The pointwise support inequality is valid for all nonnegative scalar arguments in both parameter regions, including boundary powers. Sine concavity and the cosine Lipschitz bound establish the strict comparison except at zero and one. The case q/p ≥ 2 follows by a convex power tangent; the other region uses the exponential tangent bound and a derivative estimate when p² ≥ 8.
- The exact nonnegative residual identity with the characteristic-function sample at π/a establishes the ratio inequality and equality support. Normalization fixes the masses of the unique symmetric equality law.
- Gaussian smoothing produces a nonnegative integrable correlation approaching the discrete law, which is itself excluded by integrability. The normalization and moment-restoration construction make every greater ratio feasible.
- Weak convergence of every near-endpoint spectral family follows from tightness, uniform integrability of the p-moment and rigidity of the limiting equality law.
- The residual's strictly positive quadratic behavior at zero controls the local second moment. A uniformly positive central mass and the density supremum at zero then force an integral lower bound of order δ^(-1/2).
- The Gaussian moment expansion holds for arbitrary real powers by a Taylor estimate near each nonzero atom and Gaussian tail control. The central atom is o(ε²) when the power exceeds two; at p = 2 its contribution is included. Continuous moment ratios and the intermediate value theorem yield exact moments for small δ, without assuming monotonicity. The upper estimate matches the divergence exponent.

## Exact prefactor checks

- Quadratic residual coefficients at zero and one are positive and their sum, with the scaling factor, is the displayed L. Combined with growth at infinity, the residual controls squared distance to the three frequency clusters.
- Any near-minimizing sequence with bounded rescaled integral has weak subsequential limits of the three cluster subprobabilities, with masses fixed by the discrete endpoint law. Phase tuning at each fixed scaled time is justified by the uniform first-moment bound obtained from the cluster second moments. It forces the normalized central characteristic function to dominate the modulus of the outer characteristic function.
- The comparison gives central second moment no greater than outer variance (and hence outer second moment), including when the outer conditional law has a nonzero mean.
- Lower semicontinuity of the residual budget is applied first against bounded scaled cutoffs, then by increasing the cutoffs; no unjustified equality of unbounded moments is used.
- The central scaled density is bounded by the rescaled integral because the original density attains its maximum at zero. The bound passes to the weak limit as a measure domination. Gaussian Abel inversion plus the nonnegative limiting characteristic function proves it is integrable. The source universal C₂ bound gives the exact lower coefficient.
- Near-optimal variance-one Schwartz correlation kernels exist by the source Gaussian damping and convolution approximation. Smoothing the discrete law by any such kernel gives the same moment expansion L. Riemann–Lebesgue averaging of the fast oscillation provides the matching upper coefficient; no assumption that the Gaussian is optimal is made.

## Prior and scope

- [Dreier, Statistics 32 (1998), 189–198](https://doi.org/10.1080/02331889808802661) directly states the second/fourth-moment inequality and cos² equality law. The p = 2, q ≥ 4 threshold is a direct interpolation corollary, not a new moment bound. Dreier's 1999 thesis has been identified but its detailed contents were not available, so no unconditional priority assertion for generalized moment bounds is made.
- [Koh–Jhe, arXiv:2612.48498v1](https://arxiv.org/html/2612.48498v1), Theorem 1 defines C₂, Theorems 7–11 treat the triangular p = 1, q = 2 endpoint, Lemma 10 supplies moment restoration, Appendix C.1 supplies Gaussian approximation. All these ingredients are credited. The original finite cube-root coefficient and plateau-width equality are not addressed here.
- [Pinned all-positive-order profile](https://github.com/blakestone-x/math/tree/d537d74a1db13d6da5482ff5e8441a82601484b8/Mathematical-Physics/Kelvin-Koh-Jhe-All-Positive-Spectral-Moment-Orders-Exact-Two-Moment-Profile-20261231) provides the broader moment-profile framework. The exact endpoint and its divergent coefficient here are separate advances; their proof does not depend on q < p+2.
- Targeted recent and older prior searches found the credited specific moment theorem and adjacent characteristic-function literature, not an equivalent general high-order region or exact endpoint coefficient in this screened scope. This remains a provisional priority assessment.

The limiting coefficient is in terms of C₂ as exactly defined in the primary source, not a computed closed-form value. No claim is made outside the two stated parameter regions or about the physical realization of an extremizing fluid.


PDF compiled twice; all eight pages visually inspected. SHA-256 `57939212e917dad7fd0f011445bd7aa5a3bc1703466a0778791352864765564e`.
