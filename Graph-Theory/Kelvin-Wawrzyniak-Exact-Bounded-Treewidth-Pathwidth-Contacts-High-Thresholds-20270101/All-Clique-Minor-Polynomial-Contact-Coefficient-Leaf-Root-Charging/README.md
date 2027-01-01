# Polynomial contact coefficient for every excluded complete minor

For every t≥3, let d_t be the supremum of e(H)/|V(H)| for K_t-minor-free graphs (half the average-degree parameter). For an arbitrary connected partition into q parts and any m selected vertices, the contact sum satisfies

C ≤ (t−3)m + 2 d_t[(t−3)d_t+1]q.

Thus the coefficient c(t) asked about in Wawrzyniak's Section 5(a), at the already known optimal slope t−3, has the new polynomial upper bound O(t³ log t). Singleton partitions give the known-order lower bound Ω(t√log t). This is not the exact order of c(t) or the exact unrestricted K6 extremum.

**Proof idea:** contract other parts to distinct roots, keep one connected selected part and process the leaves of a spanning tree. Roots that still see the remaining connected part cannot form a (t−2)-clique with the current leaf. A missing-edge count charges excess contacts either to edges freshly created by contracting the leaf into an active root, or to roots that permanently lose all adjacency to the active part. Each root and each created root edge is charged only once.

[Wawrzyniak source (arXiv:2612.49321v1)](https://arxiv.org/html/2612.49321v1), classical Kostochka–Thomason density, source's separate-part contraction and Campbell et al.'s earlier root-edge charging primitive are explicitly credited. Distinct contribution is the connected leaf order, permanent dying-root charging, and direct excess estimate. Earlier [bounded-width](https://github.com/blakestone-x/math/tree/fc3fc7557763e85544aa65a343d73dfff39d9b70/Graph-Theory/Kelvin-Wawrzyniak-Exact-Bounded-Treewidth-Pathwidth-Contacts-High-Thresholds-20270101) and small-order edge-extremal quotient companions are distinct. See paper.tex and VERIFICATION.md.

[PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
