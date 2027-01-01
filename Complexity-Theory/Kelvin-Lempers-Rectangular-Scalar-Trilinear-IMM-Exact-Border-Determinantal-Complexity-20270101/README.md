# Exact rectangular scalar trilinear matrix multiplication in every characteristic

Let the entries of u, M (a by b), and v be independent variables. The ordinary and geometric border determinantal complexity of uᵀMv is precisely a+b+1 for a,b≥3; max(a,b)+2 for min(a,b)≤2 and max(a,b)≥3; and 3 otherwise. All nonzero monomial weights are allowed. The proof works over every field for ordinary complexity and over the algebraic closure for geometric border complexity.

The lower proof combines the prior characteristic-free rational-translation and support-packing theorem with a new layer-cut count and a projective direction obstruction. The exact integer counts force a whole endpoint stripe. The remaining supported affine leaf directions would have to preserve the line spanned by a generic matrix-vector product, which leaves too few dimensions. Explicit affine determinant pencils give all upper bounds.

Ordinary square degree-three equality is already implied by Alper–Bogart–Velasco; the rectangular and border result is the scope of this study. No claim for arbitrary sparse or higher-layer IMM.

- paper.tex: complete proof and primary references.
- VERIFICATION.md: independent analytical reviews and diagnostic scope.
- checker.py: run `python checker.py` with SymPy; verifies finite cut arithmetic and upper determinant identities, not the general lower proof.

Upstream immutable characteristic-free packing proof: https://github.com/blakestone-x/math/tree/8b746fb2af41eb3b545340503ad8f3ad544538af/Complexity-Theory/Kelvin-Lempers-Characteristic-Free-Border-Determinantal-Complexity-Weighted-Matching-Cubics-20270101

