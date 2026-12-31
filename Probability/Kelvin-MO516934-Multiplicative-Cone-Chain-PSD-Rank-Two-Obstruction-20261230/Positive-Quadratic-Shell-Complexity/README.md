# Complexity of positive quadratic-shell covariance completion

**Theorem.** Exact rational covariance completion for a variable number of primes is NP-complete even when the data vanish outside degree two, all pure-square shell coefficients equal 1/2, and every other shell coefficient lies in [1/4,1/2]. Every finite strict divisibility chain is positive definite.

The saturated face is exactly a scaled classical sign-correlation cut polytope. A two-anchor affine transformation makes every coefficient positive without changing membership. This transfers Pitowsky's classical NP-complete rational cut/correlation membership theorem to the multiplicative covariance problem.

**Stronger hardness result.** NP-hardness persists under strict unsaturation, with every shell coefficient in [1/4,1/2). Each instance has a uniform positive lower bound ε on all strict chain eigenvalues. This lower bound is input-dependent and may be exponentially small in bit length. The proof uses phase-to-sign rounding and an exact integer facet separation bound.

NP membership is asserted only for the saturated rational language. The unsaturated language is proved NP-hard, not NP-complete; no general variable-rank membership-in-NP claim is made.

This is a complexity companion to the [earlier general negative answer to MO516934](https://github.com/blakestone-x/math/tree/33748088cd789afb47e5fc1a428863b1aea6d0e8/Probability/Kelvin-MO516934-Multiplicative-Cone-Chain-PSD-Rank-Two-Obstruction-20261230), not another resolution of the source question. All claims independently reviewed analytically, classical complexity priority credited, no formal proof-assistant or external peer-review claim.


[Manuscript PDF](manuscript.pdf) | [LaTeX source](manuscript.tex).
