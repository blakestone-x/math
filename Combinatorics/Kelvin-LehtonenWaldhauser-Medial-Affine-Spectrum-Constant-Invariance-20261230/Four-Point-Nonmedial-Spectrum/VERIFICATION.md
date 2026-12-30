# Verification

Two independent reviewers reconstructed the matrix/address arithmetic, subgroup calculation and prior linear classification.

Each independently evaluated all assignments of values in F₂² to the variables in both pairs:
- Five leaves: 1,024 assignments, 0 equal evaluations.
- Seven leaves: 16,384 assignments, all equal evaluations.
- Total: 17,408 assignments per independent implementation, not a single pooled count.

Both depth-difference lists generate the parity-index-two subgroup (gcd of all 2×2 minors equals two). The proof itself is exact and requires no enumeration. The accompanying independent checker is included for reproduction.

The source Theorem 6.1 covers all linear quasigroups, including over nonabelian groups, and Remark 5.14 gives the subgroup criterion. The only minimality assertion is for affine quasigroups. The companion medial constant-invariance proof is independently audited. Recent and older exact searches did not identify this witness or precise spectrum obstruction; exhaustive priority is not certified.
