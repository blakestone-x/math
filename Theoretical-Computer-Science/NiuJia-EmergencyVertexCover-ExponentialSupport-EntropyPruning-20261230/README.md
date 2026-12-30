# Emergency vertex cover: exponential support in inverse accuracy

For every finite undirected graph with positive rational edge lengths, every feasible emergency-vertex-cover allocation of total budget S can be replaced by one of cost at most (1+ε)S using at most exp(80/ε) stations (0<ε≤1/3). Consequently the optimum with ℓ stations is at most (1+81/log ℓ) times the unrestricted optimum for sufficiently large ℓ, uniformly over graphs and lengths.

The argument prunes residual components by their weighted entropy, then doubles the tolerance on the deferred frontier. It strengthens the exp(O(1/ε²)) support guarantee of the earlier repository PTAS, not the existence of a PTAS. The merge and residual-absorption lemmas of Niu and Jia are credited. Fixed-support enumeration is also their method. The fault-tolerant variant is not treated here.

- [Paper (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification notes](VERIFICATION.md)
- [Exact rational diagnostic](verify.py), [output](verification.log)

Primary sources: [Niu–Jia](https://arxiv.org/abs/2610.19537v1), [Angel et al.](https://arxiv.org/abs/2609.20061). Earlier PTAS: [immutable repository snapshot](https://github.com/blakestone-x/math/tree/21ccc318/Theoretical-Computer-Science/NiuJia-EmergencyVertexCover-PTAS-UniformFiniteSupportCompression-20261230).
