# Exact strong rectangular-grid threshold for unweighted caterpillar PCGs

For positive m,n, the strong product of paths P_m and P_n belongs to Cat-PCG exactly when min(m,n)≤2. The two-row construction is explicit, and the nine-vertex king grid has no possible difference-label order, independently of the label span or interval.

This answers Problem 3 of [Antony–Lafond–Monti–Sinaimeri, arXiv:2610.14681v1](https://arxiv.org/abs/2610.14681v1). The source's characterization, twins and betweenness obstruction are credited. No general recognition or minimum-obstruction claim.

- [Three-page proof](manuscript.pdf), [editable TeX](manuscript.tex)
- `python3 checker.py`: primary phase-based prefix enumeration.
- `node independent-checker.js`: independent forbidden-quadruple prefix enumeration.

Two independent cold mathematical reviews passed. Provisional priority gate cleared; no external peer review or full formal theorem-prover claim.


[Complete finite direction-order obstruction in Lean 4](lean/README.md) now kernel-verified; full graph-label bridge remains prose.
