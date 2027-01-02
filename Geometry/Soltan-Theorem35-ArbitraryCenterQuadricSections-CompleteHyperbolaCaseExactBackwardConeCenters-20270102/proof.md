# The all-hyperbola case of central quadric section rigidity: full extension of Soltan's Theorem 3.5 and exact classification of exceptional centers

January 2, 2027. All dimensions, arbitrary convex solids, no regularity assumption. Based on the [immutable Problem 7.1 rank-free conic graph proof](https://github.com/blakestone-x/math/blob/f3d26df4a8cf49e42ff061da213f16d717384ab0/Geometry/Soltan-Problem71-ClosedOrthogonalProjectionQuadrics-FullConvexSolidClassification-RankFreeConicSupportRigidity-20270102/proof.md) and [immutable connected/local Problem 3.1 proof](https://github.com/blakestone-x/math/blob/c21cb78df71c9b1ac1cc500bb5885b83dc0c4a8b/Geometry/Soltan-Problem31-ConnectedLocalQuadricRigidity-CompletePlanarFacetExceptionClassification-20270102/proof.md).

## 1. Primary source and result

V. Soltan, *Characteristic properties of ellipsoids and convex quadrics*, Aequationes Math. 93 (2019), 371–413, [DOI 10.1007/s00010-018-0620-1](https://doi.org/10.1007/s00010-018-0620-1), [author full text](https://www.researchgate.net/publication/329744219_Characteristic_properties_of_ellipsoids_and_convex_quadrics_Aequationes_Math_93_2019_no_2_371-413), Section 3.2, Theorem 3.5, proves that if \(K\subset\mathbb R^n\) is a convex solid, \(n\ge3\), \(p\in\mathbb R^n\), and all proper two-dimensional sections of \(\partial K\) through \(p\) are convex quadric curves, then \(K\) is a solid convex quadric or a convex cone with apex \(p\), provided at least one of those sections is not a branch of hyperbola. The survey explicitly asks, immediately after the theorem, whether that proviso can be removed. The established theorem is attributed to Soltan's 2014 chapter *Characterizations of convex quadrics in terms of plane quadric sections, midsurfaces, and shadow-boundaries*, Springer Proc. Math. Stat. 90 (2014), 79–110, [DOI 10.1007/978-3-319-07755-0_4](https://doi.org/10.1007/978-3-319-07755-0_4). The earlier case \(p\in\partial K\) is credited in the survey to its reference [104], Soltan's 2012 chapter *Convex quadrics and their characterizations by means of plane sections*, [DOI 10.1007/978-1-4614-4559-3_12](https://doi.org/10.1007/978-1-4614-4559-3_12), Theorem 6. We explicitly preserve those attributions.

As usual, a convex solid is a proper closed full-dimensional convex set, possibly unbounded, and a proper plane section meets both its interior and boundary. We use the source's full convex-quadric convention (including degenerate quadrics and cylinders).

**Theorem 1 (complete all-hyperbola classification).** Let \(K\subset\mathbb R^n\), \(n\ge3\), be a convex solid and \(p\in\mathbb R^n\). Suppose every two-dimensional affine plane through \(p\) that properly intersects \(K\) meets \(\partial K\) in a branch of a nondegenerate hyperbola. Then there is an invertible affine coordinate change taking \(K\) to the line-free solid sheet
\[
\mathcal H=\{(u,t)\in\mathbb R^{n-1}\times\mathbb R:t\ge\sqrt{1+|u|^2}\}.
\tag{1}
\]
In these coordinates the point \(p\) lies in the backward Lorentz cone
\[
-\mathcal C=\{(u,t):t\le-|u|\},\qquad
\mathcal C=\{(u,t):t\ge|u|\}.
\tag{2}
\]
Conversely, every pair \((\mathcal H,p)\) with \(p\in-\mathcal C\) has exactly the stated all-hyperbola section property.

**Corollary 2 (full Theorem 3.5 without the proviso).** For every \(K,p\) as above, all proper two-dimensional boundary sections through \(p\) are convex quadric curves if and only if \(K\) is a solid convex quadric or is a convex cone with apex \(p\). Indeed the source's theorem covers all cases admitting a non-hyperbolic proper section; Theorem 1 covers the remaining case. The converse is the classical proper-section property for convex quadrics, and for a cone with apex \(p\) every proper central plane section is a planar convex cone.

The all-hyperbola case is genuinely nonempty: e.g. the affine center \(p=0\) of the algebraic hyperboloid underlying (1) satisfies (2), even though it is outside the convex solid (1). Our theorem does not confuse this algebraic center with an interior point. It also supplies the exact set of all such points, not merely the existence of a quadric.

The proof is based on the rank-free conic graph lemma in the companion proof of Problem 7.1 and the nonlinear arc continuation/convex branch selection in the companion Problem 3.1 proof. The classical arc-propagation technique itself is credited to Soltan 2012, Theorem 6. The new issue for an exterior center is to construct a genuine quadric patch without a bounded central plane section, and to propagate it through all visible, rear, and tangent radial directions. The projective vertical-fiber method does this directly.

## 2. Preliminary observations and projective vertical fibers

There is always a proper two-plane through \(p\): take an interior point and a boundary point not causing a dimension obstruction, span them together with \(p\), and extend the affine span to a two-plane if its dimension is smaller. Thus the quantified property is not vacuous.

For the structural part of Theorem 1, the known interior-point theorem already covers \(p\in\operatorname{int}K\) (Soltan 2019 Theorem 3.2, building on his 2008 paper). The boundary-centered theorem with \(p\in\partial K\) is also established in the 2012 chapter, Theorem 6, and the cone-with-apex possibility has non-hyperbolic proper sections, so cannot occur here. We give a direct projective proof for both \(p\notin K\) and \(p\in\partial K\), to make the mechanism in the missing all-hyperbola regime explicit.

Translate \(p\) to zero. A key consequence of the all-hyperbola hypothesis is:

\[
\text{No line through zero contains a nontrivial line segment of }\partial K.
\tag{3}
\]
Indeed such a segment lies in a central two-plane that also contains an arbitrary interior point of \(K\) off the line. This plane is proper because it contains both interior and boundary points, and its boundary section cannot be a nondegenerate hyperbola branch, which contains no line segment.

In a halfspace \(x_n>0\) use the projectivity
\[
\Phi(x)=(y,z)=\left(\frac{x'}{x_n},\frac1{x_n}\right),\qquad
\Phi^{-1}(y,z)=\frac{(y,1)}{z},\quad z>0.
\tag{4}
\]
This is a smooth projective diffeomorphism between the indicated positive halfspaces. It preserves convexity of sets there: it carries segments to segments with positive denominators, or explicitly, a convex combination of two projective images corresponds to a positive reweighted convex combination of their preimages. It also carries boundary and interior, locally in these open halfspaces, to boundary and interior. Every central two-plane not lying in \(x_n=0\) corresponds to the vertical two-plane over an affine line \(L\subset\mathbb R^{n-1}\): its original linear span is that of \((y,1)\) for \(y\in L\). The transformation of planar homogeneous coordinates is invertible, so a nondegenerate planar hyperbola is transformed into a nondegenerate conic (possibly an ellipse or parabola in the new finite chart). In particular, any genuine finite convex or concave graph arc of its image is an irreducible conic graph with nonzero curvature.

Take the transformed convex set
\[
K'=\Phi(K\cap\{x_n>0\})\subset\{z>0\},
\]
when the positive chart contains the interior of \(K\). This set is closed relative to \(z>0\), has nonempty interior, and its interior is precisely \(\Phi(\operatorname{int}K\cap\{x_n>0\})\). The projection
\[
D=\{y:\text{there is a }z>0\text{ with }(y,z)\in\operatorname{int}K'\}
\tag{5}
\]
is nonempty, open and convex. For \(y\in D\), the vertical fiber of \(K'\) contains a nonempty interior interval (indeed some interior point). Define
\[
f_-(y)=\inf\{z:(y,z)\in K'\},\qquad
f_+(y)=\sup\{z:(y,z)\in K'\}.
\tag{6}
\]
Here \(0\le f_-<f_+\le+\infty\), and \(f_-\) is finite convex on \(D\). This follows by taking convex combinations of points with their heights approaching the two infima. Whenever \(f_+\) is finite throughout \(D\), it is finite concave by the analogous supremum argument. In these cases both finite functions are continuous on \(D\). A finite positive fiber endpoint is attained by relative closedness in \(z>0\), and is a boundary point. Conversely a boundary point in a fiber whose angular coordinate belongs to \(D\) must be one of its endpoints: every interior point of the vertical fiber is a full-dimensional interior point of \(K'\), because the fiber contains some full-dimensional interior point and every point of its open interval can be written as a strict convex combination of that point and a different fiber point.

Thus every finite positive endpoint graph over an open subset of \(D\) is a boundary patch, provided the other endpoint stays separated locally. In particular, when \(f_+\) is finite continuous, its graph over \(D\) is locally relatively open in the boundary wherever \(f_+>f_-\), by the continuity and separation of the two endpoint functions. A graph of \(f_->0\) is similarly locally open if its upper endpoint is finite continuous or is \(+\infty\) throughout the domain. These facts will be used in precisely those regimes.

For any affine line \(L\) meeting \(D\), its corresponding original plane properly meets \(K\) whenever the graph patch being studied lies in that plane: it contains an interior point by (5) and a boundary point on the endpoint graph. By hypothesis its boundary is a hyperbola branch. Thus the restriction of either endpoint graph to such a line (where that graph is positive and finite) lies in a nondegenerate conic under (4).

We recall the precise lemma from the Problem 7.1 companion: if a finite convex function on an open convex domain has every affine-line graph either affine or contained in a nondegenerate conic, then either it is affine, or it is analytic and its graph lies in an irreducible quadratic hypersurface, regular in the graph chart, with a nonzero PSD Hessian everywhere. For a concave function apply it to its negative. No regularity assumption is required initially. Since the present line graphs are genuine nondegenerate conics, the affine alternative is excluded on every nonempty open domain where the property holds. Under (4), the corresponding irreducible homogeneous quadratic remains irreducible, and its inverse image is a genuine degree-two irreducible affine polynomial equation (a drop to degree one would require a factor of the homogeneous polynomial at infinity). It defines a regular piece of a quadric in the original chart.

## 3. Exterior center: genuine quadric patch and all radial directions

Suppose now \(0\notin K\). By strict separation from a closed convex set (or the nearest-point supporting plane), choose orthonormal coordinates such that all \(x\in K\) satisfy \(x_n\ge c>0\). Then (4) is defined on all of \(K\), and \(K'\) lies in \(0<z\le1/c\). The upper endpoint \(f_+\) is a positive finite concave function on the open convex set \(D\) of (5), and its graph is a relatively open boundary patch as in Section 2. Every affine-line graph of \(f_+\) in \(D\) lies in a nondegenerate conic, since the corresponding plane properly intersects \(K\). Apply the rank-free lemma to \(-f_+\). It follows that this upper graph lies on one irreducible quadratic hypersurface. Undoing (4), we obtain a nonempty relatively open regular piece \(V\subset\partial K\) of a genuine irreducible quadratic hypersurface
\[
Q=\{R(x)=0\}.
\tag{7}
\]
At each point of the upper graph its Hessian is nonzero negative semidefinite.

The real quadratic hypersurface \(Q\) is proper because its regular graph has two local sides. It is locally convex at our boundary patch. The canonical local-convexity classification in Soltan 2019 Theorem 2.2 and Corollary 2.1 (equivalently his 2012 chapter Theorem 2 and Corollary 1) therefore makes \(Q\) an ellipsoidal, parabolic, double-conical or two-sheeted hyperboloidal hypersurface, possibly cylindrical. Hyperplanes, the pair of parallel hyperplanes, and the union of two intersecting hyperplanes are excluded by irreducibility. Choose the convex quadric branch \(S\) containing a sufficiently small regular patch \(V\). In the double-cone and two-sheet cases this is a choice of sign in its distinguished affine time coordinate.

Choose \(x_*\in V\) such that its whole radial line through zero is not contained in \(Q\). Otherwise all these lines for an open upper-graph angular patch would lie in the zero set of the nonzero polynomial \(R\), and their union has nonempty open interior in ambient space. At \(y_*=\Phi(x_*)'\), let \(H_*\) be the nonzero Hessian of \(-f_+\). For any boundary point \(x\) with angular coordinate \(y=x'/x_n\) such that \(y-y_*\notin\ker H_*\), the vectors \(x_*,x\) span a two-plane \(P\) through zero. It is proper because the radial direction of \(x_*\) meets the interior of \(K\) (the angular coordinate of \(x_*\) lies in \(D\)). In the positive projective chart its line direction is \(y-y_*\), so it meets the upper graph patch \(V\) along a genuine nonlinear conic arc, detected by positive second derivative of \(-f_+\) in this direction.

The restriction \(R|_P\) is not identically zero, since \(P\) contains the radial line of \(x_*\) not contained in \(Q\). It must be a nondegenerate conic, since no nonzero affine-linear polynomial or product of two real lines contains the genuine nonlinear arc. Its coefficients agree up to scalar with those of the section hyperbola by the five-point conic uniqueness theorem applied to this arc. Thus \(x\in Q\), and it lies on the same convex branch \(S\): if \(Q\) is of the two-sheet type, its affine time coordinate never vanishes on \(Q\); if of the double-conical type, any point with that coordinate zero is singular in \(Q\) and would make the restricted conic singular. In both cases the connected nondegenerate section hyperbola branch cannot change the sign, and contains the chosen arc of \(S\). For the single-branch types there is nothing to choose. This is the classical conic arc continuation, now using the genuine upper-fiber patch as its starting point.

We must justify that points satisfying the angular nonexceptional condition are dense in the *whole* boundary, including possible tangential ray points. Every boundary point whose ray from zero meets \(\operatorname{int}K\) has angular coordinate in \(D\); it is on the upper endpoint graph or on the lower endpoint graph with \(f_->0\). The upper graph is continuous over \(D\), and the lower one continuous on its open positive locus in \(D\). Thus around each such graph point, angular coordinates range over an open set, and the exclusion \(y_*\!+\ker H_*\) is a proper affine linear subset of angular space. Points with allowable angular direction \(y-y_*\notin\ker H_*\) are dense in these endpoint graphs.

For a boundary point \(x\) whose ray does not meet the interior, that ray can meet \(K\) only at the singleton \(x\), because otherwise the radial boundary segment would violate (3). Take \(w\in\operatorname{int}K\) and \(x_t=(1-t)x+t w\in\operatorname{int}K\) for \(0<t<1\). On the ray from zero through \(x_t\), let \(a_t\) be its first point in \(K\). Such a first point exists by closedness, strict positive separation from zero, and the fact that \(x_t\in K\); it is a boundary point on a ray meeting the interior. Its distance from zero is at most \(|x_t|\). As \(t\downarrow0\), every subsequential limit of the bounded family \(a_t\) lies in \(K\) by closedness, and on the ray through \(x\) by convergence of ray directions. It must therefore equal \(x\) by the singleton property. Hence \(a_t\to x\), proving the required density of non-tangent radial endpoint graphs, and then of their angular nonexceptional points.

Since \(S\) is closed, the branch containment just proved extends to all of \(\partial K\). Both \(\partial K\) and the nondegenerate convex branch \(S\) are topological hypersurfaces without boundary; local radial charts at interior centers give this fact for arbitrary convex solids, including nonsmooth cones. By invariance of domain the inclusion of \(\partial K\) into \(S\) is relatively open, and it is also closed by closedness of \(\partial K\). The selected convex branch \(S\) is connected (ellipsoidal, parabolic, single sheet, single nappe, and all cylinders thereof). Consequently \(\partial K=S\). This establishes a convex quadric boundary in the exterior-center all-hyperbola case.

## 4. Boundary center: the positive lower graph and propagation

Suppose \(0\in\partial K\). This case is also covered by the classical 2012 Theorem 6, but the same projective method is direct and handles the genuinely unbounded-fiber setting without creating an artificial bounded plane section.

Choose a supporting hyperplane at zero and coordinates with \(K\subset\{x_n\ge0\}\). By (3) every other boundary point satisfies \(x_n>0\): a nonzero point of \(K\) in that support plane would give a radial segment from zero lying wholly in \(\partial K\). Every ray from zero through an interior point of \(K\) initially lies in the interior along its positive segment, because \(0\in K\) and every strict convex combination of an interior point with a point of \(K\) is interior. Its intersection with \(K\) is a closed interval from zero to a finite endpoint, or the whole positive ray. In transformed coordinates (4), each fiber over \(D\) is therefore an interval from its infimum to \(+\infty\), closed at the infimum when it is positive. In particular
\[
f_+(y)=+\infty\quad(y\in D),\qquad f_-(y)\ge0
\]
is finite convex and continuous on \(D\).

There is some \(y\in D\) with \(f_-(y)>0\). Otherwise every ray meeting the interior would be contained in \(K\). By approximation of any point \(x\in K\) with interior points \(x_j\), for every scalar \(\lambda>0\) one would have \(\lambda x_j\in K\) and then \(\lambda x\in K\) by closedness. Thus \(K\) would be a convex cone with apex zero. A proper central two-plane of such a cone has a convex angle or line boundary, not a nondegenerate hyperbola branch, a contradiction. So there is a nonempty open ball \(U\subset D\) on which \(f_->0\). The graph of \(f_-\) there is a relatively open boundary patch; each of its affine-line graphs is a genuine nondegenerate conic by the plane-section hypothesis. The rank-free conic graph lemma produces a regular irreducible quadratic patch of \(\partial K\) and nonzero PSD Hessian. As in Section 3 classify its proper algebraic quadric \(Q\) by local convexity and choose its convex branch \(S\).

Every boundary point \(x\ne0\) lies on a ray meeting the interior and is its finite last endpoint. To see this, if the segment \([0,x]\) contained no interior point, it would be a nontrivial radial boundary segment, contradicting (3). Once it contains an interior point \(w\), all of its relative interior lies inside \(\operatorname{int}K\) by taking strict convex combinations with \(w\) and either endpoint. Moreover the ray cannot reach another point of \(K\) strictly beyond \(x\), for \(x\) would then be a strict convex combination of \(w\) and that beyond-point, hence itself interior. Thus all \(x\ne0\) lie in the positive lower graph over the open set \(\{y\in D:f_-(y)>0\}\), and forms an open angular graph neighborhood at every such point.

Choose a patch point with radial line not contained in \(Q\), and use its nonzero Hessian exactly as in Section 3. For a dense set of all other boundary points \(x\ne0\), the joining central plane is proper, its nonzero \(Q\)-restriction contains a nonlinear arc of the patch, and the section hyperbola must equal the matching branch of that conic. As before a time sign cannot change on a connected nondegenerate branch. Thus \(\partial K\setminus\{0\}\subset S\) by continuity. The point zero is a limit of other boundary points (convex solid boundaries are topological \((n-1)\)-manifolds), so \(0\in S\) too. Invariance of domain and closedness give \(\partial K=S\) as in Section 3.

Therefore every all-hyperbola solid, at an arbitrary center, is a solid convex quadric. Here in the interior-centered case use the known Theorem 3.2, and in the boundary or exterior case use the preceding two sections. A proper closed full-dimensional convex set is determined by its boundary and its convex side, except for the two halfspaces of a plane; our curved irreducible quadric patches avoid that ambiguity. More explicitly, the selected convex branch of an irreducible nondegenerate quadric bounds exactly one convex component of its complement on that side, and our solid has this boundary. The canonical classification in the cited source then identifies the possible shapes of \(K\).

## 5. Eliminating every canonical type except the line-free hyperboloid

We sharpen the conclusion. If \(K\) is any convex solid with a nontrivial lineality vector \(v\ne0\), its planar section in any affine two-plane with direction subspace containing \(v\) is invariant under translation in that direction. There exists such a plane through \(p\) properly intersecting \(K\). If \(p\notin\operatorname{int}K\), choose also an interior point off the line \(p+\mathbb Rv\). This is possible since the interior is open. The resulting plane meets the interior and is not wholly contained in \(K\) when \(p\notin K\); when \(p\in\partial K\) it also meets the boundary at \(p\). If \(p\in\operatorname{int}K\), choose a boundary point off \(p+\mathbb Rv\) (the latter line stays interior by lineality), and the plane is again proper. Its planar boundary is a line or pair of parallel lines because the planar convex set is a product with its lineality direction. This contradicts the all-hyperbola hypothesis. Thus \(K\) is line-free.

In the source's canonical list, the line-free possibilities are a solid ellipsoid, an elliptic cone, an elliptic paraboloid, or a convex solid sheet of a two-sheeted elliptic hyperboloid. Every proper plane section of the ellipsoid is an ellipse. For an elliptic cone, a plane through its apex, \(p\), and a suitably chosen interior point is a proper plane through \(p\) whose section is a planar cone, not a hyperbola. If the apex and \(p\) coincide, simply take a proper central plane meeting the interior; otherwise their affine line and an interior point off it span such a plane. For an elliptic paraboloid, put it into coordinates \(t\ge|u|^2\). Take an interior point off the vertical line through \(p\), and the plane spanned by that point, \(p\), and the vertical direction. It is proper because moving sufficiently far downward exits the solid, and its boundary section is a parabola (the horizontal coordinate along the plane has positive quadratic coefficient). None of these three types can have only hyperbola sections. Hence the only possibility is the line-free solid hyperboloid sheet, affinely written as (1).

This step also shows that the classical possibility of an arbitrary convex cone with apex \(p\) can never enter the all-hyperbola case; it has only degenerate central sections.

## 6. Exact centers of the solid hyperboloid sheet

It remains to classify the centers for (1). Work in affine coordinates \((u,t)\) and write the Lorentz quadratic form and its bilinear form as
\[
q(u,t)=t^2-|u|^2,\qquad
\langle(u,t),(v,s)\rangle_q=ts-u\cdot v.
\tag{8}
\]
Then \(\mathcal H=\{q\ge1,\ t\ge0\}\), and its recession cone is \(\mathcal C\) of (2). We show:
\[
\text{every proper plane section through }p\text{ is hyperbolic}
\quad\Longleftrightarrow\quad
\mathcal H\subset p+\mathcal C
\quad\Longleftrightarrow\quad p\in-\mathcal C.
\tag{9}
\]

First assume the all-hyperbola property. If for some \(x\in\operatorname{int}\mathcal H\), \(x\ne p\), the direction \(d=x-p\) is spacelike, i.e. \(q(d)<0\), then it belongs to a two-dimensional spacelike linear plane \(V\): its Lorentz-orthogonal complement has a further negative direction since \(n\ge3\). The affine plane \(p+V\) contains \(x\), and properly intersects \(\mathcal H\) since along its spacelike directions the quadratic form eventually tends to \(-\infty\). On it the quadratic leading part of \(q-1\) is negative definite, so its nonempty regular boundary section is bounded and elliptic, not hyperbolic. This contradiction excludes spacelike differences.

If the nonzero \(d=x-p\) is null, its Lorentz-orthogonal complement modulo the null line is negative definite of dimension \(n-2\ge1\). Choose a spacelike vector \(w\) orthogonal to \(d\) and put \(V=\operatorname{span}(d,w)\). The plane \(p+V\) contains the interior point \(x\), and again is proper because in the spacelike \(w\) direction it eventually leaves the solid. Its restricted quadratic leading form is degenerate of rank one, which cannot define a nondegenerate hyperbola. More explicitly the restricted equation is a quadratic in the spacelike parameter plus an affine term in the null parameter; its curve is parabolic if the latter coefficient is nonzero, and otherwise a union of parallel lines, a line, or empty. In no case is it a nondegenerate hyperbola. Thus null differences are excluded too.

If \(p\) were interior, there would certainly be interior points \(x\ne p\) with spacelike difference; hence it is not. We conclude \(q(x-p)>0\) for every \(x\in\operatorname{int}\mathcal H\). The sign of the time coordinate of the timelike vector \(x-p\) is constant on this connected interior, and is positive for \(x=(0,T)\) with \(T\) sufficiently large. Thus \(x-p\in\operatorname{int}\mathcal C\) for all interior \(x\), and taking closure gives \(\mathcal H\subset p+\mathcal C\).

Conversely suppose this containment holds. Any plane \(P=p+V\) properly intersecting \(\mathcal H\) contains some \(x\in\operatorname{int}\mathcal H\), and then \(x-p\in\operatorname{int}\mathcal C\): an ambient open interior ball of \(\mathcal H\) lies in \(p+\mathcal C\), so its center cannot lie on the cone boundary. Hence its two-dimensional direction plane \(V\) contains a timelike vector and has signature \((1,1)\) for \(q\). Decompose \(p=p_V+p_\perp\) in the Lorentz-orthogonal direct sum \(V\oplus V^{\perp_q}\). The complementary subspace is spacelike, so \(q(p_\perp)\le0\). Each point of \(P\) is uniquely \(p_\perp+y\) with \(y\in V\), and on \(P\) the boundary equation becomes
\[
q(y)=1-q(p_\perp)>0.
\tag{10}
\]
This is a nondegenerate hyperbola in the affine plane. Its two branches correspond to the future and past timelike orientations in \(V\). Adding \(p_\perp\) does not change the time orientation: along \(y+s p_\perp\), \(0\le s\le1\), the quadratic value is \(q(y)+s^2q(p_\perp)\ge1>0\), so the sign of its time coordinate cannot change. Consequently the condition \(t\ge0\) selects exactly the future hyperbola branch, yielding precisely the required planar boundary section.

Finally the containment \(\mathcal H\subset p+\mathcal C\) holds if \(p\in-\mathcal C\), because \(\mathcal H\subset\mathcal C\) and the cone is closed under addition. For necessity, let \(a=(v,s)\) be any nonzero future null vector, \(s=|v|>0\). The Lorentz cone is self-dual for the ordinary Euclidean inner product: if \(x=(u,t)\in\mathcal C\), then \(a\cdot x=v\cdot u+s t\ge0\); conversely the inequalities for all future null \(a\) already force \(t\ge|u|\). The infimum of this null functional on \(\mathcal H\) is zero, as witnessed by the boundary points
\[
x_R=\left(-R\frac{v}{|v|},\sqrt{1+R^2}\right),\qquad
a\cdot x_R=|v|(\sqrt{1+R^2}-R)\longrightarrow0 .
\]
If \(\mathcal H\subset p+\mathcal C\), every \(a\cdot(x-p)\ge0\) for \(x\in\mathcal H\), so \(a\cdot p\le0\) for all such null \(a\). Writing \(p=(u_p,t_p)\), choosing \(v\) parallel to \(u_p\) gives \(t_p+|u_p|\le0\). This is exactly \(p\in-\mathcal C\). The equivalences (9) are proved, establishing the precise all-hyperbola center classification and its converse.

## 7. Completion and scope

The interior-centered quadric-section theorem, boundary-centered theorem, general theorem with a non-hyperbolic section, and canonical quadric classification are all credited to the prior sources above. The all-hyperbola regime genuinely requires no bounded plane section and allows exterior centers in the entire backward cone; the projective upper- and lower-fiber construction and continuation show that the only possible solid in that regime is the stated hyperboloid sheet.

Thus the proviso after Soltan's Theorem 3.5 can be removed in full, and the omitted case receives its own exact classification of both the solid and the center. No claim is made about restricted directions for an arbitrary exterior center (the separate open question in the 2011 restricted-direction theorem); here all proper central two-planes are hypothesized, as in the actual Theorem 3.5.