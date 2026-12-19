# Endpoint-critical lattices and the right derivative of the five-mark determinant

December 19, 2026 UTC. Independently internally audited companion to the [exact endpoint critical-determinant certificate](../five-mark-endpoint-critical-determinant-3936/theorem.md). Let \(\Delta(s)\) denote the critical determinant of the sheared five-mark body with parameter \(s\in[0,1/2]\). Among endpoint-critical lattices admitting a six-contact basis of the tested type there is a single orbit under the spatial symmetries of the endpoint body, and
\[
\Delta(s)=\frac7{25}+\frac{11}{125}s+O(s^2)\qquad(s\downarrow0).
\]
In particular the determinant is strictly larger than \(7/25\) for all sufficiently small positive \(s\). No explicit width of this interval or result covering the full compact parameter range is claimed.

## Equality in the endpoint certificate

On a Bernstein leaf of the finite endpoint certificate, equality at a convex combination of vertices forces every vertex with positive weight to have its diagonal Bernstein coefficient at equality. If two distinct such vertices \(a,b\) occur, then both repeated-pair coefficients \(T(a,a,b)\) and \(T(a,b,b)\), with their homogeneous denominators and chosen orientation, must be equalities too. The exact replay finds no such flat edge. On a convex-supporting-plane leaf the replay finds the Hessian strictly positive definite at the anchor; its continuity gives strict convexity on the initial nontrivial portion of every segment from the anchor. The supporting-plane inequality is therefore strict away from the anchor. Thus the only possible equality matrices in the representative sectors are the equality vertices/anchors emitted by the checker. Seven distinct scaled homogeneous matrices result. Applying the 24 endpoint spatial symmetries and exact unimodular lattice equivalence (adjugate divisibility and equal determinant) confirms that each represents the known witness
\[
A_1/10,\quad A_1=((6,4,2),(4,-4,4),(1,-6,-4))
\]
in column notation, up to endpoint spatial symmetry. Conversely all these transformed lattices are critical, since spatial symmetries preserve admissibility and determinant. The finite certificate describes critical lattices *with a tested six-contact basis*. The existence theorem used here does not need to classify any other critical lattices. The signed-coordinate-reflection group preserves every member of the family, not just the endpoint. Among the 24 rotations/reflections of the displayed witness there are exactly two orbits modulo these continuing reflections and change of lattice basis; the checker certifies a partition with 16 and 8 transformed representatives, respectively (counting repetitions due to stabilizers). Their representatives are \(A_1/10\) and \(A_2/10\) with
\[
 A_2=((0,8,-2),(5,2,-4),(5,-2,4)).
\]
No claim is made of 24 distinct lattices.

## The two local branches

Put \(t=2s\). Near either representative there are six contact coefficient vectors with unique maximizing facet at \(t=0\), so they continue to have that same single maximizing branch for small \(|t|\) and nearby bases. Their six signed residuals are therefore nonnegative for admissible bases at \(t\ge0\).

For \(A_1\) use the six smooth residuals and positive Hessian of the earlier [local-optimality theorem](../five-mark-local-packing-witness-3926/theorem.md), which was written in unsheared coordinates with denominator 5. That shear has determinant one for all parameters, so the physical signed determinant derivative at fixed residuals and tangent coordinates is \(12/(2\cdot5^3)=6/125\) per unit \(t\). The derivative in each residual variable is strictly positive and the Hessian in the three tangent coordinates is positive definite at the basepoint.

For \(A_2\) use the physical denominator ten and denote the unscaled signed determinant by \(D(A)=-\det A\). The six contact coefficient vectors and their scaled normals (equations \(F_m(t)\cdot Am=40+h_m\)) are in the order
\[
\begin{array}{c|c}
 e_3 &(4,-2,4)\\
 e_2 &(4,2,-4)\\
 e_1-e_2 &(-4,2,4)\\
 e_1-e_2+e_3 &(0,4-t,4)\\
 e_1 &(0,4-t,-4)\\
 e_1+e_3 &(4,2,4).
\end{array}
\]
At \(t=0\) these have unique active gauge forms, verified among all 18 forms of the global sheared gauge. The only remaining pair of contacts up to sign is \(e_2+e_3\), whose image is \((10,0,0)\) in integer basis units. Exhausting all 124 coefficient vectors in \([-2,2]^3\) is enough to find these, since the integer adjugate row absolute sums are \(60,78,78\), so the inverse-row sup-norm estimates are strictly below three.

Use the entries in positions 5,7,8 (zero-based row-major) as the three free coordinates and call their increments \(d\). The contact row matrix has invertible pivot minor in entries \(0,1,2,3,4,6\) at \(t=0\). This is verified by exact elimination, or by checking the three tangent vectors below are a basis and the six row forms are independent. Thus \((t,h,d)\) give analytic local coordinates by solving the six linear equations at each \(t\). The ordered residual multipliers of \(D\) are \((4,4,3,3,4,3)\): the corresponding combination of the six contact rows is exactly the signed cofactor gradient. Its derivative in the \(t\) direction at fixed \(h,d\) is \(44\) in unscaled units, since the right-hand sides of the differentiated basis equations are \(0,0,0,4,8,0\). The tangent Hessian of \(D\) is
\[
  \begin{pmatrix}12&-18&18\\-18&40&-24\\18&-24&40\end{pmatrix},
\]
with leading minors \(12,156,1920\). For reproduction, the three doubled derivative matrices, written row-major, are
\[
 (-2,-1,1,0,2,2,0,0,0),\quad
 (3,5,0,-2,-6,0,-2,2,0),\quad
 (-3,-3,-2,2,6,0,2,0,2).
\]
The checker verifies the tangent subspace and Hessian by determinant polarization.

Consequently for either branch the signed determinant at \((0,0,d)\) is no smaller than the critical value for nearby \(d\), by zero tangent gradient (the cofactor combination) and positive tangent Hessian. For \(h\ge0\), integrate its positive residual derivatives to compare \((t,h,d)\) with \((t,0,d)\). In the two charts the tangent Hessian stays uniformly positive in a neighborhood, and the tangent gradient at \((t,0,0)\) is \(O(t)\) because it vanishes at \(t=0\). Therefore the determinant at \((t,0,d)\) is at least its value at \((t,0,0)\) plus \(c\|d\|^2-Ct\|d\|\), hence at least its value there minus \(O(t^2)\). Analyticity at \((0,0,0)\) gives the resulting lower bounds \(7/25+\alpha_i t-O(t^2)\), with \(\alpha_1=6/125\) and \(\alpha_2=44/10^3=11/250\).

There is a matching local feasible path through \(A_2\): hold all three free coordinates at their base values and all six residuals zero. The unscaled basis derivative, written in rows, is \((1/2,1/2,0),(1,-1,0),(-1,0,0)\). For the remaining contact \(m=e_2+e_3\), the previously active normal \((4,-2,4)\) gives outward derivative \(+4\) at \(t=0\), hence this vector is strictly outside for all small positive \(t\). The others retain strict slack: the simple inverse-row coefficient bound \(<3\) holds in a neighborhood and every \(K_s\) lies in the coordinate box \([-1,1]^3\), so only the same finite direction set is relevant. The path gives determinant \(7/25+\alpha_2t+O(t^2)\).

## Compactness and conclusion

Take a sequence \(t\downarrow0\). For each parameter choose a critical lattice **with a six-contact basis** by [Betke–Henk, Lemma 2.2](https://arxiv.org/pdf/math/9909172). Its columns belong to the corresponding compact body and hence lie in a common bounded box. Passing to a subsequence fixes the contact type and gives a full-rank limit basis: a common positive-volume inscribed ball supplies a uniform positive lower determinant bound by Minkowski's theorem. By continuity of the gauge, the six vectors are still contacts, and every nonzero lattice vector is still outside the interior at the limit. The limit determinant is \(7/25\) by the endpoint result and the feasible path upper bound. The six-contact equality classification therefore applies, permitting a fixed unimodular basis change and a continuing reflection to place this subsequence near \(A_1/10\) or \(A_2/10\). Every sequence of selected minimizing contact bases must eventually lie, after the relevant basis change and continuing reflection, in one of the two chart neighborhoods; otherwise the same compactness argument produces a contradictory subsequence. The lower bound in those neighborhoods is \(7/25+(11/250)t-O(t^2)\) with uniform constants. The feasible path gives the matching upper bound. Replace \(t\) by \(2s\) to obtain the stated expansion.

The companion exact checker repeats the endpoint certificate and audits its equalities, all orbit tests and the finite local algebra. This is an endpoint and one-sided result, not a solution of the global five-mark optimization.