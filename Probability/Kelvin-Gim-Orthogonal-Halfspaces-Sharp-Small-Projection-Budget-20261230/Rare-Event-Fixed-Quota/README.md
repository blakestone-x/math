# Sharp rare-event recall exponents at all fixed selection quotas

Same-source companion to [the fixed-threshold small-projection-budget result](../README.md), extending the oracle projection model of [Minjung Gim, arXiv:2612.46691v1](https://arxiv.org/abs/2612.46691v1) in a different asymptotic regime.

For any fixed finite collection of Gaussian half-space normals, positive group weights, deterministic common projection of fixed rank, and fixed selection quota `0 < beta < 1`, the optimal conditional miss probability as the common threshold tends to infinity has an exact logarithmic exponent. The key geometric maximin uses discarded subsets of total weight **strictly less** than the quota. This remains correct even at exact subset-sum quotas, where exponentially small selection mass can be reallocated between groups: a planar rotation of the projection proves that such boundary reallocations cannot improve the exponent.

The results also give an exact finite-threshold criterion for perfect recall and a closed-form staircase exponent for equally weighted orthogonal normals. The proof treats arbitrary unequal weights, nonorthogonal or repeated normals, and every fixed projection rank.

Gim's two-group exact phase, groupwise posterior-threshold characterization, Gaussian derivatives and multiple-group common-line objective are prior. The scope is fixed finite geometry and known normals, not the trained-normal minimax problem, growing dimension, group-adaptive projections, varying thresholds or quotas. Novelty is provisional; two independent analytic reviews passed.

- [Compiled manuscript](manuscript.pdf).
- [LaTeX source](manuscript.tex).
- [Verification and prior scope](VERIFICATION.md).
- `python3 verify_boundary.py` (exact rational algebraic diagnostics, not numerical Gaussian-limit proof).


[Compiled manuscript](manuscript.pdf).
