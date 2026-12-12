# Rank 18: a portable six-port transfer for induced hexagons

**Local theorem.** Let a connected simple bridgeless subcubic unit graph of fictitious rank 18 contain a hexagon of six ordinary vertices, with no chord in its cubic seed. The exterior neighbors of the six spokes must be distinct, and the exterior must be connected. Each marked link below has one subdivision. For any of the 171 local mark masks certified in the replay, the unit graph has an eight-edge matching whose endpoints induce a forest. The cycle-link pattern must be exact. The spoke pattern need only be a subset of the actual marked spokes, as explained below. The theorem is local and does not close all ordinary-order-22 girth-five seeds.

## Mark labels and proved patterns

List the cycle vertices \(v_0,\ldots,v_5\) cyclically. Bit \(i\) represents the cycle link \(v_i v_{i+1}\) (indices modulo six). Bit \(6+i\) represents the spoke at \(v_i\). Keep every marked interior cycle link inside the module. A spoke that is marked but not represented in the pattern is allowed: move its subdivision unit into the exterior and use that unit as the local boundary vertex, instead of its ordinary neighbor. This does not change or remove an original graph edge and makes the local spoke unmarked. Boundary vertices remain distinct and the exterior stays connected, since each such unit attaches to the connected exterior across its original spoke. A modeled marked spoke instead keeps its unit in the interior. These conventions mean the actual cycle mask must match exactly, while any subset of its marked spokes may be modeled.

The following are integer mask representatives for the accepted dihedral orbits; each row includes all their rotations and reflections, with the action on both kinds of links:

| Cycle marks | Modeled spoke marks | Accepted orbit representatives | Labeled masks |
| ---: | ---: | --- | ---: |
| 2 | 0 | 3, 9 | 9 |
| 1 | 1 | 65 | 12 |
| 3 | 0 | 7, 11 | 18 |
| 2 | 1 | 67, 69, 70, 73, 76, 81, 82, 97 | 78 |
| 1 | 2 | 193, 194, 321, 324, 577 | 54 |

No claim is made about masks not listed, including the bare hexagon or arbitrary higher-weight arrangements. The bounded search includes all 299 local masks with at most three modeled marks, in 36 dihedral orbits, with replacement trees carrying at most two units. Every positive case uses rank drop two. For a weight-three case the unsuccessful search does not test all possible rank-drop-one trees.

## Tree replacement and local matching dominance

The interior cycle and its \(s\) modeled units have usual cycle rank one. A cubic tree with six labeled boundary leaves has four non-leaf cubic vertices; put a total of \(q=s-1\) degree-two units on its nine links. For each accepted local pattern the verifier supplies one such tree. Replacing the cycle module by this tree reduces the host vertex count by \(6+s-(4+q)=3\) and the usual cycle rank by one, reducing fictitious rank \(c=|V|-\beta+2\) by exactly two. Cycle rank drops by one because the connected fixed exterior is glued along the same six boundary vertices before and after replacement. The new host stays connected and simple. Any edge in the new tree is bypassed through the exterior: on either side of a cut edge in the tree there is a boundary leaf, and the exterior connects the leaves. An old exterior edge had a bypass in the original graph, and each excursion of such a bypass through the original module can be rerouted through the tree. Thus the new host is still bridgeless and subcubic.

The [rank-16 unit theorem](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-sixteen-exact-max.md) gives a seven-edge acyclic matching in that new host. To transfer it, fix the exterior matching and let \(X\) be the set of boundary vertices matched by that exterior matching. For a candidate local matching, retain (i) the set \(Y\) of boundary vertices matched locally, disjoint from \(X\); (ii) the relation \(R\) of pairs of vertices of \(X\cup Y\) lying in a common component of the locally induced forest; and (iii) the local matching cardinality. Local forestness includes all external endpoints \(X\) and all local endpoints. For each fixed \(X\), the restored module is allowed to use a subset of \(Y\) and a subrelation of \(R\), with \(X\) kept fixed.

These subset conditions preserve global acyclicity. Before restoration the incidence multigraph of exterior and local forest components has one edge for each selected shared boundary vertex. It is a forest: a cycle in it joins successive boundary vertices by paths in the corresponding component trees and gives a cycle in the glued graph. Parallel incidences are the length-two case. Restoring a local matching as above can only delete incidences or split component vertices. The exterior matching itself is unchanged; any deleted boundary vertex was matched locally, so it can split an exterior component without removing an exterior matching edge. Splitting vertices or deleting edges in an incidence forest cannot create a cycle. Thus the restored global matching remains acyclic. For each replacement state, the check requires a permitted restored state with at least one extra local edge relative to the maximum local cardinality of the replacement state. Therefore the seven-edge rank-16 matching lifts to at least eight edges.

## Exact checks

The four interior tree vertices form either a path or a three-leaf star. Assigning the six labeled leaves gives 90 path types and 15 star types. The generator checks these counts using end-pair swaps, path reversal, and unordered star pairs. For \(q=0,1,2\), distribute \(q\) indistinguishable degree-two units among nine links, including repeated units on a link. This gives 105, 945, and 4,725 trial replacements.

The primary profile evaluator enumerates all matchings by leaving the least free vertex unmatched or matching it to each free neighbor. For a fixed endpoint set, the endpoint-induced graph and matching cardinality are fixed. Test its forestness once. Adding any externally matched port that is not a local endpoint only appends a pendant vertex or an isolated vertex, so does not create cycles. The component flood-fill therefore gives the exact profile for every choice of \(X\). In the dominance test, compare only equal external rows \(X\) and subsets of the locally consumed bits and connected-pair bits. The first replacement satisfying every state is reported. Each of the 18 accepted representative witnesses also passes an independent algorithm iterating endpoint subsets, testing existence of a perfect matching on those endpoints by memoized recursion, then testing the full extended induced graph by union-find separately for each external port choice. The default exact counters and the accepted orbit representatives are asserted.

## Effect on the fixed 512-seed census prefix

This application is a measurement on the previously staged fixed prefix only, not a whole girth-five result. The 454 girth-five seeds left after cut reductions contribute 4,276,893 marks after the [earlier pentagon rules](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md). Every six-cycle in a girth-five seed is induced, and the impact check uses only ones whose six exterior neighbors are distinct. The exterior of any such cycle in these cut-surviving seeds is connected: if disconnected, each component would need at least three boundary links, so the six links could support only two components with exactly three each. With 16 exterior vertices, one component would have size greater than one, giving a forbidden nontrivial three-edge cut.

Exhaustively enumerate the surviving six-mark masks by conflict recursion; independently count them per seed by the earlier branch-and-binomial method. The pure-cycle variants remove 3,169,928 masks; the additional mixed-spoke variants remove 341,683. This leaves 765,282, a reduction of approximately 82.1%. The rules do not entirely filter any eligible seed in this prefix. The 30 seeds having no usable six-cycle account for 60,310 of the remaining masks. Nothing in this prefix is extrapolated to all order-22 seeds.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_hex_six_ports.cpp -o verify_hex_six_ports
./verify_hex_six_ports > hexagon-local-rules.txt
g++ -O3 -std=c++20 -Wall -Wextra -pedantic apply_hex_six_port_prefix.cpp -o apply_hex_six_port_prefix
./apply_hex_six_port_prefix hexagon-local-rules.txt
```

The local checker reports 299 patterns, 36 orbits, 18 independent positive audits, and 171 labeled accepted rank-drop-two rules. The application reports exact totals, fits the earlier 512-seed cap, and performs no acyclic matching search at order 22.
