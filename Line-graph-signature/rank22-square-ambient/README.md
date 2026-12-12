# Rank 22: squares in all triangle-free 3-edge-connected short seeds

For the marking counts in the [rank-22 reduction](../rank22-reduction/README.md), every simple triangle-free 3-edge-connected cubic seed with a square has a ten-edge acyclic matching in its decorated unit graph. In contrast to the earlier cyclically-four-edge-connected argument, here the square exterior can contain bridges.

Choose a square. A repeated outside neighbor yields a five-vertex 3-edge-cut side in the triangle-free seed, covered by the known five-side port theorem. With distinct ports, the exterior is connected: each component would need three of the four spokes. Old strict-gain square transfers handle any marked interior link or opposite marked spokes; the local weight-eight case is covered by placing one marked spoke unit outside, as in the [earlier square proof](../rank20-o22-complete/square-case.md). The remaining cases are bare, one marked spoke, and two adjacent marked spokes. Keep any such marked spoke units inside the modeled module.

## Pick two temporary links

If the exterior is bridgeless, choose a perfect pairing whose two edges are absent in the decorated exterior. Such a pairing exists: one blocking edge from each of the three different pairings would be a triangle or a 3-star. The exterior is triangle-free and every port has degree at most two in it.

If the connected exterior has a bridge, each side must receive at least two of the four spokes, by 3-edge connectivity of the original seed. Thus each bridge separates the same port partition into two and two: the bridge-block tree is a path, since every leaf needs two ports, and there are only four; all ports lie in the two leaf blocks. Choose a perfect pairing crossing this partition. At most one of the two crossing pairings can contain a present direct exterior link, since the fixed exterior bridge cut has exactly one edge. Thus we can choose both temporary links absent in the decorated exterior. Both bypass every exterior bridge.

Replace the four ordinary square vertices by the chosen pair of paths, with a total of $s$ internal subdivisions when there were $s$ marked spokes. This produces a simple connected bridgeless unit graph: every old bridge in the exterior is bypassed by the new links, and each new path has a bypass in the connected exterior. The vertex count decreases by four and ordinary cycle rank by two, so fictitious rank drops by two. Take a nine-edge matching from the constructive rank-20 theorem.

## Ambient-aware local comparison

A local matching profile records the outside-occupied ports $X$, locally matched ports $Y$, pairwise connectivity of selected ports, and the largest local matching count with that data. To compare profiles, enumerate all 15 possible partitions of the four ports induced by exterior connections; restrict a partition to the actual selected ports in a state. The local forest and the exterior forest glue without cycles precisely when the bipartite component-incidence graph is a forest. Each common selected port gives one incidence, so even parallel incidences are correctly detected as cycles. The checker compares union-find and literal bipartite reachability plus edge counts for this test.

Every realizable replacement state and compatible exterior partition has an original state with the same $X$, a subset of $Y$, and a gain of at least one, while remaining acyclic against that same exterior partition after restricting it to the newly selected ports. The exterior graph may lose ports, which can split its components further; replacing a component by smaller pieces cannot create a cycle in the component-incidence forest. Hence each local gain lifts. All 9,645 compatible comparisons, including all pairings, tested spoke orbits and allocations of $s$ units, pass.

```sh
set -eu
timeout -k 1 15 node verify-ambient.cjs > fresh.txt
cmp ambient-receipts.txt fresh.txt
```

At ordinary orders 28 and 30, the [existing rank-22 reductions](../rank22-reduction/README.md) cover all two-edge cuts and all cases of decorated girth at least five. Together with the square theorem this settles **every triangle-free bridgeless seed** at those two orders, including nontrivial three-edge cuts. Triangle-bearing cases are not claimed by this packet.
