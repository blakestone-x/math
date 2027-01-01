# Colorful maximum-sum matchings in Hilbert space: exact weighted Fingerhut bounds

Blake Stone — January 1, 2027

## Abstract

We answer Open Problem 16 in Polyanskii's survey of no-dimensional Tverberg problems affirmatively in all Hilbert dimensions. For every red-blue maximum-sum matching, all its associated ellipsoids of major-axis-length factor \(\sqrt2\) share a point. More generally, the full universal region of weighted focal-distance coefficients is precisely the nonnegative Euclidean unit disk. The argument is based on optimal assignment potentials and convex minimization of the sum of two farthest-point functionals. It applies to every maximum-sum matching, including ties, without requiring genericity or ambient dimension bounds. The exact region follows from a four-point orthogonal construction.

## 1. Statements

Let \(r_1,\dots,r_n\) and \(b_1,\dots,b_n\) be red and blue points in a real Hilbert space \(H\). Points may be repeated or coincide across colors; the indices are retained. Let the matching \(r_i b_i\), \(i=1,\dots,n\), maximize the sum of the Euclidean lengths among all red-blue perfect matchings. Thus
\[
\sum_i\|r_i-b_i\|\ge\sum_i\|r_i-b_{\pi(i)}\|
\]
for every permutation \(\pi\). The unweighted ellipsoid intersection question, in the notation of Open Problem 16 in A. Polyanskii, *No-dimensional Tverberg-type problems*, arXiv:2506.13451v1, §4.2, is whether there exists \(z\) with
\[
\|r_i-z\|+\|b_i-z\|\le\sqrt2\,\|r_i-b_i\|
\quad (1\le i\le n). \tag{1}
\]
The question in that paper is in \(\ell_2\), hence it is equivalent to asking for a dimension-free Euclidean statement, as every finite configuration lies in a finite-dimensional affine subspace.

**Theorem 1 (full asymmetric region).** Fix coefficients \(a,b\ge0\). For every finite red-blue Hilbert-space configuration and every maximum-sum perfect matching, there is a point \(z\) satisfying
\[
a\|r_i-z\|+b\|b_i-z\|\le\|r_i-b_i\|
\quad(1\le i\le n) \tag{2}
\]
if and only if
\[
\boxed{a^2+b^2\le1.} \tag{3}
\]
In particular \(a=b=1/\sqrt2\) proves (1), and the coefficient \(\sqrt2\) cannot be decreased.

The upper bound is a special case of the following geometric statement that does not involve a matching.

**Theorem 2 (weighted two-family shift).** Let \(p_i\), \(i\in I\), and \(q_j\), \(j\in J\), be two finite nonempty indexed families of Hilbert-space points, and let \(\alpha_i,\beta_j\) be arbitrary real numbers satisfying
\[
\|p_i-q_j\|\le\alpha_i+\beta_j
\quad(i\in I,\ j\in J). \tag{4}
\]
For any nonnegative \(a,b\) with \(a^2+b^2\le1\), there exist a point \(z\) and a real number \(t\) such that
\[
a\|p_i-z\|\le\alpha_i+t\quad(i\in I),\qquad
b\|q_j-z\|\le\beta_j-t\quad(j\in J). \tag{5}
\]
Thus the pairwise cross-family dominance (4), with no within-family assumptions, implies the simultaneous shifted common-center inequalities. The coefficient disk is sharp already when both families have two points.

## 2. The common-center lemma

We first prove Theorem 2 for \(a,b>0\). By projecting onto the affine span of all points, we can restrict attention to a finite-dimensional Euclidean space. Define
\[
A(z)=\max_{i\in I}\{a\|p_i-z\|-\alpha_i\},
\quad
B(z)=\max_{j\in J}\{b\|q_j-z\|-\beta_j\},
\quad F(z)=A(z)+B(z).
\]
The functions are continuous and convex. Because \(a+b>0\), their sum is coercive in the finite-dimensional affine span: after fixing an origin, \(F(z)\ge(a+b)\|z\|-C\) for a finite constant \(C\). Consequently \(F\) attains its minimum at some \(z_*\).

Suppose for contradiction that this minimum is positive:
\[
A(z_*)+B(z_*)>0. \tag{6}
\]
Write \(I_*\) and \(J_*\) for the nonempty sets of active indices in the two maxima. For any \(i\in I_*\), \(j\in J_*\), (4), (6), and the definitions yield
\[
\begin{aligned}
\|p_i-q_j\|
&\le\alpha_i+\beta_j\\
&=a\|p_i-z_*\|+b\|q_j-z_*\|-F(z_*)\\
&<a\|p_i-z_*\|+b\|q_j-z_*\|\\
&\le\sqrt{\|p_i-z_*\|^2+\|q_j-z_*\|^2}.
\end{aligned} \tag{7}
\]
The final inequality is precisely Cauchy–Schwarz and (3). In particular, no active \(p_i\) or \(q_j\) coincides with \(z_*\), because then the left-most distance would equal the last expression. Further, expanding the squared distance shows
\[
\langle p_i-z_*,q_j-z_*\rangle>0
\quad(i\in I_*,j\in J_*). \tag{8}
\]
The same strict positivity holds for all dot products between the corresponding unit vectors \(u_i=(p_i-z_*)/\|p_i-z_*\|\), \(v_j=(q_j-z_*)/\|q_j-z_*\|\).

All active norm functions are now differentiable at \(z_*\). A minimizer of the maximum of finitely many differentiable convex functions has zero in the convex hull of their active gradients. We apply this fact directly to
\[
F(z)=\max_{i,j}\{a\|p_i-z\|+b\|q_j-z\|-\alpha_i-\beta_j\}.
\]
Its active indices are exactly \(I_*\times J_*\), and its active gradients are \(-a u_i-b v_j\). For completeness, if their finite convex hull did not contain the origin, strict separation would give a direction with negative dot product against every active gradient. By differentiability the function would decrease along a sufficiently short positive step in this direction; inactive terms have positive slack at \(z_*\), so they cannot prevent that decrease. This would contradict minimality. Thus there exist nonnegative weights \(\theta_{ij}\) on \(I_*\times J_*\), summing to one, such that
\[
a U+b V=0,\qquad
U=\sum_{i,j}\theta_{ij}u_i,\quad V=\sum_{i,j}\theta_{ij}v_j. \tag{9}
\]
Each of \(U,V\) is a convex combination of its own active unit vectors. Their dot product therefore is strictly positive by (8): expanding using the two marginal weight distributions makes it a weighted average of strictly positive cross dot products. Yet (9) and \(a,b>0\) imply
\[
U\cdot V=-\frac{a}{b}\|U\|^2\le0.
\]
This contradiction proves \(F(z_*)\le0\).

Therefore \(A(z_*)\le-B(z_*)\). Choose any real \(t\) in the closed interval \([A(z_*),-B(z_*)]\). The required inequalities (5) hold by the definitions of the two maxima.

For the case \(a=0\) or \(b=0\), one can either use the same minimizer proof whenever \(a+b>0\), or argue directly as follows. If \(a=0\) and \(b\le1\), choose \(z=p_{i_0}\) where \(\alpha_{i_0}=\min_i\alpha_i\), and \(t=-\alpha_{i_0}\). Then \(\alpha_i+t\ge0\) for every \(i\), and
\[
b\|q_j-z\|\le\|q_j-p_{i_0}\|\le \alpha_{i_0}+\beta_j=\beta_j-t.
\]
This gives (5), including \(b=0\). The case \(b=0<a\) follows by symmetry. Theorem 2 is proved.

## 3. Application to maximum-sum assignments

Let \(d_{ij}=\|r_i-b_j\|\). There exist real optimal assignment potentials \(\alpha_i,\beta_j\) such that
\[
d_{ij}\le\alpha_i+\beta_j,\qquad d_{ii}=\alpha_i+\beta_i. \tag{10}
\]
This is the standard dual certificate for a maximum-weight bipartite assignment. To avoid any assumption about linear-programming duality or integral optimizer selection, here is a direct finite proof under the only hypothesis of Theorem 1.

Define a directed complete graph on the matched indices \(1,\dots,n\), with weight
\[
w_{ij}=d_{ij}-d_{ii}
\]
on the directed edge \(i\to j\). Every simple directed cycle has total weight nonpositive: if its total were positive, rematching the red points along that cycle to the next blue point, leaving all others unchanged, would strictly increase the matching cost. Every directed closed walk decomposes into simple cycles and hence also has total weight nonpositive. Introduce a new starting vertex with zero-weight directed edges to all \(n\) indices. Define \(\beta_j\) to be the maximum weight of any directed walk from the starting vertex to \(j\). This maximum is finite and attained, since deleting a cycle with nonpositive weight can only increase the walk weight, and there are only finitely many simple paths. Extending a maximizing walk to \(i\) by the edge \(i\to j\) shows
\[
\beta_j\ge\beta_i+w_{ij}.
\]
Set \(\alpha_i=d_{ii}-\beta_i\). The last inequality becomes \(\alpha_i+\beta_j\ge d_{ij}\), with equality for \(i=j\). This proves (10) directly, even when multiple optimal matchings exist.

Apply Theorem 2 using the complete cross-family inequalities (10). There are \(z,t\) with
\[
a\|r_i-z\|\le\alpha_i+t,\qquad
b\|b_i-z\|\le\beta_i-t.
\]
Adding the inequalities of the matched pair and using equality on the diagonal gives (2). This proves the sufficient half of Theorem 1.

The proof is independent of the placement of the points or the number of ambient dimensions. It also applies to a maximum-sum *uncolored* perfect matching after arbitrarily coloring the two endpoints of each matched edge with opposite colors: the resulting matching is optimal in the more restricted red-blue family. Thus the weighted focal-distance guarantee remains valid for any choice of endpoint orientations of an uncolored maximum-sum matching. This observation does not assert the stronger factor \(2/\sqrt3\) known in the plane for the uncolored matching or that its closed diametral balls necessarily intersect in all dimensions.

## 4. Sharpness

Fix \(a,b>0\) with \(a^2+b^2>1\). In a two-dimensional plane with orthonormal coordinate vectors \(e_1,e_2\), put
\[
r_1=R e_1,\quad r_2=-R e_1,\qquad
b_1=S e_2,\quad b_2=-S e_2
\]
with \(R,S>0\). All four cross distances equal \(\sqrt{R^2+S^2}\), so every bipartite perfect matching is maximum-sum. For any common point \(z\) satisfying (2), summing the two inequalities and using the triangle inequality on each opposite pair would give
\[
2aR+2bS\le
a(\|r_1-z\|+\|r_2-z\|)+
b(\|b_1-z\|+\|b_2-z\|)
\le2\sqrt{R^2+S^2}.
\]
Choose \(R=a,\ S=b\). The required scalar inequality becomes \(a^2+b^2\le\sqrt{a^2+b^2}\), contrary to assumption. When \(a=0,b>1\), choose \(S=1\) and a strictly positive \(R\) so small that \(\sqrt{R^2+1}<b\). The same argument contradicts (2). The case \(b=0,a>1\) is symmetric. All constructions use distinct points. This completes the necessity proof in (3), and because the assignment example also meets (4) with suitable constant potentials, it proves sharpness of Theorem 2 as a universal cross-family assertion.

At \(a=b=1/\sqrt2\), the same four-point construction with \(R=S=1\) gives the optimal factor \(\sqrt2\) in (1). The construction is the familiar orthogonal-simplex example in the source survey; we do not claim it as new.

## 5. Relation to source and limits

The exact question answered here is A. Polyanskii, *No-dimensional Tverberg-type problems*, arXiv:2506.13451v1 (June 2025), §4.2 Open Problem 16, [primary text](https://arxiv.org/html/2506.13451v1). The question asks for the stated \(\sqrt2\) bound for a red-blue maximum-sum matching in \(\ell_2\) and explicitly notes the optimality obstruction from independent orthogonal color simplices. The planar colorful case is already proved by P. Pérez-Lantero and C. Seara, *Center of maximum-sum matchings of bichromatic points*, Discrete Mathematics 347(3) (2024), 113822, [DOI 10.1016/j.disc.2023.113822](https://doi.org/10.1016/j.disc.2023.113822), Theorem 1.1; no novelty is claimed for that planar result. Earlier work by P. Barabanshchikova and A. Polyanskii, *Intersecting ellipses induced by a max-sum matching*, Journal of Global Optimization, DOI [10.1007/s10898-023-01312-w](https://doi.org/10.1007/s10898-023-01312-w), establishes the uncolored planar Fingerhut theorem with its stronger constant \(2/\sqrt3\). The optimization and active-gradient principles in that work are classical tools. The additional ingredient here is the additive optimal-assignment certificate on the entire bipartite cross-distance matrix, which makes all active cross directions acute under a putative failure and avoids a dimension-dependent geometric case analysis.

The theorem here addresses the maximum-sum matching itself, not merely existence of some matching with overlapping ellipsoids. No assertion is made about the all-dimensional closed diametral-ball intersection question (Open Problem 14), its open-ball strengthening or the stronger uncolored \(2/\sqrt3\) focal-distance factor in the same survey. The maximum-sum assignment dual and the sharpness configuration are standard; the scope of the result is the exact common-center implication for arbitrary coefficients in (3).

