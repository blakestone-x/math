# Minimum Sum Coloring Above Maximum Matching is fixed-parameter tractable

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

Mishra, Pawar, Purohit, Roy and Saurabh ask in the conclusion of their [FSTTCS 2026 paper](https://doi.org/10.4230/LIPIcs.FSTTCS.2026.42) whether the minimum sum coloring of a graph can be found within excess k above the lower bound n+μ(G), in time fixed-parameter tractable by k.

**Answer: yes.** Given a simple graph G, maximum matching size μ(G), and k≥0, decide whether a proper coloring by positive integers has total color sum at most n+μ(G)+k in deterministic f(k)poly(n) time, and construct one if it exists.

The main idea is to group the endpoints of a maximum matching into variables with exactly two zero-excess ordinary states and finitely many positive-cost exceptional states. Their ordinary binary constraints are equality/disequality or impossible. A generalized weighted finite-domain CSP theorem, using the established treewidth-reduction framework of Marx–O'Sullivan–Razgon and an exact Boolean parity normalization, gives the algorithm.

Source: FSTTCS 2026.42, LIPIcs 400, 42:1–42:21, [Section 6](https://drops.dagstuhl.de/storage/00lipics/lipics-vol400-fsttcs2026/LIPIcs.FSTTCS.2026.42/LIPIcs.FSTTCS.2026.42.pdf). The constrained-separation machinery is credited to Marx, O'Sullivan and Razgon, [arXiv:1110.4765](https://arxiv.org/pdf/1110.4765), especially Lemmas 2.8, 2.9, 3.9 and 5.4.

No single-exponential parameter dependence is claimed.

- [Subquadratic kernel companion](../MishraPawarPurohitRoySaurabh-MinSumColoring-AboveN-SubquadraticVertexKernel-20261230/README.md)
