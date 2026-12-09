# Rank 52 high-girth ordinary orders 56 and 58

**Theorem.** Let K be a simple connected bridgeless cubic graph of ordinary order O=56 or 58 and girth at least six. Subdivide any R=51−O/2 distinct links once, producing U. Then U has an acyclic matching of at least 25 edges. This uses the [constructive rank-50 theorem](../rank-fifty-exact-max.md), with 24 matching edges, and the [literal potential 90 and 91 lemmas](../rank52-o60-o68/README.md#strict-literal-factors-90-and-91). The computation below concerns integer shore/unit tuples only, not hosts or markings.

## Remove positive reached excess

If a hexagon has no rim marks, the [bare-hexagon transfer](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed) adds a pair over rank 50. We may assume decorated girth at least seven. Use the [universal marked-cycle transfer](https://github.com/blakestone-x/math/blob/2f91780f8c038c860d4a511547d5331dcb4bbbfa/Line-graph-signature/universal-marked-cycle-transfer.md) for a fully marked ordinary cycle; its child is simple, connected and bridgeless with represented rank two less, and the lift adds one pair. The child may have adjacent degree-two units, which are allowed by the named constructive theorem. The standard [reached normalization](https://github.com/blakestone-x/math/blob/2f91780f8c038c860d4a511547d5331dcb4bbbfa/Line-graph-signature/rank50-o54-o64/README.md#reached-normalization-and-rank-transfer) finds a nonempty marked minimum-degree-two subgraph if j=d−t>0, where d is maximum matching deficiency and t is the largest possible exposed ordinary count among maximum matchings. Such a subgraph contains a fully marked ordinary cycle. Hence only j=0 remains. There every unit is matched and no ordinary link is erased.

Tutte–Berge gives d≤floor(R/3), using the standard unit budget (and the empty barrier gives at most one). At O56 we have R=23 and O+R=79, so d=t lies in {1,3,5,7}. At O58 we have R=22 and O+R=80, so d=t lies in {0,2,4,6}. The exposed ordinary set S is independent. A maximum matching gives h=(O+R−t)/2 pairs. Its pair quotient is exactly K−S with ordinary–ordinary dimers contracted; it is simple, triangle-free and of maximum degree four, by decorated girth at least seven. An induced forest on pair vertices lifts to an acyclic matching.

## Shore ledger

For a component of K−S let o be its number of ordinaries, b its cut to S, and u the matched units in that component (a unit on a cut link belongs to its matched ordinary side). The sums are (O−t,3t,R), since all units are matched and S is independent. Its ordinary cycle rank is r=1+(o−b)/2, and 0≤u≤o with u≡o mod 2. The pair quotient component has exactly
```
n=(o+u)/2,    m=(2o+u−b)/2,    a=4n−m−1.
```
In particular n−1≤m≤min(2n,floor(n²/4)). If t≤1, there is one component, since a bridgeless cubic graph has no cut vertex. Otherwise the component count is at most floor(3t/2), since each proper ordinary cut is at least two. A cyclic ordinary shore with boundary 2,3,4,5 needs order at least 14,13,12,11 respectively, and any cyclic shore needs order at least six. These are the [standard short shore bounds](https://github.com/blakestone-x/math/blob/2f91780f8c038c860d4a511547d5331dcb4bbbfa/Line-graph-signature/rank50-o54-o64/README.md#numerical-bounds). A tree has order b−2.

For completeness, the extra small-shore exclusions in the checker are as follows.
* A singleton ordinary component is impossible. Its only matched partner would be the unit of a marked link to some exposed ordinary s. All its other contacts to S must be unmarked, because a unit on a second such contact would be exposed. A second exposed ordinary, the singleton ordinary, its unit and s now give an augmenting path.
* At t≤3 there is no tree of order two or three. Its two leaves each need two different contacts in S, so they share a contact; their internal distance at most two gives a cycle of length at most four.
* A six-vertex unicyclic shore is forbidden if t≤5. Its C6 rim needs six distinct outside owners, since a shared owner gives a cycle of length at most five. This argument also excludes all unicyclic shores of order at most seven at t=4 and of order at most eight at t=3. For a C6 rim at most o−6 of its owners lie within the shore; a C7 rim likewise has seven different owners, at most o−7 within the shore. An order-eight C8 rim would need four different owners even if all owners joined two antipodal vertices.
* At t=4 there are not two order-two tree shores. Each such shore partitions the four exposed vertices into two neighbor pairs: both tree endpoints have two contacts in S and cannot share a contact by triangle-freeness. Equal pair partitions make a C4 via one common pair. Unequal partitions give a C5 via a two-edge route through one tree endpoint and a three-edge route through both endpoints of the other tree, between the same exposed pair.

Choose, separately in each quotient component, the largest of the [Alon–Mubayi–Thomas](https://doi.org/10.1002/jgt.1028) bound ceil((a+1)/4), the [Shi–Xu](https://doi.org/10.1002/jgt.22104) bound ceil(5a/19), and the applicable strict literal factor. All inherited literal entries are precisely from the [rank-50 O54–O64 table](https://github.com/blakestone-x/math/blob/2f91780f8c038c860d4a511547d5331dcb4bbbfa/Line-graph-signature/rank50-o54-o64/verify.js), apart from the two new cited factors 90 and 91. There are no ordinary feedback caps, virtual repairs or pending shortcuts in this checker.

The global identity for the pair quotient is 4h−m=h+51+t. Thus a connected quotient has a=h+50+t. Its only new numerical cases are O56,t=1 and O58,t=0 at a90, and O56,t=3 and O58,t=2 at a91. At two or more components the total potential is at most 92 (since h+t≤43), and every nonempty component has a≥3. So the two new factors are not needed by any split row; all their closure comes from the inherited table and component rounding.

The included verifier enumerates placements in increasing cut order, retaining permutations among equal cut sizes. This gives a reproducible integer allocation count, not an isomorphism count. The memoized traversal checks the exact algebraic constraints above and sums the independently achievable forest sizes. Its eight scopes are:

| O | t | Retained allocations | Minimum certified pairs |
|---:|---:|---:|---:|
| 56 | 1 | 1 | 25 |
| 56 | 3 | 6,463 | 25 |
| 56 | 5 | 103,822 | 25 |
| 56 | 7 | 878,073 | 25 |
| 58 | 0 | 1 | 25 |
| 58 | 2 | 2,470 | 25 |
| 58 | 4 | 42,679 | 25 |
| 58 | 6 | 504,629 | 25 |

Every one of the 1,538,138 integer rows certifies at least 25 pairs. Run the accompanying JavaScript verifier and compare its fixed eight-line replay.
