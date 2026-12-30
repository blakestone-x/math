# Exact finite residue averaging and CRT covariance

The Lean development checks the finite arithmetic mechanism used in the companion Saffari–Vaughan paper. It proves the reduced-period residue compression, affine permutation and full-period CRT product identity, bounds the mean discrepancy of the shifted residue indicator by (1/d+d/K), with (d=s/\gcd(L,s)), and bounds covariance for coprime reduced periods (p,q) by ((pq+p+q)/K).

The weighted variance expansion and exceptional-pair bound are also formalized. The number-theoretic estimates for exceptional prime powers and noncoprime pairs, the Dickman limit, and the weak convergence argument remain in the analytical manuscript.

## Reproduction

Run `LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh` with Lean 4.30.0-rc1 and matching Mathlib. The script checks all 30 declarations in the source and in a separate import, and compares their axiom reports. Root replay on December 30, 2026: 30 declarations, 60 matching source/import reports.
