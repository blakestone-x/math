# Rank 18: the ordinary-order-20 two-triangle residual census

This is a **no-matching-search census** of the two-triangle lane, not an upper-bound proof for those surviving masks. It neither counts nor solves the one-triangle lane or ordinary order 22.

## Contract exactly two triangles

The earlier triangle port reduction leaves only undecorated triangles, disjoint and mutually nonadjacent; four such triangles cannot leave seven markable links, and the preceding three-triangle certificate covers that lane. Fix \(t=2\) here. The two triangles contract to an independent pair \(T\) in a connected simple cubic seed \(J\) on 16 vertices. The three external neighbors of each original triangle are distinct because triangles do not overlap. Every triangle of \(J\) meets \(T\), since one missing \(T\) would be an extra triangle in the original seed.

Conversely expand the two centers of any such pair, assigning each of the three incident links to a different vertex of its triangle. Different orders of assigning ports are isomorphic by a triangle permutation. The centers being independent means the two new triangles are nonadjacent. The external neighbors at each new triangle are distinct, so no triangle meeting a new vertex can occur besides the expanded triangle itself. The triangles of \(J\) outside \(T\) were forbidden. Thus the expansion has **exactly two** triangles. These are distinguished intrinsically, so two pairs are isomorphic if and only if their expansions are isomorphic.

All \(12\) links inside or incident to either triangle are distinct and unmarked. There are therefore 18 potentially marked links and at most \(\binom{18}{7}=31{,}824\) initial mark masks per expanded isotype.

## Exact seed and mask filters

The exact BFS generator uses increasing-row completion with new adjacent vertices labeled at discovery; all degrees finish at three and no undiscovered row is processed. It quotients by storing exact upper-triangular adjacency codes for all possible BFS relabelings. For each retained connected simple cubic order-16 seed, the BFS relabelings giving its same adjacency code are exactly its automorphisms. Keep the least bitmask of each independent triangle-transversal pair under that action. The census generates 4,060 seeds and 3,311,918 exact BFS codes. Of the seeds, 3,311 admit a pair. There are 130,411 such pairs on their retained labels, 93,119 orbit representatives (expanded seed isotypes), including 51,149 whose contracted seed is triangle-free.

Apply the [previous rank-18 cut and square refinements](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) and [pentagon pair transfers](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md). Reject seeds with a bridge, a two-edge cut, or a 5- or 7-side of a three-edge cut. Do **not** reject a three-edge cut isolating one of the undecorated triangles. For every 9-side require at least five internal marks: the old cap-four module proof covers all smaller choices. The newer triangle-free nine-side theorem is not assumed here because the ambient seed has triangles.

The nonoverlap of triangles ensures all squares are chordless; a chord would produce two triangles sharing an edge. Previous small cuts ensure distinct square ports, and 3-edge-connectivity ensures connected exterior. Apply the square internal and opposite-spoke conflicts. Apply pentagon pair conflicts only at an induced pentagon with distinct exterior endpoints; its outside is connected by 3-edge-connectivity. Finally use exact fixed-size independent-set counting in the mark-conflict graph, with each 9-side quota enforced by branching on its remaining possible marked links. A branch can be discarded only when it cannot fill a quota or the desired seven marks, and when all quotas are satisfied the count reduces to the unrestricted independent-set recurrence.

## Observed totals

The static cut exclusions remove 612 expanded types with a bridge, 6,036 more with a two-edge cut, and 43,920 more with a 5/7-side three-edge cut. Of the 42,551 remaining static types, 1,982 have at least one 9-side.

| Stage | Active types | Retained masks |
|---|---:|---:|
| All contracted pair orbits, no extra cut/mark filters | 93,119 | 2,963,419,056 |
| Static cuts and square rules | 39,780 | 329,004,695 |
| Add all nine-side quotas | 38,668 | 324,330,144 |
| Add pentagon rules where the port hypothesis holds | 24,387 | 21,748,948 |

The final maximum at an individual seed is 31,824 masks. Exactly 6,813 final masks lie in a seed with a 9-side. Thus the triangle-free nine-side exclusion cannot be imposed as an admissibility filter here. The bounded residual is about 136 times smaller than the initial two-triangle mark universe.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_two_triangle_census.cpp -o verify_two_triangle_census
./verify_two_triangle_census
```

The default asserted run took 15.5 CPU seconds. An optional positive stride samples only the marked expansion census, without changing the primary orbit count. This exact result bounds the next witness search; it proves no successful matching on the 21,748,948 final masks.
