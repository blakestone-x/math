# The strict Gaussian multi-bubble profile drop from seven dimensions to eight

## 1. Statement

Let \(I_n(v)\) denote the minimum Gaussian perimeter of a partition of \(\mathbb R^n\) into \(q\ge2\) labels with prescribed Gaussian probabilities \(v_i>0,\ \sum_i v_i=1\). We use standard Gaussian probability and count each common interface once. Competitors are arbitrary locally BV partitions, with no boundedness, topology, connectedness or regularity hypothesis.

**Theorem.** For every such \(v\),
\[
             I_8(v)<I_7(v)\quad(q\ge9),\qquad
             I_8(v)=I_7(v)\quad(2\le q\le8).
\]
Consequently, if \(N\ge8\) and \(q\ge9\), the Gaussian first moments of every minimizing partition in \(\mathbb R^N\) span at least eight dimensions.

Equality in the simplicial range, and strictness at \(q=9\), follow already from [MN]. The point here is the unrestricted range beyond it. The core is a seven-dimensional geometric obstruction. It needs only a small exact census of spherical links, reproduced by the companion checker, and several propagation arguments. No claim is made about a minimizing shape in \(G^7\), an unrestricted higher-dimensional comparison, a formal proof, priority or external peer review.

## 2. Reduction and geometry on the boundary

Minimizers exist by local compactness, lower semicontinuity and Gaussian tightness; products give \(I_{n+1}\le I_n\). Assume \(q\ge9\) and equality in the comparison of dimensions seven and eight. A seven-dimensional minimizer extruded by one line remains minimizing. By [MN, Proposition 8.4] this dimension-deficient regular stable cluster is flat, without a label bound. By [H, §2], in its effective dimension \(d\le7\) the original diagram is described by strict maximizers of affine scores \(a_i\cdot x+b_i\), with distinct slopes. The polyhedral diagram is still optimal on adding an independent line. The strict six-to-seven comparison in [H] forces \(d=7\).

The slope hull \(Q=\operatorname{conv}\{a_i\}\) has a face-to-face subdivision by the convex hulls of simultaneous maximizers, coming from the lifted hull of \((a_i,b_i)\). Every slope is a subdivision vertex. Every subdivision edge is a positive-area contact and has length one. Every subdivision face of dimension at most four is a regular unit simplex, by [H, §2]. These statements concern actual scores, not a triangulation chosen after the fact.

Each boundary facet of \(Q\) inherits a six-dimensional subdivision satisfying the simplex-ridge hypothesis in the geometric part of [H, §4]. Thus it is one of
\[
           A_6,\quad C_6,\quad P_6,\quad B_6,\quad G_6 .
\]
Here \(A\) is a regular simplex, \(C\) a regular crosspolytope, \(P\) the half of a regular crosspolytope obtained by cutting along a coordinate hyperplane, \(B\) the bipyramid of two regular simplices over a common facet, and \(G_6=2_{21}\) the six-dimensional Gosset polytope. Boundary facets have **no extra subdivision vertices**: [H, §4.2] excludes them on their boundary, and the enclosing radii \(<1\) in [H, §4.3] exclude them in their interior by positive spanning of incident unit edges. This uses only the geometric parts of [H]; it does not assume that each facet is itself a single cell of the original subdivision. The five-faces of \(Q\) are all regular unit \(A_5\) or \(C_5\), and its faces of dimension at most four are regular unit simplices. Every boundary slope is a vertex of \(Q\).

The next sections analyze any full-dimensional convex seven-polytope with these six-facet and lower-face properties. They will also apply after a cap is removed. For the metric data and classification underlying these facet lists, see [H, §§4.1–4.3], [BB] and [IMM].

### 2.1. Gosset cross-facet coordinates

It is useful to give the needed \(G_6\) model explicitly. Fix a \(C_5\) facet, with center at zero and vertices \(\pm e_j\), \(1\le j\le5\), where the \(e_j\) are orthogonal and \(|e_j|^2=1/2\). For sign words \(\tau\in\{+1,-1\}^5\) set \(S_\tau=\sum_j \tau_j e_j\). The other vertices are
\[
  X_\tau=B+\tfrac12 S_\tau
       \quad(\text{one parity of }\tau),\qquad 2B,\qquad
       B\perp\operatorname{span}(e_1,\ldots,e_5),\quad |B|^2=3/8.       \tag{1}
\]
The center is \(2B/3\), with squared radius \(2/3\). This is the [IMM, §1.11] Lorentz model after division by \(\sqrt2\) in its Euclidean affine hyperplane. For example, take its vertex \((-1,0,0,0,0,0,0)\) as \(2B\). The ten vertices with first coordinate \(1\) form the opposite cross facet. They pair by summing the vector with two unit coordinates, one at the first position, and the vector whose omitted coordinate is the other of those two positions. The five remaining vertices of the first coordinate pattern, ten of the second, and one of the third give respectively one, three and five negative signs relative to those five pairs. This proves (1); reflecting a coordinate exchanges the two parity conventions. Vertex transitivity and the description of cross facets as opposite vertices in [IMM, §1.11] allow any \(C_5\) facet here.

Write \(H_\tau=\operatorname{conv}\{\tau_j e_j:1\le j\le5\}\). If \(X_\tau\) in (1) exists, the facet across \(H_\tau\) is \(A_5=\operatorname{conv}(H_\tau,X_\tau)\). Otherwise it is the cross facet on \(H_\tau\) and the five \(X_{\tau^{(j)}}\) obtained by flipping one sign. The latter is exposed by the linear functional with gradient \(S_\tau-2B/3\); its opposite pairs sum to \(S_\tau/2+B\). The former is exposed by the sum of its vertex directions from the sphere center: for a unit clique all off-diagonal scalar products are \(R^2-1/2\) and no outsider has a larger one. This observation shows also that every unit clique is a simplex face. Directly from (1), the nonzero squared distances are 1 and 2. The unit-edge graph has degree 16 at every vertex and has 1,080 tetrahedral cliques; the short count is checked by the companion code. By [IMM] the facet counts are 72 simplices and 27 crosspolytopes. Their tetrahedron incidences total
\[
     72\binom64+27\binom54\,2^4=3240.
\]
At least three facets meet each tetrahedron, so exactly three do. At most two of them are cross facets: the three adjacent link directions would otherwise have triple pairwise scalar product \(-3/5\), an impossible Gram matrix. The cross incidences number \(2160\), so every tetrahedron of \(G_6\) lies in exactly two cross facets and one simplex facet.

## 3. The exact tetrahedral link census

Fix a tetrahedron \(T\) of \(Q\), centered at its centroid. Project the tangent cone of \(Q\) at a relative interior point of \(T\) to the four-dimensional orthogonal complement of its direction space. This is a full-dimensional pointed convex cone. Its intersection with the unit sphere has boundary a two-sphere in an open hemisphere. Each extreme ray corresponds to a four-face \(T*a_i\), so \(a_i\) projects normally with squared norm \(5/8\) and tangential projection the centroid of \(T\). Write \(w_i\) for its unit direction. Every genuine edge in the spherical boundary has Gram entry \(1/5\) (five-face \(A_5\)) or \(-3/5\) (five-face \(C_5\)).

The facets of \(Q\) containing \(T\) give the following polygons of link directions:
* \(A_6\) gives an all-short triangle; \(G_6\) gives a triangle with two long sides, by §2.1.
* \(C_6\) gives a square with short sides and both diagonals long. A \(P_6\) gives the same square if \(T\) contains its apex; otherwise it gives a triangle with one long side, its \(C_5\) base.
* A \(B_6\) gives the all-short triangle if \(T\) contains a pole; otherwise \(T\) is in its equator, and the result is the quadrilateral with four short sides, a short equator diagonal, and a diagonal between poles with Gram entry \(-13/15\).

Triangulate the squares along a long diagonal and the last quadrilaterals along the short equator diagonal. True links and this auxiliary triangulation must not be confused. The notation \(J*x\) below means the convex hull of a face \(J\) and an additional vertex \(x\). Every triangle has 0, 1 or 2 long edges. Its angles are, respectively,
\[
 \begin{array}{c|c}
 0 & \alpha,\alpha,\alpha\\
 1 & p,p,2p\\
 2 & g_{CC},g_{AC},g_{AC}
 \end{array}
 \quad
 \begin{gathered}
 \alpha=\arccos(1/6),\quad p=\arccos(1/\sqrt6),\\
 g_{CC}=\arccos(-1/4),\quad g_{AC}=\arccos(-\sqrt6/4).
 \end{gathered}                                                     \tag{2}
\]
These follow by projecting two adjacent rays orthogonally to the angular vertex ray. In the two-long case \(g_{CC}+2g_{AC}=2\pi\). Thus the least triangle area is \(3\alpha-\pi\): \(4p>3\alpha\), for example by \(p>1.15,\ \alpha<1.5\). The total angles around each vertex of the spherical link boundary are strictly below \(2\pi\): the normal three-cone at that vertex is pointed and its spherical polar has strictly positive area. Virtual diagonals do not change that sum. By summing spherical triangle excesses and using Euler's \(2V-4\) faces, the total area is strictly below \(2\pi V-\pi(2V-4)=4\pi\). Since \(\alpha>4\pi/9\), the least triangle area exceeds \(\pi/3\), and \(V\le7\). For completeness the small triangulated sphere list is exhaustive. Removing a degree-three vertex undoes a stacking move. For six vertices without one, all degrees are four, giving the octahedron. For seven vertices, a universal vertex would leave a triangulated hexagon with an ear, contrary to minimum degree four. Thus the degrees are \(5,5,4,4,4,4,4\). If the two degree-five vertices are nonadjacent the graph is the pentagonal bipyramid. If they are adjacent, the nonneighbor of one lies in the complementary pentagon outside its star with degree four, and so misses one pentagon corner. There is just one interior diagonal in that pentagon. Both boundary edges at the missed corner require the diagonal joining its two neighbors, leaving that corner of degree three in the sphere, a contradiction. The tetrahedron, stackings, octahedron and pentagonal bipyramid generate the nine graphs in the checker.

Here is the surviving metric table. The graph numbers and masks are those of the companion checker, with vertices indexed from zero. A prefix denotes the number of long edges of a triangular support face: \(A=0,\ P=1,\ G=2\). A prefix \(Q\) denotes a square obtained from a crosspolytope sector; \(B\) is the equator quadrilateral. All faces displayed are after coalescing the virtual diagonals. The last column is the radius squared of a sphere containing **all six-facet vertices** in this local star when it exists.
\[
\begin{array}{c|r|l|c}
\text{graph}&\text{mask}&\text{support faces}&R^2\\ \hline
0&0&A012\ A013\ A023\ A123&7/16\\
0&1&P012\ P013\ A023\ A123&1/2\\
0&3&G012\ P013\ P023\ A123&3/4\\
0&7&G012\ G013\ G023\ A123&1\\
0&13&G012\ G013\ P023\ P123&3/4\\
1&0&A013\ A014\ A023\ A024\ A123\ A124&-\\
1&1&Q0134\ A023\ A024\ A123\ A124&1/2\\
1&3&P013\ P014\ P023\ P024\ A123\ A124&-\\
1&7&G013\ P014\ G023\ P024\ B1234&-\\
1&21&G013\ P014\ P023\ A024\ Q1234&3/4\\
2&0&A023\ A025\ A034\ A045\ A123\ A125\ A134\ A145&1/2\\
2&328&Q0123\ Q0245\ A034\ A125\ Q1345&3/4\\
3&37&Q0145\ Q0235\ A024\ Q1234\ A135&3/4
\end{array}                                                        \tag{3}
\]

Here are details that make the finite check exact and show why it is complete.

1. The code enumerates all masks of short/long edges on each graph and takes one orbit representative under graph automorphisms. The angle lower bounds from (2), in millionths, are \(1403348,1150261,2300523,1823476,2229854\) in the order \(\alpha,p,2p,g_{CC},g_{AC}\). The code verifies these by rational cosine Taylor bounds. It excludes four two-long triangles by their total area \(4\pi\). All other exclusions here use the strict angle sums. There are 15 retained masks, with graph sizes \(6,6,2,1,0,0,0,0,0\).
2. In a tetrahedral graph there are no unassigned pair products. In graph 1, the only one is \(x=5w_3\cdot w_4\), and the rank-four determinant is a quadratic. The two outer rays lie on opposite weak sides of the span of \(w_0,w_1,w_2\): if both were strictly on one side, the missing triangle \(012\) would be a true supporting facet with exactly its own three vertices. Thus choose the smaller root (the roots coincide if one lies in the span). The six roots selected in mask order are \(-29/7,-3,-1/3,-13/3,1,-3\).
3. For graph 2, mask zero, project the four cyclic rays \(2,3,4,5\) normally to \(\operatorname{span}(w_0,w_1)\). They have equal nonzero projected norms and equal consecutive chord lengths in a plane. Distinct points on that circle with the same prescribed cyclic chord must form a square: at each point the two neighbors are its two choices at that chord distance, so the cyclic direction cannot reverse. The projected adjacent dot product is zero, giving \(5w_0\cdot w_1=-3\), and all three absent entries of the scaled matrix are then \(-3\). For mask 328 the three unknown scaled entries \(x,y,z\) are on the absent pairs \(01,24,35\). For each pair of variables the difference of two five-by-five principal determinants is, up to sign, \(8(z-y)(28+(y+5)(z+5))\), or its corresponding permutation. Therefore \(x=y=z=s\). The full determinant is
\[
                       -(s+3)^2(s-1)^2(s+5)(s-9).
\]
The extreme values \(-5,9\) are impossible for distinct rays in a pointed cone. At \(s=1\) the three marked long pairs have a common sum, as their six-by-six Gram shows. This sum is in the interior of the cone (it is a positive multiple of the sum of all rays), so the marked pairs cannot lie in supporting boundary faces. Hence \(s=-3\).
4. For graph 3 the unknown scaled entries are \(x,y,z\) on \(25,34,45\). The principal determinants omitting vertex 4 and vertex 5 force respectively \(x,y\in\{-3,7/3\}\). The value \(7/3\) violates the support tests already on those five vertices (faces \(015\) and \(014\), respectively). With \(x=y=-3\), the full determinant is \(-128(z+3)^2\).
5. These choices give rational Gram matrices. The checker scales by 105 to use integer entries. A four-ray basis determines orientation up to a common sign, so determinant signs against the other rays check support of each triangle and identify its whole coplanar support face. This rejects graph 0 mask 12 by rank, and graph 1 mask 20 by support. On each remaining star, an ambient sphere center \(o\) projects to the centroid of \(T\) and must have \(o\cdot w_j=1/\sqrt{40}\) for each ray. The checker solves the linear equations by Cramer's rule. The sphere results apply to whole incident facets because the tetrahedron and the spanning rays in each polygon affinely span the corresponding six-facet, each of which is cospherical when it is not \(B_6\). The sole row with an equator quadrilateral is identified separately. In the radius-one row, the center lies strictly on the inward side of every incident \(G_6\); the checker tests the sign against the opposite ray.

We will use these exact angle signatures, also checked using the rational Gram matrices. Type letters in a pair denote the local link faces, not a virtual triangulation of a quadrilateral.
* Along a short edge, \(AA\) angle cosine \(-47/49\) occurs only in graph 1 mask 0, on \(01,02,12\).
* \(AA\) cosine \(-1/7\) on a short edge occurs only in graph 1 mask 3 on \(12\). \(PP\) cosine \(-1/3\) **on a long edge** occurs only in the same row on \(01,02\).
* \(GP\) cosine \(-5/(3\sqrt3)\) on a long edge occurs only in graph 1 mask 7, on \(01,02\). \(GG\) cosine \(-1/3\) on a long edge appears in this row and graph 0 mask 7 only.

For the sign tests between faces, project their additional rays orthogonally off the two rays of the common edge. The cosine between the projected rays is the interior dihedral angle, so no orientation convention or floating-point trigonometric decision enters these comparisons.

## 4. Two exceptional bipyramids

First consider a hull without \(B_6\) facets. If either of the first two exceptional \(AA\) signatures occurs, the two \(A_6\) facets share an \(A_5\) ridge and their additional vertices are two poles \(u,v\). Their squared separation is respectively \(16/7\) or \(4/3\): they project perpendicularly to the shared \(A_5\) center at distance \(\sqrt{7/12}\) and subtend the stated dihedral angle. This determines which of the two noncospherical rows of (3) occurs at **every** tetrahedron of the shared ridge.

In graph 1 masks 0 and 3 the six triangular link faces consist of paired cones from rays 3 and 4 over the three edges of the equator \(012\). In the first row every pair is \(AA\), and in the second the equator \(12\) is \(AA\) and the other two equators are \(PP\) on their cross bases. A \(P_6\) in this row has its apex at ray 3 or 4, since its unique \(C_5\) base is opposite that ray. To propagate across any nonbase ridge of one facet in a pair, choose a tetrahedron in its intersection with the base. If the pair is \(AA\) its angle fixes the row just described; if the pair is \(PP\) the shared \(C_5\) angle \(-1/3\) fixes the same second row. Thus the next facet across the ridge is paired with its opposite using the **same** two poles. The table gives the matching partner along the corresponding lateral ridge on the other pole side. The graph of facets joined across ridges is connected; it follows that all facets, and hence all vertices, are included in this propagation. In particular no facet contains both poles.

All base vertices are unit distance from both poles. They lie on a sphere centered at their midpoint in the perpendicular bisector, of radius squared \(3/7\) or \(2/3\) respectively. Their convex hull has that midpoint in its relative interior: the open pole segment is interior to \(Q\), since no supporting face contains both poles. The section of \(Q\) by the bisector is the hull of the base vertices and the midpoint, which could not contain the midpoint in its interior if it were outside or a boundary point of the base hull. The supporting facets of the base hull are exactly the \(A_5,C_5\) bases of the paired facets, by extending a supporting hyperplane across a pole. The regular-faced list in dimension six and the squared radii identify the base as \(A_6\) or \(G_6\), respectively.

These two hulls have enclosing radii strictly below one. Their only pairs involving a pole are unit distances to the base and the strictly longer pole diagonal. Within the base all distances are at least one. The base hyperplane gives an admissible fold in each case. We will exclude extra interior slopes below.

## 5. Removing an equatorial facet by removing a cap

Suppose that \(Q\) has a \(B_6\) facet. Choose a tetrahedron of its equator. By (3) its link is graph 1 mask 7. In that row the equator diagonal of \(B1234\) is \(12\); its two poles are \(3,4\). On the 4 side are the \(P\)-triangles, and on the 3 side the \(G\)-triangles. In particular some \(P_6\) facet with apex \(u\) equal to a pole of \(B_6\) shares its \(C_5\) base with a \(G_6\) facet, at the mixed cosine \(-5/(3\sqrt3)\).

We reconstruct the entire star of \(u\). Use the coordinates (1) for the shared cross facet \(C\) of \(P=C*u\) and \(G\). Then \(u\perp\operatorname{span}C,\ |u|^2=1/2\), and the mixed cosine says \(u\cdot B=-5/12\). Define
\[
 B^*=3(u+B),\quad |B^*|^2=3/8,\quad u\cdot B^*=1/4,\qquad
 c^*=\tfrac23 B^* .
\]
In the plane \(E=\operatorname{span}(C,B^*)\) the corresponding model (1), with the **same** sign parity and \(B^*\) in place of \(B\), is a \(G_6^*\) with center \(c^*\). The vector \(u-c^*\) is perpendicular to \(E\) and has squared length \(1/3\).

Across a lateral ridge \(H_\tau*u\) of \(P\), consider any tetrahedron \(T\) in \(H_\tau\). The angle signature on the cross base forces graph 1 mask 7 at \(T\). For the two choices of one additional sign at a fixed tetrahedron of \(C\), that row makes one lateral neighbor a \(B_6\) with pole \(u\), and the other a \(P_6\) with apex \(u\). The first case corresponds to a simplex neighbor of \(H_\tau\) within \(G\), hence to a sign word for which \(X_\tau\) exists. In that \(B_6\) its other pole is \(X_\tau\), and the missing equator vertex is
\[
                 Y_\tau=3(u+X_\tau)-S_\tau=B^*+\tfrac12 S_\tau .
\]
Indeed relative to the center \(S_\tau/5\) of the equator ridge \(H_\tau\), the two pole rays make the \(2\arccos(1/6)\) angle and their sum has one-third the norm of the missing equator ray; the latter is in the sum direction. So the half of this \(B_6\) on the \(u\) side has the base simplex \(H_\tau*Y_\tau\) of \(G_6^*\).

In the other sign case the new \(P'=C^**u\) is identified across \(H_\tau*u\). For each \(j\), use the tetrahedron \(H_\tau\cap H_{\tau^{(j)}}\). The same row says \(P'\) shares the ridge through \(u\), that tetrahedron and \(Y_{\tau^{(j)}}\) with the adjacent \(B_6\). Thus \(C^*\) consists of the five vertices of \(H_\tau\) and those five \(Y_{\tau^{(j)}}\), exactly the neighboring cross facet of the model \(G_6^*\) in (1). Moreover the new partner \(G'\) sharing \(C^*\) with \(P'\) is at the same mixed angle, and shares with \(G\) the neighboring cross facet \(H_\tau\cup\{X_{\tau^{(j)}}\}\). These statements are precisely the two \(GP\) edges and the \(GG\) edge in graph 1 mask 7.

We verify that repeating this step keeps the very same \(G_6^*\). Write \(S=S_\tau\). The known \(H_\tau\), five \(X_{\tau^{(j)}}\) and five \(Y_{\tau^{(j)}}\) affinely span \(G'\); its center is
\[
                 c'=\tfrac13 S+\tfrac23(B+B^*).
\]
To check this, \(B\cdot B^*=-1/8,\ |S|^2=5/2\) and the squared distances from \(c'\) to the three sets of points are all \(2/3\). The span follows from the four directions of \(H_\tau\) plus the independent components \(B,B^*\). Relative to the center \(o'=S/4+B^*/2\) of \(C^*\), the new vector for \(G'\) is \(B'=\tfrac32(c'-o')=S/8+B+B^*/4\). The next \(3(B'+u-o')\) is \(B^*/4-3S/8=\tfrac32(c^*-o')\). The parity also agrees: \(H_\tau\) is a cross-to-cross ridge both in \(G'\) and in the fixed \(G_6^*\), so this sign is not among the simplex signs, and one sign determines the entire parity. The same model therefore describes every propagated cross cap. Across a side face of a \(B_6\) on the \(u\) side, the neighboring \(P_6\) is already determined: dropping the added \(Y_\tau\) returns to \(P\); dropping a signed vertex goes to the cross on the singly flipped sign just analyzed. The facet graph of the vertex figure at \(u\), and the facet graph of the model \(G_6^*\), are connected. This exhausts them both; the vertices adjacent to \(u\) in \(Q\) are **exactly** the vertices of \(G_6^*\) in the base plane \(E\).

The base plane separates \(u\) strictly from all other hull vertices not on it. In fact the height of \(u\) is strictly larger than its neighbors. It is the unique maximum of height on \(Q\) by the edge cone at \(u\). From any other vertex there is an increasing edge path to \(u\) (a nonmaximal vertex has an increasing edge). Its last edge starts on the base plane. In particular no other vertex is on or beyond that plane unless it is a base neighbor. Cutting \(Q\) by the closed opposite half-space thus deletes exactly \(u\) and introduces no new vertices. The resulting hull has a \(G_6^*\) facet in the cut, drops the \(P_6\)'s incident to \(u\), and retains only the other \(A_6\) half of each \(B_6\) through \(u\). All other facets are unchanged. It remains seven-dimensional, since the other pole of the initial \(B_6\) is strictly beyond the base. It still meets the boundary hypotheses.

Deleting \(u\) adds no edge among retained vertices. The only candidate new edges are on the exposed \(G_6^*\) or on the equator of a truncated \(B_6\), hence in that same \(G_6^*\). Every \(G_6^*\) edge belongs to a cross facet: if found in a simplex facet, choose a ridge of it containing the edge, and the tetrahedron type of §2.1 forces the opposite facet there to be cross. In the original hull each such cross was the base of \(P_6\) with apex \(u\), so the edge was already present. Old edges among retained vertices remain exposed.

Repeat while a \(B_6\) is present. Each deleted apex has the geometric cap property just proved, of all neighbors lying in its plane as a \(G_6\). Such an apex cannot belong to any \(G_6\) facet of its current hull: that facet would give a facet of its vertex figure with 16 vertices adjacent to the apex there, by (1), whereas a facet of its \(G_6\) neighbor hull has 6 or 10 vertices. (The vertex figure is a rescaled copy of that neighbor hull, by the equal height of the neighbors.) In particular later deletions do not affect restored \(G_6\) facets or the original \(G_6\) facets adjacent to their cross bases. The caps are already present in the original hull and pairwise nonadjacent. Indeed a later apex cannot lie on any facet \(G_6^*\) restored by a previous deletion, since that facet persists. It was thus not adjacent to that previous apex when the latter was deleted. Deletions add no edges and preserve edges between remaining vertices; lifting this observation back through the deletion sequence shows its neighbor set was the same in the original hull.

If any cap was removed, the resulting hull has adjacent \(G_6\) facets at cosine \(-1/3\) along a cross base, from \(B\cdot B^*=-1/8\) in the first removal. Both facets persist. We call this last hull the core.

## 6. The common sphere and the radius-one lattice

After removing caps, the hull has no \(B_6\). If one of the exceptional \(AA\) rows occurs, §4 describes the whole hull; neither possibility has a \(G_6\) facet, so this can occur only if there were no removals.

Otherwise every tetrahedron star is one of the spherical rows in (3). These local spheres are the **same sphere**. For any two adjacent facets their combined affine span is seven-dimensional, so only one sphere can pass through their vertices. Any tetrahedron in their shared ridge gives that sphere. For a fixed facet, two of its ridges meeting along a four-face contain a common tetrahedron, whose star identifies their two neighbor spheres. The ridge graph of the fixed facet is connected through its four-faces. The facet graph of the whole hull is also connected. Thus every vertex is on a common sphere of squared radius \(7/16,\ 1/2,\ 3/4,\) or \(1\). If caps were removed, the surviving \(GG\) signature from §5 requires radius one. Every \(G_6\) facet of a radius-one core is at distance \(1/\sqrt3\) from its center, which is on the inward side by the radius-one row of (3).

When the sphere has radius one and there are no caps, we need slightly more than cosphericity to cope with a possible subdivision vertex at the sphere center. Translate the center to zero. In row 0 mask 7, take the seven vertices of its \(A_6\) facet as basis \(a_1,\ldots,a_7\), with unit norms and mutual dots \(1/2\). The distinguished other ray vertex \(p\) has dot \(1/2\) with the four vertices of \(T\) and zero with the other three, so
\[
 p=\tfrac12\sum_{i=1}^7\varepsilon_i a_i,\quad
 \varepsilon_i=+1\text{ on }T,\quad
 \varepsilon_i=-1\text{ otherwise}.
\]
Let
\[
        \mathcal L=\sum_i\mathbb Z a_i+\mathbb Z\Big(\tfrac12\sum_i a_i\Big).
\]
Its Gram determinant for a lattice basis is \(1/64\), since the simplex basis has determinant \(1/16\) and index two in \(\mathcal L\). We do not need an external root-lattice theorem. In coordinates \(x_i\) relative to the \(a_i\), \( |x|^2=(\sum x_i^2+(\sum x_i)^2)/2\). If a unit vector has half-integer dot products with all of \(\mathcal L\), put \(z_i=2x\cdot a_i\). These are integers with \(S=\sum_i z_i\) even, and \(x_i=z_i-S/8\). If \(S/2\) were odd, the squared norm
\[
                    \tfrac12\sum_i z_i^2-S^2/16
\]
would have fractional part \(3/4\), not an integer. Thus every such unit vector is in \(\mathcal L\). Also every nonzero vector of \(\mathcal L\) has norm at least one: integer coefficient vectors have nonzero \(\sum x_i^2+(\sum x_i)^2\) at least two, and half-odd coefficient vectors have \(\sum x_i^2\ge7/4,\ (\sum x_i)^2\ge1/4\).

The doubled pairing \(2x\cdot y\) is integral on \(\mathcal L\): it is integral on the original \(a_i\) and on their half-sum paired with each generator, including itself. If the seven vertices \(a'_i\) of a later \(A_6\) already lie in \(\mathcal L\), their regular Gram matrix has determinant \(1/16\), so their span \(S'=\sum_i\mathbb Z a'_i\) has index two in \(\mathcal L\). Choose \(x\in\mathcal L\setminus S'\) and write \(2x=\sum_i n_i a'_i\). The integrality of \(2x\cdot a'_j=(\sum_i n_i+n_j)/2\) implies that all the \(n_j\) have the same parity. They cannot all be even, because \(x\notin S'\). Thus \(\tfrac12\sum_i a'_i\in x+S'\subset\mathcal L\), and every signed half-sum of this new simplex basis lies in \(\mathcal L\) as well.

All vertices of the core lie in \(\mathcal L\). Here is the propagation, using only the unique radius-one row. Its facets are \(A_6\) and \(G_6\); an \(A_5\) adjacency joins one of each and a \(C_5\) adjacency joins two \(G_6\)'s.
* Across an \(A_5\) from a known \(A_6\), choose a tetrahedron in the ridge. Its link produces \(p\) as the signed half-sum above, with four unit distances and two distances \(\sqrt2\) to the six ridge vertices. Those six together with \(p\) form a basis of \(\mathcal L\): their Gram determinant is \(1/64\) (the six regular vertices give \(7/64\), and the Schur complement of \(p\) is \(1/7\)). Every vertex of the adjacent \(G_6\) has half-integer pairings with this basis by (1), so belongs to \(\mathcal L\).
* Across the same type of ridge from a known \(G_6\), the six ridge vertices plus this \(p\) are a lattice basis by the same determinant. The additional \(A_6\) vertex pairs by \(1/2\) with the ridge and by zero with \(p\), so is also in \(\mathcal L\).
* Across a \(C_5\) ridge, choose a tetrahedron \(T\) of the ridge. Its two opposite extra rays in the cross ridge consist of distinguished pattern label 0 and one other label in the link (the two points are long). The two additional rays across the ridge, one from each \(G_6\), are the remaining ordinary labels of that link. The six ridge vertices visible here together with either adjacent \(G_6\) ray have Gram determinant \(1/64\): in the eight-point pattern they replace one simplex vertex by the signed half-sum, of coefficient \(\pm1/2\) at the replaced vertex. Hence with the old ray they form a basis, and the new ray, whose pairings with all of them are half-integer, is in the lattice. With the new ray they form a basis within the new \(G_6\), which puts every remaining vertex of that facet in the lattice.

By connectedness of the facet graph this covers all core vertices. For a fold choose a linear functional \(\ell\) equal to \(1\) on two of the three negatively signed \(a_i\) in \(p\), and zero on the other five. Then \(\ell(p)=-1\) and there are vertices of value \(+1\). On any unit vector of \(\mathcal L\) the value is in \(\{-1,0,1\}\): its coefficient vector is either one signed unit coordinate, two opposite signed unit coordinates, or seven signs \(\pm1/2\) whose sum is \(\pm1/2\), from the norm formula. All lattice values of \(\ell\) are integral. Thus two lattice slopes on opposite open sides of \(\ell=0\) have distance strictly greater than one. A subdivision vertex at the sphere center would also belong to \(\mathcal L\) and causes no obstruction to this cut.

## 7. Interior subdivision vertices, and completing the folds

Any subdivision vertex \(x\) in the interior of \(Q\) has incident edge directions positively spanning all of \(\mathbb R^7\), by the tangent cones of the full cells through it. For a nonzero \(x\), an incident unit edge to \(y\) with \(x\cdot(y-x)>0\) implies \(|y|^2>|x|^2+1\). Thus if \(Q\) lies in a ball about zero of radius below one there is no interior vertex; for radius one the only possible interior vertex is zero. These facts apply to the uncapped cases in §§4 and 6. All boundary slopes are hull vertices by §2.

In the capped case put the unit-sphere core center at zero and \(h=1/\sqrt3\). Each cap has an outward unit vector \(e\); its base plane is \(e\cdot x=h\), its apex \(u=2h e\). The cap height and location follow from §5 and the inward sign of the \(G_6\) support plane in §6. Every noncap hull vertex has norm one, and every cap norm \(2/\sqrt3\). The original cap geometry separates that apex alone beyond its base plane, since the neighbor set was unchanged through removals.

No cap apex has an interior-subdivision-vertex neighbor. In the spherical vertex figure of the original subdivision at the apex take the axis pointing from it into its base. Each outer ray has axial scalar product \(h>1/2\), so every normalized positive combination of the rays has scalar product at least \(h\). Edges in this spherical subdivision have scalar product \(1/2\) between their endpoints, because their underlying subdivision two-faces are unit equilateral triangles. If \(w\) is an interior ray vertex, tangential directions toward its link neighbors positively span \(w^\perp\). If the tangential projection of the axis there is nonzero, choose a direction pairing strictly negatively with it. The neighbor ray then has axial scalar product less than \((e_{\rm in}\cdot w)/2\le1/2\). If the projection is zero, all neighbor rays have axial scalar product \(1/2\) (the opposite-axis option is infeasible). Both conclusions contradict the cone bound. A ray to an interior subdivision vertex would be interior in this vertex figure; any point on the boundary rays lies in a boundary face of \(Q\), which has no extra subdivision vertices.

For an interior nonzero slope \(x\), the radial unit-edge argument and the global enclosing squared radius \(4/3\) first give \(|x|^2<1/3\). Hence all interior slopes have norm below one. The same radial edge from \(x\) would now have to go to a cap apex, since all other vertices have norm at most one. The preceding paragraph excludes this; only zero remains possible.

All distances required for folding in the capped case are at least one. For the core, this follows from cosphericity and its unit hull edges: a maximizing vertex for the scalar product with a fixed vertex among all other vertices must be its neighbor, by the increasing-edge property of a linear functional. Any distinct nonneighbor has strictly greater distance. For a cap \(u=2he\) and a core vertex \(x\),
\[
           |u-x|^2=1+4h(h-e\cdot x)\ge1,
\]
strict unless \(x\) belongs to the base. For another cap \(u'=2h e'\) its position is strictly behind the base plane of \(u\) by §5, so \(e\cdot e'<1/2\), and \(|u-u'|^2=8h^2(1-e\cdot e')>4/3\). The possible interior slope zero is at distance one from the core and \(2h>1\) from caps. Therefore the base plane of any cap separates nonempty sides with only long distances between open sides. There is a core vertex not on the base, by full dimension.

We are now in the fold setting of [H, §3] in every case. For the two bipyramids use the base plane. For a cospherical uncapped hull of radius below one there are no interior slopes, and the hull is not a simplex because \(q\ge9\). In that case the plane through a vertex's neighbors perpendicular to its radius separates that vertex from its nonneighbors. For radius one without caps use the lattice cut of §6. For caps use their base plane. The fold keeps same-side distances fixed, reduces all cross distances while keeping them at least one, and strictly decreases the fixed-intercept Gaussian maximum integral because it opens a positive-area cross seam. Exact reoptimization of intercepts gives the prescribed masses and cannot reverse the decrease: the residual converts moment cost to perimeter with coefficients one minus the new slope lengths. Hence it strictly improves the presumed minimizing extrusion in \(G^8\), a contradiction.

The simplicial equality for \(q\le8\) follows from [MN]. For \(N\ge8,\ q\ge9\), any minimizer of effective dimension at most seven would have cost at least \(I_7>I_8\ge I_N\). By [MN, Lemmas 4.14, 4.16 and Corollary 4.15] effective dimension equals the rank of its translation mass derivative, whose rows are the negatives of the Gaussian first moments. This proves the stated consequence.

## Reproduction and sources

Run the companion **check-links.js** with a standard Node.js runtime (SHA-256 `a8ae2946b14c0b048e38c04801e0559cd1b90dd9a9d896636daee69df61a8466`). It is a finite integer check: it regenerates the nine plane triangulations, computes the 15 angle masks, checks the 13 support-face charts and their local radii, verifies the distinguishing dihedral signs, and counts the tetrahedra of \(G_6\). No random experiment or floating-point threshold is used. The analytic steps, including the missing Gram entries, cap propagation, lattice and exact Gaussian improvement, are given above.

* [MN] E. Milman and J. Neeman, [The Gaussian Double-Bubble and Multi-Bubble Conjectures](https://annals.math.princeton.edu/2022/195-1/p02), *Annals of Mathematics* **195** (2022), 89–206; numbering in [arXiv:1805.10961v3](https://arxiv.org/pdf/1805.10961v3).
* [H] [Strict Gaussian multi-bubble profile drops in dimensions five and six](https://github.com/blakestone-x/math/blob/62f0d68e55756a74f181d5e8344a35a5e33deb98/Square-Partitions/gaussian-profile-drops-five-to-seven-3445/theorem.md), §§2–5.
* [BB] G. Blind and R. Blind, [Über die Symmetriegruppen von regulärseitigen Polytopen, p. 105](https://gdz.sub.uni-goettingen.de/download/pdf/PPN362162050_0108/PPN362162050_0108.pdf#page=110), *Monatshefte für Mathematik* **108** (1989), 103–114; and [The semiregular polytopes](https://doi.org/10.1007/BF02566640), *Commentarii Mathematici Helvetici* **66** (1991), 150–154.
* [IMM] G. Italiano, B. Martelli and M. Migliorini, [Hyperbolic manifolds that fibre algebraically up to dimension 8](https://ricerca.sns.it/bitstream/11384/130903/1/hyperbolic_manifolds_that_fibre_algebraically_up_to_dimension_8.pdf), *Journal of the Institute of Mathematics of Jussieu* **23** (2024), 609–646, especially §§1.7 and 1.11.
* [Context] E. Milman, [Multi-Bubble Isoperimetric Problems](https://arxiv.org/abs/2510.07078); S. Heilman, [Stable Gaussian minimal bubbles](https://link.springer.com/article/10.1007/s00526-026-03408-z), *Calc. Var. Partial Differential Equations* **65** (2026), 271. The stable-minimizer discussion there uses the simplex dimension range and is not an arbitrary excess-label dimension-drop theorem.

Scope: exact prescribed positive masses, Gaussian dimension seven versus eight. The geometric input is a finite local link classification combined with analytic propagation; the result is not a classification of all minimizers or a claim about arbitrary effective dimension. Sources checked December 17, 2026.
