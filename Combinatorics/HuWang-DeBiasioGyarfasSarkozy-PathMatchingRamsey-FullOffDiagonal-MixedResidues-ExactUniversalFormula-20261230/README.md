# Exact formula for all path-matching Ramsey numbers

The manuscript determines every multicolor off-diagonal path-matching Ramsey number for targets p_i ≥ 2.

Write p_i = 3A_i+b_i with b_i in {1,2,3}; let q_i be 1 when b_i=3 and 0 otherwise, r3 = sum(q_i), and S0 = sum(A_i). Write N(d) for the least integer n≥2 with C(n,2)>d. Put

c = max{N(r3), max_i [N(r3−q_i+C(3A_i+b_i−1,2))−A_i]}.

Then R_PM(p_1,...,p_r) = S0+c+ε.

The correction ε is 1 only when either:

- (c,r3)=(6,11) or (7,18), and at least two divisible-by-three colors have A_i≥1;
- (c,r3)=(9,27) or (10,38), and at least two divisible-by-three colors have A_i≥2.

Otherwise ε=0.

The proof uses the exact one-core reduction of DeBiasio–Gyárfás–Sárközy, weighted uncovered-edge bounds with type savings, a forced-overlap inequality for four large supports, and an exact finite certificate for maximum budgets below 50.

The finite checker has no external dependencies:
```sh
python checker.py
```
Expected output is in `EXPECTED_OUTPUT.txt` (3372 budget partitions, 1061 typed configurations, 15 exact support recursions, four feasible cases).

For a separate robustness replay, disable the initial private-vertex pruning:
```sh
python checker.py --no-private-prune
```
This enumerates 694911 budget partitions and 19994147 typed configurations, giving the same 15 exact recursion cases and four exceptions. The full output is in `NO_PRIVATE_PRUNE_OUTPUT.txt`.

The paper credits classical two-color formulas, the DGS reduction and known regimes, Hu–Wang's diagonal result, the [previous diagonal theorem](https://github.com/blakestone-x/math/tree/0d8206ef13641664775817cfd140487611e92ba3/Combinatorics/HuWang-DeBiasioGyarfasSarkozy-PathMatchingRamsey-Problem12-Diagonal3m-AllColors-ExactFourExceptions-20261230), and the [earlier nonzero-residue off-diagonal theorem](https://github.com/blakestone-x/math/blob/2fdaa42346f9e63e76ad6537be92d4db9ccf13cd/Combinatorics/Kelvin-HuWang-Offdiagonal-Path-Matching-Ramsey-Nonzero-Residues-20261230/README.md). The contribution here is the full general mixed-residue formula (including all divisible-by-three off-diagonal lists).
