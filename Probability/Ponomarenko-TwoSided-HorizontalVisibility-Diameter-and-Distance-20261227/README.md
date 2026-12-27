# Exact distances in the two-sided sequential nearest-neighbor graph

**Status:** Two independent internal mathematical/source audits of each manuscript passed. Not externally peer reviewed or priority settled.

The [diameter and mean theorem](paper.md) answers Ponomarenko's [2026 §6 item 1](https://arxiv.org/abs/2604.19733v1) for the actual two-sided model, equivalently the iid horizontal visibility graph under reversed marks. Diameter is asymptotic to 3.347610... log n and expected mean distance to (4/3) log n+O(1). The exact constant arises from a two-type branching gap process.

The [typical-distance CLT](typical-distance-clt.md) gives the quenched conditional-in-probability Gaussian limit of distances with variance (20/27) log n and joint finite-sample laws, using an analytic type-count matrix product and independent macroscopic Cartesian cells. Prior horizontal visibility graph literature, including the 2009 mean-distance heuristic and empirical coefficient, Cartesian-tree mechanisms and ordinary branching ideas, is credited. Huang's [2026 paper](https://arxiv.org/abs/2611.29929) establishes local-limit, maximum-degree and boundary-edge Gaussian results, not this metric-distance CLT. No claim for the separate directional fixed-K Conjecture 6.1 or almost-sure conditional CLT.

[Main audit A](audit-a.md), [Main audit B](audit-b.md), [CLT audit A](clt-audit-a.md), [CLT audit B](clt-audit-b.md). Exact exhaustive diagnostics are supplemental, not replacements for proof. Current direct source and conventional prior searches did not establish an identical earlier result; priority remains provisional.
