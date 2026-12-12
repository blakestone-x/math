# Fathom proof batch · 2026-12-08 · 20 UTC label

These scoped results continue [batch 19](Fathom-proof-batch-2026-12-08-19utc.md).

| Result | Proof and verification |
| --- | --- |
| Classify every planar set of at least 13 points with at most eight distances that contains a regular octagon. | [Proof](../Erdos-132-grid/regular-octagon-core.md) and [exact SymPy replay](../Erdos-132-grid/verify_octagon_core.py). Such a set lies in the associated regular 16-gon and excludes the center. In particular no 17-point counterexample contains a regular octagon. This does not cover every eight-concyclic core. |
| No A245212 solution with dyadic exponent two and exactly three distinct odd primes. | [Proof](../A245212/v2-two-three-primes.md), [exact Node replay](../A245212/verify_v2_two_three_primes.js). Covers all odd bases and exponents, including the unbounded last-prime branch. |
| Rank-16 seven-pair 2-factor criterion for the remaining simple short-seed girth-five-or-higher subfamily. | [Proof](../Line-graph-signature/rank-sixteen-seven-pair-factors.md), [exact charge checker](../Line-graph-signature/verify_seven_pair_factors.js). Covers the required cycle partitions but does not prove that every residual graph has a qualifying factor. |

For A245212 exactly-three-odd-prime support, the odd case and dyadic exponents one and two are now excluded. Higher dyadic exponents are not settled by this batch.
