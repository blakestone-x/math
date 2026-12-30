# Formal nearest-neighbor obstruction in arbitrary metric spaces

This module proves the full indexed-array metric theorem in the [parent paper](../../README.md). The arrays need not be injective. It constructs actual nearest minima and ordered-pair counts, proves the finite covering injection and fiber pigeonhole jump, and derives the exact 1/(4K) uniform-error bound for every continuous target vanishing at zero.

The main declarations are `quantitative_cover_obstruction`, `quantitative_growth_obstruction`, `uniform_from_pointwise`, and `nearest_types_right_limit`. The last theorem proves actual K_N → ∞ from positive-radius pointwise convergence and the target's right limit zero, with continuity on the positive half-line. Specialized torus and repeated-site-discarding corollaries remain prose.

Reproduce with Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, and `bash build.sh` using MATHLIB_ROOT and optionally LEAN_BIN. [Verification](VERIFICATION.md).
