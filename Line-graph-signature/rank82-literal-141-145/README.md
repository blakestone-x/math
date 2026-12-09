# Rank-82 literal toolkit

Let Q be a connected simple triangle-free graph of maximum degree four, obtained by contracting a specified perfect matching in a simple subcubic graph L of girth at least seven. Write a = 4n(Q) − m(Q) − 1. We establish the smaller scores 32→10, 43→13, 65→19, and 116→33, then show that each factor 141 through 145 supplies **40** acyclic matching edges in L. The new proofs use the [rank-80 literal toolkit](../rank80-literal-138-142/README.md), its earlier inputs, and the independent [factor-143 old score of 39](../rank80-o98-o102/README.md#strict-literal-factor-143). Every new score enters the recurrence only after its certificate.

## Split arithmetic

The [earlier degree-four peel, bridge, and cut rules](../rank70-literal-122-125/README.md#split-and-omission-conventions) apply. A noncut degree-four peel preserves the factor. A bridge leaves factors adding to a. A degree-four cut vertex in a bridgeless quotient gives two shores whose factors add to a−1, and restoring the cut vertex raises either side by two. If the two raw Shi–Xu bounds are one pair short and both ceilings rise on restoring the common cut vertex, their quotient forests glue at it. Otherwise, omit a cut-neighbor in one shore and include the cut vertex in the other. If the omitted neighbor has degree d in its shore A, the leftover factors sum to A−3+d−k with k=1 for d≤2 and k≤2 for d=3. There is then at most one attachment to the opposite witness. At factor 14 the five-vertex unicycle or K3,3 gives four pairs while omitting one of the two nonadjacent cut-neighbors, as proved in the earlier rule.

The following table lists all residual cut repairs as (A, B+2), where A omits one neighbor and B restores the common vertex. The verifier computes the two literal scores.

| Factor | Cut repairs |
|---:|---|
| 32 | (11,22), (14,19) |
| 43 | (11,33), (14,30), (25,19) |
| 65 | (11,55), (14,52), (25,41) |
| 116 | (11,106), (14,103), (25,92) |
| 141 | (11,131), (14,128), (123,19), (21,121), (25,117), (112,30), (39,103), (50,92), (61,81) |
| 142 | (11,132) |

The only deficient bridges are (11,21) at factor 32 and (11,130) at factor 141. Omit each old mouth pair, keeping three on the square. The other shores give respectively six in 11 possible factor decompositions and 36 in 1,057 decompositions. In this reserve step k≤d, and the same sum formula applies. Introduce just the two literal mouths, matching them across the bridge. Each mouth has at most one additional incidence, so the crossing gives one pair and joins the forests without a cycle.

## Bridgeless subcubic stage

Use the published [score-aware block cap](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses) with positive-deficit proper cyclic blocks. The cap directly covers every order other than the following. Quotient order and cycle rank are displayed as (n,r).

* At a32 (12,4), a43 (16,5), a65 (24,7), and a142 (52,14), the [portable literal necklace improvement](../portable-literal-necklace-improvement.md) gives n−r+2: each has r≥4 and n<5(r−1).
* At a32 (13,7), a65 (26,13), a142 (57,29), a143 (57,28), and a144 (58,30), the usual [singleton cross](../rank74-literal-127-129/README.md#hard-subcubic-endpoints-up-to-three-low-vertices) applies with one, two, one, three, and zero degree-two vertices. The residual (order, rank; omission cap) triples are (11,4;2), (24,10;6), (55,26;16), (55,25;16), and (56,27;17). Add the reserved pair to obtain 10, 19, 40, 40, 40.
* At a116 (46,22) and a141 (56,27) there are four degree-two vertices. The four-low argument below applies.
* At a141 (52,15) use the mixed necklace repair below. There is no exceptional order at a145.

### Four-low endpoints

Suppress the four degree-two vertices, obtaining a loopless connected bridgeless cubic multigraph H, of order 42 or 52 respectively. Let W be the set of endpoints of the compressed routes; |W|≤8. If H is 3-edge-connected, any high vertex outside W can be chosen for the singleton cross. Otherwise choose a vertex outside W in a leaf blob of the 2-cut cactus if possible. Its singleton-incidence neighbor is high, and deleting both old pairs leaves the quotient connected, including the reattached paths: no compressed route loses both endpoints. The residual cap is 12 at (44,19) for a116, and 15 at (54,24) for a141. Adding one pair gives respectively 33 and 40.

If every leaf blob is contained in W and H is simple, there are precisely two four-vertex leaf blobs and four compressed routes with distinct endpoints. The blob-cycle incidence tree is a path; if one cactus cycle met both leaves, the two blobs would be the entirety of H, contrary to its order. Therefore the compressed routes must be internal in those leaves. Each leaf is K4 minus an edge, with its two independent internal links subdivided once. This is exactly the six-vertex, rank-two, factor-16 theta with lengths (1,3,3), ports on different long routes. The [previous fixed-theta certificate](../rank76-literal-131-136/README.md#four-low-endpoint-at-a131) is independent of any score on the complementary shore: all 73 compatible literal layouts admit five pairs with one port omitted, or both present in separate components. The complement has factor a+1−16, giving 28 or 35. Combining gives 33 or 40: a new cycle using both cross edges would need to join both theta ports inside the chosen theta witness, which is impossible.

If H has a parallel pair, it consumes at least two lows and |W|≤6. Saturation then requires a two-vertex leaf blob, which is a doubled pair. Its expanded shore is a ring of length four or five. A length-six ring would consume all four lows, giving |W|=2 and excluding another saturated leaf. Omit a port pair, keep three or four, and use the complementary score. At a116 the complement factors are 106 and 103, giving 30 and 29. At a141 they are 131 and 128, giving 37 and 36. Only one attachment remains, proving both targets.

### Mixed necklace at a141

At quotient order 52 and rank 15, a simple cubic kernel already gives sufficient feedback. A doubled kernel route yields a ring of length at least four. Removing that ring in its entirety leaves a connected exterior of rank 13; otherwise one of the two outgoing links would have been a bridge. If the ring length is at least five, the exterior order is at most 47, whose rank-13 block cap is 11. Restore all ring pairs but one branch pair; they attach only once and the cost is at most twelve.

For a four-ring the exterior has 48 vertices. The checker enumerates its possible cyclic-block order and rank budgets using exactly the published caps. The **only** allocation whose certified omission cost could reach twelve has ten (4,1) blocks and one (8,3) block, using all 48 vertices. The first ten blocks are squares, and there are no intervening tree vertices. The bridge-block tree of the exterior is a path between the two former ring contacts, because any off-path bridge would still be a bridge in Q. Restoring the peeled square therefore gives a necklace with eleven square blocks and one rank-three block of order eight. Take six pairs in the latter by its cap. On two adjacent squares reserve their common literal connector as a new match, keeping the three non-mouth pairs in each. In every other square keep three, with a port omitted in one such square to sever a different joining link. The union is acyclic: the two mouth endpoints attach at most once on their sides, and the remaining inter-block links follow a broken necklace. The count is 11·3+6+1=40.

Run `node verify.js | diff -u replay.txt -`. The checker evaluates only bounded split and block arithmetic. The previously verified theta stencil consists of fixed six-pair layouts; no ambient graphs or markings are enumerated here.
