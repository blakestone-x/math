# One adjacent endpoint pair and three step-six diameters at fifteen hull vertices

**Theorem.** A nineteen-point Erdős–Pach132 counterexample having exactly nine distances and fifteen strict hull vertices cannot have exactly three diameter pairs which form a matching, have exactly one adjacent pair among their six hull endpoints, and all have cyclic step six.

Cyclic step means the smaller number of hull edges between the endpoints. This excludes one dihedral graph type, represented by (0,6),(1,10),(3,12). No other graph with three diameters is excluded by this packet.

## Geometry of the population bound

Let d denote the second-largest distance. Every nonextreme site's d-neighbors are diameter-active: a radius-d disk about an inactive site contains the entire configuration, and strict convexity places every nonextreme strictly inside that disk.

For a diameter matching, if A has unique diameter partner B, every hull vertex except B is in the radius-d disk about A. A nonextreme Q with |Q-A|=d must therefore lie outside conv(V\{B}), in B's open ear. This ear lies in the triangle formed by B and its two hull neighbors. Open ears at nonadjacent vertices are disjoint.

There is just one adjacent pair of potential partner vertices. Thus every nonextreme has at most two d-neighbors. A site with two must belong to the ears at that unique adjacent pair C,D, and its two d-neighbors are their diameter mates A,B. The disjoint diameters AC and BD cross, so C,D lie on the same open hull arc determined by A,B. In this selected graph all diameter cyclic steps are six, so neither C nor D is adjacent to its mate. Since C,D are consecutive, both ear triangles lie on the same closed side of line AB. Each triangle has the two distinct vertices C,D strictly on that side and at most one other vertex on AB. Consequently any nonextreme in the ears is strictly on that side: its only possible on-line point in either triangle would be a hull vertex.

Two equal-radius circles about A and B have at most one intersection strictly on either given side of AB. Hence at most one nonextreme can have d-degree two. Four nonextremes account for at most five d-pairs; there is no d-edge between two nonextremes. Since each nondiameter length in a counterexample occurs at least20 times, at least15 d-pairs occur on the hull. This proof needs neither the later global nonextreme degree theorem nor an n18 population assumption.

## Independent graph and full-mask census

Disjoint diameters cross by the strict quadrilateral diagonal-sum inequality. Pairwise-crossing chords on six cyclic endpoints form their opposite matching. Enumerating all six-subsets with exactly one adjacent pair gives1050 labeled endpoint sets and38 dihedral forced-matching shapes. Exactly one of those has all cyclic steps six, the graph above.

Independently, the generic diameter-graph census with the nine-rank cap restrictions gives123 three-edge types. The literal matching, one-adjacency and all-step-six predicate selects exactly that same graph (index90). The other endpoint shapes need not all satisfy the generic diameter cap restrictions; no equality between the two unfiltered censuses is presumed.

Enumerate every full hull d-mask of size at least15, including nonmaximal masks. The population-independent cap, crossing, diagonal-sum and ordered-anchor SSS restrictions are inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, particularly [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md). All dimensions and populations here are n19,h15,off5.

The Python include/exclude generator yields35,228 masks. A separate pure JavaScript implementation independently counts exactly35,228. Consecutive chunks of20,000 and15,228 cover the entire stream without overlap or omission. Nonmaximal full masks are retained.

## Complete rank exclusion

The rank engine has105 hull-pair variables and nine global ranks. Exactly the selected three diameter pairs have rank9; mask pairs have rank8; every other pair has upper bound7. It does not require every global rank to appear on the hull. Strict diagonal-sum constraints and ordered-anchor SSS equalities are propagated in all ten top-four-gap chambers; strict palette perturbation covers chamber boundaries.

The only circle threshold is the published counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md). Fixed equal diagonals and equal opposite sides force cyclic quadrilaterals. Circle blocks merge only across at least three distinct hull vertices; a block of ten invokes that counterexample theorem.

Grouped propagation fixes mask intersections and permits unions, removes unsupported masks and follows both branches of every split. It has no node budget. Surviving singletons would be unresolved, not excluded. The first chunk closes all ten chambers in70 grouped node visits, the second in10. There are zero residual masks, so no terminal rank completion or cutoff is used. This excludes all35,228 full masks and proves exactly the stated scoped theorem.

## Portable replay

Run `python verify.py`. It independently recreates the endpoint census and selected graph, matches the generic graph census, invokes the separate JavaScript mask count, regenerates the full Python stream in two bounded chunks, and compares every grouped receipt and its empty residual list.

Nine required files: `theorem.md`, `streamgen.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `grouped.json`, `grouped.txt`, `verify.py`, `replay.txt`.

This is an exact classical computational proof, not a Lean formalization. Broader h15 or three-diameter closure is not claimed.
