# Rank-74 toolkit: strict literal factors 127 through 129

Let Q be a nonempty connected simple triangle-free graph of maximum degree at most four, accompanied by a simple subcubic literal expansion of girth at least seven with a perfect matching whose pair contraction is Q. The factors a=4n(Q)−m(Q)−1 in {127,128,129} each guarantee **36** acyclic matching edges in that expansion. The proof first establishes 95→27, 102→29, 106→30, 113→32 and 117→33. It uses only the already verified [rank-72 literal framework](../rank72-literal-124-125/README.md), [smaller scores](../rank72-literal-small/README.md) and [126–129 scores of 35](../rank72-literal-126-129/README.md). No higher rank-74 strict score is used.

## Hard subcubic endpoints: up to three low vertices

Use the [score-aware positive-deficit cap](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses), evaluating each stage with the earlier scores only. Use its cubic singleton cross also when the original final bridgeless quotient has one, two or three degree-two vertices. Suppress all of them, giving a loopless bridgeless cubic multigraph Q′. A loop would make the only other external link at its branch a bridge. Let W be the endpoints of the compressed routes; there are at most six. If Q′ is 3-edge-connected then choose any ordinary high vertex x outside W. Otherwise choose x in a leaf blob of the 2-cut cactus outside W, as follows.

If Q′ is simple, each of its at least two leaf blobs has at least four vertices: it is an even-order cubic two-shore, and a simple graph on two vertices cannot have boundary two. Their union therefore has more than six vertices. If suppression creates a parallel pair, it needs at least two low vertices by triangle-freeness of the pre-suppression quotient: a direct edge and a length-two route would form a triangle. With three low vertices total there is at most one doubled pair. There is no triple edge: the only triangle-free possibility with at most three lows would be three length-two routes saturating both branch vertices, the entire connected graph on five vertices, below every order under consideration. The endpoints of the doubled pair lie in the same 3-edge-connected blob: its two edges and the path between the remaining incidences form three edge-disjoint paths, with the outside path existing because Q′ is bridgeless. Choose a leaf blob other than that one. It has at least four vertices since it has no internal parallel edges; at most two other endpoints in W can lie there, so x exists.

The [cubic leaf-blob lemma](../rank68-literal-118-121/README.md#minimal-proof-of-the-a104-prerequisite) ensures Q′−{x,y} remains connected for any neighbor y. It applies also to the loopless multigraph: x is not on a doubled pair, and the same boundary-four and cactus argument applies. Choose y at x's literal singleton incidence. Both are degree three in the original pre-suppression quotient, since x is not adjacent to a suppressed vertex. After deleting both entire old matched pairs, connectivity survives when the compressed routes are expanded again. Neither route can lose both endpoints, since x is outside W. Each either survives as a path or attaches to the surviving end as a tree. The new order and rank are n−2 and r−3. Restore only the two literal endpoints of xy, matched to one another, omitting their former mates. Their pair attaches at most once to any residual literal matching forest.

The exact endpoint table is:

| Factor | Original order, rank | Degree-two vertices | Remaining order, rank | Omission cap | Matching size with cross |
|---:|---:|---:|---:|---:|---:|
| 95 | 38,19 | 2 | 36,16 | 10 | 27 |
| 102 | 41,21 | 1 | 39,18 | 11 | 29 |
| 113 | 45,22 | 3 | 43,19 | 12 | 32 |
| 117 | 47,24 | 1 | 45,21 | 13 | 33 |
| 127 | 51,26 | 1 | 49,23 | 14 | 36 |
| 128 | 51,25 | 3 | 49,22 | 14 | 36 |
| 129 | 52,27 | 0 | 50,24 | 15 | 36 |

At every other possible final subcubic order for these factors, and at all orders for a106, the score-aware cap suffices directly. At a127 the upgraded 102/113 scores are what reduce the residual cap at (49,23) to 14, and the strengthened cap also treats the original noncubic order n50.

## Exact factor splits

Use the [standard degree-four peel, bridge reserve, and cut omission](../rank70-literal-122-125/README.md#split-and-omission-conventions). Side factors sum to a for a bridge; at a degree-four cut vertex x in a bridgeless graph they sum to a−1. Including x on either side adds two to its factor. When the two actual Shi–Xu ceilings both rise and were one pair short, glue their actual quotient forests at x (or use separate sides if already sufficient). With literal rematching on the x-side, omit one neighbor of x on the opposite side to leave at most one attachment. At a bridge mouth of degree d≤3, deleting its old pair leaves k≤d components with total factor A−3+d−k. Restoring only the two literal bridge endpoints as a crossing pair then attaches at most once on either side. Omitting a neighbor on a cut side also gives that formula, with k=1 at d=1,2 and k≤2 at d=3. The exact integer checker screens feasible factors by connectedness, degree and Mantel and checks the required reserve/omit scores.

The one bridge deficit among all rows is a127 split (11,116). Omit the square's mouth pair and keep its other three pairs as a path. The exact a116 reserve ledger guarantees 32 on the large side when its mouth pair is omitted. Restore the one cross pair for 3+32+1=36.

The following lists all cut exceptions. The triple notation is (side omitting an x-neighbor, opposite side after including x; scores). A square yields three after omission; the a14 small side yields four from its five-vertex unicycle or K3,3 as in the inherited proof.

| Factor | Exceptional cut repairs |
|---:|---|
| 95 | (11,85; 3+24) |
| 102 | (11,92; 3+26), (14,89; 4+25), (25,78; 7+22), (43,60; 12+17) |
| 106 | (11,96; 3+27) |
| 113 | (11,103; 3+29), (14,100; 4+28), (25,89; 7+25), (54,60; 15+17) |
| 117 | (11,107; 3+30), (58,60; 16+17) |
| 127 | (11,117; 3+33), (14,114; 4+32), (109,19; 30+6), (21,107; 6+30), (25,103; 7+29), (98,30; 27+9), (32,96; 9+27), (39,89; 11+25), (43,85; 12+24), (50,78; 14+22), (54,74; 15+21), (58,70; 16+20), (65,63; 18+18) |
| 128 | (11,118; 3+33) |
| 129 | No residual. |

At factor 127 the further cut (6,120) is impossible, since the factor-six side is an edge and x meeting both its endpoints creates a triangle. Every other cut appears in the table or is covered by the old scores or actual gluing.

Run `node verify.js | diff -u replay.txt -`. The checks are factor split, mouth omission and order/rank arithmetic only, without any graph or marking census.
