# Seven diameter pairs on ten endpoints force a subcubic forest at hull fifteen

**Theorem.** In any 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fifteen strict hull vertices and exactly seven diameter pairs on ten endpoints, the diameter graph on its endpoints is a forest of three components, of maximum degree at most three.

[Batch 1147](../n19-h15-m7-nine-paths-1147/theorem.md) forces a forest on at least ten endpoints. On exactly ten endpoints the filtered census has 6,311 dihedral types: 2,927 of maximum degree two, 3,154 of degree three, and 230 of degree four. This packet excludes all 230 degree-four types; the other 6,081 types in the slice remain outside this proof.

The baseline gives 216,368 raw masks. The simultaneous spoke cap removes 100,265. Grouped rank propagation takes 8,468 visits and leaves 12 rows, representing seven distinct terminal masks within types. All ten chambers for each terminal close in 234 visits, without separate C9 exclusions, retries or cutoffs.

Run `python3 audit.py . --recount` for independent census and mask counts, `python3 filter-receipt.py analytic.txt` for cap accounting, and `python3 verify-filtered.py` for complete replay.
