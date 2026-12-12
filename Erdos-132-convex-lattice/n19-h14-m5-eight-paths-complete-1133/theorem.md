# Fourteen hull vertices and five diameter pairs require at least nine endpoints

**Theorem.** A 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fourteen strict hull vertices and exactly five diameter pairs must have at least nine distinct diameter endpoints.

[Batch 1118](../n19-h14-m5-eight-degree-three-1118/theorem.md) excludes at most seven endpoints and forces a path forest at eight endpoints. Such a forest consists of three nontrivial components, of orders (2,2,4) or (2,3,3). We finish the 1,152 degree-two cyclic types, 479 and 673 respectively. The complete independent diameter census accounts for all 3,486 candidate orbits before metric exclusions.

At least twenty pairs must attain the second-largest distance. The [signed-ear contact cap](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md) and [nonextreme degree-two bound](../second-distance-local-degree2-1030/README.md) give the required hull-pair thresholds. Independent JavaScript and Python agree on 21,897,425 baseline masks; the [simultaneous spoke cap](../d-spoke-cap-1115/theorem.md) discards 7,687,182 of them. Grouped propagation takes 13,951,838 visits and leaves 1,371,232 rows, deduplicated per type to 708,956 terminal masks. The [exact disjoint C9 obstruction](../diameter-c9-global-sharp-1064/theorem.md) rules out 2,554. All ten chambers of the other 706,402 masks close after 74,126,954 initial visits and 84,267 visits for 22 retried masks, without a final cutoff.

Run `python3 audit.py . --recount` for the independent diameter census and baseline-count replay, `python3 filter-receipt.py analytic.txt` for the cap accounting, and `python3 verify-filtered.py` for the exact search. Use `--indices` followed by comma-separated type IDs for shards. The frozen receipt table contains type ID, baseline masks, grouped visits, residual rows, terminal masks, C9 exclusions, initial inputs, initial visits, retry inputs, and retry visits. Interrupted grouped-only lines were ignored and do not count as completed cases.

Nine and ten endpoints are not settled here. The full 19-point case and the general problem remain open.
