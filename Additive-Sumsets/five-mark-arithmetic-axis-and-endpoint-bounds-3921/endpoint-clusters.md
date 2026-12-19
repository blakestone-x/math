# Five-mark endpoint antichains and deepest cusp moments

December 19, 2026 UTC. Independently internally audited.

With five marks \((0,p_1,p_2,a,b)\) and \(a\le b/2\), one has \(G_b\ll a\) uniformly. Use the homogeneous circuit replacing \(a/\gcd(p_i,a)\) copies of \(p_i\) by copies of \(0,a\) for each \(i=1,2\). Apply only if the consumed copies are strictly fewer than the existing exponent, so that the old coordinate remains and the monomial stays in its component. The two reductions do not affect each other's capped coordinates. They give representative exponents at \(p_1,p_2\) at most \(a\). Also the exponent at \(b\) is at most \(a\): by disjointness the other representative uses only marks at most \(a\), and the common weight is therefore at most \(aH\le ab\). Group representative edges by their actual supports after this reduction. Use the supportwise antichain theorem and the exact degree bound \(H\le b\) proved in [the deterministic antichain bound](../generator-support-antichain-bound-3915/theorem.md). If the smaller support is a singleton, its group has at most one edge. If it has two positions other than the pair \(\{0,a\}\), at least one coordinate has cap \(a\), and the antichain bound applies by retaining that coordinate.

For the remaining support pair type with smaller side \(\{0,a\}\), the opposite support must meet \(\{p_1,p_2\}\), because its weighted mean cannot come from \(b\) alone. If both exponents on \(\{0,a\}\) exceed \(a\), apply the reverse of the corresponding local circuit; this consumes at most \(a\) of each coordinate, introducing a variable from the other component while retaining a variable from \(\{0,a\}\). This is impossible for a disconnected edge. Thus at least one of the two exponents is at most \(a\), and the group has at most \(2a\) elements by the two injective projections. Reflection gives the other endpoint. Combining \(G_b\ll A\) on \(p_3\le A\) with [3897](../three-near-mark-unrestricted-tiny-cluster-3897/theorem.md) gives
\[
 \mathbb E[G_b^q;\,p_3\le A]\ll_{q,\varepsilon} b^{-3+\varepsilon}A^{q+3},\qquad q\ge1.
\]
In particular the indicated moment contribution vanishes if \(A\le b^{3/(q+3)-\varepsilon}\) (adjusting the arbitrarily small divisor loss). This leaves wider endpoint clusters open for moments near two.

Finally let \(R=\max(1,\lambda_3(b^{-1/3}L_b))\) for the index-\(b\) congruence kernel in the primitive five-mark model. The [exact-order cusp bound](../higher-mark-arithmetic-moment-convergence-on-compact-weights-3887/theorem.md) gives \(\Pr(R\ge r)\ll r^{-3}\), with no dependence on mark separation. Multiplying this by the deterministic \(G_b=O(b)\) yields
\[
 \mathbb E[G_b^q;\,R\ge b^{2/3-\delta}]
 \ll_q b^{q-2+3\delta}.
\]
For every \(0\le q<2\), choose fixed \(0<\delta<(2-q)/3\). The deepest arithmetic cusp then contributes a vanishing \(q\)-moment; intermediate cusps are not covered.
