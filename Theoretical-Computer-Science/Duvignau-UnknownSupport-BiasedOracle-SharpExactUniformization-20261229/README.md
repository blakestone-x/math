# Sharp linear oracle cost of exact uniform sampling from unknown support

For every fixed known atom-ratio bound K>1, exact uniformization from an unknown finite support of size n is possible with O_K(n) draws and requires worst-case expected Ω_K(n) draws, explicitly n(K−1)²/[8K(K+1)]. With no common bias restriction, no nonconstant exact support-dependent law can be generated and worst-case uniform approximation has total variation supremum one. Addresses the bias-correction direction of Duvignau [arXiv:2612.39867v1](https://arxiv.org/abs/2612.39867) §6 in the independent-draw unknown-support model. The upper bound uses the classical Nacu–Peres analytic Bernoulli factory; distinct related approximation question of Eden et al. (APPROX/RANDOM 2023) credited. No priority claim for the classical factory. Two independent internal hard audits, rolling last-90-day source/topic and live registry search provisionally clear.

[PDF manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex)

**Status:** internally audited proof, not external peer review or absolute priority determination.

[Companion sharp approximate threshold and 2023 sample-corrector lower bound](../Eden-Houen-Narayanan-Rosenbaum-Tetek-SampleCorrectors-SharpThreshold-20261229/README.md).

[Lean verification of finite sampling posterior and sharp scalar total-variation bound](Lean-Finite-Posterior/README.md). 13 actual declarations and 26 standard-triplet axiom reports in two fresh pinned builds, standalone importer passed. Literal finite completion-set posterior sums, binomial high/low odds, floor/ceiling short-transcript estimate and finite stopped-mixture linear lower bound under explicit likelihood/uniform-output assumptions are formalized. The arbitrary finite atom-vector one-draw TV upper inequality and scalar sharpness at θ=1/(√K+1) are formalized. Infinite stopping/measure conditioning, guessed-label approximate lower, uniform small-γ Eden argument and Bernoulli factory remain prose; no full formalization claim.
