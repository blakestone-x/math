# Two equiproduct points in a non-Euclidean Minkowski plane
## An affirmative construction and negative rigidity answer to Kurusa's Question 7.7.4

### Abstract

For every dimension at least two, every centrally symmetric \(C^2\) convex body with strictly positive curvature can be made to have two distinct interior equiproduct points by a strictly convex Minkowski metric. The metric is obtained from the geometric mean of two opposite radial lengths as seen from one of the points. If the given body is not an ellipsoid then the resulting metric is non-Euclidean for a sufficiently small nonzero displacement. Analytic examples exist in every dimension; in particular they answer both parts of Árpád Kurusa's Open Question 7.7.4 (2024). No Euclidean two-equiproduct-point rigidity is contradicted.

## 1. The question and result

In *Metric Characterizations of Projective-Metric Spaces*, in *Surveys in Geometry II* (2024), printed p. 251, Kurusa's Open Question 7.7.4 asks whether a convex curve in a Minkowski plane can have at least two equiproduct points, and whether such a plane must be Euclidean. His definition is given on p. 250: an interior point is equiproduct if the product of its two metric distances to the boundary endpoints of every line through that point is independent of the line. His Minkowski planes (p. 230) use a strictly convex origin-symmetric indicatrix; an ellipsoidal indicatrix gives a Euclidean model.

We prove the following.

**Theorem.** Let \(n\ge2\), and let \(K\subset\mathbb R^n\) be an origin-symmetric convex body whose boundary is \(C^2\) with positive definite second fundamental form. There is \(\epsilon_K>0\) such that for each \(p\) with \(0<|p|<\epsilon_K\) there is an origin-symmetric \(C^2\) convex body \(B_p\) with positive definite second fundamental form, such that \(p\) and \(-p\) are equiproduct points of \(K\) in the norm with unit ball \(B_p\). Both products are equal to 1. Moreover:

1. \(B_p\to K\) in radial \(C^2\) topology as \(p\to0\), and if \(\partial K\) is analytic then \(\partial B_p\) is analytic.
2. If \(K\) is not an ellipsoid, then \(B_p\) is not an ellipsoid for every sufficiently small \(p\). The norm is then not induced by any inner product, and its Minkowski space is not a model of Euclidean geometry.
3. In every dimension there are analytic examples for which \(K\) is neither an ellipsoid in affine coordinates nor a metric ball in the constructed norm.

This proves existence in a genuinely non-Euclidean Minkowski plane and disproves the proposed Euclidean characterization. The plane is allowed to depend on \(K,p\), exactly as permitted by the existential question. No assertion of existence of two equiproduct points in every prescribed norm is needed.

## 2. The construction

For a point \(p\) interior to \(K\), and a Euclidean unit vector \(u\), write
\[
r_p(u)=\max\{t\ge0:p+tu\in K\}.
\tag{1}
\]
The two endpoints of the line through \(p\) in direction \(u\) are \(p+r_p(u)u\) and \(p-r_p(-u)u\). Define
\[
b_p(u)=\sqrt{r_p(u)r_p(-u)},\qquad
B_p=\{tu:u\in S^{n-1},\ 0\le t\le b_p(u)\}.
\tag{2}
\]
Clearly \(b_p(-u)=b_p(u)>0\).

We verify the convexity and regularity needed for this to be a norm. Put \(\rho=\rho_K\), the radial function of \(K\) about 0. Since \(0\in\operatorname{int}K\) and the boundary is \(C^2\), radial projection from \(\partial K\) to the unit sphere is a \(C^2\) diffeomorphism. Indeed every positive ray meets the boundary once, and at its intersection \(x\) the exterior unit normal \(\nu\) satisfies \(\nu\cdot x>0\), as the supporting plane lies strictly away from 0. This is exactly the transversality needed for the local inverse, and compactness gives a global description. Thus \(\rho\) is \(C^2\). The same argument works at every \(p\) in a fixed small ball about 0, using \(\nu\cdot(x-p)>0\) with uniform positive lower bound. More explicitly the map
\[
u\longmapsto \frac{\rho(u)u-p}{|\rho(u)u-p|}
\]
is a diffeomorphism depending continuously in \(C^2\) on \(p\) and equal to the identity at 0. Its inverse depends continuously in \(C^2\) near the identity, as follows by differentiating the inverse identity up to order two and using uniform invertibility of the first derivative. The function \(r_p\) equals \(|\rho(u)u-p|\) composed with that inverse. It follows that \(r_p\to \rho\) in \(C^2\), and the same maps are analytic if \(\rho\) is. Since \(K=-K\), \(\rho\) is even. Equation (2) and positivity therefore imply
\[
b_p\longrightarrow \rho\quad\text{in }C^2(S^{n-1}).
\tag{3}
\]

For clarity, the positive curvature condition supplies an open convexity criterion, not merely a local observation about separate pieces of a radial graph. The positively homogeneous gauge
\[
G(x)=|x|/\rho(x/|x|),\qquad x\ne0,\quad G(0)=0,
\]
is a \(C^2\) function away from zero. Its Hessian annihilates the radial direction by homogeneity and is positive definite on the orthogonal complement of that direction. To see definiteness, the Hessian of \(G\) on the tangent space to the level surface \(G=1\) is the second fundamental form multiplied by \(|\nabla G|\); homogeneity transfers this to any complement of the radial line (the radial vector is in the null space, and is transverse to the tangent space since \(x\cdot\nabla G=1\) on this level surface). This positive definiteness is uniform on the Euclidean unit sphere by compactness. The gauge \(G_p(x)=|x|/b_p(x/|x|)\) is close to \(G\) in \(C^2\) on that sphere by (3). Its tangential Hessian remains positive definite and its radial Hessian null by the same homogeneity. Hence \(G_p\) is convex on every line avoiding 0. On a line through 0 it is a positive constant times the absolute value of the scalar coordinate, because \(b_p\) is even; hence it is convex there too. Thus \(G_p\) is an even positive homogeneous convex gauge, defining a norm, and \(B_p\) is its convex unit ball. Its boundary is \(C^2\) with positive definite second fundamental form by the same level-set Hessian formula. The analytic assertion follows from the analytic inverse-function theorem above and the positive square root.

In this norm, for every Euclidean unit vector \(u\), the endpoint distances from \(p\) are exactly
\[
d_p(p,p+r_p(u)u)=\frac{r_p(u)}{b_p(u)},\qquad
d_p(p,p-r_p(-u)u)=\frac{r_p(-u)}{b_p(u)}.
\tag{4}
\]
Their product is 1 by (2), independently of \(u\). Symmetry of \(K\) gives \(r_{-p}(u)=r_p(-u)\), so (4) gives the same product at \(-p\). They are distinct, interior, and are equiproduct points for every line, not only selected chord orientations.

## 3. Genuine non-Euclidean examples

If \(K\) is not an ellipsoid, neither is \(B_p\) for sufficiently small \(p\). Indeed origin-centered ellipsoids form a closed class among radial functions uniformly bounded away from zero and infinity: their reciprocal squared radial functions are \(u\mapsto u^TQ u\) for positive definite symmetric matrices \(Q\). Uniform boundedness of the radial functions above and below implies uniform upper and positive lower eigenvalue bounds for \(Q\), so a convergent subsequence of any such matrices gives a positive definite limiting quadratic form. If \(B_{p_j}\) were ellipsoids along \(p_j\to0\), (3) would force \(K\) to be an ellipsoid. Contradiction. Thus the unit indicatrix is not ellipsoidal, and the Minkowski space cannot be isometric to a Euclidean space: by Mazur–Ulam any surjective isometry between real normed spaces is affine, and its linear part carries one unit ball to the other.

Here is a convenient explicit analytic family of \(K\)'s in every dimension:
\[
\rho(u)=1+\eta\sum_{j=1}^n u_j^4,\qquad \eta>0\text{ sufficiently small}.
\tag{5}
\]
The radial function is even, analytic and \(C^2\)-close to 1, so defines a strictly positively curved convex body by the same homogeneous Hessian criterion at the unit ball. Its symmetry under coordinate permutations and sign changes would force an ellipsoidal \(K\) to be a round ball: the quadratic form of a symmetric ellipsoid invariant under sign changes is diagonal, and permutation symmetry makes its diagonal scalar. But (5) differs at \(e_1\) and \((e_1+e_2)/\sqrt2\). Thus \(K\) is not an ellipsoid, and the metric obtained for small nonzero \(p\) is non-Euclidean.

We additionally check that \(K\) is not merely a ball for the newly designed metric. Take \(p=t e_1\), with small positive \(t\), and write \(R=1+\eta\). By the exact axial chord,
\[
b_p(e_1)^2=R^2-t^2.
\tag{6}
\]
In the plane spanned by \(e_1,e_2\) the radial function is \(1+\eta(\cos^4\theta+\sin^4\theta)\). At the upper axial point \(x=R e_2\), its graph in the \(e_1\) coordinate has horizontal tangent. The curvature there is
\[
\kappa=\frac{R-\rho''(\pi/2)}{R^2}
=\frac{R+4\eta}{R^2};
\]
this follows directly by differentiating the planar radial parametrization (or its graph at the horizontal tangent), since \(\rho'(\pi/2)=0\) and \(\rho''(\pi/2)=-4\eta\). Its height at \(e_1\)-coordinate \(t\) is \(R-\kappa t^2/2+o(t^2)\). The lower endpoint has opposite height by the coordinate reflection in \(e_2=0\). Consequently
\[
b_p(e_2)^2=R^2-R\kappa t^2+o(t^2).
\tag{7}
\]
Since \(R\kappa=1+4\eta/R>1\), the values in (6)–(7) are different for all sufficiently small \(t>0\). Yet \(K\) has equal original axial radii \(R\). Therefore \(B_p\) is not a dilate of \(K\). Both bodies are origin symmetric, so a metric ball equal to \(K\) would have to be centered at 0 (the center of a bounded centrally symmetric body is unique). Hence \(K\) is not a ball in the new norm. This verifies the stronger nontrivial example claimed in the theorem.

## 4. Necessary profile criterion and scope

The construction also gives the following direct characterization for a prescribed body and points, with no regularity hypothesis apart from convexity and interiority. Put \(P_p(u)=r_p(u)r_p(-u)\). An origin-symmetric norm unit ball \(B\) makes a given interior point \(p\) equiproduct if and only if its radial function is \(c \sqrt{P_p}\) for some positive constant \(c\); thus such a norm exists exactly when the positive even radial function \(\sqrt{P_p}\) is convex as a radial body. The norm is unique up to scale. Two or more prescribed points can be made equiproduct simultaneously exactly when their profiles \(P_p\) are pairwise positively proportional and one such radial body is convex. This follows immediately from (4) with arbitrary unit-ball radius; it does not assert the convexity condition for nonsmooth \(K\) or large translations. For centrally symmetric \(K\), opposite points have identical profiles and the positive-curvature small-displacement argument above ensures the condition.

We change the norm rather than attempting a counterexample in a Euclidean plane. The usual Euclidean two-point rigidity is therefore unaffected. The original Question 7.7.4 is answered by the planar case, with the all-dimensional family being a strengthening. No claims about the maximum number of equiproduct points in a prescribed norm or about all possible convex curves are made.

## 5. Source

Árpád Kurusa, *Metric Characterizations of Projective-Metric Spaces*, in Athanase Papadopoulos (ed.), *Surveys in Geometry II*, Springer, 2024, pp. 225–256, DOI https://doi.org/10.1007/978-3-031-43510-2_7 . Direct printed pp. 230, 250–251 give the Minkowski metric/indicatrix definition, the equiproduct definition, and the literal Open Question 7.7.4. Full-text indexed reproduction: https://dokumen.pub/surveys-in-geometry-ii-2024nbsped-3031435095-9783031435096.html . The publisher bibliographic record confirms the chapter and page range. Its preceding discussion credits classical Euclidean power-of-a-point rigidity, which is not generalized here to non-Euclidean metrics.

The exact construction was independently checked, and current and archival literature searches found no matching result in the stated scope.