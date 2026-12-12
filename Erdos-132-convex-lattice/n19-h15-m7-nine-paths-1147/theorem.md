# Seven diameter pairs require at least ten endpoints at hull fifteen

**Theorem.** If a 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) has fifteen strict hull vertices and exactly seven diameter pairs, its diameter graph is a forest supported on at least ten vertices.

[Batch 1136](../n19-h15-m7-eight-endpoints-1136/theorem.md) forces a forest on at least nine diameter endpoints. [Batch 1142](../n19-h15-m7-nine-degree-three-1142/theorem.md), together with its antecedents, forces the two components at exactly nine endpoints to be paths. Their orders are (2,7), (3,6), or (4,5). The directed cut generator and the chord-clique generator agree on all 1,233 canonical edge sets: 301, 441, and 491 by shape respectively.

The signed-ear contact cap and off-hull degree bound used in batch 1142 leave 5,299,769 raw second-distance masks; the simultaneous spoke cap removes 271,500. The grouped rank search takes 1,492,912 visits. The 111,106 residual rows represent 76,062 distinct terminal masks within their diameter types. The disjoint C9 obstruction excludes 304. The other 75,758 close across all ten rank chambers in 4,268,166 visits, with no retries or cutoffs.

Run `python3 audit.py . --recount` for independent raw counts, `python3 audit-directed.py` for exact path-shape and receipt coverage, `python3 filter-receipt.py analytic.txt` for cap accounting, and `python3 verify-filtered.py` to replay the exclusions. The last command supports `--indices` with comma-separated type IDs. Support of size ten or more at seven diameters is not claimed closed.
