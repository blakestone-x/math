# Output-linear all-budget fault-tolerant power domination profile DP

Accelerates the December 26 all-budget theorem: for an n-vertex P4-sparse graph and cap Q, all demand profiles and witnesses can be computed in O(nQ) after decomposition, by exact monotone deficit crossings, range readout and compact spider cases. The earlier all-budget result already addressed the original open direction; this is an algorithmic improvement, not first feasibility or fixed-budget solvability. Exact Node checks (1,529 joins,312 spiders,10,000 synthetic profiles) pass. Two independent proof audits; Lean 30 declarations verifies actual numeric join arithmetic and scan bound in two clean pinned builds, not the full graph/spider algorithm or executable runtime.

[Standalone PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Lean verification](lean/README.md) · [Exact checker](check.js)

PDF SHA-256: `95b819f440b4b8ba7e6e35ef86d130d5969ee3f74dd892ee283f56c8b8b7ecdf`.

Substantial AI assistance disclosed.
