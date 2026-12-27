# Upper Clique Transversal is NP-complete on directed path graphs

**Status:** two independent internal mathematical/source audits. Resolves directed-path-graph direction of Jaffke–de Lima–Nikabadi MFCS2026 §5. Exact reduction from known bipartite spanning star forest hardness, dual incidence orientation gives connected output and diameter-six oriented host with positive-length paths at most two edges; optimum 2|V(H)|−γ(H). The original chordal reduction, spanning star forest and dominating set identity are prior Milanič–Uno/Hedetniemi/Manlove. No claim about consistently rooted paths or other source classes. Exact checker replay passed 297 input graphs. Priority provisional; no external review.

[Proof](Proof.md) · [Checker](Checker.js) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Source](https://doi.org/10.4230/LIPIcs.MFCS.2026.99)

[Actual Lean finite graph/clique-transversal/star-forest reduction](Formal-DualIncidence/), separately replayed. NP-completeness and polynomial size remain prose.

## Other source classes: strongly chordal and leaf powers

[Prior-derived polynomial algorithm and full size distribution](Strongly-Chordal-and-Leaf-Powers-Polynomial.md). Farber totally balanced characterization, BCK β-acyclic minimal-transversal counting and leaf-power inclusion are direct prior. Exact clone interpolation and size-preserving witness recovery supply affirmative class conclusions. [Audit A](Strongly-Chordal-Audit-A.md) · [Audit B](Strongly-Chordal-Audit-B.md).
