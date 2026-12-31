# Nonsymmetric pair-star CP rank and alternating defect

For the normalized triple pair-star tensor with two identity pairs, a third invertible square pair S, and central scalar δ, minimum rank 2m requires S symmetric. More generally, if S−Sᵀ has rank 2k>0, then

**2m+1 ≤ CP rank ≤ 2m+k**

over an infinite field of characteristic not two. In particular alternating rank two gives exact rank 2m+1 for every central scalar. The upper bound successively subtracts rank-one matrices, decreasing the alternating rank by two while preserving invertibility, and tunes the last subtraction to obtain a nonsingular isotropic symmetric endpoint.

For the qualifying mixed-digit recursion with q+1 cube side and solvable singleton shifts, the resulting bounds are 2qr+1 ≤ CP rank ≤ 2qr+kr. The k=1 case is exact at r=1; **not** claimed exact at higher r. Singular pair matrices and unsolvable singleton shifts are not covered here. Forest pair graphs are addressed by a separate stronger theorem.

Primary sources credit the ordinary substitution method and earlier skew Coppersmith–Winograd/determinant results: [Landsberg–Michałek 1504.03732](https://arxiv.org/abs/1504.03732), [Conner–Gesmundo–Landsberg–Ventura 1909.04785](https://arxiv.org/abs/1909.04785), [1801.00496](https://arxiv.org/abs/1801.00496). The known determinant rank-five case is not claimed new.

The [immutable symmetric-star predecessor](https://github.com/blakestone-x/math/commit/4c9b7b4068682764ba11293220a6602894c4b950) gives the exact quadratic-form criterion used for the symmetric endpoint.

Run `python checker.py` for exact correction-matrix checks, not CP-rank estimation.

[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md)
