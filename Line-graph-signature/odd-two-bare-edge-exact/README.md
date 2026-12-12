# Exact acyclic matching at the two-bare-edge odd subdivision boundary

Let \(K\) be a finite simple connected bridgeless cubic graph on \(O\) vertices. Choose two distinct edges \(e,f\), leave these two edges bare, and subdivide each other edge once. Call the resulting graph \(U\). An acyclic matching means that the graph induced on **all** its matched endpoints is a forest.

**Theorem.**
\[
 \alpha_{\rm ac}(U)=
 \begin{cases}
 O-1,& K-\{e,f\}\text{ is connected},\\
 O-2,& K-\{e,f\}\text{ is disconnected}.
 \end{cases}
\]
There is no girth hypothesis and no rank induction. The graph has odd represented rank \(r=2|V(U)|-|E(U)|+1=2O-1\). Thus the theorem improves the [published odd no-gain matching target](../uniform-even-structural-odd-no-gain.md) \((r-3)/2=O-2\) by one exactly when the bare edges do not form a two-edge cut (where that published theorem's rank hypothesis applies). This is an exact constructive matching statement, not a strengthening of the [unrestricted scalar signature theorem](../paone-paone-unrestricted-proof/README.md). The unit graph's actual cyclomatic rank is \(1+O/2\), not its represented rank.

## A rooted tree lifting rule

Let \(T\) be a tree of marked edges on a set of ordinary vertices, and expose one original vertex \(x\in V(T)\). Select all other originals in \(T\), and all units on edges of \(T\). Each component of \(T-x\) has exactly one neighbor of \(x\), designated the root; the unit on its link to \(x\) is now a pendant. Match that pendant to the root, and match every other original to the unit on its edge to its parent. On the subdivided tree this is an acyclic matching of \(|V(T)|-1\) edges using all selected vertices. No marked link outside \(T\) contributes an induced edge, since its unit stays unselected. Any bare edges with endpoints selected must, of course, be included when checking the induced forest.

## Universal upper bound and the cut obstruction

Every matching edge consumes at least one original vertex. A matching of \(O\) edges would therefore use no bare matching edge and would cover all \(O\) originals and \(O\) units. Each selected unit supplies both its incidences to the induced graph, so there would be at least \(2O\) edges on \(2O\) vertices. This is not a forest. Thus the maximum is at most \(O-1\).

Now consider a putative acyclic matching of \(O-1\) edges. It cannot match two bare edges since that would use \(O+1\) original vertices. If it matches one bare edge, all \(O\) originals and \(O-2\) units are selected. Both bare edges are induced, so there are \(2(O-2)+2=2O-2\) edges on \(2O-2\) vertices, again impossible. It must therefore match no bare edge and expose exactly one original \(x\).

If the pair \(\{e,f\}\) is a two-edge cut, choose the shore not containing \(x\). All of its originals are matched to units on internal marked edges of that shore. There are therefore as many selected internal units as original vertices in the shore. Each selected internal unit has both original endpoints selected, so the corresponding induced subdivided graph in that shore contains a cycle. This rules out \(O-1\).

Conversely, deletion of a two-edge cut in a bridgeless connected graph has exactly two connected shores, and both cut edges cross between them: a quotient on at least three shores would need an original bridge, and an internal cut edge would leave the other one an original bridge. Choose a spanning tree of marked edges of each shore. Expose the endpoint of \(e\) in the first shore and the endpoint of \(f\) in the other shore. The rooted tree rule constructs a total of \(O-2\) matches, and each bare edge has an exposed endpoint, so their union remains acyclic.

## Constructing the noncut witness

If the two bare edges share an endpoint \(x\), expose \(x\) and apply the rooted rule to a spanning tree of \(K-\{e,f\}\). The bare edges are not induced and this gives \(O-1\) matches.

Suppose instead that \(e,f\) are disjoint and their removal leaves a connected graph \(H\). A bridgeless cubic graph has no cut vertex: each component after deleting a hypothetical cut vertex would require at least two incident edges by bridgelessness, contradicting degree three. Thus \(K\) is 2-vertex-connected. There is a simple cycle containing both \(e,f\): subdivide these two edges, preserving 2-vertex-connectivity, and use the standard common-cycle characterization of 2-vertex-connected graphs for the two new vertices. Subdivision preserves this property since deletion of an old vertex leaves the old graph connected, with every surviving subdivider adjacent to a remaining endpoint, and deletion of a new vertex corresponds to deletion of a nonbridge.

Removing the two edges from the cycle gives two vertex-disjoint paths in \(H\), each with one endpoint of \(e\) and one of \(f\). Join their vertex sets by a path in \(H\) with interior avoiding both (choose a shortest connecting path), and extend this tree to a spanning tree \(T\) of \(H\). In \(T\) the unique paths \(P_e,P_f\) between the endpoints of the bare edges share the connecting path, so their intersection is a path with at least one edge. Expose an endpoint \(x\) of this common path and use the rooted tree rule on \(T\), giving \(O-1\) edges before checking the induced bare edges.

* If \(x\) is an endpoint of a bare edge, it is an endpoint of exactly one. The other bare path passes through \(x\), and \(x\) has tree degree two: it has at least that from the other path and at most that because one incident edge is bare. The surviving bare edge joins the two tree components of \(T-x\).
* Otherwise the two paths pass through \(x\), share one incident tree edge, and use different other incident edges (maximality of their common path). Thus \(T-x\) has three components. Each bare edge joins two of them across the branches used by its tree path, and the two unordered pairs of components differ. Adding those two joins forms a tree on the three components.

In both cases the bare edges create no cycle in the lifted forest, proving the exact noncut value.

## Comparison cases and bounded audit

The exact matching count also holds if the original graph is finite, simple, connected, bridgeless and subcubic with at least three vertices, writing \(O\) for the number of original vertices. The proof uses only the absence of a cut vertex, here again forced by the degree cap and bridgelessness, and degree at most three. The formula \(r=2O-1\) above is specifically for cubic originals.

With zero or one bare edge the maximum is also \(O-1\). The same generic upper bound applies. For zero bare edges, choose any root original of a spanning tree; for one bare edge, choose a root at its endpoint and a spanning tree after deleting it (it is not a bridge). The rooted rule then has no bare edge left to check.

The independent bounded verifier [verify.py](verify.py) enumerates simple bridgeless cubic cores at orders 4, 6 and 8 up to isomorphism, and checks all zero-, one- and two-bare markings by exact exhaustive endpoint subsets, induced forest checking and forced leaf matching. Its 509 markings include both cut and noncut pairs. This audit is not used in the all-order proof.
