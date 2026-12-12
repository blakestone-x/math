# Rank-74 toolkit: three smaller factors and the square necklace

For a connected simple triangle-free quotient Q of maximum degree four with a simple subcubic literal expansion of girth at least seven, whose fixed perfect matching contracts to Q, the factors a=4n−m−1 of 54, 58, 76 give respectively **16, 17, 22** acyclic matching edges in the literal expansion.

Use the [rank-72 and rank-74 literal scores and score-aware cap](../rank74-literal-127-129/README.md), with the [earlier reserve and omission convention](../rank70-literal-122-125/README.md#split-and-omission-conventions). At a bridge the side factors sum to a, and at a degree-four cut vertex x of a bridgeless graph they sum to a−1; restoring x on a side increases its factor by two. The exact feasibility scans leave just the deficits given below. At a cut, omit one x-neighbor in the first side, and include x in the second. Three square pairs attach at most once; factor 14 yields four as a five-vertex unicycle or K3,3. The other omission guarantees are checked by the A−3+d−k decomposition.

| Factor | Outstanding cuts (side omitting x-neighbor, side including x at its new factor; scores) |
|---:|---|
| 54 | (11,44; 3+13), (14,41; 4+12), (21,34; 6+10), (25,30; 7+9) |
| 58 | (11,48; 3+14), (14,45; 4+13), (25,34; 7+10) |
| 76 | (11,66; 3+19), (14,63; 4+18), (25,52; 7+15), (32,45; 9+13) |

The bridge deficits are (11,43) at a54 and (11,65) at a76. Omit the square's literal bridge-mouth pair, taking three original pairs forming a path, and omit the other mouth pair. The exact reserve ledgers give respectively twelve and eighteen on the other side. Match the two mouth endpoints across the bridge, restoring neither former partner. The crossing has at most one attachment on either side and gives the final pair.

## Square necklace extremum

The basic connected bridgeless subcubic block cap settles all orders except n20/r6 and n22/r12 at a54, and n28/r8 at a76. The cubic n22 case uses the earlier singleton cross, leaving order20/rank9 for an enhanced omission cap five, and then gains one: 20−5+1=16.

For the other two orders, a simple cubic kernel has feedback bound floor((2r−2)/3), already sufficient. A doubled route gives a ring of at least four vertices. If it has at least five, one omission on the ring and the enhanced cap on at most n−5 ordinaries of rank r−2 suffice; the checker gives caps three at (15,4) and five at (23,6). The remaining case is a doubled four-ring. Its two branch vertices have one outside link each. Removing the entire ring leaves a connected graph of order 4(r−2) and rank r−2. Otherwise one of those two outside links would have been a bridge in the original quotient. Omitting one branch pair while retaining the other ring pairs leaves a literal tree attaching to that exterior at most once.

If two cycles of the exterior intersect, they have a theta, since the graph is subcubic. A theta branch deletion drops the cycle rank by at least two, so its ordinary feedback cost is at most r−3 (delete one vertex per remaining unit of rank), plus the single omitted ring pair. This already gives the required total. Otherwise all exterior cycles are vertex-disjoint. They span the cycle space, so there are exactly r−2 cycles. Since the exterior has 4(r−2) vertices and girth at least four, these are disjoint squares covering all its vertices. They join through a tree of bridges. This tree must be a path between the two external ports of the peeled square, since any off-path bridge would remain a bridge of the original quotient. Consequently the original quotient is a cyclic necklace of five or seven squares joined consecutively by one link each.

Choose any one connecting link to become a new literal matching edge. In each of its two incident squares omit the old pair containing its endpoint, keep the other three original pairs, and restore only the reserved literal endpoint. This endpoint uses its joining-edge and former-mate incidences, so it has at most one additional incidence to the other three pairs in its own square. Each other square retains three original pairs, and in one such square omit the quotient port of another connector. Thus at least one other connector of the necklace is absent. Each square witness is a forest, and the inter-square attachments follow a path, hence cannot form a cycle. The new crossing is one extra match beyond three per square, giving 5·3+1=16 or 7·3+1=22.

Run `node verify.js | diff -u replay.txt -`. It checks split and omission arithmetic, caps, and the degrees and orders in both necklace cases. There is no graph or marking census.
