# Proper conflict-free 3-coloring of chordal bipartite graphs is NP-complete

**Status:** independently internally audited; external priority provisional. Exact resolution of Das–Santra's arXiv:2611.08534v1 Section 8 question via a chordal-bipartite-preserving efficient domination reduction. Stronger gap: every constructed instance has optimum 3 or 4 and an explicit PCF 4-coloring; together with the source's k≥4 and k≤2 results, this completes the fixed-palette complexity dichotomy. [Proof](Proof.md) · [audit A](Audit-A.md) · [audit B](Audit-B.md) · [exact small-instance checker](check-small.js). 600-base diagnostic independently replayed.

## Lean-checked actual finite reduction

[Actual PCF3 iff efficient domination, 3/4 gap and bipartition](Formal-PCF-Gadget/README.md) passed fresh root kernel replay of 66 declarations. Chordal-bipartite preservation, input cleanup and complexity transfer remain prose.

## Complete finite graph reduction in Lean

[Integrated chordal-bipartite preservation and PCF3 equivalence](Formal-Complete-Chordal-Bipartite-Gadget/README.md) now includes actual induced cycle projection in addition to earlier finite gadget proof, 91 kernel-checked declarations on fresh replay. Complexity-class transfer and isolate preprocessing remain prose.
