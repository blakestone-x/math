# Indefinite real conjugates force two rare distances

**Theorem.** Let \(P\) be a planar set of \(n\ge3\) points with squared-distance ratios in \(F\subset\mathbb R\). For noncollinear \(P\), let \([\delta]\) be its Gram determinant square class over \(F\), normalized by taking one actual squared distance as 1. Suppose there is a real embedding \(\sigma:F\hookrightarrow\mathbb R\) with \(\sigma(\delta)<0\). Then \(P\) has at least two distances, each occurring on at most \(n-1\) unordered pairs. In particular every counterexample to the two-rare-distance question has a Gram class positive under every real embedding of its normalized squared-distance-ratio field; every squared ratio is also positive under every such embedding.

The proof is elementary and has no finite computation, restrictions at finite places, or degree hypothesis.

## 1. Conjugate coordinates

Use the usual [Gram normalization](rare-distance-local-fields.md): take a unit edge as a real horizontal coordinate direction, and write each point with coordinates \(x,y\in F\) so that its squared metric difference is \((\Delta x)^2+\delta(\Delta y)^2\). Under the real embedding \(\sigma\) with \(\sigma(\delta)<0\), put \(c=\sqrt{-\sigma(\delta)}>0\) and define new coordinates
\[
 U=\sigma(x)+c\,\sigma(y),\qquad V=\sigma(x)-c\,\sigma(y).
\]
A squared color maps to the real signed product
\[
 q(A,B)=(U_B-U_A)(V_B-V_A).
\]
Distinct squared colors map to distinct numbers, with exactly the original multiplicities. None of the pair products is zero, since no original squared distance is zero and \(\sigma\) is injective. Thus no two points share a \(U\)-coordinate or a \(V\)-coordinate. Only signs and magnitudes in this conjugate configuration are used in the next step; the original distances need not have the same order as their conjugates.

## 2. A signed-product extremal multiplicity bound

If all products are positive, sorting points by \(U\) sorts them by \(V\) as well. From every point its product to later points strictly increases, because both positive coordinate differences increase. Therefore any one signed product occurs on at most \(n-1\) pairs. If all products are negative, first reverse \(V\), obtaining the same argument. These two cases contain at least two distinct products: in an increasing chain on \(n\ge3\) points, the first point already has two unequal products to later points.

It remains to show that if both signs occur, the largest positive product and the smallest (most negative) product each occur on at most \(n-1\) pairs. For the former, view the points in the strict dominance order \(A\prec B\) if \(U_A<U_B\) and \(V_A<V_B\). Orient each maximal-product edge from its dominated endpoint to its dominating endpoint. Its source must be a minimal point in the full order: an additional predecessor would increase both coordinate differences to the sink, strictly increasing the product. Similarly its sink must be maximal. The sets of active sources and active sinks are disjoint, since a point lying in both would have a predecessor and successor. Within either set the points form an antichain, so ordering by increasing \(U\) is the same as ordering by decreasing \(V\).

Suppose there were two maximal-product edges \(A D\) and \(B C\) with \(A\) preceding \(B\) in the ordered sources and \(C\) preceding \(D\) in the ordered sinks. The other pairs \(A C\) and \(B D\) are also dominance pairs: for instance \(U_A<U_B<U_C<U_D\) and \(V_B<V_A<V_D<V_C\), by the two oriented edges and the antichain orders. The exact product identity is
\[
\begin{aligned}
 q(A,C)+q(B,D)-q(A,D)-q(B,C)
  &=-(U_A-U_B)(V_C-V_D)\\
  &\phantom{={}}-(V_A-V_B)(U_C-U_D)>0 .
\end{aligned}
\]
The two new products are bounded by the maximum, giving a contradiction. Thus the ordered edge indices form a chain in the coordinatewise product order on the ordered source and sink index sets: along increasing source order the sink order never decreases. If their sizes are \(s,t\), a chain of distinct pairs has length at most \(s+t-1\) (the index sum increases at least once at each step). As \(s+t\le n\), there are at most \(n-1\) maximal positive products. Reverse \(V\) to apply the same argument to the negative extremum. This proves the theorem.

For the last assertion, square-class positivity is well-defined because a nonzero real square is positive. When the normalized Gram coefficient is positive at a real embedding, every nonzero difference has strictly positive conjugate squared norm, being a sum of two squares with positive coefficient. Collinear \(P\) already has at most \(n-1\) occurrences of any distance and at least two distances, so it poses no exception.
