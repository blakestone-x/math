# Literal rational orthogonal-support completion

Pinned parent: [Rational orthogonal support is as hard as Hilbert's tenth problem over the rationals](https://github.com/blakestone-x/math/blob/76569cb20c176011eedceb4fdd133d172d0a9775/Linear-Algebra/DjokovicSeveriniSzollosi-HallHe-RationalOrthogonalSupport-HilbertTenthEquivalence-RealFeasiblePromise-20270101/paper.md).

This is the complete **Lemma 4** of the manuscript, with the literal fixed pattern (up to the deterministic indexing of rows/columns). The actual square finite row type has three core rows, one row for each nonorthogonal pair, two rows for each unconstrained pair, four private rows per name, and prescribed dense columns everywhere outside the named columns. The named columns are indexed using one private row per name; this is merely a permutation of the manuscript's indexing.

- `DenseRotations` proves a finite algebraic avoidance theorem over every ordered field: rational two-coordinate rotations preserve all existing nonzero entries and reduce the number of zero entries among a finite family of nonzero vectors. This replaces the manuscript's topological rational density step with an exact finite argument.
- `OrthogonalExtension` proves Householder reflection identities, alignment of all named orthonormal vectors with their prescribed axes, and a complete rational orthonormal extension.
- `RationalSquares` proves four nonzero rational squares representing any positive rational using Mathlib's Lagrange theorem and finite rotation. Real four-square filling is likewise exact.
- `PairCorrections` and `NamedOrthogonal` prove the literal one/two-row pair corrections, support preservation, orthogonality, scaling and private norm fill, producing the exact named orthonormal family.
- `DenseComplement` proves every remaining row vector nonzero via the private-coordinate property and the orthogonality of rows, then applies finite rotations in the free coordinate space. It proves the resulting full square matrix is orthogonal, with all prescribed dense entries nonzero.
- `LiteralSupport` proves the converse by the exact common-row inner product identity, yielding the main unconditional iff `rational_support_iff` and `real_support_iff`. It proves all rows/columns share a support position, the full strict Hall property, and the exact row count 3+sum(pair-row count)+4m.

The projective arithmetic construction in Section 3, polynomial-time complexity transfer, full Hilbert's tenth reduction, and undecidability consequences are **not** asserted as Lean theorems in this package. In particular the formal result is the full rational/real selective-system completion lemma and its combinatorial support promises, not a formal claim about the complexity of H10.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. The script verifies hashes, fresh source compilation and separate fresh-import reports for all 83 declarations. Only standard axioms are permitted.
