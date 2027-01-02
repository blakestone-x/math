# Exact numerical quartic cone of ordinary two-by-two nonnegative-matrix polynomial preservers

Theorem 1 of [the source manuscript](https://github.com/blakestone-x/math/blob/89de70e957023ecab459a0ae9c23306127622b1a/Linear-Algebra/ClarkPaparella-BrannanClarkKepler-ExactQuarticNonnegativeTwoMatrixPreserverCone-AllExtremeRays-FiniteQuadraticConjecture61False-20270102/proof.md) is formalized in its actual ordinary matrix interpretation, not merely as a deduction assuming the prior Clark–Paparella scalar characterization.

For `p : Fin 5 → ℝ` the coefficient convention is `p(0)+p(1)x−p(2)x²+p(3)x³+p(4)x⁴`. The function `matEval p A` uses ordinary powers of the actual Mathlib two-by-two real matrix A and scalar multiplication; `MatrixCone p` demands entrywise nonnegativity for every entrywise nonnegative matrix.

The actual theorem `Quartic.matrix_numeric` states that membership is equivalent to the four noncentral coefficient signs and either `p 2 ≤ 0`, or all of:
* `0 < p 2`, `0 < p 4`;
* `p 2^2/(4*p 4) ≤ p 0`;
* `3*p 3*(critical p)^2+8*p 4*(critical p)^3 ≤ p 1`.

The defined `critical p` is the source explicit square-root formula, proved positive and the unique positive solution of the critical quadratic when the applicable signs hold. The complete actual scalar/matrix equivalence `matrix_scalar_iff` is proved directly. Necessity uses literal Jordan and two-cycle matrices. Sufficiency uses ordinary powers through the 2×2 Cayley–Hamilton formula, exact real eigenvalue bounds, and interpolation, treating distinct and repeated roots separately. The scalar inequalities use completion of squares and exact derivative/monotonicity polynomial identities; no imported scalar-preserver theorem is an assumption.

This package formalizes Theorem 1 only; the extreme/exposed classification and finite quadratic obstruction are separate.

Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with the pinned Mathlib build cache. The script checks the exact source manifest, compiles a fresh module, and verifies all 34 source and separate import axiom reports match exactly, standard axioms only.
