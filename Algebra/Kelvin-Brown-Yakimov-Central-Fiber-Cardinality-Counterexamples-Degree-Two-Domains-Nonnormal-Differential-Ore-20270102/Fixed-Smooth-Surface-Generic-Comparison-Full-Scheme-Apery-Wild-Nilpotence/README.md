# The full normalized comparison scheme: Apéry thickness and exact wild nilpotence

This companion extends the shared-source radical comparison field/genus theorem (immutable predecessor commit 79ded7f166721b4a9f3826b95440663a4d38bc37). The previous paper classified reduced generic branch fields. Here we retain the entire auxiliary normalized comparison scheme, including nilpotents.

- Exact active-face Smith-binomial tensor decomposition with the projected-cone Apéry monomial algebra.
- Exact dimension, local composition length and off-face nilpotence in every characteristic.
- Exact maximal-ideal index in positive characteristic for fields of p-rank one, using Smith exponents and coefficient p-heights.
- Explicit families of all-zero comparison configurations whose nilradical indices grow arbitrarily large with the comparison grid.

These are generic normalized comparison schemes, not ordinary PI-order or actual trace-center fibers. The work does not claim fixed-degree unboundedness, a closed wild-index formula at arbitrary p-rank, or external priority certification. Classical Apéry sets, binomial characters, Frobenius, Smith form, and the earlier projective-plane torsion example are credited.

The proof is self-contained relative to the pinned shared-source comparison construction. Run `python check.py` (SymPy required) for exact independent Gröbner-ideal and dynamic-knapsack diagnostics; `check.json` is the recorded successful run. See the proof and verification notes for scope.
