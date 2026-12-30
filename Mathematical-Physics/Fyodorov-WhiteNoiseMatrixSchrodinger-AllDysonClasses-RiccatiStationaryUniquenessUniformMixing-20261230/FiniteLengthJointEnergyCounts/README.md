# Joint finite-length spectral counts in all Dyson classes

[Read the 8-page manuscript](manuscript.pdf).

This paper supplies an exact finite-length generating-function operator for Dirichlet eigenvalue counts of the matrix white-noise Schrödinger model in [Fyodorov, arXiv:2611.21067v1](https://arxiv.org/abs/2611.21067v1), §13. At every fixed real energy it gives a strong law and a functional Gaussian fluctuation limit with strictly positive variance. For any finite set of distinct energies driven by the **same** matrix disorder, it proves simultaneous compact transfer mixing and a joint Brownian limit with strictly positive definite covariance, without assuming independent counts.

All three Dyson classes (real, complex, quaternionic) and all positive integer matrix sizes are covered. The proof uses standard deterministic matrix oscillation theory and a smooth approximation of the distribution-valued potential, global angle lift, energy-polynomial Lie algebra separation, genuine joint control accessibility and a compact-state corrector. Exact prior references and the existing complex-class free-fermion formula are credited.

This is a tilted-semigroup operator formulation, not a closed finite-length probability distribution. It does not solve an infinite-dimensional energy-indexed fluctuation problem or give a uniform rate as energy spacings collapse. The underlying rigorous stationary real transfer is separately available at immutable [revision 992efac](https://github.com/blakestone-x/math/tree/992efac2c24d6bf30331e4f4d9e217de306b71af).

See [verification](VERIFICATION.md). Analytical proofs, not Lean-formalized or independently peer-reviewed by humans.
