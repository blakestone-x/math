# Quadratic metric circles force classical geometry: automatic regularity via BV rank one and Crofton ridges

## 1. Statement and scope

**Theorem.** Let \((M,d)\) be a complete continuous projective-metric plane in the sense of Kurusa: its geodesic lines are the nonempty intersections with projective lines, and the plane is either a convex open domain of an affine chart with straight metric lines, or the real projective plane of elliptic type with its geodesic metric circles. Suppose the following local uniform condition holds: about every point there is an affine coordinate neighborhood and a positive sufficiently small radius threshold such that all metric spheres with centers in a smaller neighborhood and radii below the threshold are contained in the chart and are quadratic curves (or merely contained in zero sets of nonzero polynomials of degree at most two). Then \((M,d)\) is a classical geometry, namely Euclidean, hyperbolic, or elliptic according to its type and curvature. Conversely sufficiently small metric spheres of all three classical geometries are quadratic.

In particular the hypothesis that **all the focal ellipses** are quadrics implies the classical conclusion without assuming any Finsler or differentiability hypothesis. This proves the forward implication of Kurusa's Open Question 7.6.7, *Metric Characterizations of Projective-Metric Spaces*, Surveys in Geometry II (2024), DOI https://doi.org/10.1007/978-3-031-43510-2_7, printed p. 249. In the straight models the classical converse holds for every focal ellipse. For the literal global definition on an entire elliptic projective plane, the reverse implication requires a chart convention: there are global focal sum levels in the standard elliptic metric with a corner (Section 8), even though all sufficiently small circles and the classical focal ellipses in their appropriate branch charts are quadrics.

We prove a stronger local regularity theorem: on a convex planar affine chart with continuous straight segment metric, the above local uniform quadratic sphere assumption forces the metric to agree locally with a smooth Riemannian metric of constant curvature. Completeness is only needed to pass to the global model. The key new step is to combine the classical planar Crofton representation with the rank-one theorem for derivatives of BV maps (Alberti 1993). The density of the spatial incidence measure is at first only locally integrable, not bounded; we do not assume a priori absolute continuity of the angular-offset Crofton measure.

## 2. Local charts and normals of quadratic spheres

Use a sufficiently small convex affine coordinate neighborhood \(\Omega\subset\mathbb R^2\), on which all straight segments are minimizing and the metric is continuous. In straight type this is immediate. In elliptic type inside a small chart, choose the metric diameter smaller than half the common circumference of the geodesic circles. An affine segment in that chart is a connected arc of its projective line. If this arc between its endpoints were at least half the circumference, it would contain a point at half-circumference distance from the first endpoint, contrary to the diameter bound. Thus the arc is the minimizing arc, and segment additivity holds on the chart.

The metric topology coincides locally with the affine topology. One implication is continuity. Conversely, for any interior point and sufficiently small Euclidean sphere about it inside the chart, the positive distance to the center has a strictly positive minimum on that sphere. By straight additivity any point outside that sphere within the convex chart has distance to the center at least this minimum. In the original elliptic projective plane the same topology equality also follows from compactness and continuity of the identity map into its metric topology. In the original straight domain the sphere argument applies globally at each interior point.

All work below is local, shrinking neighborhoods as needed so that every sufficiently small sphere with center in the neighborhood remains in a fixed convex chart and has the assumed quadratic property. When we say "sphere" or "ball" in this chart, we use such small radii unless a different range is specified.

### 2.1. A contained quadratic sphere is an ellipse

A small metric sphere about \(P\) meets each Euclidean ray from \(P\) in exactly one point. Indeed the distance along the ray increases strictly by segment additivity, continuously from zero to a value larger than the chosen radius before reaching the boundary of the chart. The latter bound is uniform in the ray when the radius is smaller than the minimum distance to a fixed surrounding Euclidean sphere. The radius in each direction varies continuously: a point slightly nearer or farther on the limiting ray gives strict inequalities preserved on neighboring rays, and these bracket the radial solution. The closed metric ball has the corresponding radial description, contains \(P\) strictly inside, and is compact in the chart.

Suppose its boundary is contained in \(\{q=0\}\) for a nonzero polynomial \(q\) of degree at most two. We have \(q(P)\ne0\): otherwise each line through \(P\) has three distinct roots of its restriction (the two opposite sphere points and \(P\)), so \(q\) would be identically zero on every such line and hence identically zero. The restriction to each line through \(P\) has two nonzero roots of opposite sign and thus is genuinely quadratic, with leading coefficient of sign opposite to \(q(P)\). Multiplying by a scalar, normalize \(q(P)=-1\). The degree-two homogeneous part is then positive definite. Therefore its zero set is a nondegenerate ellipse enclosing \(P\); since its two line intersections on every line through \(P\) are exactly the sphere points, the whole sphere equals this ellipse and the ball is its convex interior.

### 2.2. All focal ellipses imply the small-sphere hypothesis

Suppose all focal ellipses, as defined by the source,
\[
 \{X:d(P,X)+d(Q,X)=2r\},\qquad 2r>d(P,Q),                    \tag{1}
\]
are quadratic. Fix a small metric sphere about \(P\) contained with room to spare in a convex chart, and choose distinct points \(Q_j\to P\) in that chart. Then \(d(P,Q_j)\to0\), and
\[
 |d(P,X)+d(Q_j,X)-2d(P,X)|\le d(P,Q_j).
\]
For every point \(X\) of the small sphere, on its radial line choose points just nearer and farther from \(P\). The displayed bound and strict radial increase show that for every sufficiently large \(j\) the sum level in (1) has a root between them; taking the nearest such roots or shrinking the bracket gives \(X_j\to X\). The quadrics for these sum levels have defining polynomials of degree at most two in the chosen affine chart. Normalize coefficient norm to one and pass to a convergent subsequence. The nonzero limit \(q\) vanishes at every point of the small sphere, by the foregoing approximation. Section 2.1 shows the sphere is an ellipse. The argument works for all sufficiently small radii uniformly within a smaller coordinate neighborhood, by continuity on compact sets and the local topology equality. In elliptic type it is applied to the local chart portion of the globally defined focal level, which is sufficient.

### 2.3. The normal direction depends continuously on center and point

Let \(N_P(X)\) denote the Euclidean outward unit normal of the small metric sphere centered at \(P\) through \(X\ne P\). It satisfies
\[
 N_P(X)\cdot(X-P)>0                                             \tag{2}
\]
because the sphere bounds a strictly convex ellipse with \(P\) in its interior. The map \((P,X)\mapsto N_P(X)\) is continuous on the local open range of distinct pairs for which the sphere remains small as above.

Here are details, since no metric differentiability is assumed. Suppose \(P_j\to P\), \(X_j\to X\ne P\), with radii \(r_j=d(P_j,X_j)\to r=d(P,X)>0\). All these spheres are in a common compact coordinate neighborhood if the pair is within the permitted range. For every fixed unit direction, strict radial monotonicity and continuity of \(d\) show the corresponding radial boundary points around \(P_j\) converge to those around \(P\): points on either side of the limiting radial parameter give strict brackets, as before. Normalize each ellipse polynomial to coefficient norm one with sign negative at its interior. Every subsequential coefficient limit is nonzero and vanishes on the entire limiting sphere. By Section 2.1 it defines the very same nondegenerate ellipse, so is a scalar multiple of its normalized polynomial. The sign is fixed because the value at \(P\) is nonzero and the limiting value there is nonpositive. Thus the whole coefficient sequence converges. Gradients of these polynomials at \(X_j\) converge to the nonzero gradient at \(X\). Their normalized gradients are the outward normals, proving the assertion.

## 3. Incidence measure and the BV polar identity

The classical planar Crofton representation of continuous projective metrics gives a positive locally finite Radon measure \(\mu\) on unoriented affine lines meeting \(\Omega\), with
\[
 d(P,X)=\mu\{\ell:\ell\cap[P,X]\ne\varnothing\},
 \qquad \mu\{\ell:P\in\ell\}=0 .                               \tag{3}
\]
The measure of lines meeting any compact interior set is finite. This is the planar representation of Pogorelov, Ambartzumian and Alexander; the exact hypotheses and statement are also in De Rosa–Martínez-Granado, *Dual spaces of geodesic currents*, J. Topology (2025), DOI https://doi.org/10.1112/topo.70045, Section 5.3 before Proposition 5.8, conditions (1)–(3) and their citation [58] to Pogorelov. Only the planar theorem is used.

Parametrize lines by \((\theta,b)\), \(0\le\theta<\pi\), \(u_\theta=(\cos\theta,\sin\theta)\), \(\ell=\{x:u_\theta\cdot x=b\}\). This is a measurable parametrization, with the standard orientation reversal at its seam. Let \(\Xi\) be the incidence measure on \(\Omega\times[0,\pi)\) defined by
\[
 \int \psi(x,\theta)\,d\Xi(x,\theta)
 =\int \left(\int_{\ell\cap\Omega}\psi(x,\theta_\ell)\,
                 d\mathcal H^1(x)\right)d\mu(\ell)               \tag{4}
\]
for nonnegative measurable \(\psi\). Its spatial projection \(\sigma\) is a locally finite positive Radon measure: the mass over a compact set is bounded by its enclosing box diameter times the finite measure of lines meeting that box (take the box in the convex chart, or use a finite interior cover). Disintegrate the \(\theta\) coordinate with respect to \(\sigma\), obtaining a measurable probability kernel \(\kappa_x\) on \([0,\pi)\):
\[
 d\Xi(x,\theta)=d\sigma(x)\,d\kappa_x(\theta).                    \tag{5}
\]
Existence is ordinary disintegration on standard Borel spaces, since the measures are sigma finite. Conditional kernels are only used \(\sigma\)-almost everywhere.

For each fixed focal point \(P\), the function \(D_P(x)=d(P,x)\) is locally of bounded variation. Indeed, apart from null pencil incidences, the integrand in (3) is \(|1_{\{u_\theta\cdot P>b\}}-1_{\{u_\theta\cdot x>b\}}|\). For a fixed line, the distributional derivative in \(x\) is the oriented normal times its line length measure, with sign \(1-2\,1_{\{u_\theta\cdot P>b\}}\). Formula (4) therefore dominates the derivative on compact sets and identifies it by Fubini against test functions. Lines missing a compact neighborhood have constant indicator there and contribute zero derivative. More formally, for each compactly supported smooth test field within \(\Omega\), choose a compact convex set containing its support and \(P\) (a finite convex hull of compact neighborhoods stays in the convex chart). The mass of lines meeting this set is finite; all other integrands vanish on the support, so ordinary Fubini applies. The derivative of a halfspace indicator is its inward normal for the distributional derivative convention \(D1_H=-\nu_{\rm outward}\mathcal H^1\lfloor\partial H\). On incidences \(x\in\ell\), the foregoing sign equals \(\operatorname{sgn}(u_\theta\cdot(x-P))\). The zero-pencil condition in (3) removes ambiguous signs for each fixed \(P\); in particular all identities hold simultaneously for any chosen countable set of centers. We obtain the vector-measure identity
\[
 DD_P=V_P(x)\,\sigma(dx),\qquad
 V_P(x)=\int \operatorname{sgn}(u_\theta\cdot(x-P))\,u_\theta\,
                       d\kappa_x(\theta),                       \tag{6}
\]
with \(\operatorname{sgn}0=0\), immaterial on those incidences. In particular \(|V_P|\le1\), and
\[
 (x-P)\cdot V_P(x)=\int |u_\theta\cdot(x-P)|\,d\kappa_x(\theta).
                                                                    \tag{7}
\]
For each \(x\) with a probability kernel, the right side is strictly positive for every \(P\ne x\), except possibly those \(P\) on one affine line through \(x\): the exception is possible only if \(\kappa_x\) is concentrated on one unoriented normal direction.

On the other hand, the coarea formula for BV functions gives the polar direction of \(DD_P\) in the local range \(0<d(P,x)<r_*\) where all spheres are the stated ellipses. Specifically the vector and total-variation identities are
\[
 DD_P=\int_0^\infty D1_{\{D_P>t\}}\,dt,\qquad
 |DD_P|=\int_0^\infty |D1_{\{D_P>t\}}|\,dt.
\]
Within the small-radius range, the superlevel is the exterior of the ellipsoidal ball, so its indicator derivative is \(N_P(x)\mathcal H^1\lfloor\{D_P=t\}\). The outward sign follows because the superlevel has inward normal equal to the ball's outward normal. For any smaller open range of \(x\)'s with distances in this interval, only \(t\)'s in the interval contribute; for other \(t\) the derivative is supported on \(\{D_P=t\}\), by continuity. Since at each boundary point \(N_P(x)\) is its normal for the unique radius \(D_P(x)\), independent of the integration dummy \(t\), the two coarea identities give
\[
 DD_P=N_P(x)|DD_P|.                                            \tag{8}
\]
All quantities are measurable, indeed the normal field is continuous by Section 2.3. Comparing (6) and (8) yields
\[
 V_P(x)=|V_P(x)|N_P(x)                                         \tag{9}
\]
for \(\sigma\)-almost every \(x\) in the small-radius range, whenever \(V_P(x)\ne0\) (the equality is also valid for zero). Importantly this is an identity for singular derivatives as well as ordinary densities.

## 4. Alberti rank one eliminates singular incidence and rank-one angular kernels

Let \(\mathcal P\) be a countable dense set in the smaller coordinate neighborhood of centers, and restrict attention to a still smaller neighborhood of spatial points, so for every spatial point \(x\) all sufficiently nearby centers \(P\in\mathcal P\) have their sphere through \(x\) in the local radius range. By countability choose full \(\sigma\)-measure sets simultaneously for (6)–(9) for every \(P\in\mathcal P\) where applicable. Write the Lebesgue decomposition
\[
 \sigma=a(x)\,dx+\sigma_s,\qquad a\ge0,\quad a\in L^1_{\rm loc}.
\]
Alberti's rank-one theorem for BV vector maps says that the Radon–Nikodym matrix of the singular derivative with respect to its total variation has rank one almost everywhere for that total variation. See G. Alberti, *Rank one property for derivatives of functions with bounded variation*, Proc. Roy. Soc. Edinburgh Sect. A 123 (1993), 239–274, https://web.dm.unipi.it/alberti/ricerca/1989-91/rangouno.pdf.

Apply it to the vector map \((D_P,D_Q)\in BV_{\rm loc}(\Omega;\mathbb R^2)\) for every pair \(P,Q\in\mathcal P\). By (6), its singular derivative matrix has rows \(V_P,V_Q\) and measure factor \(\sigma_s\). Where the matrix is nonzero, its total variation relative to \(\sigma_s\) is the Frobenius norm of the matrix, which is positive there; hence Alberti's theorem implies the two rows are parallel for \(\sigma_s\)-almost every \(x\). Where both vanish there is no condition needed. Again intersect the countably many full-measure sets.

At any such \(x\) in the smaller neighborhood, suppose the singular measure has mass there in the measure-theoretic sense of being in this full set. By (7), among all sufficiently near centers in \(\mathcal P\setminus\{x\}\), the vectors \(V_P(x)\) are nonzero except possibly centers on one affine line through \(x\). There is at least one nonzero, and the pairwise rank condition forces all these nonzero vectors to lie in a single one-dimensional linear subspace \(L_x\). The corresponding centers are dense in a sufficiently small punctured neighborhood of \(x\) (the complement of a line is open dense, and \(\mathcal P\) is dense). Equation (9) says that their sphere normals \(N_P(x)\) belong to \(L_x\). By continuity of the normal as a function of \(P\) from Section 2.3, the same holds for every sufficiently near \(P\ne x\). Choose such a center on the affine line through \(x\) perpendicular to \(L_x\). This contradicts (2). Thus no point in the full \(\sigma_s\)-measure set within the smaller neighborhood can exist, and
\[
 \sigma_s=0\quad\hbox{there}.                                  \tag{10}
\]
By covering the original local chart with such smaller neighborhoods, or just restricting to one connected smaller chart for the rest of the proof, we have \(\sigma=a(x)\,dx\).

Exactly the same normal argument excludes a conditional angular kernel supported on a single unoriented direction for \(\sigma\)-almost every \(x\). If \(\kappa_x\) were concentrated on one such direction, (6) would make all nonzero \(V_P(x)\) parallel to it (without using Alberti). Equation (7) again says only the centers on one affine line can be exceptions. The same density, continuity and (2) contradiction applies. Hence
\[
 \kappa_x\text{ is not concentrated at a single normal direction
 for }\sigma\text{-almost every }x.                           \tag{11}
\]

This proves absolute continuity of the spatial incidence measure, and nondegeneracy of its angular conditionals, rather than assuming either. It has not yet proved a bounded density, or absolute continuity of the original line measure in its angular-offset coordinates.

## 5. Euclidean tangent norms from rescaled ellipsoidal balls

Define, for almost every \(x\) and every \(v\),
\[
 F(x,v)=a(x)\int|u_\theta\cdot v|\,d\kappa_x(\theta).              \tag{12}
\]
On the zero-density set define it to be zero, and modify exceptional null sets arbitrarily to make it measurable everywhere. This is an even seminorm in \(v\) at each point, and
\[
 0\le F(x,v)\le a(x)|v|,\qquad a\in L^1_{\rm loc}.               \tag{13}
\]
By (11) it is a genuine norm at almost every point with \(a(x)>0\). No upper bound on \(a\) has been obtained.

We justify the segment formula needed for tangent limits by slicing. Fix a Euclidean unit direction \(v\), its perpendicular \(w\), and coordinates \(x=sw+tv\). Lines with \(u_\theta\cdot v\ne0\) meet each parallel \(v\)-line in one point. Projection of the arc length on such a line to its \(s\)-coordinate has Jacobian \(|u_\theta\cdot v|\); this follows by taking its unit tangent \(u_\theta^\perp\), whose scalar projection on \(w\) has absolute value \(|u_\theta\cdot v|\). Thus for any nonnegative compactly supported test function \(\phi(s,t)\), Tonelli and the ordinary one-dimensional linear change of variables along the incident lines give
\[
\begin{split}
 \int \phi(s,t)F(sw+tv,v)\,ds\,dt
 &=\int |u_\theta\cdot v|\,\phi(s(x),t(x))\,d\Xi(x,\theta)\\
 &=\int ds\int \phi(s,t)\,d\eta_s(t),                            \tag{14}
\end{split}
\]
where \(\eta_s\) is the pushforward of \(\mu\) restricted to nonparallel lines whose intersection with the \(v\)-line at offset \(s\) lies in the chart, by their intersection parameter \(t\). Locally these measures are finite by the compact line-mass property; the identity can be exhausted over compact subintervals, and a countable test-function family gives equality of conditional measures for almost every \(s\). Thus for almost every \(s\),
\[
 d\eta_s(t)=F(sw+tv,v)\,dt
\]
on its interval in the convex chart. Lines parallel to \(v\) either do not meet this line, or coincide with it; the latter line has \(\mu\) mass zero by (3). Point pencils are also null, so (3) identifies the mass of every interval of \(\eta_s\) with the distance of its endpoints. Consequently, for this full-measure set of parallel lines, simultaneously for every pair of their points,
\[
 d(x,y)=\int_0^1 F(x+t(y-x),y-x)\,dt.                            \tag{15}
\]
The scaling in this formula follows from positive homogeneity of \(F\).

For all fixed rational displacement vectors \(b\in\mathbb Q^2\setminus\{0\}\), (15) holds for almost every base point \(x\) and all sufficiently small positive displacements along \(b\), by the preceding slicing with \(v=b/|b|\). Therefore
\[
 \epsilon^{-1}d(x,x+\epsilon b)\ \longrightarrow\ F(x,b)
 \quad\hbox{in }L^1_{\rm loc}(dx),\qquad \epsilon\downarrow0.      \tag{16}
\]
Indeed the formula is the average of \(F(x+t\epsilon b,b)\), and translation is continuous in local \(L^1\), uniformly for translations of norm \(O(\epsilon)\) after restricting to a larger compact neighborhood. Countable diagonal subsequence extraction gives a single sequence \(\epsilon_j\downarrow0\) for which (16) holds almost everywhere simultaneously for every rational \(b\).

At a point of this full-measure set with \(a(x)>0\) and (11), put \(K=\{v:F(x,v)\le1\}\), the compact centrally symmetric norm unit ball with interior. For large \(j\) the rescaled closed metric balls
\[
 E_j=\epsilon_j^{-1}\big(\overline B_d(x,\epsilon_j)-x\big)
\]
are closed ellipses with zero in their interiors, by the hypothesis and Section 2.1. For each rational \(b\) with \(F(x,b)<1\), (16) puts \(b\) inside \(E_j\) for all sufficiently large \(j\); for \(F(x,b)>1\), it puts \(b\) outside \(E_j\) for all sufficiently large \(j\).

We check carefully that these rational tests imply \(E_j\to K\) in Hausdorff distance. Choose finitely many rational points strictly inside \(K\) whose convex hull contains a fixed small Euclidean ball about zero. For all large \(j\), convexity of \(E_j\) then gives a common inner ball \(rB\). If the ellipses are not uniformly bounded, pass to a sequence of points \(y_j\in E_j\), \(|y_j|\to\infty\), with \(y_j/|y_j|\to u\). For a sufficiently large fixed \(T\), \(F(x,Tu)>1\). Convexity and the inner ball imply the ball centered at \(T y_j/|y_j|\) with radius \( (1-T/|y_j|)r\) lies in \(E_j\). For large \(j\) this contains a fixed rational point near \(Tu\) with \(F(x,b)>1\), contradiction. So the ellipses are uniformly bounded. Every Hausdorff subsequential limit \(L\) is compact convex and contains the inner ball; all rational points in the interior of \(K\) belong to \(L\), so \(K\subseteq L\). If \(L\setminus K\) is nonempty, its interior contains a point outside \(K\) by convexity and the common interior. Choose a rational point there with \(F>1\); for Hausdorff convergence of convex bodies with a common inner ball, every point in the limiting interior belongs to the approximating bodies eventually (e.g. use support functions and strict inner support margin). This contradicts the rational exterior test. Thus \(L=K\) and the entire sequence converges. The ellipse family is closed under Hausdorff limits with uniform inner and outer balls: write \(E_j=c_j+T_jB\) with \(T_j\) symmetric positive definite. The center norms and eigenvalues above are bounded by the outer ball, and every width is at least \(2r\), hence the smallest eigenvalue is at least \(r\); a subsequential limit is still an ellipse. Therefore \(K\) is a centered ellipse by its central symmetry.

We conclude that for almost every \(x\),
\[
 F(x,v)=\sqrt{v^TG(x)v}\quad\text{for every }v,\qquad
 G(x)>0\text{ or }G(x)=0.                                      \tag{17}
\]
The matrix is measurable by polarization at a fixed finite set of vectors. The zero alternative is exactly \(a(x)=0\) almost everywhere. From (13),
\[
 \sqrt{\lambda_{\max}(G(x))}\le a(x)\in L^1_{\rm loc}.            \tag{18}
\]
This integrability, rather than an assumed essential upper bound on \(G\), will be sufficient to exclude singularities in the final tensor.

## 6. Angular inversion, ridge equations, and smoothness

For each point in the full-measure set of (17), the angular representation (12) is the cosine transform of the finite measure \(a(x)\kappa_x\) on the circle of normal angles modulo \(\pi\). The identity
\[
 (D_\phi^2+1)|\cos(\phi-\theta)|=2\delta_{\theta+\pi/2}
\]
in periodic distributions follows from the derivative jump two at the absolute cosine's zero. For a positive definite symmetric \(2\times2\) matrix \(G\) and \(v_\theta=u_\theta^\perp\), direct differentiation gives
\[
 (D_\phi^2+1)\sqrt{w_\phi^TGw_\phi}
       =\frac{\det G}{(w_\phi^TGw_\phi)^{3/2}},
 \qquad w_\phi=(\cos\phi,\sin\phi).
\]
It follows from (17) that the angular measure is absolutely continuous, with density
\[
 h(x,\theta)=
 \begin{cases}
 \displaystyle\frac{\det G(x)}{2(v_\theta^TG(x)v_\theta)^{3/2}},
                  &G(x)>0,\\[4pt]
 0,&G(x)=0.
 \end{cases}                                                     \tag{19}
\]
When \(G=0\) the angular measure is zero since \(a=0\); equivalently the positive cosine integral vanishes. Formula (19) is jointly measurable. By (5) and (10), the incidence measure itself is
\[
 d\Xi=h(x,\theta)\,dx\,d\theta .
\]

We now prove absolute continuity of the original Crofton measure. The change of coordinates
\[
 (\theta,b,s)\longmapsto(\theta,x=b u_\theta+s v_\theta)
\]
preserves the product Lebesgue measure in the last two variables for each \(\theta\). In these coordinates (4) is just the restriction of \(d\mu(\theta,b)\,ds\) to \(x\in\Omega\). For any fixed line meeting the chart, there is a small angular-offset neighborhood of it and a common interval of \(s\)'s of positive length with all corresponding points inside \(\Omega\). This follows by taking an interior point on the line and a small surrounding chart ball. If \(Z\) is a Lebesgue-null angular-offset subset of this neighborhood, its product with that interval is Lebesgue-null under the coordinate transformation, hence is \(\Xi\)-null. Its \(\Xi\)-measure is exactly the interval length times \(\mu(Z)\), so \(\mu(Z)=0\). A countable local covering proves \(\mu\) is absolutely continuous on the line space of the chart,
\[
 d\mu=f(\theta,b)\,d\theta\,db ,
\]
with \(f\ge0\) locally integrable. The incidence coordinate change then identifies
\[
 f(\theta,u_\theta\cdot x)=h(x,\theta)
\quad\hbox{for almost every }(x,\theta).                         \tag{20}
\]

First, \(G>0\) almost everywhere on any connected chart under consideration. Indeed the indicator \(z(x)=1_{\{G(x)>0\}}\) equals \(1_{\{f(\theta,u_\theta\cdot x)>0\}}\) for almost every \((x,\theta)\) by (19)–(20). For almost every angle the latter is a ridge function constant along \(v_\theta\); its distributional derivative in that direction is zero. Pick two independent good directions to infer both derivatives of \(z\) vanish, whence \(z\) is constant almost everywhere on the connected chart. If it were zero, (15) would make the distance on almost every line in a fixed direction identically zero for its endpoints in the chart, impossible. This proves the assertion.

Define the determinant-normalized tensor
\[
 A=G/(\det G)^{2/3}
\]
on the full-measure positive set, with arbitrary positive definite values on its null complement. Equations (19)–(20) imply
\[
 v_\theta^TA(x)v_\theta
       =\big(2f(\theta,u_\theta\cdot x)\big)^{-2/3}                 \tag{21}
\]
for almost every \((x,\theta)\), and the right side is finite positive almost everywhere. This is the same ridge mechanism as in the companion proof of Ptolemaic projective regularity ([immutable proof](https://github.com/blakestone-x/math/blob/28d6c8e709970f6f43834b9a9da8964b5928c063/Geometry/Kurusa-OpenQuestion7-3-3-PtolemaicProjectiveMetrics-AutomaticCroftonRegularity-BeltramiClassification-20270101/paper.md), Section 4), but here the available control from (18) is only integrability, so the final exclusion of determinant zeros requires a different argument. We give all required details.

### 6.1. Local essential boundedness of the normalized tensor

Choose three pairwise nonparallel good directions \(v_1,v_2,v_3\) from the full-measure set in (21). Write \(v_3=\alpha v_1+\beta v_2\) with both coefficients nonzero, and use coordinates \(E_1=\alpha v_1,E_2=\beta v_2\), so \(v_3=E_1+E_2\). The three ridge identities for the matrix \(\widetilde A=E^TAE\) in this basis, on a coordinate square \((-h,h)^2\) about any interior point, take the form
\[
 \widetilde A_{11}=a_1(y),\qquad \widetilde A_{22}=c_1(x),\qquad
 a_1(y)+2\widetilde A_{12}+c_1(x)=b_1(x-y).                      \tag{22}
\]
The three scalar functions are finite almost everywhere on their required intervals by Fubini and the positive lengths of coordinate slices. Choose \(M\) so large that the exceptional sets where \(c_1>M\) on \((-h/2,h/2)\) and \(b_1>M\) on \((-h,h)\) each have measure less than \(h/4\). For almost every \(y\in(-h/2,h/2)\), choose \(x\in(-h/2,h/2)\) outside both exceptional sets (translate the second by \(y\)) and the null subset on that slice where (22) or positivity fails. The triangle inequality for the positive quadratic norm at that point yields
\[
 \sqrt{a_1(y)}\le\sqrt{b_1(x-y)}+\sqrt{c_1(x)}\le2\sqrt M.
\]
Hence \(a_1\) is essentially bounded on the small interval. Interchange the coordinates and repeat (with a large threshold for \(a_1\) and \(b_1\)) to bound \(c_1\) there. Positivity bounds \(|\widetilde A_{12}|\le\sqrt{a_1c_1}\). This establishes \(A\in L^\infty_{\rm loc}\) without any assumption on \(f\) or \(G\) being bounded.

### 6.2. The distributional Killing tensor equations

For almost every unit \(v\), (21) gives
\[
 (v\cdot\nabla)(v^TAv)=0
\]
in distributions, since the right side of (21) depends only on the perpendicular coordinate. Testing against any compact smooth function and viewing the result as a homogeneous cubic polynomial in \(v\), its almost-everywhere vanishing on the circle forces all coefficients zero. In the original affine Euclidean coordinates the equations are
\[
 \partial_x A_{11}=0,\quad\partial_y A_{22}=0,\quad
 \partial_y A_{11}+2\partial_x A_{12}=0,\quad
 \partial_x A_{22}+2\partial_y A_{12}=0.                         \tag{23}
\]
On any rectangle, \(A_{11}\) depends only on \(y\), \(A_{22}\) only on \(x\), in distributions. Commuting the mixed derivatives in the last two equations gives equality of their second derivatives, a distribution in \(y\) equal to one in \(x\) on a product rectangle, hence constant (test tensor products with prescribed integrals). Integrating twice and then integrating the remaining equations gives real constants \(k,\ell,m,p,q,r\) with
\[
 A_{11}=ky^2+\ell y+m,\quad A_{22}=kx^2+px+q,\qquad
 A_{12}=-kxy-\ell x/2-py/2+r.                                  \tag{24}
\]
These smooth polynomial representatives agree on overlaps by almost-everywhere equality, so define a smooth tensor. By continuity it is positive semidefinite everywhere and positive definite almost everywhere.

### 6.3. Integrability excludes every zero of the determinant

We have the identity \(G=A/(\det A)^2\) almost everywhere, obtained by taking determinants in the definition of \(A\). Suppose the smooth positive-semidefinite \(A\) is singular at an interior point \(x_0\). Use \(r=|x-x_0|\) in a small Euclidean coordinate ball. The nonnegative smooth function \(\det A\) has a zero minimum at \(x_0\), hence has zero gradient there and satisfies \(\det A(x)\le Cr^2\).

If \(A(x_0)\) has rank one, its largest eigenvalue is bounded below by a positive constant on this ball. Thus at almost every \(x\) in the punctured ball with \(\det A>0\),
\[
 \sqrt{\lambda_{\max}(G(x))}
 =\frac{\sqrt{\lambda_{\max}(A(x))}}{\det A(x)}
 \ge c\,r^{-2}.
\]
The right side is not integrable near a point in two dimensions, contradicting (18).

If \(A(x_0)=0\), every quadratic evaluation \(u^TAu\) has zero gradient there by its local nonnegative minimum. Polarization gives zero gradients for all entries, so \(\lambda_{\max}(A(x))\le Cr^2\). Write \(\Lambda=\lambda_{\max}(A(x))>0\) on its full-measure positive set; positivity gives \(\det A\le\Lambda^2\), hence
\[
 \sqrt{\lambda_{\max}(G(x))}
   =\frac{\sqrt\Lambda}{\det A(x)}
   \ge\Lambda^{-3/2}\ge c\,r^{-3}.
\]
Again this contradicts (18). These are all possible singular cases. Thus \(A\) is everywhere positive definite and
\[
 \widehat G=A/(\det A)^2                                         \tag{25}
\]
is a smooth everywhere positive definite Riemannian metric agreeing with \(G\) almost everywhere.

## 7. From local regularity to a classical geometry

The segment formula (15), for any fixed rational direction, and (17), (25) imply the given distance equals the smooth Riemannian length integral on every segment on almost every parallel line in that direction. Translate the line slightly to approximate an arbitrary interior segment, using continuity of the given distance and the smooth length and the positive distance of the segment to the chart boundary. This extends the identity to every line in that rational direction. Approximate any other direction by rational directions, keeping one endpoint fixed and the other converging inside the chart. The same continuity argument yields the identity on every interior segment.

It follows that locally the distance is the Riemannian distance: a segment supplies one candidate curve of length equal to the endpoint distance, while polygonal approximation of any piecewise smooth curve and the triangle inequality show that its length is no smaller than the endpoint distance. The approximations converge in length because the tensor is smooth on a compact neighborhood of the curve. Thus the straight affine lines are unparametrized geodesics of this smooth Riemannian metric, and by the classical Beltrami theorem its curvature is constant.

Apply this construction on overlapping smaller convex charts. The resulting tensors agree under the coordinate transformations because each gives the original local distance, and the infinitesimal length of every vector is determined by that distance; the projective coordinate transition functions are smooth. Thus there is a smooth Riemannian metric globally, with the same curvature constant across connected overlapping charts. The global distance also agrees: each minimizing original metric arc can be divided into small chart segments, whose smooth lengths agree with its metric segment lengths; conversely any piecewise smooth curve's length bounds the original endpoint distance by the local identities and subdivision. This yields equality with the intrinsic Riemannian distance.

For the straight type, the open convex domain is simply connected and noncompact, and completeness gives a complete simply connected Riemannian space form. Positive curvature is excluded by compactness from Bonnet–Myers. Thus it is Euclidean or hyperbolic. Its isometry to the corresponding straight projective model takes geodesics to geodesics and is locally, hence globally on the domain, projective by the fundamental theorem of projective geometry. For the elliptic type the underlying manifold is \(\mathbb{RP}^2\), compact with universal cover \(S^2\). A complete constant-curvature metric on it must have positive curvature (its complete simply connected cover is compact); the cover is the round sphere of the corresponding radius. The nontrivial deck transformation is a fixed-point-free orthogonal involution on that round sphere, hence the antipodal map (any \(+1\) eigenvector would give a fixed point). The quotient is the classical elliptic model. This proves the forward theorem.

Conversely in a classical model the small metric spheres are quadrics. In the Euclidean and Klein models this follows from the ordinary quadratic formulas or the hyperboloid inner product formula; locally in the elliptic model the distance to a fixed center is the arc cosine of the absolute spherical inner product, and on a sufficiently small center chart the sign of the inner product is fixed, giving a projective quadratic equation after squaring. These are classical facts and do not require the present argument.

## 8. Literal full focal ellipses and the elliptic qualification

In Euclidean and hyperbolic geometry every nondegenerate full focal sum level is a projective quadric. For reference, in the Klein chart of curvature \(-1\), put foci on the first axis at metric distances \(f>0\) from their midpoint, and let \(a>f\) be half the prescribed metric sum. If the distances to the foci are \(A,B\), then with \(\gamma=(1-|x|^2)^{-1/2}\),
\[
 \cosh A+\cosh B=2\gamma\cosh f,\qquad
 \cosh A-\cosh B=\pm 2\gamma x_1\sinh f.
\]
Writing \(m=(A-B)/2\) and using \((A+B)/2=a\) gives
\[
 \gamma^2\left(\frac{\cosh^2 f}{\cosh^2 a}
      -\frac{x_1^2\sinh^2 f}{\sinh^2 a}\right)=1.
\]
Equivalently,
\[
 \left(1-\frac{\sinh^2 f}{\sinh^2 a}\right)x_1^2+x_2^2
       =1-\frac{\cosh^2 f}{\cosh^2 a}.                           \tag{26}
\]
Both coefficients on the left are positive. The converse follows from the same identities: the displayed equation supplies real numbers \(\cosh m=\gamma\cosh f/\cosh a>0\) and \(\sinh m=(\cosh A-\cosh B)/(2\sinh a)\) with hyperbolic difference of squares one, so \(\cosh A=\cosh(a+m)\), \(\cosh B=\cosh(a-m)\). Then \(|m|\le a\): indeed if \(|m|>a\), the reverse triangle inequality \(|A-B|\le 2f<2a\) would fail since the values would be \(|a+m|,|a-m|\) and their difference in absolute value would be \(2a\). Thus \(A+B=2a\). This also explicitly checks the global ellipse description in the straight hyperbolic case. Curvature scaling and projective transformations preserve the assertion. The Euclidean formula is the usual two-focus ellipse.

The source's printed definitions (D1), (D2) on pp. 246–247 use the full sets of points of the projective-metric plane. In the entire elliptic projective plane one must distinguish full global levels from a local branch chart. In the unit-curvature standard elliptic model write the foci as distinct unit vectors \(P,Q\in S^2\) with angle between them in \((0,\pi/2)\), representing their projective classes. Distances are \(\arccos|P\cdot X|\) and \(\arccos|Q\cdot X|\), for a unit representative \(X\). Near the common perpendicular point, choose a spherical lift and use
\[
 \alpha=P\cdot X,\qquad \beta=Q\cdot X
\]
as local smooth coordinates. Their differentials are independent at the common perpendicular point because \(P,Q\) are independent tangent vectors there, so these are valid coordinates on a neighborhood by the inverse function theorem. Choose \(\alpha=0\) and \(\beta=\beta_0>0\) sufficiently small in that neighborhood. The sum level at
\[
 S=\pi/2+\arccos\beta_0
\]
is nondegenerate in the source sense \(S>d(P,Q)\) and lies strictly below \(\pi\). Locally \(\beta>0\) and the sum condition reads
\[
 \beta=\cos(S-\arccos|\alpha|).
\]
At \(\alpha=0\), the right and left derivatives are opposite and nonzero, since \(\sin(S-\pi/2)=\sqrt{1-\beta_0^2}>0\). Thus the full focal ellipse contains a genuine corner, two arcs with different tangent lines. This remains a corner under the smooth change to affine projective coordinates. An irreducible quadratic curve in a plane cannot have this corner: a quadratic whose gradient vanishes at a real zero is, after translation to that zero, a homogeneous quadratic, and two distinct real crossing tangents force factorization into two real lines. Otherwise its real smooth locus has a unique tangent. Consequently the global level is not a quadric in the literal full-projective-plane sense. Even without the source's irreducibility convention, neither of the two local arcs is a straight projective line. To check this explicitly, let \(\gamma=P\cdot Q=\cos d(P,Q)\in(0,1)\), choose \(\beta_0\) small enough that \(S>\pi-d(P,Q)\), and write \(c=\cos S<-\gamma\). Squaring the cosine addition identity on the two sides of \(\alpha=0\) yields respectively the homogeneous quadratic equations
\[
 (P\cdot Y)^2+(Q\cdot Y)^2\mp2c(P\cdot Y)(Q\cdot Y)
           -(1-c^2)|Y|^2=0
\]
for homogeneous real coordinates \(Y\). For the minus sign, the eigenvalues in the directions \(P+Q,P-Q\), and their common perpendicular, are
\((1-c)(\gamma-c)\), \((1+c)(c-\gamma)\), and \(-(1-c^2)\).
For the plus sign replace \(c\) by \(-c\). All eigenvalues are nonzero because \(c<-\gamma\), \(0<\gamma<1\), and \(-1<c<1\). Both branch curves thus lie on nondegenerate conics and no nontrivial arc of either is a projective line. A reducible degree-two polynomial also cannot contain either such arc.

Hence, under the exact global level definition, the all-focal-ellipse property classifies the straight Euclidean and hyperbolic models (our forward theorem first forces classicality; the standard elliptic model then fails the global property). If the intended question uses an appropriate chosen local branch chart in elliptic geometry, the automatic classicality implication still holds whenever the local levels with coalescing foci yield the small metric spheres; the classical local formulas supply the corresponding converse. No restriction to a single focal ellipse in a Hilbert geometry is proved here. The companion single-profile counterexamples are for general non-Minkowski smooth projective metrics, not Hilbert metrics.

## 9. References and dependencies

* Á. Kurusa, *Metric Characterizations of Projective-Metric Spaces*, Surveys in Geometry II (2024), pp. 225–256, DOI https://doi.org/10.1007/978-3-031-43510-2_7, definitions (D1),(D2) pp. 246–247, Theorems 7.6.3–7.6.5 and Open Question 7.6.7 p. 249. In particular the known statement for the Minkowski plane that one elliptical quadric suffices and the Hilbert one-circle theorem are not claimed as new.
* Á. Kurusa, *Quadratic ellipsoids in Minkowski geometries*, Aequationes Math. (2021), DOI https://doi.org/10.1007/s00010-021-00839-1, restricted antecedent.
* A. V. Pogorelov, *Complete solution of Hilbert's fourth problem*, Dokl. Akad. Nauk SSSR 208 (1973), 48–51; R. V. Ambartzumian, *A note on pseudo-metrics in the plane*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 37 (1976), 145–155; J. W. Alexander, *Planes for which the lines are the shortest paths between points*, Illinois J. Math. 22 (1978), 177–190. The classical planar Crofton representation is used as a theorem.
* L. De Rosa and D. Martínez-Granado, *Dual spaces of geodesic currents*, J. Topology 18 (2025), DOI https://doi.org/10.1112/topo.70045, Section 5.3 preceding Proposition 5.8, explicit planar Crofton representation and its reference [58].
* G. Alberti, *Rank one property for derivatives of functions with bounded variation*, Proc. Roy. Soc. Edinburgh Section A 123 (1993), 239–274, https://web.dm.unipi.it/alberti/ricerca/1989-91/rangouno.pdf. The exact singular derivative rank-one theorem is imported.
* L. Ambrosio, N. Fusco and D. Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, Oxford (2000), Theorem 3.40 (BV coarea identities for the derivative and total variation).
* The classical smooth Beltrami constant-curvature theorem and complete space-form classification, used only after the new automatic regularity.

The critical distinction from the companion Ptolemy proof is the source of regularity: there the quadrilateral cut-mass inequality implies a bounded angular-offset density directly; here the geometry of ellipsoidal metric spheres gives the directions of the BV distance-function derivative vectors even on their singular parts. The rank-one theorem and the three-way incompatibility with ellipse normals eliminate singular spatial incidence. Rescaled ellipsoid geometry then gives Euclidean tangents. Only after angular inversion is the Crofton measure itself known to be absolutely continuous, and its density need not be initially bounded. A normalized Killing tensor and the quantitative nonintegrability of any determinant zero bridge the remaining gap.

## Independent audit and exact scope (January 1, 2027)

The full 42,826-byte mathematical proof was independently reconstructed and passed by root, discovery, combinatorics and prior-art lanes. The root additionally passed the revised 44,060-byte version, including the direct nondegenerate-conic branch check in the elliptic global qualification; the earlier Ptolemaic companion is now cited at its immutable publication. The actual 2024 indexed source distinguishes the universal ellipse question from one-ellipse and one-circle subclass results; Alberti's 1993 primary paper and the stated BV coarea theorem were directly checked. Live raw WRS (14,045 records), AIRR (5,265 records, 19:15 UTC), own repository screening and targeted current primary-source searches found no matching result for the scope of arbitrary continuous projective metrics with locally uniform quadratic small spheres (rather than the credited already smooth/Finsler or Minkowski/Hilbert subclass antecedents). This is a scoped prior-art screen, not a claim of externally certified priority.
