# Fourteen diameter pairs are impossible at hull fifteen

**Theorem.** No 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fifteen strict hull vertices has exactly fourteen diameter pairs.

On the endpoints the diameter graph is a convex thrackle. The [classical classification](../antipodal-shape-census-1146/theorem.md) gives a caterpillar forest or a single odd cycle with pendant leaves. A cyclic graph at this edge count has fourteen endpoints; a forest has at least fifteen, hence exactly fifteen because only extreme vertices can be diameter endpoints. This packet checks both exhaustive alternatives.

| Endpoint case | Dihedral types | Raw masks | Spoke-cap exclusions | Grouped visits | Residual rows | Terminal masks | Terminal visits |
|---|---:|---:|---:|---:|---:|---:|---:|
| 14, cyclic | 924 | 770 | 4 | 1,304 | 6 | 3 | 54 |
| 15, forest | 953 | 226 | 0 | 1,888 | 529 | 181 | 14,502 |

The [contact and second-distance bounds](../n19-h15-m9-nine-cycles-1149/theorem.md) are reused. All ten rank chambers close for each terminal; neither lane requires an exact C9 skip, retry or cutoff. The forest lane is a tree on fifteen endpoints, but no degree or cycle premise is added beyond the exhaustive two cases above. Other edge counts are outside this theorem.

Reproduce inside each of `m14-cycle` and `m14-forest` with `python3 audit.py . --recount`, `python3 filter-receipt.py analytic.txt` and `python3 verify-filtered.py`.
