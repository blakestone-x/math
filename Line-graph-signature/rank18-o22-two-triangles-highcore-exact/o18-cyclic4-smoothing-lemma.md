# A bounded generation lemma for every cyclically four-edge-connected cubic order-18 core

**Lemma.** Every connected simple triangle-free cyclically four-edge-connected cubic graph \(H\) of order 18 arises by selecting two vertex-disjoint edges of a connected simple 3-edge-connected cubic graph \(G\) of order 16, subdividing each once, and joining the two subdivision vertices. For such \(G\), the child is triangle-free and cyclically four-edge-connected if and only if:

1. every triangle of \(G\) contains at least one selected edge; and
2. for every nontrivial three-edge cut of \(G\), the two selected edges are internal to opposite shores.

Here cyclically four-edge-connected means no edge cut of size one or two and no nontrivial three-edge cut, for these finite cubic graphs. This is an analytic generation reduction, not a census of order-18 cores and not a matching result.

## Smoothing gives an admissible order-16 parent

Choose any edge \(uv\) of \(H\). Call the other neighbors of \(u\) the pair \(a,b\), and the other neighbors of \(v\) the pair \(c,d\). They are four distinct vertices: a shared neighbor would give a triangle with \(u,v\). Neither \(ab\) nor \(cd\) is already an edge, since it would create a triangle with its middle vertex. Delete \(u,v\) and add \(ab,cd\). This gives a simple cubic graph \(G\), and \(ab,cd\) are vertex-disjoint. The exterior \(H-\{u,v\}\) is connected: each of its hypothetical components requires at least three of its four boundary spokes by 3-edge-connectivity, so two components are impossible. Thus \(G\) is connected.

For any cut \(S\) of the *old* vertices of \(G\), a cut of the expanded graph extending \(S\) has size
\[
 |\delta_H(S')|
 =|\delta_G(S)|+
   2\,\#\{\text{selected edges internal to an old shore whose subdivider is on the other shore}\}
   +{\bf1}_{u,v\text{ on different shores}}.
\]
Indeed, a selected edge crossing the old cut is replaced by a two-edge path with exactly one crossing, independent of the side of its new vertex. A selected edge internal to a shore contributes zero or two crossings according to the side of its new vertex. The connector contributes one exactly when its ends are separated.

For any nonempty proper old cut, place each new vertex on its internal edge's old shore if its edge is internal; if it is a crossing edge, either placement is allowed at no extra cost. Thus every old cut lifts to a cut larger by at most one. A one-edge cut of \(G\) would contradict the absence of cuts of size at most two in \(H\). A two-edge cut lifts at unchanged size unless the two selected links are internal to opposite shores, since in all other cases the two new vertices can be put together. In the opposite-shore case it lifts to size three, and both shores are nontrivial since each contains both endpoints of one selected edge. That is also impossible. Hence \(G\) is 3-edge-connected.

## Exact condition on prospective children

Let \(G\) be a connected simple 3-edge-connected cubic graph and take any two vertex-disjoint links. The stated expansion is simple, connected and cubic. A triangle containing just one new vertex would require the edge subdivided there to still join its two old neighbors, which it does not. A triangle containing both new vertices would require a common old neighbor, excluded by disjointness. The only surviving triangles are exactly those of \(G\) avoiding both selected links. This proves criterion 1.

For criterion 2, first handle special shore sizes in the cut identity. If one expanded shore contains no old vertices, one new vertex alone gives a trivial size-three cut, and both new vertices give size four. If one old shore has exactly one vertex, its old cut has size three. Placing just one new vertex with it adds the connector crossing and yields at least four. Placing both with it adds at least two crossings, because disjoint selected edges imply at least one of them is internal to the old complement. Thus these cases never create a nontrivial cut of size at most three.

If both old shores have at least two vertices, \(|\delta_G(S)|\ge3\). For any expanded cut of size at most three, all added terms in the displayed identity must vanish, and the old cut is a nontrivial three-cut. Vanishing connector contribution means putting the two subdivision vertices on one side. This is possible without further crossings exactly when the two selected edges are **not** internal to opposite shores: internal edges have forced sides, while edges crossing the old cut leave the side of their subdivision vertex free. Therefore the child has no nontrivial three-cut precisely when every such old cut straddles the selection as in criterion 2. No smaller cut is introduced.

Consequently every desired order-18 core appears among the 3-edge-connected order-16 parents with disjoint pairs satisfying two exact, cheap parent-side conditions. The [independently verified order-16 census](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md) has 4,060 total connected simple cubic cores, with 186 having a bridge and 1,046 more having a two-edge cut. This leaves **2,828** parents. Each has 24 links and exactly \(\binom{24}{2}-16\binom32=228\) unordered disjoint edge pairs (adjacent pairs have one unique common vertex). Thus there are at most **644,784** raw prospective children, before testing either criterion, without needing an all-labeled order-18 table. Parent automorphism orbits of selected pairs can be factored out before child canonicalization. Any later deduplication still requires exact canonical adjacency equality or exact isomorphism, not merely a numerical invariant. No catalogue generation or witness check for this lemma was run here.
