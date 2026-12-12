# Rank 18: close the maximal four-triangle lane at ordinary order 22

**Theorem.** Let \(K\) be a connected bridgeless simple cubic graph on 22 vertices with exactly four triangles, and subdivide any six distinct links once. The result has an eight-edge matching whose endpoints induce a forest. Under the standard rank-18 prior reductions, any unresolved triangle-containing order-22 simple short seed has one, two, or three triangles. This note does not assert that any of those three lanes is closed, or that the unrestricted rank-18 maximum is exact.

This is not the earlier proof with two, three, or one triangle at ordinary order **20**. In particular, the [pinned three-triangle census at order 20](https://github.com/blakestone-x/math/blob/c9b48bdace17ebfce60d23ec8e1a850a71b2f84f/Line-graph-signature/rank-eighteen-ordinary-twenty-three-triangle-census.md) explicitly excludes order 22. The exact connected order-14 core generator used there is reused here, but the new objects are independent transversals of cardinality four and the masks have weight six.

**Direct computational scope.** The new replay covers 3-edge-connected order-22 simple cubic seeds with exactly four pairwise disjoint, nonadjacent triangles, for every choice of six marks none of which is on a triangle edge or spoke. The previously proved structural and local matching transfers in the next section extend this direct result to the theorem above.

## Why four is the largest residual triangle count

The [order-22 two-edge-cut result](https://github.com/blakestone-x/math/blob/3384d2bb8d9709de12e59bcf42f1485c1cc1975a/Line-graph-signature/rank-eighteen-ordinary-twenty-two-two-edge-cuts.md) covers all marks on seeds with a two-edge cut. Thus a remaining seed \(K\) is 3-edge-connected. If two triangles share a vertex in a cubic graph they share an edge. Their union is a diamond with a two-edge boundary, unless it is an entire \(K_4\), impossible in a connected order-22 graph. So in the residual the triangles are disjoint.

The [rank-18 port refinement](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) applies the previously exact [six-link triangle profile](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-three-port-reduction.md) to rule out any mark on an internal edge or an exterior spoke of any triangle. The marked-triangle profile treats exactly the six triangle edges and spokes, accepts all 63 nonzero subsets, and places no further bound on the outside marking. With \(s\) marked links in that local profile, its three-arm replacement uses \(s-1\) units, so the total vertex count drops by three and ordinary cycle rank drops by one, lowering fictitious rank from 18 to 16 regardless of outside marks. The same pinned triangle proof excludes an adjacent pair of undecorated triangles by simultaneous contraction and a one-edge lift from the rank-16 acyclic matching bound: two contractions remove four vertices and two ordinary cycles, again giving the required rank drop of two. Thus residual triangles are disjoint, nonadjacent, and undecorated. If there are \(t\) triangles, their \(6t\) forbidden links are all distinct. There are 33 ordinary links and six marks, so \(6t\le27\), and \(t\le4\).

The previous transfer results suffice to cover the excluded cases for this theorem. In the new exhaustive replay, no additional rule for a three-edge cut, square, pentagon, or hexagon is applied. In particular no triangle-free assumption is used on the contracted graph or the expansion.

## Exact contraction/expansion correspondence at \(t=4\)

Contract the four residual triangles individually to centers \(T\), deleting their internal edges. This gives a cubic graph \(J\) of order \(22-2\cdot4=14\). The three neighbors of any center are distinct: an ordinary neighbor incident to two vertices of the same triangle would create another overlapping triangle. The four centers form an independent set since the original triangles were nonadjacent; no parallel links between two centers can occur. The full preimage of any vertex set in \(J\) has the same cut size in \(K\), so \(J\) is 3-edge-connected. Each triangle of \(J\) meets \(T\), since one wholly outside \(T\) would be a fifth original triangle.

Conversely take any 3-edge-connected simple cubic \(J\) on 14 vertices with an independent four-vertex set \(T\) meeting every triangle. Expand each center into a triangle with its three incident links attached to distinct vertices. All assignments of those three links give isomorphic expansions, because any permutation of the three vertices of a triangle is an automorphism of that triangle. The result is simple and cubic. A triangle containing a new vertex cannot meet another expanded triangle (the centers are independent); it would have to contain at least two vertices of its own expanded triangle, since a new vertex has only one exterior link. A triangle with two such vertices and an exterior vertex would need a repeated outside neighbor of the original center, which is impossible. Thus the only triangles involving expanded vertices are the four inserted triangles. There are no triangles only on the remaining vertices, by the transversal hypothesis.

Expansion also preserves 3-edge-connectivity. If a cut of size at most two splits no expanded triangle, it projects to the same cut in \(J\). If it splits a triangle, the two internal crossing links exhaust the cut, so only one triangle is split and no spoke crosses. Choose the contracted center on the majority shore of that split triangle. Since all spokes are uncrossed in the expansion, the minority vertex's outside neighbor is on the other shore, and the two other outside neighbors are on the majority shore. The projected cut in \(J\) has exactly that one crossing link and nonempty shores, impossible. Both transformations therefore preserve exactly the required connectivity. Since an isomorphism of two expansions must carry the set of their four actual triangles to each other, contraction and expansion are inverse on isomorphism classes of \((J,T)\) and of their expanded seeds.

Of the 21 links of \(J\), precisely \(4\cdot3=12\) meet \(T\) and become the forbidden triangle spokes. Expansion adds a further 12 forbidden internal links. Exactly nine edges are eligible for marks, giving all \(\binom96=84\) allowable six-mark sets on each expanded representative.

## Complete capped catalogue and independent checks

The census script generates every connected simple cubic graph of order 14 in breadth-first discovery order. Begin with the root and its three neighbors. For each discovered vertex, complete its higher neighbors in increasing label order; any new neighbor gets the next unused label. Any connected simple cubic graph has an order of that form. For each retained graph, try all roots and all permutations of the next batch of fresh neighbors, and insert the exact adjacency codes of all its BFS relabelings. Exact equality of codes is equality of labeled graphs, and identifies precisely the isotypes regardless of hash-table collisions. This independently reproduces the previously known 509 connected cores and 167,234 exact BFS codes. The generator's 2,862,428 prefix nodes are below its explicit 30-million-node and ten-second limits.

The automorphisms of a retained core are precisely the BFS relabelings reproducing its stored adjacency. Enumerate every feasible independent quartet hitting every triangle and retain the least numerical mask in its automorphism orbit. Sum the fixed quartets over each automorphism group and independently require the Burnside total to agree with the canonical quartet count on each of the 509 cores. For eligibility at the cut stage, delete every pair of core edges and require connectivity; a bridge also fails this check because it can be deleted with any other edge. This leaves 341 cores, all active. Before the 3-edge-connectivity condition there are 50,515 feasible labeled quartets and 26,584 expansion orbits. After it there are 38,612 feasible labeled quartets and **22,568** expansion isotypes, of which 7,076 use triangle-free cores.

For every emitted expansion, the program checks simplicity and cubic degrees, obtains all four triangles with literal triple enumeration, contracts these actual triangles back to the unexpanded edge list, and reconstructs the exact nine eligible edges from the union of the four triangles. It also independently deletes all edge pairs on 88 dispersed expansions. The census emits a deterministic edge list and exact eligible mask for each type; no matching is searched in that stage.

## Every one of the 1,895,712 six-mark sets has a direct witness

The witness checker reparses each expanded graph and independently finds its four disjoint triangles and nine eligible links directly from adjacency. It iterates the fixed-weight submasks of those nine links, without any later cut or cycle-motif filtering. On 88 dispersed types it additionally enumerates the complementary unmarked triples and compares the exact mask list.

The builder uses the deterministic acyclic matching generator from the [fully audited direct girth-five replay](https://github.com/blakestone-x/math/blob/b84d0c3957c7619e683de41640e53d70dde6d119/Line-graph-signature/rank18-o22-girth-five-exact/verify_theta145_frontier_all_masks.cpp). For every returned candidate, separately reconstruct the subdivided unit graph from the original seed and the given mask. Verify eight real matching edges, 16 distinct endpoints, and flood-fill the **entire** graph induced by those 16 endpoints. Its edge count must equal \(16-\#\mathrm{components}\), the exact forest criterion. Furthermore, for the first witness on each type and at fixed global intervals, independently rebuild a literal edge list and apply union-find to the selected-induced adjacencies. The finite exact fallback is bounded; it was never needed.

All **1,895,712** masks on the 22,568 types pass. There are 23,026 additional union-find checks, 1,900,590 greedy trials and 45,823,951 candidate-edge checks, with zero fallback and zero exact nodes. The compact deterministic witness digest is **915a591a4eb2c34a**. This covers all residual \(t=4\) cases, and the prior excluded cases complete the theorem for the stated seeds.

## Digest-bound replay

The exact census listing can be regenerated rather than committed (the source and its full digest determine it). Enable assertions; neither compilation passes a flag that disables them.

~~~sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic census_o22_four_triangles.cpp -o census_o22_four_triangles
(ulimit -v 100000; ulimit -t 12; timeout 15 ./census_o22_four_triangles --dump > o22-t4-census-final.txt)
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_four_triangle_all_masks.cpp -o verify_o22_four_triangle_all_masks
(ulimit -v 100000; ulimit -t 20; timeout 25 ./verify_o22_four_triangle_all_masks o22-t4-census-final.txt > o22-t4-witness-final.log)
sha256sum census_o22_four_triangles.cpp verify_o22_four_triangle_all_masks.cpp o22-t4-census-final.txt o22-t4-witness-final.log
~~~

~~~text
2ef81a90638c91d3f154387b7432d1c16f2b5d7e3463adb0031cef84d4444194  census_o22_four_triangles.cpp
6a36e92e937bdab6cf078179761c4a627e76bc6c70deeca54141e76c9ed56d2a  verify_o22_four_triangle_all_masks.cpp
d3b65549ea9f4236cef56cc3d5868699e0d476c43f164e25fccbabd160e3bf73  o22-t4-census-final.txt
738df56bcb952b5893a59820ac14fefdac5a8cea359950563b5782a7d1c1000d  o22-t4-witness-final.log
~~~

The single-threaded authoring replay took 0.365 s for the census and 1.970 s for the witness search and audit; peak measured child RSS was 10,868 KiB. The exact witness count is capped at 1,895,712, with 2,000,000 possible fallback nodes and a 20-second internal deadline. The previously closed [triangle-free order-22 girth-four case](https://github.com/blakestone-x/math/blob/ff8fd0bba9939905ccf521e57d1643e981fc1655/Line-graph-signature/rank18-o22-girth-four-exact/README.md) is distinct.
