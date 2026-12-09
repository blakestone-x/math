# Rank 34, ordinary order 18: three unmarked links

**Theorem.** Let K be a simple connected bridgeless cubic graph of order 18 and ordinary girth at least six. Let D be any three seed links and subdivide each link in E(K) minus D exactly once, obtaining U. Then U has a 16-edge acyclic matching. No decorated-girth assumption or enumeration is needed. This proves the stated ordinary-order-18 high-girth row (24 marks), not other ordinary orders or unrestricted rank 34.

## Cut hypotheses

The [ordinary girth-six short-shore bound](https://github.com/blakestone-x/math/blob/25632cad9f650d40e07bdbeb8de1480fd63780f8/Line-graph-signature/rank22-final-transfers/README.md#ordinary-girth-at-least-six-a-short-shore-is-impossible) forces any two-edge shore in a bridgeless cubic seed to have order at least fourteen, and any nonsingleton three-edge shore in a 3-edge-connected cubic seed to have order at least thirteen. The smaller shore here has order at most nine. Thus K is 3-edge-connected, and each three-edge cut isolates one ordinary vertex. It is also 3-vertex-connected. If removing at most two vertices left at least two components, the component edge boundaries in K would have total size at most six. Each is at least three, so there must be exactly two components of boundary three each. Each component would be a singleton since its complement contains the removed vertices and the other component (at least two vertices). A singleton cannot have three distinct neighbors within the at most two removed vertices.

Put H=K−D, the spanning graph of marked links. It is connected unless D is the full star of a single ordinary vertex v. In that exceptional case H is a connected graph on the 17 remaining vertices plus the isolated v. Indeed a disconnected H has components with boundaries in K all supported on D, and each boundary has size at least three. At most two components can then occur, both of boundary exactly three. Their joining cut isolates a singleton by the previous paragraph.

## Marked forest construction

Choose two distinct ordinary roots x,y. If a spanning forest T of H has exactly two components, each containing one root, orient T away from its roots. Match each nonroot ordinary vertex to the unit on its parent edge of T. This supplies 16 disjoint matching edges: their ordinary endpoints are distinct and their marked parent edges, hence subdividing units, are distinct. The induced endpoint graph is precisely the graph obtained by subdividing the T edges, removing the two root vertices, and adding every unmarked link both of whose endpoints are nonroots. No other marked link has a selected unit. In particular, if no unmarked link survives, or exactly one survives and it joins the two T components, then the matching is acyclic.

To extend two disjoint rooted trees to T in connected H, keep their existing edges and attach an unused vertex over any H edge from the current union to an unused vertex, repeatedly until all vertices are used. Connectivity supplies such an edge until the union is spanning. This procedure preserves the two distinct components.

## Case 1: D has a vertex cover of order at most two

In connected H choose any two distinct roots containing such a cover. Starting from the individual roots as two trees, extend to T by the preceding procedure. When H is disconnected, choose the isolated vertex v and any other ordinary vertex as roots, and take a spanning tree of the other component. The isolated v alone covers D in that case. No unmarked link survives, so the constructed matching is acyclic.

## Case 2: D is a matching of three edges

This is the only other case: if two edges of D meet, their shared endpoint and either endpoint of the remaining edge cover all three. In the present case H is connected. Name one unmarked edge e=ab and the other two f,g. Form an auxiliary graph by adding distinct terminal vertices p_f and p_g to H and making each adjacent to the two endpoints of its respective unmarked edge. There are two vertex-disjoint paths from the set {a,b} to {p_f,p_g} by the set form of vertex Menger's theorem. Here is the separator check, including terminal deletion.

* Deleting either artificial terminal leaves a path from a or b to the other artificial terminal since H is connected.
* Suppose deleting a single ordinary vertex w destroyed all such paths. Let L be the union of the components of H−w containing the surviving a or b. This set is nonempty and contains no surviving endpoint of f or g (it could otherwise reach the corresponding terminal). Its complement in K−w is nonempty, since four distinct f/g endpoints cannot all have been deleted. The surviving endpoints of e lie in L, and all surviving endpoints of f and g lie outside L. Consequently no edge of D−w crosses L, and no H edge crosses it by definition. This disconnects K−w, a contradiction.

There is also a path before any vertex deletion, so no empty separator exists. Strip the artificial terminal from each of the two disjoint paths. The result is two vertex-disjoint marked paths, with starts a and b and respective ends x in f and y in g (up to exchanging the two paths). Root these paths at x,y and extend them, without merging, to a spanning two-component forest T of H. Then f,g are absent after the roots are omitted, whereas e joins the two distinct T components. The matching from the marked forest construction is acyclic.

Thus every placement of the three unmarked links satisfies the 16-edge target. In fact the same argument works for any simple connected bridgeless cubic seed with only singleton shores on 3-edge cuts and no 2-edge cut, giving an acyclic matching of order two fewer than its ordinary vertex count under exactly three unmarked links.
