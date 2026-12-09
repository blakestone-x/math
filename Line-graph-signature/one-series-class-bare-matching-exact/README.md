# Exact near-total subdivision matching when all bare edges lie in one cut class

**Theorem.** Let \(K\) be a finite simple connected bridgeless cubic graph on \(O\) vertices. Choose a set \(B\) of \(s\ge2\) links such that any two distinct members of \(B\) form a two-edge cut. Leave the links of \(B\) bare and subdivide every other link once, to obtain \(U\). Then the maximum acyclic matching in \(U\) has size
\[
 \alpha_{\mathrm{ac}}(U)=O-\lfloor s/2\rfloor-1 .
\]
This is an exact constructive obstruction with no order, girth, or induction hypothesis. Since the represented rank is \(r=2O+1-s\), the formula equals \(r/2-1\) for even \(r\) and \((r-3)/2\) for odd \(r\). Thus the published uniform even bound and odd no-gain target cannot be raised on this class. The result is about the matching number of a subdivision representative, not a new scalar signature bound. For two bare links not forming a cut, see the [complementary exact theorem](../odd-two-bare-edge-exact/README.md).

## The component cycle

Contract the connected components of \(K-B\) into a connected multigraph \(J\), retaining the \(s\) bare edges. No bare edge becomes a loop: otherwise deletion of it and any other bare edge would separate components only by the other edge, an original bridge. No edge of \(J\) is a bridge, since a path between the original endpoints avoiding that edge in \(K\) projects to a walk avoiding it. For any \(e\in B\), the graph \(J-e\) is connected and every other edge in it is a bridge, by the pairwise two-cut condition. So \(J-e\) is a tree. Hence \(J\) is connected and unicyclic, and since it is bridgeless it is exactly a cycle on \(s\) vertices (a digon if \(s=2\)). In particular \(K-B\) consists of \(s\) nonempty connected marked components.

## Upper bound

Take an acyclic matching in \(U\), and write \(b\) for the number of bare edges used by the matching and \(x\) for the number of exposed original vertices. Its size is \(O-x-b\), since each other matching edge covers one original and each matched bare edge covers two. Let \(h\) be the number of marked components incident to at least one matched bare edge. A marked component not touched by a matched bare edge must contain an exposed original. Otherwise all \(n_i\) originals there are matched to \(n_i\) distinct internal marked units. With all original vertices selected, suppressing those units would give \(n_i\) edges on \(n_i\) vertices inside that component, a cycle. Thus \(x\ge s-h\). Since \(h\le \min(s,2b)\),
\[
 x+b\ge s-h+b\ge s-\min(b,s-b)\ge\lceil s/2\rceil.
\]

When \(s\) is odd, this proves the stated upper bound. If \(s\) is even and equality \(x+b=s/2\) held, all inequalities force \(x=0,b=s/2,h=s\), so exactly one bare match is incident to each marked component. Every component then has all originals selected and \(n_i-1\) selected internal marked units, a spanning tree since the witness is assumed acyclic. With all originals selected, all bare edges are induced; they connect those spanning trees around the cycle \(J\), creating a cycle in the witness. Thus for even \(s\) the loss is at least \(s/2+1\).

## Constructing the sharp matching

If \(s\) is odd, take a maximum matching of bare edges on the component cycle, with \((s-1)/2\) edges and one untouched component. If \(s\) is even, take a perfect matching of bare edges on the cycle and remove one edge, leaving \(s/2-1\) matched bare edges and two untouched components. In either case use the chosen bare edges as matching edges in \(U\); this is possible because the chosen edges touch different marked components, except at the intended two ends of each matched edge.

In a touched component choose a marked spanning tree, root it at the original endpoint of its matched bare edge, and match each nonroot original to the subdivision unit on its parent edge. Select all originals and all those tree units. In an untouched component select a marked spanning tree and expose one original port. Removing this original splits the tree into components, each with one retained pendant unit toward the exposed original. Match each such unit to its neighboring original and orient all remaining tree pairs toward that root. This covers every other original, with a forest inside the component.

For odd \(s\), choose the exposed port in the untouched component to be an endpoint of an incident bare edge. For even \(s\), choose the two exposed ports as the endpoints of the deleted bare matching edge. In both cases at least one bare link of the component cycle now has an exposed endpoint and is not induced. Since every selected component subgraph is a forest and the surviving bare links are a proper subgraph of \(J\), they cannot create a cycle. Every component contributes exactly \(n_i-1\) internal marked matches, whether it is touched or untouched. Thus the total is \(O-s+b\), with \(b=(s-1)/2\) for odd \(s\) and \(b=s/2-1\) for even \(s\). These give exactly the claimed formula.

The class is nonempty for every \(s\ge2\): start with \(s\) disjoint copies of \(K_4\) with one edge removed, and join their two degree-two ports cyclically by the bare edges. The resulting graph is simple, cubic and bridgeless, and any two bare links disconnect its component cycle.
