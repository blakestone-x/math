# Exact density and circular triangulation counterexamples

Questions 3 and 6 in Odak–Rollin–Scheele, [GD 2026.15](https://doi.org/10.4230/LIPIcs.GD.2026.15), have the following answers:

- Exact n-vertex two-layer k-matching-planar edge maximum: floor(n²/4) for n≤2(k+1), and (k+1)(n−k−1) otherwise.
- Their proposed circular safe-triangulation theorem is false for every k≥1. In a circular drawing of C_n^(k+1) for odd n≥6k+3, every triangulation has a chord pierced by 2k independent edges. The optimal maximum piercing matching for this drawing is exactly 2k.

[PDF](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Finite checker](verify.py)

Classical ordered-matrix counting and the source biclique construction are credited. We do not assert that 2k suffices for every circular graph, nor solve the source exact pathwidth or treewidth questions.
