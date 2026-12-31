# Matching cuts characterize geometric decomposability near twice the minimum degree

**Status:** independently reconstructed analytic proof; not peer-reviewed.

For a nondegenerate, $d$-vertex-connected geometric graph on $n=2d+k$ vertices with $d\ge k+4$, the paper proves an exact characterization of decomposability whenever the graph has a triangle or a $K_{3,3}$, or either stated numerical seed criterion holds. In particular this is unconditional for $d\ge18$ and $2d\le n\le3d-4$, and for $n=2d+1$, $d\ge5$.

The graph must split uniquely (up to exchanging sides) into two parts of sizes $d$ through $d+k$, linked by a matching of at least $d$ edges. Decomposability holds precisely when the crossing lines are concurrent or parallel. The quotient space of local similarities is then one-dimensional. At $n=2d+1$ the abstract graph is explicitly a $K_d$ linked by a saturating matching to a $K_{d+1}$ with disjoint missing edges among matched endpoints.

- Primary source: [Wang–Yost, arXiv:2612.48201v1](https://arxiv.org/abs/2612.48201v1), specifically Proposition 4 and the following $2d+1$ remark. Their maximum-edge classification is different.
- The seed and greedy extension methods, including the nonplanar $K_{3,3}$/four-cycle mechanism, are explicitly credited to that paper (Corollary 6 proof; Lemmas 1 and 3) and earlier Przesławski–Yost work.
- Earlier classifications of decomposable **polytopes** with very few vertices are not claimed new here; see references. The theorem concerns general geometric graphs and arbitrary edge count in the specified range.

See `paper.tex`, and `VERIFICATION.md`. No unconditional assertion outside the theorem's hypotheses.

[Manuscript PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
