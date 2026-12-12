# Rank 40, ordinary order 28, high ordinary girth: complete proof

**Theorem.** Let K be a connected simple bridgeless cubic graph on 28 ordinary vertices, of girth at least six. Subdivide any 25 of its distinct ordinary links once to obtain U. Then U admits an acyclic matching of size at least 19. This is the high-girth O28 branch only.

Here U has 53 vertices and 67 edges and represented rank 40. Use the [verified order-28 hexagon geometry and transfers](https://github.com/blakestone-x/math/blob/ea093c62d4d71270a3aca80e7ecf2a8d46a1ffd9/Line-graph-signature/rank34-o28/hexagon-transfers.md): every hexagon is induced and its ports have distinct exterior owners (two contacts from one exterior vertex make a cycle of length at most five). Its ordinary exterior is connected: a tree component would have an exterior vertex with at least two hexagon neighbors, while two cyclic components using at most six ports in total need at least 26 exterior vertices by the short-shore bounds, exceeding the available 22. A bare hexagon or one with at least four marked sides gains one pair over the [rank-38 constructive unit theorem](https://github.com/blakestone-x/math/blob/51f11e52d3d4bb16787ee1b74597e193eeeee12d/Line-graph-signature/rank-thirty-eight-exact-max.md) via the [bare-ring](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed) or [pure-hexagon](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) transfer. Henceforth assume neither kind of hexagon occurs. In particular the decorated girth is at least seven, and the marked ordinary graph itself has girth at least seven.

## Quotient, normalized erasures, and reached density

Follow the matching calculus from [rank 38, ordinary order 28](https://github.com/blakestone-x/math/blob/1f7d3d972919090b44c169bd680c2fc0d3ae406d/Line-graph-signature/rank38-o28/README.md). Choose a maximum matching maximizing the number t of exposed ordinary vertices, and let d be the matching deficiency. Tutte–Berge gives 3d≤25 for a nonempty optimizing separator: each odd component has at least two cut incidences, and an odd boundary-two component must contain a degree-two unit, whereas all other odd components give at least three incidences. An empty separator would give d=1. Thus d is 1,3,5,7. Let S be the exposed ordinary vertices, X the selected ordinary-ordinary pairs, and L the ordinary links of exposed units. Then
```
h=(53−d)/2,    x=|X|=(3+d)/2−t,    z=|L|=d−t,
feedback budget h−19=(15−d)/2 .
```
In particular 0≤t≤min(d,(3+d)/2). The exposed ordinary vertices S are independent in K. Contract the matching pairs after deleting exposed vertices. The resulting triangle-free quotient Q is K−S−L with X contracted. Induced forests of Q lift to acyclic matchings. Ordinary feedback vertices before contraction can be projected to the quotient at no extra cost, because an intact quotient cycle expands to an ordinary cycle through the contracted dimers.

Use the established alternating reachability normalization: the reached ordinary marked graph H, on A, avoids S and every endpoint of X. It is a union of connected components of positive excess, and the total excess is z. As in the prior reachability normalization, H has minimum degree two. In every component keep a spanning unicycle and orient it with one incoming retained unit per ordinary. Then L comprises the z discarded links; every erased link has a retained H-detour. These detours survive deleting S and any chosen OO pairs. Any new choice of spanning unicycle rematches with the same S and OO pairs. In particular v=|A|≤25−z. An ordinary link internal to A that is not in H is unmarked: its unit, if marked, is exposed or matched to a reached endpoint, hence would be reached. If there are k' such links, the ordinary boundary of A is δ=v−2z−2k'.

The [ordinary path count used at rank 38](https://github.com/blakestone-x/math/blob/1f7d3d972919090b44c169bd680c2fc0d3ae406d/Line-graph-signature/rank38-o28/README.md#reached-graph-and-pure-forcing) applies to H or a union of its components, with at most two extra unmarked internal links. Writing w for the order, u for the excess and e22 for the number of degree-two to degree-two links, there are 5w+34u+2e22 directed nonbacktracking paths of lengths zero through three. At girth seven their endpoints are distinct per start, so w(w−5)≥34u. If not, a hexagon has at most two unmarked links, giving the already-handled pure transfer. For a union of reached components of excess 1,2,3,4,5,6,7, this yields the order lower bounds 9,12,13,15,16,17,19 respectively. Whenever z=4, H is connected: it has order at most 21, while two components of positive excess summing to four need at least 9+13 or 12+12 vertices and three need at least 27. Similarly H is connected for z≥5 in the used range; two components either both have excess ≥2 and need at least 24, or one has excess ≥4 and the other needs at least nine, giving at least 24. A retained reached unicycle has a fully marked cycle of length at least seven.

## An ordinary feedback ledger

We reuse the [rank-38 O32 feedback tokens](https://github.com/blakestone-x/math/blob/51f11e52d3d4bb16787ee1b74597e193eeeee12d/Line-graph-signature/rank38-o32/README.md#a-feedback-budget-for-each-ordinary-component). A cyclic ordinary shore of K with boundary 2,3,4,5 requires at least 14,13,12,11 vertices respectively; an ordinary tree of boundary b has order b−2. All proper ordinary cuts have size at least two. For any proper subgraph of K, split cyclic blocks at bridges, then suppress degree-two paths to bridgeless cubic kernels. A doubled-pair removal costs one feedback vertex, drops rank by two and uses at least six ordinary vertices that are absent from the residual cyclic blocks. The simple kernels use the bounds tabulated in rank 38. In particular a sound upper estimate F(o,r) for an ordinary component of order o and rank r is the maximal total cost among multisets of tokens with total rank r and total order at most o, with tokens (rank, minimum order, cost):
```
(1,6,1), (2,6,1), (3,10,2), (4,11,2), (5,12,3), (6,13,3),
(r,2r,floor((2r−2)/3)) for r≥7.
```
The (2,6,1) doubled-pair token dominates the separate theta token. Token size charges are on disjoint ordinary vertices. The ledger is a conservative overestimate; it does not presume these profiles can all be realized.

Discard k selected OO pairs and let D be their ordinary endpoints together with S. Take the component shores of K−D. The L erasings preserve their connectedness by the reached detours. For one such shore let o be its order, b its cut to D, l its internal erasure count, and r its remaining rank. Then
```
Σo=28−t−2k,    Σb=|δ(D)|,    Σl=z,    r=1+(o−b)/2−l .
```
A shore of unerased rank R=r+l>0 obeys the cyclic shore minima above. If l>0, it contains its reached graph of excess l, giving the preceding reached order minimum, and r≥1. A shore of order six and unerased rank one is a hexagon with six distinct cut owners in D, so requires |D|≥6. For every scope below the post-discard feedback target is (15−d)/2−k.

### Choice of discarded dimers and geometry

* At (d,t)=(1,0) there are exactly two OO pairs. Discard both. If nonadjacent, D consists of two independent dimers and has boundary eight. Otherwise D is a P4 (any second inter-dimer edge violates the girth), of boundary six.
* At (d,t)=(3,0),(5,0), there are respectively three and four OO pairs. The quotient is triangle-free, so two can be chosen nonadjacent. Discard them; D is again two independent dimers with boundary eight.
* At (d,t)=(1,1),(3,1),(5,1), discard one OO pair, preferring a free pair (one with no contact to the exposed ordinary) when possible. D is a free dimer and a singleton, of boundary seven, or a P3, of boundary five. A hit dimer cannot have two contacts to the exposed ordinary, by girth.
* In all other ledger rows retain all OO pairs, so D=S has cut 3t. The remaining two d=7 cases t=0,1 are handled directly below.

When D consists of two independent dimers, no tree shore is possible. A singleton cannot touch both endpoints of any dimer, so cannot have all three attachments. Each leaf of a larger tree must touch one endpoint of each dimer. If the tree has order two, its two leaves make a short cycle using contacts to one dimer. For a larger tree the parent of a leaf cannot have tree degree two (its own dimer contact would give a short cycle), and no two leaves share a parent (their contacts to the same dimer make a cycle of length at most five). Hence the leaves inject into tree vertices of degree three, impossible in a subcubic tree.

When D is a free dimer and a singleton, any tree shore would have cut at most five (another shore uses at least two of the seven ports; the entire remainder on 25 ordinary vertices is not a tree with that boundary). This would give order at most three. A singleton touches both dimer endpoints and makes a triangle, whereas both leaves of a tree on two or three vertices must touch the deleted singleton, giving a short cycle. Thus this is also tree-free.

When D is P3 or P4, any outside vertex has at most one contact to D: two contacts along this path make a cycle of length at most five. No tree shore is possible. Under boundary five or six, two cyclic shores need at least 26 ordinary vertices and three cyclic shores cannot fit either. Only 25 or 24 ordinary vertices survive, respectively, so K−D stays connected.

When t=2 and k=0, there cannot be a tree shore of order at most three: a singleton cannot have three contacts to two deleted vertices; the two leaves of an order-two or order-three tree would both touch both deleted vertices, giving a short cycle. Larger t rows use no extra tree restriction.

The companion `feedback-ledger.js` considers all nondecreasing component multisets consistent with these displayed constraints. Each row sums F(o,r), over all 285 integer profiles in 19 parameter rows. Only the following two component profiles exceed the feedback target; their coordinates are (o,b,l,r):
```
(d,t)=(5,0), independent dimers: (24,8,5,4), target 3, token bound 4.
(d,t)=(5,1), hit dimer:          (25,5,4,7), target 4, token bound 5.
```

### Repairs for the two integer exceptions

**Deficiency five, no exposed ordinary.** Four disjoint C6 blocks are the only token multiset of rank four on at most 24 ordinary vertices costing more than three. The four rings exhaust the ordinary order, so there could be no other cycle besides their four hexagons. The retained fully marked H-unicycle cycle has length at least seven, contradicting this profile. Thus the cost is at most three after the two initial OO deletions.

**Deficiency five, one exposed ordinary and a hit discarded pair.** The only offending token profile on at most 25 ordinary vertices and rank seven is two rings R1,R2 and a bridgeless rank-five ordinary block B (minimum order 12), leaving at most one further ordinary vertex. There are no other cycles. After contracting the three cyclic blocks, the two or three bridges of the remaining connected graph form a tree, and at most one bridge joins the two rings to each other. The two rings therefore have at most four retained external incidences altogether. Their total ordinary boundaries in K are at least 12, since each has length six or seven and no chord. At most five incidences go to D, so some erased link g leaves a ring. H is connected since z=4.

* If the fully marked retained H cycle lies in B, restore such a g and erase a marked link f on the retained H cycle in B. Removing that cycle edge leaves a spanning tree before the substitution, so the exchanged H remains a spanning unicycle. Delete the ring endpoint of g and one vertex of the other ring. B−f is connected of rank four and order at most 13, so the token bound is two. The old bridges cannot create a cycle after g is blocked. This uses at most four feedback deletions after the initial dimer.
* If the retained H cycle is a ring, it is exactly a C7, denoted R1; R2 is a C6, B has order 12, and no spare ordinary vertex remains. At most three of the seven R1 ports go to D (each outside ordinary sees at most one vertex of a C7 by girth), and at most two remain as bridges. So an erased g leaves R1. If it goes to R2, restore g and erase a marked link f on R1, then delete g's R2 endpoint. This clears both rings and g for one vertex, and B costs at most three. If g goes to B, its endpoint in B already has at least two B-internal incidences and cannot also be a retained bridge owner. Thus its retained H-bypass contains a B-internal link f. Restore g and erase this f on the new cycle given by g plus its bypass, preserving a spanning unicycle. Delete g's R1 endpoint and one on R2, and use at most two feedback vertices in B−f, as before.

All cases of this ledger therefore meet their feedback target.

## The two remaining deficiency-seven cases

At t=0, z=7 and v≤18, contrary to the reached-density inequality v(v−5)≥34·7. The pure transfer already handles the contradiction.

At t=1, z=6 and v≤19. The path inequality yields v≥17. At v=17 the lower bound is 5v+34z=v², but each degree-two root can reach at most 1+2+4+8=15 endpoints in three steps; there is a degree-two vertex since 2z=12<17. Therefore v≥18. At v=18 an extra internal unmarked chord increases the excess to seven and violates the same inequality. At v=19 such a chord would make the order-nine exterior have boundary at most five. An exterior of order nine at such boundary has no cyclic component by the ordinary shore bounds, but a forest of order nine has boundary at least eleven. Thus there are no extra internal unmarked links in either case. A marked spanning tree of H with an omitted ordinary root gives v−1 interior pairs, and the root may be chosen freely. Every inside cut owner is unique on the inside, because H has minimum degree two.

At v=19 the exterior has order nine, boundary seven and ten internal links. There are at most three repeated exterior cut owners, each of exterior degree at most one. Choose an exterior edge avoiding all of them. Its two endpoints have at most one cut each; if necessary choose the inside root at one of those attachments so the exterior pair attaches at most once. Together with the 18 interior pairs this gives 19.

At v=18 the exterior F has order ten, boundary six and twelve internal links. The following elementary two-pair construction covers precisely these parameters. Let P be the owner set, N the nonowners and b=|P|. For the unmarked ordinary exterior,
```
e(F[N])=18−3b+e(F[P]).
```
If F[N] contains at least four links, two disjoint ones exist because a pairwise-intersecting edge set in a triangle-free subcubic graph has size at most three. Such two pairs are acyclic by girth six, and neither attaches to the interior. Hence b≤4 is immediate. If b=5 and fewer than four N-links occur, there are exactly three; at least one of the four unique owners has a neighbor in N (the repeated owner has degree at most one in F, whereas the N-to-P incidence total is nine). Keep that unique owner together with N and put the inside root at its cut; the new induced exterior has at least four links and no remaining port attachment, giving two pairs.

If b=6 all ports are unique and e(F[N])=e(F[P]). For e(F[P])≥4 use N. For e(F[P])=3 keep an owner adjacent to N, omitting its inside cut by the root as above. Such an owner exists since N has four vertices of degree three in F but just three internal links. For e(F[P])=2 likewise keep an owner with no P-neighbor, adding both of its F-links to the two N-links. For e(F[P])=1 choose the N-link and choose any w∈N off this link, paired with any of its owner neighbors; the selected exterior has just one owner anywhere. For e(F[P])=0 suppress the six degree-two owners; F gives a simple cubic graph on four nonowners, hence K4 (parallel routes would give an ordinary square). Take two opposite K4 links and match one nonowner endpoint to the intervening owner on each route. These two components are separate and each has one owner. In all cases each selected exterior component attaches at most once to the marked interior tree.

The exterior calculation was on ordinary links with all potential cut attachments present. Arbitrary markings of cut links only break attachments when their units are omitted. On an exterior link selected for a pair, a mark is handled by selecting one ordinary endpoint and its subdivision unit instead, omitting the other endpoint. This drops old attachments and adds only a leaf; markings of unselected exterior links only drop adjacencies. Thus the literal decorated matching is acyclic, and 17 interior plus two exterior pairs give 19.

This covers every feasible (d,t). Reproduce the integer receipt with `node feedback-ledger.js`; it checks only the fixed integer component and token profiles, not graphs or ambient markings. No new census or marking enumeration is involved.

