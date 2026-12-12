# Nine diameter pairs on ten endpoints force a subcubic tree at hull fifteen

**Theorem.** In any 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fifteen strict hull vertices and exactly nine diameter pairs on ten endpoints, the diameter graph is a tree of maximum degree at most three.

[Batch 1150](../n19-h15-m9-ten-high-degree-1150/theorem.md) forces a tree of degree at most four. This packet excludes all 1,332 degree-four types in the nine-edge ten-endpoint slice. Only the 3,001 degree-three types and 200 paths remain in this slice; larger endpoint counts are outside the proof.

The baseline gives 23,644 raw masks over 972 nonzero-mask types; 360 types have no raw masks. The simultaneous spoke cap removes 3,941. Grouped propagation uses 13,522 visits and leaves 144 rows, representing 108 terminal masks within types. All ten chambers for each terminal close in 3,068 visits, with no separate C9 exclusions, retries or cutoffs.

Run `python3 audit.py . --recount` for independent census and mask counts, `python3 filter-receipt.py analytic.txt` for cap accounting, and `python3 verify-filtered.py` for exact replay. Shard the replay with `--indices` and comma-separated type IDs.
