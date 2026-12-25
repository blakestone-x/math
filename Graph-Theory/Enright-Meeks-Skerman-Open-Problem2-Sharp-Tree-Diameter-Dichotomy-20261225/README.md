# Enright–Meeks–Skerman Open Problem 2: sharp tree-diameter complexity dichotomy

**Status:** candidate full negative complexity answer (NP-completeness on trees), strengthened to a sharp diameter boundary. Two independent cold audits of the original radius-three reduction and two independent delta audits of the diameter≤5 extension passed. V3 attribution correction credits the original leaf-normalization lemma. Not externally peer-reviewed or Lean-verified. Priority provisional.

Singleton Min-Max Reachability Temporal Ordering is NP-complete on unweighted trees of diameter at most six (radius at most three). For trees of diameter at most five it has an explicit polynomial-time optimum formula (central-vertex/central-edge cases). This resolves the published singleton-tree complexity question and is consistent with the earlier FPT results.

- [Paper PDF](paper.pdf) · [Prior-corrected v3](manuscript.md) · [Exact audited v2](v2-audited.md) · [Exact audited v1](v1-audited.md)
- [Hardness cold audit 1](audit-v1-predual3.md) · [Hardness cold audit 2](audit-v1-predual2.md) · [Diameter delta 1](audit-v2-predual3.md) · [Diameter delta 2](audit-v2-predual2.md)
- [Exact scheduling and reduction checker](check-hardness.py), [diameter-five checker](check-diameter.py): director replay passed 483 gadget cases, 107 schedule DP instances, 20 explicit trees, and all 43 diameter≤5 tree types through 8 vertices
- [Original source Open Problem 2](https://arxiv.org/abs/1802.05905v4)

Proof credits the source Lemma 1 leaf-edge timing normalization, prior exchange model and strong 3-PARTITION hardness. The new contribution is the exact scheduling/deadline reduction and the polynomial central-edge optimum. No unrestricted directed-tree complexity result claimed here.


[Partial formal verification: exact finite scheduling and local star load optimization](formal/README.md). 17 specific declarations checked by author and independent replay; graph semantics and entire NP-hardness proof are not formalized.
