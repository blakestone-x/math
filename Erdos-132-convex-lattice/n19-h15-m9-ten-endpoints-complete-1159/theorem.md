# Nine diameter pairs require at least eleven endpoints at hull fifteen

**Theorem.** If a 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) has fifteen strict hull vertices and exactly nine diameter pairs, its diameter graph is a forest supported on at least eleven vertices.

[Batch 1149](../n19-h15-m9-nine-cycles-1149/theorem.md) forces a forest on at least ten endpoints. At exactly ten endpoints the graph is a tree, with 4,665 geometric dihedral candidates under the required hull-step and forced-pair rules. [Batches 1150](../n19-h15-m9-ten-high-degree-1150/theorem.md) and [1155](../n19-h15-m9-ten-degree-four-1155/theorem.md) exclude all types of degree four or more. This packet excludes the remaining 200 path types and 3,001 degree-three types.

The raw mask count is 554,131 over 3,010 nonzero-mask types, and the simultaneous spoke cap removes 10,596. Grouped propagation takes 364,024 visits. The 58,586 residual rows become 36,076 distinct terminal masks within types. The disjoint C9 obstruction handles 50 masks. The other 36,026 close every chamber in 1,851,447 visits without retries or cutoffs.

Run `python3 audit.py . --recount` for independent baseline and receipt coverage, `python3 filter-receipt.py analytic.txt` for the cap accounting, and `python3 verify-filtered.py` for the exact replay. Use `--indices` with comma-separated type IDs. No closure at eleven or more endpoints, or of the full 19-point case, is asserted.
