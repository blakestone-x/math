# Sharp sample-correction threshold and uniform lower bound for the 2023 sample-corrector question

For fixed atom ratio K>1, the minimax expected sample complexity of unknown-support uniformization jumps from Θ(1) to Θ_{K,e}(n) when TV error e drops below (√K−1)/(√K+1). In the pointwise-bias model of [Eden–Houen–Narayanan–Rosenbaum–Tětek, APPROX/RANDOM 2023 §1.1](https://doi.org/10.4230/LIPIcs.APPROX/RANDOM.2023.62), for every even n and 0<γ≤1/2, output TV error ≤γ/4 forces expected at least n/10 draws, even with n, indices and uniform reference probabilities revealed. This answers their sample-corrector question negatively in the sample-only actual-hidden-item access model; known-domain index-output and arbitrary item retrieval are distinct, and no uniform-in-γ upper is claimed. Cohen–Fausti sharp single-draw TV and Canonne–Gouleakis–Rubinfeld known-domain correction credited. Two independent internal hard audits on each result; current last-90-day and live registry screening provisionally clear.

[PDF manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex)

[Companion exact upper/lower uniformization theorem](../Duvignau-UnknownSupport-BiasedOracle-SharpExactUniformization-20261229/README.md).

**Status:** internally audited mathematical proof; not external peer review or absolute priority determination.

[Lean verification of finite sampling posterior and sharp scalar total-variation bound](../Duvignau-UnknownSupport-BiasedOracle-SharpExactUniformization-20261229/Lean-Finite-Posterior/README.md). 13 actual declarations and 26 standard-triplet axiom reports in two fresh pinned builds, standalone importer passed. Literal finite completion-set posterior sums, binomial high/low odds, floor/ceiling short-transcript estimate and finite stopped-mixture linear lower bound under explicit likelihood/uniform-output assumptions are formalized. The arbitrary finite atom-vector one-draw TV upper inequality and scalar sharpness at θ=1/(√K+1) are formalized. Infinite stopping/measure conditioning, guessed-label approximate lower, uniform small-γ Eden argument and Bernoulli factory remain prose; no full formalization claim.
