# Ten diameter pairs are impossible at hull fifteen

**Theorem.** A 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fifteen strict convex-hull vertices has a diameter graph that is a forest with between seven and nine edges inclusive.

[Batch 1180](../n19-h15-m11-complete-1180/theorem.md) gives the same assertion with upper bound ten. A ten-edge forest uses at least eleven endpoints. The necessary diameter filters retain 7,610 types on eleven endpoints, 15,872 on twelve, 10,830 on thirteen, 2,577 on fourteen and 176 on fifteen. This covers 37,065 types. The independent JavaScript mask census matches the Python orbits and exact per-type replays.

Of 1,188,655 raw masks on 25,745 nonzero types, 22,021 are removed by simultaneous spoke caps. The [inherited geometry](../n19-h15-m9-nine-cycles-1149/theorem.md) uses 840,268 grouped visits, leaving 85,728 rows and 57,693 distinct terminal masks within types. Of these, 19 have a certified disjoint nine-cycle. All ten chambers for the remaining 57,674 masks close in 3,151,578 exact visits, with no retries or cutoffs.

Run `python3 audit.py . --recount` for a fresh independent census, `python3 filter-receipt.py analytic.txt` for cap accounting, and `python3 verify-filtered.py` for full exact proof replay. The masks and both ledgers are base64-wrapped gzip with verified uncompressed SHA-256. Forests with seven through nine edges and the unrestricted 19-point case remain open.
