# Soltan's translated-boundary problem in \(C^{1,1}\): measurable curvature gluing and forward Gauss integration

## Abstract

We extend the \(C^2\) result for Soltan's Problem 8.11 to all line-free convex solids with locally \(C^{1,1}\) boundary in dimensions \(n\ge4\), without assuming strict convexity or any curvature lower bound. The Gauss map is locally Lipschitz, so almost every normal in the open strict recession-dual domain is attained at a twice-differentiable positive-curvature point. Measurable cross-restriction compatibility on these good normals suffices for the rational three-hyperplane gluing argument. At arbitrary almost-everywhere differentiability points with possibly singular second form, translated intersection hyperplanarity then identifies that form as a nonnegative multiple of the common quadratic restriction wherever the latter is positive definite. Composing the *forward* Gauss map with the reference quadric immersion gives a Lipschitz map whose derivative is scalar almost everywhere; weak derivative commutation makes the scalar constant. A component-continuation argument gives the full quadric, without passing through an inverse Gauss map that could have a singular derivative. The arbitrary nonsmooth case and the unbounded three-dimensional case remain outside the theorem.

## 1. Statement

**Theorem.** Let \(n\ge4\), and let \(K_1,K_2\subset\mathbb R^n\) be closed full-dimensional line-free convex solids. Assume each boundary is a locally \(C^{1,1}\) hypersurface, that is, locally a graph with continuously differentiable defining function whose gradient is locally Lipschitz. Suppose
\[
              \partial K_1\cap(a+\partial K_2)
\]
is contained in an affine hyperplane for every \(a\) such that \(K_1\ne a+K_2\). Then \(K_1,K_2\) are homothetic convex quadric solids. In fact they are both ellipsoids with the same underlying quadratic form, both convex sides of elliptic paraboloids with common transverse quadratic form up to scale and common axis, or both convex sides of sheets of two-sheeted elliptic hyperboloids with the same Lorentz-signature quadratic form. A negative homothety is allowed when the sheets or axes are opposite.

This is the literal hypothesis in Problem 8.11 of Soltan's *Classes of homothetic convex sets*, Extracta Math. 39 (2024), 135–171, printed p.158, restricted here to \(C^{1,1}\) boundaries and \(n\ge4\). The author text is https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf . Theorem 8.9 there credits Goodey's complete compact-body result (all \(n\ge3\)); Theorem 8.10 addresses the already-known-homothetic single-body case. Neither is claimed new. Our preceding \(C^2\) manuscript [P] gives the smooth argument and proves the precise algebraic gluing lemma and reference immersions. We use those formulas, extend the gluing to almost-everywhere data, and replace inverse-Gauss integration by a forward Gauss map argument. The latter is important because an inverse Gauss map of a \(C^{1,1}\) convex boundary need not be Lipschitz, or even single-valued on exceptional normals.

For clarity, write \(A_T=P_TA|_T\) for the symmetric operator on a subspace \(T\) associated to the restriction of an ambient symmetric form \(A\). All references to positive definiteness and inverses of restrictions are on that subspace.

## 2. Almost-everywhere positive points in normal space

The outward unit normal map \(\nu:\partial K\to S^{n-1}\) of a locally \(C^{1,1}\) convex hypersurface is locally Lipschitz. In a local graph chart this follows from the usual formula normalizing \((\pm\nabla f,\mp1)\), and the chart and its inverse projection are locally Lipschitz. Rademacher's theorem therefore gives almost-everywhere differentiability in the graph coordinates. More precisely, outside a set of surface measure zero the graph gradient is differentiable; its derivative is a symmetric matrix by the twice-differentiability theorem for convex functions or the usual almost-everywhere Hessian of a \(C^{1,1}\) graph. Its quadratic form has the appropriate semidefinite sign given convexity. This implies the second-order Taylor expansion of the graph at the point: integrate the differentiability expansion of its gradient along each short segment. In coordinates with tangent plane horizontal and outward normal upward, the boundary graph lies below the tangent plane and has expansion
\[
                   h(z)=-\tfrac12 B(z,z)+o(|z|^2)
 \tag{1}
\]
at the point (taken as the origin), where \(B\) is the positive semidefinite second form computed from \(D\nu\) in the horizontal tangent plane. At arbitrary orientation this gives the invariant relation for nearby boundary points \(x+\Delta\):
\[
      \langle \nu(x),\Delta\rangle
       =-\tfrac12 B_x(P_{\nu(x)^\perp}\Delta,
                     P_{\nu(x)^\perp}\Delta)+o(|\Delta|^2).
 \tag{2}
\]
At such a point the derivative \(D\nu_x\) as an operator on the tangent space is precisely the self-adjoint operator associated to \(B_x\). These assertions follow directly from the local graph normal formula; the horizontal graph coordinates have derivative the identity on the tangent plane at the chosen origin. The set where the graph gradient lacks this derivative has surface measure zero because the graph charts are Lipschitz. We call a point with the second expansion and derivative as above a *regular jet point*, without implying smoothness on a neighborhood.

Let \(R=\operatorname{rec}K\) be the pointed recession cone of a line-free convex solid. Its strict negative dual has nonempty interior:
\[
          U_K=\{u\in S^{n-1}:u\cdot r<0
                           \text{ for every }0\ne r\in R\}.
\]
If \(R=\{0\}\) take all of the sphere. Otherwise nonemptiness and openness follow by strict separation of zero from the compact convex hull of unit recession directions, as in [P, Section 5]. For every \(u\in U_K\), the support maximum \(h_K(u)\) is finite and attained. Indeed an unbounded sequence \(x_j\in K\) with \(u\cdot x_j\) bounded below would have a subsequential normalized escape direction \(r\in R\cap S^{n-1}\) with \(u\cdot r\ge0\), contradiction. The fact that the normalized limit is a recession direction is elementary convexity/closedness (first take a ray from an interior point along finite segments to the sequence, then from any point by a limiting convex combination). Thus no maximizing sequence escapes and closedness gives attainment. At every smooth (in particular \(C^1\)) supporting point the outward normal is the support normal \(u\).

Let \(Z\subset\partial K\) be the union of points that are not regular jet points and of regular jet points where \(\det D\nu=0\). The image \(\nu(Z)\) has sphere area zero. For the first set this is the Lipschitz null-set property on a countable cover of relatively compact graph charts. For the second set use the Lipschitz area formula separately on those charts: the tangential Jacobian of \(\nu\) vanishes there, so the image has measure zero. (The corresponding subsets can be taken Laplace/Rademacher measurable; the area formula yields outer measure zero for their null images.) Since the Gauss image contains \(U_K\), for every \(u\in U_K\setminus\nu(Z)\) there exists a supporting point with regular jet and positive definite second form, because its second form is nonnegative and has nonzero determinant.

That supporting point is unique. If two different points lie in the same support face, their connecting segment lies on the boundary, and for the regular jet point at one endpoint the segment gives a nonzero tangent direction on which the second form is zero by (2), contradicting positive definiteness. Thus we have a well-defined positive form \(B(u)\) on \(u^\perp\) for a full-area subset \(U_K^*\subset U_K\) of good normals, realized by a unique supporting point. No continuity of this form is asserted. In particular the subset is dense in \(U_K\). The construction applies separately to both bodies. Write \(U_i,U_i^*\) for their domains and \(B_i(u)\) for the good-normal second forms.

## 3. Transverse intersections at regular jet points

Take regular jet points \(x\in\partial K_1\), \(y\in\partial K_2\), with outward normals \(u,v\) not parallel. Translate the second body so \(y\) coincides with \(x\). The boundaries are \(C^1\), so transverse intersection is a \(C^1\) submanifold of dimension \(n-2\) tangent to \(W=u^\perp\cap v^\perp\), by the implicit function theorem. The solids cannot be coincident after this translation at such normals. By the hypothesis the local submanifold lies in a hyperplane with nonzero normal \(N=\alpha u+\beta v\), since the plane is perpendicular to \(W\). For each \(X\in W\) a \(C^1\) curve in the intersection has expansion \(\gamma(t)=x+tX+o(t)\). Applying (2) to the first boundary and to the translated second gives
\[
    \langle u,\gamma(t)-x\rangle
         =-\tfrac12 t^2 B_x(X,X)+o(t^2),\qquad
    \langle v,\gamma(t)-x\rangle
         =-\tfrac12 t^2 C_y(X,X)+o(t^2).
\]
Indeed the projected displacements are \(tX+o(t)\). No second derivative of the intersection curve is needed. Since \(N\cdot(\gamma(t)-x)=0\) exactly, divide by \(-t^2/2\) and let \(t\to0\), obtaining \(\alpha B_x(X,X)+\beta C_y(X,X)=0\) for every \(X\in W\). Polarization gives the bilinear identity.

If both normal points are good (positive definite shape), the two restricted forms are strictly positive proportional, as in [P, Section 3]. If only the second point is good, then still \(\alpha\ne0\), since otherwise the positive form \(C_y|_W\) could not have a zero multiple by the nonzero \(\beta\). Hence
\[
            B_x|_W \text{ is a nonnegative scalar multiple of } C_y|_W .
 \tag{3}
\]
The multiplier may vanish. This weaker version will be used for arbitrary regular jet points of the first body, and its symmetric counterpart for the second.

## 4. Measurable version of the two-family compatibility lemma

We need the following exact slight weakening of [P, Lemma 2]. Let \(U,V\) be nonempty open sets of unit normals, \(U^*,V^*\) full-area subsets, and \(B(u),C(v)\) positive forms on the respective hyperplanes for each of those good normals. Suppose their restrictions are proportional for every nonparallel pair \(u\in U^*,v\in V^*\). Then there is a single ambient symmetric form \(A\) such that for all \(v\) in a full-area subset \(V'\subset V^*\),
\[
              C(v)=d(v)A|_{v^\perp},\qquad d(v)>0.
 \tag{4}
\]
The analogous statement holds for all \(u\in U^*\) (indeed throughout that good set), with \(B(u)=c(u)A|_{u^\perp}\), \(c(u)>0\). In particular \(A\) has positive index at least \(n-1\). We verify the modification, without assuming either form family continuous on its good set.

Choose independent \(v_1,v_2,v_3\in V^*\); this is possible since \(V^*\) has full area in an open set and proper linear subspaces have sphere area zero. Choose \(u_*\in U^*\) not in their linear span (same reason), and construct in the affine chart of \(u_*\) the rational reconstruction \(R(u)\) from [P, Section 2.1]: put \(W_j(u)=u^\perp\cap v_j^\perp\). Normalize on \(W_1\) to \(C(v_1)\), and obtain the other positive scales by evaluating on nonzero rational vectors of \(W_1\cap W_j\), a subspace of dimension \(n-3\ge1\). The three resulting restrictions determine at most one quadratic form, since a difference vanishing on three distinct hyperplanes is zero. Solve the linear equations by a square submatrix nonsingular at \(u_*\); this gives rational coefficients for \(R(u)\). The remaining equations are rational identities on the good set \(U^*\) near \(u_*\), of full area in a neighborhood, since there they hold for the normalized \(B(u)\). Thus they are identities of rational functions: after clearing denominators a polynomial vanishes on a positive-measure set in an affine coordinate chart and hence vanishes identically (nonzero real polynomials have zero sets of Lebesgue measure zero). The affine chart from unit normals is smooth with locally nonzero Jacobian, so a full-area subset yields a positive-measure subset in that chart. Consequently on its dense generic domain \(\mathcal D\) the rational form satisfies in particular
\[
                         R(u)|_{W_1(u)}=C(v_1)|_{W_1(u)}.
 \tag{5}
\]
Here \(\mathcal D\) is the complement of finitely many polynomial zero conditions in the same chart, together with its chart complement, exactly as in [P]. Its complement has sphere area zero. No positivity of \(R\) beyond (5) is yet implied.

Fix \(v\in V^*\). As in [P, Section 2.2], the \(2\times2\) minors expressing proportionality of \(R(u)\) and \(C(v)\) on \(u^\perp\cap v^\perp\) are rational in \(u\) in compatible rational frames. They hold on \(U^*\) near \(u_*\), off the minor and parallel exceptions, so are rational identities by the same measure-zero-polynomial argument. Since \(R\) itself is continuous on \(\mathcal D\) and \(C(v)\) is a single fixed form, continuity of the intersection subspaces gives proportionality for all \(u\in\mathcal D\) not parallel \(v\); no continuity in \(v\) is needed. If \(v\in V^*\cap\mathcal D\), let \(u\to v\) along each tangent direction \(a\in v^\perp\). Exactly as in [P, Eq. (7)], this gives proportionality of \(R(v)\) and \(C(v)\) on every hyperplane \(v^\perp\cap a^\perp\) of \(v^\perp\). Diagonalize \(R(v)\) in a \(C(v)\)-orthonormal basis: every pair of basis eigenvectors fits in such a hyperplane (dimension of \(v^\perp\) at least three), so all eigenvalues equal. Thus \(R(v)=\eta(v)C(v)\), and \(\eta(v)>0\) by (5). In particular no assertion across poles of \(R\) is necessary.

For any distinct nonparallel \(v,w\in V^*\cap\mathcal D\), the rational cross identity with fixed \(w\) evaluated at \(u=v\) now yields internal proportionality of \(C(v),C(w)\) on their intersecting hyperplanes. Work for the moment only on this full-area good subset. Fix one \(v_0\) therein and, excluding its parallel directions, normalize all forms on the intersection with \(v_0^\perp\) to \(C(v_0)\). Two normalized forms agree on their mutual intersection: internal proportionality holds there, and evaluating on a nonzero vector in the triple intersection with \(v_0^\perp\) forces scalar one. Choose three independent normals \(w_1,w_2,w_3\) from those normalized forms and glue the ambient quadratic form from them exactly as in [P, Section 2.3]: coefficients on two hyperplanes determine all except one product of their defining linear functions; the third hyperplane determines that remaining coefficient because the difference from its form vanishes on two distinct linear hyperplanes within it. The resulting \(A\) agrees with those three forms. At any other good normal for which their three restrictions in its hyperplane are distinct nonzero hyperplanes, the difference vanishes on all three and hence is zero. These excluded linear spans have area zero. We obtain (4) on a full-area subset \(V'\) of \(V\) (contained in \(V^*\)), with strictly positive scale and positive definite restrictions at those normals. This conclusion alone suffices.

Finally for any \(u\in U^*\), fix \(B(u)>0\). Its restrictions on \(u^\perp\cap v^\perp\) for \(v\in V'\) are proportional to those of \(A\). The minor identities are polynomial or rational in the projected normal \(a=P_{u^\perp}v\). They extend to all hyperplanes of \(u^\perp\). To justify extension even without an open set of good \(v\), either use density of \(V'\) in \(V\) and continuity of the restriction identities with the fixed forms \(A,B(u)\), or note that the resulting identities hold on dense directions from the nonempty open projection of the cone over \(V\). Then clear denominators on a rational coordinate chart. Thus the diagonalization argument with the positive form \(B(u)\) gives \(A|_{u^\perp}=\eta B(u)\). The scalar is positive, since \(A\) is positive on any nonzero vector of \(u^\perp\cap v^\perp\) for a nonparallel \(v\in V'\). This proves the claimed statement for \(U^*\), and (4) was enough on \(V'\). The matrix \(A\), being positive on a full hyperplane, has positive index at least \(n-1\). This completes the measurable gluing assertion. Notice that only identities with one fixed second form at a time were analytically continued; we never assumed the measurable families were analytic.

Apply this to the good forms of Section 2, using Section 3 for cross compatibility. We get one such \(A\). We thus know of a positive-curvature regular jet point on each body whose normal belongs to the open set
\[
                       \Omega_A=\{u\in S^{n-1}: A_{u^\perp}>0\}.
 \tag{6}
\]
Moreover there are full-area subsets of each strict dual normal domain whose good forms are positive multiples of the appropriate restriction of \(A\).

## 5. The shape at almost every point over a positive normal restriction

Fix either body, and a regular jet point \(x\) on its boundary whose normal \(u\) belongs to \(\Omega_A\). Its second form \(B_x\) is semidefinite, possibly zero or singular. For every good normal \(v\) of the other body from the full-area subset with positive representation (4) or its counterpart on \(U^*\), equation (3) holds whenever \(v\) is not parallel \(u\). Consequently \(B_x|_{u^\perp\cap v^\perp}\) is proportional to \(A|_{u^\perp\cap v^\perp}\), allowing zero multiple. Since \(A_{u^\perp}>0\), we can use exactly the fixed-form restriction extension of Section 4, continuing the minor identities from the dense full-area subset of the other strict-dual normal domain to all hyperplanes of \(u^\perp\). The diagonalization fact gives
\[
                          B_x=c(x) A_{u^\perp},\qquad c(x)\ge0 .
 \tag{7}
\]
This holds at almost every boundary point with normal in \(\Omega_A\), by Section 2. The value \(c(x)\) can be taken measurable and locally bounded there, since it is the trace of \(B_x\) divided by the positive trace of \(A_{u^\perp}\); on small compact neighborhoods the denominator is bounded away from zero and the normal derivative locally essentially bounded. At the chosen positive regular jet point \(c(x)>0\).

This argument explains why zero-curvature pieces cause no obstruction in what follows. We do not require \(c>0\) almost everywhere a priori and we do not try to take an inverse of \(B_x\) on its potentially singular set.

## 6. Lipschitz forward Gauss integration

The matrix \(A\) has positive index at least \(n-1\), so its possible inertias are as in [P, Section 4]. On \(\Omega_A\) define the same reference immersion \(X_A\):
- if \(A\) is invertible, put \(s(u)=\sqrt{|u^t A^{-1}u|}>0\), \(X_A(u)=A^{-1}u/s(u)\);
- if \(A\) has rank \(n-1\) and is positive semidefinite, fix a unit \(e\in\ker A\), \(F=e^\perp\), put \(t(u)=u\cdot e\ne0\) and \(z(u)=(A|_F)^{-1}P_Fu/t(u)\), then \(X_A(u)=z(u)-\tfrac12 z(u)^t A z(u)e\).

The nonvanishing of these denominators and exact derivatives were proved in [P]; explicitly in the invertible case
\(\det A\;u^t A^{-1}u=\det A_{u^\perp}>0\), and differentiating the formula gives the image of \(DX_A\) in \(u^\perp\) and \(P_{u^\perp}A DX_A=I/s\). In the singular case \(t\ne0\) precisely when the restriction is positive definite, and differentiating \(A X_A+e=u/t\), together with the paraboloid level equation, gives \(P_{u^\perp}A DX_A=I/t\) and tangential image. Thus
\[
                  DX_A(u)=d(u)^{-1}(A_{u^\perp})^{-1},
       \quad d(u)=s(u)\text{ or }t(u).
 \tag{8}
\]
These smooth formulas are valid locally on the whole open \(\Omega_A\).

On each body choose the connected component \(M\) of the open boundary subset \(\nu^{-1}(\Omega_A)\) containing the positive regular jet point identified above. This is a nonempty open hypersurface patch, possibly unbounded. Define on it the **forward** map
\[
                            Y(x)=X_A(\nu(x)).
\]
It is locally Lipschitz because \(\nu\) is locally Lipschitz and \(X_A\) smooth on \(\Omega_A\). At regular jet points, \(D\nu_x=B_x\) as a tangential operator, so (7) and (8) give
\[
                         D_x Y=\mu(x) I_{u^\perp},
                         \qquad
                         \mu(x)=c(x)/d(u),\quad u=\nu(x).
 \tag{9}
\]
This is an equality of linear maps into the ambient space, with the identity referring to the inclusion of the common tangent space \(u^\perp\). It holds at almost every point of \(M\), and at our chosen positive regular jet point as well. No problem occurs when \(c(x)=0\).

We show directly that \(\mu\) is constant almost everywhere on connected \(M\) and \(Y(x)=\mu_0 x+b'\) throughout. Use a local graph chart \(r\mapsto x(r)\) on an open box in \(\mathbb R^{n-1}\), whose fixed linear projection \(L\) to the base satisfies \(Lx(r)=r\) (a translation, if needed, does not affect derivatives). The Lipschitz map \(G(r)=L Y(x(r))\) has weak derivative matrix \(D G=\mu(x(r))I_{n-1}\) almost everywhere by (9), the chain rule for locally Lipschitz functions at differentiability points, and the identity \(L D x=I\). One can also derive this pointwise at every regular jet point using the explicit normal-chart derivative; these comprise full measure in the chart. In distributions, for each coordinate index \(j\) choose an index \(i\ne j\), which is possible since the chart dimension is at least two. Then
\[
       \partial_j\mu
           =\partial_j\partial_i G_i
           =\partial_i\partial_j G_i=0
\]
on the chart, because the off-diagonal derivative \(\partial_j G_i\) vanishes almost everywhere and hence weakly. Thus all distributional derivatives of the locally bounded \(\mu\) vanish, implying it equals a constant almost everywhere on a connected box (e.g. convolve with a smooth approximate identity on smaller boxes). Substituting into (9) in full graph coordinates gives \(D_r(Y(x(r))-\mu_0 x(r))=0\) weakly. The two maps are Lipschitz, so their difference is constant on the box, pointwise by continuity. On overlaps of these local representations the constants \(\mu_0\) cannot differ: otherwise \(x\) would be constant on a nonempty open chart overlap, impossible for a hypersurface. The translations \(b'\) then also agree. Connectedness gives one global scalar and vector:
\[
                           X_A(\nu(x))=\mu_0 x+b'\quad(x\in M).
 \tag{10}
\]
The scalar is nonzero. At the chosen positive regular jet point the derivative exists and (9) gives \(\mu(x)>0\) in the invertible case and \(\mu(x)\ne0\) in the singular case. Differentiating the pointwise identity (10) at that point shows \(\mu_0=\mu(x)\). Even if the point lies in an exceptional set for the almost-everywhere integration, this is valid because the derivative at that point exists by its selection. Rearranging,
\[
                       x=\lambda X_A(\nu(x))+b,\qquad
                        \lambda=1/\mu_0\ne0.
 \tag{11}
\]
The scalar has positive sign when \(A\) is invertible; in the singular case its sign matches the nonzero \(t\) on this connected component.

## 7. Global propagation and classification

We finish directly, without requiring continuity of curvature. The full boundary of each line-free convex solid is connected by the recession-radial argument of [P, Section 5], which uses only closed convexity, a fixed inner point, and pointed recession. In detail, its radial parameterization is continuous on the unit sphere minus the unit recession cone, using the continuous sublinear gauge that vanishes exactly in recession directions. If the recession cone is nonzero pointed, any direction outside it connects to a fixed negative recession direction by normalizing their joining segment, which stays outside the cone by separation, and never passes through zero. If there is no recession direction the radial domain is the whole sphere. Thus the boundary is connected.

We show \(M\) from Section 6 is closed in that boundary. Let \(x_j\in M\) converge to a finite boundary point \(x\). By \(C^1\) regularity, \(u_j=\nu(x_j)\to u=\nu(x)\). In the invertible case if \(s(u_j)\to0\) along a subsequence, \(X_A(u_j)=A^{-1}u_j/s(u_j)\) becomes unbounded in norm (since the numerator is bounded away from zero). This contradicts (11) with fixed nonzero \(\lambda\). Hence \(s(u)>0\). The restrictions \(A_{u_j^\perp}\) were positive definite and converge in local orthonormal frames to the positive semidefinite \(A_{u^\perp}\); its determinant is nonzero by the cofactor identity for \(s(u)>0\). Thus \(u\in\Omega_A\). In the singular case, if \(t(u_j)\to0\), the transverse component \(z(u_j)=(A|_F)^{-1}P_Fu_j/t(u_j)\) of \(X_A(u_j)\) is unbounded, again contradiction. Thus \(t(u)\ne0\), i.e. \(u\in\Omega_A\).

In either case, \(x\) belongs to the open subset \(\nu^{-1}(\Omega_A)\); a small connected boundary chart contained in that open subset and meeting \(M\) along the sequence shows \(x\) lies in the same component \(M\). Hence \(M\) is closed as asserted, and since it is nonempty open in the connected full boundary, it is the full boundary. Formula (11) therefore holds everywhere for both bodies, sharing the same ambient form \(A\).

For invertible \(A\), the reference \(X_A(u)\) is on the ellipsoid \(z^t A z=1\) if \(A>0\), or the quadric \(z^t A z=-1\) with two elliptic hyperboloid sheets if \(A\) has inertia \((n-1,1)\). For singular \(A\) it lies on the genuine paraboloid \(\tfrac12 z^t A z+e\cdot z=0\). By (11) the full boundary of each body lies in a fixed translated dilate of such a reference level, within a single connected component. It is relatively open there: a \(C^1\) embedded hypersurface included in a regular hypersurface of the same dimension has tangent inclusion and hence equality, and local manifold coordinates give relative openness by the inverse function theorem. It is also relatively closed, being the boundary of a closed set. It follows that it equals the entire connected level component. The unique convex side of this component is the original solid (the interior of a full-dimensional convex closed set is connected and is an entire complementary component of its boundary; the competing side here is nonconvex). These facts and the sign cases are fully verified in [P, Section 6]. Since the two forms \(A\) are the same, the two solids are translates and nonzero scalar multiples of the same reference convex solid; in the two-sheeted hyperboloid case choosing the other sheet is effected by a negative scalar. This proves the claimed homothety and the theorem.

## 8. Scope

The key regularity input is the locally Lipschitz forward Gauss map, which gives the area-formula good normal set and converts the scalar derivative identity into a weak-derivative equation without any uncontrolled singular part. We expressly do not claim that the argument works for merely \(C^1\) or nonsmooth boundaries, where a continuous Gauss map can have a singular distributional derivative. We do not assert the arbitrary unbounded \(n=3\) case, because the cross-intersection of two normal hyperplanes is then one-dimensional and proportionality carries no second-form information.

## References

[P] B. Stone, *Hyperplanar intersections of translated convex boundaries: Soltan's Problem 8.11 for every \(C^2\) pair in dimensions at least four*, January 2, 2027. Companion proof, Lemma 2 and Sections 4–6. Immutable parent: https://github.com/blakestone-x/math/blob/2bf73a099fe947cab639505b8f22b712246c617f/Geometry/Soltan-Problem811-TranslatedBoundaryHyperplanarity-C2ConvexSolids-AllDimensionsAtLeastFour-ProjectiveCurvatureGluing-20270102/proof.md .

[S] V. Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, DOI 10.17398/2605-5686.39.2.135; actual Theorems 8.9–8.10 and Problem 8.11, pp.157–158. https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf.

Standard inputs are Rademacher differentiation and the Lipschitz area formula in charts, differentiability of a locally Lipschitz graph gradient and its second-order Taylor consequence, convex separation/recession geometry, and commutation of weak derivatives. The new steps are the full-area modification of the cross-form theorem and forward Gauss scalar integration, with all geometric continuation and sign details given above.

## Verification and prior scope receipt

The integrated mathematical baseline (27,927 bytes) received independently reconstructed cold HARD passes from director/root, prior, combinatorics and discovery. The checks covered the area-formula good-normal entry, regular-jet cross compatibility, rational identities on full-measure sets, Lipschitz forward Gauss map and weak-derivative scalar constancy, and global clopen continuation. Final changes supply the exact immutable C² parent pin and this receipt only. The current source gate inspected Soltan's literal 2024 Problem 8.11 and earlier compact Goodey / single-homothetic-pair theorems; current exact C1,1 searches and fresh dual-ranked prior screening found no matching result in WRS 14,045 and AIRR 5,391 records. No merely C¹ or unbounded three-dimensional claim is made. Scoped prior screening is not exhaustive priority or external peer review.
