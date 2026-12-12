# Fifteen hull vertices force a diameter forest with seven through thirteen edges

**Theorem.** A 19-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/latex/132) with fifteen strict hull vertices has a diameter graph that is a forest and has between seven and thirteen edges inclusive.

Every diameter endpoint is extreme. The [classical convex thrackle classification](../antipodal-shape-census-1146/theorem.md) makes the diameter graph a forest or a single odd cycle with leaves, so it has at most fifteen edges. [Batch 1134](../n19-h15-m6-ten-two-path-threes-1134/theorem.md) excludes at most six edges. A cycle is ruled out for [seven](../n19-h15-m7-seven-endpoints-1133/theorem.md), [eight](../n19-h15-m8-eight-endpoints-1140/theorem.md), [nine](../n19-h15-m9-nine-cycles-1149/theorem.md), [ten](../n19-h15-m10-ten-cycles-1151/theorem.md), and [eleven or twelve](../n19-h15-m11-m12-cycles-1161/theorem.md) edges. [Batch 1163](../n19-h15-m14-complete-1163/theorem.md) excludes every fourteen-edge case.

The remaining cyclic alternatives have thirteen or fifteen edges and equally many endpoints. The necessary hull-step and forced-pair filters retain the following dihedral types. The [contact and second-distance bounds](../n19-h15-m9-nine-cycles-1149/theorem.md) and simultaneous spoke cap give the recorded masks and exclusions.

| Diameter pairs | Cyclic types | Raw masks | Spoke cap cuts | Grouped visits | Residual rows | Distinct terminals | Terminal visits |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 13 | 1,785 | 4,342 | 34 | 9,538 | 3,415 | 2,213 | 101,452 |
| 15 | 267 | 674 | 0 | 6,396 | 2,793 | 647 | 69,148 |

Every terminal closes all ten rank chambers, without separate C9 exclusions, retries or cutoffs. Fifteen edges would require a cycle because the endpoints are at most fifteen; therefore fifteen edges are impossible. No forest case for thirteen edges is claimed closed here, nor is the complete hull-fifteen or 19-point problem.

Run `python3 audit.py . --recount`, `python3 filter-receipt.py analytic.txt`, and `python3 verify-filtered.py` in each of `m13` and `m15` to replay the scopes.
