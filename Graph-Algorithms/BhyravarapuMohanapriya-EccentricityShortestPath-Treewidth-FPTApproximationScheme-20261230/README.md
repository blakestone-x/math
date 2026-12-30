# Eccentricity Shortest Path: an FPT approximation scheme for treewidth

For every connected graph with positive rational edge lengths, a deterministic algorithm returns an **exact geodesic** whose eccentricity is within (1+\varepsilon) of optimum, in time
`2^{O((w+1) log(1+(w+1)/ε))} poly(N)`, where (w) is treewidth and (N) the binary input length.

This answers the FPT approximation direction in the conclusion of [Bhyravarapu–Mohanapriya, IPEC 2026.16](https://doi.org/10.4230/LIPIcs.IPEC.2026.16). Earlier work gave an FPT approximation scheme under feedback vertex number; [Babu et al.](https://arxiv.org/abs/2610.20769v1) establish stronger exact treewidth-parameter hardness and XP algorithms.

The method uses exact shortest-path DAG degree constraints, rounded internal/external distance profiles on a balanced tree decomposition, and a local bipartite matching. The result extends to prescribed endpoint pairs with joint coverage and bounded number of paths, and provides a threshold sandwich for exact counts. No exact treewidth-only FPT algorithm or unspecified-multiple-endpoint FPT scheme is asserted.

- [Paper (PDF)](manuscript.pdf)
- [LaTeX](manuscript.tex)
- [Reproducibility diagnostic](verify.py), [output](verification.log)
- [Verification notes](VERIFICATION.md)
