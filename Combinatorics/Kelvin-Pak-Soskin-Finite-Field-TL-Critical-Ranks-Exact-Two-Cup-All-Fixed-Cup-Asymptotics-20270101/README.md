# Finite-field critical Temperley–Lieb rank laws

At critical input rank t=n−m, the preceding [rank/Gram theorem](https://github.com/blakestone-x/math/tree/d0e088d740d30f48411ce02b73538db3e85c297a/Combinatorics/Kelvin-Pak-Soskin-Temperley-Lieb-Exact-Minimum-Rank-Critical-Gram-Universal-PSD-Classification-20270101) gives an upper link-pattern rank binom(t,m), sharp over infinite fields. This companion resolves the finite-field maximum exactly for two cups and asymptotically for every fixed m≥2.

- **Two cups, every finite field and order:** maximum rank is binom(t,2)−P_q(t), with P_q(t)=0 for t≤2q. For t=2q+(q+1)a+b>2q, 0≤b<q+1, the penalty is (q+1)a(a+1)/2+(a+1)b. Thus the sharp threshold is exactly t=2q. The proof covers binary exceptional cases where a single self-pairing can be degenerate, by explicitly constructing a distinct second factor.
- **Every fixed cup count m≥2:** the limiting maximum-rank proportion is exactly the product over j=0,…,m−1 of (q^m−q^j)/(q^m−1), strictly below one. The proof provides an additive O(t^{m−1}) error and a sharper O(t^{m−2}) lower deficit in the t^m/m! normalization.
- **Stability:** for asymptotically extremal link ranks, projective column directions are asymptotically uniformly distributed in every normalized row-basis chart of either factor, with quantitative error. This transfers the exact prior [Kovačević theorem](https://arxiv.org/abs/2605.23291v2) (November 2026, Corollary 4.1, Eq. 4.4, Theorem 4.4) to the TL rank problem; the projective independence theorem itself is not claimed new.

This is ordinary rank over finite fields, not a PSD assertion. No exact finite-order formula for m≥3 or solution to Pak–Soskin's complexity questions is asserted.

## Files
- `paper.tex`, `paper.pdf`: complete proofs.
- `verify_two_cup.py`, `verify_two_cup.out`: exact two-cup factor/pairing checker, six fields.
- `verify_allm_binary.py`, `verify_allm_binary.out`: direct higher-cup binary diagnostic.
- `VERIFICATION.md`: scope and reproduction instructions.

Both scripts use only the Python standard library.

