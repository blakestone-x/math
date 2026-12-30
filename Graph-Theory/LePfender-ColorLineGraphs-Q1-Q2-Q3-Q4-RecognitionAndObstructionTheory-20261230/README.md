# Recognition and obstruction theory for color-line graphs

Four main questions posed by [Le and Pfender (2020), §6](https://arxiv.org/abs/1511.01025) are addressed:

| Question | Result |
|---|---|
| 1. Unrestricted ordinary and proper recognition | Both NP-complete, even maximum degree 93. One reduction works for both. |
| 2. Variable number of colors | Proper k-color-line recognition is NP-complete but deterministic FPT in k. |
| 3. Forbidden induced characterization | Effective finite characterization for every fixed k; minimal obstruction order O(k¹⁰). |
| 4. Minimum number of colors on line graphs | NP-hard; exact identity c_PL(L(H)) = τ(H) on triangle-free subcubic root graphs. |

The characterization in Question 3 is an effective finite enumeration with an explicit size bound, rather than a short manually listed family. The related separate question on bridgeless cubic graphs is not claimed here.

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Diagnostic](verify.py) · [Verification](VERIFICATION.md)

## Formal rigidity and lift

[Lean 4 exact-one characterization, actual proper-root construction and Latin lift](Lean/ExactOneRigidity/README.md).

## Sharp degree boundary and cubic graphs

[Companion theorem](../LePfender-ColorLine-SharpDegreeThreshold-SubcubicFormula-PlanarBridgelessCubicOptimum-20261230/README.md): polynomial unrestricted recognition up to maximum degree three, NP-complete at degree four even for planar bridgeless graphs, and exact common subcubic color count with sharp cubic extrema.
