# Both greedy OSPA trajectory mean algorithms can get stuck: exact sharp factors

Internally audited answers to the global-convergence question of Nguyen–Vo et al. §V, IEEE TSP 2026, [arXiv:2504.20391v2](https://arxiv.org/html/2504.20391v2). Neither greedy algorithm is globally convergent in general.

- [Algorithm 1](Algorithm1-SingleTrajectory.md): exact sharp bound (W−w_min)/w_min for the exact inner state solver, unit weights N−1. Strict union local traps attain supremum.
- [Algorithm 2](Algorithm2-MultiObject.md): exact two-observation single-time strict trap for p<c, each observation containing one trajectory. Sharp bound (c/p)^r≤2 for singleton-input families with exact state minimizers and a well-defined monotone implementation. The bound is not asserted for general multi-object samples. [Mandatory pool semantics](Pool-Semantics.md) resolves an indexing/empty-pool ambiguity; the explicit trap is also valid on an allowed literal identity branch.

[Combined Geometry review](Audit-Geometry.md) · [Independent Algorithm 1 review](Audit-Algorithm1-Probability.md) · [Independent Algorithm 2 review](Audit-Algorithm2-Probability.md). Classical Jaccard median prior credited; first priority and external acceptance remain provisional. No Gibbs-sampling claim or empirical tracking-system performance claim.
