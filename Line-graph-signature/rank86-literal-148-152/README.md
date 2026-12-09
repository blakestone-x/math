# Rank-86 literal toolkit

Let Q be a connected simple triangle-free graph of maximum degree four with a literal expansion L of girth at least seven: L is simple subcubic with a specified perfect matching whose pair contraction gives Q. Write a = 4n(Q) − m(Q) − 1. We show **42** acyclic matching edges in L for each factor 148–152, after improving a123 to **35**.

The initial score table comes from the [rank-84 literal toolkit](../rank84-literal-145-151/README.md) and its predecessors. New scores are introduced in the order 123,148,149,150,151,152. No rank-86 ordinary ledger or score at 153 or higher is an input.

## Degree-four cases

Use the [ordinary degree-four peel and the bridge/cut rules](../rank70-literal-122-125/README.md#split-and-omission-conventions). A noncut degree-four peel preserves a, and a bridge leaves factors adding to a. At a degree-four cut vertex z in a bridgeless quotient the two shores have two links each to z and factors adding to a−1. Restoring z on one side raises its factor by two. If raw Shi–Xu ceilings rise on both sides and the disjoint sum was one short, glue the two quotient forests at z. Otherwise omit an x-neighbor on one shore A and restore the cut vertex on the other shore B. The new factors on the A side sum to A−3+d−k, for deleted internal degree d and k components (k=1 for d≤2, k≤2 for d=3). The two literal witnesses then have at most one attachment. For a factor-14 shore, four pairs are available after omitting one of the two nonadjacent cut-neighbors in an order-five unicycle or K3,3, as in the earlier literal rule.

The remaining cuts, as (A,B+2), are:
* 123: (11,113), (14,110), (25,99), (61,63).
* 148: (11,138), (14,135), (130,19), (21,128), (25,124), (119,30), (39,110), (50,99), (61,88).
* 149: (11,139).
There are no other outstanding cuts, or bridges apart from (11,137) at factor 148. In that bridge case keep three pairs in the square after omitting its original mouth pair. On the 137 side omit its corresponding pair. The reserve formula, now with k≤d, gives at least 38 through all 1,191 possible leftover factor decompositions. Match the two original mouth endpoints across the bridge, bringing back neither former partner. Both endpoints can attach to the side forests at most once, giving 3+38+1=42 without a cycle.

## Strict literal factors 148 through 152

Together with the preceding arguments, the following subcubic analysis proves the claimed strict scores. Use the [score-aware positive-deficit cyclic block cap](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses), with the [order-specific a25 score](../rank78-literal-134-139/README.md#factor-25-at-order-at-least-10) clamping cost two at order 10 and rank 5. At the subcubic endpoint the verifier checks all orders permitted by n≤m≤3n/2. The only remaining rows are listed below.

At a123 order 45, rank 12, and a148 order 54, rank 14, the [portable necklace bound](../portable-literal-necklace-improvement.md) applies: n<5(r−1), giving n−r+2, respectively 35 and 42.

The singleton crosses have the following residual caps. Choose a suitable high vertex unaffected by suppression, and its neighbor on its singleton literal incidence. Delete both corresponding pairs; the quotient stays connected by the standard [up-to-three-low lemma](../rank74-literal-127-129/README.md#hard-subcubic-endpoints-up-to-three-low-vertices), or by the five-low argument below. The residual order and rank decrease by two and three. Restore the actual crossing endpoints only, obtaining a new match that attaches at most once.

| Factor | Original (n,r) | Low vertices | Residual (n,r) | Omission cap | After crossing |
|---:|---|---:|---|---:|---:|
| 123 | (49,24) | 3 | (47,21) | 13 | 35 |
| 148 | (59,29) | 3 | (57,26) | 16 | 42 |
| 149 | (59,28) | 5 | (57,25) | 16 | 42 |
| 149 | (60,31) | 0 | (58,28) | 17 | 42 |
| 150 | (60,30) | 2 | (58,27) | 17 | 42 |
| 152 | (61,31) | 1 | (59,28) | 17 | 43 |

There is no exceptional order for a151. The only cases not settled by this table and the portable necklace theorem are the two mixed-necklace rows below and the saturated part of the five-low row.

### Two mixed necklaces at a148

At (n,r)=(55,17) or (56,20), the simple cubic kernel bound already suffices. Otherwise a doubled route gives a ring of length at least four. Removing this ring leaves a connected exterior of rank r−2 by bridgelessness. If its length is at least five, the exterior has at most n−5 vertices: the relevant block caps are 12 or 13, respectively. Keep all but one of the original ring pairs, omitting a branch pair so the ring fragment attaches at most once. This gives the target.

For a four-ring the exterior has order N=n−4. The exact cap check lists every cyclic-block partition whose cumulative omitted pair count could reach the one-short limit: 13 at (N,r−2)=(51,15), or 14 at (52,18). This leaves exactly the following allocations, using all vertices, where the last block is listed as (order, rank; maximum omission cost).

| Original (n,r) | Exterior square blocks | Remaining exterior block |
|---|---:|---|
| (55,17) | 11 | (7,4;2) |
| (55,17) | 10 | (11,5;3) |
| (56,20) | 8 | (20,10;6) |

The bridge-block tree of the exterior is a path between the two former ring contacts, because a bridge off that path would still be a bridge in Q. There are no spare vertices between its cyclic blocks. Reinserting the peeled square produces a cyclic necklace. As in the [rank-82 mixed necklace repair](../rank82-literal-141-145/README.md#mixed-necklace-at-a141), choose a direct link between adjacent squares and use its two literal mouths as a new match. In those squares omit the original mouth pairs and keep the three others; in another square omit a port for a different link, and keep three per square everywhere else. Use the tabulated cap in the remaining non-square block. There is no new cycle because the restored mouths have at most one local attachment each and an inter-block link is absent. The three totals are respectively 12·3+5+1, 11·3+8+1, and 9·3+14+1, all 42.

### Five-low saturation at a149

Suppress the five degree-two vertices of the (59,28) quotient. The cubic kernel H has order 54, with no loop or triple class, and the affected endpoint set W has size at most ten. Choose a high vertex outside W in a cactus leaf blob, or anywhere outside W if H is 3-edge-connected. The ordinary connectivity argument for the singleton cross applies: no suppressed path loses both its endpoints. The residual cap is in the table above.

When every leaf blob is contained in W, the structural [rank-78 five-low cactus analysis](../rank78-literal-134-139/README.md#the-five-low-saturated-cactus-endpoint) is unchanged; it only requires the cubic kernel to have more than eight vertices. A leaf of kernel order two gives a ring of length 4–7, so omit a port and keep respectively 3–6 pairs. Otherwise, if there is a leaf of order six its expanded order is eight or nine, with rank three. Omit a degree-two port pair, leaving a connected rank-two quotient with factor 19 or 22 and score six or seven. If neither leaf size occurs, choose an order-four leaf with at most two internal low vertices. The earlier argument excludes an obstructive doubled leaf by W saturation; this leaves a fixed five- or six-vertex theta with the two ports on different routes. Its checked literal witness uses four or five pairs with a port omitted or both in distinct components.

The complement factors of these chosen two-shores, respectively, are 139,136,133,130 for rings, 129,126 for the order-six leaves, and 137,134 for the two thetas. The earlier scores are 39,38,37,36; 36,35; and 38,38, respectively. Adding the shore scores yields at least 42 in every case. A new cycle using both attachment edges would require the two ports connected inside the chosen leaf witness, which the port condition precludes.

Run `node verify.js | diff -u replay.txt -`. The verifier checks bounded factor splits, omission budgets, and cyclic-block arithmetic. Fixed theta endpoint layouts were verified in the cited rank-78 proof; there is no host or marking census here.
