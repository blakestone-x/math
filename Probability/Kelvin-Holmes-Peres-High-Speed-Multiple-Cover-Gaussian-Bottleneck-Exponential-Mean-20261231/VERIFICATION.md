# Verification

**Status:** Two independent analytical reviews (non-author) passed the CTMC theorem and proof. This is internally verified mathematical research, not formal theorem-prover or external peer-review certification.

Checks covered:
- exact accelerated occupation-time convention and source definitions;
- solvability of the finite-state Poisson equation, multivariate martingale covariance and bounded-jump functional CLT, including arbitrary fixed starts;
- covariance kernel and nondegeneracy of active Gaussian marginals and pairwise bottleneck differences;
- moving-threshold Gaussian maximum, inactive constraints and continuity of the limiting distribution;
- exact marginal inverse occupation-time compound-Poisson law, independent factors within a single target, classical stationary return-mean identity (no cross-target independence);
- exponential moments of hitting and excursion durations, uniform normalized moment-generating-function bound and convergence of every absolute moment;
- exponential Chernoff concentration for a unique bottleneck, error nonnegativity, bounded second moments, and exact first hitting-time coefficient.

The work is analytic; no numerical check is necessary. The TeX source is supplied; no compilation is claimed at author-packet preparation.

**Source and prior:** [Holmes–Peres, arXiv:2612.04666v1](https://arxiv.org/abs/2612.04666), Theorem 1.2 and Proposition 2.1, are direct prior. The canonical repository already contains the [increasing-convex-order](https://github.com/blakestone-x/math/tree/01b503af6fdcb720eb6a51882aba37cdd49c6d04/Probability/Holmes-Peres-MultipleCoverTimes-StrictIncreasingConvexOrder-20261229) and [target-subset exact-strictness](https://github.com/blakestone-x/math/tree/01b503af6fdcb720eb6a51882aba37cdd49c6d04/Probability/Holmes-Peres-TargetSubsetMultipleCover-ExactStrictness-20261229) papers; both exact manuscripts were checked for overlap. Classical occupation CLT and inverse local time identities are credited, not counted as novelty. The high-speed phase theorem was not located in targeted recent and older searches; priority remains provisional.

The discrete-time triangular-laziness companion is not part of this verified packet.