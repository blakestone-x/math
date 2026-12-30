# The hardness of b-Coloring parameterized by feedback vertex number

Both **b-Coloring** (exactly the requested number of colors) and **b-Chromatic Number** (at least that number) are W[1]-hard when parameterized solely by feedback vertex number, even on connected simple graphs supplied with a clique deletion set whose removal leaves a forest of trees of radius at most two.

This answers the feedback-vertex-number question in §5 of Jakub Balabán's arXiv:2512.14390 and §1 of the MFCS 2026 paper, negatively unless FPT = W[1]. The reduction uses selective witnesses in height-two item trees and exact palette counts.

- [Paper (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
- [Companion result on distance to cluster graphs](https://github.com/blakestone-x/math/tree/1772962135c0f208b5830d594a4ac2815ab1c1b8/Graph-Algorithms/Balaban-BColoring-ClusterVertexDeletion-W1Hard-20261230)


[Complete graph reduction in Lean](Lean/ExactFiniteReduction/README.md): actual finite exact and at-least decision equivalences, connectedness, clique size, residual acyclicity and component radius bound.
