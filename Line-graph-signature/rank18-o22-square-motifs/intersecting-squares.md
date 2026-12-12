# Rank 18: intersecting squares admit a portable four-port transfer

**Theorem.** Let \(K\) be a connected simple cubic seed of ordinary order 22 and exact girth four, with no cut of size below three and no nontrivial three-edge cut. Subdivide any six marked links once. If two distinct squares meet, then the subdivided graph has an eight-edge matching whose endpoints induce a forest. Consequently the remaining rank-18 girth-four short seeds may be taken to have pairwise vertex-disjoint squares. This says nothing about girth-three seeds or all of girth four.

The hypotheses are available after the [ordinary-order-22 two-port theorem](https://github.com/blakestone-x/math/blob/3384d2bb8d9709de12e59bcf42f1485c1cc1975a/Line-graph-signature/rank-eighteen-ordinary-twenty-two-two-edge-cuts.md), [earlier small three-port reductions](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md), and the [9+13](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-thirteen-side.md) and [11+11](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-eleven-side.md) refinements. The three-vertex sides are triangles and excluded by girth four. Use the pinned square theorem from the earlier rank-18 port refinement: an internal mark on a square itself settles the graph. We may therefore assume all square links are unmarked.

## Exact geometry

At a common vertex the two squares share an incident link because the seed is cubic. The common-edge subgraph of distinct squares consists of paths and covers every common vertex. Their symmetric difference is nonempty and has degree 0 or 2 at each vertex (parity and ambient degree three). If \(e\ge1\) links are shared, it has \(8-2e\le6\) links and hence is a single cycle, by girth four. Therefore \(e\le2\).

If \(e=2\) and the two shared links are disconnected, each shared edge chords the resulting four-cycle: each endpoint has degree two in the symmetric difference, so the chord makes a triangle. If the two shared links are consecutive, the union is \(\Theta(2,2,2)\), five vertices supporting six edges. Its boundary has size \(3\cdot5-2\cdot6=3\), which is a forbidden nontrivial three-edge cut (any extra interior edge only decreases the boundary). Hence \(e=1\), and the union is \(\Theta(1,3,3)\) on six vertices, with seven internal edges. An extra edge among those vertices makes the boundary at most two, impossible; the module is induced.

There are four spokes and four distinct ordinary exterior neighbors. If an exterior vertex meets at least two spokes, add it to the six-vertex module: the new boundary has size at most \(4+3-2\cdot2=3\), a forbidden cut. The ordinary exterior is connected since two exterior components would each require at least three of only four spokes. All seven internal links belong to one of the two squares and are unmarked. Marked spokes, if any, may place their degree-two units in the exterior part of the decomposition: the actual module port is then the first of those two exterior vertices (the unit, rather than its ordinary neighbor). This leaves four distinct ports and a connected exterior; it does not remove or change any unit in the graph.

## Exact replacement and audit

Label the shared edge \(4-5\) locally, and the other paths \(4-6-7-5\) and \(4-8-9-5\). Ports \(0,1,2,3\) attach to \(6,7,8,9\), respectively. Replace the six ordinary vertices by two fresh ordinary vertices, using the unmarked four-leaf tree
~~~
4-5 4-0 4-1 5-2 5-3
~~~
where the two labels 4 and 5 now denote fresh centers. All port vertices are distinct, and the replacement only uses edges incident to fresh centers, so it is simple. Every tree edge separates two nonempty sets of ports, and is bypassed by the connected exterior. Every old exterior nonbridge is still nonbridging; for an old exterior bridge, an original bypass had to enter and leave the old connected module, and it can instead use the replacement tree. The replacement is connected and bridgeless.

The total vertex count drops by four. The old module's ordinary cycle rank is two and the new tree has rank zero; both are connected modules attached to the same four ports, so the full ordinary cycle rank drops by two. The fictitious unit rank \(|V|-\beta+2\) therefore drops from 18 to 16. The [rank-16 unit theorem](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-sixteen-exact-max.md) gives seven acyclic matching edges after replacement.

For every external matched-port set \(X\), compare exact local profiles indexed by the locally matched ports and connectivity relation on selected ports. For each replacement state, the old module supplies at least one more matching edge, with \(X\) fixed, a subset of the locally used ports, and a subset of the selected-port connectivity pairs. To see why this restores an acyclic matching, use that the union of two forests meeting only in selected boundary vertices is a forest exactly when the bipartite multigraph of exterior and interior components, with one incidence edge for each shared vertex, is a forest. This follows either by contracting connected components on each side before identifying shared vertices, or from the component/edge count formula. The restoration can only drop incidences or split their component vertices. In particular, an exterior component may split when a formerly locally matched port is no longer selected, but no external matching edge is affected. These operations preserve acyclicity. The lifted matching thus has at least eight edges.

The verifier enumerates all local endpoint subsets, certifies perfect matchability of the subset by an exact recurrence, and for each compatible externally matched port set separately checks the complete selected-induced local forest by union-find. Scores are half the local endpoint count. It finds 222 old-module states and 75 replacement states (summed across the 16 exterior occupations). Every replacement state has gain at least one, and the minimum gain is exactly one. No full seed generation is used.

~~~sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_intersecting_squares.cpp -o verify_intersecting_squares
(ulimit -v 100000; ulimit -t 5; timeout 10 ./verify_intersecting_squares)
~~~

Expected line: **Theta(1,3,3) old states 222 tree states 75 dominance audits 75 minimum gain 1**.
