# Growing subpolynomial total communication: exact exponential mesoscopic split

For exponential first-passage percolation with direct communicating types, N epsilon -> infinity but log(N epsilon)/log N -> 0, write Lambda=n_a R_ab, ell=log Lambda. The correct time center is

log n_a + log n_b - log Lambda - log log Lambda.

The centered time converges to G_a + G_b - G (three independent standard Gumbels). The winning crossing weight is independent unit exponential. The endpoint discovery-rank losses, divided by ell, split as (U,1-U) for an independent uniform U; the normalized total hopcount is also independent Gaussian. Exactly one crossing occurs with high probability.

The proof derives a conditional Poisson process of crossing scores with marked intensity e^z dz e^-w dw dv, from an expanding uniform Dijkstra approximation and exact exponential crossing survival.

- [Five-page proof](manuscript.pdf) · [LaTeX](manuscript.tex)
- [Immutable finite-total crossover](https://github.com/blakestone-x/math/tree/f00b76f837b6a92b2041948540af7de04a885487/Probability/DeyKim-FPP-ExponentialCriticalTotalCommunication-ExplicitLogisticPoissonCrossover-20261231)
- Scope: exponential weights, distinct directly communicating limiting types, growing subpolynomial total intertype intensity.
