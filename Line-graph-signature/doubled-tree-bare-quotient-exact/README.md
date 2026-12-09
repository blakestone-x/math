# Doubled-tree bare quotients force the lower odd matching value

Let \(K\) be a finite simple connected bridgeless cubic graph on \(O\) original vertices. Mark some links, subdivide each marked link once, and leave the other links bare. Let \(B\) be the set of bare links, and call the connected components of \(K-B\) the marked components. Contract each marked component to a vertex, retaining all bare links as a quotient multigraph \(J\).

**Theorem.** If \(J\) is obtained from a tree on \(c\) vertices by replacing each edge by exactly two parallel edges, then
\[
 \alpha_{\rm ac}(U)=O-c .
\]
The hypothesis requires all bare links to be between distinct marked components and excludes other quotient links. There is no restriction on internal marked-component shape, girth, or order. An acyclic matching means that the graph induced on all selected endpoints is a forest.

The number of bare links is \(2(c-1)\), so for cubic originals the represented rank is \(r=2O+3-2c\), odd. Hence the exact value is the [uniform odd no-gain target](../uniform-even-structural-odd-no-gain.md) \((r-3)/2=O-c\). This is a sharp obstruction for the constructive matching strengthening, not a new scalar signature bound. Unlike the [single-series-class cycle](../one-series-class-bare-matching-exact/README.md), each doubled bundle here is its own two-edge-cut class.

## Upper bound

Let an acyclic matching have \(b\) matched bare links and \(x\) exposed original vertices. Its size is \(O-x-b\), because a marked matching edge uses one original, while a bare matching edge uses two.

In the underlying quotient tree, keep a bundle edge if at least one of its two bare links is matched. This gives a forest on all \(c\) marked components, including isolates. Consider a connected component of this forest consisting of \(h\) marked blocks. If \(d\) of its \(h-1\) retained bundles have both bare links matched, it contributes exactly \(h-1+d\) bare matches. If \(d\ge1\), this is already at least \(h\).

If \(d=0\), suppose for contradiction that every original in the \(h\) blocks is selected. Write \(N\) for their total original order. There are exactly \(h-1\) chosen bare matches there and no chosen bare matches leaving those blocks, so the number of selected internal marked units is \(N-2(h-1)\). Both original neighbors of each such unit are selected. Suppress those units in the induced graph, keeping only the double bundles for the \(h-1\) retained tree edges among the bare links. Both bare links of every retained bundle are induced. The resulting graph has \(N\) vertices and
\[
 \bigl(N-2(h-1)\bigr)+2(h-1)=N
\]
edges, so it has a cycle. This contradicts acyclicity in the original matched-endpoint graph: suppression of selected degree-two units preserves the presence of a cycle. This also treats \(h=1\), where no bare match touches the block. Thus if \(d=0\) there must be an exposed original in these blocks, and again their contribution to \(x+b\) is at least \(h\). Summing over the forest gives \(x+b\ge c\).

## Sharp construction

Root the underlying quotient tree. In each nonroot marked block, expose an original endpoint of either bare link in its bundle to the parent block. Expose any original of the root block. In each marked block choose a spanning tree and use the [rooted tree lift](../odd-two-bare-edge-exact/README.md#a-rooted-tree-lifting-rule) with that block's exposed original. This gives exactly \(n_i-1\) pairs in the block. No bare edge is matched.

At least one of the two links in every parent bundle now has an exposed endpoint. The induced surviving bare links project to a subgraph of the underlying simple tree. They cannot create a cycle among the lifted marked forests: any cycle leaving a block would project to a nonempty closed trail with distinct bare edges in that tree. The achieved total is \(\sum_i(n_i-1)=O-c\).

## A non-series four-bare exception

If four bare links divide into two two-edge-cut pairs from different series classes, their marked-component quotient is exactly a two-edge path with both edges doubled. Indeed each bare edge has a bare cut partner, so each crosses distinct marked components. The quotient is bridgeless and loopless with four edges. It has at most four vertices; on four it would be a single four-cycle, making the four links one class. On two vertices it would have four parallel links and no two-edge cut. On three vertices its only possibilities are a doubled two-edge path and a triangle with one link doubled. The triangle type has only one two-edge-cut pair, namely the two single links, so it is not in the stated scope. Thus \(c=3\), and the maximum for the four-bare subdivision is \(O-3\), not \(O-2\).

A concrete simple cubic original on 12 vertices uses a central square and two peripheral copies of \(K_4\) minus an edge. Label the square vertices cyclically \(a_0,a_1,a_2,a_3\). In each peripheral block the two endpoints of the deleted edge are its degree-two ports. Connect the first peripheral ports respectively to \(a_0,a_1\), and the second to \(a_2,a_3\), via the four bare links. All internal links are marked. Every internal link already lies on a cycle; every link in a bare pair lies on a cycle through its companion and paths inside the attached blocks. Thus the graph is bridgeless, and the two cut pairs are from different classes (deleting one from each leaves connectivity). The unit graph has represented rank 21 and acyclic matching number 9, providing an explicit non-series counterexample to a universal \(O-2\) gain at four bare links.

## Independent example audit

The companion `verify.py` checks cubicity, bridgelessness, the two distinct cut pairs, and the exact matching number of the 12-original example by exhaustive endpoint sets. It is not used in the all-order proof.
