# Exact rational quadratic-conic endpoint criteria

The Lean development proves the quartic coefficient identity, arbitrary independent isotropic endpoint criterion for each nondegenerate rational diagonal conic, the three signed-swap rank-three square tests, and the primitive integer ray criterion under an explicit Bezout witness. It includes the actual Fermat cubic lift, the positive w=172 integer polynomial identity for all parameters, and a nonzero rank-three determinant.

The ambient cubic plane/rational-line reduction, elliptic-curve rank argument, and exhaustive positive-base minimum remain in the accompanying manuscript and exact checker.

## Reproduction

Use Lean 4.30.0-rc1 and matching pinned Mathlib. Run `LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh`. Independent clean replay: 56 declarations, 112 matching source/import axiom reports.
