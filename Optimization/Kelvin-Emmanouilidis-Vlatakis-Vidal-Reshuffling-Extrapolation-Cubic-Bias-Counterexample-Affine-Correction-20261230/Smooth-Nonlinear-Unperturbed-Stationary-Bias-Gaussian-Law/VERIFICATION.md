# Verification

Two independent nonauthor analytical reviews passed the global absorbing ball and invariant-law support without a moment assumption, local synchronous contraction, O(γ³) centered variance, full epoch Taylor expansion (including Hessian diagonal/distinct-index probabilities), exact mean coefficients, stationary O(γ²) pathwise coupling to a linear series, centered small-step Gaussian limit, covariance convergence and finite comparison-sign covariance formula.

Prior direct sources checked: Ying–Yuan–Vlaski–Sayed 1803.07964 §IV Eqs. 28, 41, 43 approximate long-term model and §V-A Eqs. 47–53 exact common-Hessian least-squares model. The exact special-case covariance prior is credited. ArXiv 2610.20894v1 Theorem 7 and §5.1 already provide second-order stationary bias and three-level extrapolation for iid SGD, distinct sampling scheme and remainder. The original source fixed-step temporal CLT is not the invariant-law small-step Gaussian limit here.

Scope fixed finite n,d, local C³, global Lipschitz and quasi-strong monotonicity at the root, ordinary unperturbed iid permutations. No Gaussian preprocessing, joint n,γ limit, total-variation convergence, general nonlinear extragradient, temporal CLT, MSE refutation or external acceptance claimed. No numerical experiment or Lean formalization claimed.


Supplementary exact symbolic checker (`check.py`, SHA-256 d6ca4d241068c3305138a016724e26f47d0be3bd6ed5f328c45476092987ec73) replayed successfully: 12 nonlinear fixtures, 456 literal permutations, 72 exact identities. These finite computations supplement, not replace, the analytical proof.
