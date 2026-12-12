# Nine endpoints at hull fifteen and seven diameters force maximum degree three

**Theorem.** In the 19-point version of [Erdős–Pach #132](https://www.erdosproblems.com/latex/132), a counterexample with fifteen strict hull vertices, exactly seven diameter pairs and exactly nine diameter endpoints must have maximum diameter degree at most three.

[Batch 1136](../n19-h15-m7-eight-endpoints-1136/theorem.md) forces at least nine endpoints and a forest. At nine endpoints the forest has two nontrivial components. The census yields 4,448 dihedral types there, of which 410 have maximum degree four and ten have maximum degree five. No higher-degree type is admitted. This packet excludes all 420 of those types. The independent chord census may also be compared to the [cut-set census](../antipodal-cut-census-1128/theorem.md).

The [signed-ear contact cap](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md) and [nonextreme degree-two bound](../second-distance-local-degree2-1030/README.md) supply the necessary second-distance mark threshold. Both baseline enumerators agree on 260,789 masks. The [simultaneous spoke cap](../d-spoke-cap-1115/theorem.md) removes 98,547, leaving 162,242. In 34,354 visits grouped rank propagation leaves 419 residual rows, deduplicated within each type to 278 terminal masks. All ten chambers close on the 278 masks in 8,918 visits, with no use of the disjoint C9 filter, no retries and no final cutoffs.

Run python3 audit.py . --recount for the independent census and paired-receipt checks, python3 filter-receipt.py analytic.txt for the spoke accounting and python3 verify-filtered.py for exact replay. Select a shard using --indices and comma-separated type IDs.

The remaining 4,028 nine-endpoint types (degree two or three) are not excluded here. This is not a closure of the full 19-point case.
