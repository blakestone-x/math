# Simultaneous rhombus avoidance in planar quadratic metrics

**Theorem.** Fix $0<\varepsilon<1/2$. For every $n$-point set $P\subset\mathbb R^2$ and any $1\le k\le n^{1/2-\varepsilon}$ positive-definite quadratic forms, there is a subset of size at least $c_\varepsilon n^{2/3}k^{-1/3}$ containing no nondegenerate equal-side parallelogram in any prescribed metric. The constant is uniform in the matrices, including families depending on $n$ and ill-conditioned forms.

The geometric contribution is a cross-metric common-triple bound $\Gamma\le4k^2$: two distinct completions constrain the shared triple by intersecting two distinct nondegenerate conics. This permits a union of good-rhombus hypergraphs to retain the spread-independent-set estimate.

- [Complete proof](proof.md)
- [Independent audit receipts and exact check](audit.md)
- [Exact Python verifier](check.py) (run `python -B check.py`)
- [Standalone LaTeX manuscript](paper.tex) (source only; PDF build unavailable in the current environment)

**Scope and status.** Two independent internal cold proof reconstructions passed, and a separate exact finite computation checked the conic-bound combinatorics. Not a Lean theorem, peer-reviewed result, proven first-priority claim, or resolution of a fresh named conjecture. The single-metric Euclidean case and its proof ingredients are credited to the [existing repository theorem](../Clemen-Fuhrer-RocheNewton-Geometric-Sidon-Rhombus-Free-All-Planar-20261228/README.md). This result concerns simultaneous inner-product metrics, not an arbitrary norm or continuum of metrics.

Primary sources: [Clemen–Führer–Roche-Newton, Geometric Sidon Problems, arXiv:2606.05841v1](https://arxiv.org/abs/2606.05841) (§§2,4,5) and [Guo–Warnke, Semi-random greedy independent set algorithm, 5 June 2025](https://heguo.site/files/papers/ISET.pdf) (Theorems 2 and 5). Two scoped prior-art searches found the Euclidean baseline but no matching simultaneous-family result; priority remains provisional.
