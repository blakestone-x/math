# Odd diameter trunks with at most two turn deficits

**Proposition.** Consider a simple odd diameter cycle of length \(m\in\{5,7,9\}\) in a planar point set. At a vertex of the cycle define its turn deficit to be the smaller angle between its two unit diameter spokes after normalization. If these deficits take at most two different values, then either the cycle vertices are a regular \(m\)-gon, or \(m=9\) and its deficit word, up to rotation and reversal, is
\[
 (\alpha,\beta,\beta,\alpha,\beta,\beta,\alpha,\beta,\beta),
 \qquad \alpha+2\beta=\pi/3.
\]
The second possibility forces a threefold rotation of the cycle vertices. It is genuinely continuous at the level of diameter-cycle geometry; the at-most-eight-distance hypothesis is not used here.

## Traversal and total deficit

Write \(m=2h+1\). Diameter endpoints are strictly extreme, and two diameter edges with disjoint endpoints cross properly. For any cycle edge \(uv\), its other \(2h-1\) cycle vertices, traversed along the path with the two endpoints removed, therefore alternate between the two sides of the segment's supporting line. The sides contain \(h\) and \(h-1\) vertices. In the convex circular order this means the edge joins positions separated by \(h\) or \(h+1\) steps. Each vertex has exactly two such potential neighbors, so the cycle is the canonical star, traversable by step \(h\) in the counterclockwise vertex order.

The turn \(\pi-\theta_i\) of the directed traversal is positive: the three consecutive star vertices have counterclockwise circular order because \(2h=m-1\). The turning index is \(h\), as for the regular star, so the total of the deficits is
\[
 \sum_{i=1}^m\theta_i=m\pi-2h\pi=\pi.
\]
For completeness the turning index comparison can be made by a strict-convexity-preserving homotopy. From an interior origin radially move each \(v_i\) to \(v_i/|v_i|\) using weights with reciprocal scaling \((1-s)+s|v_i|\). The signed area of each circularly ordered triple, divided by the product of its positive scaling factors, is linear in these reciprocal scalings and stays positive, since it is positive at both endpoints. The uniformly circular target can then move its angles continuously to equal spacing while preserving circular order. All star turns remain in \((0,\pi)\) along the homotopy, hence their sum, an integer multiple of \(2\pi\), is fixed. A further diameter chord or a diameter triangle on the cycle cannot occur, by the odd-trunk lemma; in particular each original deficit is positive and at most \(\pi/3\).

If all deficits are the same they equal \(\pi/m\). Consecutive unit directed edges then rotate by the constant \(2h\pi/m\), and summing the geometric progression gives precisely the regular \(m\)-gon star.

## Two-deficit closure

Otherwise let \(\alpha\) be the minority value, occurring \(r\) times, with \(\beta\) the other value, so \(1\le r\le4\). Start with a unit edge so that an \(\alpha\) turn is the final turn closing the traversal. Put
\[
 q=-e^{-i\beta},\qquad \delta=e^{-i(\alpha-\beta)}.
\]
If \(n_j\) counts \(\alpha\)-turns among the first \(j\) turns, the \(j\)-th directed unit edge is its initial direction times \(q^j\delta^{n_j}\), for \(j=0,\ldots,m-1\). The sum of these terms vanishes by polygon closure. Let \(1\le k_1<\cdots<k_{r-1}<m\) be the internal turn indices of the minority occurrences. Multiplication of the edge sum by \(1-q\) telescopes to
\[
 0=1-q^m\delta^{r-1}
    +(\delta-1)\sum_{\ell=1}^{r-1}q^{k_\ell}\delta^{\ell-1}.
\]
The total-deficit identity is exactly \(q^m\delta^r=1\). Since \(\delta\ne1\), dividing the displayed equality by \(\delta-1\) and multiplying by \(\delta\) leaves
\[
 1+\sum_{\ell=1}^{r-1}(-1)^{k_\ell}e^{-i\Theta_{k_\ell}}=0,
 \qquad \Theta_j=\sum_{s=1}^j\theta_s.
\]
The cumulative deficits at these cuts, including \(\Theta_0=0\), are strictly increasing and all lie in \([0,\pi)\). Therefore no two of the resulting unit complex numbers are antipodal: antipodality would force their positive deficit difference strictly below \(\pi\) to be a multiple of \(\pi\).

This rules out \(r=1,2,4\). For \(r=4\), any four unit vectors summing to zero pair antipodally: if the sum of the first two is nonzero, the other two have the opposite midpoint, and the endpoints of a unit-circle chord are fixed by its noncentral midpoint. The case \(r=3\) forces an equilateral triple of unit vectors containing \(1\). In increasing order the two positive cut deficits must therefore be \(\pi/3\), \(2\pi/3\), with the first cut index odd and second even (inspect the signs in the last displayed sum). Each of the three blocks then has total deficit \(\pi/3\) and contains exactly one \(\alpha\). Since \(\beta>0\), the three blocks have the same number of \(\beta\)'s. Thus \(3\mid m\), and for the allowed lengths only \(m=9\) remains, with the displayed word.

In that case shifting three edges rotates their directions by \(2\pi/3\). This induces a rotation by \(2\pi/3\) on the vertex set. Conversely for this repeated word near \(\alpha=\beta=\pi/9\), the unit edges close under the threefold rotation. All noncycle pair distances are strictly less than one in the regular star, so the strict inequalities persist for a sufficiently small unequal change with \(\alpha+2\beta=\pi/3\). Thus one must use metric-label information to exclude this remaining shape, not assume that the two-deficit condition makes all odd cycles regular.

**Consequence for seventeen points.** A nonregular five-cycle or seven-cycle requires at least three distinct turn deficits, and hence at least three distinct nonunit distances between pairs of its neighboring spokes. The regular heptagon branch is excluded by [the regular heptagon core proof](diameter-regular-seven.md). The angle lemma alone does not exclude regular pentagon trunks with leaves, or an irregular nine-cycle.
