# Eight diameter pairs require at least ten endpoints at hull fifteen

**Theorem.** If a 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) has fifteen strict hull vertices and exactly eight diameter pairs, its diameter graph is a forest supported on at least ten vertices.

[Batch 1140](../n19-h15-m8-eight-endpoints-1140/theorem.md) forces a forest on at least nine endpoints. [Batches 1144](../n19-h15-m8-nine-high-degree-1144/theorem.md) and [1145](../n19-h15-m8-nine-paths-1145/theorem.md) force maximum degree exactly three at nine endpoints. This packet excludes all 1,486 dihedral types in that final slice.

The baseline from the same contact and degree bounds leaves 389,402 raw masks, including one zero-mask type. The simultaneous spoke cap removes 23,208. Grouped propagation takes 187,808 visits and leaves 18,118 residual rows, representing 11,241 terminal masks within types. The disjoint C9 obstruction excludes 18, and every chamber for the other 11,223 closes in 592,886 visits, without retries or cutoffs.

Run `python3 audit.py . --recount` to independently enumerate the baseline and check receipts, `python3 filter-receipt.py analytic.txt` for cap accounting, and `python3 verify-filtered.py` for exact replay. Use `--indices` with comma-separated type IDs for shards. Support of size ten or more at eight diameters is not claimed closed.
