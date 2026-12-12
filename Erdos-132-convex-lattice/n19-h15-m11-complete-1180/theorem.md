# Eleven diameter pairs are impossible at hull fifteen

**Theorem.** A 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fifteen strict convex-hull vertices has a diameter graph that is a forest with between seven and ten edges inclusive.

[Batch 1168](../n19-h15-m12-complete-1168/theorem.md) gives the same assertion with upper bound eleven. An eleven-edge forest uses at least twelve endpoints. The inherited [diameter bounds](../n19-h15-m9-nine-cycles-1149/theorem.md) retain 9,164 types with twelve endpoints, 13,120 with thirteen, 5,718 with fourteen and 690 with fifteen. All 28,692 types are excluded here. The exact mask census is independently computed in JavaScript and matched to the Python orbit census and per-type exact replays.

There are 267,275 raw masks in 11,830 nonzero types. Simultaneous spoke caps remove 4,073. Grouped propagation uses 291,916 visits and leaves 33,949 rows, representing 21,822 terminal masks within types. All ten chambers for every terminal mask close in 1,210,686 visits, with no separate C9 exclusions, retries or cutoffs.

Run `python3 audit.py . --recount` for a fresh mask and orbit recount; `python3 filter-receipt.py analytic.txt` for cap accounting; and `python3 verify-filtered.py` for the exact proof replay. The base64-wrapped gzip mask census includes a verified uncompressed SHA-256. The seven- through ten-edge forests and the unrestricted 19-point case remain open.
