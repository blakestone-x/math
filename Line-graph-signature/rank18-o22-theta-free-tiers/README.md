# Rank 18: hard-budgeted theta-free girth-five census tier at ordinary order 22

**Scope.** This is a measured deterministic prefix of 1,024 distinct cubic exact-girth-five, \(\Theta(2,3,3)\)-free seeds of ordinary order 22, under established reductions. It does not close those prefixes by matching witnesses, enumerate every theta-free seed, or close unrestricted rank 18. On this tier no seed is fully removed by the existing filters.

The last local motif theorem excludes \(\Theta(2,3,3)\) from the unresolved rank-18 girth-five class. A theta consists of three internally disjoint paths between two branch vertices of lengths 2, 3, and 3. In a cubic graph of girth at least five, a theta with short path \(a-x-b\) exists exactly when there is a two-edge matching between \(N(a)\setminus\{x\}\) and \(N(b)\setminus\{x\}\). The two neighbor sets consist of two vertices each and are disjoint, since a shared additional neighbor gives a square. Neither includes another branch vertex, since an extra edge \(ab\) gives a triangle. Thus the two cross-matching edges are exactly the interiors of the two disjoint three-edge paths.

The generator uses the previous exact girth-five ordered-pentagon BFS construction. After adding one candidate edge, a new theta must use that edge. Its short-path center is within distance at most two of at least one endpoint of any edge of the theta, even if the new edge is the middle of a long path. Therefore it suffices to check the union of the two closed radius-two neighborhoods under the local two-by-two matching criterion. Reject exactly when such a theta exists. This prune is sound on partial graphs because a theta cannot disappear when more edges are added. It is exhaustive because any first-created theta is detected immediately. A separate full partial-graph oracle explicitly searches two disjoint three-edge paths against a shared two-edge path; the checker compares it on 130 distributed partial proposals, including 13 positive checks, and on all terminal labelings. Deduplication uses exact BFS codes under all oriented pentagon roots, as in the earlier exact-girth-five prefix. No probabilistic equality is used.

The run has hard caps of 8,000,000 recursive nodes, 2,000,000 stored codes, and 1,024 emitted seeds. It reaches the seed cap first. These caps limit computation, not a graph-theoretic property. In particular the prefix is lexicographic and may be strongly biased.

| Measured quantity | Exact count |
| --- | ---: |
| Recursive nodes | 1,601,660 |
| Proposed edges not excluded by degree or girth | 941,588 |
| Early theta rejections | 63,619 |
| Completed distinct seed isotypes | 1,024 |
| Stored BFS codes | 554,643 |
| Cut-surviving seeds | 1,024 |
| Six-mark masks after pentagons | 34,203,188 |
| Clean hexagons | 6,032 |
| Six-mark masks after clean six-port rule | 3,213,455 |
| Completely filtered seeds | 0 |

After whole-seed cut checks, count marks surviving the pentagon pair prohibitions by a conflict-branching recursion, branching on marking or not marking a selected available edge. Then enumerate these same marks and apply the previously verified 171-rule clean six-port table with all permissible exterior spoke subsets. Because these theta-free graphs have no repeated exterior neighbors around six-cycles and no nontrivial 3-cut, all their six-cycles satisfy the clean boundary conditions. The program asserts the above totals. With the clean-rule file and the optional `--dump`, it prints all 1,024 representative labeled edge lists and remaining mask counts for independent finite follow-up. It ran in approximately two CPU seconds.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic census_theta_free_g5_tier.cpp -o census_theta_free_g5_tier
./census_theta_free_g5_tier hexagon-local-rules.txt
```

Obtain `hexagon-local-rules.txt` from the frozen clean six-port checker in its default mode. Omitting the argument reports the same census but skips applying that mark filter.

The [larger compact census](compact-tier.md) reaches 8,192 seeds. The [separate exact matching certificate](witness-128.md) closes the first 128 seeds. The statement above about filters alone is unchanged; this is an additional matching search with independent witness audits.
