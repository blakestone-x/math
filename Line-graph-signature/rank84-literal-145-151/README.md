# Rank-84 literal toolkit: factors 145 through 151

Let Q be connected, simple, triangle-free and of maximum degree four, with a literal expansion L of girth at least seven. Thus L is simple subcubic, with a specified perfect matching whose pair contraction gives Q. Write a = 4n(Q) − m(Q) − 1. We prove **41** acyclic matching edges in L at every factor from 145 through 151, after establishing the smaller strict scores 79→23, 90→26, 101→29 and 112→32.

This uses the [rank-82 toolkit](../rank82-literal-141-145/README.md), the already established [old factors 146/147→40](../rank82-o98-o106/README.md#strict-literal-factors-146-and-147), and their predecessors. Neither the rank-84 ordinary ledger nor a rank-84 high-order proof is an input. At each stage new scores are inserted only after proof; the smaller factors come before factors 145–151, and the latter are proved in increasing order. Factor 152 and higher already give 41 by [the portable uniform bound](../linear-high-order-bound/README.md).

## Degree-four cases

Use the [standard factor split, peel, and reserve rules](../rank70-literal-122-125/README.md#split-and-omission-conventions). Removing a degree-four noncut vertex preserves a and the hypotheses. A bridge gives factors adding to a. For a cut vertex of degree four in a bridgeless quotient, the shore factors add to a−1, and restoring the cut vertex gives a factor increment of two on that shore. If the separate raw Shi–Xu bounds are one pair short and both ceilings rise when the cut vertex is restored, their quotient forests glue there. Otherwise, omit one cut-neighbor on one side and include the cut vertex on the other. A side A losing an internal degree-d vertex leaves k components with total factor A−3+d−k; here k=1 for d≤2, and k≤2 for d=3. Their literal witnesses attach at most once to the larger witness. For factor 14 one can always retain four while omitting one of the two cut-neighbors: a neighbor on the cycle of a five-vertex unicycle, or both neighbors in their common part of K3,3.

Here are all residual cuts, recorded as (A, B+2) with A reserving the omitted neighbor and B restoring the cut vertex. The verification computes each valid pair of counts.

| Target factor | Remaining cut repairs |
|---:|---|
| 79 | (11,69), (14,66), (61,19), (21,59), (25,55), (50,30), (39,41) |
| 90 | (11,80), (14,77), (21,70), (25,66), (61,30), (39,52) |
| 101 | (11,91), (14,88), (25,77), (39,63), (50,52) |
| 112 | (11,102), (14,99), (25,88), (50,63) |
| 145 | (11,135), (14,132), (21,125), (25,121) |

The only bridge needing a separate repair is (11,68) at factor 79. Omit both old mouth pairs, retaining three other pairs on the square. Allowing k≤d on the factor-68 side gives 220 possible decompositions of the remaining factors; all yield at least 19. The reserved cross between just the two original mouth endpoints adds the 23rd pair. Both endpoints have at most one link to their previous side after omitting their former mates, so the combined witness is acyclic. There are no remaining split cases at factors 146–151.

## Bridgeless subcubic cases

Use the [score-aware feedback block cap](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses) for the connected subcubic branch. In particular at exact block order 10 and rank 5 the factor is 25, and the [order-sensitive factor-25 literal theorem](../rank78-literal-134-139/README.md#factor-25-at-order-at-least-10) improves the omission cost to two. Apply this clamp at that exact state, before taking the monotone envelope in order. It is not a new guarantee at order nine. This already absorbs the apparent mixed-necklace cap deficits at a79,n30; a90,n34; a101,n38; a112,n42; and a145,n54, without requiring any new structure.

The remaining low-rank rows a79 (29,8), a90 (33,9), a101 (37,10), a112 (41,11), a145 (53,14), in (order, cycle rank) notation, are all covered by the [portable necklace theorem](../portable-literal-necklace-improvement.md): the guaranteed size n−r+2 is at least the respective target because n<5(r−1).

The only other residual rows use the [singleton-cross argument](../rank74-literal-127-129/README.md#hard-subcubic-endpoints-up-to-three-low-vertices), including the four-low extension below. Suppress the low vertices, choose a suitable high vertex x outside the affected endpoints, and let y be its neighbor on the singleton literal incidence. Deleting both old pairs gives a connected quotient of order n−2 and rank r−3 because no suppressed path loses both endpoints. Restoring only the literal endpoints on xy gives a new pair and at most one attachment. The exact residual caps are as follows.

| Factor | Original (n,r) | Number of low vertices | Residual (n,r) | Omission cap | With cross |
|---:|---|---:|---|---:|---:|
| 79 | (32,17) | 0 | (30,14) | 8 | 23 |
| 90 | (36,18) | 2 | (34,15) | 9 | 26 |
| 101 | (40,19) | 4 | (38,16) | 10 | 29 |
| 112 | (45,23) | 1 | (43,20) | 12 | 32 |
| 145 | (58,29) | 2 | (56,26) | 16 | 41 |
| 146 | (58,28) | 4 | (56,25) | 16 | 41 |
| 147 | (59,30) | 1 | (57,27) | 17 | 41 |
| 149 | (60,31) | 0 | (58,28) | 17 | 42 |

At four lows, use the [rank-82 saturated cactus proof](../rank82-literal-141-145/README.md#four-low-endpoints) with the following changed complementary scores. Let H be the cubic kernel after suppression, and let W be the endpoints of the four compressed routes. If H is 3-edge-connected, choose x outside W. If not, choose x outside W in a leaf blob if possible, and use the residual cap above. In the saturated case all leaf blobs lie in W. If H is simple, the only possibility is two order-four leaves with two independently subdivided internal links each; their fixed six-vertex theta shore has factor 16. The previous exact stencil supplies five on one shore, with an outer port omitted or both outer ports separated. If H has a doubled pair, W has size at most six. One saturated leaf then has two kernel vertices and lifts to a ring of length four or five, since a six-ring would spend all four low vertices and leave no second saturated leaf. Its factor is 11 or 14; omit one port to take three or four. In each case the opposite shore can be taken independently, since a new cycle crossing twice would require a path between both ports in the first witness.

| Target factor | Ring of length four | Ring of length five | Theta |
|---:|---|---|---|
| 101 | Complement a91→26; 3+26 | Complement a88→25; 4+25 | Complement a86→24; 5+24 |
| 146 | Complement a136→38; 3+38 | Complement a133→37; 4+37 | Complement a131→37; 5+37 |

Thus the above crossing table also covers saturation at 101 and 146. In particular **a149 already reaches 42 in its sole exceptional cubic row**; a148, a150 and a151 have no exceptional subcubic row. None of the high factors depends on the ordinary-order ledgers.

Run `node verify.js | diff -u replay.txt -`. The exact verifier checks only bounded split, omission and block-cap arithmetic. The four-low proof uses the previously verified fixed theta stencil; there is no new ambient host or marking census.
