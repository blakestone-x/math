# Nine diameter pairs are impossible at hull fifteen

**Theorem.** A 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fifteen strict convex-hull vertices has a diameter graph that is a forest with seven or eight edges.

[Batch 1185](../n19-h15-m10-complete-1185/theorem.md) gives the same assertion with upper bound nine. [Batch 1159](../n19-h15-m9-ten-endpoints-complete-1159/theorem.md) already forces at least eleven endpoints if the forest has nine diameter pairs. The inherited diameter constraints now leave 13,676 types on eleven endpoints, 12,714 on twelve, 4,501 on thirteen, 581 on fourteen and 23 on fifteen. All 31,495 are excluded here. The exact mask census is independently computed in JavaScript and matched to the Python orbit census and per-type exact replays.

There are 3,955,749 raw masks in 29,158 nonzero types. Simultaneous spoke caps remove 109,449. Grouped propagation uses 1,623,440 visits, leaving 123,644 rows representing 90,419 distinct terminal masks within types. Of these, 298 have a certified disjoint nine-cycle. The remaining 90,121 close in all ten chambers in 4,864,328 visits. No retry or cutoff remains.

Run `python3 audit.py . --recount` for a fresh mask and orbit recount, `python3 filter-receipt.py analytic.txt` for cap accounting, and `python3 verify-filtered.py` for the exact proof replay. The masks and ledgers are base64-wrapped gzip with verified uncompressed SHA-256. Seven- and eight-edge forests, and the unrestricted 19-point case, remain open.
