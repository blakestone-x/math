# Exact support of eventual pure phases with arbitrary thresholds and rates

For any finite graph without isolated vertices, positive challenger/influence rates, and heterogeneous thresholds (1\le k_i\le d_i), consider a proposed set (A) of eventual success vertices (complement (S) eventual failures). Compute
[
v_i=p_i a_i\mathbf1_{i\in A}-\sum_{j\sim i,\,j\in A}p_j a_j/d_j.
]
The phase has positive probability from every finite initial state **if and only if**:
- each (i\in A) has at least (k_i) strictly lower-velocity neighbors;
- each (i\in S) has at least (d_i-k_i+1) strictly higher-velocity neighbors.

Ties cannot count: iid count excursions simultaneously reverse all relevant nonconstant gaps; genuinely constant ties still have positive violation probabilities. The sufficiency construction prescribes finite rounds and controls the sum of upset probabilities. Balanced rates always admit a positive-probability phase. Conditional on a realized phase, harmonic random-walk absorption and exponential active garbage decay hold, with exact finite-stabilization criterion.

**Scope** exact support, not almost-sure occurrence at intermediate thresholds, and no universal existence claim for arbitrary unbalanced rates. Prior [all-neighbor networks](https://github.com/blakestone-x/math/tree/fe34658f83e9c586f375f5a7aba8fbd07df4ff16/Probability/HsinLunLi-Competition-AllFiniteGraphs-MaximalIndependentWinners-ExactSupport-PartialDisposal-20261231), [complete graph all thresholds](https://github.com/blakestone-x/math/tree/fe34658f83e9c586f375f5a7aba8fbd07df4ff16/Probability/HsinLunLi-Competition-CompleteGraph-AllVictoryThresholds-ExactCoalitionSize-GarbageLyapunovPhase-20261231) and [balanced least threshold a.s. phase](https://github.com/blakestone-x/math/tree/84d67e02b2649149e5505e7ce1a2cba005220701/Probability/Kelvin-Li-Least-Threshold-Balanced-Finite-Network-Complement-MIS-Harmonic-Absorption-20261231) already cover those settings. Source [Li 2612.48548v1](https://arxiv.org/abs/2612.48548) complete graph all-opponents, asks noncomplete/threshold questions. Exact integer checker corroborates special cases and two illustrative phases (including an unbalanced cross tie and negative active velocity).

Files: paper.tex, VERIFICATION.md, phase_checker.js, phase_checker.out.
