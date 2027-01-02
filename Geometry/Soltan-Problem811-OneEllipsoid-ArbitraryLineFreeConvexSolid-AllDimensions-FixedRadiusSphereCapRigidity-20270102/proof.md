# Soltan's translated-boundary problem when one solid is an ellipsoid: fixed-radius sphere-cap rigidity without smoothness

## Abstract

Let \(K\subset\mathbb R^n\), \(n\ge3\), be an arbitrary line-free closed convex solid, and let \(E\) be a solid ellipsoid. We prove that if every noncoincident translated boundary intersection \(\partial K\cap(a+\partial E)\) is contained in an affine hyperplane, then \(K\) is a homothetic ellipsoid and, in particular, is necessarily bounded. This is the one-known-ellipsoid case of Soltan's 2024 Problem 8.11. Goodey's classical theorem treats two already bounded convex bodies; here boundedness of the second body is a conclusion. After affine normalization, the known boundary is a sphere of one fixed radius. A sphere-cap argument extracts an exact round section whenever an appropriately small circumsphere through \(n\) independent boundary points is available. We construct such a section from a nonplanar convex Lipschitz graph and obtain an open family of round sections, using only almost-everywhere differentiability and compact section continuity. Local comparison of parallel and tilted round sections forces a spherical boundary band. The fixed-radius cap argument then propagates that band across the entire connected boundary. No boundary smoothness, strict convexity, or initial boundedness assumption on \(K\) is required.

## 1. Statement and source

**Theorem 1.** Let \(n\ge3\), and let \(K\) be a closed full-dimensional line-free convex solid in \(\mathbb R^n\). Let \(E\) be a solid ellipsoid. Suppose
\[
                     \partial K\cap(a+\partial E)
\]
is contained in an affine hyperplane for every \(a\in\mathbb R^n\) with \(K\ne a+E\). Then \(K\) is a homothetic solid ellipsoid with the same quadratic-form class as \(E\). Conversely any such homothetic copy has the stated property.

The source is Problem 8.11 of V. Soltan, *Classes of homothetic convex sets*, Extracta Math. 39 (2024), 135–171, printed p.158, DOI 10.17398/2605-5686.39.2.135, actual author text https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf . It asks about arbitrary line-free pairs with hyperplanar translated boundary intersections. The preceding Theorem 8.9 states Goodey's result for two compact convex bodies (arbitrary boundaries); Theorem 8.10 describes the single-body homothetic-copy condition. We expressly credit those results. The new contribution here is the one-ellipsoid, potentially unbounded other-solid regime: we prove that no such unbounded solid can satisfy the condition. We do not claim a first result for two bounded bodies. The separate one-paraboloid proof addresses another known-quadric subclass; the \(C^{1,1}\) proof for arbitrary pairs in dimensions at least four assumes boundary regularity. The present proof does not invoke those conclusions or any such regularity.

The problem and homothety relation are invariant under a common invertible affine change, which carries arbitrary translations to translations, hyperplanes to hyperplanes, and whole lines to whole lines. Normalize \(E\) to a closed ball of radius \(R>0\). If \(K\) is already a translate of that ball, we are done; otherwise the hypothesis applies to **every** sphere of radius \(R\) in the ambient space. We write \(m=n-1\ge2\) for the hyperplane dimension.

We first record several elementary convex facts used in the proof.

## 2. Basic convex-body facts

A proper full-dimensional closed convex solid has boundary locally representable as the graph of a finite convex or concave function on an open subset of a linear \((n-1)\)-space. The function is locally Lipschitz. Here one chooses an interior direction toward a fixed inner ball and a transverse plane; the cone from the boundary neighborhood to the inner ball gives a uniform interior direction and a local graph. For an explicit description, take at a boundary point \(x\) the unit vertical direction \(e\) toward some interior point \(p\) of \(K\). Then \(+e\) points into the solid from \(x\), whereas \(-e\) cannot enter (any supporting normal at \(x\) has strictly negative inner product with \(p-x\)). The projection of \(K\) along \(e\) contains a neighborhood of the projection of \(x\), because an interior ball about \(p\) projects to such a neighborhood. Near \(x\) the finite lower graph in this direction is a convex graph, locally Lipschitz on that projected interior. A local bound on the top of this graph neighborhood follows from the inner ball, so the graph is exactly the local boundary. This supplies the needed local charts without assuming any differentiability. Standard Rademacher differentiation gives almost-everywhere differentiability of each Lipschitz graph.

If a graph of this type is differentiable at one point, its tangent plane is the unique supporting plane of \(K\) there. The usual convex graph subgradient description gives this fact: a supporting normal has nonzero component along the vertical inner direction, and its slope is a subgradient of the graph function; differentiability makes it unique. In a local convex chart, all subgradients at points tending to a differentiability point tend to its gradient. Indeed they are locally bounded by the local Lipschitz bound, and every convergent sequence of subgradients satisfies the subgradient inequality at the limiting point by continuity of the function. Because that point is differentiable, the limiting subgradient is its unique gradient. This proves the assertion by compactness. The analogous assertion for a concave chart follows by changing the sign.

If an affine hyperplane \(H\) meets \(\operatorname{int}K\), then
\[
                  \partial_H(K\cap H)=\partial K\cap H .
 \tag{1}
\]
Here the left is the relative boundary in \(H\). Points of \(\operatorname{int}K\cap H\) are interior of the section. Conversely a boundary point of \(K\) in \(H\) has a supporting hyperplane; since \(H\) contains an ambient interior point, its restriction to \(H\) gives a nontrivial supporting halfspace of the section at that boundary point. This excludes relative interior and proves (1). Every plane through boundary points that is not a supporting plane and has points of \(K\) on it must meet \(\operatorname{int}K\): otherwise the connected open convex set \(\operatorname{int}K\) lies entirely on one side and its closure \(K\) lies in the corresponding closed halfspace, making it a support plane. We will use this for planes containing several boundary points.

We also record the compact-section continuity fact in the required form. Let \(\operatorname{rec} K\) be the closed recession cone. If \(H_0\) meets interior and \(K\cap H_0\) is bounded, then the direction of \(H_0\) meets \(\operatorname{rec}K\) only at zero (otherwise any ray there from a point of the section makes it unbounded). Therefore for all hyperplanes \(H\) whose unit normals and offsets are sufficiently close to those of \(H_0\), the sections still meet interior and are uniformly bounded. Interior persistence follows by choosing two ambient interior points on opposite sides of \(H_0\) and perturbing \(H\). For uniform boundedness, any contrary sequence \(x_j\in K\cap H_j\) tending to infinity has a subsequence of normalized vectors \(x_j-p\), for \(p\in\operatorname{int}K\), converging to a unit recession vector \(u\). Indeed for every \(s\ge0\) points \(p+s(x_j-p)/|x_j-p|\in K\) for large \(j\) converge to \(p+su\in K\), and a recession ray from one point gives the direction from every point by taking convex combinations with that ray and passing to a limit. The offsets are bounded, so any limiting unit normal of the planes is perpendicular to \(u\). This contradicts the fact that no unit recession vector is perpendicular to the normal of \(H_0\), and the latter property persists for nearby normals by compactness of the set of unit recession directions (vacuous if none). This proves uniform boundedness.

On that neighborhood, sections vary continuously in the Hausdorff metric. Upper semicontinuity is immediate from closedness and uniform boundedness. To see lower semicontinuity for a limiting plane \(H\), choose \(p\in H\cap\operatorname{int}K\). For \(x\in K\cap H\) first replace \(x\) by \((1-\epsilon)x+\epsilon p\in H\cap\operatorname{int}K\), arbitrarily close to \(x\). Its perpendicular projection onto nearby planes lies in \(\operatorname{int}K\) for sufficiently nearby planes, giving approximating section points. Compactness yields the uniform lower Hausdorff approximation (or argue by a finite net). Thus continuity holds, including when \(K\) itself is unbounded.

Finally the boundary of a line-free convex solid is connected. Translate an inner point to zero. Its continuous sublinear gauge \(g(x)=\inf\{t>0:x\in tK\}\) is finite and Lipschitz by an inner ball, may vanish, and vanishes exactly on the recession cone \(C\), by the radial-ray characterization above. The radial map \(u\mapsto u/g(u)\) is continuous from \(S^{n-1}\setminus C\) onto the boundary: the finite endpoint in each direction with \(g>0\) is the point of gauge one; every boundary point has gauge one (gauge strictly less than one implies interior by an inner-ball convex combination). The cone \(C\) is pointed, because \(K\) is line-free. If \(C=\{0\}\), the domain is the connected sphere. Otherwise fix \(r_0\in C\setminus\{0\}\). For any \(u\notin C\), a separating linear functional has nonnegative values on \(C\) and negative value at \(u\); the segment from \(u\) to \(-r_0/|r_0|\) stays outside \(C\) up to the endpoint, and the endpoint is also outside since \(C\) is pointed. The segment never passes through zero because \(u\) is not the positive direction of \(r_0\). Normalizing it connects each \(u\) to the same excluded-cone complement direction. Thus the spherical domain, and therefore the boundary, is connected.

## 3. Fixed-radius sphere caps force a round section

**Lemma 2 (small circumsphere criterion).** Let \(H\) be an affine hyperplane meeting \(\operatorname{int}K\). Suppose it contains \(m+1=n\) affinely independent points \(x_0,\ldots,x_m\in\partial K\) whose circumsphere in \(H\) has radius \(r<R\), and at least one of these points has a differentiable local boundary graph. Then \(K\cap H\) is exactly the closed \(m\)-ball bounded by that circumsphere.

Proof. Let \(\Sigma\) be the unique circumsphere of these \(m+1\) points in \(H\); uniqueness follows from affine independence by solving the affine equation \(|x|^2=L(x)\) in coordinates on \(H\). Its radius \(r\) is strictly positive. Let \(c\in H\) be its center, and \(N\) a unit perpendicular to \(H\). Put
\[
                         c_\pm=c\pm\sqrt{R^2-r^2}\,N .
\]
The radius-\(R\) spheres \(S_\pm\) centered at \(c_\pm\) both intersect \(H\) in exactly \(\Sigma\). Both contain the selected points, so by the translated-boundary hypothesis their intersection with \(\partial K\) is contained in an affine hyperplane which must be \(H\), the unique hyperplane spanned by the selected \(m+1\) independent points. We have assumed \(K\) is not a translate of the known ball, so the hypothesis holds for each of these spheres.

At a selected differentiable boundary point \(x\), the two sphere normals \(x-c_\pm=(x-c)\mp\sqrt{R^2-r^2}\,N\) are not parallel to each other (both their nonzero tangential component \(x-c\) and their opposite nonzero normal components occur). Consequently at least one of the spheres is transverse to the tangent plane of \(\partial K\) at \(x\): its tangent space contains a vector with nonzero inner product with the unique outward normal of \(K\). That sphere has both an interior and an exterior point of \(K\) arbitrarily close to \(x\). To justify this without local smoothness of \(K\), represent its boundary as a differentiable graph at \(x\) with derivative the tangent plane, so nearby points differing from \(x\) by \(t w+o(t)\), with \(w\) having nonzero normal component, lie on the designated inner or outer side according to the sign of \(t w\). Such curves on the smooth sphere exist in the chosen tangent direction. Thus both interior and exterior values occur on that sphere.

The sphere minus \(H\) consists of two connected open spherical caps, each nonempty since \(0<r<R\). Neither cap contains a boundary point of \(K\). Each cap, being connected, lies entirely either in \(\operatorname{int}K\) or in the exterior \(\mathbb R^n\setminus K\), since those are the complementary open sets of the boundary. The interior and exterior values just found may be taken outside \(H\): the sets are open and the codimension-one circle has empty relative interior in the sphere. Therefore the two caps have opposite membership. Every point of \(\Sigma\) is a limit of points of both caps, so \(\Sigma\subset\partial K\). By (1), this full sphere is contained in the relative boundary of \(K\cap H\).

The convex section contains the closed ball \(\operatorname{conv}\Sigma\). It cannot contain a point \(y\) outside that ball: the center \(c\) is already a relative interior point, and along the ray \(c\to y\) the sphere point is a strict convex combination of \(c\) and \(y\), hence lies in its relative interior, contradicting \(\Sigma\subset\partial_H(K\cap H)\). Thus the section is exactly that ball. \(\square\)

This argument uses only one differentiable point among the selected points. In particular it does not require the whole section or any open boundary patch to be initially \(C^1\).

## 4. Existence of an open family of round sections

We will prove that there is an affine hyperplane \(H_0\) cutting the interior for which every sufficiently nearby hyperplane also cuts the interior and has a round ball section (with the radius and center allowed to vary). The construction gives the small circumsphere and generic differentiable data carefully.

### 4.1 Constructing the first hyperplane

There exists a point of the boundary where it is not locally planar. If every point were locally on an affine hyperplane, the local graph property implies the locally containing hyperplane is unique and a boundary neighborhood in it is relatively open. Hyperplanes of overlapping such neighborhoods agree, since their common set locally has affine dimension \(n-1\). Connectedness of the boundary proved in Section 2 then forces one single hyperplane for the whole boundary. It would be a nonempty open and closed subset of that hyperplane, hence its entirety. The resulting convex solid is a halfspace, containing lines, contradiction.

Choose a local convex or concave Lipschitz graph \(t=f(z)\) about a nonlocally-planar point in coordinates \(z\in\mathbb R^m\). We may take an open ball in the base, shrinking so \(f\) has a uniform Lipschitz bound \(L\) there. In every sufficiently small neighborhood of the given base point there are two distinct differentiability points \(p,q\) for which their graph points do not both lie in the tangent plane to the graph at \(p\). Otherwise fix a differentiability point \(p\) in that neighborhood. All other differentiability points would lie in that tangent plane, and density of differentiability points and continuity would make the graph planar throughout the neighborhood, contrary to the choice of point. Taking smaller and smaller neighborhoods supplies such pairs arbitrarily close to each other and to the given base point.

Let \(\delta=|q-p|>0\) be the distance of one such pair in the base. Choose an orthonormal basis \(e_1,\ldots,e_m\) with \(e_1=(q-p)/\delta\). Supplement \(p,q\) with \(m-1\) differentiability points \(z_j\) near \(p+\delta e_j\), \(j=2,\ldots,m\), chosen within distance \(\delta/(10m)\) of these positions. This is possible by density and by taking the original pair sufficiently close to the chosen base point of the open chart. Set \(z_0=p,z_1=q\). The projected simplex edge matrix with columns \(z_j-z_0\) has least singular value at least \(\delta/2\) (it differs from \(\delta I\) in the indicated orthonormal basis by a matrix of operator norm at most its Frobenius norm, less than \(\delta/10\)). Its largest singular value is at most \(2\delta\). The graph edge matrix \(D\) with columns \((z_j-z_0,f(z_j)-f(z_0))\), \(1\le j\le m\), consequently has least singular value at least \(\delta/2\), since its orthogonal projection to the base is the projected edge matrix. Its largest norm is at most a dimensional constant times \((1+L)\delta\) by the Lipschitz bound. Hence the \(m+1\) graph points are affinely independent.

Their circumsphere in their affine span \(H_0\) has radius \(O_{m,L}(\delta)\) and is positive. To verify the estimate, subtract the first point as origin. The circumcenter displacement \(w\in\operatorname{range}D\) is the unique solution
\[
                        D^t w=(|D_1|^2/2,\ldots,|D_m|^2/2)^t
\]
where \(D_j\) is the \(j\)th column. The inverse of \(D^t\) on \(\operatorname{range}D\) has norm at most \(2/\delta\) by the least singular value bound; the vector on the right has norm \(O_{m,L}(\delta^2)\). Thus \(|w|=O_{m,L}(\delta)\), as asserted. Choose the initial neighborhood sufficiently small that this radius is strictly smaller than \(R\).

The plane \(H_0\) is not a supporting plane of \(K\): if it supported at the differentiable graph point over \(p\), it would coincide with that unique tangent plane, but contains the graph point over \(q\) which was chosen off it. Thus \(H_0\) meets interior by Section 2. All chosen graph points are differentiable. Moreover each is transverse to \(H_0\) in the sense that the tangent plane at that point differs from \(H_0\): otherwise \(H_0\) would be its tangent supporting plane, contradicting interior intersection. Lemma 2 gives a round ball section \(K\cap H_0\).

### 4.2 Open family, including all nearby offsets

Let \(H_0\) have unit normal \(N_0\) and equation \(N_0\cdot x=s_0\). Choose small disjoint graph neighborhoods of the \(m+1\) selected points such that any choice of one point from each is affinely independent and has circumsphere radius smaller than \(R\) in its own affine span. This is possible by strict inequalities in the simplex/circumradius conditions and continuity of the circumcenter in a neighborhood of an independent list. Explicitly translate the first point and use the same invertible Gram-matrix solution of the circumcenter equations as above; all points and the radius vary continuously when the columns remain independent.

At each chosen point the height function \(h_N(z)=N\cdot(z,f(z))\) on its local convex or concave graph has nonzero derivative for \(N=N_0\), since \(H_0\) is transverse. In the local base coordinates choose one unit direction \(v\) with positive derivative at the point. By the subgradient-continuity-at-differentiability fact in Section 2, shrink its graph neighborhood so every directional secant slope of \(h_N\) along \(v\) is bounded below by a fixed positive constant, uniformly for \(N\) in a neighborhood of \(N_0\). Here is a direct justification: express the derivative in direction \(v\) as the ambient fixed base term \(N_{\mathrm{base}}\cdot v\) plus \(N_t\) times a subgradient's \(v\)-component of the graph function, and all such subgradients near the chosen point are close to its gradient. The sign bound thus holds for both small perturbations of \(N\) and all local subgradients. A secant along \(v\) has slope between the endpoint one-sided directional derivatives of the underlying convex function (or concave after sign change), so has the same uniform lower bound after forming \(h_N\). Equivalently integrate its almost-everywhere derivative on segments. This proves strict uniform monotonicity in that coordinate.

Choose an open rectangular box in the base coordinates, with one coordinate along \(v\) and the other \(m-1\) transverse. Because \(h_{N_0}\) at the point is \(s_0\) and the monotonicity is strict, the heights of the two end-faces along \(v\) bracket \(s_0\) with a strict gap if the transverse box is sufficiently narrow; this persists for \(N\) close to \(N_0\) and for offsets \(s\) in a small common interval about \(s_0\). Thus the map
\[
                    z\longmapsto (h_N(z),z_\perp)
 \tag{14}
\]
in this box is one-to-one, locally bi-Lipschitz onto its image, and that image contains the product of that common height interval with the transverse box. Indeed along each fixed transverse coordinate the height is strictly increasing with uniform lower Lipschitz slope; the upper Lipschitz property of \(h_N\) holds by graph Lipschitzness. Comparing heights at two inputs and then varying transverse coordinates proves the inverse Lipschitz bound in the box. Existence of the desired height for each transverse coordinate follows by continuity and the bracketing endpoints.

For each such fixed \(N\), the graph is differentiable at almost every base point. The map (14), being Lipschitz, sends the exceptional null set to a null set in \(m\)-space. By Fubini, for almost every offset \(s\) in the indicated interval there is a transverse coordinate in the box whose corresponding level point is a differentiable point of the graph (indeed almost every transverse coordinate is good). Do this for all chosen graph neighborhoods and intersect their finitely many full-measure offset sets. Therefore for every \(N\) sufficiently close to \(N_0\), and for almost every \(s\) sufficiently close to \(s_0\), the plane \(H(N,s)\) contains graph boundary points from all \(m+1\) neighborhoods, with at least one differentiable (in fact all can be chosen differentiable). Their affine independence and small circumsphere radius were ensured by the choice of neighborhoods. By Section 2, all these planes cut interior and have uniformly bounded sections because \(K\cap H_0\) is bounded. Lemma 2 thus gives round ball sections for almost every such offset, for each fixed nearby orientation \(N\).

The section continuity established in Section 2 extends this to every offset in the interval for each such \(N\): a Hausdorff limit of closed round balls in a continuously fixed direction is a closed round ball (centers and radii are bounded, take a convergent subsequence; nonempty relative interior forces positive radius). The planes of one orientation are identified by translation along \(N\); their Hausdorff convergence in the ambient space gives precisely the identified convergence. We have proved the claimed open family of round sections.

## 5. An open family of round sections gives a spherical boundary band

Use orthonormal ambient coordinates \((z,t)\in\mathbb R^m\times\mathbb R\) so \(H_0\) is horizontal. The round-section result of Section 4 gives an interval \(I\) of heights (choose it open, with closure small inside the available offsets) and, for each \(t\in I\),
\[
                        K\cap\{t=\text{constant}\}
                 =\{(z,t):|z-c(t)|\le r(t)\},
                  \qquad r(t)>0 .
 \tag{15}
\]
Moreover every sufficiently small tilt of these planes, locally in \(t\), also gives a round ball in its own Euclidean affine plane. Here one may shrink the intervals or tilts as needed within the established common neighborhood of orientations/offsets.

The centers \(c(t)\) and radii \(r(t)\) are locally Lipschitz on \(I\). For any fixed unit horizontal direction \(w\), the support value \(h(t,w)=c(t)\cdot w+r(t)\) of the section is concave in \(t\), since the convex combination of two slice balls is contained in the intermediate slice by convexity of \(K\), and hence the corresponding support value is at least the convex combination of support values. Finite concave functions on an open interval are locally Lipschitz. Applying this to the finitely many directions \(w=\pm e_j\) recovers \(c_j(t)\) and \(r(t)\) as linear combinations of those support values. This proves the assertion. In particular all quantities in the next formulas are locally Lipschitz.

Write
\[
           A(t)=2c(t),\qquad
           B(t)=r(t)^2-|c(t)|^2+t^2 .
\]
Every boundary point in the horizontal band \(t\in I\) satisfies
\[
                         |z|^2+t^2=A(t)\cdot z+B(t).
 \tag{16}
\]
Indeed (15) and the relative boundary identity (1) give \(|z-c(t)|^2=r(t)^2\) for boundary points, which expands to (16).

For a fixed height \(s\in I\) and a small tilt vector \(\epsilon v\), the plane \(t=s+\epsilon v\cdot z\) also has a round ball section. Hence its relative boundary satisfies
\[
                       |z|^2+t^2=L_{\epsilon}(z)
 \tag{17}
\]
for an affine function \(L_\epsilon\) in the horizontal coordinates. To see this, the sphere of that round section in its plane has some center \((z_0,t_0)\) and radius \(\rho\), so \(|z-z_0|^2+(t-t_0)^2=\rho^2\); substitute the affine plane equation to put the right side of \(|z|^2+t^2=\rho^2-|z_0|^2-t_0^2+2z_0\cdot z+2t_0t\) into affine form. We do not assume any differentiability of \(L_\epsilon\) in the tilt.

### 5.1 Centers are constant

Choose any height \(s\in I\) at which \(A\) and \(B\) are differentiable; this holds almost everywhere by local Lipschitz continuity. For each \(\theta\in S^{m-1}\) and sufficiently small \(\epsilon\), choose the unique \(t_\epsilon\) near \(s\) solving
\[
               t_\epsilon=s+\epsilon\,v\cdot
                              (c(t_\epsilon)+r(t_\epsilon)\theta),
             \quad z_\epsilon=c(t_\epsilon)+r(t_\epsilon)\theta .
 \tag{18}
\]
Such a solution exists, and \(t_\epsilon\to s\), \(z_\epsilon\to z=c(s)+r(s)\theta\), uniformly in \(\theta\). In detail on a fixed small closed interval about \(s\) inside \(I\), \(c,r\) are bounded and Lipschitz; for sufficiently small \(|\epsilon|\) the right-hand map in (18) takes this interval into itself and has Lipschitz constant less than one, uniformly in the direction. Banach's contraction theorem gives the solution, and its displacement is \(O(|\epsilon|)\). The points \((z_\epsilon,t_\epsilon)\) belong to \(\partial K\) by (15), (1), and to the tilted plane, which cuts interior. Equations (16) and (17) apply at those points, giving
\[
  L_\epsilon(z_\epsilon)-
        [A(s)\cdot z_\epsilon+B(s)]
       =[A(t_\epsilon)-A(s)]\cdot z_\epsilon+
                         B(t_\epsilon)-B(s).
\]
Divide by nonzero \(\epsilon\) and use \(t_\epsilon-s=\epsilon v\cdot z_\epsilon\). By differentiability of \(A,B\) at \(s\), the right side tends for each \(\theta\) to
\[
                  (v\cdot z)\bigl(A'(s)\cdot z+B'(s)\bigr).
 \tag{19}
\]
Choose \(m+1\) fixed directions giving affinely independent points \(z\) on the horizontal sphere (radius \(r(s)>0\)). For small \(\epsilon\), the corresponding points \(z_\epsilon\) remain affinely independent. The affine functions
\[
               \frac{L_\epsilon(z)-A(s)\cdot z-B(s)}{\epsilon}
\]
have evaluations at those \(m+1\) moving points tending to the values (19); inverting the interpolation matrix shows all their coefficients converge to those of a limiting affine function. Using convergence at every other \(\theta\) gives that (19), as a function of \(z\) on this sphere, is the restriction of an affine function.

A quadratic polynomial restricts to an affine function on a positive-radius sphere only if its homogeneous quadratic part is a scalar multiple of \(|z|^2\): translate to the center, evaluate at pairs of antipodal points and add to eliminate all odd terms, obtaining that the even quadratic value on the unit sphere is constant. Apply this fact to (19). We may select any vector \(v\) at the fixed differentiability height \(s\). If \(A'(s)\ne0\), take \(v=A'(s)\); its homogeneous quadratic part is \((A'(s)\cdot z)^2\), a nonzero rank-one quadratic form, which is not a scalar multiple of \(|z|^2\) in dimension \(m\ge2\). This is a contradiction. Hence \(A'(s)=0\) almost everywhere. Since \(A\) is locally Lipschitz, it is constant on the interval \(I\), and the center \(c(t)\) is a fixed vector \(c\).

### 5.2 The remaining height function is affine

We now have \(A(t)=A\) constant. Fix any \(s\in I\). Choose a unit vector \(v\) and small nonzero \(\epsilon\) (say positive) and consider the slightly recentered tilt plane
\[
                         t=s+\epsilon v\cdot(z-c).
 \tag{20}
\]
This is still in the open family of round-section planes for small \(\epsilon\). Its round \(m\)-ball, projected linearly along vertical fibers onto the \(z\) coordinates, is a nondegenerate ellipsoid. The projection is an affine bijection of the tilt plane onto the horizontal space, and it carries relative boundary to boundary of the projected ellipsoid. For all its boundary points with \(t\in I\), equations (16) and (17) in this new plane imply
\[
                         B(t)=L(z)-A\cdot z
 \tag{21}
\]
with \(L\) affine in \(z\).

The range of height \(t\) on this projected ellipsoid boundary contains an interval about \(s\). Indeed solve (18) with the recentered tilt (20), for directions \(\theta=\pm v\); now \(c\) is fixed and the equation becomes \(t_\epsilon-s=\pm\epsilon r(t_\epsilon)\). The two solutions have opposite signs of displacement and lie inside \(I\) for sufficiently small \(\epsilon\). They are boundary points of the tilt section by the same argument. Since height is a nonconstant affine function on the projected ellipsoid, its full range on the boundary is an interval (a sphere of dimension \(m-1\ge1\) is connected), with nonempty interior and with \(s\) in that interior.

For every height in this interior range, the projected ellipsoid boundary meets the corresponding horizontal-coordinate hyperplane \(\epsilon v\cdot(z-c)=t-s\) in an ellipsoid sphere spanning that \((m-1)\)-dimensional affine hyperplane. This follows by taking the inverse affine isomorphism from a Euclidean sphere; a nonextremal level of a nonzero linear function has a positive-radius spherical section, including two distinct points that span the line when \(m=2\). For heights also in \(I\), equation (21) then says the affine function \(L-A\cdot z\) is constant over a set affinely spanning the level hyperplane. Its linear part must therefore be proportional to \(v\), and consequently (21) expresses \(B(t)\) as an affine function of \(t\) on the intersection of the interior height range with \(I\). This is an open interval containing \(s\). Since \(s\in I\) was arbitrary, \(B\) is locally affine on \(I\), hence affine on the connected interval (local affine coefficients agree on overlaps).

Thus (16) on the full band is
\[
                          |z|^2+t^2=A\cdot z+b_1 t+b_0 .
 \tag{22}
\]
Completing the squares shows it is the equation of a genuine Euclidean sphere \(Q\) in \(\mathbb R^n\): the squared radius is positive because the band contains horizontal sphere sections of positive radii. Therefore \(\partial K\) has a nonempty relatively open patch on that fixed sphere. It is also a smooth spherical patch there: by (15) and (22), for every height in the band the corresponding relative boundary is exactly the round section of the sphere \(Q\) at that height, so the two boundaries agree throughout that band.

## 6. Propagation of the sphere across the full boundary

Fix the sphere \(Q\) obtained above, of center \(o\) and radius \(R_0>0\), and let
\[
    M=\{x\in\partial K:\text{there is an ambient neighborhood of }x
                                 \text{ on which }\partial K=Q\}.
\]
Here equality means equality of the two point sets restricted to that neighborhood. This is a nonempty relatively open subset of \(\partial K\) by Section 5.

We show it is relatively closed. Let \(x\in\partial K\) be a limit of \(M\). Since \(Q\) is closed, \(x\in Q\). If \(x\in M\) there is nothing to prove. Otherwise choose \(y\in M\), \(y\ne x\), sufficiently close that \(x,y\) are not antipodal on \(Q\) and \(0<|x-y|/2<R\). Set \(d=(x+y)/2\), and let
\[
                H=\{z:(d-o)\cdot(z-d)=0\}.
\]
The normal is nonzero since the two points are not antipodal. The plane contains both \(x\) and \(y\) (their equal squared distances to \(o\) give \((d-o)\cdot(x-y)=0\)), and the circumsphere \(Q\cap H\) within it has center \(d\) and radius \(|x-y|/2<R\), by the orthogonal decomposition about \(o\). It is a positive-radius sphere, transverse to \(Q\) at \(y\), since the plane is not tangent to \(Q\) when this radius is nonzero.

An open patch of \(Q\cap H\) near \(y\) belongs to \(M\). It contains \(m+1\) affinely independent points spanning \(H\), all differentiable boundary points of \(K\), since an open patch of a positive-radius sphere in an \(m\)-space spans that space. The plane \(H\) cuts \(\operatorname{int}K\): at any of those spherical patch points it is transverse to the tangent plane of \(Q=\partial K\), so cannot be the unique supporting tangent plane, and Section 2 identifies this with interior cutting for a plane containing boundary points. Lemma 2 gives \(K\cap H\) exactly the round ball with boundary \(Q\cap H\).

The same argument applies to every sufficiently nearby parallel translate \(H'\) of \(H\). Namely \(Q\cap H'\) still has positive radius smaller than \(R\) by continuity of its radius, and has a relative open patch in \(M\) near \(y\) by transversality and the openness of the ambient spherical equality near \(y\). This supplies \(m+1\) affinely independent differentiable boundary points of \(K\) in \(H'\). Such planes cut interior (transversality persists, or use Section 2) and their sections are exactly the balls bounded by \(Q\cap H'\) by Lemma 2. Their union in the open slab of these parallel offsets is thus exactly the corresponding part of the solid spherical ball, and by (1) their section boundaries coincide with \(\partial K\) there. In particular, in an ambient neighborhood of \(x\) within that slab the two boundaries are equal. Thus \(x\in M\), proving closedness.

Because \(\partial K\) is connected (§2), \(M=\partial K\). Hence \(\partial K\subset Q\) and is locally equal to \(Q\); it is therefore a nonempty open and closed subset of \(Q\), which is connected, so equals all of \(Q\). The convex solid with this boundary is the closed ball bounded by \(Q\): its interior is a complementary component of its boundary and convexity rules out the unbounded exterior component (two opposite outside points have midpoint inside). This proves that \(K\) is a ball after the common affine normalization. In original coordinates the solid is a homothetic ellipsoid to \(E\), and is bounded.

## 7. Converse and scope

Conversely with the fixed known ball centered at zero of radius \(R\), a homothetic copy \(K\) is a ball of some radius \(R_0>0\) and center \(o\). Every translated known boundary is \(\{x:|x-a|^2=R^2\}\). At its intersection with \(|x-o|^2=R_0^2\), subtracting the two equations gives an affine linear equation with nonzero linear part unless \(a=o\); in that exceptional concentric case the intersection is empty if radii differ, and the bodies coincide if radii equal, the latter being excluded by the problem. Thus all requested intersections are hyperplanar. A common affine change gives the ellipsoid converse, including the stated homothety relation (negative scaling gives another center-adjusted ellipsoid).

The proof uses a fixed sphere radius, not an assumed family of all radii, and never assumes the arbitrary \(K\) compact. The ability to construct arbitrarily small circumspheres of a well-conditioned simplex of local graph points, followed by the two fixed-radius spheres through such a simplex, is what allows the local and global arguments. We do not claim the general pair problem or characterize arbitrary unbounded known quadrics in this manuscript.

## References

[S] V. Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, DOI 10.17398/2605-5686.39.2.135; actual Theorems 8.9–8.10 and Problem 8.11, pp.157–158. https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf . Goodey's two-compact-body theorem is credited here precisely.

[S2] V. Soltan, *Convex hypersurfaces with hyperplanar intersections of their homothetic copies*, J. Convex Analysis 22 (2015), 145–159. Single-body homothetic-copy result, not an assumption of homothety of the presently arbitrary pair. https://journalofconvexanalysis.com/articles/jca22008/jca22008.pdf .

Standard inputs are convex Lipschitz boundary charts and subgradients, Rademacher differentiation, Lipschitz null-set preservation and Fubini, elementary section continuity, circumcenter geometry, affine interpolation, and local one-variable concavity of slice support functions. The sphere-cap criterion, open round-section family, tilted-section local sphere calculation, and connected propagation argument are supplied above.

## Verification and exact prior scope receipt

The mathematical text (36,606 bytes) received cold HARD independent reconstructions from the director/root, prior, combinatorics and discovery, covering fixed-radius sphere cap signs, local simplex circumradius control, generic normal/offset selection and closed section continuity, tilted round section interpolation, and the chord-midpoint propagation argument. Current direct source searches and dual statement-ranked raw screening of WRS (14,045) and AIRR (5,391) identified no matching one-known-ellipsoid arbitrary-solid result. The exact current source is printed p.158 Problem 8.11 of Soltan 2024, and prior results Goodey (two already compact bodies) and Soltan 2015 (known homothetic copies) are expressly credited. The new scope is ruling out an unbounded line-free convex solid paired with the known compact ellipsoid, not a first general compact-body characterization. This is scoped screening, not exhaustive priority or external peer review.
