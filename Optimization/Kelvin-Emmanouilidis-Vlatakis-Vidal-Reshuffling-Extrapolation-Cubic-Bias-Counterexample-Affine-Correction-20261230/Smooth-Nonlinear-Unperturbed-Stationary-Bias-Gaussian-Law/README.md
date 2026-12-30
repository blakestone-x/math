# Smooth nonlinear random reshuffling: stationary bias and centered Gaussian law

For ordinary **unperturbed** random reshuffling with fixed finite dataset and dimension, globally Lipschitz components locally C³, and a quasi-strongly monotone average at the root, the small-step invariant law exists uniquely and lies in an O(γ) ball. Its mean has explicit first and second coefficients with O(γ³) remainder; two-level extrapolation cancels only the first term generically, while classical three-level extrapolation cancels both.

Centered stationary fluctuations satisfy γ^(-3/2)(X−E X) ⇒ N(0,Σ₀), with covariance γ³Σ₀+o(γ³) and exact finite permutation covariance in a Lyapunov equation. The Gaussian may be singular. This is an invariant-law small-stepsize limit, not a temporal averaging CLT, and it does not cover Gaussian-preprocessed nonlinear reshuffling or a joint n,γ regime.

Prior [Ying–Yuan–Vlaski–Sayed](https://arxiv.org/abs/1803.07964) studied long-term covariance and exact common-Hessian least squares; [iid SGD Theorem 7](https://arxiv.org/abs/2610.20894v1) already gives second-order stationary bias and three-level extrapolation in the with-replacement setting. The present contribution is the specific nonlinear without-replacement formulas and centered fluctuation theorem. Same-source companion to [Open Problem 9](https://arxiv.org/abs/2612.42798v1), not a broader source theorem refutation. Two independent analytical reviews passed.


- [Complete proof](manuscript.pdf), [exact symbolic checker](check.py), and [verification](VERIFICATION.md).
