# Verification

Two independent analytical reviews passed the probability inequalities, matching survival, factorial cancellation, strict comparison, Vandermonde identity, both threshold corollaries and transfer to the known ordinary arrangement-graph automorphism theorem. The proof was checked against the pinned parent at fdb112719c179bce91015c1c6da881f52d16a811. This companion does not count as a separate source resolution.

The initial Dreamer handoff reported 1,430 exact distance-one probability tests, 27,664 positive-a tests, and 62,924 literal pair comparisons across seven fixtures; these are historical reported diagnostics, not the retained script's results.

The included independent standard-library Python checker actually executed:
- 627 exact distance-one probability inequalities;
- 8,393 exact positive-a inequalities;
- 50,411 distinct-pair common-neighbor counts, fixing the first tuple by symbol transitivity in seven fixtures.

The checker uses exact Fraction inclusion–exclusion and an independent bitset dynamic program counting exact matches between each y and each neighbor of x. For in-scope fixtures it asserts strict dominance. It also returns the actual outside-scope maxima, including (4,3,2) 4 vs 6 and (5,4,3) 24 vs 24. Run `python3 independent_checker.py`. SHA-256 6ba8d1e60ef0617bfd9dc6c3946f1f98d9f35a15dfcd6372.

Primary sources and both endpoint limitations are cited in the manuscript. The final Pan article and recent/older exact-equivalence searches did not identify the same improved threshold; priority remains provisional. No assertion of a full answer for all n≥k, or external acceptance, is made.
