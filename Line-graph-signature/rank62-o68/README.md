# Rank 62 high-girth ordinary order 68

**Theorem.** Let K be a simple connected bridgeless cubic graph of ordinary girth at least six on 68 vertices. Subdivide 27 distinct links once, producing U. Then U has an acyclic matching of at least 30 edges. This uses the [constructive rank-60 theorem](../rank-sixty-exact-max.md) with 29 pairs and the [strict literal factors 108, 109 and 110](../rank62-o70-o72/README.md#strict-literal-factors-108-through-110). No general factor 96, 104 or 107 improvement is used.

The [portable bare-hexagon transfer](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed) gains one over a rank-60 child, so assume decorated girth at least seven. For a maximum matching maximizing the number t of exposed ordinaries, positive reached excess d−t produces a fully marked ordinary cycle. The [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) gives a simple connected bridgeless rank-60 child with a one-pair acyclic lift. The constructive hypothesis permits adjacent degree-two units. Thus only d=t remains.

## Ordinary zero-excess profile

As in the [rank-60 O68 proof](../rank60-o68-o70/README.md), the exposed ordinary set S is independent, every subdivision unit is matched, and no ordinary link is erased. Tutte–Berge gives d≤floor(27/3)=9 (the empty comparison gives at most one). Since U has 95 vertices, t is one of 1,3,5,7,9. The quotient contracts each pair of the maximum matching, and agrees with K−S after contracting the ordinary–ordinary dimers. Its maximum degree is four and it is simple triangle-free by decorated girth at least seven. An induced forest on the quotient pairs lifts to their acyclic matching; the strict literal alternatives directly supply acyclic matchings in the same endpoint expansion.

For each connected ordinary component of K−S let o be its ordinary order, b its ordinary K-boundary, and u the number of matched units supported there. The totals are (68−t,3t,27). Its ordinary rank is r=1+(o−b)/2, and its quotient has
```
0≤u≤o, u≡o mod 2;
n=(o+u)/2, m=(2o+u−b)/2, a=4n−m−1;
n−1≤m≤min(2n,floor(n²/4)).
```
For a tree, o=b−2. All proper ordinary cuts are at least two; cyclic ordinary order minima at cuts two, three, four and five are 14,13,12,11 respectively (and every cyclic part needs at least six). At t=1 the ordinary residual is connected because K has no cut vertex; otherwise there are at most floor(3t/2) components. The only short-shape exclusion in this packet is the inherited no-singleton argument: a singleton's ordinary vertex must match to a unit on a link to S, and another contact to S is necessarily unmarked and gives an augmenting path through that match. No other short tree or cyclic shape is filtered out.

Ordinary tree components contribute all n pairs. Else score each component by the strongest of the [AMT bound](https://doi.org/10.1002/jgt.1028) ceil((a+1)/4), [Shi–Xu](https://doi.org/10.1002/jgt.22104) ceil(5a/19), and the established [rank-60 literal scores through 105 and 106](../rank60-o72-o84/README.md#strict-literal-factors-105-and-106) and the new strict 108–110. No optional a100 entry is used in the component table. Endpoint sets of different components have no edges between them, so their scores combine even if a chosen strict witness rematches endpoints within its component.

For c components the total quotient potential is h+61+t−c, where h=(95−t)/2. The connected values are 108,109,110,111,112, respectively. The three new literal scores are used only here: if a split component has a factor at least 108, that component's raw Shi–Xu score is already at least 29, and a second component gives the remaining pair. Thus all split cells can be verified with the earlier bounds alone.

## Exact replay

The verifier precomputes each feasible local profile and memoizes remaining ordinary order, boundary, units, lower allowed boundary and component count. It enumerates in increasing cut order, retaining permutations within equal cuts. Reusing the same local scores in every state gives a direct check with no ambient graph or marking enumeration.

| Ordinary exposure t | Integer allocations | Minimum certified pairs |
|---:|---:|---:|
| 1 | 1 | 30 |
| 3 | 43,326 | 30 |
| 5 | 974,186 | 30 |
| 7 | 9,815,705 | 30 |
| 9 | 61,132,900 | 30 |

In total 71,966,118 integer allocations have minimum at least 30, with no exceptional profile needing an ordinary exchange. Run the included JavaScript checker and compare its five-line receipt.
