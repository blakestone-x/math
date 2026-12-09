# Eight diameter endpoints in a forest must already determine seven distances

**Theorem.** Let \(X\) be a hypothetical 17-point counterexample to the first question in [Erdős–Pach #132](https://www.erdosproblems.com/132). Suppose its diameter graph is a forest and has exactly eight nonisolated vertices \(E\). Then \(E\) determines seven or eight distances. This result includes all edge counts \(m=4,5,6,7\) at order eight, not just the four-disjoint-diameter case. No maximum-degree assumption is needed. The seven- and eight-distance endpoint geometries remain open.

The proof filters the complete eight-point classification of [Amit–Claude v3, Proposition 24](https://hexagonmath.org/2610.00534v3), with [pinned source and data](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances). It then checks every noncocircular survivor by exact extension arithmetic. The independent [eight-cocircular obstruction](../eight-circle-reductions.md) rejects the cocircular geometries. The theorem is not a classification of all eight-point sets with a diameter forest and six distances: five exact embedding occurrences below are noncocircular, but none grows to the required 17 points at eight distances.

## 1. Exact endpoint filter

The [diameter-cover bound](../README.md) gives a vertex cover number of at least four, and a forest is bipartite. Consequently the diameter graph on \(E\) has a perfect matching, regardless of whether it has additional diameter edges. Also \(X\) has exactly eight distances. Any point of \(X\setminus E\) is an isolate and has no unit distance to any other point when diameter is normalized to 1.

Assume \(E\) has at most six distances. The complete list `certificates/L8.json` of Amit–Claude gives 1,565 possible eight-point distance patterns; an edge color is a class of equal squared lengths, not yet ordered by size. To be the diameter color under our hypotheses, a color class must be acyclic and contain a perfect matching of the eight vertices. The verifier tests acyclicity by union–find and existence of a matching by matching the least remaining vertex recursively. It imposes no additional degree condition. The test leaves 306 possible patterns and 439 eligible pattern-color pairs. Of these patterns four are flexible.

For the zero-dimensional patterns, the verifier reads the exact records in `fourteen/solutions8.json` and checks every genuine real embedding of each retained pattern. These are the source's audited classification records; this packet does not re-enumerate its linear-algebra certificates or Gröbner basis computations. The upstream helper places points from their Gram data, comparing every prescribed distance, and certifies the real embeddings and signs by rational root isolation. An eligible color survives only if its squared length is strictly larger than all other colors.

The (unnormalized) squared diameter is kept in the field of the record. Test cocircularity by calculating the circumcenter of the first three points and comparing all eight squared distances to it. These anchors are noncollinear: any diameter endpoint has a direction of unique support maximum by the equality case of Cauchy–Schwarz, hence all eight are strict hull vertices. This yields:

| Total endpoint distances | Rigid embedding occurrences with maximal eligible color | Cocircular | Noncocircular |
|---:|---:|---:|---:|
|4|5|5|0|
|5|6|6|0|
|6|19|14|5|

An occurrence is indexed by source pattern, solution record and real embedding root; this is not a claim about the number of distinct similarity classes.

## 2. Four flexible patterns

Use the source's zero-based pattern indices and squared lengths \(x_i\), with \(x_0=1\) in these bases. All \(x_i\) are positive and pairwise distinct in a genuine realization. The verifier checks both the eligible color list and that the displayed polynomial relations occur in the corresponding pinned bases.

* **597:** only colors 2 and 3 are eligible. Since \(x_2+x_3=(x_5+1)/2\le\max(x_5,1)\), neither positive summand is largest.
* **1081:** only color 1 is eligible. It equals \((x_3+x_4)/2\), so cannot be strictly largest.
* **1156:** only color 3 is eligible. If \(x_3>x_4\), then \(x_1=2x_3-x_4>x_3\).
* **1562:** eligible colors are \(0,1,2,3,4\). Here \(x_4=2x_5\), \(x_1=x_4-1\), \(x_2+x_3=x_4\), and \((x_3-x_5)^2=2x_5-1\). Hence \(x_4\ge x_0\), and \(x_1,x_2,x_3<x_4\). Only color 4 can be largest. Its edges are \((0,5),(1,2),(3,4),(6,7)\). Interchanging endpoints of all four pairs preserves the entire colored distance matrix, which the verifier checks on all 28 unordered pairs.

A distance-preserving permutation on a noncollinear finite set extends uniquely to a plane isometry: three noncollinear points determine it and determine each remaining image by distances. In pattern 1562 the isometry is a nonidentity involution. It cannot be a reflection, which would make all four diameter pairs parallel. In a prescribed unoriented direction a diameter fixes the unique minimum and maximum support points, so distinct diameters cannot be parallel. The isometry is therefore a half-turn. In a centrally symmetric set of diameter \(D\), the maximal radius about its center is \(D/2\): the triangle inequality bounds each pair distance by twice the maximal radius, and the antipodes of a point of maximal radius attain the bound. Equality forces both diameter endpoints on that circle. All eight points are diameter endpoints, so the remaining flexible case is cocircular, and the eight-cocircular obstruction excludes it.

## 3. Exact extension of the five remaining endpoint geometries

The five noncocircular endpoint occurrences have exactly six squared lengths. Write \(D\) for the squared diameter and \(\Lambda\) for their five other squared lengths. The new points must be nine isolates, using no squared length \(D\) or greater, and can use at most two new labels in addition to the known six.

For each new point \(P\), consider the eight squared distances to \(E\). If three of them are equal, then \(P\) is the circumcenter of their noncollinear anchors. Otherwise at most four incidences can use the two new labels, so at least four radii belong to \(\Lambda\). Pick a triple of those four anchors. Any assignment of three known squared radii fixes at most one point: subtract two of the three circle equations from the third to obtain a nonsingular linear system. Check the first circle equation after using the two differences. In practice a subcollection of triples covers all 4-subsets, a finite property explicitly verified. Both constructions stay in the field of the exact endpoint geometry, even when the two new radii are not known in advance. No missing square-root branches can arise. Discard every point with an anchor distance zero or at least \(D\), and those using more than two new lengths to the anchors.

For any two candidate points compute their exact mutual squared distance. Retain the edge only for a length strictly between 0 and \(D\) and if the new labels of both points to all anchors, together with their mutual label if novel, number at most two. Finally enumerate compatible subsets, preserving a single union of novel labels throughout. Extending a state by a point checks all its edges to the old state and adds all corresponding novel labels. This permits exactly the sets of candidate points with pairwise distances smaller than \(D\) and at most two new labels including incidences to \(E\). The largest set in each case is far smaller than nine:

| Pattern / record / embedding / color | Isolated candidates | Individually compatible edges | Maximum jointly compatible set |
|:---|---:|---:|---:|
|443 / 0 / 2 / 2|3|1|2|
|744 / 0 / 0 / 4|1|0|1|
|1300 / 0 / 1 / 5|7|3|3|
|1367 / 0 / 1 / 4|1|0|1|
|1549 / 0 / 1 / 5|7|5|3|

The check does not need to use the additional restriction that all seven non-diameter labels must occur at least 18 times. The isolate count alone suffices.

## Replay

Run `python verify.py /path/to/planar-distance-sets/seven-distances`. The verifier checks Git blob IDs of all three input files, including the exact field arithmetic helper `fewdist.py`, before using them. It uses Python and SymPy, not a floating-point sweep. The companion receipt gives the complete rigid and flexible filtering trace. This supersedes the narrower four-disjoint-diameter check.
