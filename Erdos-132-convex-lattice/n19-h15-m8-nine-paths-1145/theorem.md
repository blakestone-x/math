# Eight diameter pairs on nine endpoints require a branch at hull fifteen

**Theorem.** If a 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) has fifteen strict hull vertices, exactly eight diameter pairs, and exactly nine diameter endpoints, the diameter graph on those endpoints is a tree of maximum degree exactly three.

[Batch 1144](../n19-h15-m8-nine-high-degree-1144/theorem.md) forces a tree of maximum degree at most three. This packet excludes all 229 path types of the nine-endpoint slice. Only the 1,486 degree-three types are left in that slice; they are not claimed closed here.

Using the same signed-ear and off-hull degree bounds as batch 1144, the baseline leaves 329,097 masks. The simultaneous spoke cap cuts 721. Grouped rank propagation uses 188,686 visits and leaves 34,936 residual rows, deduplicated within each type to 22,746 terminal masks. All ten rank chambers for these masks close in 1,249,708 visits without retries, exact C9 exclusions, or cutoffs.

Run `python3 audit.py . --recount` for the independent census, masks and receipt accounting, `python3 filter-receipt.py analytic.txt` for the cap accounting, and `python3 verify-filtered.py` for the exact proof replay. Use `--indices` with comma-separated type IDs to shard the replay.
