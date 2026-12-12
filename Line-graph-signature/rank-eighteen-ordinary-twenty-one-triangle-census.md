# Rank 18: ordinary-order-20 one-triangle contraction and exact census

This is a **census and a structural cut reduction**, not a matching search. It treats only the remaining ordinary-order-20 lane with exactly one undecorated triangle. It does not concern ordinary order 22.

## Contraction and the triangle-free core reduction

By the earlier triangle transfer, every marked internal or incident edge of a triangle is excluded. In the one-triangle lane the triangle's three exterior neighbors are distinct, since a repeated one would create a second triangle sharing an edge. Contract the original triangle to a distinguished center \(r\) in a connected simple cubic core \(J\) on 18 vertices. Every triangle of \(J\) contains \(r\) (otherwise the original seed had more than one). Conversely, expanding a distinguished vertex \(r\) of such a core gives exactly one triangle: every new vertex has only one neighbor outside its new triangle, and two new vertices cannot share an outside neighbor. The ordinary triangles of \(J\) that met \(r\) do not survive expansion. The assignment of the old three incident links to the three unmarked new vertices is immaterial up to isomorphism. Thus the expansion types are exactly the isomorphism classes of admissibly rooted cores.

There is a stronger structural reduction: if a core triangle contains \(r\), the two corresponding exterior neighbors of the original triangle are adjacent. These two exterior neighbors together with the original triangle make a five-vertex set with at least six internal seed links. Its cut has size at most \(15-12=3\). The earlier [rank-18 cut profiles](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) already cover a bridge, a two-edge cut, and a five-side three-edge cut. Therefore the genuinely remaining cores \(J\) can be assumed **triangle-free**, even though their expansions have girth three. This is a structural exclusion, not a conjecture based on the final mask counts.

## Exact census of rooted cores and restrictions

The self-contained checker nevertheless enumerates both disjoint core families to audit the before/after counts. For triangle-free cores, build every cubic BFS graph and forbid a new link if its endpoints already have a path of length at most two. Deduplicate by exact upper-triangular adjacency codes over all BFS relabelings. Those relabelings attaining the saved code are exactly its automorphisms, and unioning their vertex images computes the root orbits. This gives 7,805 core isotypes, 16,369,762 exact BFS labels, and 120,320 distinguished-root isotypes.

For the other family, fix a triangle at BFS labels \(0,1,2\), with 0 distinguished and label 3 its third neighbor. Allow a new triangle only when it contains 0. Retain exact rooted BFS codes by trying each pair of adjacent root neighbors as the first two neighbors, in both orders, and all later BFS orders. Isomorphisms preserve this root convention. This gives 36,280 additional rooted core types and 954,246 exact rooted BFS labels. Each is excluded by the structural five-side argument above. In each family the generator adds later neighbors in BFS row order, using exactly the next fresh label for a newly discovered vertex. Every possible desired graph has at least one such labeling, so the quotient is complete. Each expanded isotype is directly checked to have exactly one triangle.

There are six unmarkable links in or incident to the original triangle, so each expanded type has \(\binom{24}{7}\) initial masks. Apply the known bridge/two-edge-cut and 5/7-side 3-edge-cut exclusions; a 3-edge cut isolating the undecorated triangle is not filtered. Require at least five internal marks on every 9-side, using the earlier general cap-four profile result. The stronger **triangle-free ambient** nine-side theorem is not applied to this triangle lane. Apply square filters and the [pentagon mixed pair filters](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) only in their legitimate modules: a square cannot have a chord (it would create two triangles), its exterior endpoints must be distinct by the earlier static cut exclusions, and a pentagon is used only if induced with five distinct exterior endpoints. The exterior of each such square or pentagon is connected by 3-edge-connectivity.

Count each allowed seven-mark set by exact deletion/selection on its conflict graph with all 9-side lower quotas, using binomial closed forms when there are no interactions. Every stage is a count, not a matching test.

| Stage | Active seed types | Exact mask count |
|---|---:|---:|
| All expanded rooted types | 156,600 | 54,199,886,400 |
| Square filters after static cut pruning | 97,260 | 5,970,582,172 |
| Add 9-side quotas | 95,394 | 5,929,830,084 |
| Add induced distinct-port pentagon pairs | 68,571 | 204,273,516 |

Static cut pruning removes 643 bridge types, 6,479 additional 2-cut types, and 50,275 additional 5/7-side 3-cut types, leaving 99,203. Of those, 3,271 have a 9-side. The final mask count on those 9-side seeds is 15,969, included rather than assumed solved. Every final mask is on a triangle-free core. The per-seed maximum is 346,104 masks.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_one_triangle_census.cpp -o verify_one_triangle_census
./verify_one_triangle_census
```

The default asserted run took 61.3 CPU seconds. Optional stride only subsamples the expanded-seed cut/mark census, not core generation. This gives a precise bounded target of 204,273,516 masks for a subsequent exact witness check; no matching success is assumed here.
