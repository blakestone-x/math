# Actual simplex shadow feasibility, budget and optimizer components in Lean

**Status:** Two substantive actual-coordinate modules; source checks, initial independent elaborations and integrated fresh pinned root build passed (36 standard-only reports). See build log and standalone checker for final integrated verification.

- `ChenShadow.Hidden`: every nonzero direction admits a line-lift of the projected translation, in the explicit centered-simplex model; actual feasibility for the explicit single/pair-bounded polytope.
- `actual_polytope_hidden_iff_budget`: exact all-direction budget equivalence under the stated nonnegativity and range constraints; arbitrary bodies with attained support values satisfy the necessary budget.
- `actual_strict_hidden_interpolation_enlargement`: strict inclusion of the proposed simplex/reflection Minkowski interpolation in a hidden convex-coordinate body for the stated m≥4 parameters.
- `exact_all_dimensions_polynomial_optimum`: real polynomial optimizer and strict uniqueness across all k≥1, with closed form. The rational tetrahedron witness has exact objective 597/512.

The affine projection equivalence, Brunn–Minkowski symmetrization/uniqueness and Euclidean volume integration remain in the separate prose proof. This does not label the entire geometric optimization theorem as Lean-verified. Pinned Lean and Mathlib version checks are in the build script; no claim of independently reproduced public clean-checkout build yet.

[Prose theorem](../../Geometry/Chen-Khovanova-Klain-All-Dimensional-Simplex-Shadow-Optimum-20261226/README.md) · [First source](ChenShadow.lean) · [Geometry module](ChenShadowGeometry.lean) · [Build](build.sh) · [Independent first audit](independent-audit-1.md) · [Independent second audit](independent-audit-2.md)
