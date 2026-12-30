# Verification

## Primary source and antecedents

- Hanaka–Ono–Sadakane–Sugiyama, [The Query Steiner Tree Problem](https://doi.org/10.4230/LIPIcs.ISAAC.2026.36), ISAAC 2026, 36:1–36:14. Actual [PDF](https://drops.dagstuhl.de/storage/00lipics/lipics-vol399-isaac2026/LIPIcs.ISAAC.2026.36/LIPIcs.ISAAC.2026.36.pdf) §5 lines 863–885, Theorem 11, states the previous Bell-number and exponential-square factors and explicitly does not optimize treewidth dependence. §2.3 lines 303–311 provides tree-product and next-vertex primitives, and §1.3 lines 203–218 gives virtual-tree composition. Arithmetic/sorting model unchanged.
- Bodlaender–Cygan–Kratsch–Nederlof, [weighted representative connectivity partitions](https://doi.org/10.1016/j.ic.2014.12.008), is essential prior. The contribution is their use on two-endpoint path summaries and the quotient semigroup, not the general rank identity or standard gluing algorithm.
- Alon–Schieber, [Optimal Preprocessing for Answering On-Line Product Queries](https://arxiv.org/html/2406.06321v1), actual §1 lines 44–52 and §3 lines 138–146, 167–183, explicitly handles arbitrary associative semigroups, not only commutative ones, with linear preprocessing and inverse-Ackermann query operations. The oracle uses only multiplication on elements: noncanonical representative lists implement actual equivalence classes without any equality tests on their representation. Chazelle's tree-product work is also credited.
- Korhonen's [single-exponential treewidth approximation](https://doi.org/10.1137/22M147551X) supplies a linear-size bounded-factor-width decomposition after compression.

## Mathematics and exact diagnostics

Cold proof checks cover sentinel leaf anchoring, highest-bag ownership, mask consistency and gluing, arbitrary exterior-partition compatibility values, two-end path region intersections, validity of noncanonical representatives under associative quotient products, and virtual query tree assembly with the original root included. Nonnegative weights allow connected subgraphs, so cycles need not be tracked.

Run `node verify.js`. The diagnostic uses exact small integer costs and compares virtual-tree computations on representative families with brute-force edge-subset connected optima across deterministic example and sampled graph/decomposition pairs. It includes a query whose optimal path uses an edge owned above the terminal owners' LCA. It tests path products formed using left and right parenthesizations against every selected mask and exterior partition. This checker uses explicit short path multiplication, not an implementation of the external inverse-Ackermann tree oracle. See `verification.log` for exact counts. The finite diagnostic is supplementary to the proof.

## Current priority screen

Direct live World Research State `research/index.json`, 14,045 records through WRS-P014045 (December 30), returned zero matches for exact source DOI/title, Hanaka–Sadakane or representative-path semigroup. Current own-repository indexed exact DOI and author triple returned zero; broad title queries returned unrelated results. Focused historical and current indexed queries for Query Steiner Tree, treewidth, single exponential and representative partitions returned the ISAAC source and antecedent static Steiner algorithms, not the exact improved query bound. This is a targeted source and priority screen, not a claim of exhaustive literature coverage.
