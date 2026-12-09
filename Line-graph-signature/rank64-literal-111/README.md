# Rank-64 toolkit: strict literal factor 111

Let Q be a nonempty connected simple triangle-free graph of maximum degree at most four, equipped with its literal expansion: a simple subcubic graph of girth at least seven with a perfect matching whose pair contraction gives Q. If a=4n(Q)−m(Q)−1=111, the expansion has **31** acyclic matching edges. Use the [rank-62 inherited strict literal table](../rank62-o70-o72/README.md#strict-literal-factors-108-through-110), omitting a100. No later factor or optional a96/a104/a107 score is used.

## Bridge and degree-four cut reductions

Use the usual degree-four peel and bridge/cut gluing. Bridge factors sum to 111. A noncut degree-four peel preserves the factor and the literal hypotheses. At a degree-four cut vertex x of a bridgeless quotient, each side meets x twice and their factors sum to 110. If two separate literal witnesses suffice, omit x; if both actual Shi–Xu ceilings rise on adding x to the two sides and their raw sum was one short, glue the resulting actual quotient forests at x. All smaller proper components involved have spare incidence for the earlier a15 and a19 endpoint restrictions.

The companion exact checker leaves one bridge deficit (11,100) and the cut list below. At the bridge the factor-11 side is a square, by connectedness, the degree bound, and Mantel. Omit the pair containing its literal bridge endpoint b, keeping the other three square pairs as a forest. On the larger side omit the pair v containing its bridge endpoint c. Its internal quotient degree d is between one and three, since one incidence led across the bridge. If k components remain, then 1≤k≤d and the remaining factors sum to 100−3+d−k. The exact integer replay verifies at least 27 pairs for all 572 feasible factor multisets in this sum, using prior literal scores and Shi–Xu. Restore just b and c, matched by their bridge edge. Each has at most one other retained incidence, since its old matching edge and this bridge originally used two of its three literal incidences. This glues the two forests and gives 3+27+1=31. In particular no strict score 100 is assumed.

## Cut-side omissions

For a cut side of factor A, omit an x-neighbor v to leave at most one attachment to the side containing x. Its internal degree d is from one to three and its remaining factors sum to A−3+d−k if k components remain. For d=1 the remainder is connected. For d=2 it is connected as well: otherwise a component not containing x's other neighbor would have only one link to v, a bridge in the original quotient. For d=3 there are at most two components, since any component not containing the other x-neighbor requires two links to v. The checker confirms post-omission guarantees 11,12,15,16,20 for A=40,44,55,59,74 respectively, for all necessary factor tuples with these restrictions. All previous literal conditions remain valid, because any new component has at least one original incidence to the omitted vertex.

Here are the complete exceptional cut repairs. The named retained smaller forest in each construction omits at least one of the two neighbors of x on its own side; including x on the other side changes that side's factor by two. If a row reverses the roles, it is the larger side that omits a neighbor.

| Cut factors | Repair |
|---|---|
| (6,104) | Factor six is an edge; x meeting both ends would form a triangle. |
| (11,99) | Use a three-pair square path omitting one neighbor of x, plus factor 101 with x, for 3+28. |
| (14,96) | Use four on the small side and factor 98 with x, for 4+27. The small side is a five-vertex unicycle or K3,3. Omit a neighbor on the cycle in the first; in K3,3 the two x-neighbors are in the same bipartition class, so choose the other class and the third vertex in their class. |
| (21,89), (25,85), (29,81) | Include x on the larger side at factors 91,87,83, for 25,24,23 pairs respectively. After omitting one small neighbor, degree three already gives respectively 6,7,8 by AMT, since its remaining numerator is A−3+d. Degree two leaves connected factors 19,23,27; if both neighbors are leaves, deleting one leaves factors 18,22,26. These also give 6,7,8. |
| (36,74) | Include x at a38→11, omit a neighbor on a74 to get 20. |
| (40,70), (44,66) | Omit a small neighbor to obtain 11 or 12, and include x on the larger side to obtain a72→20 or a68→19. |
| (48,62) | Include x at a64→18. On a48 omit one x-neighbor: degree one leaves a45→13; degree two gives connected a46→13 by Shi–Xu. Degree three leaves total factor at least 46, since there are at most two components, again giving at least 13. |
| (51,59) | Include x at a53→15 and omit one neighbor on a59 for 16. |
| (55,55) | Include x at a57→16 and omit one neighbor from the opposite a55 for 15. |

All joins where x is kept have at most one attachment across the split. Since no additional shared vertices or edges are introduced by the literal rematches, they preserve acyclicity.

## Final subcubic stage

The final connected bridgeless subcubic quotient has n=38,…,44 and rank 3n−111. It has positive degree deficit at every such order, because 2(111+1)−5n≥4. Use the [published enhanced literal cap](../rank58-o70-o80/README.md#the-a100-improvement), not its factor-100 score: only a positive-deficit cyclic block is needed, including after discarding a doubled ring, and an exact six-pair rank-three block costs one by the literal a15 repair. A proper cyclic block has an attachment giving spare internal incidence; every component outside a discarded doubled ring also has such an attachment because the original quotient was connected. Removing one pair from the ring leaves a path or tree of its other pairs with at most one outside attachment. Thus its restoration glues even if the outside literal witnesses rematch endpoints. The recurrence certifies 36,34,32,31,31,31,31 matching edges for n=38,…,44 respectively.

Run `node verify.js | diff -u replay.txt -`. This enumerates bounded factor arithmetic and subcubic order/rank states, not graphs or markings.
