# The remaining eight-circle configurations in the 17-point case

A hypothetical 17-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132) has at most eight points on any circle by the [nine-circle theorem](nine-circle-bound.md). If a circle contains eight points, write A for their angle set, h for the size of the stabilizer H of A−A, and ℓ for the number of occupied H-cosets. At most eight chord lengths imply $|A-A|\le17$. [Kneser's theorem](https://arxiv.org/abs/1303.3539) gives $(2\ell-1)h\le17$, while $\ell h\ge8$. The possibilities are $(h,\ell)=(1,8),(2,4),(3,3),(4,2),(5,2)$, or $(h,1)$ with $8\le h\le17$.

The exact proof packets exclude:
* [One occupied coset, of order 8 through 17](eight-circle-regular-bound.md). Every allowed regular-polygon configuration has fewer than nine possible points off the circle.
* [Two full square cosets, or eight points in two pentagon cosets](eight-circle-two-cosets/README.md). These allow at most six or one points off the circle, respectively.

* [Four order-two cosets](eight-circle-order-two/README.md). The quotient angle differences force a four-term progression, an order-eight antipodal transversal, or one of two one-angle configurations; all permit fewer than nine points off the circle.
* [Three triangle cosets with one hole](eight-circle-three-triangle/README.md). At most two off-circle points are possible.

* In the trivial-stabilizer case, the [critical size-fifteen proof](eight-circle-aperiodic-critical/README.md) excludes |A−A|=15.

* The [aperiodic size-sixteen proof](eight-circle-aperiodic-sixteen/README.md) excludes |A−A|=16: the center is the only possible off-circle point.

Only the case with trivial angle-difference stabilizer and |A−A|=17 remains for eight anchors. The [universal quotient reduction](eight-circle-aperiodic-seventeen-rank.md) bounds the remaining configurations by one free angular phase and finite torsion, and the [injective rank-one proof](eight-circle-size-seventeen-injective/README.md) excludes every angular progression in that subcase. The [rank-zero proof](eight-circle-size-seventeen-rank-zero/README.md) also excludes all 83 aperiodic cyclic angle classes. The only remaining case is rank one with a noninjective free projection. The full 17-point problem remains open.
