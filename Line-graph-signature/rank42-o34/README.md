# Rank 42, ordinary order 34: complete constructive row

**Theorem.** Let K be a connected simple bridgeless cubic graph of ordinary order 34 and girth at least six. Subdivide any 24 distinct ordinary links once to obtain U. Then U admits an acyclic matching of size twenty. The only verification script is an integer shore-and-block ledger; it generates no graphs or marked seeds.

## Quotient and feedback conventions

A bare ordinary hexagon gives the target by the [rank-drop-two bare-ring transfer](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed), gaining one from the [rank-40 constructive nineteen-edge theorem](https://github.com/blakestone-x/math/blob/5fca5880078ef936e42e4ded5a71d96078c4a77c/Line-graph-signature/rank-forty-exact-max.md). Thus assume decorated girth ≥7. A fully marked hexagon likewise uses the [six-port rotation](https://github.com/blakestone-x/math/blob/350ff9dccd60d31581812f37481e6c7229871b71/Line-graph-signature/rank40-high-orders/README.md#two-hexagon-transfers) and the rank-40 child. This rotation is independent of rank, using only the exterior's port partition and the replacement tree's splits: if the exterior has multiple components, each has at least two ports, and three cyclic two-port shores would need ≥42 ordinaires, more than the 28 available. The replacement can be rotated to avoid the two remaining exterior components' port split.

U has order 58 and size 75. Use the [Tutte–Berge and alternating-reach normalization](https://github.com/blakestone-x/math/blob/b03b83544691930213d51c71a9800994b30ec1bc/Line-graph-signature/rank36-o32/README.md). Take a maximum matching maximizing its number t of exposed ordinary vertices, denoting their set by S. Its even deficiency d belongs to {0,2,4,6,8}; the nonempty optimizing separator gives 3d≤24, and the empty separator at most one. There are h=29−d/2 matched pairs, with x=5+d/2−t ordinary–ordinary (OO) pairs and the remaining ordinary–unit (OU). The reached marked graph H has total excess z=d−t, uses at most 24 links, and has positive excess and minimum degree two in each component; all its vertices avoid S and the OO pairs. Within each reached component retain a connected spanning unicycle and rematch its vertices to the incoming units. The omitted marked links L (one per exposed unit) keep bypasses entirely in H, even after deleting any OO pairs or S. The quotient Q is K−S−L with OO links contracted. It is simple triangle-free of maximum degree four, a quotient forest lifts to an acyclic matching, and an ordinary feedback set projects to quotient feedback pairs at no larger cost, because a surviving quotient cycle expands to an ordinary cycle.

No fully marked hexagon remains, so H has girth ≥7. Its component of excess j has minimum ordinary orders 10,12,14,15,16,17,19,20 for j=1 through 8. This follows from the earlier [nonbacktracking path count and six-branch case](https://github.com/blakestone-x/math/blob/b03b83544691930213d51c71a9800994b30ec1bc/Line-graph-signature/rank36-o32/README.md): 6v+24j+2a directed paths of lengths 1–3 have distinct ordered endpoint pairs, with a≥max(0,5j−v), and the excess-three order 13 is excluded by the six-branch kernel. H is connected for z≥3: split excess three already needs 10+12>24−3, while split excess ≥4 needs at least 24 ordinaries against ≤20. For z=1 there is only one component; for z=2 the ledger allows a split. In particular z≥7 is impossible.

The ordinary feedback bound F(o,r) on a proper ordinary subgraph of order o and cycle rank r is the [rank-40 O34 token bound](https://github.com/blakestone-x/math/blob/c298bcc955d55f979dbe5fb27d5014be655ed3cc/Line-graph-signature/rank40-o34/README.md). F maximizes total cost among multisets with matching total rank and total minimum order at most o:
```
(rank, minimum order, cost):
(1,6,1), (2,6,1) [doubled-pair peel], (2,8,1),
(3,10,2), (4,11,2), (5,12,3), (6,13,3),
(j,2j,floor((2j−2)/3)) for j≥7.
```
This follows by removing bridges and tails, bounding simple cubic kernels with Bondy–Hopkins–Staton or Punnim, and peeling a doubled pair at rank cost two using a local ring of ≥6 ordinary vertices disjoint from all residual cycles. All final tokens not representing a peel describe actual ordinary cyclic blocks. Ordinary cyclic cut minima at cuts 2,3,4,5 are 14,13,12,11, and a tree shore has order cut minus two.

## Excess six, taken before the ledger

These are (d,t)=(6,0),(8,2). The reached graph H is connected and its ordinary set A has order v∈{17,18}. Any extra link internal to A is unmarked (a marked unit there would be reached), and such links form a matching because H has minimum degree two. Let k' count these extras; the cut δ=v−12−2k' is at least two. With k'≤1 root a marked spanning tree, omitting the root and choosing it to cover the extra chord if present. Match each other vertex to its marked parent unit for v−1 acyclic pairs. For k'=2 choose the two covering roots and a rooted spanning forest, giving v−2 pairs and no selected extra chords. In the exterior, remove all b distinct cut owners. The original exterior has (3(34−v)−δ)/2 edges and removing owners loses at most 3b−δ≤2δ. The [ordinary exterior thresholds 7/13/19](https://github.com/blakestone-x/math/blob/b03b83544691930213d51c71a9800994b30ec1bc/Line-graph-signature/rank36-high-orders/README.md) give 3/4/5 acyclic edges, as needed:
```
v   k'  δ  exterior edge lower bound   exterior matching needed
17   0  5              13                         4
17   1  3              18                         4
18   0  6               9                         3
18   1  4              14                         3
18   2  2              19                         4
```
An exterior marked edge in the matching can be replaced by one endpoint paired with its new unit and omission of the other, preserving acyclicity. There are no cross attachments since all cut owners were removed. This closes both excess-six entries.

## Selected dimers and the two-stage integer ledger

Remove k independent free OO pairs (free means having no incidence to S):
```
(d,t)=(0,0),(2,0)  k=2
(d,t)=(4,0)        k=3
(d,t)=(2,1)        k=1
(d,t)=(4,1),(6,1)  k=2
other ledger rows k=0
```
For the two pairs at t=0, at least five OO pairs induce a triangle-free graph, so choose a nonadjacent two-set. At (4,0) there are seven OO; the [prior triple avoidance](https://github.com/blakestone-x/math/blob/c298bcc955d55f979dbe5fb27d5014be655ed3cc/Line-graph-signature/rank40-o34/README.md) applies: the independent triple count at e=0 through 12 is at least 35,30,25,20,16,13,10,7,6,5,4,4,5, strictly above floor((28−2e)/3), the maximum number of OU pairs seeing three OO. Thus choose three independent dimers with no residual singleton. At (2,1) at least one OO is free because there are five of them and one exposed ordinary hits at most three. In the two t=1 pair-removal rows there are at least six OO; for j hits the prior free-pair argument gives >3−j independent free pairs, enough to avoid the forbidden pairs from the at most 3−j OU neighbors of s, so again avoid singletons.

The removed ordinary set D consists of the t exposed ordinaries and k independent dimers, with no edges between these categories: S is independent by maximality, dimers chosen free and independent have no ordinary extra contacts, and erased links lie wholly in H. For each shore of K−D let (o,b,q,r) denote its ordinary order, its cut to D, its erased-link count and its post-erasure rank. The applicable totals and per-shore ranks are
```
Σo=34−t−2k,   Σb=3t+4k,   Σq=z,   r=1+(o−b)/2−q.
```
The total ordinary feedback allowance is h−20−k=9−d/2−k. If q>0, the reached lower bound for q applies to o, and r≥1 by the retained unicycle. For z=2 the two erasures may lie in the same or in different shores; at larger z all lie in one. Each cut has b≥2 and if r+q>0 the cyclic shore minima apply. A singleton needs three distinct outside categories. A two-vertex tree with at most three such categories is impossible because its two leaves both need two distinct categories and their common category yields a cycle of length at most four. At (t,k)=(0,2) even an order-four tree is impossible: two leaves at distance ≤2 share either dimer category (excluding the claw and any smaller tree), and in the P4 an interior neighbor of a leaf has one contact, necessarily sharing one of the leaf's two categories and making a cycle of length ≤4. At (t,k)=(0,3),(1,2) the selection excludes singletons, and trees on two or three vertices fail by the two-leaf shared-category argument. At (1,1) a singleton is impossible by category count and the same leaf argument excludes order two and three trees. A whole order-six ring with no erasures requires at least six distinct removed ordinary neighbors. When t=4,k=0 two singleton trees create a square; when t=3,k=0 a singleton plus any other tree is impossible because a leaf of the other tree shares two of its exposed neighbors.

Refine each over-budget profile by allocating matched units s to its shores. Their sum is 24−z, and per shore s≤o, s≡o mod 2, and the reached lower bound for q>0 applies to s. Quotient order and size are n=(o+s)/2 and m=(2o+s−b)/2−q, requiring m≤min(2n,floor(n²/4)). The factor a=4n−m−1 gives the [Shi–Xu bound](https://doi.org/10.1002/jgt.22104) ceil(5a/19). For q>0 we may instead use a single clean reversible suppression or leaf restoration, giving 1+ceil(5(a−3)/19); the earlier branch rematching produces a low OU pair on no square. We do not require two clean suppressions at once. The [literal improvements](https://github.com/blakestone-x/math/blob/b03b83544691930213d51c71a9800994b30ec1bc/Line-graph-signature/rank36-o34/low-deficiencies.md) give factors 15→5, 19→6, 22→7, 26→8, 38→11, 49→14 in untouched components, and the checked one-shortcut repair at factor 57 gives sixteen plus restoration of one literal pair. Use each shore's best applicable bound (including n−F(o,r)); the separate literal or ordinary witnesses unify without cross edges. This leaves the seventeen rows recorded in [the replay](feedback-replay.txt).

## Repairing the seventeen rows

Two rows have the (20,2,0,10) ordinary shore. That connected proper ordinary graph has 29 edges and girth ≥6, giving at most five feedback vertices by [Kelly–Liu, Theorem 5.3(2)](https://arxiv.org/abs/1603.03855#page=15): the only possible noncubic 29-edge additive exception joins two Petersen-minus-edge graphs and has girth five, while the cubic exceptions have 18 or 24 edges. Its complementary shore costs at most two for d=t=0 and three for d=t=2. The connected (32,6,0,14) residue at d=t=2 has sole adverse bag a C6 and a 26-vertex rank-thirteen block, exhausting the order. The hexagon would have five distinct K contacts to the two removed exposed ordinaries (only one retained bridge). This is impossible.

Three rows contain a (12,6,2,2), (18,6,4,3), or (18,4,5,3) shore, with targets one, two and two respectively. Their only adverse bags are two or three disjoint six-rings exhausting the ordinary shore. But at least one retained H unicycle is present and has length at least seven. Thus those bags cannot occur.

For the other eleven rows, the following table gives the only adverse bag of the stubborn component; the unaffected shores meet the complementary budget by F. Duplicate entries of a shape share the argument.
```
d,t  (o,b,q,r)       feedback target   adverse bag
2,0  (20,2,2,8)            4          C6 + B(14,7)
2,0  (18,4,2,6)            3          C6 + B(12,5)
2,0  (16,6,2,4)            2          C6 + B(10,3)
4,0  (22,6,4,5)            3          2 C6 + B(10,3)
4,2  (20,2,2,8)            4          C6 + B(14,7)
4,2  (18,4,2,6)            3          C6 + B(12,5)
4,2  (32,6,2,12)           7          2 C6 + B(20,10)
6,1  (22,4,5,5)            3          2 C6 + B(10,3)
6,2  (32,6,4,10)           6          3 C6 + B(14,7)
8,3  (30,6,5,8)            5          3 C6 + B(12,5)
8,3  (24,2,5,7)            4          2 C6 + B(12,5)
```
Here B(o,r) is a bridgeless cyclic block of ordinary order o and rank r. All minima in the adverse bags exactly exhaust the shore, so there are no leftover vertices or peel gadgets; the displayed actual blocks are joined by their bridge tree. No erased link can chord a C6. None can lie inside B(10,3), because its twelve edges already saturate the [ten-vertex girth-six bound](https://github.com/blakestone-x/math/blob/c298bcc955d55f979dbe5fb27d5014be655ed3cc/Line-graph-signature/rank40-o34/README.md) (a shortest ring of length six would require all four exterior ordinaires with contacts and a 4-tree to reach thirteen edges; successive tree contacts would have to alternate between antipodal rim vertices, contradicting degree three; longer shortest rings leave too few outside vertices). In B(12,5) the degree deficit is four and the 12-vertex cyclic cut must have size at least four, so there is no capacity for an extra internal link either. In B(14,7) and B(20,10) the degree deficit is two, itself the minimum proper cut.

Therefore an erased link g joins two distinct cyclic blocks. Its retained H bypass traverses an internal edge in both endpoint blocks: at either end g cannot use the anchor of the bridge on that path, which has two internal incidences already. Restore g and erase one internal edge f on its H bypass, choosing f in B if B is an endpoint block and in an endpoint ring otherwise. This preserves the connected spanning unicycle within the reached component carrying g, permitting a rematching without affecting OO pairs or other components. Kill g by deleting its endpoint on the other C6. If f lies on a ring it breaks that cycle at no extra feedback cost. If f lies in B, its rank drops by one; at order 10,12,14,20 the new ranks 2,4,6,9 cost at most 1,2,3,5, respectively, saving one in each row. Once g is killed the unchanged bridge tree creates no cycles. The ordinary feedback costs now meet the required budgets, proving the theorem.

**Reproduce.** Run `node feedback-ledger.js` to reproduce `feedback-replay.txt`. The script asserts the seventeen profiles and the eleven distinct adverse token calculations; the local exclusions and the rematching proof are analytic.

