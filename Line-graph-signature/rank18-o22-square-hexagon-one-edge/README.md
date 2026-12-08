# Rank 18: square–hexagon overlaps with one common edge

**Theorem.** Let \(K\) be a connected simple cubic ordinary-order-22 seed of girth four with no cut of size below three or nontrivial cut of size three. In addition, assume all squares are pairwise vertex-disjoint, no pentagon meets a square, and no \(\Theta(2,2,4)\) occurs. If a square and a hexagon share exactly one edge, then subdividing any six marks once gives an eight-edge matching whose endpoints induce a forest. Combined with the two-edge overlap theorem, each remaining square is vertex-disjoint from every other square, pentagon, and hexagon. This is a local theorem, not closure of the girth-four lane.

The preceding [intersecting-squares](https://github.com/blakestone-x/math/blob/3be2ced24b9bcb5acc4db1db20c7bdda735fc174/Line-graph-signature/rank18-o22-square-motifs/intersecting-squares.md) and [square–pentagon](https://github.com/blakestone-x/math/blob/3be2ced24b9bcb5acc4db1db20c7bdda735fc174/Line-graph-signature/rank18-o22-square-motifs/square-pentagon.md) theorems give the earlier intersection hypotheses. The [companion two-common-edge theorem](../rank18-o22-square-hexagon-two-edge/README.md) excludes \(\Theta(2,2,4)\) and addresses every square–hexagon overlap with more than one common edge. Its pinned cut dependencies are unchanged. The [square marking rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) handles any internal marked square link; no pentagon or hexagon mark rule is used in the new local profile audit.

## Induced geometry and distinct exterior ports

Label the three paths \(uv\), \(u,a,b,v\), and \(u,c,d,e,f,v\). A shared vertex of the two cycles is incident to a shared edge because the seed is cubic. With one shared edge there are no additional common vertices, so the two given cycles indeed contain this theta with eight ordinary vertices, nine edges, usual cycle rank two, and six spokes at \(a,b,c,d,e,f\). The branch vertices \(u,v\) already have full degree.

The four vertices \(c,d,e,f\) are consecutive along their path. A nonconsecutive extra link within that path would create a triangle at distance two. The only distance-three pair there is \(c,f\); a link \(cf\) creates two intersecting squares \(c,d,e,f,c\) and \(c,u,v,f,c\). The cross-path distance matrix between rows \(a,b\) and columns \(c,d,e,f\) in the displayed theta is
\[
\begin{pmatrix}2&3&4&3\\3&4&3&2\end{pmatrix}.
\]
An extra cross-path link gives a triangle, a square meeting the installed square, or a pentagon meeting the installed square according to whether that distance is two, three, or four. There are no possible extra links inside the square (a chord would be a triangle). Thus the theta is induced.

If an exterior vertex is adjacent to two of the six spoke vertices, adjacent ones would give a triangle. For a cross-path pair, distances two and three give a new square or pentagon meeting the installed square. This leaves cross pairs \((a,e)\) and \((b,d)\). Among \(c,d,e,f\), the distance-two repetitions \((c,e),(d,f)\) are not yet ruled out by the earlier square disjointness alone, but a repeat at \(c,f\) would give an intersecting pentagon along \(c,u,v,f\). The pair \(a,b\) is adjacent and already impossible. Hence the only pairs still to check are those four. Each is excluded by the two-edge transfer:
 
* For a repeat \(w\) at \(a,e\), the exterior ports at the opposite square vertices \(a,v\) are \(w,f\) and the exterior path \(w,e,f\) has length two. Including the spokes gives a length-four path between \(a,v\); together with the two length-two square arcs this gives \(\Theta(2,2,4)\).
* For a repeat \(w\) at \(b,d\), use the opposite vertices \(b,u\) and the outside path \(w,d,c\).
* For a repeat \(w\) at \(c,e\), consider the new square \(c,d,e,w,c\). Its opposite vertices \(c,e\) have outside neighbors \(u,f\), with outside length-two path \(u,v,f\). This again gives \(\Theta(2,2,4)\).
* For a repeat \(w\) at \(d,f\), the square \(d,e,f,w,d\) has opposite outside neighbors \(c,v\) at \(d,f\), connected outside by \(c,u,v\).

All paths in these applications avoid their corresponding square except at the ends after attaching the two spokes. The exterior endpoints are thus distinct. The ordinary exterior is connected: otherwise, each component requires at least three of six spokes, so some component meets exactly three; since each exterior vertex meets at most one spoke, that component is a nontrivial side of a three-edge cut. Move all marked spoke units to the exterior, taking the port at the unit instead of its ordinary outside endpoint. This keeps the actual graph unchanged and keeps that exterior connected with six distinct ports.

## The 32 masks and fixed portable replacements

Use port labels 0 through 5 on the spokes at \(a,b,c,d,e,f\) respectively. All four square edges are unmarked. The five other interior edges, in order along \(u,c,d,e,f,v\), can have any of their 32 subsets marked. The total mark budget does not exclude any of these 32 masks.

For each of the 31 nonzero masks with \(s\) marked interior links, use the fixed six-leaf cubic tree in the checker with four fresh ordinary vertices and \(s\) subdivision units. The total order drops by four, the ordinary cycle rank by two, and the fictitious rank \(|V|-\beta+2\) by two. The connected exterior bypasses every new tree edge; old outside edges retain any old bypass by rerouting through the replacement connected tree.

For the bare mask use one of two forests of two three-leaf stars, with one subdivision unit on a star arm:
 
| Boundary groups | Exact labeled edges (fresh centers 6, 7; fresh unit 8) |
| --- | --- |
| \(012\mid345\) | 6-0 6-8 8-1 6-2 7-3 7-4 7-5 |
| \(015\mid234\) | 6-8 8-0 6-1 7-2 7-3 7-4 6-5 |
 
Both have only edges to fresh interior vertices, so they cannot create parallel edges even if an exterior link joins two ports. They contain three fresh interior vertices in total, giving an order drop of five. For a connected exterior with \(p\) ports, a local module of usual cycle rank \(\beta_M\) and \(c_M\) components contributes \(\beta_M+p-c_M\) to the usual cycle rank of the whole graph. Going from the connected rank-two theta to two tree components decreases it by three. The fictitious rank therefore drops by two, as before.

To choose a forest that preserves bridgelessness, first work in the ordinary exterior core, before moving any marked spoke units. Because the exterior endpoints are distinct, every core vertex has degree at least two in the core. If a core bridge has a shore containing \(k\) terminals, that shore is not a singleton and has a seed cut of size \(1+k\). Thus each shore contains at least three of the six terminals, exactly three. In addition, all core bridges give the same unordered \(3\mid3\) terminal partition. If there are two distinct bridges, deleting both edges splits the connected core into three components arranged in a path in the quotient. Each of the two end components is a full shore of the corresponding one-bridge cut and so contains exactly three terminals. The middle component contains none; the two individual unordered terminal cuts are identical. This argument compares any two bridges.

Subdividing exterior core edges preserves their nonbridging status or their previous bridge split. Moving marked spoke units into the exterior adds only pendant bridges, each splitting \(1\mid5\), and does not change the terminal split of an old core bridge, since its terminal moves to a pendant on the same shore. Choose the replacement whose \(3\mid3\) partition differs from the unique core split, if any. Then some star crosses every old \(3\mid3\) bridge split. Either replacement crosses every \(1\mid5\) pendant split. Old exterior bridges are therefore bypassed. Each new tree edge separates that component's ports into two nonempty sets, so is also bypassed through the connected exterior. Thus the chosen replacement gives a connected simple bridgeless host of fictitious rank 16.

## Exact checker and the matching lift

For either bare replacement and each marked replacement, the checker enumerates every endpoint subset with a perfect matching. For each possible outside occupation of ports, it explicitly reconstructs and checks the full local induced subgraph by union-find. Its state records the locally consumed ports, all connected pairs of selected ports, and the maximum local matching size. Every replacement state has an original state with at least one more edge, the same outside occupation, a subset of locally consumed ports, and no new selected-port connections. This implies acyclicity after gluing: the incidence multigraph of the two local/exterior forest component sets, with one edge per shared selected port, can only lose incidences or split component vertices. The outside matching is unchanged. Hence the [rank-16 seven-edge unit bound](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-sixteen-exact-max.md) lifts to eight edges. Either bare replacement has this property for every outside occupation, so choosing the bridge-safe one does not limit where the matching argument applies.

The replay is finite and contains no candidate search. All 32 masks pass, with 31 connected replacements and two alternatives for the bare case. There are 63,226 connected replacement-state checks plus 1,120 split replacement-state checks; the minimum gain is one throughout.

~~~sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_square_hexagon_one_edge_transfer.cpp -o verify_square_hexagon_one_edge_transfer
(ulimit -v 100000; ulimit -t 5; timeout 10 ./verify_square_hexagon_one_edge_transfer)
~~~

~~~text
bare partition 7 audits 560 minimum gain 1
bare partition 35 audits 560 minimum gain 1
Theta(1,3,5) masks 32 connected 31 bare alternatives 2 old states 166794 connected audits 63226 split audits 1120 all drop 2
~~~

Source SHA-256: **cb00e8fce325ee0c83b6e6bd96f140fe5e39b181a1bfaeebf0ea376d1e07e74d**. Replay SHA-256: **a7e9a34c8e9ff94b4483160531d6c0108f6e14140c2f09705eb63f569eb930a0**.

## Structural consequence, not an exhaustive seed claim

With both square–hexagon transfers, use the previous square-rooted partition into four square vertices, four outside ports, eight distinct arms in two-element groups, and six remaining vertices. No arm can be adjacent to an arm in a neighboring group around the square: those arms would give a length-five outside path between the adjacent square vertices, forming \(\Theta(1,3,5)\) with the two square arcs. Hence all arm-arm edges belong to the two \(2\times2\) opposite-group blocks. Neither block can contain three or four edges. Indeed three edges, after relabeling \(x_1y_1,x_1y_2,x_2y_1\), give the two intersecting squares through the two group ports, namely \(p_y,y_1,x_1,y_2,p_y\) and \(p_x,x_1,y_1,x_2,p_x\). Thus there are at most two arm-arm edges per block, for a total \(a\le4\). The number of links induced by the six remaining vertices is \(a+1\), from equal cross-layer degree counts, so it lies between one and five. The resulting 121 possible labeled arm-block selections are only a bounded first layer of a potential enumeration; no completion or residual matching claim is made here, and triangles are not addressed.
