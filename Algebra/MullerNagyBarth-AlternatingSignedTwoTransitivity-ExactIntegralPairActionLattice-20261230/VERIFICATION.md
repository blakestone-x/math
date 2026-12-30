# Verification

Two separate mathematical reconstructions checked the rational dimension bounds, injective coordinate projection, finite local index implications, extension via one-point marginals and augmentation, the 3-cycle argument and the degree-five character obstruction.

The exact finite certificate uses deterministic greedy elimination over F2, F3, F5 and Z/4, an integer determinant and (as an optional redundant check) a Hermite normal form. In degree six the two minor tests show the projected index divides 2·3^19; the exact HNF gives 2·3^18. Degree seven has a full-rank even minor modulo three. The proof uses these finite certificates only; no experimental extrapolation is involved.

Run:
```sh
python3 check.py
```
Requires NumPy and SymPy. See check.out.

The original Müller–Nagy inversion-parity obstruction is Theorem 5 of arXiv:1005.1598. The source Barth arXiv:1602.05164 Section 6 explicitly raises the related remaining alternating-group question. Earlier integral S_n results are credited; the new statement is the relative A_n lattice. Targeted current and historical searches found no matching exact relative index-two classification.
