# Rank-90 literal toolkit

Let Q be a connected simple triangle-free graph of maximum degree four, with a simple subcubic literal expansion L of girth at least seven. Thus a designated perfect matching of L contracts to Q. Write a=4n(Q)−m(Q)−1. We prove **44** acyclic matching edges in L for each factor 155–159, and the additional strict scores 50→15, 68→20 and 137→39.

Use the [rank-88 literal toolkit](../rank88-literal-152-155/README.md), its predecessors, and the independently proved [factor 130→37](../rank90-literal-130/README.md#strict-literal-factor-130). Insert the new scores for 50, 68, 137, and then 155 through 159 in this order. No new ordinary-order ledger or new score at 160 or higher is used.

## Degree-four splits

The [existing peel, bridge and cut rules](../rank70-literal-122-125/README.md#split-and-omission-conventions) apply. A noncut degree-four peel preserves a; a bridge gives shore factors adding to a. For a cut vertex z in a bridgeless quotient the sides have two links apiece to z and factors adding to a−1; including z on either side increases its factor by two. When both raw Shi–Xu ceilings rise and the disjoint total is one short, their quotient forests combine at z. Otherwise omit one z-neighbor on side A and include z on side B. The factors after omission sum to A−3+d−k, where d is the omitted neighbor's degree within the side, k=1 for d≤2, and k≤2 for d=3. There is at most one surviving cross attachment. A factor-14 side keeps four pairs while omitting one z-neighbor by the established five-vertex unicycle or K3,3 rule.

The exact checker certifies the following residual cuts, written (A,B+2):
* 50: (11,40), (14,37), (21,30), (25,26).
* 68: (11,58), (14,55), (21,48), (25,44), (39,30).
* 137: (11,127), (14,124), (21,117), (25,113).
* 155: (11,145), (14,142), (21,135), (25,131), (126,30), (39,117).
* 156: (11,146).

At the bridges (11,57) for a68, (11,126) for a137, and (11,144) for a155, reserve three pairs on the square without its old mouth pair and reserve the literal mouth on the other side. The other side has respectively at least 16,35,40 pairs after omitting its mouth pair, by the exact reserve formula with k≤d. Bring back both mouths only, as a new matching edge across the unique bridge. Each mouth attaches at most once to its side, and the resulting counts are 20,39,44. The only other bridges requiring repair are the two factor-50 cases below.

### Arbitrary-mouth reserve at factor 25

In a factor-25 shore, any literal boundary endpoint p of an exterior bridge can be reserved while keeping seven matching pairs and inducing a forest on their endpoints together with p. The factor and connectedness force at least nine quotient vertices, and order ten or more has [a25→8](../rank78-literal-134-139/README.md#factor-25-at-order-at-least-10). At order nine the connected quotient is bicyclic. If its cycles meet, omit a shared cycle vertex (a theta branch or figure-eight junction) to keep eight forest pairs. If its cycles are disjoint and directly joined, either two squares plus at most one pendant vertex or a square and pentagon fill the order. In both cases reserve their literal connector as a new match with all other old pairs retained except the two old mouth pairs. The two cycle fragments are forests and any pendant pair causes no cycle, giving eight. Thus the only possible hard shape consists of two squares joined through one intervening quotient vertex.

Given eight acyclic pairs, if p is covered, remove its current matching edge and its partner, keeping p reserved. If p is not covered, insert it, after omitting one matched pair at a neighbor if necessary: the outer bridge already takes one incidence, so p has at most two interior contacts. This leaves at most one attachment and at least seven pairs. In the hard shape, if p is in a square omit its former partner and keep the other three pairs of that square, three in the other square and the intervening pair. Its at most one remaining incidence keeps the result acyclic. If p is a member of the intervening pair p,w, w owns at least one of the two links to the squares. Reserve the literal mouth on such a square, keep three other pairs there and three in the other square, and match w across its square link. The reserved p remains; the two squares each attach to p,w at most once, giving seven pairs plus p in a forest.

At a50 bridge (25,25), use both reserves and match the reserved mouths across the bridge to get 7+7+1=15. At (11,39) reserve the outer square's mouth and keep three. Omitting the old mouth pair c,w in the 39 side gives at least eleven by the exact reserve table except for two budgets: d=k=2 with (11,25), or d=k=3 with (11,11,14). These give ten. The exterior bridge already uses one edge at c, and c was formerly matched to w, so w has at least one inner link if d=2 and at least two if d=3. Choose a component touched by w, choosing a square if d=3. It is a square or the factor-25 shore and admits a full-count mouth reserve just proved. Match w to that reserved endpoint and c to the outer square's mouth. Each inner component attaches to the central old pair at most once, since d=k, so the two crossings are acyclic and give 3+10+2=15.

## Subcubic block caps and mixed necklaces

Use the [score-aware positive-deficit cyclic block cap](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses), retaining the order-specific a25 clamp from rank 78 and the [exact order-20/rank-10 clamp](../rank88-literal-152-155/README.md#subcubic-block-cap-and-mixed-necklaces) for a50. The latter proof uses two lows and residual (18,7) with cap four. Thus it supplies the exact subcubic a50 endpoint independently of the new bridge proof; there is no circular use of the full factor-50 bound. With the cut, bridge and endpoint checks, all other a50 subcubic orders are already covered.

At a68 order25/rank7, a137 order50/rank13, and a156 order57/rank15 use the [portable necklace theorem](../portable-literal-necklace-improvement.md), giving n−r+2 because n<5(r−1).

Four harder rows have a mixed necklace repair. At (n,r)=(51,16) for a137 and (57,16),(58,19),(59,22) for a155, a simple cubic kernel suffices. A doubled route forms a ring of length ell≥4. Removing the ring leaves a connected exterior of rank r−2 by bridgelessness. For a137 and the a155 orders 58 and 59, the cap is already sufficient if ell≥5; for a155 order57 it suffices if ell≥6. In the remaining lengths, the exact checker enumerates all exterior cyclic-block profiles reaching the one-short cap. For order51 these are 10 squares plus (7,4;cost2), or 9 squares plus (11,5;cost3). At order58 there are 10 squares plus (14,7;cost4); at order59, 8 squares plus (23,12;cost7). At order57 and ell=5 there are 11 squares plus (8,3;cost2). At order57 and ell=4 the seven profiles in the receipt all have at least eight square blocks, at most two other blocks and at most one unused vertex.

In every such profile the bridge-block tree of the exterior is a path between the former ring contacts: a bridge off that path would remain a bridge of the whole quotient. The unused vertices, if any, are singleton blocks along the path. Consequently some consecutive exterior blocks are both squares, with a direct joining link. Reserve that actual link as a new pair, keeping three in each of those squares. Elsewhere keep three per square, use the certified cap on the other cyclic blocks, and keep all fixed pairs at unused vertices. On the peeled ring omit one branch pair and keep every other pair. Its missing branch port kills a necklace connector, so there is no new cycle, and each of the reserved mouths attaches at most once inside its own square. This preserves the cap witnesses while adding one more pair, exactly the deficit. The table verifier checks every displayed partition and the gain in each.

## Singleton crosses and saturated leaves

The singleton cross deletes an unaffected high pair and the pair of its singleton-incidence neighbor. The residual remains connected, and reintroducing only the two crossing endpoints as a new match adds one pair without a cycle. The available caps are:

| Factor | Original (n,r) | Low vertices | Residual (n,r) | Cap | After crossing |
|---:|---|---:|---|---:|---:|
| 68 | (27,13) | 3 | (25,10) | 6 | 20 |
| 137 | (54,25) | 6 | (52,22) | 14 | 39 |
| 137 | (55,28) | 1 | (53,25) | 15 | 39 |
| 155 | (61,28) | 7 | (59,25) | 16 | 44 |
| 155 | (62,31) | 2 | (60,28) | 17 | 44 |
| 156 | (62,30) | 4 | (60,27) | 17 | 44 |
| 157 | (63,32) | 1 | (61,29) | 18 | 44 |
| 158 | (63,31) | 3 | (61,28) | 18 | 44 |
| 159 | (64,33) | 0 | (62,30) | 18 | 45 |

For up to three lows, use the [ordinary singleton-cross argument](../rank74-literal-127-129/README.md#hard-subcubic-endpoints-up-to-three-low-vertices). For a156 with four lows, the [rank-82 saturated analysis](../rank82-literal-141-145/README.md#four-low-endpoints) reduces to a ring of factor 11 or 14, or theta of factor 16, with shore sizes three, four or five. The complement factors 146,143,141 give 41,40,40. For a137 with six lows the [rank-88 six-low result and geometry](../rank88-literal-152-155/README.md#six-low-saturation-at-a152) apply unchanged: select the same bounded shore and use the new complements computed in the receipt. The cases are rings (three to seven kept pairs), order-four leaves (four or five), and order-six leaves (six or seven). All complement sums are at least 39. The quoted proofs concern only the geometry, so neither uses the a137 or a156 score being proved here.

### Seven-low saturation at a155

Suppress the seven degree-two vertices. The resulting loopless cubic kernel H of order 54 is bridgeless. Let W be the affected endpoints. We have |W|≤14. If H is 3-edge-connected or a cactus leaf blob has a vertex outside W, the above singleton cross applies. Otherwise every leaf lies in W. Internal leaf graphs are bridgeless and have two outgoing links at distinct vertices (an internal bridge either is a bridge of H or cuts with an outgoing link, contradicting its blob). A leaf with v kernel vertices and l internal lows expands to a connected two-shore of order v+l and rank v/2, since the boundary cuts can be placed immediately outside the two original ports. Its complement is connected by bridgelessness; the factors sum to 156.

If there is a two-vertex leaf, its shore is a ring of length four through nine. Omit one port, keep all other pairs, and use the tabulated complements; each total is at least 44.

Otherwise each leaf has even order at least four. There is a leaf of order four with at most three internal lows, one of order six with two or three internal lows, or one of order eight with exactly three internal lows. In fact if two leaves have order four, at least one uses at most three lows. If only one has order four and it uses at least four, the remaining low budget is at most three, so another leaf has order six or eight (an order-ten leaf must cover eight non-port vertices and needs at least four internal compressed routes). If no leaf has order four, |W|≤14 permits just two leaves, and their sizes are 6,6 or 6,8. One spends at most three lows. In each case a leaf with order six or eight must have at least two or three internal lows, respectively, to cover all its non-port vertices.

On an order-six leaf with two or three lows, omit a degree-two port, leaving a connected rank-two quotient of order seven or eight. Retain six or seven pairs by the old factor-19 or factor-22 bound. The complements have size 38 or 37. On an order-eight leaf with three lows, omitting a port leaves order ten and rank three, so factor 27 gives eight pairs; complement factor 127 gives 36.

An order-four leaf with one or two lows and no parallel pair is a previously checked five-/six-vertex theta with ports on different routes. It gives four/five with a port omitted or both separated, and the complementary factors 143/140 give 40/39. With three lows its expanded shore has order seven and rank two, so omit one of its degree-two ports and one more pair on the surviving cycle, for five. Complement factor 137 gives 39. If an order-four leaf has a doubled pair and exactly two internal lows, both lows must be on the two parallel routes; the two other kernel vertices must be the ports and have compressed outgoing routes to lie in W. Shift the cut along one outgoing route by including its first low vertex in the chosen shore. This adds one vertex and one edge, preserving rank two and connectivity of both shores. Now omit the *other* original port from the theta and one pair on the remaining cycle, again keeping five of the seven shore pairs with a port omitted and using the a137 score. This resolves the parallel case without assuming any new theta stencil.

Whenever both cross links survive, the chosen small witness places its two ports in different components. Thus no cycle can be created by combining it with the complementary witness.

Run `node verify.js | diff -u replay.txt -`. The verifier checks bounded split, reserve, order/rank and block partition arithmetic. It does not enumerate ambient graphs or markings.
