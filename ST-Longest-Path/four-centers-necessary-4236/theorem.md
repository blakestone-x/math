# Three outside centers do not suffice for an old-vertex-retaining ST splice

Construct a graph from the 21-vertex path whose old vertices, written in path order, have unique outside-neighbor labels
\[
012340513204531024350.
\]
There are six independent outside centers, one per label, and no further edges. Their degrees in label order are \(5,3,3,4,3,3\), so this is an instance of the [revised ST hypothesis](https://arxiv.org/abs/2612.21926). It has a longer endpoint-to-endpoint path retaining all old vertices, but any such path uses at least four centers.

To check necessity exactly, add an auxiliary seam between the endpoints. A qualifying path using \(k\) centers becomes a cycle containing the seam. Its edges include exactly \(2k\) spokes and therefore omit exactly \(k\) of the original path edges. Cutting those \(k\) edges of the rim gives \(k\) segments, allowing singletons; each cut supplies a left and right endpoint labeled by its only possible outside neighbor. Every label used must occur exactly twice among the \(2k\) cut ends, since each used center is traversed once, with degree two. Join those two occurrences via the center. It yields a single cycle precisely when the segment graph with those joins is connected. Each segment has degree two when loops are counted twice; a singleton with both ends labeled the same is a loop and cannot pass connectivity for \(k>1\). For \(k=1\) the two ends of the sole rim segment are distinct vertices. Thus this is an exact test in the constructed graph.

Enumerate all subsets of the 20 cut positions of sizes one through four. The [short exact checker](check.mjs) gives respectively \(0,0,0,44\) successful subsets. One successful choice consists of zero-based cuts \(0,2,7,15\), whose transitions in path order are \(01,23,13,02\). In that cyclic order the center joins connect segment indices \(3\) to \(2\) by center 0, \(0\) to \(1\) by center 1, \(0\) to \(3\) by center 2, and \(1\) to \(2\) by center 3, giving a single cycle. Deleting the seam gives the asserted path.

This is a barrier to universally bounding the splice by three, complementing the [five-center cover result](../bidirectional-triangle-4234/theorem.md). It is **not** a counterexample to revised ST. Independently replayed with a separate segment-component enumeration.
