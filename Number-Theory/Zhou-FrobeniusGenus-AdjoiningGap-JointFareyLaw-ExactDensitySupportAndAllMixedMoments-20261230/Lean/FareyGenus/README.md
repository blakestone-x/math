# Finite Farey genus-decrease formula

This development proves the actual two- and three-generator numerical-semigroup gap formulas used in the joint limit-law paper. It includes Frobenius reflection and genus for two coprime generators, the three-generator L-shaped Apéry reduction, residue bijectivity, counting actual missing integers, and the exact normalized genus decrease `farey_genus` under the stated Farey-cell integer inequalities.

The Frobenius-decrease coordinate, the full Farey partition, joint convergence, density and mixed moments remain in the analytical manuscript.

## Reproduction

Use Lean 4.30.0-rc1 and pinned matching Mathlib. Run `LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh`. Independent clean replay on December 30, 2026: 33 declarations, 66 matching source/import axiom reports.
