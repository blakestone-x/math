# Exact weighted deepest-sector projection comparison in the ordered tuple model

Parent: [Aldous–Caputo hypergraph shuffle conjecture for arbitrary weighted co-rank two and deepest-sector domination](https://github.com/blakestone-x/math/tree/01ca0af0c534b9881e3b2a75e6913d8aa845757e/Group-Theory/Caputo-AlonKozmaPuder-Eriksson-HypergraphShuffleSpectralGap-AllWeightedCorankTwo-DeepestSectorDomination-20270102).

The final theorem `CaputoTuple.weighted_deepest_sector_domination` proves the exact weighted eigenvalue comparison in the literal ordered injective tuple realization: for any finite vertex type, tuple length 2≤j<n, arbitrary nonnegative edge rates with omitted edge size at most j, and any nonzero eigenfunction of the actual supported-permutation weighted average that vanishes off injective tuples and has all coordinate-deletion sums zero, its nonnegative eigenvalue is at most the sum of standard centered-indicator Rayleigh contributions for a support of size j. No termwise coefficient comparison or permutation averaging identity is assumed.

* TupleSupport: literal tuple update, injectivity criterion, support and deficit exact cardinalities.
* TupleAverage: actual subgroup of supported permutations and its finite average, invariance, linearity, idempotence, deletion-zero preservation, and exact fixed-outside action. Zero-extension models functions on injective tuples.
* TupleDeletion and TupleBound: exact alternating deletion relation, binomial ratio recurrence and full general ratio bound of Lemma 4 for every admissible j,k,d.
* SmallComplement: direct proof that the tuple projection vanishes whenever the omitted edge size is smaller than j, using deletion alone.
* StandardAverage: actual supported-permutation average on real vertex vectors equals coordinate averaging; actual centered indicator zero sum, squared norm, squared deviation loss and normalized Rayleigh formula (5).
* DeepestScalar: full termwise scalar comparison for all deepest j≥2 and every allowable intersection, including all binomial inequalities and special small case.
* WeightedDeepest: choose an actual maximum-modulus tuple from the nonzero eigenfunction, compare each weighted projection, and obtain the final finite inequality.

This proves the finite mathematical mechanism of Theorem 1 for the actual deletion tuple sector, with no abstract averaging assumptions. The identification/embedding of the irreducible symmetric-group representation by classical branching, the regular-representation spectral-gap equivalence, and the higher-deficiency/bounded-co-rank companion theorem are not asserted as formalized in this package.

Build pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; run bash build.sh for eight fresh modules and 70 source reports matched to fresh imports.
