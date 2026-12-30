# Optimal no-feedback riffle score: complete growing-packet regime map

For an ordered (n)-card deck after (k) independent Gilbert–Shannon–Reeds riffles, put (m=2^k) and (a=n/m). The proofs apply to arbitrary integer (m)-packet riffles, and to every true optimal deterministic guessing strategy, not only a proposed strategy. The following three asymptotic regimes exhaust subsequential limits of (a) when (m	oinfty).

| Regime | Optimal score limit | Moment conclusion | Proven structure |
|---|---|---|---|
| (m	oinfty, a	oinfty) | (X_n/sqrt aRightarrow (|G_1|+|G_2|)/sqrt2), independent standard normal (G_1,G_2) | All positive integer moments converge after scaling | Optimal labels within one of either endpoint mode on all rows; correct endpoint forced away from center. |
| (a	o a_0in(0,infty)) | Unscaled score converges to sum of two independent Poisson edge-process functionals with exact limiting optimal marginal profiles. | All positive integer moments converge | A finite set of edge labels contains every true maximizing guess; exact profile away from finitely many ties. |
| (a	o0) | (X_nRightarrowoperatorname{Binomial}(2,1/2)) | All positive integer moments converge | Uniform first-order expansion of every positional marginal; first/last label uniquely optimal outside any fixed central band. |

## Proofs

- [Growing sublinear base weak and Wasserstein-1 theorem](https://github.com/blakestone-x/math/blob/bf48b5225c1ab5acb89d4d34eb7853bb5bd7cec1/Probability/KrityakierneThanatipanonda-RiffleGuessing-GrowingSublinearPackets-OptimalScore-UniformHalfNormalLimit-20261230/manuscript.pdf); the all-moment strengthening is [this folder's manuscript](manuscript.pdf).
- [Critical linear packet theorem](https://github.com/blakestone-x/math/blob/63506199b756ece9637addd2a577e425c8aa0e93/Probability/KrityakierneThanatipanonda-RiffleGuessing-CriticalLinearPackets-ExactOptimalProfile-PoissonEdgeScoreLimit-20261230/manuscript.pdf).
- [Superlinear packet theorem](https://github.com/blakestone-x/math/blob/e4d02489c76a53c64220631c9d569bfd2139d519/Probability/KrityakierneThanatipanonda-RiffleGuessing-SuperlinearPackets-UniformMarginalExpansion-BinomialScoreAllMoments-20261230/manuscript.pdf).

## Context and limits

The source is Krityakierne–Thanatipanonda [arXiv:2611.04339v1, Section 6](https://arxiv.org/abs/2611.04339v1). The fixed-(m) full half-normal score law and all moments are prior work of [Zixuan He, WRS-P006014-v1](https://worldresearchstate.com/research/papers/WRS-P006014/v/1/) and are **not** claimed here. Earlier Ciucu exact high-shuffle strategy and strategy failures in intermediate logarithmic regimes, Bayer–Diaconis composition/mixing, and earlier finite generating functions are credited. No exact strategy throughout the central band, no first high-shuffle score law under total-variation mixing, and no deck mixing threshold claim. Every included manuscript underwent two independent adversarial mathematical checks; no external peer review or full Lean formalization claimed. Priority remains provisional.
