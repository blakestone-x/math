# Literal global survivor graph bridge

Companion to the [universal tree deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md) and sibling `LeanActualDeterminantReadout` (immutable commit 074af5065906236a5498d6841e8024c12191ad9d) and `LeanGraphLocalReindex`.

This package closes the literal survivor matrix reindexing bridge, not merely the determinant recurrence.
* `RootRep` supplies one actual coordinate equivalence, two exact reindexed pencil equalities (parent absent/present), and the surviving-root characterization.
* `forestRepList`, `survivingCount_graph`, and `assembleMarkedRep` prove the full arbitrary recursive rooted forest attachment step, with both alive/deleted root cases and all marked placements. The parent increment uses exactly the surviving child roots. No determinant assumptions are made in this matrix reindex proof.
* `parityGraph` constructs the actual adjacency of both two-level parity graphs from the two concrete shapes and actual rooted tree incidence. `parityRep` instantiates the complete reindex at both levels, including transported base labels.
* `actual_graph_deletion_counts` states equality of integer histogram counts of the literal graph survivor degree pencils, root survival flag and boundary adjugate entry for all finite label supports J with |J|<M and every profile value, interpreted in the fraction field of the degree-polynomial ring. The separate simple-graph wrapper extends the relation by a standard graph type; this package does not depend on that wrapper.

The previously verified polynomial-image companion is a separate result. This package does not assert the full graph nonisomorphism of the parity families, their ambient unrooted replacement theorem, or exponential growth asymptotics. It proves exact labelled deletion histograms for the actual adjacency-defined graphs.

Reproduction: use pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. From this directory run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. Exact source dependency manifests pinned in script and all 300 dependency source reports independently rebuilt; this package has 32 matching source/fresh import reports.
