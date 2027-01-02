# Exact finite generator and coefficient classification

Source: Schneider cap-body pairs, [immutable proof](https://github.com/blakestone-x/math/blob/d492ceb845baa3ca06cccd4935a0cfabcdf62529/Geometry/Schneider-ZonoidCapBodyPairs-ExactGeneratorProjectionCharacterization-FiniteZonotopeClassification-20270102/proof.md), §§4–5.

This formalization concerns the exact finite support functions `supportSum a w f = Σ w_j |f(a_j)|` for arbitrary real vector spaces and finite generator lists, with the equators defined by `f(a_i)=0`. It provides:
- `finite_candidate_cover`: under spanning and dimension ≥3, every positive partner generator belongs to one of the explicitly indexed finite intersections of pair-spans, each of finrank at most one.
- `finite_all_equator_system`: existence of a specified finite family of normalized dual tests, whose linear coefficient equalities are necessary and sufficient for all generator-equator support equalities.
- `odd_rigidity_exact` and `noFour_rigidity_exact`: exact equality of full support functions for odd general-position lists or any-four-independent lists, respectively, with arbitrary finite nonnegative partner generator lists.
- `four_full_classification_exact`: for any four normalized generators summing to zero, with no three coplanar, the full support-function equivalence and exhaustive family with common parameter c, nonnegative and ≤ every original weight. All arbitrary finite nonnegative partner lists are included, not only previously assumed seven-line lists. `four_extra_span` proves the three additional generators span the same subspace as the four original generators.

The finite generator-equator theorem is independent of the geometric cap-body equivalence and the infinite-support finiteness theorem; those are not asserted formalized here. All 73 declarations use only standard Lean axioms. Build with `MATHLIB_ROOT=... LEAN_BIN=... bash build.sh` using Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. The script checks source and independent import axiom reports and exact source hashes.
