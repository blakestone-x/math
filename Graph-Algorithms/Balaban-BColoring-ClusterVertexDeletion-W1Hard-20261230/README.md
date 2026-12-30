# The hardness of b-Coloring parameterized by distance to cluster graphs

Both **b-Coloring** (exactly the requested number of colors) and **b-Chromatic Number** (at least that number) are W[1]-hard when parameterized solely by the vertex-deletion distance to a cluster graph, even on connected simple graphs supplied with a modulator inducing a clique.

This answers the cluster-modulator FPT question in §1 of Jakub Balabán's *Finding b-Colorings Using Feedback Edges* (MFCS 2026, Article 36), negatively unless FPT = W[1]. The separate feedback-vertex-number question is not addressed.

The proof reduces Exact Unary Bin Packing using witness saturation and exact neighborhood sizes at the modulator.

- [Paper (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification and source checks](VERIFICATION.md)


[Companion: feedback vertex number and deletion to radius-two forests](../Balaban-BColoring-FeedbackVertexNumber-W1Hard-RadiusTwoForestDeletion-20261230/README.md) answers the other open parameter question negatively.
