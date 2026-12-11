# Eight distances at eighteen points: low hulls and diameter shape

**Theorem.** An eighteen-point Erdős–Pach counterexample with exactly eight distances must have at least nine strict hull vertices. If it has exactly nine, its diameter graph on those vertices is a nine-cycle. If its diameter graph is a forest, it has at least ten strict hull vertices and has a five-edge matching of pairwise crossing diameters.

This uses the [eight-distance diameter-cover obstruction](../n18-diameter-cover/eight-distances-cover4-994/theorem.md): any vertex cover of the diameter graph of such a counterexample has size at least five. Use also the standard [Hopf–Pannwitz facts](https://www.erdosproblems.com/132): diameter endpoints are strict hull vertices, disjoint diameter segments cross properly, and a planar set of k points has at most k diameter pairs. The latter bound also applies to any subset carrying a diameter edge of the original set.

## Every non-cycle diameter edge attaches as a leaf

First, any simple diameter cycle is odd. For a cycle of even length 2k, delete the two endpoints of any one of its edges. The remaining 2k−2 vertices, in path order along the cycle, alternate strictly across the supporting line of that edge, since each path edge is disjoint from it and crosses it. Therefore there are k−1 cycle vertices on each side. In convex cyclic order of the cycle vertices, the original edge must join opposite vertices, k steps apart. But each vertex has only one such opposite vertex and needs two cycle neighbors, impossible.

Fix an odd diameter cycle C. A diameter segment disjoint from its vertices would cross every edge of C. Its supporting line would therefore give opposite signs at every pair of consecutive vertices of C, impossible around an odd cycle. No such segment exists. There is no additional diameter edge between vertices of C by the diameter count on C itself. Nor can a vertex outside C be joined by diameter edges to two vertices of C: the |C|+1 vertices would then support at least |C|+2 diameter edges. Thus every diameter edge outside C is a leaf edge attached directly to C, and there cannot be another cycle. In the eight-distance candidate, C cannot be a triangle, since the three triangle vertices would cover all diameter edges, contradicting the five-vertex cover bound.

## Excluding eight or fewer hull vertices, and reducing the nine-hull case

If the diameter graph is a forest, color its hull vertices in its two bipartition classes. The smaller class is a vertex cover of size at most floor(h/2), where h is the number of strict hull vertices. The bound of five forces h≥10. Equivalently, by Kőnig's matching theorem the diameter forest has a matching of size at least five; in the range h≤11 it has exactly five. Such a matching consists of five pairwise crossing segments. In the induced convex order of its ten endpoints, every matching edge has four endpoints on each side (one from each other matching edge), and therefore joins opposite vertices of that ten-site order.

Now let h≤9 and suppose there is a cycle. It has length 5, 7, or 9.

* A 5-cycle has at most four leaf vertices outside it. Thus at least one of its five vertices has no leaf attached. The other four cover all cycle and leaf edges, a contradiction.
* A 7-cycle has at most two leaf vertices. Let S be the at most two cycle vertices with leaves. After deleting S, the cycle retains at least five vertices. If S is nonempty the induced graph consists of paths, which together have an independent set of at least three vertices. If S is empty, the cycle itself has an independent triple. The complement of this triple is a four-vertex cover containing S; it covers all leaf edges too, a contradiction.
* A 9-cycle requires h=9, leaving no hull vertex available to be a leaf. All diameter edges therefore lie on the cycle.

Hence an eight-distance counterexample cannot have h≤8. At h=9 the only possible diameter graph is the nine-cycle. The [established higher-hull exclusions through batch 1003](../../notes/Fathom-proof-batch-2026-12-11-1003utc.md) then leave h=9,10,11 for the eight-distance branch, with h=9 equivalent to the nine-cycle sector at that hull size.

## Additional filters at h=10

A 5-cycle can have a cover number of at least five only if every cycle vertex is a leaf parent; at h=10 this forces exactly one distinct leaf at each cycle vertex. For a 7-cycle at h=10, at most three cycle vertices have leaves. If at most two do, the prior independent-triple argument still applies. Otherwise exactly three distinct cycle vertices are leaf parents. To avoid a four-vertex cover, the four remaining cycle vertices must have no independent triple. Their induced path components must therefore all have even order: they form one four-vertex path or two two-vertex paths. These are necessary shapes only; neither is excluded here.
