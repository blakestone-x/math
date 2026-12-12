# Matching contraction with short cycles, including parallel edges

The [high-girth argument](rank20-matching-contraction-girth.md) uses a maximum matching of $h$ edges exposing $t$ ordinary vertices. Its quotient $Q$, after deleting unmatched vertices and contracting matched pairs, has maximum degree at most four, counting multiplicities. The initial forest budget $|V(Q)|-|E(Q)|/4$ is $(19+h+t)/4$. We can retain parallel edges as two-edge cycles: any induced forest in the quotient still expands to an acyclic matching in the original unit graph $U$.

## Weighted losses

Remove current degree-four quotient vertices until the remaining induced multigraph $T$ is subcubic. This keeps the budget invariant. Remove each parallel pair in $T$ as follows:
- If its two vertices have two parallel links and $s$ exterior links in total, delete both and reserve one of the vertices for the final forest. It has at most one edge outside the pair, so returning it preserves acyclicity. This costs $(2-s)/4$ relative to the budget, where $0\le s\le2$.
- If the pair has three parallel links, it is an isolated component. Retaining one vertex costs $1/4$.

Reinsert the reserved vertices in reverse order of deletion. This is valid even when their exterior edges meet other removed pairs, since each vertex has at most one neighbor in the graph at its own deletion step, outside its pair.

In the remaining simple subcubic graph, any $K_4$ is an isolated component. Set aside each such component, retaining two vertices for a cost of $2/4$. Apply [Alon–Mubayi–Thomas Theorem 1.5](https://web.math.princeton.edu/~nalon/PDFS/amt4.pdf) to the rest; each of its exceptional components costs $1/4$ and contains a triangle. Each charged pair or component supplies a cycle of length at most six in $U$: a quotient parallel pair expands to a 3- or 4-cycle, and a quotient triangle expands to a cycle of length at most six. The groups use mutually disjoint matching pairs, hence the lifted cycles are vertex-disjoint. If $p$ counts the maximum packing of cycles of length at most six in $U$, the total cost is at most $2p/4$. Therefore
$$
 a(Q)\ge(19+h+t-2p)/4.
$$

At ordinary order 26, $h+t\ge16$ by the proved incidence-matching bound, so $p\le1$ suffices at **any** girth. At ordinary order 24, it also suffices when the marked seed links form a pseudoforest: orient each tree outward from a root and each unicyclic component outward from a cyclically oriented cycle; this matches all seven units to distinct ordinary endpoints. Augmentation preserves their saturation, and the one exposed vertex is then ordinary, giving $h+t=16$. This marked pseudoforest condition is automatic for cyclically five-edge-connected seeds at order 24: a connected marked subgraph with more edges than vertices would have at most six vertices, at least one more edge than vertices, and boundary at most four by cubic degree counting. Its complement also has a cycle.

If $U$ has girth at least five, $Q$ is simple, so only $K_4$ components and AMT exceptions incur loss. A quotient $K_4$ contains four different triangles; at each pair among its four vertices, at least two of its three neighboring links land on the same endpoint. Each such coincidence would shorten the expanded triangle from six to five, and no triangle can shorten twice. Hence the four coincidences occur in four distinct triangles, producing four distinct pentagons within the eight vertices of the four matched pairs. In particular, if there is no such local pentagon cluster, $Q$ is $K_4$-free and the stronger loss bound is $p/4$, not $2p/4$.

The $K_4$ obstruction is also impossible in a cyclically five-edge-connected ordinary seed at orders 24 or 26: the eight vertices of the four pairs contain at least ten edges and have at most four boundary edges, and their complement has a cycle by degree counting. Suppressing marked subdivisions gives a cut in the seed of size at most four with a cycle on each shore, a contradiction. Thus at girth at least five and ordinary order 26 these cyclically-five-connected seeds are covered when $p\le2$.

These conditions reduce the remaining low-girth classes; they do not prove the unrestricted rank-20 conjecture.
