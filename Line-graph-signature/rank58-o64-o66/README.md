# Rank 58 high-girth ordinary orders 64 and 66

**Theorem.** Let K be a simple connected bridgeless cubic graph of ordinary order O=64 or 66 and girth at least six. Subdivide any R=57−O/2 distinct links once, producing U. Then U has an acyclic matching of at least 28 edges. The named inputs are the [constructive rank-56 theorem](../rank-fifty-six-exact-max.md) with 27 pairs and the [strict literal factors 101 and 102](../rank58-o70-o80/README.md#the-a101-and-a102-improvements). This packet does not use a100 or claim other orders. Its computation consists entirely of integer shore and retained-unit profiles.

## Rank transfers and zero reached excess

A bare ordinary hexagon gains a pair over rank 56 by the [portable bare-hexagon transfer](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed), so the decorated graph can be assumed to have girth at least seven. Among maximum matchings (deficiency d), maximize the number t of exposed ordinary vertices S. Positive reached excess d−t gives a nonempty marked ordinary subgraph of minimum degree two, hence a fully marked ordinary cycle. The [universal marked-cycle transfer](https://github.com/blakestone-x/math/blob/2f91780f8c038c860d4a511547d5331dcb4bbbfa/Line-graph-signature/universal-marked-cycle-transfer.md) produces a simple connected bridgeless child of represented rank 56 and lifts every acyclic child matching with one extra pair. Its adjacent degree-two units are permitted by the constructive input. We are left with d=t, every unit matched, and no erased link.

Tutte–Berge gives d≤floor(R/3), or d≤1 at the empty barrier. At O64,R25 the quotient starts with h=(O+R−t)/2 pairs, and t belongs to {1,3,5,7}; at O66,R24 it belongs to {0,2,4,6,8}. S is independent, and the quotient agrees with K−S with the ordinary–ordinary dimers contracted. It is simple triangle-free of maximum degree four by the decorated girth condition. An induced forest of quotient vertices lifts to an acyclic matching; strict literal bounds instead give their stated matchings directly in the appropriate endpoint expansion.

## Shore profiles and exact recurrence

For an ordinary component of K−S give its order, cut and matched units as (o,b,u). The global sums are (O−t,3t,R), and
```
r=1+(o−b)/2,    0≤u≤o,    u≡o mod 2;
n=(o+u)/2,      m=(2o+u−b)/2,      a=4n−m−1.
```
Here r is ordinary cycle rank, and n,m are the quotient vertex and edge counts. Require n−1≤m≤min(2n,floor(n²/4)). At t≤1 the ordinary residual is connected because a bridgeless cubic graph has no cut vertex. Otherwise there are at most floor(3t/2) shores: every proper ordinary cut is at least two. Trees have o=b−2. The cyclic order minima at cuts 2,3,4,5 are 14,13,12,11, and all cyclic shores need six ordinaries, as in the [prior high-order shore ledger](https://github.com/blakestone-x/math/blob/2f91780f8c038c860d4a511547d5331dcb4bbbfa/Line-graph-signature/rank50-o54-o64/README.md#numerical-bounds).

The following small extra constraints justify every deletion from that integer domain.
* A singleton in K−S cannot occur: its ordinary vertex must match to a unit on a link to S, and then another unmarked S contact gives a length-three augmentation through the singleton and its matched unit. A second marked cut contact cannot supply a matched unit, since the singleton already has its unique match and both other endpoints are exposed.
* At t≤3 there is no tree of order two or three. The two leaves each require two different contacts in S, sharing at least one since |S|≤3. The shared contact and their tree path produce a cycle of length at most four.
* A unicyclic shore of order six is impossible with t≤5: the rim's six outside owners are distinct by girth six. Likewise a C6 or C7 rim in a larger unicyclic shore of order o≤8 has six or seven distinct outside owners, of which at most o minus rim length can be elsewhere in the same shore. An order-eight C8 can give each outside owner at most an antipodal pair, so it requires at least four. This excludes unicyclic orders up to eight at t=3 and up to seven at t=4.
* At t=4 two order-two tree shores are impossible. The two outside-neighbor pairs of each tree partition S since its endpoints cannot share an exterior neighbor. Equal partitions give a 4-cycle between corresponding tree endpoints; unequal partitions give a 5-cycle, using one tree's two-edge path and the other's three-edge path between two exposure vertices.

Score each feasible quotient component by the largest of the [AMT bound](https://doi.org/10.1002/jgt.1028) ceil((a+1)/4), the [Shi–Xu bound](https://doi.org/10.1002/jgt.22104) ceil(5a/19), and the applicable literal score from the already verified factor tables: the [rank-50 inherited table](https://github.com/blakestone-x/math/blob/2f91780f8c038c860d4a511547d5331dcb4bbbfa/Line-graph-signature/rank50-o54-o64/verify.js), [90/91](../rank52-o60-o68/README.md#strict-literal-factors-90-and-91), [48/63](../rank54-o54-o56/README.md#two-small-strict-potentials), [93–95](../rank54-o62-o72/README.md#strict-literal-factors-93-through-95), [97/98](../rank56-o68-o76/README.md#strict-literal-factors-97-and-98), and 101/102 named above. Different components have disjoint endpoint sets with no edges between them, so their reported sizes sum even when a literal construction rematches some endpoints.

The total quotient potential is h+57+t−c for c components. If connected it is 101 or 102 in the four smallest-t cells and at least 103 otherwise. The new literals are not needed by any split row: when c≥2 the total is at most 104 and every nonempty component factor is at least three. If some side has factor 100 or above, raw Shi–Xu already gives 27 on that side and another side makes 28. Smaller factors in split profiles are checked exactly by the same recurrence.

The verifier memoizes remaining ordinary order, cut total, unit total, lower allowed cut, possible component count and the at-most-one-two-vertex-tree flag. It enumerates profiles in increasing cut order, retaining permutations of equal cut sizes. Thus the counts are reproducible integer allocations, not graph isomorphism counts.

| O | t | Integer allocations | Minimum certified pairs |
|---:|---:|---:|---:|
| 64 | 1 | 1 | 28 |
| 64 | 3 | 21,238 | 28 |
| 64 | 5 | 447,659 | 28 |
| 64 | 7 | 4,335,771 | 28 |
| 66 | 0 | 1 | 28 |
| 66 | 2 | 6,001 | 28 |
| 66 | 4 | 172,860 | 28 |
| 66 | 6 | 2,221,622 | 28 |
| 66 | 8 | 16,308,338 | 28 |

The nine scopes total 23,513,491 integer allocations. Run the accompanying JavaScript verifier and compare its nine-line receipt. No ordinary host, marking set or candidate matching is enumerated.
