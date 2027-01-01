# Generic tetrahedra require at least three pieces to turn into their mirror images

Blake Stone — January 1, 2027

## Abstract

Gerling's 1844 dissection (communicated to Gauss) and Jessen's improvement show that every tetrahedron can be cut into finitely many polyhedral solids, at most six, and reassembled into its mirror image without reflecting any piece. It has been asked whether two pieces suffice, even for every tetrahedron. We show that they do not: an open dense, full-measure semialgebraic set of labelled nondegenerate tetrahedra requires **at least three pieces**, allowing arbitrary polyhedral cuts, including nonconvex pieces and even disconnected pieces. We give an explicit integer-coordinate tetrahedron and a short exact integer certificate. The method is to use two additive, direction-indexed signed flag measures. The first forces a common fixed axis for two hypothetical reversing isometries; the second yields six elementary linear alternatives for that axis which force an equal-dihedral-cosine face and are generically incompatible.

## 1. The question and statement

Write \(m(T)\) for the smallest number of closed bounded polyhedral solids with connected interiors in a dissection of \(T\), reassembled by orientation-preserving Euclidean isometries into a mirror image of \(T\). Interiors in a dissection are pairwise disjoint and their union with their boundaries is the given solid. All faces are planar. We use finite polyhedral solids; in particular there is no convexity condition on the pieces.

The question is stated as Problem 6.2, pp. 13–14 of F. Alderliefste, *Forgotten open questions* (December 2026), [Hexagon 2612.07480](https://hexagonmath.org/pdf/2612.07480v1#page=14), following the March–April 1844 correspondence between Gerling and Gauss. The question in its finite-piece formulation is the modern collection's. The source recalls the six-piece upper bound of B. Jessen (1968, Math. Scand. 22, p. 242) and the two-piece obstruction in the planar problem of M. Skopenkov (2011). It asks in particular whether any tetrahedron needs at least three pieces.

**Theorem 1.** Let
\[
T_*=\operatorname{conv}\{(0,0,0),(7,6,6),(5,3,3),(8,2,6)\}.
\tag{1}
\]
Then \(m(T_*)\ge3\). Moreover, in the open set of labelled nondegenerate Euclidean tetrahedra, there is an open dense, full-measure semialgebraic subset on which \(m(T)\ge3\). This remains true even if the pieces need not be connected.

The source's upper bound gives \(3\le m(T)\le6\) for these tetrahedra. We do not determine the sharp upper bound, or assert that every sufficiently generic tetrahedron needs exactly three pieces.

## 2. Two signed flag valuations

For a solid convex polytope \(P\subset\mathbb R^3\), a face \(F\) below means a two-dimensional facet, \(n_F\) its outward unit normal, and \(A_F\) its area. If \(E\) is an edge of \(F\), let \(t_{F,E}\) be the outward unit conormal to \(E\) within the plane of \(F\): it is tangent to that plane, perpendicular to \(E\), and points out of the planar polygon \(F\). Denote the length of \(E\) by \(L_E\).

For a unit vector \(v\) define the following finite signed atomic measures:
\[
\mathcal A_v(P)=\sum_F A_F\big(\delta_{v\cdot n_F}-\delta_{-v\cdot n_F}\big)
\tag{2}
\]
on \([-1,1]\), and
\[
\mathcal E_v(P)=
\sum_F\sum_{E\subset F}L_E
\operatorname{sgn}\big(v\cdot(n_F\times t_{F,E})\big)\,
\delta_{(|v\cdot n_F|,\ |v\cdot t_{F,E}|)}
\tag{3}
\]
on \([0,1]^2\). Put \(\operatorname{sgn}(0)=0\). These are exact signed measures, not geometric estimates. The discontinuity of the sign at zero is intentional and causes no approximation issue.

**Lemma 2 (additivity).** Both (2) and (3) extend to all finite polyhedral solids, are additive under any polyhedral dissection, and vanish on zero-volume interfaces when the latter are ignored as separate solids.

**Proof.** First cut a convex three-dimensional polytope by a plane into two convex three-dimensional parts (a cut giving only a lower-dimensional part needs no consideration). The artificial facets in the cutting plane have identical planar polygons and opposite normals; their contributions to (2) cancel. Their edge conormals and lengths agree, hence their contributions to (3) cancel as well: reversing \(n_F\) reverses the sign in (3) without changing its atom.

An old facet polygon is divided, if cut transversely in its plane, into its two planar parts. For (2) the areas add. For (3) its old edge intervals add their lengths, retaining the same outward conormal. The new common planar partition segment appears twice, with opposite outward conormals and the same facet normal. Its two contributions cancel. This proves the cut identity also if the cutting plane passes through old vertices or edges; zero-length pieces contribute nothing, and an unchanged old facet is simply counted once. A cut contained in the boundary has no effect.

For a finite general polyhedral solid, choose the finite arrangement of supporting planes of all its boundary faces, and sum (2) and (3) over the full-dimensional convex cells contained in the solid. There is no need to count lower-dimensional cells. One can use an additional bounded box containing the solid, if desired; cells outside the solid are unused. The interior of each arrangement cell does not cross the solid's boundary, so the full-dimensional cells cover the solid up to its boundary. Two choices of a finite arrangement admit their common refinement; repeated convex plane cuts prove that the sums agree. Thus the definition is independent of refinement. Given a dissection, apply a single arrangement containing all the pieces' face planes and those of their union. Each full-dimensional cell belongs to exactly one piece, and the claimed identity follows. This proof does not require any regularity of interfaces beyond finitely many planar faces, and does not require convexity or connectedness of the pieces. \(\square\)

**Lemma 3 (covariance).** If \(Sx=Ox+w\) is an isometry, \(O\in O(3)\), then for every unit \(v\)
\[
\mathcal A_{Ov}(SP)=\mathcal A_v(P),
\qquad
\mathcal E_{Ov}(SP)=\det(O)\mathcal E_v(P).
\tag{4}
\]

**Proof.** For convex polytopes \(n_F\) and \(t_{F,E}\) become \(On_F\) and \(Ot_{F,E}\); areas and lengths are unchanged. Scalar products are preserved and
\[
(On)\times(Ot)=\det(O)\,O(n\times t).
\]
Thus the atom locations are unchanged and the sign in (3) changes by the factor \(\det(O)\). Translation affects neither. The general extension follows by transporting a convex-cell decomposition. \(\square\)

These are elementary signed direction versions of the classical Hadwiger flag valuations. In particular, the oddness under reversing either normal or conormal is exactly the additivity mechanism; no assumption of matching face-to-face cuts is being made.

## 3. A two-piece obstruction

Label the four facets \(0,1,2,3\), with areas \(A_i\), outward unit normals \(n_i\), and edge lengths \(L_{ij}\) for their intersections, \(i<j\). All six intersections are edges. Assume the two finite conditions
\[
\sum_{i=0}^3 c_i A_i\ne0
\quad\text{for }0\ne(c_i)\in\{-2,-1,0,1,2\}^4,
\tag{5}
\]
and
\[
\sum_{i<j}d_{ij}L_{ij}\ne0
\quad\text{for }0\ne(d_{ij})\in\{-1,0,1\}^6 .
\tag{6}
\]
Rational independence of the four areas and of the six lengths separately suffices, but the bounded coefficients are all we need.

**Theorem 4 (axis obstruction).** Under (5)–(6), if \(T\) admits a dissection with at most two pieces into its mirror image by orientation-preserving isometries, there is a unit vector \(v\) such that
\[
\text{for each }i<j,\qquad
v\cdot(n_i\times n_j)=0
\quad\text{or}\quad
v\cdot(n_i+n_j)=0
\quad\text{or}\quad
v\cdot(n_i-n_j)=0.
\tag{7}
\]
In particular, if the six unions of three planes in (7) intersect only at zero, then \(m(T)\ge3\).

**Proof.** Let \(R\) be any fixed reflection carrying \(T\) to the comparison mirror image. Compose the reassembly isometries with \(R^{-1}\). We obtain two orientation-reversing isometries \(S_1,S_2\) for which \(P_1,P_2\) dissect \(T\), and \(S_1P_1,S_2P_2\) also dissect \(T\). If there is only one piece, one may split \(T\) by any plane and assign both pieces the same reversing isometry; thus it suffices to exclude two. Denote the orthogonal linear parts by \(O_1,O_2\); both have determinant \(-1\). The relative rotation \(O_2^{-1}O_1\in SO(3)\) always has a nonzero fixed vector, including when it is the identity. Take a unit fixed vector \(v\) and put
\[
w=O_1v=O_2v.
\tag{8}
\]
Translations of the two motions do not matter for the directional measures.

By additivity and covariance,
\[
\mathcal A_w(T)
=\mathcal A_w(S_1P_1)+\mathcal A_w(S_2P_2)
=\mathcal A_v(P_1)+\mathcal A_v(P_2)=\mathcal A_v(T).
\tag{9}
\]
At each atom position in (9), the area coefficient of any fixed face is in \(\{-2,-1,0,1,2\}\). Condition (5) implies that for every \(i\),
\[
\delta_{w\cdot n_i}-\delta_{-w\cdot n_i}
=\delta_{v\cdot n_i}-\delta_{-v\cdot n_i}.
\]
The signed measure \(\delta_s-\delta_{-s}\) determines the scalar \(s\) uniquely, including \(s=0\). Hence \(w\cdot n_i=v\cdot n_i\) for every face. The normals of a bounded nondegenerate tetrahedron span \(\mathbb R^3\), so \(w=v\). In particular, both reversing linear parts fix \(v\).

Apply (3)–(4) now with this same vector:
\[
\mathcal E_v(T)
=\mathcal E_v(S_1P_1)+\mathcal E_v(S_2P_2)
=-\mathcal E_v(P_1)-\mathcal E_v(P_2)
=-\mathcal E_v(T).
\tag{10}
\]
Therefore \(\mathcal E_v(T)=0\).

Consider any edge \(ij\). The conormal in face \(i\) is
\[
t_{ij}=\frac{n_j-(n_i\cdot n_j)n_i}
{\sqrt{1-(n_i\cdot n_j)^2}}.
\]
Indeed, the adjacent face's supporting half-space is precisely the outward inequality of face \(i\)'s polygon at this edge. Similarly \(t_{ji}\) is obtained with indices exchanged. If \(e_{ij}=(n_i\times n_j)/|n_i\times n_j|\), then
\(n_i\times t_{ij}=e_{ij}\) and \(n_j\times t_{ji}=-e_{ij}\).
The entire contribution of this edge to (3) is thus
\[
L_{ij}\operatorname{sgn}(v\cdot e_{ij})\left[
\delta_{(|v\cdot n_i|,|v\cdot t_{ij}|)}
-\delta_{(|v\cdot n_j|,|v\cdot t_{ji}|)}
\right].
\tag{11}
\]
At any point in \([0,1]^2\) its coefficient is in \(\{-1,0,1\}\) times \(L_{ij}\). Condition (6) and the vanishing in (10) force each individual bracketed signed measure, multiplied by its sign, to be zero. Either \(v\cdot e_{ij}=0\), or the two atom locations agree. In the latter case \(|v\cdot n_i|=|v\cdot n_j|\), i.e. one of the last two alternatives in (7) holds. Conversely, those two equalities also make the second coordinates agree, since \(n_i,t_{ij},e_{ij}\) and \(n_j,t_{ji},-e_{ij}\) are orthonormal triples, though this converse is not needed. This proves (7). \(\square\)

Remarkably, the full shape and number of facets of either proposed piece have disappeared. The obstruction uses only the original tetrahedron's four areas, six lengths, and unit normals.

## 4. Explicit exact certificate

We verify (5)–(7) for (1). Denote its vertices by \(p_0,p_1,p_2,p_3\) in the listed order, and label face \(i\) opposite \(p_i\). An exact choice of outward normal vectors (twice the oriented area vectors) is
\[
N_0=(12,3,-11),\quad N_1=(12,-6,-14),\quad
N_2=(-24,-6,34),\quad N_3=(0,9,-9).
\tag{12}
\]
These are obtained by the ordinary cross product of two face edge vectors, taking the sign with negative scalar product with the vector toward the opposite vertex. Their squared lengths are \(274,376,1768,162\). Thus
\[
(2 A_0,2 A_1,2 A_2,2 A_3)=(\sqrt{274},\,2\sqrt{94},\,2\sqrt{442},\,9\sqrt{2}).
\tag{13}
\]
The six squared vertex distances, in order of vertex pairs \(01,23,02,03,12,13\), are
\[
121,\ 19,\ 43,\ 104,\ 22,\ 17.
\tag{14}
\]
Their positive square roots are \(11,\sqrt{19},\sqrt{43},2\sqrt{26},\sqrt{22},\sqrt{17}\).
Distinct squarefree positive integers have linearly independent square roots over \(\mathbb Q\), including \(1\). For completeness, take the multiquadratic extension generated by all square roots of the finitely many primes involved. The products of distinct subsets of these roots are independent; equivalently, sign-change automorphisms give distinct characters, and averaging against each character extracts its coefficient. The squarefree integers in (13) are distinct, and those in (14) are distinct. Relabelling vertex distances as the complementary face-pair lengths does not affect independence. Accordingly (5) and (6) both hold.

It remains to exclude the equal-angle condition below, which gives a particularly simple certificate.

**Corollary 5 (necessary equal-angle face).** Under (5) and (6), if \(T\) admits a two-piece dissection into its mirror image, then at least one of its four face normals has equal absolute scalar products with the other three:
\[
\text{for some } i,\qquad |n_i\cdot n_j|\text{ is independent of }j\ne i.
\tag{15}
\]

**Proof.** Let \(v\) be the vector furnished by (7), put \(s_i=v\cdot n_i\) and \(q_i=n_i-s_iv\in v^\perp\). Projecting the normals onto \(v^\perp\) gives a spanning family there. Thus there exist indices \(i,j\) for which \(q_i,q_j\) are linearly independent. Because
\[
v\cdot(n_i\times n_j)=v\cdot(q_i\times q_j),
\]
(7) implies \(|s_i|=|s_j|=:c\). If some \(k\) has \(|s_k|\ne c\), applying (7) to pairs \(ik\) and \(jk\) forces \(q_k\) to be collinear with both \(q_i\) and \(q_j\). Hence \(q_k=0\), or \(n_k=\pm v\). A nondegenerate tetrahedron has no parallel facets, so at most one index can have \(q_k=0\). It follows that either all \(|s_i|=c\), or there is a unique \(k\) with \(n_k=\pm v\) and the other three absolute projections equal \(c\).

The first case is impossible: \(c\) cannot be zero since the normals span space; and the standard area-vector balance, obtained by integrating any constant vector field over the boundary via the divergence theorem, is \(\sum_i A_i n_i=0\). Dotting with \(v\) and dividing by \(c>0\) gives \(\sum_i \varepsilon_i A_i=0\) for signs \(\varepsilon_i\in\{-1,1\}\), contradicting (5). The second case is exactly (15). \(\square\)

Thus our two-piece obstruction forces a highly restrictive equal-absolute-dihedral-cosine condition. We do not assert this condition is sufficient.

We can now finish the explicit witness without approximating any unit normals. For either pair \(j,k\ne i\), the two squared scalar products \((n_i\cdot n_j)^2\) and \((n_i\cdot n_k)^2\) are equal exactly when
\[
D_{ijk}:=(N_i\cdot N_j)^2|N_k|^2-(N_i\cdot N_k)^2|N_j|^2=0.
\tag{16}
\]
Using the integer vectors (12), one pair for each candidate equal-angle face suffices:
\[
\begin{array}{c|cc|r}
i&j&k&D_{ijk}\\\hline
0&1&2&-35251200\\
1&0&2&-6604416\\
2&0&1&28646784\\
3&0&1&4548960
\end{array}
\tag{17}
\]
Every entry is a nonzero integer. Together with (13)–(14), this is a short exact certificate of the theorem. The companion integer verifier independently recomputes the geometry and these discriminants. Thus no face satisfies (15), and \(m(T_*)\ge3\).

## 5. Genericity, robustness, and scope

Let \(\mathcal T\subset(\mathbb R^3)^4\) be the open set of labelled quadruples with nonzero signed tetrahedron determinant. It has two connected components (positive and negative orientation): after removing the translation \(p_0\), these correspond to the two components of \(GL(3,\mathbb R)\). The areas \(A_i\), edge lengths \(L_{ij}\), and outward unit normals \(n_i\) are real-analytic and semialgebraic functions on each component. The normals are defined analytically by a choice of sign of the oriented cross product fixed by the component.

For each nonzero vector of bounded integer coefficients in (5) and (6), its corresponding combination is real analytic and nonzero at the explicit witness \(T_*\). At its reflected witness it has the same value, so it is not identically zero on either component. For each of the four chosen triples in (17), the real-analytic functions
\[
(n_i\cdot n_j)^2-(n_i\cdot n_k)^2
\tag{18}
\]
are also nonzero at both witnesses (reflection preserves all scalar products). 

Exclude the zero sets of these finitely many analytic functions. Each zero set is closed relative to its component, nowhere dense, and has Lebesgue measure zero by the standard zero-set theorem for a nontrivial real-analytic function. Each is semialgebraic because the functions are formed by arithmetic, positive square roots, and fixed orientation signs. Their finite union's complement \(\mathcal U\subset\mathcal T\) is therefore an open dense, full-measure semialgebraic set. On \(\mathcal U\) conditions (5), (6) hold and no face obeys (15), so the two-piece obstruction applies. In particular this is robust under small perturbations of (1), and a random labelled tetrahedron drawn from an absolutely continuous distribution needs at least three pieces almost surely.

The argument concerns arbitrary finite planar-faced pieces, not just cuts made by one plane, tetrahedral pieces, or dissections with a prescribed adjacency pattern. The hypotheses concern only the original convex tetrahedron. It answers the existence question in the collection's Problem 6.2 and strengthens it to an open dense, full-measure family. It does not determine whether four, five or six pieces are ever necessary, nor the higher-dimensional growth problem 6.3. The collection's question is a modern sharpening of Gerling and Gauss's original 1844 problem; we do not impute that exact lower-bound question to their letters.

## 6. References and attribution

* C. L. Gerling and C. F. Gauss, correspondence, February–April 1844, *Gauss, Werke* VIII, pp. 222–223 (German edition), as reproduced in the historical collection below.
* B. Jessen, *The algebra of polyhedra and the Dehn–Sydler theorem*, Math. Scand. 22 (1968), 241–256, [p. 242](https://journals.msp.org/mscand/article/download/2417/2416/2448#page=2), DOI [10.7146/math.scand.a-10888](https://doi.org/10.7146/math.scand.a-10888), six-piece dissection by pairing tetrahedra around the insphere. See also [I. Hafner, Gerling's dissection](https://www.mi.sanu.ac.rs/vismath/hafner2008b/Gerling.html), including Juel and Jessen's inscribed-sphere constructions.
* M. Skopenkov, *Packing a cake into a box*, Amer. Math. Monthly 118 (2011), 424–433, [arXiv:1003.2101](https://arxiv.org/abs/1003.2101). The planar two-piece obstruction by additive invariants is a direct conceptual antecedent. Our argument introduces a three-dimensional common-axis step and direction-indexed edge-flag measure to handle spatial rotations.
* F. Alderliefste, *Forgotten open questions*, Hexagon 2612.07480 (December 2026), [Question 6, printed pp. 13–14](https://hexagonmath.org/pdf/2612.07480v1#page=14).

## 7. Audit and source scope

Four independent mathematical reconstructions checked the convex-cut cancellation, common-axis argument, individual edge contributions, equal-angle-face obstruction, exact radical independence, and explicit integer witness. The companion certificate computes all four signed discriminants exactly, with a separate alternative-plane regression. Direct inspection of Jessen's original p. 242 confirms the six-piece upper bound; Skopenkov's planar obstruction is credited. The historical collection explicitly asks the existence question answered here. Broad current-literature, repository, and public research-registry searches found no matching earlier spatial lower bound; this is not an exhaustive priority claim.
