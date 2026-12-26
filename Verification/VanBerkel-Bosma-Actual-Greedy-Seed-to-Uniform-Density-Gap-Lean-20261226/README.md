# Full actual greedy strict sumfree density-gap theorem in Lean

**Status:** Fresh pinned Lean 4.30.0-rc1 two-module build passed with 66 standard-only axiom reports. Independent exact source elaboration and integrated actual object importer passed 33 standard-only reports.

The literal greedy predicate uses increasing positive seed values, the least-admissible condition after the last seed and sums of t distinct previous members. The actual proof includes minimum seed sum, forced initial consecutive block, exact restricted sums, tail forbidden translates, and finite window inequalities with a finite prefix correction. Final `actual_greedy_density_bounds` and `historical_strict_density_gap` use uniform ε-bound over all integer window basepoints and sufficiently large lengths, equivalent to the upper Banach-density statement. No limsup notation or ordinary density existence, sharpness or eventual periodicity claim.

[First module](GreedySumfree.lean) · [Full source](GreedyDensity.lean) · [Build](build.sh) · [Independent semantics](independent-semantic-audit.md) · [Independent replay](independent-integrated-audit.md) · [Original prose theorem](../../Number-Theory/Van-Berkel-Bosma-Strict-Greedy-Sumfree-All-t-Density-Gap-20261226/README.md)

