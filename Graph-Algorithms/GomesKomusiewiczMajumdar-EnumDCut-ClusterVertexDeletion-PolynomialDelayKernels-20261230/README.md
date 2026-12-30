# Polynomial-delay enumeration kernels for bounded-degree cuts

This extends the [earlier matching-cut kernel (December 24)](https://github.com/blakestone-x/math/blob/81aab2118eb4d0891b5f925a9873f64cb477250b/Graph-Theory/Gomes-Juliano-Martins-dos-Santos-Enum-Matching-Cut-Cluster-Kernel-20261224/paper.tex) to every fixed d≥2, resolving the bounded-degree cluster-vertex-deletion parameterization question of Komusiewicz and Majumdar (SOFSEM 2026). The d=1 theorem is recovered, not claimed anew. The kernel is induced, with O_d((k+1)^(d+2)) vertices, and cubic for matching cuts. A small witness of a missing free placement makes every overlooked clique safely extendible under any valid compressed cut; capacity-aware backtracking lifts exact, nonempty, disjoint fibers with polynomial delay.

- [Manuscript (PDF)](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Exact diagnostic](verify.py), [output](verification.log)
- [Verification and prior-art record](VERIFICATION.md)

Sources: [Gomes et al., IPEC 2024](https://doi.org/10.4230/LIPIcs.IPEC.2024.25), [Komusiewicz–Majumdar arXiv:2308.01286v6](https://arxiv.org/abs/2308.01286), [Golovach et al. STACS 2021](https://doi.org/10.4230/LIPIcs.STACS.2021.37). The theorem is for all crossing edge sets, not their inclusion-minimal or maximal versions or matching multicuts.
