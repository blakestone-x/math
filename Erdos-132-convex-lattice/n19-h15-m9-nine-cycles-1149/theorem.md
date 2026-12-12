# Nine diameter pairs force a forest at hull fifteen

**Theorem.** If a 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) has fifteen strict hull vertices and exactly nine diameter pairs, its diameter graph is a forest supported on at least ten vertices.

The diameter edges are a convex thrackle. Its structure is either a forest or an odd cycle with leaves, as in the [classical classification and shape census](../antipodal-shape-census-1146/theorem.md). The cyclic alternative has nine vertices incident with diameter edges, whereas a forest with nine edges has at least ten. This packet excludes the 285 cyclic types allowed by the necessary hull-step and forced-pair conditions. It does not exclude the forests.

The contact and off-hull degree bounds used in [batch 1144](../n19-h15-m8-nine-high-degree-1144/theorem.md) give 4,796 raw masks, with 92 zero-mask types. The simultaneous spoke cap removes 40. Grouped rank propagation takes 8,300 visits, leaving 3,281 residual rows, which reduce to 929 terminal masks within their diameter types. Every chamber closes in 286,819 visits with no retries or cutoffs.

Run `python3 audit.py . --recount` for the independent census and raw counts, `python3 filter-receipt.py analytic.txt` for cap accounting, and `python3 verify-filtered.py` for the exact replay. The verifier can be sharded using `--indices` with comma-separated type IDs.
