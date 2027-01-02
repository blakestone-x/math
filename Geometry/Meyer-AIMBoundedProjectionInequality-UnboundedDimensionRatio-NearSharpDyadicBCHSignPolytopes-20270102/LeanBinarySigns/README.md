# Exact finite-field binary sign orthogonality

Source: [Meyer bounded projection proof](https://github.com/blakestone-x/math/blob/2a95753c1d284ddf727e8883e9f018033130c55e/Geometry/Meyer-AIMBoundedProjectionInequality-UnboundedDimensionRatio-NearSharpDyadicBCHSignPolytopes-20270102/proof.md), §5. Credits its standard extended-binary-BCH-type construction; no first such sign family claim.

The literal parameter type is F × F × ZMod 2 for any finite characteristic-two field F with its prime-field algebra. The sign is bitSign(Tr(a x+b x³)+c). The theorem `fourwise_product_zero` shows the sum of mixed sign products across all parameters is exactly zero for every nonempty subset of at most four distinct field coordinates, with explicit trace nondegeneracy, shift cancellation and the characteristic-two cubic identity. This is not a finite enumeration. The joint assignment, distinct image, moment lower estimate, and geometric projection bound are not asserted in this standalone core.

Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=... LEAN_BIN=... bash build.sh` for 21 source/fresh-import standard-only axiom reports.
