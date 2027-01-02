# Exact higher-deficiency and weighted harmonic-pair comparison at n≥2K²

Parent: [weighted hypergraph-shuffle spectral gap for every fixed co-rank](https://github.com/blakestone-x/math/tree/434035abaabe2cc76296c68d09f09d356f347363/Group-Theory/Caputo-AlonKozmaPuder-HypergraphShuffleSpectralGap-AllBoundedCorank-SingleCliqueAverageNorm-20270102).

This companion proves the two mathematical comparison mechanisms in §§2–3 and 3.1 for the actual finite tuple and harmonic pair realization, not an assumed spectral comparison. It depends on the exact 70-declaration base package `LeanExactWeightedDeepestTuple` (manifest SHA-256 e76c1b6e166fc613705f2ee4f3768e7db77d68e2811fc9a145929c74860e13b9).

* HigherScalar and WeightedHigher: actual binomial ratio induction bound, exact standard Rayleigh finite algebra, the complete termwise comparison for every deficiency j≥3 under n≥2K², and actual weighted tuple eigenvector maximum-coordinate conclusion `CaputoTuple.weighted_higher_sector_domination`. Projections with k<j vanish by the base direct deletion theorem.
* PairAverage: actual real symmetric array harmonic pair conditions (zero diagonals and row sums), actual supported-permutation average, invariance and harmonic preservation, and exact cross and inside pair formulas (3)–(4).
* CliqueMaximum: an actual finite maximizer of the clique score |ordered pair sum|/(|S|−1), equal to the manuscript's L A_L, with the exact uniform smaller-clique bound using the same score. All signs and nonzero input conditions are maintained.
* PairExact: actual ordered pair sum and cross-sum decomposition, including the full signed exact Eq.(10) (the ordered pair sum is twice the unordered sum throughout).
* PairZero: actual vanishing for complements of cardinality ≤1.
* CliqueScalar, PairCompare, WeightedPair: exact all-intersection scalar inequalities under n≥2K², actual bound at the adapted maximizing clique, and final `CaputoPair.weighted_harmonic_pair_domination` for arbitrary real harmonic pair eigenfunction and arbitrary nonnegative weights. No abstract bound is assumed.

The final two theorems give the full finite comparison mechanisms for the main large-order range. The classical symmetric-group irreducible identifications, branching and regular-representation spectral gap transfer, prior hook-sector theorem, and the separate stronger co-rank-three small-order range n≥8 are not claimed as formally established here.

Build pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; set CAPUTO_BASE only if the previously published base is not in its normal sibling folder; run bash build.sh. Fresh base 70 and new 46 source reports are compared to matching fresh imports; standard axioms only.
