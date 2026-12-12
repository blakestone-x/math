# Rank 18: closing the ordinary-order-20 two-triangle lane

This closes the ordinary-order-20 girth-three lane with exactly two remaining triangles, after the prior reductions have required both triangles to be disjoint, nonadjacent and undecorated. It does **not** cover the one-triangle lane or ordinary order 22.

## Exact domain

The [companion two-triangle census](rank-eighteen-ordinary-twenty-two-triangle-census.md) gives the contraction/expansion bijection: contract the two triangles to an independent triangle-transversal pair in a connected simple cubic core of order 16. Exact BFS graph isomorphism deduplication and pair automorphism quotient yield 93,119 expanded seed isotypes. The checker recreates these representatives and directly verifies that each expansion has exactly two triangles. Only the 18 links away from those two triangles may be marked.

The [rank-18 port refinement](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) and earlier bridge/short-chain proofs cover the 50,568 types with a bridge, two-edge cut, or 5/7-side three-edge cut. A three-edge cut isolating an unmarked triangle is not pruned. For a 9-side three-edge cut, the prior cap-four result only covers up to four marked internal links, so every unresolved mask must have at least five marks inside each such side. The distinct triangle-free nine-side theorem is **not** used here. All 6,813 eligible masks on seeds with a 9-side remain in this witness replay.

Square and pentagon rules are imported from the exact census. Squares are chordless since otherwise two triangles overlap, and their port distinctness follows from the earlier five-side/2-cut exclusions. Pentagons are used only when induced and all five external neighbors are distinct. In each applicable module its outside is connected by the 3-edge-connectivity reduction. Each remaining seed's set of eligible masks is counted independently by the conflict-graph recursion with all 9-side quotas and then enumerated by an increasing-index mark DFS, which must give the same count when initializing the bitset.

## Exact witness replay

At each uncovered mask, obtain an 8-edge matching whose endpoints induce a forest. Its cube forces every selected subdivision vertex's seed edge marked and each selected direct edge unmarked. A fresh union-forest audit includes all selected unit links and every possible direct adjacency outside the forced-marked set. Every induced endpoint graph for that template and cube is a subgraph of this single forest, and the template matching is present because its required edges have the specified marks. Subtract the cube by exhaustive high/low fixed-weight bitset arithmetic, counting only actually cleared bits. The solver verifies that no source mask survives its own cube and that each seed's cleared-mask count equals its initialized count. The exact increasing-edge fallback remains available if greedy trials fail. This is the same witness proof as the [ordinary-order-18 cube result](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-eighteen.md), with the full two-triangle domain above rather than a sample.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o20_two_triangle_cubes.cpp -o verify_o20_two_triangle_cubes
./verify_o20_two_triangle_cubes
```

Keep assertions enabled. The unqualified default output is asserted: 93,119 expanded types; 50,568 cut exclusions; 24,387 active seeds; all 21,748,948 eligible masks covered, including all 6,813 from seeds with a 9-side. The run used 666,518 audited cubes, 5,332,144 greedy trials, 105,053,332 word visits, and zero exact fallbacks. It took 21.6 CPU seconds (22.2 wall seconds) in the authoring environment.

This proves the targeted eight-edge matching for every residual two-triangle mask. Combined with the earlier three-triangle certificate and impossibility of four or more residual unmarked nonadjacent triangles, the only remaining ordinary-order-20 girth-three lane has exactly one triangle. This is not a claim about that lane or the unrestricted rank-18 maximum.
