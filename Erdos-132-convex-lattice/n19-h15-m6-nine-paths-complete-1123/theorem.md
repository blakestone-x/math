# Fifteen hull vertices, six diameter pairs: nine endpoints are impossible

**Theorem.** A 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fifteen strict hull vertices and exactly six diameter pairs must have at least ten distinct diameter endpoints.

Every such counterexample has nine distances, with the diameter as its only rare distance. In particular, the second-largest distance has at least twenty occurrences. [Batch 1118](../n19-h15-m6-eight-paths-complete-1118/theorem.md) excludes fewer than nine endpoints. For exactly nine endpoints, [batch 1116](../n19-h15-m6-nine-degree-four-1116/theorem.md) and [batch 1118](../n19-h15-m6-nine-degree-three-1118/theorem.md) force the diameter graph to consist of three paths, with orders (2,2,5), (2,3,4), or (3,3,3). This packet excludes the remaining 1,961 cyclic-order types of those shapes.

For each type, the [signed-ear contact cap](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md) and the [nonextreme degree-two bound](../second-distance-local-degree2-1030/README.md) give an upper bound on second-distance pairs not wholly on the hull. The hull must carry the remainder. The Python generator and the independent JavaScript census agree on 21,934,515 baseline hull marks. Applying the [simultaneous spoke cap](../d-spoke-cap-1115/theorem.md) excludes 5,404,636, leaving 16,529,879 before grouping.

Grouped rank propagation uses 3,612,676 visits and leaves 104,033 residual rows, deduplicated within each type to 75,410 terminal masks. The [exact disjoint C9 obstruction](../diameter-c9-global-sharp-1064/theorem.md) excludes 472. Exact terminal rank search closes all ten chambers on the remaining 74,938 masks in 4,202,502 visits, with no retries and no cutoffs. These are computer-assisted exclusions, not a Lean formalization.

## Replay

- Run `python3 audit.py . --recount` for the independently enumerated complete diameter census, baseline counts, and paired receipts.
- Run `python3 filter-receipt.py analytic.txt` to verify the spoke-cap counts.
- Run `python3 verify-filtered.py` for grouped and terminal closure. Use `--indices` followed by comma-separated type IDs for a shard; a disk-backed temporary directory is recommended.
- The headerless receipt columns are type ID, baseline masks, grouped visits, residual rows, terminal masks, exact C9 exclusions, first inputs, first visits, retry inputs, and retry visits.

Six diameter pairs on ten or more endpoints are not excluded here. The full 19-point case and general #132 remain open.
