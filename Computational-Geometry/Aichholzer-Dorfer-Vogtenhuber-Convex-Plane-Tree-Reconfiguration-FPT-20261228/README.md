# Convex plane tree reconfiguration: bounded edit algorithms

For two plane spanning trees on the same n strictly convex ordered points, deciding whether at most k single edge flips suffice, and finding the flips, takes deterministic $2^{O(k\log(k+1))}n$ time on a word RAM. This holds uniformly for unrestricted flips, compatible flips, rotations and slides, and even labeled edges.

The [GD2025 source](https://arxiv.org/html/2508.15520v1) asks shortest-sequence complexity in Open Question 3. Its existing unrestricted and compatible FPT algorithms are prior; the uniform length-parameter treatment includes rotation and slide and does not settle unparameterized complexity. The [Nichols et al. 2020](https://arxiv.org/abs/1810.02839v2) diameter work is prior for edge-labeled transitions. The additional bounded-edit MSO reduction uses classical Courcelle. No first-priority or external-peer-review claim.

- [Explicit ordered-mark forest DP and bounded-edit MSO](Convex-Tree-FPT.md)
- [Edge-labeled extension](Edge-Labeled.md) · [Precise empty-triangle rotation](Empty-Triangle-Editorial.md)
- [Cold audit](Audit-Hypercube.md) · [Independent director audit](Audit-Director.md) · [Labeled cold audit](Audit-Labeled.md)

Both proof variants passed two distinct internal mathematical reconstructions; the labeled definition clarification has been integrated. No arbitrary nonconvex or unrestricted-round claim.
