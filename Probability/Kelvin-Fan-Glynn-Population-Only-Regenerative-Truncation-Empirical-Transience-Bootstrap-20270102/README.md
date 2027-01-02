# Population-only inference despite empirical transience

This is a research theorem package addressing the exact empirical-transience obstacle in Fan–Glynn [arXiv:2612.43484v1](https://arxiv.org/html/2612.43484v1), Example 1.1. It deliberately replaces the direct empirical stationary estimator rather than claiming that it exists.

- General measurable recursion with bounded rewards: a growing finite-horizon empirical expectation is strongly consistent whenever the population Cesàro expectation converges.
- Known regeneration state: truncated cycle ratio strongly consistent under integrable population cycle length and absolute reward; root-n asymptotic linearity, variance estimation and ordinary iid bootstrap under population stretched-exponential return tails and polynomial reward bounds.
- Source power-law reset-age model: one deterministic schedule, independent of the power exponent, yields pointwise efficient stationary mean estimation in the bounded-score model even when the empirical chain is transient.
- Local impossibility: within positive recurrent laws with individually stretched-exponential return tails, an arbitrarily small total-variation change in the noise law can move the bounded stationary reward by a fixed amount. No uniformly consistent estimator exists on any such neighborhood.

Classical increasing-order U-statistics and the source inference framework are credited. Two internal independent mathematical reviews passed; external priority and acceptance remain provisional. The source author's related unpublished working titles may overlap; no complete public primary texts were located. No general empirical recurrence, unrestricted uniform root-n rate, or uniform confidence interval claim.

See [paper.pdf](paper.pdf), [paper.tex](paper.tex) and [VERIFICATION.md](VERIFICATION.md).
