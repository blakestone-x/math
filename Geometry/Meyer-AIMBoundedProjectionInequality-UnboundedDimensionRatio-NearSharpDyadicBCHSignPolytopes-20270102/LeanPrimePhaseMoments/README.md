# Exact odd-prime quadratic-phase moments

Source: [Meyer projection/section manuscript](https://github.com/blakestone-x/math/blob/2a95753c1d284ddf727e8883e9f018033130c55e/Geometry/Meyer-AIMBoundedProjectionInequality-UnboundedDimensionRatio-NearSharpDyadicBCHSignPolytopes-20270102/proof.md).

This standalone Lean companion covers the finite odd-prime quadratic phase block (the prime-dimensional antecedent credited to He). The actual phase on ZMod p is the standard additive character evaluated at a*x^2+b*x. Pair and quartet sum orthogonality, including the two unordered-pair matchings and their intersection, are exact. Theorems prime_second_complex and prime_fourth_complex give the literal second and fourth complex-product moments, before real/imaginary rotation or geometric projection estimates. The latter uses 2 != 0; oddPrime_two_ne_zero proves this for all prime p > 2. No distributional, projection-volume, or asymptotic theorem is asserted by this companion.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh. The direct source run produced 19 axiom reports, standard axioms only, no warnings/errors; build.sh performs a clean modular build and independently compares fresh-import reports.
