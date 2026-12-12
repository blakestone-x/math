# A weighted 75,670-candidate bound for the distinct-palette isolated path

This sharpens the initial 6,161,660 ordered-parameter upper bound in [batch 805](isolated-path-algebraic-805.md). The scope is unchanged: the fifteen-hull, ten-diameter-edge, one-tree, isolated second-distance path case, with all seven chain lengths distinct. Use the palette polynomials, chain parameters and Gram polynomial from that note. The new bound does not enumerate realized configurations or treat palette collisions.

Keep the same notation and let \(D\) be the fourth scaled squared distance. Rotate and translate so the second anchor is the origin and the first, third and fourth are \(1,w,w(1-z)\). The first and third are a real basis. Write the last as \(p+qw\) with \(p,q\) real. Subtraction of the conjugate equations gives
\[
 J=z(w^2-1),\quad Jp=w(z^2-1),\quad Jq=J-(z^2w^2-1).
\]
The squared modulus of the last anchor is \(V_1/H\). A candidate displacement therefore satisfies the further polynomial equation
\[
 G=J(B+V_1-D)-(Jp)U-(Jq)T=0 .
\]
Here \(J\ne0\) on the domain. For each of the \(7^4=2401\) ordered assignments compute \(E=F_w(A,B,C)\) and this \(G\). If both vanish identically, this assignment is generic. If just one vanishes identically, allow all nonexcluded irreducible factors of the other as curves. Otherwise extract the allowed irreducible factors of \(E\) also dividing \(G\) as common curves. Let \(R\) be the squarefree product of the remaining allowed irreducible factors of \(E\). Then \(\gcd(R,G)=1\), checked exactly, so the residual isolated solutions number at most \(\deg R\deg G\) for this assignment. A constant \(R\) gives no residual. These bounds are valid over the complex plane by Bézout.

There are four generic ordered triples and 21 distinct common curves, of total degrees \(2,3,4,5,8,10\) with frequencies \(2,2,3,4,2,8\). On a single curve the numbers of triples supplied by the identities plus the curve are \(5\) on 15 curves, \(6\) on one, \(8\) on four, and \(9\) on one. The pairwise curve-intersection Bézout sum is 8971. The sum of residual incidence bounds across all assignments is 266796. At any point on at most one curve, at least \(13-9=4\) distinct remaining triples must thus come from residual isolated solutions. Counting quadruple incidences gives the bound
\[
 8971+\lfloor266796/4\rfloor=\boxed{75670}.
\]
These are ordered parameter pairs; this remains an upper bound, not an enumeration or proof of emptiness. The companion exact checker uses polynomial factorization and GCDs only.

[Standalone SymPy checker](verify-isolated-path-four-anchor-806.py) · [Exact replay](isolated-path-four-anchor-806.out).
