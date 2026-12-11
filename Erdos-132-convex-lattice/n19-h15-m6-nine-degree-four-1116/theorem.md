# At hull fifteen, six diameter pairs on nine endpoints have maximum degree at most three

**Theorem.** In a nineteen-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fifteen strict hull vertices, exactly six diameter pairs and exactly nine diameter-active sites, the maximum diameter degree is at most three.

The degree sum is 12, so a degree-four vertex would consume the entire excess above one per active site. Its graph is necessarily K₁,₄ plus two one-edge components; larger degrees are impossible. The complete necessary graph census has 2,926 nine-endpoint types, of which exactly 28 have degree four. This packet excludes those 28 types, not all nine-endpoint types.

A counterexample has nine positive distances and the second-largest distance d occurs at least twenty times. The four nonextreme sites have second-distance degree at most two, and the [signed-ear cap](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md) may sharpen the resulting off-hull cap of eight.

The independent counts give 97,398 baseline masks. The simultaneous spoke cap rejects 46,319, leaving 51,079 for grouped propagation. The latter used 1,892 visits and left 19 residual rows and 10 distinct terminal masks. No C9 witness was needed. All ten rank chambers close for each of the remaining 10 terminal masks, with 280 first-search visits and no retries. No final cutoff remains.

This replay uses the [spoke-cap theorem](../d-spoke-cap-1115/theorem.md) to reject individual masks before exact propagation. The raw count is independent, not contingent on the filter: Python and JavaScript agree on it before any spoke-cap deletion. The saved `full.txt` has a separate ANALYTIC line for every nonzero type. Run `python3 audit.py . --recount` to check the census and mask count, `python3 filter-receipt.py full.txt` to check the before/after count, and `python3 verify-filtered.py` for the exact search. The full 19-point case remains open.
