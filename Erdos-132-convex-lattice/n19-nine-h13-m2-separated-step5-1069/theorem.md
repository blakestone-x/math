# Every separated minimum-span-five matching is excluded at hull 13

**Theorem.** There is no nineteen-point planar set with precisely nine distinct distances, thirteen extreme vertices, exactly two diameter pairs with pairwise nonadjacent endpoints in the cyclic hull order, at least twenty pairs at the second-largest distance, and minimum shorter cyclic diameter span five.

This is a complete four-orbit case of the nineteen-point Erdős–Pach problem, not the full thirteen-vertex hull or the full nineteen-point theorem. "Separated" means none of the four diameter endpoints are neighbors in the hull order. The diameter edges themselves are disjoint.

## Geometric reduction and coverage

Write D and d for the largest and second-largest distances. Every endpoint of a diameter is extreme: if a site were a nontrivial convex combination of other sites, strict convexity of the closed radius-D disk about the other endpoint would give a strictly smaller distance. The same argument with radius d about an inactive hull vertex puts all nonextreme sites strictly inside that disk. There can be no pair of nonextreme sites at distance d, since for a fixed nonextreme site every hull distance is at most d, and the radius-d disk is strictly convex.

If a nonextreme site has distance d to an active endpoint A, it lies in the open ear of A's unique diameter partner B: all hull sites except B lie in the radius-d disk about A, and a nonextreme site on its boundary cannot be a strict convex combination of retained sites. For nonadjacent hull vertices B and C the open ears are disjoint, because the three vertices of C's ear lie in the hull with B removed. Each of the six nonextreme sites contributes at most one d-pair. Hence at least fourteen d-pairs lie on the hull.

The direct necessary two-diameter orbit census gives 31 orbits. The minimum shorter span five with separated endpoints comprises exactly {05,27}, {05,28}, {05,29}, {05,2-10}. The independent JavaScript and Python generators agree on the complete mask counts at threshold fourteen. The first orbit was fully excluded in [batch 1068](https://github.com/blakestone-x/math/blob/57dbd33cd6f24a43fdec8d0b22ca10687b28c0ba/Erdos-132-convex-lattice/n19-nine-h13-m2-u21-1068/theorem.md). Here are the three new exhaustive branches:

| Edges | Raw masks | Grouped visits | Residual rows | Distinct terminals | Analytic nine-cycles | Rank-search terminals |
|---|---:|---:|---:|---:|---:|---:|
| 05,28 | 20,242 | 30,438 | 338 | 128 | 20 | 108 |
| 05,29 | 20,884 | 28,714 | 309 | 114 | 14 | 100 |
| 05,2-10 | 17,355 | 17,436 | 36 | 20 | 0 | 20 |

The checker reconstructs the hull mask and every grouped and terminal input without trusting prior cutoffs. The 34 analytic terminals match the exact full masks already in the batch 1068 witness file. Each has a two-site diameter cover disjoint from the vertices of its marked d-nine-cycle. Deleting that cover from the whole set leaves seventeen sites at at most eight distances with a diameter nine-cycle, contradicting the [sharp global cap of twelve](https://github.com/blakestone-x/math/blob/3964d5b2dd0adeb7a8bb91e1107ccb3f34959417/Erdos-132-convex-lattice/diameter-c9-global-sharp-1064/theorem.md). The witnesses are not 34 additional exclusions beyond batch 1068.

All other terminals close in both traversal orders, each at a bound of 2,000 search visits per chamber. The exact engine is the [single reject-only circumcenter test of batch 1066](https://github.com/blakestone-x/math/blob/dd1d05009dd4080cac636ee5a236a19bf025227a/Erdos-132-convex-lattice/n19-nine-h12-m2-star-u25-1066/theorem.md) on the original audited rank search. It takes the hull size from the input, with the pair table checked against 78 variables. The confirmation that a site is the circumcenter of three equal-radius members of a verified circle is independent of hull size. If a fourth member's domain omits that fixed radius rank, the assignment cannot be realized. No domain or cap is inferred from a numerical approximation or a cutoff. The geometric constraints and the general circle cap of nine have the same scope as in the batch 1068 proof.

Together with [the three separated minimum-span-four orbits](https://github.com/blakestone-x/math/blob/45471cb817f308aaff4b9c7a430ba0e8c677c3a8/Erdos-132-convex-lattice/n19-nine-h13-m2-separated-step4-1055/theorem.md), this accounts for seven of ten separated matching orbits at hull thirteen. The minimum-span-six cases are not included.

## Replay

Run `python3 verify.py` with Python 3 and Node.js. The wrapper regenerates the independent raw census, the 58,481 new full-mask instances, grouped results and complete analytic/rank partition. It replays 2,280 terminal chambers per order and checks each returns an exact contradiction without a cutoff. Reverse order changes only the rank iteration; it is not an independent solver. The saved fresh output is in `replay.txt`.
