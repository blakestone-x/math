# Rank 18, exactly two sterile triangles: square-core incidence and a fixed 32-type matching certificate

## Exact scope

Let \(J\) be any simple cubic graph on 18 vertices with no bridges, no two-edge cut, and no nontrivial three-edge cut, of girth exactly four. Choose an unordered independent pair \(T=\{u,v\}\) of its vertices. Replace each chosen vertex by a triangle and attach its three old edges bijectively to the three triangle vertices. Call the resulting cubic ordinary seed \(K\). A **sterile** triangle means neither a triangle edge nor one of its three spokes may carry a subdivision. Give \(K\) exactly six degree-two units by subdividing six distinct remaining links once. These are the simple-short order-22, rank-18, exactly-two-triangle restrictions for this lane.

1. There are **622,497** such unmarked expanded seeds up to isomorphism, including **94,149** with no square, even though the contracted core of each has a square.
2. For the fixed 32 expanded types below, every six-mark placement has an eight-edge acyclic matching (the entire induced graph on its matching endpoints is a forest). The structural catalogue does not assert a matching for the other 622,465 types.
3. A portable projection criterion below recognizes every clean induced cycle of length at least four without constructing the expanded graph. It makes a symbolic count of later marking filters possible, but none was run for the whole class.

The separate [higher-girth core result](https://github.com/blakestone-x/math/blob/020998331464e20057666b8344f5c8168c208dc1/Line-graph-signature/rank18-o22-two-triangles-highcore-exact/README.md) concerns cores of girth at least five. Neither core-girth lane is an expanded-girth-five result: \(K\) has exactly the two designated triangles. This package does not concern one triangle, other ordinary orders, or an unrestricted rank-18 conclusion.

## Contraction and exact orbit census

The [frozen order-18 smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) provides exactly 5,646 eligible cores, sorted by exact canonical adjacency keys. Its complete output SHA-256 is `75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084`. The [rank-18 port refinement](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) discharges marked triangles and bare adjacent triangles; [the three-triangle proof](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md) spells out the common cyclically-four core reduction and expansion cut argument, using the small-side profiles and the [11-](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-eleven-side.md) and [13-side](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-thirteen-side.md) profiles. No rule requiring global triangle-freeness of \(K\) is used.

The centers are independent and an expanded triangle has three distinct old neighbors. An accidental triangle cannot use two vertices of one triangle, since that requires a repeated outside neighbor; nor can it use a single triangle vertex, which has only one external incident edge. It cannot avoid the expanded triangles because the core is triangle-free. Thus the two designated triangles are intrinsic. Any seed isomorphism contracts to an isomorphism of core-with-unordered-center-pair; conversely such a core isomorphism lifts by sending each triangle port according to its incident old link. There are \(\binom{18}{2}-27=126\) independent pairs per core, thus 711,396 labeled pairs overall. Exactly 21 links are markable: 33 total less two disjoint sets of six forbidden links.

For each exact input core, the checker constructs its full automorphism group by bijection backtracking. At each node choose an unmapped domain vertex with the fewest available images. Reject an image only if it is already used, changes the vertex's exact distance-shell sizes, or fails adjacency equivalence to a mapped vertex. All these conditions are necessary for every automorphism. The full leaves are independently checked on all vertex pairs, so they are precisely the automorphisms. Each unordered independent pair is represented by the lexicographically least pair over all automorphism images. Both the total orbit count and the partition by surviving squares are checked against the sum of fixed pairs divided by the group size, separately on every input core.

## Square survival and portable clean-cycle projection

A simple cycle of \(K\) other than a designated triangle either avoids that triangle or crosses its three-spoke boundary exactly twice. In the latter case its triangle portion is just a path of one or two internal links joining distinct port vertices; an additional visit would need four spokes. Contracting the portion shortens the cycle by one or two. For a non-designated cycle, the projection is simple: old vertices did not repeat, each expanded triangle is visited at most once, and different triangles contract to distinct centers. Its length is at least three because the quotient is simple, and at least four because the quotient is triangle-free. In particular, an expanded square cannot meet either triangle. Thus the squares of \(K\) are precisely the squares of \(J\) avoiding \(T\). In a simple triangle-free graph, a square has no chord and is determined by its four-vertex set; it is enumerated by opposite vertices and their two common neighbors, retaining the lexicographically smaller opposite pair.

More generally, a **clean** induced cycle is one with distinct exterior neighbors at its cycle vertices and a connected exterior. If a non-designated cycle uses one internal triangle edge, its two endpoints see the same unused triangle vertex outside the cycle. If it uses two, the third triangle edge is a chord. Thus every clean induced cycle of length at least four avoids both designated triangles. Conversely, let \(C\) be a core cycle avoiding \(T\). The edges and possible chords among its vertices are unchanged. Connectivity after deleting (V\(C\)) is unchanged by expansion, since only disjoint, connected triangles in the exterior are contracted. Distinctness of exterior neighbors holds after expansion if and only if every core exterior neighbor receiving at least two spokes from \(C\) lies in \(T\): links incident with a chosen center are attached to distinct triangle ports, and no other exterior vertex splits. This proves the exact projection criterion. Markable edges of the cycle and spokes are read as their core links, except that spokes ending at \(T\) are forbidden. 

The expansion preserves three-edge connectivity, with no nontrivial three-edge cuts other than either designated triangle against the rest. To see this, first note a cut splitting neither triangle contracts unchanged to the core. If its contracted cut isolates just a vertex, the expanded side is a singleton or a designated triangle. If a cut of size at most three splits a triangle, it splits at most one, and exactly two internal triangle links cross. Contract it to the majority shore. If the third crossing edge is not the minority vertex's spoke, the resulting core cut has size at most two; both shores have an old core vertex unless the minority shore was the single triangle vertex. If the third crossing edge is that spoke, the core cut has size zero and the minority shore was one vertex. This proves the claim. A surviving square consequently has all four exterior neighbors distinct: a repeat at adjacent vertices would create a triangle sharing a square edge; a repeat at opposite vertices would make the square plus its repeated neighbor a five-vertex shore with a cut of size three, not a designated triangle. Its exterior is connected, since each connected component would otherwise require at least three of the four square spokes. This verifies the hypotheses for the pinned square filter in the triangle-containing graph.

| Surviving squares in \(K\) | Labeled center pairs | Expanded isotypes |
| ---: | ---: | ---: |
| 0 | 105,160 | 94,149 |
| 1 | 304,099 | 270,896 |
| 2 | 220,649 | 192,209 |
| 3 | 69,711 | 57,448 |
| 4 | 10,853 | 7,420 |
| 5 | 886 | 372 |
| 6 | 38 | 3 |
| **Total** | **711,396** | **622,497** |

The full raw mark space therefore has \(622497\binom{21}{6}=33,779,177,208\) cases. This is an exact combinatorial size, **not a raw scan**. The structural pass finds 8,207 automorphisms across all cores, with maximum 48; it visits 149,719 search nodes, maximum 757 per core. It constructs only the pilot's 32 expansions. On each of those it independently contracts the literal two triangles, compares all sorted core edges and the eligible mask, deletes edges literally to validate its cuts, and checks the full predicted/expanded square-set equality.

## Witness-bearing pilot

Order the types by frozen core ID, then by lexicographically least unordered vertex pair in its automorphism orbit. Take ordinals \(\lfloor j\cdot622497/32\rfloor\) for \(0\le j<32\), before any marking. The exact scope is 1,736,448 raw six-mark placements. Exhaustive filters use only these already verified local theorems:
- Every surviving square meets the geometry above. The [square comparison](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) discharges a mark on a square edge or opposite marked spokes.
- The [pentagon comparison](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), used in triangle-containing seeds in the pinned three-triangle proof, is applied only to induced pentagons with distinct exterior neighbors and connected exterior. It discharges two internal marks or an internal mark on side (i) and a spoke at (i,i+1), or (i+3), with indices modulo 5. Other pentagons are ignored.
- The [old clean-hexagon comparison](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) uses an exact chart pattern of internal marks and a subset of actually marked spokes. The [pure-hexagon comparison](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) handles at least four marked internal links under the same clean geometry. Each theorem is local; other triangles in the exterior are allowed.

Square/pentagon survivors are independent six-sets of the explicitly computed conflict graph on eligible links after deleting forbidden square interiors. Exact symbolic counting branches on a conflicting link: omit it, or select it and delete its conflict neighbors, taking a binomial coefficient at a conflict-free leaf. Every post-pentagon mask is produced by increasing link index exactly once, then subjected to the two hexagon gates with old-chart priority. An independent literal least-edge cycle enumeration and direct raw-mask filtering audit all results on every fourth fixture (8 fixtures, 434,112 raw masks), including direct subset tests of all 171 labeled old-chart patterns.

| Pilot stage | Cases |
| --- | ---: |
| Raw marks | 1,736,448 |
| Survive square gate | 487,109 |
| Survive clean pentagon gate | 91,478 |
| Discharged by old clean hexagon | 87,276 |
| Discharged by pure clean hexagon after old gate | 1,512 |
| Direct witness found and checked | 2,690 |

Each witness uses eight existing edges with sixteen distinct endpoints. The verifier rebuilds all 39 edges of the subdivided graph independently, includes **every** edge between the selected endpoints, and checks \(E=16-\#\mathrm{components}\). It additionally rebuilds a literal edge list for a union-find check at each first checked mask on an active fixture, and at every 4,093rd global index (25 total independent audits here). There were no fallback searches. Digest over fixture IDs, actual masks and actual selected-edge masks: `57261b8b76ca8ce4`. A missing witness or a cap is an incomplete result, not an extremal counterexample.

## Clean replay

Regenerate `cores.txt` with the pinned smoothing catalogue's `--complete` mode and verify the exact input hash above. With assertions enabled:

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic census_o22_t2_squarecore_pairs.cpp -o census
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_pilot.cpp -o verify
(ulimit -Sv 100000 -t 15; timeout 20s ./census cores.txt > squarecore-pairs-final.txt)
(ulimit -Sv 100000 -t 30; timeout 35s ./verify --count squarecore-pairs-final.txt > squarecore-pilot-count-final.txt)
(ulimit -Sv 100000 -t 30; timeout 35s ./verify --pilot-witness squarecore-pairs-final.txt squarecore-pilot-count-final.txt > squarecore-pilot-witness-final.txt)
sha256sum squarecore-*-final.txt
```

The structural pass hard-caps 711,396 labeled pairs, 32 expanded graphs, 20,000 automorphism nodes per core and ten million globally, with a 15-second internal clock. Each pilot pass has 30 seconds internal, up to 1,736,448 post-pentagon mask visits and the same direct-witness cap, twelve million symbolic calls, 434,112 literal raw visits, and a two-million-node exact matching fallback cap. Observed capped single-process replay times were 0.268 s census, 0.020 s count, 0.018 s witness; compile time excluded.

| Artifact | SHA-256 |
| --- | --- |
| `census_o22_t2_squarecore_pairs.cpp` | `9720448995032a2e764d068097a9bd31c783483b7f6277e4e23a40b5efdee8f3` |
| `verify_o22_t2_squarecore_pilot.cpp` | `a30dc55d8a37d54338754f7119f472375faba29a3198f7e682888cc5d18f8141` |
| `squarecore-pairs-final.txt` | `b3a5aec92e398680ab7198caae6cac11fbc608c01186fd0013daf36657bcaccd` |
| `squarecore-pilot-count-final.txt` | `0b73bd578399c4d47ba17dd1448613d1d4eca542a622fa7370653374de352946` |
| `squarecore-pilot-witness-final.txt` | `bda3f7e2325cf4de823a38032ff1f20279972eda2c33916375d0594e5a1fd202` |
