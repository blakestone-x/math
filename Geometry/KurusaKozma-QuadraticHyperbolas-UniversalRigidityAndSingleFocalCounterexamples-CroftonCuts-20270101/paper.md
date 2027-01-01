# Universal quadratic hyperbolas force classical geometry, but one never suffices in general

## Results and source distinctions

We distinguish two different source questions.

1. Kurusa and Kozma, *Projective-metric spaces with quadratic hyperbolas*, manuscript dated September 7, 2017, actual first page at https://www.math.u-szeged.hu/tagok/kozma/public/prmhypeq.pdf, asks whether a projective-metric space is classical if it has **one** quadratic hyperbola. Their definition (D1) is the full set of points \(X\) with \( |d(P,X)-d(Q,X)|=2a\), where \(0<2a<d(P,Q)\). Their Theorems 4.3 and 5.6 establish the indicated Minkowski and analytic Hilbert special cases. We give a negative answer in general, even for a complete smooth strongly convex reversible projective Finsler metric on the whole affine plane. In fact every hyperbola for every focal pair in a fixed nonempty open ball can be exactly Euclidean, and the space still need not be classical.

2. Kurusa, *Metric Characterizations of Projective-Metric Spaces*, Surveys in Geometry II (2024), pp. 225–256, DOI https://doi.org/10.1007/978-3-031-43510-2_7, printed p. 249, Open Question 7.6.8 asks whether **all** hyperbolas being intersections with hyperbolic quadrics is equivalent to classical geometry. We give the positive classification of straight projective-metric planes, using only the existence of quadratic levels tending to zero for each focal pair. The literal global definition on the entire real projective plane in the elliptic type introduces a separate obstruction: even the classical elliptic model has four intersections of a small absolute-difference level with a focal projective line, so it cannot meet this global single-quadric requirement. Accordingly the exact global classification is Euclidean or hyperbolic, and the elliptic converse requires a chart/branch convention rather than the literal global set. We do not claim the 2024 universal ellipse question 7.6.7 follows from the single-profile counterexamples below.

We use the source's definition of projective metric: the metric is complete, continuous in the ordinary projective topology, and its geodesic lines are precisely the intersections with projective lines, with lines isometric to ordinary real lines in straight type or to metric circles of common circumference in elliptic type. In the straight case these conditions mean uniqueness of metric segments as sets and additivity along them. The noncollinear strict triangle inequality follows because equality would concatenate two minimizing segments into another minimizing segment not contained in one projective line. In elliptic type, the induced distance on each line is the circle distance, as in the source definition.

## 1. A universal rigidity theorem for straight projective metrics

**Theorem 1.** Let \((\Omega,d)\) be a complete continuous straight projective-metric plane. Suppose that for every distinct \(P,Q\in\Omega\), there is a sequence \(a_j>0\) tending to zero, with \(a_j<d(P,Q)\), such that the set
\[
 \{X\in\Omega: |d(P,X)-d(Q,X)|=a_j\}
\]
is contained in the zero set of a nonzero polynomial of degree at most two in affine coordinates. Then the plane is a model of Euclidean or hyperbolic geometry.

The converse holds, in fact with every allowed level a hyperbolic quadric intersected with the model domain, by the classical focal-conic calculation credited in Kurusa–Kozma Theorem 2.1 and Kurusa Lemma 7.6.2. The proof of the forward conclusion requires neither a smooth metric nor any nondegeneracy assumption on the nonzero polynomials.

**Proof.** Fix \(P,Q\), write
\[
 f(X)=d(P,X)-d(Q,X),\qquad B=\{X:f(X)=0\}.
\]
The domain is an open convex subset of an affine chart. The metric topology is the affine topology: continuity is one implication; for the other, at any interior point take a small Euclidean sphere centered there, on which the positive distance from the center has positive minimum. By straight additivity any domain point outside that sphere has at least that distance from the center. This also justifies ordinary topological limits.

We first record a strict sign-crossing property. If \(X\in B\) is off the focal line \(PQ\), take a nearby point \(Y\) on \(XP\), closer to \(P\). By straight additivity \(d(P,Y)=d(P,X)-d(X,Y)\). The strict triangle inequality for the noncollinear triple \(Q,Y,X\) gives \(d(Q,Y)>d(Q,X)-d(X,Y)\). Subtracting,
\[
 f(Y)<f(X)=0.
\]
For \(Y\) on the opposite ray from \(X\) (away from \(P\)), sufficiently close to \(X\), the same additivity gives \(d(P,Y)=d(P,X)+d(X,Y)\), while \(d(Q,Y)<d(Q,X)+d(X,Y)\). Thus \(f(Y)>0\). Analogously, on the other line \(XQ\), the sign is positive toward \(Q\) and negative away. The two crossing directions are linearly independent because \(X\notin PQ\).

Normalize the coefficient vectors of the polynomials \(p_j\) for the levels \(a_j\) to Euclidean coefficient norm one, and pass to a subsequence converging to a polynomial \(p\) of degree at most two and coefficient norm one. All convergence is uniform on compact sets, including derivatives. At an off-axis bisector point \(X\), on either crossing direction choose two nearby points on opposite sides with strictly opposite signs. For any sufficiently small positive \(a_j\), continuity gives one root of \(f=a_j\) on its positive side and another root of \(f=-a_j\) on its negative side. These roots can be chosen tending to \(X\): for instance the closest roots on a fixed compact little line interval exist, and for any smaller neighborhood the strict endpoint signs ensure roots in that neighborhood for all sufficiently large \(j\). Both roots lie in the zero locus of \(p_j\). By uniform convergence, \(p(X)=0\). By Rolle's theorem applied to the one-variable restrictions of \(p_j\), its directional derivative vanishes at some point between the two roots; by coefficient convergence this proves the corresponding derivative of \(p\) at \(X\) is zero. Do this on both independent lines. Hence
\[
 p(X)=0,\qquad \nabla p(X)=0\quad (X\in B\setminus PQ).       \tag{1}
\]
On the focal line itself there is exactly one bisector point, the metric midpoint \(M\), because distances on the line are those of a real metric line and \(f\) crosses zero strictly between the foci. The same one-direction argument gives \(p(M)=0\). Thus \(p\) vanishes on all of \(B\).

There are infinitely many off-axis bisector points. Take a small fixed transverse vector \(v\) to \(PQ\). For each sufficiently small nonzero \(t\), \(P+tv\) and \(Q+tv\) lie in \(\Omega\) and have opposite signs of \(f\), by continuity and the strict signs at the foci. Their segment stays in \(\Omega\); the intermediate value theorem gives a point of \(B\) on this translated line. Different \(t\)'s give different off-axis points. In particular (1) gives at least two distinct critical zeros of \(p\). A nonzero polynomial of degree at most two with two distinct critical zeros is necessarily a nonzero multiple of the square of an affine linear function: its degree-two Hessian cannot be invertible, because the difference of the two critical points is in its kernel; it cannot have rank zero because then \(p\) is affine constant with a critical zero, hence identically zero. The rank-one case, expanded at one critical zero, has no constant or linear term and is exactly a nonzero rank-one quadratic form. Thus in the plane
\[
 p(X)=c\,L(X)^2,\qquad c\ne0,
\]
where \(L\) is a nonconstant affine linear function. All of \(B\) is contained in the straight line \(\ell=\{L=0\}\). This line contains the metric midpoint \(M\) and an off-axis bisector point, so neither \(P\) nor \(Q\) is on \(\ell\).

Conversely let \(Z\in\Omega\cap\ell\) be arbitrary. The broken segment \(PZ\cup ZQ\) stays in the convex domain and meets \(\ell\) only at \(Z\), since both focal points are outside \(\ell\). The signed difference \(f\) is negative at \(P\), positive at \(Q\), hence vanishes somewhere on this broken segment. Its zero locus lies in \(\ell\), forcing \(f(Z)=0\). We have proved
\[
 B=\Omega\cap\ell.                                             \tag{2}
\]
Since \(P,Q\) were arbitrary, all bisectors are geodesically convex.

We now apply Busemann's classical bisector theorem, *The Geometry of Geodesics* (1955), Theorem 47.4, p. 331: the metric bisector condition that each bisector contain the geodesic segments between any of its points characterizes the classical spaces (the straight case is Euclidean or hyperbolic). The exact use for projective-metric spaces is also stated by Kurusa in the opening discussion of Section 7.4 of the 2024 source, citing Busemann [12, Theorem 47.4]. This is the imported classification theorem, not a new assertion about arbitrary bisectors. The present limiting-quadric argument establishes its precise hypothesis.

A complete projective-metric plane is a Busemann G-space in the straight case: locally compact by its topology, complete and geodesic, hence proper by the metric Hopf–Rinow theorem; each metric segment is uniquely extensible through its line by the straight-line condition. Alternatively one can use directly the projective-metric implication as stated by Kurusa. A straight space is noncompact, so the positive-curvature alternatives are excluded. This proves Theorem 1. \(\square\)

### 1.1. The global elliptic-type issue

The 2024 source Section 7.6.1 has the literal absolute difference definition (D2) involving all points of the plane, with no choice of one of the two midpoint charts. In a projective-metric plane of elliptic type let the common metric circumference of a line be \(L>0\), and take \(P\ne Q\) on a projective line. The two arcs between them have lengths \(s\in(0,L)\) and \(L-s\in(0,L)\). Around the midpoint of either arc, both distances to the endpoints are realized by their subarcs because the half arc length is strictly less than \(L/2\); the same remains true in a sufficiently small interval about that midpoint. In its metric arclength coordinate \(t\) centered at the midpoint, \(d(P,X)-d(Q,X)\) is \(2t\) or \(-2t\), depending on the orientation.

For every sufficiently small \(a>0\) the literal global set \( |d(P,X)-d(Q,X)|=a\) therefore has four distinct intersections with the focal projective line, two around each arc midpoint. A nondegenerate irreducible projective quadric cannot meet a projective line in more than two distinct points: its homogeneous degree-two polynomial restricted to that line either has at most two projective roots or vanishes identically, the latter making the line a factor. Consequently the global absolute-difference sets are not intersections with a single irreducible quadric, even in the classical elliptic model. The conclusion is not a failure of the local focal formulas in a suitable chosen chart; it identifies the extra branch convention required to use those formulas on a projective circle. Under the exact global definition, Theorem 1 and this observation give the Euclidean/hyperbolic classification. In particular the universal global property implies classical geometry, but the converse must exclude elliptic type unless the definition is changed.

## 2. Complete smooth counterexamples to the single-profile conjecture

Fix \(n\ge2\). For a unit normal \(u\in S^{n-1}\) and offset \(b\in\mathbb R\), let
\[
 h_{u,b}(x)=1_{\{u\cdot x>b\}}.
\]
Choose a nonnegative smooth compactly supported function \(g(u,b)\) on \(S^{n-1}\times\mathbb R\); orientation reversal may be symmetrized by replacing \(g(u,b)\) with \(\tfrac12(g(u,b)+g(-u,-b))\), which does not change the construction. Define a cut pseudometric and an ordinary metric on \(\mathbb R^n\):
\[
 \delta(x,y)=\int_{S^{n-1}}\int_{\mathbb R}
       |h_{u,b}(x)-h_{u,b}(y)|g(u,b)\,db\,du,\qquad
 d(x,y)=|x-y|+\delta(x,y).                                      \tag{3}
\]
Here \(du\) is ordinary surface measure; no normalization matters. This direct cut construction is the classical Crofton construction in a particularly elementary form, not an invocation of a higher-dimensional representation theorem.

The cut term is a pseudometric by the triangle inequality for real numbers and Tonelli. For collinear \(x,y,z\) in order, the function \(h_{u,b}\) is monotone along their line segment, giving exact cut additivity, so \(d\) is additive on straight segments. For any noncollinear triple the Euclidean term gives a strict triangle inequality and the cut term gives a non-strict one; hence the geodesics are precisely the straight lines, with no other segment paths. The metric is continuous and bi-Lipschitz equivalent to the Euclidean metric since \(g\) is bounded:
\[
 |x-y|\le d(x,y)\le (1+\|g\|_\infty |S^{n-1}|)|x-y|.
\]
It is therefore complete. Every line is isometric to a full real line using its metric arclength coordinate (unbounded in both directions by the lower bound).

The metric is in fact smooth Finsler. Integrate in \(b\) and change variables along a straight segment to obtain the fundamental function
\[
 F(x,v)=|v|+\int_{S^{n-1}}|u\cdot v|\,g(u,u\cdot x)\,du,       \tag{4}
\]
with \(d(x,y)\) the integral of \(F\) along the segment. It is smooth jointly in \(x\) and \(v\ne0\): locally in the unit direction \(v/|v|\), choose a smooth orthogonal frame sending a fixed unit vector to that direction and rotate the integration variable, so the nonsmooth absolute-value factor is fixed and the remaining integrand is smooth with all derivatives uniformly bounded on local compact sets. For every \(x\), \(F(x,\cdot)\) is a positive homogeneous even convex function, and its Hessian in \(v\ne0\) is the sum of the Euclidean norm Hessian (strictly positive on \(v^\perp\)) and the positive semidefinite Hessian of the smooth convex cut term. Its radial kernel contains \(v\) by homogeneity. The Hessian of \(\tfrac12 F^2\) is \(\nabla F\otimes\nabla F+F\,D_v^2F\); this is positive on every nonzero direction because \(D_v^2F\) is positive on nonradial directions and \(\nabla F\cdot v=F>0\). Thus \(F\) is a smooth strongly convex reversible Finsler metric. Its intrinsic path distance is \(d\): the segment has length \(d(x,y)\), while polygonal approximations to any piecewise smooth curve and the metric triangle inequality show its length is no less than \(d(x,y)\).

### 2.1. One perturbation, two open focal regimes

Take
\[
 U_-=B(-2e_1,1/4),\qquad U_+=B(2e_1,1/4).
\]
Let \(g\) be a nonzero nonnegative smooth bump supported where \(u\cdot e_1>3/4\) and \(|b|<1/4\), before optional symmetry. Every supporting hyperplane has all of \(U_-\) on its negative side and all of \(U_+\) on its positive side: for \(x\in U_-\), \(u\cdot x<-3/2+1/4=-5/4\), and the reverse bound holds on \(U_+\). Denote the positive total mass by
\[
 m=\int g(u,b)\,db\,du>0.
\]
When \(P,Q\) lie in the **same** one of these balls, \(h_{u,b}(P)=h_{u,b}(Q)\) for every supported hyperplane, hence for all \(X\)
\[
 \delta(P,X)=\delta(Q,X),\qquad \delta(P,Q)=0.
\]
Thus
\[
 d(P,X)-d(Q,X)=|P-X|-|Q-X|,\qquad d(P,Q)=|P-Q|.             \tag{5}
\]
Every signed or absolute difference level, with all its allowed radii exactly unchanged, is the corresponding Euclidean focal level. In particular for every distinct \(P,Q\in U_-\), every nondegenerate metric hyperbola (hyperboloid in higher dimensions) of this focal pair is the ordinary Euclidean quadric.

When \(P\in U_-\), \(Q\in U_+\), the supported cuts have opposite focal indicators. For any binary value \(h_{u,b}(X)\),
\[
 |h_{u,b}(P)-h_{u,b}(X)|+|h_{u,b}(Q)-h_{u,b}(X)|=1.
\]
Consequently
\[
 d(P,X)+d(Q,X)=|P-X|+|Q-X|+m,\qquad d(P,Q)=|P-Q|+m.         \tag{6}
\]
Every nondegenerate metric ellipse (ellipsoid in higher dimensions) for such an opposite-ball pair is therefore the ordinary Euclidean quadric with radius parameter shifted by \(m/2\). More invariantly its excess-sum function \(d(P,X)+d(Q,X)-d(P,Q)\) is exactly Euclidean. The \(2a>d(P,Q)\) radius range corresponds bijectively to the ordinary \(2a-m>|P-Q|\) radius range. The metric midpoint along the focal line need not agree with the ordinary midpoint for these opposite pairs, but the actual level sets in (6) are exactly the asserted Euclidean ellipsoids.

This proves the simultaneous open families of globally identical focal profiles.

The metric is not classical. It agrees exactly with Euclidean distance on all pairs in \(U_-\) and in \(U_+\) but for every opposite-ball pair differs by \(m>0\). In particular it is not translation invariant: for an opposite-ball displacement \(Q-P\), translate the whole segment sufficiently far in the negative \(e_1\) direction so that all its points lie on the same negative side of every supported hyperplane (the uniform normal cap makes this possible). Then the cut distance of its translated endpoints is zero. If the metric were Euclidean up to isometry, the bijective isometry from the whole affine plane/space would take its complete straight geodesic lines to complete affine lines, hence be affine by the fundamental theorem of affine geometry, and the metric would be translation invariant, a contradiction. If it were hyperbolic up to isometry, its Euclidean open ball \(U_-\) would be isometric to an open subset of hyperbolic space (the image is open by the metric topology); this is impossible by the invariant curvature of the local Euclidean and hyperbolic smooth metrics. Equivalently the image is a smooth local Riemannian isometry on that Euclidean ball and hence preserves sectional curvature. It cannot be elliptic because the space is noncompact and its geodesic lines isometric to real lines rather than circles. Thus (5) disproves the general single-quadratic-hyperbola conjecture as literally formulated in 2017. Equation (6) shows the analogous failure of any single or open-family ellipse-only rigidity claim on the general class. Neither statement contradicts the credited Minkowski/analytic Hilbert subclass theorems.

## 3. Exact invisibility criterion for positive cut perturbations

There is a useful precise form of the mechanism. Let \(g\ge0\) be any finite integrable cut density, or more generally a finite positive measure on affine hyperplanes with zero mass on every pencil through a point, and let \(d=d_0+\delta\) for a base metric and its associated cut pseudometric as in (3). Fix distinct focal points \(P,Q\). Then:

* The signed focal difference is identically unchanged, \(d(P,X)-d(Q,X)=d_0(P,X)-d_0(Q,X)\) for all \(X\), if and only if almost every perturbing hyperplane has the two foci on the same side.
* The focal excess sum is identically unchanged, \(d(P,X)+d(Q,X)-d(P,Q)=d_0(P,X)+d_0(Q,X)-d_0(P,Q)\) for all \(X\), if and only if almost every perturbing hyperplane separates the two foci.

For the first criterion, sufficiency is equality of the binary indicators of the foci. Necessity follows by evaluating at \(X=P\), which forces \(\delta(P,Q)=0\); this nonnegative integral counts precisely their separating cuts. For the second, the excess contribution of each separating cut is zero for every \(X\), while that of a cut having \(P,Q\) on one side is twice the indicator that \(X\) is on the opposite side. If the total excess vanishes for every \(X\), then for every point of a countable dense set in the entire affine space the mass of same-side cuts with that point on the opposite side is zero. Every such hyperplane has a nonempty open opposite halfspace containing a point in this dense set. Countable union therefore shows that the total mass of same-side cuts is zero. Boundary incidences have zero mass by the pencil hypothesis. This proves both exact criteria. On a convex open subdomain the same argument applies to perturbing hyperplanes meeting the domain, since their opposite sides within the domain are then nonempty open sets.

In particular a single positive perturbation of the full affine Euclidean metric can hide arbitrarily many prescribed focal difference profiles whenever its support avoids all corresponding focal segments, and hide all specified excess-sum profiles when the support separates the two endpoints of every specified pair. The conditions are also necessary in this positive-cut model. The two-ball construction satisfies both regimes in one metric.

## References and limitations

* Á. Kurusa and J. Kozma, *Projective-metric spaces with quadratic hyperbolas*, first page definition (D1), Theorems 2.1, 4.3 and 5.6; author PDF https://www.math.u-szeged.hu/tagok/kozma/public/prmhypeq.pdf. Actual first-page formulation asks about one hyperbola; the analytic Hilbert antecedent remains untouched.
* Á. Kurusa, *Metric Characterizations of Projective-Metric Spaces*, Surveys in Geometry II (2024), DOI https://doi.org/10.1007/978-3-031-43510-2_7; definitions (D1), (D2), printed pp. 246–249, Lemma 7.6.2 and Open Question 7.6.8, plus Section 7.4 discussion of [12, Theorem 47.4]. The actual indexed chapter text reproduces the universal question and full definitions. The 2024 Hilbert subclass and all-ellipse question are not resolved by the single-profile examples.
* H. Busemann, *The Geometry of Geodesics*, Academic Press (1955), Theorem 47.4, p. 331; the classical bisector rigidity invoked exactly as in Kurusa Section 7.4.
* Á. Kurusa, *Quadratic ellipsoids in Minkowski geometries*, Aequationes Math. (2021), DOI https://doi.org/10.1007/s00010-021-00839-1, and *Quadratic Hyperboloids in Minkowski Geometries* (2022), DOI https://doi.org/10.1007/s00009-022-02002-9: important restricted antecedents, not contradicted by the general smooth non-Minkowski metrics.

The 2017 one-hyperbola problem and 2024 universal hyperbola problem have opposite answers for a precise reason: a focal difference fails to detect every positive cut on whose same side both foci lie, while all pairs together force geodesic convexity of every metric bisector through the limiting double-line argument. The conclusions do not assume differentiability in the rigidity direction, and the negative examples have smooth strongly convex Finsler metrics.

## Independent audit and prior scope (January 1, 2027)

Root, discovery and prior-art lanes independently reconstructed and passed the full 21,973-byte mathematical core, including the literal elliptic four-intersection issue, the limiting double-line argument, the exact Busemann antecedent and the smooth cut-metric construction. The 2017 primary source first page and the 2024 indexed printed pp. 246–249 were checked for their different one-hyperbola and universal-hyperbola formulations. Fresh raw WRS (14,045 records), AIRR (5,264 records), own tree eb5c316 and targeted contemporary source searches found no matching theorem for either exact general-projective scope, distinguishing the credited Minkowski and analytic Hilbert subclass results. This is a scoped literature check, not a claim of externally certified priority.
