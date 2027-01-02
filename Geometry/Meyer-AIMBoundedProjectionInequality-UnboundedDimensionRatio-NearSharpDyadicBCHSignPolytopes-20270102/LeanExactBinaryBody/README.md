# Exact binary sign-image, moments and finite slab body

Source: [Meyer bounded projection proof](https://github.com/blakestone-x/math/blob/2a95753c1d284ddf727e8883e9f018033130c55e/Geometry/Meyer-AIMBoundedProjectionInequality-UnboundedDimensionRatio-NearSharpDyadicBCHSignPolytopes-20270102/proof.md), §§5–8. Dependency `LeanBinarySigns`, exact source manifest 70f59096d02b739a0ca294763ce1cf100b83f3cfbd3954f3aad7dc7a4638b455.

- Exact 4-wise assignment counts for arbitrary prescribed ±1 pattern via the finite indicator sum, and binary parameter specialization.
- Exact second and fourth moments of any real linear form under four-wise independent signs, with generic elementary finite Cauchy–Schwarz absolute-moment bound.
- Actual additive code image (distinct vectors), uniform average transfer from parameter law using equal-sized kernel fibers, cardinal ≤2|F|², pointwise sign multiplication and injection of code into real sign vectors, field translations and scalings by trace-square invariance.
- Arbitrary injective coordinate restriction covers the full dyadic block and the punctured block. `restricted_code_linear_mean` and `restricted_code_normal_mean_lower` give the exact uniform lower for scalar products and normalized normals.
- Literal finite slab body, central symmetry, unit squared-norm ball inclusion, outer squared-norm bound by dimension, unit normals meeting their own supporting hyperplanes and strictly inside every other distinct constraint. `restricted_code_body_bounds` instantiates the inner/outer and symmetry properties on every nonempty injective restriction.

The formalized scope is the finite sign construction, scalar moment estimates and exact algebraic slab geometry. It does not claim formalization of surface-area measures, facet-area or covariance integration, Gaussian volume estimates, central-section density, prime decomposition or the all-dimensional asymptotic projection theorem.

Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=... LEAN_BIN=... BASE_ROOT=... bash build.sh` (default sibling dependency). The 21 base and 56 new declarations are independently audited by source and fresh imports.
