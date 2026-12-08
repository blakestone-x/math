# Rank 18: the three-triangle contraction lane at ordinary order 20

This isolates the smallest of the three surviving ordinary-order-20 girth-three lanes. It does **not** identify the whole girth-three class with exactly three triangles, and does not cover the one- or two-triangle lanes.

## Why the number of surviving triangles is one, two, or three

The [rank-18 port reduction](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) already covers all two-edge cuts at ordinary order 20, so the candidate simple seeds are 3-edge-connected. Distinct triangles cannot overlap: sharing a vertex forces a shared edge because the degree is three, and the shared edge gives a diamond whose cut is of size two (an isolated \(K_4\) is impossible at order 20). The triangle profile theorem covers every nonzero local pattern of marks on the three internal and three incident links. The [simultaneous contraction of adjacent undecorated triangles](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-three-port-reduction.md) also applies: it drops the fictitious rank by two and gains one match, now lifting the seven-edge rank-16 witness. Thus any residual triangles are pairwise disjoint, pairwise nonadjacent and unmarked on all six of their respective links.

If there are \(t\) such triangles, these \(6t\) prohibited links are distinct. There are 30 seed links and seven must be marked, so \(6t\le23\) and \(t\le3\). Girth three gives \(t\ge1\). The surviving possibilities are genuinely separate: \(t=1\) leaves up to 24 eligible links; \(t=2\) leaves up to 18; \(t=3\) leaves up to 12. The current census deliberately chooses the third case, not because the first two are disproved.

## Exact contraction and its inverse

Contract each of the three triangles to a center. The result is a connected simple cubic graph \(J\) on \(20-2\cdot3=14\) vertices with three independent distinguished centers \(T\). A center has three distinct outside neighbors, since repeated neighbors would create two overlapping triangles in the original seed. The centers are independent because the original triangles are nonadjacent. Every triangle of \(J\) meets \(T\); otherwise it would already be a fourth triangle in the original seed.

Conversely, expand any such independent triangle-transversal \(T\) of a connected simple cubic \(J\) of order 14 into three triangles, assigning the three original incident links to distinct vertices of the corresponding triangle. The result is connected, simple and cubic. The expansion is independent of the ordering of the link assignments up to isomorphism since any permutation of the three vertices of an unmarked triangle is an automorphism. There is no new triangle involving any vertex of an expanded triangle except that triangle itself: two new vertices of one triangle cannot share an outside neighbor, and vertices of distinct triangles have no links between them. The old triangles missing \(T\) do not exist by hypothesis. This proves that the resulting seed has exactly the three indicated triangles. Isomorphisms act on the set of these three triangles, so contracting and expanding identify pairs \((J,T)\) and expanded seeds up to isomorphism exactly.

The nine links of \(J\) incident to \(T\) are distinct and map to excluded spokes. Expansion adds a further nine excluded triangle-internal links. Therefore precisely 12 links are potentially marked before any other local filters; there are at most \(\binom{12}{7}=792\) raw masks per expanded isotype.

## Census (no matching search)

Generate all connected simple cubic seeds on 14 vertices by fixing the first three BFS root links and completing cubic rows in increasing order with fresh labels assigned exactly at discovery. Every such graph has one of these BFS labelings. For each retained graph insert the exact upper-triangular adjacency encoding of every relabeling admitted by the BFS rule (all roots and fresh-neighbor orders). Exact equality deduplicates by isomorphism independent of hash collisions. Enumerate every independent triple intersecting all triangles. To quotient triples exactly, enumerate the BFS orders that reproduce the stored seed's exact encoding: these are precisely its automorphisms. Keep the numerically least triple mask in each orbit.

There are 509 connected cubic seed isotypes and 167,234 exact BFS codes. Of the seeds, 491 admit a triple, with 39,756 independent triangle-transversal triples over the retained labels. This gives 20,864 automorphism orbits and hence the same number of expanded isotypes before applying any other cut/mark filters. Triangle-free contracted seeds account for 7,403 orbits. The unfiltered mark bound is exactly \(20{,}864\cdot792=16{,}524{,}288\) raw masks. The source asserts these counts and performs no matching search.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_three_triangle_census.cpp -o verify_three_triangle_census
./verify_three_triangle_census
```

The census took about 0.17 CPU seconds. Neither the one-triangle lane, the two-triangle lane, nor ordinary order 22 is covered by this enumeration.
