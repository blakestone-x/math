# Rank 18: clean hexagons with at least four internally marked links

**Local theorem.** In a simple connected bridgeless rank-18 unit graph from the usual cubic marking model, suppose an induced six-cycle has six distinct exterior neighbors and a connected exterior. If four, five or all six of the cycle's own links are marked, the unit graph has an eight-edge matching whose endpoints induce a forest. Boundary spokes may be marked arbitrarily. This is a portable clean-hexagon transfer, not a census.

Label the cycle edges \(i=0,\ldots,5\) in cyclic order. Internal masks of weights four, five and six have exactly the following dihedral representatives, where a mark is the corresponding bit.

| Representative | Internal weight | Orbit size | Replacement units |
| ---: | ---: | ---: | ---: |
| 15 | 4 | 6 | 3 |
| 23 | 4 | 6 | 3 |
| 27 | 4 | 3 | 3 |
| 31 | 5 | 6 | 4 |
| 63 | 6 | 1 | 5 |

The checker explicitly computes the orbits and verifies that the listed sets are disjoint and cover all 15, 6, and 1 labeled masks of the respective weights. Model all marks on the six-cycle and none on its boundary spokes. If a spoke is marked, move that subdivision vertex to the exterior and use it as the current local port; its other half remains an exterior pendant link at its distinct original neighbor. This leaves a connected exterior and distinct ports.

For each listed mask the checker verifies a fixed connected six-leaf cubic tree, with one of the following unit placements. The unsubdivided tree has interior edges \(67,78,89\) and port edges \(60,61,75,84,92,93\), in that exact order. The nine entries count new units on these edges:

| Mask | Units along fixed tree edge order |
| ---: | --- |
| 15 | 0,0,1,0,0,0,0,0,2 |
| 23 | 0,1,0,0,0,0,0,0,2 |
| 27 | 0,1,1,0,0,0,0,1,0 |
| 31 | 0,1,1,0,0,0,0,0,2 |
| 63 | 1,1,1,0,0,0,0,0,2 |

An original cycle with \(s\) internal marks has \(6+s\) interior vertices and usual cycle rank one. The connected replacement has four cubic interior vertices and \(s-1\) units and is a tree. The host vertex count drops by three and the usual cycle rank by one, so the fictitious rank drops by two. The replacement is simple, connected and bridgeless: fresh tree interiors and distinct ports give simplicity, and every tree cut can be bypassed through the connected exterior between its boundary leaves. An exterior bypass formerly through the module can use the tree instead. The rank-16 unit result therefore supplies a seven-edge acyclic matching.

For every externally matched port mask, and every local state of the replacement tree, the old cycle with its units admits at least one more local matching edge, consuming only a subset of the locally matched ports and creating no new connection of selected ports. The checker verifies this for every state, not only maximal-cardinality witnesses without boundary restrictions. The incidence forest of exterior and local forest components stays acyclic when incidences are removed or components split, so the restored matching is acyclic and has at least eight edges.

There are five fixed orbit-anchor checks with no graph or pattern search. A separate endpoint-subset enumeration verifies perfect-matchability of the selected endpoints and recomputes the full induced forest including externally matched ports by union-find. All five pass and cover 22 labeled masks. This result is separate from the earlier at-most-three-mark hexagon rules.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_pure_hex_ge4.cpp -o verify_pure_hex_ge4
./verify_pure_hex_ge4
```
