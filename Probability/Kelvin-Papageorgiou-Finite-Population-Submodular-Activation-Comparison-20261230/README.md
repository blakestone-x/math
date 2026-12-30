# Finite-population comparison of cumulative activation

This paper establishes an exact finite-state stochastic comparison for arbitrary directed singleton activation–removal dynamics and adapted competing batch processes subject to marginal activation intensity bounds. The expected value of every monotone submodular utility of the cumulative activated set is bounded by the singleton reference at every deterministic deadline, including absorption.

Applied to the finite gathering model of [Papageorgiou, arXiv:2612.46559v1](https://arxiv.org/abs/2612.46559), it resolves the expected final-size question left open in Section 9, strengthens it to increasing-concave order in every finite population, and gives exact strictness/equality cases. An explicit three-vertex example excludes ordinary stochastic order.

The qualitative diffusion and large-population results, directed epidemic percolation, shortest-path finite-time reachability, live-edge coverage submodularity and concave coverage utilities are credited as prior work. The contribution is the dynamic generator comparison and its finite implication. No peak inequality, real-world calibration or practical intervention claim is made.

Build: `pdflatex manuscript.tex` twice. Run the independent-of-proof exact author diagnostics with `python3 checker.py` (standard library only). See VERIFICATION.md for review scope.

## Stochastic running-peak companion
[Exact singleton criterion for homogeneous finite count chains](Singleton-Peak-Order-Companion/README.md). Related abstract finite-chain stochastic order and counterexample to the variance criterion. Does not settle expected peak.
