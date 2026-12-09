# Rank-92 literal toolkit: factors 159 through 163

Let Q be a connected simple triangle-free graph of maximum degree four, with a simple subcubic literal expansion L of girth at least seven. The specified perfect matching of L contracts to Q. Set a=4n(Q)−m(Q)−1. Each factor from 159 through 163 gives **45** acyclic matching edges in L. We first prove the smaller scores 57→17, 82→24, 93→27, 104→30, 115→33 and 126→36.

Use the [rank-90 literal toolkit](../rank90-literal-155-159/README.md), its predecessors, and the [old high factor scores](../rank90-o106-o118/README.md#strict-literal-factors-160-through-162). Insert the new scores in the stated order. No rank-92 ordinary-order proof or factor at 164 or higher is an input. These are literal matching counts, not assertions about induced forests of every abstract quotient with the same factor.

## Bridges and cuts

Use the [inherited degree-four peel and split rules](../rank70-literal-122-125/README.md#split-and-omission-conventions). A noncut degree-four peel preserves a. Bridge-side factors add to a. A degree-four cut vertex z in a bridgeless quotient gives two sides each with two contacts to z, of factors summing to a−1. Including z adds two to the chosen side's factor. When the separate raw Shi–Xu ceilings are one short and both rise after including z, glue the two actual quotient forests there. Otherwise omit one z-neighbor on side A and include z on side B. The leftover factors on A sum to A−3+d−k, where d is the omitted neighbor's degree within A, and k=1 for d≤2 or k≤2 for d=3. At most one cross edge joins the resulting literal witnesses. A factor-14 side keeps four while omitting a contact by the earlier unicycle/K3,3 argument.

The residual cut repairs checked numerically are these (A,B+2) pairs:
* 57: (11,47), (14,44), (39,19), (21,37), (25,33).
* 82: (11,72), (14,69), (64,19), (21,62), (25,58), (53,30), (35,48), (39,44).
* 93: (11,83), (14,80), (75,19), (21,73), (25,69), (64,30), (39,55), (46,48).
* 104: (11,94), (14,91), (25,80), (75,30), (39,66).
* 115: (11,105), (14,102), (25,91), (39,77).
* 126: (11,116), (14,113), (25,102).
* 159: (11,149), (14,146), (25,135).

The factor-6 cut side (only at a82) is an edge and cannot see z twice without a triangle. At a57 the cut (28,28) needs one extra observation: omitting a contact gives eight on that side except if its degree is one, in which case the residual factor is 25. If both contacts on that side are leaves, the other leaf persists upon removing the first, so the residual is not the sole potentially short order-nine a25 shape (two squares joined via a middle vertex), which has no leaves. Hence it has eight by the [factor-25 classification and bound](../rank90-literal-155-159/README.md#arbitrary-mouth-reserve-at-factor-25), and adding z to the other side gives factor 30 with nine. If some contact has degree at least two, just omit that one.

Only bridges (11,46) at a57 and (11,71) at a82 need special treatment. Keep three non-mouth pairs on the outer square and omit the old mouth pair c,w on the other shore whose literal endpoint c sees the outer bridge. The ordinary outward reserve succeeds except for the single budget d=k=3 in either case: factors (11,11,21) at A46 give 12, and (11,11,46) at A71 give 19. Use the [nested reserve](../rank88-literal-152-155/README.md#degree-four-splits-and-the-two-nested-reserves): since c already uses its old mate and the exterior bridge, w sees at least two of the three inner components and hence an inner square. Reserve that literal square mouth, matching w to it, and match c outward to the outer square mouth. The old c−w edge can survive, but each newly joined forest fragment attaches to the central pair only once because d=k. This gives 3+12+2=17 or 3+19+2=24. For nonexceptional budgets, the single outward crossing gives 3+13+1 or 3+20+1.

## Subcubic bound and a reusable mixed necklace scheme

Use the [score-aware block cap](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses), including earlier order-specific omission clamps at (10,5) and (20,10). At factors 57,82,93,104,115,126,159, the low-rank exception (n,r) is respectively (21,6), (30,8), (34,9), (38,10), (42,11), (46,12), (58,15). Each satisfies n<5(r−1), so the [portable necklace theorem](../portable-literal-necklace-improvement.md) gives n−r+2, the required count.

The next exceptions at factors 82,93,104,115,126,159 have a common form n=4m+11, r=m+6, with m=5,6,7,8,9,12 respectively. The target is 3m+9. A simple cubic kernel already suffices. A doubled kernel route gives a ring of length at least four; removing it leaves a connected exterior of rank m+4. If the peeled ring has length at least five, its exterior has at most 4m+6 vertices and omission cap at most m+1, which suffices after keeping all but one branch pair on the ring. If the ring has length four, the exact partition check at (N,R)=(4m+7,m+4) shows that cap m+2 can arise only in two allocations:
* m squares and an order-seven/rank-four block with omission cost two;
* m−1 squares and an order-eleven/rank-five block with omission cost three.

Both allocations use all exterior vertices. Its bridge-block tree is a path between the two former ring contacts: a bridge off this path would remain a bridge of Q. There is no unused connector vertex. The exterior thus has two directly adjacent squares. Reserve the literal joining link as a new match, keeping the three non-mouth pairs in both squares and three pairs in every other exterior square. Keep the certified size in the remaining block (five or eight). In the peeled square omit a branch pair to sever a necklace connector. The reserved mouths attach at most once to their own fragments, and the inter-block links follow a broken necklace, so all pairs are acyclic. The two counts are 3(m+1)+5+1 and 3m+8+1, both 3m+9. This single argument covers all six parameter values.

## Singleton crosses and saturated leaves

Use the [singleton cross](../rank74-literal-127-129/README.md#hard-subcubic-endpoints-up-to-three-low-vertices) when an unaffected high x can be chosen. Deleting its pair and the pair of its singleton-incidence neighbor yields a connected residual quotient. After taking the residual witness, match their former literal link, bringing back only its endpoints. It attaches at most once. The exact residual caps are:

| Factor | Original (n,r) | Low vertices | Residual (n,r) | Cap | With cross |
|---:|---|---:|---|---:|---:|
| 57 | (23,12) | 1 | (21,9) | 5 | 17 |
| 82 | (33,17) | 1 | (31,14) | 8 | 24 |
| 93 | (37,18) | 3 | (35,15) | 9 | 27 |
| 104 | (41,19) | 5 | (39,16) | 10 | 30 |
| 104 | (42,22) | 0 | (40,19) | 11 | 30 |
| 115 | (46,23) | 2 | (44,20) | 12 | 33 |
| 126 | (50,24) | 4 | (48,21) | 13 | 36 |
| 159 | (63,30) | 5 | (61,27) | 17 | 45 |
| 159 | (64,33) | 0 | (62,30) | 18 | 45 |
| 160 | (64,32) | 2 | (62,29) | 18 | 45 |
| 161 | (64,31) | 4 | (62,28) | 18 | 45 |
| 162 | (65,33) | 1 | (63,30) | 18 | 46 |

The new factor-57 score legitimately supplies the improvement in the preferred residual for a104. For its saturated five-low case, and the saturated five-low case at a159, use the [rank-78 fixed leaf geometry](../rank78-literal-134-139/README.md#the-five-low-saturated-cactus-endpoint), independent of the complements' scores. At a104 the complementary scores are (27,26,25,24) for rings of length 4–7, (26,25) for five-/six-vertex thetas, and (24,23) for order-six leaves with two or three internal lows. At a159 they are (42,41,40,39), (41,40), and (39,38), respectively. The bounded shores supply respectively (3,4,5,6), (4,5) and (6,7) with their ports absent or separated as needed, giving 30 or 45.

For a126 and a161 at four lows, use the [rank-82 saturated leaf description](../rank82-literal-141-145/README.md#four-low-endpoints). At a126 the complementary scores for the four-ring, five-ring and six-vertex theta are 33,32,31. At a161 they are 42,42,41. With the bounded-shore counts 3,4,5 the targets 36 and 45 follow. In all such cases a new cross-shore cycle would have to connect both bounded-shore ports internally, which its witness excludes. Factor 163 has no exceptional subcubic row.

Run `node verify.js | diff -u replay.txt -`. The exact checker validates the bounded factor and cap computations and the two-pattern block partitions. It generates neither ambient hosts nor full marking layouts.
