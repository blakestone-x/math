# Exact critical determinant of the five-mark endpoint body

December 19, 2026 UTC. Independently cold-audited exact finite certificate, for the endpoint \(s=0\) only.

Let
\[
N_0(X,Y,Z)=\frac{|Y|}{2}+\max(|X|,|Y|/2)+|Z|,
\qquad K_0=\{N_0\le1\}.
\]
The infimum of covolumes of full-rank lattices with no nonzero point in the interior of \(K_0\) is exactly \(7/25\). This is the endpoint body of [the global five-mark reduction](../five-mark-global-forty-nine-direction-test-3920/theorem.md). We do not optimize the remaining shapes \(0<s\le1/2\).

## Upper certificate

Take the three columns \((6,4,2),(4,-4,4),(1,-6,-4)\) divided by ten. The unscaled integer determinant is \(280\), so the covolume is \(7/25\). The signed adjugate row absolute sums of the integer matrix are \(80,70,80\). Any point of \(K_0\) has all three coordinates of magnitude at most one, so every coefficient in this basis has absolute value less than three, using the factor ten on the inverse, because \(10\cdot80<3\cdot 280\). Thus checking the gauge of all 124 nonzero integer triples in \([-2,2]^3\) certifies admissibility. The checker performs this with the integer gauge \( |Y|+\max(2|X|,|Y|)+2|Z|\) on the unscaled matrix, testing it is at least \(20\).

## Complete lower certificate

We use the contact-basis theorem [Betke–Henk, Lemmas 2.2 and 2.3](https://arxiv.org/pdf/math/9909172). At least one lattice of minimum determinant admits a basis having six contact vectors, of type
\[
 U_+=(e_1,e_2,e_3,e_1+e_2,e_2+e_3,e_1+e_3)
 \quad\text{or}\quad
 U_-=(e_1,e_2,e_3,e_1-e_2,e_2-e_3,e_3-e_1).
\]
The seventh-contact possibility of Lemma 2.2 is included in \(U_+\). Necessary extra tests are nonintrusion of \(e_1+e_2+e_3\) for \(U_+\), and the three sign variants of \((1,1,-1)\) with exactly one minus for \(U_-\). Only necessity is needed for the lower certificate. Choosing any actual facet containing each of the six contacts produces one of the finite contact charts.

In the implementation write \(B\) for four times the physical basis matrix. The scaled vertices of \(4K_0\) are \((0,0,\pm4)\) and the plane hexagon vertices \((\pm4,0,0),(\pm2,\pm4,0)\). The 12 triangular facets have normals \(F=(\pm4,\pm2,\pm4),(0,\pm4,\pm4)\), with right-hand side \(16\); the signs in each displayed family are independent. Applying \(F\cdot Bm=16\) for each selected contact \(m\) gives the chart's affine equations. A contact vector on its selected plane lies in the facet triangle exactly when it satisfies the three inequalities of adjacent facets. This holds also at shared edges and vertices. The checker obtains adjacency from the pairs of shared distinct vertices.

Before rational elimination, the checker reduces the facet tuples by necessary projection tests. The direction set consists of all nonzero cross products of directions joining scaled vertices, together with the facet normals, identified up to sign and rescaling. Project each triangular facet to its closed interval in each such direction. Each vector equation for \(U_+\) and the four tetrahedral face equations for \(U_-\) must hold in projected intervals. These are necessary tests only; no sufficiency is assumed. The projection operation uses only small integers (its dot-products and cross-products are far below \(2^{53}\)). The resulting tuples are grouped by spatial hexagon symmetries with independent apex reversal and by unimodular contact-test relabelings. The 24 spatial maps are certified directly by checking the six plane vertices and the two apices; the contact relabelings are tested on the entire signed six-vector test set and have determinant \(\pm1\). Such moves send a critical basis to a critical basis of the same covolume for this body: spatial maps preserve \(K_0\) and basis relabelings preserve the lattice. Consequently every truly critical chart has a tested representative, even without using sufficiency of the projection tests or of the orbit membership. The checker verifies finite orbit coverage by matching the count of the raw retained pool with the count of points marked by its orbit representatives.

At every retained chart, exact Gaussian elimination detects inconsistency or chooses free coordinates. The contact inequalities give a bounded polytope in these coordinates, because the first three contacts are the basis columns and each lies in a compact facet. For each extra vector, nonintrusion is a union of 12 closed halfspaces \(F\cdot Bm\ge16\). The checker intersects the contact polytope with all choices of these halfspaces, deduplicating equal polytopes by their complete vertex lists at each stage. Thus the extras hold simultaneously. There are 136 surviving sectors for \(U_+\) and 355 for \(U_-\), all of rank six (three free coordinates). Rank-five charts are included in the full elimination and clipping, not discarded by a rank inference. The vertex routine enumerates all sets of \(d\) independent active forms in dimension \(d\) using the exact Cramer determinant and checks all inequalities. This remains complete for lower-dimensional nonempty bounded polytopes, since every vertex of a polytope given by ambient halfspaces has active normals spanning the ambient space. In clipping by a single new halfspace, an old vertex may survive, or a new vertex has the new equality and \(d-1\) old independent tight forms extending it to full rank. Empty cases are therefore exact.

To bound the determinant on each convex sector, the checker lifts each rational vertex to a scaled matrix \(B_i=A_i/w_i\) with integer \(A_i\) and \(w_i>0\), and picks an orientation sign \(\epsilon\) from the first vertex, checking all vertices have that same strict sign. Let \(T(A_i,A_j,A_k)\) be the sum of the six determinants made by assigning the three matrix arguments in all permutations to the three column slots, one column from each argument. This is symmetric trilinear and \(T(B,B,B)=6\det B\). For each triple of vertices including repeated vertices, the checker tests
\[
 25\epsilon T(A_i,A_j,A_k)\ \ge\ 42\cdot64\,w_iw_jw_k .
\]
Indeed the factor 64 converts the physical determinant to the scaled matrix determinant. If all inequalities pass, expanding at a convex combination of vertices (coefficients are nonnegative and sum to one) gives \(\epsilon\det B\ge 64\cdot7/25\).

There are 427 directly certified polytopes. On the remaining 64, recursively bisect a longest free-coordinate range at its rational midpoint; each of the two clipped closed subpolytopes is covered. There is one additional exact stopping rule. If the current chart has a same-chart rational anchor \(x_0\) with signed scaled determinant \(64\cdot7/25\), and the signed determinant Hessian is positive semidefinite at \(x_0\) and all vertices of this subpolytope, it is positive semidefinite on the convex hull of the anchor and the subpolytope, because the cubic determinant has an affine Hessian. Verifying \(\nabla (\epsilon\det B)(x_0)\cdot(v-x_0)\ge0\) at every vertex gives the same inequality throughout the subpolytope. Convexity along each segment from \(x_0\) then proves the lower bound. This rule does not require the anchor belong to the current subpolytope. The Hessian and gradient are evaluated by trilinear polarization in the affine derivative matrices, and all principal minors of the symmetric three-dimensional Hessian are tested exactly. In this replay every leaf certifies at subdivision depth at most 11. The depth cap is a runtime guard and never silently accepts a failed leaf.

Run the standalone JavaScript checker using Node. Projection/orbit indexing uses exact small integers, and all polytope vertices, subdivision comparisons, determinant, Hessian, and gradient inequalities are verified by integer arithmetic. The theorem concerns a fixed three-dimensional body at one endpoint, not the global five-mark optimum over shapes.

Equivalently the best lattice packing density of this hexagonal bipyramid (up to invertible linear transformations) is \(25/28\): the middle hexagon has area 3, so the bipyramid has volume 2, and packing translates of \(K_0/2\) gives density \(2/(8\,\Delta(K_0))=25/28\). This is the lattice density, not the optimum over unrestricted, possibly nonlattice packings. We make no priority claim.

The independent replay confirms 491 surviving sectors, 427 directly certified and 64 subdivided, with maximum depth 11. It checks 496 subdivided polarization leaves, 90 convexity leaves, 80,899 polarization inequalities and 124 upper-witness directions.