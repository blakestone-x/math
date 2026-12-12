# Thirteen diameter pairs are impossible at hull fifteen

**Theorem.** A 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fifteen strict hull vertices cannot have exactly thirteen diameter pairs. Consequently its diameter graph is a forest with between seven and twelve edges inclusive.

[Batch 1164](../n19-h15-all-diameter-cycles-1164/theorem.md) eliminates every cycle and bounds the edge count between seven and thirteen. A forest with thirteen edges uses either fourteen or fifteen endpoints. The geometric diameter filters leave 3,952 types at fourteen endpoints and 1,634 at fifteen; the proof excludes all 5,586.

There are 5,117 raw masks in 586 types; the simultaneous spoke cap removes 37. Grouped propagation uses 15,970 visits and leaves 2,883 rows, representing 1,233 terminal masks within types. All ten chambers for every terminal close in 96,225 visits, without separate C9 exclusions, retries or cutoffs. The [baseline and contact bounds](../n19-h15-m9-nine-cycles-1149/theorem.md) are inherited.

Run `python3 audit.py . --recount` for the independent mask and endpoint census, `python3 filter-receipt.py analytic.txt` for cap accounting, and `python3 verify-filtered.py` for full proof replay. Forests with seven through twelve edges and the full 19-point problem remain open.
