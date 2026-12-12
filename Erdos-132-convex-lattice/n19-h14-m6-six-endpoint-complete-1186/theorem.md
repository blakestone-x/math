# Six diameter pairs at hull fourteen need at least seven endpoints

**Theorem.** A 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fourteen strict hull vertices and exactly six diameter pairs must use at least seven diameter-active vertices.

The [ear, contact and diameter constraints](../n19-h14-m5-complete-1184/theorem.md) give 9,409 necessary six-edge diameter types on fourteen hull vertices. Exactly 38 have six active endpoints, and none has fewer. Independently enumerated JavaScript and Python orbit sets agree. The geometric filters retain 3,419 second-distance masks over the 38 types. Grouped propagation uses 1,706 visits and leaves 150 residual rows, giving 79 distinct terminal masks within types. Every terminal chamber closes in 2,716 total visits, with no separate nine-cycle exclusions, retries or cutoffs.

Run `python3 audit.py . --recount`, `python3 filter-receipt.py analytic.txt`, and `python3 verify-filtered.py` to reproduce the independent census, caps and exact proof. Six-edge types with seven or more active endpoints are not excluded by this batch.
