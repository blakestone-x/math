# Rank-78 bridge support: literal factors 109 and 120, and a reserved factor-123 mouth

A **literal quotient** here is a nonempty connected simple triangle-free graph Q of maximum degree four, obtained by contracting a perfect matching in a simple subcubic graph of girth at least seven. Its factor is a=4n(Q)−m(Q)−1. We prove **31** acyclic matching edges in the expansion at a=109 and **34** at a=120. Moreover, if a connected side of a quotient bridge has a=123, one may omit its bridge-mouth pair and still obtain **34** literal matching edges on that side. No larger rank-78 factor is assumed.

## Degree-four reductions and exact splits

Use the [published bridge, cut and peel conventions](../rank70-literal-122-125/README.md#split-and-omission-conventions) and prior literal scores, in particular the [score-aware cap and singleton cross](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses), [rank-74 smaller factors](../rank74-literal-small/README.md), and [rank-76 factors 87 and 98](../rank76-literal-small/README.md). The checked score table contains only earlier scores before each stage; the 109 improvement is inserted before testing 120.

At a bridge the two ordinary quotient factors sum to a. The literal witnesses combine across at most one original edge. With the established scores there are **no** deficient bridge splits at either stage. In particular at a120 the possible (11,109) bridge uses a square's three and the newly proved 31. In a bridgeless quotient a noncut degree-four pair may be removed preserving the factor (induct on the order). At a degree-four cut pair x, there are exactly two sides with two contacts each. Their factors sum to a−1 without x, and adding x on one side raises its factor by two. Easy rows use earlier literal scores on both disjoint sides, or the actual Shi–Xu induced forests on the enlarged sides when both raw ceilings rise. If both latter forests include x, identify that common quotient vertex; if one omits x, combine with the other side's raw forest on the disjoint side. The inherited proper-side restriction excludes the upper four-regular a15/a19 exception.

The remaining cut rows have the following literal repairs. Omit an x-neighbor on the smaller side and include x with the larger side. At most one literal attachment survives from the smaller side to the enlarged side, even if those local witnesses rematch.

| Target factor | Old side factors | Scores after omission and enlargement |
|---:|---|---|
| 109 | (11,97), (14,94), (25,83), (43,65) | 3+28, 4+27, 7+24, 12+19 |
| 120 | (11,108), (14,105), (25,94) | 3+31, 4+30, 7+27 |

The factor-11 square and factor-14 unicycle or K3,3 have the established single-neighbor omission scores three and four. In the other omitted sides (factors 25 and 43), the removed pair has internal degree d∈{1,2,3}; if k components remain, their factors sum to A−3+d−k. For d≤2 there is one component, and for d=3 there are at most two. Indeed a component not meeting the other x-neighbor needs at least two attachments to the removed pair, by original bridgelessness. Exact arithmetic gives seven and twelve respectively on all these decompositions, as recorded by the verifier.

## Final subcubic cases

Use the score-aware positive-deficit recurrence on every possible order from ceil((a+1)/3) to floor(2(a+1)/5), at cycle rank 3n−a. The only uncovered states and their repairs are:

| Factor | Quotient order/rank | Repair |
|---:|---|---|
| 109 | 40/11 | ring peel or ten-square necklace |
| 109 | 44/23 | cubic singleton cross; residual 42/20, omission cap 12 |
| 120 | 44/12 | ring peel or eleven-square necklace |
| 120 | 48/24 | two-low singleton cross; residual 46/21, omission cap 13 |

For either singleton cross, apply the [cubic/two-low lemma](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses). Deleting the old pairs at the chosen neighboring high vertices leaves a connected residual as listed. Restore only the actual edge between their literal endpoints, not their old mates. Its singleton endpoint has no other retained attachment and the other endpoint has at most one. Thus the outcome sizes are 42−12+1=31 and 46−13+1=34.

For the other two endpoints, follow the [square-necklace proof](../rank74-literal-small/README.md#square-necklace-extremum). A simple cubic suppression kernel gives the compatible feedback cap floor((2r−2)/3). Otherwise choose a doubled route; its two paths make a ring of at least four quotient vertices. Omitting an old branch pair leaves the other ring pairs forming a forest with at most one edge to the exterior. The exterior is connected: if its two attachment ends were in different components, an attachment would be a bridge, contrary to the assumption in the final subcubic case. If the ring uses at least five vertices, the exterior has rank r−2 and at most n−5 vertices, respectively (35,9) or (39,10). The checked caps are eight and nine, so one loss on the ring costs at most nine or ten in total.

If the ring has length four, the exterior has n−4=4(r−2) vertices, at rank r−2. If two of its cycles intersect, they contain a theta in a subcubic graph. Deleting its branch drops cycle rank by two while preserving connectivity (all three neighbors remain joined through the theta). Deleting one vertex per remaining independent cycle costs at most r−3 overall in the exterior. Along with the single ring loss this again suffices. Otherwise all exterior cycles are vertex-disjoint and span the cycle space, so they are exactly r−2 squares covering every exterior vertex. Their bridge tree is a path between the peeled ring's two attachments, since an off-path bridge would remain a bridge of the original quotient. Restoring the peeled ring therefore gives a cyclic necklace of r−1 squares, ten or eleven respectively.

Keep three old pairs per square and add one new literal crossing pair on a necklace link. In the two incident squares, omit the old pairs used by that link's endpoints, then restore just the two endpoints as the new pair. Either restored endpoint has at most one attachment to its three remaining pairs. On another connector omit one port in one square, while still keeping three pairs there. The remaining inter-square links follow a path, so the union is acyclic. It has 3·10+1=31 or 3·11+1=34 pairs.

## The reserved factor-123 mouth

Let a connected side of a quotient bridge have A=123, and let q be its old mouth pair. The internal quotient degree d of q is between one and three: it is connected and nontrivial, and the original bridge consumes one of its at most four incidences. Delete q. If k components remain, then 1≤k≤d and their factor sum is A−3+d−k. Using the verified earlier scores and only the two improvements above, every case has a summed literal guarantee of at least 34:

| Internal degree d | Components k | Integer factor rows | Minimum |
|---:|---:|---:|---:|
| 1 | 1 | 1 | 34 |
| 2 | 1 | 1 | 34 |
| 2 | 2 | 53 | 34 |
| 3 | 1 | 1 | 34 |
| 3 | 2 | 53 | 34 |
| 3 | 3 | 821 | 34 |

This is a bridge-mouth statement, not an upgrade of the general factor-123 score. In particular a bridge with factors (11,123) has a 38-edge acyclic matching: omit both old mouth pairs, keep three old pairs on the square and the 34 reserved pairs on the other side. Restore only the actual two bridge endpoints as one new matching edge. It has at most one retained attachment on each side, because its old mates are omitted, so it creates no cycle.

Run `node verify.js | diff -u replay.txt -`. This checks bounded factor splits, omission/reserve arithmetic, and the numerical order/rank caps and necklace/cross states. No quotient or literal graph census is used.
