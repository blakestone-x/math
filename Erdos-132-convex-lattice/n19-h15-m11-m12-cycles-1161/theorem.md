# Eleven and twelve diameter pairs force forests at hull fifteen

**Theorem.** If a 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) has fifteen strict hull vertices and exactly eleven or twelve diameter pairs, its diameter graph is a forest. Its diameter edges have at least twelve or thirteen endpoints, respectively.

The diameter graph on its endpoints is a convex thrackle. The [classical classification](../antipodal-shape-census-1146/theorem.md) gives a caterpillar forest or one odd cycle with pendant leaves. In the second case the number of nonisolated vertices equals the number of edges. We apply the necessary hull-step and forced-pair conditions, enumerate all such dihedral types, and exclude every second-distance mask for both edge counts.

| Diameter pairs | Cyclic types | Raw masks | Spoke-cap exclusions | Grouped visits | Residual rows | Terminal masks | Visits in ten-chamber replay |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 11 | 1,492 | 8,750 | 53 | 23,508 | 8,978 | 4,304 | 313,490 |
| 12 | 1,920 | 5,312 | 11 | 14,468 | 3,660 | 1,839 | 140,056 |

Every terminal closed, with no separate C9 exclusion, retry or cutoff. The [contact and second-distance bounds](../n19-h15-m9-nine-cycles-1149/theorem.md) and the simultaneous spoke cap are reused. Forest cases are not ruled out by this packet.

Inside each of `m11` and `m12`, run `python3 audit.py . --recount` for independent census, masks and receipt coverage; `python3 filter-receipt.py analytic.txt` for cap accounting; and `python3 verify-filtered.py` to replay all exclusions. Use `--indices` with comma-separated type IDs for shards.
