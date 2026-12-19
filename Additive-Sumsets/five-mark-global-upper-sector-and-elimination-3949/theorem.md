# Five-mark critical determinant: an exact upper-sector exclusion

December 19, 2026 UTC. Independently internally audited. The refined bound \(\Delta(1/2)\ge38/125\) proves that no strictly better lattice exists for \(13/35\le s\le1/2\) and gives strict inequality past the left endpoint. The remainder of the shape optimization stays open.

For the five-mark family \(K_s\) of [3920](../five-mark-global-forty-nine-direction-test-3920/theorem.md), \(0\le s\le1/2\), let \(\Delta(s)\) denote its critical determinant. The exact finite certificate below gives
\[
 \Delta(1/2)>307/1080,\qquad
 \Delta(s)>7/25\quad\left(481/1008\le s\le1/2\right).
\]
Thus a genuine positive-width shape interval cannot contain a competing lattice. The exact value of \(\Delta(1/2)\), and the unrestricted minimum \(C_5\), are not claimed.

## Center shape and complete contact census

Let \(Q=4K_{1/2}\), and write \(A\) for four times a physical basis matrix. The independent vertex signs of \(Q\) describe points \((\pm4,0,0),(0,0,\pm4)\) and \((\pm1,\pm4,\pm1)\), with all three signs independent in the last group. To see the vertex description, write \(|Y|=y\le1\) in physical coordinates. The cross-section in the \(XZ\) plane is the Minkowski sum of the rectangle \([-y/4,y/4]^2\) and the diamond \(\{|X|+|Z|\le1-y\}\): either expand the two maxima, or measure the excesses of each absolute coordinate above \(y/4\). The section therefore interpolates linearly in the Minkowski-sum sense between the stated signed rectangle on the supporting planes and the central diamond. Its 18 scaled facet normals with right-hand side 16 are
\[
 (\pm4,\pm2,\pm4),\quad(\pm4,\pm3,0),\quad(0,\pm3,\pm4),\quad(0,\pm4,0).
\]
These follow by expanding the maxima as well. The first 16 facets are triangles and the last two are rectangles, verified by computing their common vertices from this list.

By the contact-basis theorem [Betke–Henk, Lemmas 2.2 and 2.3](https://arxiv.org/pdf/math/9909172), some critical lattice has a six-contact basis of type \(U_+\) or \(U_-\) exactly as in [3936](../five-mark-endpoint-critical-determinant-3936/theorem.md). Here no determinant cutoff is imposed: every Minkowski contact basis is eligible. Assign each of the six contacts one facet. Necessary projections of the three pair-sum or pair-difference equations are imposed, and for the difference type also the sum of its three oriented difference vectors being zero. Use the exact intervals of every facet in the directions consisting of its normals and all nonzero cross products of two vertex-difference vectors; testing only a necessary condition cannot exclude a genuine chart. This retains 829,536 plus-tuples and 416,832 minus-tuples. For spatial symmetries take the eight coordinate reflections and their compositions with \(X,Z\) exchange, all 16 of which preserve this center shape. Combine them with the exact unimodular relabelings tested on the signed six-direction set (12 for \(U_+\), 48 for \(U_-\)); the orbit enumeration verifies coverage, giving 8,819 and 1,188 representatives. These transformations preserve covolume and admissibility.

At each chart, the six equations \(F_i\cdot A m_i=16\) are reduced by exact integer Gaussian elimination, discarding inconsistent systems. A vector on its chosen facet plane is in the facet precisely when it obeys the adjacent-facet inequalities. To obtain adjacency, count distinct shared polytope vertices: two distinct facets sharing at least two vertices share an edge. Each basis column is one of the contacts and hence bounded, so every chart polytope is bounded. Enumerate all independent active sets in its free coordinates and solve with Cramer's rule. This covers every vertex even for a lower-dimensional polytope. Next require nonintrusion of the one \(U_+\) guard or all three \(U_-\) guards. Each guard is a union of 18 closed facet halfspaces. Clip with the possible guard halfspaces, keeping all surviving vertices from before or finding new vertices by one new equality plus old active rows. At each clip step, remove duplicates by the complete vertex lists, which determine the bounded polytopes. Thus all guards are enforced simultaneously. Rank-drop charts are included; of the final sectors, 243 plus and 1,493 minus survive, all with three free coordinates.

## Lower certificate and strictness

For each sector let its rational vertex matrices be \(A_i=V_i/w_i\) with \(w_i>0\). Check all vertex determinants have a common nonzero sign \(\epsilon\). For integer matrices \(U,V,W\), define \(T(U,V,W)\) as the sum of the six determinants obtained by choosing one column of each argument, in all six assignments to the three column positions. The symmetric trilinear map gives \(T(A,A,A)=6\det A\). Since the physical determinant is \(\det A/64\), the physical signed determinant on a convex combination \(\sum_i \lambda_i A_i\) is the weighted sum of the coefficients
\[
 \frac{\epsilon T(V_i,V_j,V_k)}{384\,w_iw_jw_k}.
\]
Weights are \(\lambda_i\lambda_j\lambda_k\) over all ordered triples and sum to one. The standalone checker tests the 64,994 unordered triples with repetitions by exact integer arithmetic. The smallest coefficient is \(307/1080\), occurring twice, and neither occurrence is a diagonal triple. For every convex combination at least one \(\lambda_i>0\), so the positive weight of its strictly larger diagonal coefficient makes the actual determinant strictly larger than \(307/1080\). In particular this holds for the actual attained critical contact representative, proving the strict bound on \(\Delta(1/2)\). No subdivision or numerical tolerance is used.

## Transfer to a positive-width parameter interval

The gauge is
\[
 N_s=\max\bigl(|Y|,\ |X|+(1+s)|Y|/2,\ |Z|+(2-s)|Y|/2,\ |X|+|Z|+|Y|/2\bigr).
\]
For \(s_0\le s_1\), mapping \(Y\mapsto(2-s_1)Y/(2-s_0)\) takes \(K_{s_1}\) into \(K_{s_0}\). The \(Z\)-term coefficient after scaling is identical to the unscaled source coefficient, the \(X\)-term coefficient decreases, and each common term is nonincreasing. Conversely \(Y\mapsto(1+s_0)Y/(1+s_1)\) takes \(K_{s_0}\) into \(K_{s_1}\), locking the \(X\)-term and decreasing the \(Z\)-term. Monotonicity of critical determinant under inclusion and its linear-change rule yield
\[
 \frac{2-s_1}{2-s_0}\Delta(s_1)\le\Delta(s_0),\qquad
 \frac{1+s_0}{1+s_1}\Delta(s_0)\le\Delta(s_1).
\]
Inserting \(s_1=1/2\) and \(307/1080\) into the first inequality gives the threshold \(s_0\ge 2-(75/14)(307/1080)=481/1008\); strictness comes from the center bound. The two transfer inequalities apply generally, so any subsequent fixed-shape certificate above \(7/25\) gives explicit neighboring intervals without further parametric algebra.

## Refined center bound and larger excluded interval

Subdivide only the initial polytopes whose coefficient bound fails at the stronger target \(38/125\). In the three free coordinates choose the longest vertex-coordinate range, comparing rational widths exactly, and bisect it at its exact rational midpoint. Intersect the polytope with both closed resulting halfspaces in turn. As before, each child's vertices consist of retained parent vertices or the intersections of the new equality with sufficient independent old active forms; each candidate is checked against all old rows. Empty children are discarded exactly. This gives a cover including every boundary. Recompute all coefficients with the original orientation in every child. The refined checker visits 2,056 polytopes counting the 1,736 roots, with 1,896 passing leaves and maximum depth 9. Every leaf verifies \(\epsilon T/(384w_iw_jw_k)\ge38/125\); an unresolved branch would fail rather than be accepted. Thus \(\Delta(1/2)\ge38/125\). With the exact transfer inequality this implies
\[
 \Delta(s)\ge7/25 \quad (13/35\le s\le1/2),
 \qquad \Delta(s)>7/25 \quad (13/35<s\le1/2).
\]
The threshold follows from \(2-(75/14)(38/125)=13/35\). The standalone refined checker includes the original certificate and then the checked subdivision.

Run `node check-center.cjs`. The [nine-variable elimination](shape-elimination.md) reduces what is left to selected facet contacts. A separate [effective endpoint exclusion](endpoint-window.md) makes the earlier near-zero result explicit, at an extremely small scale. The projection/orbit indexing is integer arithmetic safely within exact JavaScript Number size for this fixed scaled body; all Gaussian elimination, active-set clipping, and polarization comparisons use BigInt. No claim of novelty or external peer review is made.