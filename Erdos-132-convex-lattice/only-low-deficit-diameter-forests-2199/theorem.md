# Erdős–Pach #132 reduces to low-deficit diameter forests

Let $S$ be a set of $n\ge5$ distinct points in the Euclidean plane. Call a realized distance **rare** when it occurs on at most $n$ unordered pairs. The diameter graph has an edge at each diametral pair; it includes all sites as vertices, with isolates allowed.

**Theorem.** If the diameter graph has a cycle, then $S$ determines two distinct rare distances. More generally, if $S$ has fewer than two rare distances, its diameter graph is a forest, there are at least three realized distances, and the three largest distinct distances $D>b>c$ satisfy
$$ D^2-b^2 > b^2-c^2. $$
This reduces the conjecture to low-deficit diameter forests. The remaining class is not proved here.

## 1. The topology reduction

Each diameter endpoint is strictly exposed by the tangent to the enclosing diameter-radius disk centered at a mate. Disjoint diameter segments having four distinct endpoints must cross in their relative interiors. Indeed those four points are in strict convex position. If the two diameter segments were opposite sides of their quadrilateral, the sum of the two diagonals would strictly exceed the sum of those sides, by applying the strict triangle inequalities at the intersection of the diagonals. But no diagonal exceeds the diameter. Edges sharing an endpoint have distinct rays: a point at the fixed diameter on a ray is unique.

Thus the graph on nonisolated vertices, drawn with the actual straight segments, is a straight-line thrackle. Woodall's classification of straight-line thrackles (see the statement of its consequence in the proof of Theorem 10 of [Cambie et al., arXiv:2603.07088v1](https://arxiv.org/html/2603.07088v1)) gives a union of caterpillars, or a single odd cycle with every extra nonisolated vertex attached by a leaf edge to the cycle. The connectedness step in the product-maximizer problem of Cambie et al. is not used here. Restoring isolates adds no edge. In the cyclic case, the number of diameter edges is exactly the number of nonisolated vertices and is therefore at most $n$.

## 2. Every cyclic diameter graph gives a second rare length

* **No leaf edges:** [2173](../all-simple-odd-diameter-cycles-2173/theorem.md), all simple odd cycles with arbitrary isolates.
* **A triangle with leaves:** [1985](../equilateral-diameter-triangle-classification-1985/theorem.md), all sets containing an equilateral diameter triangle.
* **A five-cycle with leaves:** [2190](../pentagonal-diameter-cores-with-pendants-2190/theorem.md), regular and nonregular cores. Whenever the second rank occurs more than $n$ times, the second and third ranks together occur on at most $2n+1$ pairs. Thus the third rank occurs at most $n$ times.
* **A seven- or nine-cycle with leaves:** [2187](../seven-nine-diameter-cycles-with-pendants-2187/theorem.md), rarity at the second or third rank.
* **An eleven-cycle with leaves:** [2184](../eleven-diameter-cycle-with-pendants-2184/theorem.md). If both the second and third ranks occur more than $n$ times, the minimum rank is rare.
* **Any longer odd cycle with leaves:** [2176](../large-odd-diameter-cycles-with-pendants-2176/theorem.md), with the same alternative of second, third or minimum rank.

Cycle size counts only the vertices on the cycle, not leaves or the convex hull. For the ranks used here, any case with leaves and cycle size at least five has at least six points and therefore three distinct realized distances: the largest planar two-distance set has five points by [Erdős–Fishburn, Theorem 1](https://doi.org/10.1016/0012-365X(95)00153-N), and a planar one-distance set has at most three points. The minimum, if invoked, is a realized positive length distinct from the diameter; the second/third tests never require that it lie at a predetermined rank. This proves the cyclic assertion.

## 3. What remains

A counterexample is therefore a forest. For $n\ge6$ it has three distinct distances by the same Erdős–Fishburn bound. At $n=5$ the only two-distance set is the regular pentagon up to similarity, whose diameter graph is itself a cycle, so every forest again has at least three distinct distances. Normalize by $b$ in the three largest ranks. Then $p=(D/b)^2-1$ and $\delta=1-(c/b)^2$. The independent high-deficit-forest synthesis [2160](../all-high-deficit-diameter-forests-2160/theorem.md) rules out $\delta\ge p$, including equality, for all forests and all compatible isolates. Thus $D^2-b^2>b^2-c^2$ is necessary for a counterexample.

This is a synthesis of the cited topology and geometric proofs. It does not resolve the unrestricted conjecture or all cases at a specified open order such as $n=19$. No claim of external peer review, Lean verification or priority is made.
