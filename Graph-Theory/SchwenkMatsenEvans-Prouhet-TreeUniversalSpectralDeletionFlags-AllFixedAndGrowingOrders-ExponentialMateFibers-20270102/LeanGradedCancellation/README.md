# Exact graded multiplicative finite-difference cancellation

This companion is an independent formal proof of the graded cancellation mechanism in equation (18) of [the tree universal spectral deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md).

For any commutative rational algebra A, take a formal power series U over A[X] with constant coefficient 1, and coefficient of grading n of polynomial degree at most n. Evaluate X at the integers s=0,...,M. Then the two products of these series with binomial multiplicities, over even and odd M−s respectively, have equal coefficients of every degree n<M. Interchanging parity classes when M is odd gives exactly the same conclusion for s-even and s-odd. The theorem is `TreeSeries.graded_product_cancellation`.

The proof uses a signed product ratio and formal logarithmic derivative (no convergence assumption). Inverse coefficients preserve the degree bound by strong induction. The nth coefficient of the logarithmic derivative has degree at most n+1, so its Mth finite difference vanishes for n+1<M. The ratio then has constant coefficient 1 and all other coefficients of grading <M equal to zero; division by a positive integer is valid in a rational algebra. Multiplying by the negative-parity product gives the claimed equality, with no assumption on the coefficient algebra beyond commutative rational algebra.

This establishes the generic graded cancellation component, not the remaining deletion-label encoding or exponential mate-fiber asymptotics.

Pinned Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
