# Rank-72 toolkit: strict literal factors 124 and 125

Let Q be a nonempty connected simple triangle-free graph of maximum degree four. Its literal expansion is a simple subcubic girth-at-least-seven graph with a perfect matching whose pair contraction gives Q. We prove **35** acyclic matching edges at factors a=4n(Q)−m(Q)−1 equal to 124 and 125. The argument first upgrades smaller factors 92→26, 99→28, 103→29, 110→31 and 114→32, and is conditional only on the [rank-70 literal scores](../rank70-literal-122-125/README.md) and their earlier inputs.

## Score-aware block cap and singleton crosses

Use the [positive-deficit block recurrence](../rank58-o70-o80/README.md#the-a100-improvement), with one legitimate strengthening. At an exact connected bridgeless subcubic block with o vertices and rank r, its literal factor is 3o−r. If an already proved literal matching score f is available at that factor, the omission cap may be replaced by the minimum of the old cap and o−f, before taking the monotone envelope in o. Here an omission cap counts the loss in number of matching pairs, not fixed quotient vertex deletions. A proper cyclic block in a connected subcubic quotient has positive deficit, as it has a bridge attachment to the rest. Trees are cost-free, and literal witnesses on different cyclic blocks combine across the bridge tree. In the doubled-route case, peel a branching pair on the ring; the other ring pairs attach by at most one edge and remain a forest even if the outside block rematches. This justifies using the altered recurrence both in the remaining cyclic blocks and after the singleton cross below. In the verifier each stage uses **only the earlier scores**, then inserts its result. It rejects missing cap entries at any noncubic order.

The [cubic singleton-cross lemma](../rank68-literal-118-121/README.md#minimal-proof-of-the-a104-prerequisite) chooses x in a leaf blob of the 2-cut cactus (or any vertex of a 3-edge-connected cubic graph). Deleting x together with any neighbor y leaves it connected. This property also holds in a loopless cubic multigraph: if xy is doubled, deleting its endpoints leaves at most two outgoing incidences, so there cannot be two surviving components in a bridgeless graph. For multiplicity one, the same boundary-four and cactus proof applies.

The lemma also gives a useful cross when a bridgeless subcubic triangle-free simple graph has exactly one or two degree-two vertices. Suppress these vertices and let W be the endpoints of the suppressed routes (at most four). The resulting cubic multigraph has no loop, since a suppressed loop would have a sole outgoing bridge. With just one low vertex no parallel edge can be created, by triangle-freeness. With two lows, any newly doubled edge consumes both low vertices: either its two routes both have length two, or a length-three route is parallel to a direct edge. In either case the whole set W consists of this same pair of endpoints. If the suppressed graph is simple and has a 2-cut, its two or more leaf blobs each have at least four vertices (a cubic two-shore has even order, and two vertices cannot have boundary two in a simple cubic graph). Thus there is a leaf blob vertex x outside W. If a double edge exists, at most one leaf blob is that two-vertex pair covered by W, and some other leaf blob supplies x. In the 3-edge-connected case just choose x outside W; all endpoint orders below contain far more than four high vertices.

Choose y at the singleton literal incidence of this high vertex x. Because x is outside W, y is also an old degree-three vertex. Delete both entire old pairs. The result is connected, even after the originally suppressed routes are restored: each route either survives intact or becomes a tree path attached at its surviving endpoint (x is not an endpoint, so a route cannot lose both ends). The new order is n−2 and rank r−3. Restore only the literal edge xy as a new match without bringing back the former mates. Its singleton endpoint has no further incidence and its other endpoint has at most one, so it attaches at most once and gains one pair.

## Factor arithmetic and rescoring

Use the [rank-70 peel, bridge reserve and cut omission rules](../rank70-literal-122-125/README.md#split-and-omission-conventions). Factor sides of a bridge sum to a. At a degree-four cut vertex x in a bridgeless graph they sum to a−1; restoring x on either side increases that side's factor by two. The two ordinary Shi–Xu forests glue at x when both ceilings rise and their prior sum was one short. When using a literal score at x's side, omit an x-neighbor in the other side to allow just one cross attachment. All earlier a15/a19 proper-side restrictions hold by the spare incidence. The verifier screens feasible split factors by connectedness, maximum degree and Mantel.

Only the following cut deficits remain. Each row gives A (the side omitting an x-neighbor), B+2 (the opposite side's factor after including x), and the two scores. A factor-11 square gives 3 by omitting one x-neighbor. A factor-14 side (five-vertex unicycle or K3,3) gives 4 by the [earlier small-side argument](../rank70-literal-122-125/README.md#split-and-omission-conventions). Other omission entries are exact integer certificates: if the omitted neighbor has internal degree d, remaining factors sum to A−3+d−k, with k=1 for d≤2 and k≤2 for d=3.

| Target factor | (A, B+2; scores) |
|---:|---|
| 92 | (11,82; 3+23) |
| 99 | (11,89; 3+25), (14,86; 4+24), (25,75; 7+21), (36,64; 10+18), (47,53; 13+15) |
| 103 | (11,93; 3+26), (51,53; 14+15) |
| 110 | (11,100; 3+28), (14,97; 4+27), (25,86; 7+24), (36,75; 10+21), (47,64; 13+18), (51,60; 14+17) |
| 114 | (11,104; 3+29), (51,64; 14+18) |
| 124 | (11,114; 3+32), (14,111; 4+31), (106,19; 29+6), (21,104; 6+29), (25,100; 7+28), (95,30; 26+9), (32,93; 9+26), (36,89; 10+25), (84,41; 23+12), (43,82; 12+23), (47,78; 13+22), (73,52; 20+15), (51,74; 14+21), (69,56; 19+16), (58,67; 16+19), (62,63; 17+18) |
| 125 | (11,115; 3+32), (51,75; 14+21), (62,64; 17+18) |

At factor 124 the additional cut (6,117) is impossible because a factor-six connected side is a single edge and x meeting both ends gives a triangle. The only unresolved bridges occur at factor 124: (11,113), (51,73), (62,62). Omit both mouth pairs; the reserve ledgers yield 3+31, 14+20, 17+17 respectively, and the literal crossing gives the remaining pair. The factor-11 square keeps the other three pairs directly. There are no other unresolved bridges, including at factor 125.

In each final bridgeless subcubic branch the exact score-aware cap certifies the target except possibly at the last listed order; the verifier prints the full rows. The exceptions use the singleton-cross argument above, with the residual omission cap computed before adding the current score:

| Factor | Old order, rank | Degree-two vertices | Residual order, rank | Omission cap | With cross |
|---:|---:|---:|---:|---:|---:|
| 92 | 37,19 | 1 | 35,16 | 10 | 26 |
| 99 | 40,21 | 0 | 38,18 | 11 | 28 |
| 110 | 44,22 | 2 | 42,19 | 12 | 31 |
| 114 | 46,24 | 0 | 44,21 | 13 | 32 |
| 124 | 50,26 | 0 | 48,23 | 14 | 35 |
| 125 | 50,25 | 2 | 48,22 | 14 | 35 |

In particular the formerly one-short noncubic a124 order n49/r23 now gets 35 directly: after the smaller literal scores, its connected block cap is 14 rather than 15. The score-aware recurrence also reduces the cubic n50 cross's residual cap at (48,23) from 15 to 14.

Run `node verify.js | diff -u replay.txt -`. This checks just bounded factor, omission, and order/rank arithmetic; it generates no graph or marking census.
