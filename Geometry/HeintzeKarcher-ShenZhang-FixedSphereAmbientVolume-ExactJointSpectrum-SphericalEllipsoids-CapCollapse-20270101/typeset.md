# The exact joint volume spectrum for fixed spheres: spherical ellipsoids, collapse and failure of stability

Blake Stone — January 1, 2027

## 1. Statement, scope and the classical sides of the result

Write \(\sigma_j=\operatorname{Vol}(S^j,g_{\rm rd})\) for the volume of the unit round \(j\)-sphere. Let \(m\ge3\), \(1\le d\le m-2\), and consider a smooth metric \(g\) on \(S^m\) with curvature operator \(\mathcal R_g\ge I\), normalized by the unit round sphere, together with a finite group of isometries having a \(d\)-dimensional common fixed component \(Y\). Define the dimensionless volume coordinates
\[
 u=\frac{\operatorname{Vol}_g(Y)}{\sigma_d},\qquad
 v=\frac{\operatorname{Vol}_g(S^m)}{\sigma_m}.
\tag{1}
\]

**Theorem A (exact joint volume range).** For every fixed \(u\in(0,1)\), the set of possible ambient normalized volumes is precisely
\[
 \boxed{\quad 0<v<u.\quad}
\tag{2}
\]
Every point of this interval is realized by an explicit smooth metric on the standard sphere whose curvature operator is in fact strictly greater than \(I\), with a single prescribed linear involution (or the orthogonal group rotating the complementary coordinates). Its fixed component is intrinsically a *round* sphere of radius \(u^{1/d}\). Thus no nonzero lower bound on the ambient volume survives even at an arbitrarily close, exact prescribed submaximal fixed volume. The supremum \(u\) is never attained for \(u<1\). If \(u=1\), the equality rigidity theorem from our separate companion to Shen–Zhang gives \(v=1\) and the ambient metric is unit round.

The same joint interval (2) at each fixed \(u\in(0,1)\) is valid if the operator condition is weakened to sectional curvature \({\rm sec}_g\ge1\). This statement does not rely on a fixed-volume upper bound for \(u\) in dimensions where \({\rm sec}\ge1\) need not imply \(\mathcal R\ge I\); the \(u=1\) roundness assertion in the previous paragraph refers to the operator hypothesis.

**Theorem B (exact-radius smooth collapse).** Fix \(A=u^{1/d}\in(0,1)\). There are metrics as in Theorem A with \(Y\cong S^d(A)\) for every member of the family and with ambient volume tending to zero, which converge in Gromov–Hausdorff distance to the **unit-curvature round geodesic \((d+1)\)-cap of radius \(\arcsin A\)**. The fixed spheres correspond to the cap boundary. Allowing \(A\uparrow1\) simultaneously, the ambient volumes can still tend to zero and the limiting space can be the unit round \((d+1)\)-hemisphere, while the fixed volumes converge to their sharp maximal values. Alternatively, for each fixed transverse parameter \(0<c<1\), letting \(A\uparrow1\) in the same construction gives convergence to the singular spherical join \(S^d*(S^{m-d-1},c^2g_{\rm rd})\), with normalized ambient volume tending to \(c^{m-d-1}\). These provide explicit limitations of any stability based only on the fixed-volume deficit.

We carefully distinguish previous work. The upper inequality \(v\le u\) and its equality case are classical, not new: E. Heintze and H. Karcher, *A general comparison theorem with applications to volume estimates for submanifolds*, Ann. Sci. Éc. Norm. Sup. (4) 11 (1978), 451–470, [actual primary paper](https://www.numdam.org/item/ASENS_1978_4_11_4_451_0/), Theorem 2.2 and equality Theorem 4.6, give precisely this ambient volume upper bound for a minimal submanifold in sectional curvature at least one and characterize equality by spherical space forms and the corresponding totally geodesic subspaces. As the ambient manifold here is simply connected, equality in that classical bound forces the unit round ambient and great sphere. In particular strictness of \(v<u\) for \(u<1\) follows from their theorem, which we take as a classical input.

The upper fixed-component inequality \(u\le1\) itself under \(\mathcal R\ge I\) is Bin Shen–Hui Zhang, [arXiv:2610.29796v1](https://arxiv.org/html/2610.29796v1), Theorem 1.2 (including Petrunin's original fixed-geodesic bound in dimension three). Our accompanying weak-equivariant-smoothing equality theorem gives necessity of roundness when \(u=1\). This is a different equality from the classical Heintze–Karcher ambient-volume ratio equality (which concerns \(v=u\), not merely \(u=1\)).

Importantly, existence of smooth lower-curvature-bounded sphere metrics collapsing onto hemispheres is **already known**. L. Lavoyer and L. T. Peachey, *Steady Gradient Ricci Solitons with O(p)×O(q) Symmetry*, [arXiv:2509.25081v2](https://arxiv.org/html/2509.25081v2), J. Geom. Anal. (2026), DOI 10.1007/s12220-026-02567-x, Theorem 3.1 and its proof in §3, construct smooth doubly warped \(O(p)\times O(q)\)-invariant spheres with \(\mathcal R\ge I\) collapsing to a unit hemisphere. In their proof the first fixed sphere has radius \(\sqrt{\max\{1-t,t\}}\to1\) as the collapse parameter \(t\downarrow0\). Thus the mere coexistence of collapse and near-maximal fixed volume is already an immediate consequence of that prior method, and in particular scaling it also gives collapse at any fixed submaximal radius. We do not claim those facts as first discoveries. The new result here is the **complete exact attainable joint volume interval at every fixed \(u\)**, its realization by a single elementary strictly convex spherical ellipsoid family with uniquely determined transverse parameter, and the exact unit-curvature cap limit of radius \(\arcsin A\), rather than just a homothetically scaled hemisphere. The two cited ingredients are taken as stated; the sharp realizability construction and all its calculations below are independent.

## 2. Explicit smooth spherical ellipsoids

Put \(e=m-d-1\ge1\). Write a point of the standard \(S^m\) as \((U,V)\in\mathbb R^{d+1}\oplus\mathbb R^{e+1}\) with \(|U|^2+|V|^2=1\). For \(A,c\in(0,1)\) define
\[
 \iota_{A,c}(U,V)=
 \left(AU,\ cV,\sqrt{1-A^2|U|^2-c^2|V|^2}\right)
 \in S^{m+1}\subset\mathbb R^{m+2}.
\tag{3}
\]
Let \(g_{A,c}\) be its induced metric. This is a genuine smooth embedding: its first \(m+1\) coordinates are an invertible diagonal linear map of \(\mathbb R^{m+1}\), and its last coordinate is a strictly positive smooth function because \(A,c<1\). The first coordinates determine \((U,V)\), and their differential is injective on every tangent space. The embedding is compact and lies strictly in an open hemisphere.

Equivalently the image is the boundary of the geodesically convex spherical domain
\[
 K_{A,c}=\left\{(X,Z,z)\in S^{m+1}:z>0,\ 
 (A^{-2}-1)|X|^2+(c^{-2}-1)|Z|^2\le z^2\right\}.
\tag{4}
\]
Indeed the boundary condition and the unit-sphere equation together give \(|X|^2/A^2+|Z|^2/c^2=1\), which is (3). Its gnomonic image in the \(z=1\) plane is an ordinary centered ellipsoid with both finite positive semiaxes, so it is geodesically convex.

In fact the spherical second fundamental form is strictly positive for a suitable normal, as one can check without any warping or endpoint regularity theorem. Write \(\lambda=A^{-2}-1>0,\mu=c^{-2}-1>0\), and use the degree-two homogeneous defining function
\[
 F=\lambda|X|^2+\mu|Z|^2-z^2.
\]
At a boundary point \(P=(X,Z,z)\), \(F=0\), \(z>0\), and the Euclidean gradient of \(F\) is nonzero and perpendicular to the radial vector \(P\) by homogeneity. Thus it is the spherical gradient. For any tangent vector \(W=(W_X,W_Z,W_z)\) of the hypersurface,
\[
 \lambda X\cdot W_X+\mu Z\cdot W_Z=zW_z .
\]
Weighted Cauchy–Schwarz and \(F(P)=0\) give
\[
 W_z^2\le\lambda|W_X|^2+\mu|W_Z|^2.
\tag{5}
\]
Equality in (5) requires \((W_X,W_Z)\) proportional to \((X,Z)\) by the strictly positive weighted inner product, and then \(W_z\) has the same proportionality to \(z\). So \(W\) is a multiple of \(P\); tangent orthogonality on the sphere forces that multiple to be zero. Hence every nonzero tangent vector has strictly positive Euclidean Hessian of \(F\) on that vector. The spherical Hessian agrees on the boundary since \(dF(P)=2F=0\). Dividing by the nonzero gradient norm gives the positive definite second fundamental form. In a principal curvature basis the Gauss equation gives curvature-operator eigenvalues \(1+\kappa_i\kappa_j>1\), \(i<j\). Thus
\[
 \mathcal R_{g_{A,c}}>I.
\tag{6}
\]
This also independently confirms the curvature conditions for the explicit doubly warped expression below.

The orthogonal group \(O(d+1)\times O(e+1)\) acts isometrically on \(g_{A,c}\), by its linear ambient action in the two coordinate subspaces. In particular the involution \((U,V)\mapsto(U,-V)\) has common fixed set \(V=0\), and its fixed sphere has exactly the round metric \(A^2g_{S^d}\). Likewise the other block involution fixes the round \(S^e\) of radius \(c\). We may prescribe either of these two radii freely in \((0,1)\).

## 3. The volume map is an exact increasing bijection

Introduce \(\theta\in[0,\pi/2]\) by \(U=\cos\theta\,x\), \(V=\sin\theta\,y\), where \(x\in S^d,y\in S^e\). The metric is the double warp
\[
 g_{A,c}=D_{A,c}(\theta)\,d\theta^2+
           A^2\cos^2\theta\,g_{S^d}
            +c^2\sin^2\theta\,g_{S^e},
\tag{7}
\]
where direct differentiation of (3) gives
\[
 \begin{split}
 D_{A,c}(\theta)
 &= A^2\sin^2\theta+c^2\cos^2\theta+
 \frac{(A^2-c^2)^2\cos^2\theta\sin^2\theta}
 {1-A^2\cos^2\theta-c^2\sin^2\theta}\\
 &=\frac{A^2\sin^2\theta+c^2\cos^2\theta-A^2c^2}
 {1-A^2\cos^2\theta-c^2\sin^2\theta}.
 \end{split}
\tag{8}
\]
It is positive and at most one, since its numerator and denominator differ by precisely \((1-A^2)(1-c^2)>0\). At the endpoints \(D_{A,c}(0)=c^2\) and \(D_{A,c}(\pi/2)=A^2\), consistent with smooth collapse at the corresponding round fiber tips. Smoothness is already automatic by (3), avoiding any need to deduce it from even–odd derivative conditions in a doubly warped expression.

For fixed \(A\), and writing \(\beta=c^2,\alpha=A^2\), differentiation of (8) gives the simple nonnegative derivative
\[
 \frac{\partial D_{A,c}}{\partial\beta}=
 \frac{(1-\alpha)^2\cos^2\theta}
 {(1-\alpha\cos^2\theta-\beta\sin^2\theta)^2}\ge0 .
\tag{9}
\]
It is strictly positive except at the one endpoint \(\theta=\pi/2\).

The normalized volume is exactly
\[
 v(A,c)=
 A^d c^e
 \frac{\displaystyle\int_0^{\pi/2}\cos^d\theta\,\sin^e\theta
                                      \sqrt{D_{A,c}(\theta)}\,d\theta}
 {\displaystyle\int_0^{\pi/2}\cos^d\theta\,\sin^e\theta\,d\theta}.
\tag{10}
\]
The denominator is the usual round join volume coefficient since
\(\sigma_m=\sigma_d\sigma_e\int_0^{\pi/2}\cos^d\theta\sin^e\theta\,d\theta\).

Equation (10) and (9) give strict increase of \(v(A,c)\) with \(c\in(0,1)\) at each fixed \(A\). Continuity follows from the smooth expression and dominated convergence. As \(e\ge1\),
\[
 0<v(A,c)\le A^d c^e\ \longrightarrow 0\qquad(c\downarrow0).
\tag{11}
\]
As \(c\uparrow1\), (8) gives \(D_{A,c}(\theta)\to1\) for every \(\theta<\pi/2\); it is bounded by one uniformly. Dominated convergence in (10) proves
\[
 v(A,c)\longrightarrow A^d\qquad(c\uparrow1).
\tag{12}
\]
The intermediate value theorem and strict monotonicity therefore prove that \(c\mapsto v(A,c)\) is a continuous increasing bijection \((0,1)\to(0,A^d)\). In fact (9) and the positivity of the integrand give strictly positive derivative in the open parameter range, making the inverse smooth locally, though only existence and uniqueness within this explicit family are needed.

This gives a constructive parameter for every allowed fixed volume and ambient volume: take \(A=u^{1/d}\) and choose the unique \(c\in(0,1)\) solving (10) for the desired \(v\). The corresponding embedded sphere (3) has the stated isometric involution and round fixed sphere, and strict operator lower curvature bound (6). Combined with the classical Heintze–Karcher upper comparison and equality characterization from §1, this proves (2) in full. The argument is identical for the weaker class of ambient sectional curvatures at least one, since the comparison theorem still holds and all the examples satisfy the stronger operator bound.

## 4. Exact cap collapse with the fixed radius held constant

For fixed \(A\), drop the \(S^e\) factor from (7). Its quotient length metric is that of the warped \((d+1)\)-dimensional disk
\[
 Q_{A,c}=([0,\pi/2]\times S^d)/(\pi/2\times S^d),
 \qquad
 D_{A,c}(\theta)d\theta^2+A^2\cos^2\theta\,g_{S^d}.
\tag{13}
\]
Dropping the \(S^e\) coordinate is \(1\)-Lipschitz by (7). Conversely any path in the quotient can be lifted along a constant \(S^e\) direction, with the same length, after choosing representatives at collapsed endpoint fibers; the terminal direction can be adjusted at a single end with cost at most \(\pi c\), since each \(S^e\)-fiber intrinsically has diameter at most \(\pi c\). Approximate minimizing paths avoiding the endpoints, or use continuity of the same estimate approaching the endpoints. Consequently the distortion of the natural surjective correspondence through (13) is at most \(\pi c\), so its Gromov–Hausdorff error is at most \(\pi c/2\).

As \(c\downarrow0\) with \(A\) fixed, formula (8) gives pointwise convergence for \(0<\theta\le\pi/2\):
\[
 \sqrt{D_{A,c}(\theta)}\to
 \frac{A\sin\theta}{\sqrt{1-A^2\cos^2\theta}}.
\]
These coefficients are at most one, so convergence holds in \(L^1\) on the radial interval. Define distance from the collapsed \(S^d\)-tip towards the equator by
\[
 s_c(\theta)=\int_\theta^{\pi/2}\sqrt{D_{A,c}(\phi)}\,d\phi .
\]
Then, uniformly in \(\theta\),
\[
 s_c(\theta)\longrightarrow
 s_\infty(\theta)=
 \int_\theta^{\pi/2}\frac{A\sin\phi}{\sqrt{1-A^2\cos^2\phi}}\,d\phi
 =\arcsin(A\cos\theta).
\tag{14}
\]
The limit is a strictly decreasing homeomorphism between the closed intervals \([0,\pi/2]\) and \([\arcsin A,0]\). The inverse functions after linear normalization onto a common radial interval converge uniformly, since strictly monotone continuous inverses on compact intervals have this elementary stability under uniform convergence. Thus the quotient metric has interval length \(L_c=s_c(0)\to L_\infty=\arcsin A\) and warping function \(a_c(s)=A\cos(\theta_c(s))\) converging uniformly, after that interval normalization, to
\[
 a_\infty(s)=\sin s.
\tag{15}
\]

For completeness, these radial-length and warping convergences imply Gromov–Hausdorff convergence of the compact quotient disks without a relative lower metric bound at the collapsed endpoint. One can compare path lengths by choosing the angular trajectory on a shortest great-circle arc of the fiber, traversed monotonically, which never increases the original path length. More precisely, for a path with finite angular variation, preserve its radial coordinate and use a minimizing spherical arc parametrized at no greater angular speed in place of the original angular trajectory (scale its cumulative angular length by the endpoint distance divided by the full angular length). Then the total angular variation is at most \(\pi\). Paths through the collapsed endpoint can be approximated by avoiding it at tiny positive radius, or can use angular jumps there at arbitrarily small cost. The radial variation of near-minimizing paths is uniformly bounded, since the length controls it and the quotient diameter is at most \(2L_c\) by paths via the tip. Under linear normalization of the radial intervals, the difference of lengths of these comparison paths is at most a radial scaling error times the radial variation plus the uniform difference of the warping functions times the angular variation, by the elementary two-dimensional norm inequality applied to the length integrands. Both errors tend to zero uniformly. Comparing distances in both directions gives uniform convergence in the natural correspondence, hence Gromov–Hausdorff convergence.

By (13)–(15) the quotient limit is exactly the unit round geodesic cap of radius \(L_\infty=\arcsin A\). The equatorial slice matches its boundary sphere of intrinsic radius \(\sin L_\infty=A\), with the fixed sphere at that boundary for every member of the family. The quotient distortion just proved tends to zero too, so the full \(m\)-dimensional spheres converge to that \((d+1)\)-dimensional cap. This establishes the claimed exact-radius collapse, including its metric limit, not merely volume collapse.

Letting \(A_i\uparrow1\), we may choose \(c_i>0\) tending to zero sufficiently fast that the Gromov–Hausdorff errors to their corresponding caps are less than \(1/i\), using the just-proved fixed-\(A_i\) limit. Their volumes satisfy \(v(A_i,c_i)\le c_i^e\to0\), while the cap radii converge to \(\pi/2\). The fixed normalized volumes are \(A_i^d\to1\). This gives the simultaneous collapse example, with the round hemisphere as limit. As emphasized in §1, the existence of such a near-maximal collapse is already implicit in Lavoyer–Peachey Theorem 3.1; the present family supplies every intermediate exact radius and its unit-curvature cap limit.

## 5. Noncollapsed singular joins at a prescribed transverse limit

One can equally exhibit a continuum of noncollapsed near-equality limits. Fix \(c\in(0,1)\) and let \(A\uparrow1\) in (7). Equation (8) gives \(D_{A,c}\to1\) at every \(\theta>0\), except possibly the collapsed endpoint of measure zero, and \(D_{A,c}\le1\). Thus by (10) the normalized ambient volume tends to \(c^e\). The radial lengths converge uniformly to the ordinary angle coordinates by \(L^1\) convergence, and the warped factors converge uniformly in the normalized radial coordinates to \(\cos\theta,c\sin\theta\). The same comparison of path lengths as after (15), now with both angular coordinates on minimizing great-circle arcs of variation at most \(\pi\) each, gives Gromov–Hausdorff convergence of the ambient spheres to the spherical join
\[
 [0,\pi/2]\times_{\cos\theta} S^d\times_{c\sin\theta}S^e
 = S^d*(S^e,c^2g_{\rm rd}).
\tag{16}
\]
Here the endpoints are interpreted by the usual collapsed fibers. The limit is singular along \(S^d\) for \(c<1\); its tangent normal link there is the round \(e\)-sphere of radius \(c\), not the unit sphere. Its normalized volume is strictly between zero and one. The fixed sphere volume tends to the round maximum exactly as before.

Thus there is no stability estimate forcing ambient volume convergence to the round volume from near-maximal fixed volume, even if one additionally requires ambient volumes bounded uniformly below. Nor is there a Gromov–Hausdorff roundness conclusion under only these hypotheses. In dimension three take \(d=e=1\): the fixed set is a circle and its length tends to \(2\pi\) while the metrics exhibit either the collapse to a hemisphere in §4 or the noncollapsed singular joins in this section. These statements are limitations, not counterexamples to equality rigidity, which requires actual equality.

## 6. Exact prior boundaries

Heintze–Karcher 1978 Theorems 2.2 and 4.6 give the exact upper volume bound and its equality case, not just the inequality for a special warped class. Lavoyer–Peachey 2026 Theorem 3.1 and its explicit smoothing proof give the original hemisphere collapse and already imply near-maximal fixed volume without ambient noncollapse. The original Shen–Zhang fixed-volume estimate and our separate equality theorem concern the other coordinate \(u=1\). These prior results are not reasserted as new. Direct searches for the exact two-coordinate attainable volume profile at every fixed \(u\), spherical ellipsoid realization with unique transverse parameter, and collapse to a *unit-curvature cap at fixed arbitrary submaximal fixed radius* did not identify an exact predecessor. The new elementary realization is the induced spherical ellipsoid map (3) and its exact monotone volume formula (10), which complete the joint range (2) and the cap limit (14). We make no assertion about the exact attainable interval for codimension-one fixed sets (\(e=0\)), nor about realizing every possible ambient limit at a prescribed fixed volume.
