# Two-additive spanners of all fixed-alphabet Hamming graphs

For every fixed alphabet size q ≥ 2, explicit two-additive spanning subgraphs of the n-fold Cartesian product of K_q have maximum degree O_q(n/ln n). For every fixed integer K ≥ 2, the optimal maximum degree has order n/ln n, with constants depending on q and K. The normalized upper limit is at most 2(q−1) ln(q(2q−1)); the normalized lower limit is at least (q−1)/K. No optimal leading constant or one-additive upper bound is claimed.

This companion extends the [published binary construction](https://github.com/blakestone-x/math/tree/acba406b941602d2c02785ee425252636f767782/Graph-Theory/Kelvin-Nenadov-Sawhney-Sudakov-Wagner-Hypercube-Two-Additive-Spanner-Optimal-Order-20270101) to arbitrary alphabet sizes, including composite q, using cyclic-ring syndromes and full coordinate lines. The finite theorem uses b = qʳ−1 control coordinates and t data blocks, subject to [q(2q−1)]ᵗ ≤ qʳ and n−b ≥ t. It bounds the degree by (q−1)[b + 2⌈(n−b)/t⌉]. Every pair can be routed at exactly Hamming length on data coordinates, with at most two extra control edges.

## Files and reproducibility

- `qary-companion.tex`: complete analytic proof and source credits.
- `qary-companion.pdf`: rendered manuscript.
- `qary-checker.js`: exact finite diagnostic, dependency-free; run `node qary-checker.js` with a modern Node version supporting Array.findLastIndex.
- `qary-output.json`: actual diagnostic output.
- `qary-VERIFICATION.md`: proof-audit scope, prior-art credit and diagnostic details.

The finite tests are corroboration; no extrapolation is needed for the analytic theorem.
