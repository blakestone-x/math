# Rank-88 literal toolkit

Let Q be a connected simple triangle-free graph of maximum degree four with a literal expansion L of girth at least seven: L is simple subcubic and has a specified perfect matching whose pair contraction gives Q. Set a=4n(Q)−m(Q)−1. We show **43** acyclic matching edges for each factor 152–155. First we prove the smaller scores 61→18, 86→25, 97→28, 108→31 and 119→34.

Use the [rank-86 literal toolkit](../rank86-literal-148-152/README.md), the old [a153/154 scores of 42](../rank86-o102-o112/README.md#strict-literal-factors-153-and-154), and their predecessors. New scores are inserted in the displayed order, followed by 152–155 in increasing order. No new rank-88 ordinary ledger or score at 156 or higher is used.

## Degree-four splits and the two nested reserves

The [inherited peel, bridge, and cut conventions](../rank70-literal-122-125/README.md#split-and-omission-conventions) apply. Removing a degree-four noncut vertex preserves a, and bridge factors add. At a degree-four cut vertex in a bridgeless quotient, the sides have two links apiece to it and their factors sum to a−1. Adding the vertex to one side raises its factor by two. If both raw Shi–Xu ceilings rise and their disjoint sum was one short, the two quotient forests can be glued at the common vertex. Otherwise omit one cut-neighbor in side A and restore the cut vertex on the opposite side B. With deleted internal degree d, the residual factors on A sum to A−3+d−k, where k=1 for d≤2 and k≤2 for d=3. This leaves at most one cross attachment. A factor-14 side gives four pairs while omitting a cut-neighbor, by the earlier unicycle or K3,3 rule.

The following are all residual cuts, in (A,B+2) notation. The checker certifies the two counts for each.

| Target factor | Remaining cut repairs |
|---:|---|
| 61 | (11,51), (14,48), (21,41), (25,37) |
| 86 | (11,76), (14,73), (68,19), (21,66), (25,62), (57,30), (35,52), (39,48) |
| 97 | (11,87), (14,84), (21,77), (25,73), (68,30), (39,59), (46,52) |
| 108 | (11,98), (14,95), (25,84), (39,70), (50,59) |
| 119 | (11,109), (14,106), (25,95), (50,70) |
| 152 | (11,142), (14,139), (21,132), (25,128) |

The only bridge exceptions are (11,50) at a61 and (11,75) at a86. In each, keep three non-mouth pairs on the first square and remove the pair c,w containing the literal bridge mouth c on the other shore. The reserve split formula allows k≤d. On the factor-50 shore all budgets yield at least 14 except one: d=k=3 with factors (11,11,25), giving 13. At factor 75, after inserting the new factor-61 score, the only budget below 21 is d=k=3 with factors (11,11,50), giving 20. In both exceptional budgets each remaining component has exactly one link to c,w. The outer bridge already uses an incidence at c, and c is also matched to w in the original expansion, so w receives at least two of the three inner links. In particular w sees one of the two inner squares. Keep three pairs in that square, omit its old mouth pair, and match its mouth to w. Also match c outward to the mouth of the original outer square. The only additional link between these two fresh pairs is the old c−w edge, and each of the three inner witnesses has at most one attachment to c,w. Thus this is an acyclic witness. The two new pairs give respectively 3+13+2=18 and 3+20+2=25. Outside the unique exceptional budget, use just the single outward reserve cross, giving 3+14+1 or 3+21+1.

## Subcubic block cap and mixed necklaces

Use the [positive-deficit score-aware cyclic block recurrence](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses), retaining the earlier order-specific a25 clamp at (order,rank)=(10,5). Also, an exact bridgeless subcubic block of order 20 and rank 10 has two low vertices and factor 50. The [two-low singleton cross](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses) leaves order 18/rank 7, cap four, and hence yields 18−4+1=15. Clamp the cap at (20,10) to five before the monotone envelope. This proof uses only smaller residual orders and does not assert a generic factor-50 improvement.

The important low-density exceptions are (n,r)=(32,10),(36,11),(40,12),(44,13),(56,16) at factors 86,97,108,119,152. The simple cubic kernel feedback bound suffices. If a doubled route exists, peel its ring, which has length at least four, leaving a connected exterior of rank r−2. If the ring has length at least five, the exterior cap on n−5 vertices is already one below the target omission budget; keep all ring pairs except one branch pair, so the ring fragment attaches at most once. For a four-ring, the only exterior block partition reaching the one-short cap has k=(n−12)/4 square blocks and a single order-eight/rank-three block with cost two; all vertices are used. Here k=5,6,7,8,11, respectively. This is the exact integer partition check in the verifier.

The exterior bridge-block tree is a path between the two ring contacts, because any bridge off that path would remain a bridge in Q. Reinserting the peeled square gives a cyclic necklace with k+1 squares and the one order-eight block. Reserve a direct connecting edge between adjacent squares as a new literal match, keeping the three non-mouth pairs in each. Keep three in each other square, omitting the port pair at another connector in some such square. Keep six pairs in the order-eight block. Each of the new mouths has at most one attachment to its square, and the inter-block links form a broken necklace. Thus the count is 3(k+1)+6+1, the promised size in each row.

## Remaining subcubic endpoints

At a153 order56/rank15, the [portable necklace theorem](../portable-literal-necklace-improvement.md) gives 56−15+2=43 since 56<5(15−1). Every other outstanding subcubic row uses the established singleton cross or its saturated cactus substitute. Delete the pair of an unaffected high vertex x and that of its singleton-incidence neighbor y; if x is outside the affected endpoints in a leaf blob (or H is 3-edge-connected), their deletion leaves the quotient connected. Restoring just the endpoints of the new matching edge xy after using the residual cap adds one pair at no cycle cost.

| Factor | Original (n,r) | Degree-two vertices | Residual (n,r) | Cap | With cross |
|---:|---|---:|---|---:|---:|
| 86 | (34,16) | 4 | (32,13) | 8 | 25 |
| 97 | (39,20) | 1 | (37,17) | 10 | 28 |
| 108 | (43,21) | 3 | (41,18) | 11 | 31 |
| 119 | (47,22) | 5 | (45,19) | 12 | 34 |
| 119 | (48,25) | 0 | (46,22) | 13 | 34 |
| 152 | (60,28) | 6 | (58,25) | 16 | 43 |
| 152 | (61,31) | 1 | (59,28) | 17 | 43 |
| 153 | (61,30) | 3 | (59,27) | 17 | 43 |
| 154 | (62,32) | 0 | (60,29) | 18 | 43 |
| 155 | (62,31) | 2 | (60,28) | 18 | 43 |

For a86 at four lows the [previous saturated leaf argument](../rank82-literal-141-145/README.md#four-low-endpoints) gives a ring of factor 11 or 14 with three or four pairs, or a six-vertex theta of factor 16 with five pairs. Complementary factors 76,73,71 give 22,21,20, supplying 25. For a119 at five lows use the [rank-78 five-low geometry](../rank78-literal-134-139/README.md#the-five-low-saturated-cactus-endpoint). Its possible two-shore types are rings of order four through seven, either five-/six-vertex theta, or a leaf of kernel order six with two or three internal lows. The complementary scores in these three groups are (31,30,29,28), (30,29), (28,27), respectively. They combine with respectively (3,4,5,6), (4,5), (6,7) on the bounded shore, for 34 in each case. The port condition prevents cycles across the cut.

### Six-low saturation at a152

The suppressed loopless bridgeless cubic multigraph H has order 54. Its affected set W, consisting of endpoints of the six compressed routes, has size at most 12, or at most 10 if H has a doubled pair (the two parallel routes spend at least two lows and give the same endpoints). If H is 3-edge-connected, or some leaf blob of its 2-cut cactus has a vertex outside W, the preceding singleton cross applies. Suppose every leaf blob is contained in W. Each blob has two outgoing links at distinct ports, and a saturated leaf with v vertices and l internal low vertices lifts to a two-shore of order v+l and rank v/2: cut the outgoing links adjacent to the leaf ports, putting any lows on those outgoing routes in the complementary shore. Both shores are connected, and their factors sum to 153. The internal leaf is bridgeless: any internal bridge separating the ports would make a two-cut with an outgoing link, violating the blob decomposition; one not separating the ports would remain a bridge of H.

If there is a two-vertex leaf, its expanded shore is a ring of length four through eight. Omit one port and keep all its other pairs. Its complement scores, in order, are 40,39,38,37,36, giving 43.

Assume every leaf has order at least four. There is always an order-four leaf with at most three internal lows, or an order-six leaf with two or three. Indeed two order-four leaves cannot both use four internal lows; if a unique order-four leaf uses four, another leaf then has at most two internal lows and cannot have order eight (its six non-port vertices would require at least three internal compressed routes). Thus that other leaf has order six. If there is no order-four leaf then W forces exactly two order-six leaves, one with at most three lows. An order-six leaf needs at least two internal lows to cover its four non-port vertices.

For an order-six leaf with two or three lows, omit one degree-two port from its expanded shore. This leaves order seven or eight and rank two, giving six or seven pairs by factor 19 or 22. The complement gives 37 or 36, for 43.

An order-four leaf needs at least one internal low. With three, its expanded shore has order seven and rank two. Omit one port, then one pair on the remaining unique cycle, retaining five. Complement factor 134 gives 38, so no six-pair theta repair is required here. With one or two internal lows and simple kernel leaf, the shore is one of the prior five-/six-vertex theta shapes with ports on distinct routes. The [fixed endpoint certificate](../rank78-literal-134-139/README.md#the-five-low-saturated-cactus-endpoint) gives four or five, with one port omitted or the two ports separated. The complementary factors 140 and 137 give 39 or 38.

The only unaddressed choice would be an order-four leaf with a doubled pair and exactly two internal lows. Both lows are on the two parallel routes, so each of its two remaining vertices needs a compressed outgoing link to lie in W. Those distinct links spend at least two more lows. Another leaf therefore has at most two internal lows; it has order four or six by |W|≤10, and works above unless it too is an order-four doubled leaf with two lows. In that last case the two doubled classes force |W|≤8, so W is exactly the vertices of the two leaves. Both outgoing suppressed links from either leaf must end in the other leaf, disconnecting their union from the rest of the 54-vertex H. This is impossible. Hence a valid shore always exists; the port omission or separation allows independent complementary witnesses to glue.

Run `node verify.js | diff -u replay.txt -`. The verifier checks bounded split, cap, and block partition arithmetic, reusing the earlier fixed theta geometry. There is no ambient graph or marking census.
