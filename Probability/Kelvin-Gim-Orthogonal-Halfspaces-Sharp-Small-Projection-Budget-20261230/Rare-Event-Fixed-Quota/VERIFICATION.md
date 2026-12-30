# Verification and prior scope

## Analytic review

Two independent nonauthor analytic reviews independently reconstructed and accepted the following:
- Conditional Gaussian posterior threshold reduction for every rank and group correlation, continuity at singular endpoints and attainment by compactness.
- Exact finite-threshold perfect-recall criterion via the maximum weight of normals captured in a subspace, including repeated normals and equality at the required quota.
- Conditional Gaussian tail exponent for varying correlations with nonsingular limit, using the normal Mills ratio and a conditional slab of width 1/z.
- Strict-subset construction and compact-subsequence converse, with exact subset-sum quota boundaries controlled by a released-mass exponent. Cases of zero release, release exponent greater than one or infinite, and singular correlation or unit release exponent were checked explicitly.
- Closed scalar crossing bound and the geometric midpoint rotation that reduces every exact quota boundary to a strictly smaller discarded subset.
- Orthogonal uniform-weight staircase via the trace inequality and real Schur–Horn, including integer quota boundaries.

## Exact diagnostic

Run `python3 verify_boundary.py` with standard Python. The checker was executed successfully:
- 80 rational quarter-circle points;
- 6,400 ordered pairs;
- 211,200 rational grid comparisons of scalar boundary maxima;
- 3,160 exact interior crossing equalities;
- 80 perfect-target formulas;
- 68,640 exact orthogonal-budget derivative comparisons, including 96 zero equalities.

These are finite algebraic diagnostics using rational arithmetic; they do not establish the Gaussian tail theorem or exhaust arbitrary geometries. The rigorous proof is analytic. The independent reviewers did not claim a separate numerical replay.

## Prior and limitations

Primary source: [Gim, arXiv:2612.46691v1](https://arxiv.org/abs/2612.46691v1), Section 2, Theorem 2.1, Equation (2.2), and the subsequent Symmetry paragraph. The two-equal-group fixed-line phases (including half-quota), posterior decision rule, and general multiple-group common-line objective are explicitly prior. The Gaussian correlation derivative is classical [Plackett 1954](https://doi.org/10.1093/biomet/41.3-4.351), and the real Schur–Horn theorem is classical.

Targeted searches of the recent and older mathematical literature found related Gaussian extreme-value calculations and the source model, but no exact equivalent of the arbitrary finite-rank, all-fixed-quota optimized exponent. This is a provisional priority assessment, not a claim of exhaustive novelty. There is no external peer review.

The result is a distinct rare-threshold companion to the fixed-threshold small-rank-density result on the same source. There is no claim about the trained-normal minimax threshold, stochastic or group-adaptive projections, growing group count/dimension, distinct group cutoffs, or quota paths depending on threshold. General exact finite-threshold optimization is not claimed beyond the criterion for perfect recall.

Release replay of retained diagnostic reproduced the reported counts; these are not additional independent fixture counts.
