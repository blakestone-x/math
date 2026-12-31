# First-passage percolation at vanishing intertype communication

For dense finite reversible blocks, suppose intertype transition rates scale as epsilon, epsilon log N tends to zero, and log(1/epsilon)/log N tends to alpha < 1. Between distinct directly communicating types, the extra passage-time delay is

log(1/epsilon) - log(log(N epsilon)) + log(theta pi_b / Q_ab).

The centered limit remains the unmarked mean-field law, independently of the normalized Gaussian hopcount. In full-path total variation, the passage uses exactly one intertype jump, at a uniformly random hop index in the fraction window [alpha/(1+alpha), 1/(1+alpha)]. For polynomial weakening this window is strictly interior: early branching mutations must be excluded before the limiting law is taken.

- [Five-page proof](manuscript.pdf) · [LaTeX source](manuscript.tex)
- [Immutable earlier closing-gap parent proof](https://github.com/blakestone-x/math/tree/db812106b8f6e37c46566aaeb8a7d034a8eeecd1/Probability/DeyKim-FPP-ClosingSpectralGap-FiniteBlock-CriticalTypeBridge-20261231)
- Primary source: [Dey and Kim, arXiv:2611.17234v1](https://arxiv.org/abs/2611.17234).
- No assertion for alpha >= 1 or indirect-only limiting communication.
