# Weighted maximum linear arrangement: EPTAS for trees, bounded treewidth and all fixed-minor-excluded graphs

**Result.** For nonnegative rational edge weights, unrestricted MaxLA admits an approximation scheme whose polynomial exponent is independent of accuracy on all trees, on arbitrary graphs with a supplied bounded-width tree decomposition, and on every fixed minor-excluded class (including planar graphs). The returned arrangement is genuine and capacities are exact, not bicriteria. The algorithm is deterministic.

This answers the second explicit Section XI question of [Al Mamun–Ameen–Sarkar–Islam, arXiv:2612.51032v1](https://arxiv.org/html/2612.51032v1). Both final source questions are thus addressed within their scopes, together with our [exact diameter-five polynomial algorithm](https://github.com/blakestone-x/math/tree/4cb11d9b5538f1fe953d774b34b18aa06feb7e96/Graph-Algorithms/Kelvin-Al-Mamun-Diameter-Five-Tree-Maximum-Linear-Arrangement-Polynomial-Orientation-Threshold-DP-20270101).

The central idea: position discretization, a small weighted-degree separator, product of exact local marginal polytopes sliced by block capacities, and rounding at most k fractional components while repairing the capacities exactly. Treewidth allows the corresponding bag-marginal representation. The minor-free extension uses the classical Demaine–Hajiaghayi–Kawarabayashi edge deletion/width decomposition result. Classical marginal consistency and block-angular LP are explicitly credited.

- paper.tex: complete main proof and citations.
- VERIFICATION.md: independent analytical review, exact source scope, alternative independent derivation summary.

No FPTAS, arbitrary graph/negative-weight guarantee or exact general-tree algorithm is asserted. No absolute novelty or external acceptance claim.

