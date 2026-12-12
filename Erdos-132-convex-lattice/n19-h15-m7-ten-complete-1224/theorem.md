# Seven diameter pairs at hull fifteen need at least eleven endpoints

**Theorem (computer-assisted).** In a 19-point counterexample to [Erdos–Pach #132](https://www.erdosproblems.com/132) with fifteen strict hull vertices, the diameter graph is a forest with seven edges and at least eleven diameter-active vertices.

[Batch 1203](../n19-h15-m8-complete-1203/theorem.md) forces exactly seven diameter edges. [Batch 1147](../n19-h15-m7-nine-paths-1147/theorem.md) forces at least ten active endpoints, and [batch 1154](../n19-h15-m7-ten-degree-four-1154/theorem.md) handles the 230 ten-endpoint types of degree four. This packet covers all remaining ten-endpoint types: 2,927 of maximum degree two and 3,154 of degree three, totaling 6,081.

Of those, 6,080 have nonempty masks. In all there are 14,989,711 raw masks, of which simultaneous spoke bounds exclude 1,107,649. Grouped propagation takes 3,064,296 visits and leaves 117,911 rows, yielding 85,111 distinct terminal masks within types. Of those, 646 admit disjoint-nine-cycle certificates; all other 84,465 close in the ten-chamber solver in 4,816,537 visits. There are no retries or unresolved cutoffs.

Use `python3 audit.py . --recount` for the independent JavaScript and Python census and full receipt reconciliation, `python3 filter-receipt.py analytic.txt` for cap accounting, and `python3 verify-filtered.py` for the fresh exact replay without any original cache; `--indices` selects subsets. The compressed masks and receipts verify the uncompressed SHA-256 before parsing. The grouped and exact terminal method is as in batch 1203. Three representative types were independently freshly replayed against the archived receipts.

The seven-edge forest on eleven or more active endpoints remains open here. The unrestricted 19-point case is not claimed.
