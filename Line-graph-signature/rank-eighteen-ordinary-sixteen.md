# Rank 18: ordinary-order-16 certificate

**Scope.** This handles only ordinary seed order 16 in the rank-18 reduction. It is not an unrestricted rank-18 result and does not cover ordinary seed orders 18, 20 or 22. At ordinary order 16, the simple short seed has 24 edges, of which nine are subdivided once, giving a unit graph on 25 vertices. By the acyclic-matching forest lemma, an eight-edge matching whose endpoints induce a forest suffices for the line-graph signature upper bound 9. The enclosing rank-18 transfer reduction uses the preceding rank-16/rank-17 seven-matching theorems.

## Exact residual coverage

The two-edge cut theorem applies at this order: one side has order four, one has order six, or the split is 8+8 and one side has at most four of the nine marks on its internal links. The corresponding checked caps are all possible internal marks at orders four and six, and seven at order eight. Thus the relevant simple seeds are 3-edge-connected. A triangle with any internal or exterior mark is excluded by the planted three-port comparison. Two triangles cannot overlap in a simple cubic 3-edge-connected seed: vertex overlap forces a shared edge, and its diamond then has a two-edge cut (a whole \(K_4\) cannot be a component here). The finite search nonetheless allows both disjoint nearby triangles and unnecessary larger separator cases.

Every square has no chord, since a chord would give a two-edge cut. It has four distinct exterior endpoints: otherwise the square plus a repeated neighbor gives a 5-vertex side of a cut of size at most three, already handled. Its outside is connected, as every outside component needs at least three of its four spokes. Thus the four-port profile comparison applies to each square. With the rank-18 all-eight-marked fixture included, the only remaining local masks have no marked square edge and no marked pair of opposite spokes. All genuinely remaining seeds and marks are in the finite checker, which may also include extra graphs outside this reduction.

## Self-contained finite enumeration

The source uses the same exact breadth-first labeling argument as the rank-16 and rank-18 ordinary-order-14 checkers. Its three modes are:

- **5:** Generate each connected simple cubic seed of girth at least five. Fix a root and its three neighbors first, followed by those neighbors' six distinct children; this coincides with every breadth-first discovery at those layers. When filling adjacency rows, forbid any edge that would close a previously present path of length at most three.
- **4:** Start with just the three root links and reject any edge closing a previously present path of length at most two. Keep the generated isotypes that have a square.
- **3:** Put a triangle at labels \(0,1,2\) and root 0's third neighbor at label 3. Reject a proposed edge if it closes two triangles or closes one intersecting a previously created triangle. Keep the triangle-containing isotypes with nonoverlapping triangles.

Otherwise complete each cubic row in increasing higher-endpoint order, assigning any newly discovered endpoint the next fresh label. Every desired graph has such a breadth-first labeling compatible with its mode, and none of its edges gets rejected. The exact isomorphism cache retains one full adjacency bitset and inserts every compatible breadth-first relabeling of the same graph; roots and fresh-neighbor orders are all tried, restricted in mode 3 to triangle roots with either order of their two triangle neighbors. Isomorphisms preserve these labeling rules and exact equality of adjacency bits identifies isomorphic graphs, proving that the deduplication neither loses any isotype nor double-retains one. Every marking of a discarded labeling is carried to a marking of its retained seed by the isomorphism. The restrictions, transformed unit graph, and matching property are preserved by that transport.

At each seed, mark choices enumerate sets in increasing edge-index order, forbidding every triangle's incident edges, every square's internal edges, and any pair of opposite spokes of a square. With no triangle or square there is no exclusion. During recursion, the inventory removes only earlier choices, permanently forbidden links and conflict partners of earlier choices; every admissible set therefore follows its unique increasing path. The witness routine uses the exact connected components of the induced forest of the already matched endpoints. Two new endpoints joined by a matching edge may attach by at most one link to each old component exactly when their addition preserves the forest. If a greedy witness is found, it is also tested by fresh component flood-fill and the forest edge count. If greedy orders miss a witness, the exact increasing-edge recursion examines every matching that could still be acyclic; every prefix of an acyclic matching is acyclic, so the pruning loses none.

## Replay and results

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_rank18_o16.cpp -o verify_rank18_o16
for g in 5 4 3; do ./verify_rank18_o16 "$g"; done
```

Keep assertions enabled. The mode-5 count is also \(49\binom{24}{9}=64{,}067{,}696\).

| Seed class | Generated isotypes in mode | Active seeds | Raw permitted markings | Eight-edge witnesses |
|---|---:|---:|---:|---:|
| Girth at least five | 49 | 49 | 64,067,696 | 64,067,696 |
| Exactly girth four | 792, including 743 with a square | 473 | 12,802,203 | 12,802,203 |
| Exactly girth three, vertex-disjoint triangles | 2,397 | 609 | 3,636,087 | 3,636,087 |
| Total | — | — | 80,505,986 | 80,505,986 |

No exact fallback was needed in any mode. The three runs took approximately 181, 39 and 10 seconds of CPU time respectively. The proof now settles every ordinary-order-16 case in the rank-18 reduction; it provides no new result at ordinary order 18 or above.
