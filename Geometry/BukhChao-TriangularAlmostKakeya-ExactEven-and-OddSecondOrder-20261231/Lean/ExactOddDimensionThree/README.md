# Exact odd-field dimension-three triangular almost-Kakeya minimum

This standalone Lean package extends the earlier formalization of Theorem 1 with the complete finite-cardinality Theorem 2 from [the parent paper](https://github.com/blakestone-x/math/blob/701a4bf62c524be1416dda93600c47d339a81842/Geometry/BukhChao-TriangularAlmostKakeya-ExactEven-and-OddSecondOrder-20261231/paper.md), Git blob bb682e00306dd4b83a488b4b50367d0e582f6f79, SHA-256 ce734edf0042d2043a4dc90708ea98280df173031b09c9c2e0481774bb64bc30. The first six modules are byte-identical to the [earlier exact triangular package](https://github.com/blakestone-x/math/tree/cda7fa856531001a53f44e691e84f29df5ecfaea/Geometry/BukhChao-TriangularAlmostKakeya-ExactEven-and-OddSecondOrder-20261231/Lean/ExactTriangularLowerAndCharacteristicTwoMinimum) and are included to make this package build independently.

In odd order q, for arbitrary functions f:F→F and g:F→F→F, the literal finite image of (s,x,y)↦(s,sx+f(x),sy+g(x,y)) has at least q((q+1)/2)^2 points. The square offsets attain equality. No additional polynomial assumption is imposed.

* Planar.lean: actual planar image/fibre cardinalities, P and E exact identities, collision total and excess bound.
* Weighted.lean: integral deficit balance and weighted planar inequality for arbitrary weights in [0,1].
* FirstWeights.lean: actual first coordinate reciprocal fibre weights and quantitative penalty.
* OddPlane.lean: exact union decomposition, union average and weighted lower bound, proving the sharpened inequality with nonnegative excess.
* OddSquares.lean: actual square fibre collision classification, exact square image cardinality, literal global image, odd cardinality implies 2≠0, exact attained minimum, and necessary equality conditions (E_total=0 and all first fibres size at most two).

Final statements: `literal_odd_dimension_three`, `odd_plane_equality_fibres`. The count b=(q+1)/2 is integral and q odd is the only field-order restriction. The earlier all-field and even-field exact triangular results remain included. No unrestricted Kakeya, nontriangular quadratic classification, higher odd exact minimum or full extremizer classification is claimed.

## Reproduction

Lean 4.30.0-rc1; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2, with imported modules built.
```bash
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
All source hashes are verified and built from scratch; a fresh import must produce identical standard-only axiom reports.
