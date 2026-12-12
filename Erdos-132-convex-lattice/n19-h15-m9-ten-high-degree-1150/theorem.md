# A nine-diameter tree on ten endpoints has maximum degree at most four

**Theorem.** If a 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) has fifteen strict hull vertices, exactly nine diameter pairs, and exactly ten diameter endpoints, its diameter graph is a tree of maximum degree at most four.

[Batch 1149](../n19-h15-m9-nine-cycles-1149/theorem.md) proves the forest assertion; with nine edges and ten endpoints, the forest has one nontrivial component. The exact census in this slice contains 4,665 types, including 129 of maximum degree five and three of maximum degree six. This packet closes precisely those 132 high-degree types; the other 4,533 types and larger endpoint counts are outside its scope.

The contact and off-hull degree bounds of batch 1149 give 462 raw masks in 55 types; the other 77 types have no raw masks. The simultaneous spoke cap removes 235. The remaining 227 masks are all discharged by grouped rank propagation in 360 visits, leaving no residual rows or terminal searches.

Run `python3 audit.py . --recount` for independent raw mask counts and exact coverage, `python3 filter-receipt.py analytic.txt` for cap accounting and `python3 verify-filtered.py` for full replay.
