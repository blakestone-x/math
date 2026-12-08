# The rank-14 and rank-15 signature bounds for bridgeless cores

**Theorem.** Let \(G\) be a finite connected simple graph whose 2-core is bridgeless. Its line graph has adjacency signature at most \(7\) at cyclomatic number \(14\), and at most \(8\) at cyclomatic number \(15\). Pendant trees and degree-two subdivisions are unrestricted. This theorem does not cover arbitrary cores with bridges.

Use \(B(C)\) from the [double-pair obstruction](double-pair-obstruction.md) for a bridgeless cubic expansion \(C\). For each set \(E\) of its double pairs, delete both vertices of each pair in \(E\), and use a matching of originally single edges whose endpoints induce a forest in the remaining simple skeleton. The number \(B(C)\) is the minimum over \(E\) of \(|E|\) plus the maximum size of such a matching. The loss bound \(s(L(G))\le c-1-B(C)\) shows why loss six is sufficient at both ranks.

## Free seed edges

Call an edge *free* here if it is in no two-edge cut of a connected bridgeless cubic multigraph. Every loopless bridgeless cubic multigraph on \(n\) vertices has at least \(n/2+2\) free edges.

If there is no two-edge cut, all \(3n/2\) edges are free and \(n\ge2\). Otherwise delete a two-edge cut and complete each side by joining its two cut endpoints with a new edge. There are exactly two connected sides, because deleting either cut edge alone leaves the graph connected. The endpoints on each side are distinct: if both cut edges met the same vertex, its third edge would be the only route from the rest of that side to the other side, and hence a bridge. A side cannot consist just of that vertex because its degree is three and the graph is loopless.

Both completed sides are connected, loopless, bridgeless cubic multigraphs; the completion edge may be parallel to a preexisting edge. For bridgelessness, removing the completion edge leaves the original connected side. For any other edge \(a\), use connectedness of the original graph after deleting \(a\); excursions out of the side can be replaced by the completion edge.

Every free edge \(a\) of either completed side, other than a completion edge itself, remains free in the original graph. To verify this, delete \(a\) and a second edge. If the second edge is on the same side, that completed side remains connected; its completion edge can be replaced by a path through the intact opposite side and the two crossing edges. If the second edge is on the opposite side, the side containing \(a\) is connected even without its completion edge. The opposite side has at most two components after deleting its completion edge and the second edge: with only that second edge deleted the completed graph is connected, and deleting its completion edge can produce at most two pieces, each meeting a cut endpoint. Both pieces connect to the side containing \(a\). If the second edge is crossing, the side containing \(a\) is connected without its completion edge, and the untouched opposite side connects through the other crossing edge. No second deletion disconnects the graph. Induction on the even side orders therefore gives at least
\[
(n_1/2+2)+(n_2/2+2)-2=n/2+2
\]
free edges.

## Smoothing a free edge between ordinary vertices

Suppose \(xy\) is free in \(C\) and \(x,y\) are ordinary (belong to no double pair). Delete \(xy\) and suppress the now degree-two vertices \(x,y\), to obtain a smaller cubic multigraph \(C'\). The graph \(C-xy\) is connected and bridgeless, by the definition of free. The vertices \(x,y\) are not adjacent after deletion, and each has two distinct neighbors. Suppressing them replaces two length-two paths by edges in a connected graph. It preserves bridgelessness: any non-replaced edge which became a bridge would already disconnect the unsuppressed graph upon its deletion; a newly smoothed edge which became a bridge would mean that deletion of one edge on its old length-two path already disconnected the unsuppressed graph, since the interior vertex has no outside adjacency. The two new edges may be parallel to one another or to old edges, but neither is a loop. A triple pair is impossible in the connected cubic \(C'\) of order greater than two, since its vertices would use all their incidences. The rank drops by one. All original double pairs survive, and at most two new double pairs are formed because each must use a newly smoothed edge. Thus the new ordinary count lies in \(\{O-2,O-4,O-6\}\).

Moreover,
\[
B(C)\ge B(C').
\]
For any mask \(E\) of \(C\), use the identical mask in \(C'\), **not** marking the double pairs newly created by smoothing. The two smoothed edges of \(C'\) are the edges subdivided at \(x\) and \(y\) when reconstructing \(C\); add back the link \(xy\) after subdivision. For a representative compatible matching of \(C'-E\), there are three cases.

1. Neither smoothed edge is matched: keep the matching and leave both \(x,y\) unselected. On the old selected vertices the simple skeleton only loses possible adjacencies.
2. Exactly one is matched: replace it by the link from one of its endpoints to its subdivider, and drop the other endpoint from the selected set. The other subdivider is unselected. The new vertex is a leaf of the induced skeleton on selected vertices, so no cycle is created.
3. Both are matched: these two edges have disjoint endpoints, and in the old selected forest they either lie in distinct components or there is a unique path connecting the two matched edges. In the latter case, keep the endpoint of each edge **away** from that connecting path, and drop the other endpoints. The kept endpoints lie in different components of the remaining selected forest. Now match each kept endpoint to its own subdivider. Adding both subdividers and \(xy\) connects different components and cannot create a cycle.

If either smoothed edge is itself one copy of a parallel bundle in \(C'\), a matching of originally single edges cannot use it, so the same cases include that possibility. Conversely any matched edge not replaced remains single in \(C\). There is no mask or matching change needed at an original doubled pair, including ones that meet a neighbor of \(x\) or \(y\). Every case preserves matching size and \(|E|\), proving the inequality.

## Applying the two reductions

Let \(O\) be the ordinary count. Contract each double pair to a unit and suppress double-unit chains, as in the earlier certificates, producing a loopless bridgeless cubic seed on \(O\) vertices. An edge of the seed that is free and has chain length zero is an ordinary-ordinary free edge of \(C\): a two-edge cut containing it cannot contain just one copy of an internal parallel pair (the other copy preserves that adjacency), and when the other edge is a single link along a chain the cut projects to a two-edge cut in different seed edges. Conversely the zero-length seed edge is itself a single link.

There are \(D=c-1-O/2\) double units. If \(D<O/2+2\) then not every free seed edge can have a positive length. Consequently some free ordinary edge can be smoothed.

The [ten-ordinary-vertex checker](verify_ten_ordinary.cpp), used with the same loss-six target, gives these extra exact support rows:

| Rank | Ordinary vertices | Seeds | Length orbits | Exact masks | Unresolved |
| --- | ---: | ---: | ---: | ---: | ---: |
| 12 | 6 | 5 | 3,858 | 844,902 | 0 |
| 12 | 8 | 16 | 36,555 | 4,386,600 | 0 |
| 12 | 10 | 66 | 239,013 | 15,057,819 | 0 |
| 13 | 2 | 1 | 15 | 15,360 | 0 |
| 13 | 4 | 2 | 401 | 255,838 | 0 |
| 13 | 6 | 5 | 7,327 | 2,798,914 | 0 |
| 13 | 8 | 16 | 89,142 | 19,522,098 | 0 |
| 13 | 10 | 66 | 741,499 | 88,979,880 | 0 |

Rank 13 with \(O=0\) is a doubled cycle on twelve units, giving loss at least \(\lfloor 12/2\rfloor=6\) by the earlier doubled-cycle argument. Rank 13 with \(O=12\) has \(D=6<8\). It smooths to rank 12 with \(O\in\{6,8,10\}\), all covered in the table. Hence loss six holds at rank 13 for every bridgeless cubic kernel with \(O\le12\).

- **Rank 14.** The prior certificates cover \(O\le10\). When \(O=12\), \(D=7<8\); when \(O=14\), \(D=6<9\). Smoothing gives rank 13 with \(O\le12\), so both cases have loss six. When \(O\ge16\), \(D\le5\).
- **Rank 15.** When \(O\le12\), the insertion lemma in [the ten-ordinary-vertex note](ten-ordinary-vertices.md) promotes robust loss six from rank 14. In the positive-order seed cases one can shorten a chain of length at least two. If every positive chain has length one and none could be shortened legally, each positive length must be in a doubled bundle with a zero length, implying \(D\le O/2\); this contradicts \(D=14-O/2\) for \(O\le12\). The triple-edge seed at \(O=2\) has only three chains, so it necessarily has a chain of length at least two. The all-double cycle at \(O=0\) has loss at least seven directly. When \(O\ge14\), \(D\le7\).

In the last case of each rank, apply the [earlier ordinary acyclic matching bound](forest-bounds.md) to the compressed simple subcubic graph of order \(2c-2-D\ge21\). Its matching lifts and forces loss at least \(\lceil21/4\rceil=6\). This uses the [Fürst–Rautenbach lower bound](https://arxiv.org/abs/1710.10076) as in that manuscript, not a claim about the robust parameter \(B\) in that last case.

Finally, a bridgeless 2-core has a bridgeless branch kernel after degree-two suppression. Whenever a higher-degree kernel vertex is split in making a cubic expansion, put two incidences on one side and the others on the other, choosing the split to separate the two incidences of some cycle through that vertex. Such a cycle exists since there are no bridges; a loop also supplies two incidences. Every old cycle lifts under the split, using the split edge if needed, and the chosen cycle gives a cycle through the new edge. Thus the expansion stays bridgeless through all splits. The reductions apply to this expansion and hence to the original root graph, including its pendant trees. No upper bound for the remaining bridged cores is asserted here.

## Replay

The [rank-12 per-seed output](bridgeless-rank12-support.txt) records the additional checks. All support rows were independently replayed. Compile `verify_ten_ordinary.cpp` as in the ten-ordinary-vertex note. For each rank/order pair listed in the table, invoke `./verify_ten_ordinary ORDINARY RANK`. The optional seed interval and parallel command in that note also apply. The new structural steps do not require generating or scanning any order-12 or order-14 seed catalog.
