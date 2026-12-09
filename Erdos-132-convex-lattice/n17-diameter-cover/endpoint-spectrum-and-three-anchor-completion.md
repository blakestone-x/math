# At most one distance is hidden from the diameter endpoints

**Theorem.** In the 17-point residual of the first Erdős–Pach question, let \(E\) be the set of vertices incident to a diameter. Then \(7\le |E|\le15\), and the endpoint set \(E\) already determines seven or eight distances. For any fixed endpoint geometry, a single arbitrary triple of its endpoints suffices to generate a finite superset of the completion points, without knowing the possibly missing eighth distance.

## All endpoint orders

The [diameter-cover obstruction](README.md) gives exactly eight distances, with diameter vertex-cover number at least four. The [endpoint upper bound](diameter-forest-staircase/README.md) gives \(|E|\le15\) by the convex endpoint spectrum and the eight-cocircular exclusion. A diameter forest has a matching of size at least four by Kőnig's theorem, so has at least eight endpoints. When the diameter graph has a cycle, the [odd-trunk structure](diameter-cyclic-eight-nine-endpoint-spectrum/README.md) says that the graph on nonisolated vertices consists of a single odd trunk and its attached leaves. A triangle and all leaves attached to it have a cover of size three. A pentagon with at most two leaves also has a cover of size at most three: put the leaf hosts into the cover. One host leaves a four-vertex path; two distinct hosts leave three vertices spanning at most a path of length two or a single edge. With no leaves the pentagon itself has cover number three. Hence \(|E|\ge7\), and if \(|E|=7\) then the diameter graph on \(E\) is just the bare seven-cycle.

* **Seven endpoints.** The bare seven-cycle is covered by the [six-distance endpoint exclusion](diameter-c7-four-turns-six-endpoint-spectrum/README.md).
* **Eight or nine endpoints.** The [eight-endpoint forest](diameter-forest-eight-endpoint-spectrum/README.md), [nine-endpoint forest](diameter-forest-seven-endpoint-spectrum/README.md), and [cyclic eight/nine-endpoint](diameter-cyclic-eight-nine-endpoint-spectrum/README.md) proofs exhaust the possibilities.
* **At least ten endpoints.** Every diameter endpoint is a strictly exposed vertex, so any ten of them are strictly convex. The [convex-ten obstruction](diameter-forest-seven-endpoint-spectrum/README.md) forces at least seven distances on these ten.

## Two further necessary constraints

The same [convex-spectrum argument](diameter-forest-staircase/README.md) giving the endpoint upper bound applies to all hull vertices, so the entire set has at most fifteen hull vertices. Also, if \(s=|E|\ge10\), the union of any two endpoint distance-color graphs has vertex-cover number at least \(s-9\): otherwise deleting a cover would leave at least ten strictly convex vertices using at most six distances. If \(E\) has exactly seven distances, the same lower bound applies to each single color graph, since removing one color would already leave at most six distances.

## Completion from three anchors

Suppose first that \(E\) shows exactly seven total distances: there are six known nonunit squared levels and at most one hidden level. A point \(P\notin E\) has no diameter incidence. Fix three distinct anchors in \(E\); they are noncollinear by strict exposure. If two or more of the three radii of \(P\) are known, choose two known ones and intersect their two circles. If exactly one is known, the other two radii are both the unique hidden level, so \(P\) is on the perpendicular bisector of their anchors and on the known-radius circle. If none is known, all radii agree, so \(P\) is the circumcenter of the three anchors. The raw finite pool has at most \(2\binom32 6^2+2\cdot3\cdot6+1=253\) points, with no value assigned to the hidden radius. If all eight distances are already known, two fixed anchors suffice: their seven possible nonunit radii give at most \(2\cdot7^2=98\) candidates.

These are necessary finite completion pools for fixed endpoints, not a classification of the continuous endpoint geometries or a solution of the full problem.
