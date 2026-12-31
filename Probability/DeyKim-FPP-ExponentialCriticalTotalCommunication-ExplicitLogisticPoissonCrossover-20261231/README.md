# Exact exponential finite-total-communication crossover

For dense finite reversible blocks with exponential edge weights, total intertype intensity N epsilon -> c > 0, and distinct directly communicating endpoint types, the optimal path crosses exactly once. It need not use the smallest crossing weight: the winning edge balances crossing cost and two internal logistic fluctuations.

With Lambda=c pi_a Q_ab, the centered passage time converges to G_a + G_b + M, where the two standard Gumbels are independent of the marked Poisson winner M. The exact survival law is

P(M > x) = exp[-Lambda x/(1-exp(-x))],

with continuous value exp(-Lambda) at zero. The winning rank, weight, and internal marks have a joint limiting law; the logarithmically normalized total hopcount is independent standard Gaussian.

- [Five-page manuscript](manuscript.pdf) · [LaTeX](manuscript.tex)
- [Immutable rank-entropy companion](https://github.com/blakestone-x/math/tree/fb5c392453bf0f2038e37481d2d9e36388984d91/Probability/DeyKim-FPP-AllVanishingTotalCommunication-ExactQuotient-RankEntropy-20261231)
- Scope: exponential weights and positive direct limiting transition Q_ab only; other Weibull exponents and indirect-only endpoint communication are not asserted.
