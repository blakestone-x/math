# Hilbert square unit-radius comparison in Lean

The 52 declarations prove the exact **real iterated integral inequality**

`2*(Real.cosh 1 - 1) < ∫ x in 0..Real.tanh 1, ∫ y in 0..x, density x y`

where `density x y = 4 / ((1-x)*(2+2*x-x^2-3*y^2))`. The proof contains an exact rational polynomial integration certificate, actual interval integrals and continuity, exponential and hyperbolic-function bounds, and the polar tangent coordinate half-difference inequalities and slice-area integral.

The geometric identification of the tangent box and Busemann volume, including the final Fubini passage from slice widths to area, remains in the accompanying prose proof. The separate smooth covariance expansion is not formalized here.

[Lean source](HilbertSquare.lean) · [Independent import check](CheckSquare.lean)

Run `MATHLIB_ROOT=/path/to/mathlib bash build.sh` from this folder using Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Source and import checks match with only standard Lean axioms.
