# Ptolemaic projective metrics are Euclidean or hyperbolic: automatic Crofton regularity

**Theorem.** Let a continuous complete projective metric be defined on an open convex domain of a real affine space of finite dimension at least two, with every straight segment a minimizing geodesic. Assume the metric satisfies the Ptolemy inequality for every four points. Then it is isometric to Euclidean space or a real hyperbolic space (of some curvature scale), with the given lines corresponding to their geodesics. The conclusion applies without a Finsler, differentiability, strict-convexity-of-indicatrix, or local Riemannian hypothesis. In the planar proof completeness is only used at the last, global space-form step. The elliptic projective model, if included in the definition, is excluded by its closed geodesics.

This answers the straight projective-metric formulation of Kurusa's Open Question 7.3.3, in *Metric Characterizations of Projective-Metric Spaces*, Surveys in Geometry II (2024), chapter DOI https://doi.org/10.1007/978-3-031-43510-2_7. The preceding Finsler characterization is an antecedent: the new ingredient is automatic regularity of a merely continuous metric. More specifically the published smooth Finsler result is in Buckley–Falk–Wraith, Theorem 1.2 and Section 5 (2009), following Kay's earlier thesis. Kay's 1967 Theorem 4 and Corollary 2 already characterize the Ptolemaic Hilbert geometries; our theorem does not assume that the metric is the Hilbert metric. We use the classical two-dimensional Crofton representation, Schoenberg's characterization of Ptolemaic norms, and the classical smooth Beltrami theorem. No Ptolemy-to-CAT(0) theorem is needed.

## 1. A quadrilateral inequality for the Crofton measure

In a convex planar domain \(\Omega\), the Crofton representation theorem for continuous projective metrics gives a positive locally finite Radon measure \(\mu\) on the space of unoriented affine lines meeting \(\Omega\), such that
\[
 d(x,y)=\mu\{\ell:\ell\cap[x,y]\ne\varnothing\},\qquad
 \mu\{\ell:x\in\ell\}=0.                                      \tag{1}
\]
The normalization is absorbed in \(\mu\). In particular the measure of lines meeting a compact subset of \(\Omega\) is finite. This is the classical planar representation (Pogorelov 1973, Ambartzumian 1976, Alexander 1978); see the explicit formulation for convex projective domains in Luca De Rosa and Dídac Martínez-Granado, *Dual spaces of geodesic currents*, Journal of Topology (2025), DOI https://doi.org/10.1112/topo.70045, Section 5.3 immediately before Proposition 5.8. In particular their conditions (1)–(3) explicitly require finite mass over interior compact sets, zero mass on each point pencil, and positive mass for nondegenerate segments; their subsequent paragraph states that every continuous metric with projective lines as geodesics admits this representation, citing Pogorelov [58]. The zero-pencil assertion follows also from continuity and the representation. Every individual line is contained in a pencil through one of its points in \(\Omega\), hence \(\mu\) has no atoms.

Let \(A,B,C,D\) be the vertices of a convex quadrilateral in cyclic order. Apart from the null set of lines through a vertex, a line that separates vertices either separates one vertex from the other three or separates two consecutive vertices from the other two. Write \(a,b,c,d_0\) for the masses of the four single-vertex cuts and \(E,F\) for the masses of the cuts \(AD|BC\), \(AB|CD\), respectively. Thus
\[
\begin{array}{ll}
d(A,B)=a+b+E,&d(C,D)=c+d_0+E,\\
d(A,D)=a+d_0+F,&d(B,C)=b+c+F,\\
d(A,C)=a+c+E+F,&d(B,D)=b+d_0+E+F .
\end{array}
\]
Expanding gives the exact identity
\[
d(A,B)d(C,D)+d(A,D)d(B,C)-d(A,C)d(B,D)
=2(ac+bd_0-EF).
\]
Consequently Ptolemy implies
\[
EF\le ac+bd_0\le (a+d_0)(b+c)\le d(A,D)d(B,C).             \tag{2}
\]

## 2. The line-space density is locally bounded

Fix a target line \(\ell_0\) through \(\Omega\) and a compact tube around a nontrivial segment of it, contained in \(\Omega\). After shrinking a neighborhood \(U\) of \(\ell_0\) in line space, choose continuously a point \(x_\ell\in\ell\), unit tangent \(v_\ell\), and unit normal \(n_\ell\), for \(\ell\in U\), and two fixed disjoint compact intervals \(I,J\) of positive length in the tangent coordinate, with every point \(s\in I\) to the left of every point \(t\in J\). There is a fixed compact \(C\subset\Omega\) containing all the thin rectangles with vertices
\[
 A=x_\ell+sv_\ell-Hrn_\ell,\quad B=x_\ell+tv_\ell-Hrn_\ell,\quad
 C_1=x_\ell+tv_\ell+Hrn_\ell,\quad D=x_\ell+sv_\ell+Hrn_\ell,       \tag{3}
\]
for \(\ell\in U\), \(s\in I,t\in J\) and sufficiently small \(r>0\). The constant \(H>0\) will be fixed large; this just shrinks the allowed \(r\). We take the closure of \(U\) compact inside the coordinate neighborhood of \(\ell_0\).

Use the line-space distance
\[
 \rho(\ell,\ell')=\min\{|n-n'|+|b-b'|,\ |n+n'|+|b+b'|\},
 \qquad \ell=\{n\cdot x=b\},\quad |n|=1,                         \tag{4}
\]
with the usual sign identification. This is locally equivalent to Euclidean angular-offset coordinates. For the bounded \(x_\ell,s,t\) above, every \(\ell'\) with \(\rho(\ell,\ell')\le r\) crosses both short (vertical) sides of (3) in their interiors, for \(H\) sufficiently large independent of \(\ell,s,t,r\). Indeed the error in its line equation at the centers of these sides is \(O(r)\) and the normal component along \(n_\ell\) is at least \(1/2\) for small \(r\). Such lines contribute to \(F\) in (2). All those lines meet \(C\).

Write \(\nu\) for the finite restriction of \(\mu\) to lines meeting \(C\), and
\[
 M_\ell(r)=\nu\{\ell':\rho(\ell,\ell')\le r\},\qquad
 P_\ell(r)=\int \min\{1,r/\rho(\ell,\ell')\}\,d\nu(\ell'),         \tag{5}
\]
where the integrand at distance zero is one. We have \(F\ge M_\ell(r)\). On the other hand \(d(A,B)\) is uniformly bounded below by a positive number, because \(I,J\) are strictly separated and the limiting pairs at \(r=0\) form a compact set of distinct points. Also \(a\le d(A,D)\), \(b\le d(B,C_1)\); both of these short metric distances tend uniformly to zero by continuity. Thus \(E=d(A,B)-a-b\ge c_0>0\) uniformly for small \(r\). From (2),
\[
 M_\ell(r)\le c_0^{-1}d(x_\ell+sv_\ell-Hrn_\ell,x_\ell+sv_\ell+Hrn_\ell)
                       d(x_\ell+tv_\ell-Hrn_\ell,x_\ell+tv_\ell+Hrn_\ell). \tag{6}
\]

Here is a uniform bound on the integral of either short-side distance over its tangent parameter. For any line \(\ell'=\{n'\cdot x=b'\}\), put \(A_0=|n'\cdot v_\ell|\), \(B_0=|b'-n'\cdot x_\ell|\). If it meets the short side at \(s\), then
\[
 |n'\cdot x_\ell+s n'\cdot v_\ell-b'|\le Hr.
\]
In particular \(B_0\le C_0 A_0+Hr\). Choosing the sign of \(n'\) closest to \(n_\ell\), one has \(|n'-n_\ell|\le \sqrt2 A_0\) and
\[
 \rho(\ell,\ell')\le C_1 A_0+B_0\le C_2 A_0+Hr.
\]
Thus if \(\rho>2Hr\) and a crossing occurs, \(A_0\ge c_1\rho\). The set of \(s\)'s producing crossings has length at most \(2Hr/A_0\) in that case, and in all other cases at most \(|I|\). Enlarging constants, its length is at most \(C_3\min(1,r/\rho)\), with harmless conventions at \(\rho=0\). The same estimate holds for \(t\in J\). Formula (1) and Tonelli therefore bound each integrated short-side distance by \(C_3P_\ell(r)\). Integrating (6) over \(I\times J\) proves
\[
 M_\ell(r)\le C_4 P_\ell(r)^2                                       \tag{7}
\]
uniformly in \(\ell\in U\) and sufficiently small positive \(r\).

The key is that (7) improves atomlessness to a quadratic mass bound, not merely to an unspecified modulus of continuity. By layer cake,
\[
 q_\ell(r):=\frac{P_\ell(r)}r=\int_r^\infty\frac{M_\ell(t)}{t^2}\,dt.
\]
For nonzero \(\nu\), \(q>0\), is locally absolutely continuous and
\[
 (1/q_\ell)'(r)=\frac{M_\ell(r)}{r^2q_\ell(r)^2}\le C_4
\quad\hbox{for almost every }r.                                  \tag{8}
\]
Uniformly on the compact target set, \(P_\ell(r)\to0\). To see this, the finite atomless measure \(\nu\) has \(\sup_{\ell\in\overline U}\nu(B(\ell,\eta))\to0\) as \(\eta\to0\): otherwise a convergent subsequence of centers would produce a positive atom by continuity from above. In (5) split at \(\rho=\sqrt r\); the remaining integral is at most \(\sqrt r\,\nu(\text{all lines})\). Choose \(r_0>0\) in the range of (7) with \(P_\ell(r_0)\le1/(2C_4)\) uniformly (increase \(C_4>0\) if needed). Integrating (8) backwards gives, for \(0<r\le r_0\),
\[
 1/q_\ell(r)\ge 1/q_\ell(r_0)-C_4r_0
              =r_0/P_\ell(r_0)-C_4r_0\ge C_4r_0 .
\]
Consequently \(P_\ell(r)\le r/(C_4r_0)\), and (7) gives
\[
 M_\ell(r)\le C_5r^2.                                               \tag{9}
\]
The zero-measure case is immediate as well.

For every target line in the smaller neighborhood, the balls used in (9) consist of lines meeting \(C\), so (9) bounds the original measure \(\mu\), not just its restriction. In local two-dimensional angular-offset coordinates it gives local domination by a constant times Lebesgue measure: for example cover coordinate dyadic squares by comparable metric balls centered in a smaller neighborhood, then cover open sets by disjoint dyadic squares. Outer regularity yields the domination on Borel sets. Covering all target lines in the line space, we conclude
\[
 d\mu=f(\theta,b)\,d\theta\,db,\qquad f\ge0,\qquad f\in L^\infty_{\rm loc}. \tag{10}
\]
Here \(0\le\theta<\pi\), \(u_\theta=(\cos\theta,\sin\theta)\) is the normal, and \(b\) is the signed offset. The lines meeting any fixed compact subset of \(\Omega\) form a compact subset of line space, hence their density bounds are uniform by a finite cover. Choose a measurable representative of \(f\) bounded on each such compact subset after removing a countable null set, and set it to zero on that null set. It may be extended by zero outside the lines meeting \(\Omega\).

## 3. Almost-everywhere tangent norms are Euclidean

Define
\[
 F(x,v)=\int_0^\pi |u_\theta\cdot v| f(\theta,u_\theta\cdot x)\,d\theta .
                                                                    \tag{11}
\]
This is jointly measurable and locally bounded by a constant times \(|v|\). For each \(x\), it is a seminorm, either zero or a genuine norm: if a nonzero \(v\) has zero value, the angular density vanishes almost everywhere because only one normal direction modulo \(\pi\) is orthogonal to \(v\). By the exact change of variable \(b=u_\theta\cdot(x+t(y-x))\), Tonelli and (1),
\[
 d(x,y)=\int_0^1 F(x+t(y-x),y-x)\,dt.                               \tag{12}
\]
This holds for every segment, since the change of variable for each nonorthogonal normal is the ordinary one-dimensional linear change of variables and orthogonal normals contribute zero. Values of the representative on a null set do not alter the double integral.

We justify the tangent inequality without assuming pointwise differentiability. For any fixed rational vectors \(a,b\in\mathbb Q^2\), any compact interior set, and all small positive \(\epsilon\), (12) gives
\[
 \frac{d(x+\epsilon a,x+\epsilon b)}{\epsilon}
 =\int_0^1 F(x+\epsilon(a+t(b-a)),b-a)\,dt.
\]
This converges in local \(L^1(dx)\) to \(F(x,b-a)\). Indeed translation is continuous in \(L^1\) after restricting the bounded measurable integrand to a larger compact neighborhood, and the translations are uniformly \(O(\epsilon)\). By a countable exhaustion of the domain and diagonal subsequence extraction there exists a single sequence \(\epsilon_j\downarrow0\) for which the convergence holds for almost every \(x\), simultaneously for every pair of rational vectors. Divide the Ptolemy inequality for their translated quadruples by \(\epsilon_j^2\) and pass to the limit. Continuity of the seminorm in its vector variable extends the resulting inequality to all real quadruples. By Schoenberg's classical Ptolemaic norm characterization (1952), for almost every \(x\)
\[
 F(x,v)=\sqrt{v^TG(x)v},\qquad G(x)>0\ \hbox{or}\ G(x)=0.            \tag{13}
\]
The symmetric matrices \(G\) are measurable by polarization of the values at \(e_1,e_2,e_1+e_2\), and locally bounded by (11). The alternative rank-one semidefinite case is excluded by the angular-density observation above.

## 4. A ridge-function identity removes all remaining regularity assumptions

For a unit direction \(w_\phi=(\cos\phi,\sin\phi)\), (11) is the angular convolution
\[
 F(x,w_\phi)=\int_0^\pi |\cos(\phi-\theta)|f(\theta,u_\theta\cdot x)\,d\theta .
\]
On the circle of length \(\pi\), the distribution \(D_\phi^2+1\) applied to \(|\cos(\phi-\theta)|\) gives twice the atom at \(\theta+\pi/2\); the derivative jump there is two and the classical differential equation holds elsewhere. For any positive definite symmetric two-by-two matrix \(G\), direct differentiation (or orthogonal diagonalization first) gives
\[
 \left(\frac{d^2}{d\phi^2}+1\right)\sqrt{w_\phi^TGw_\phi}
 =\frac{\det G}{(w_\phi^TGw_\phi)^{3/2}} .
\]
It follows, for almost every \((x,\theta)\), with \(v_\theta=u_\theta^\perp\), that
\[
 2f(\theta,u_\theta\cdot x)=
 \begin{cases}
 \det G(x)/(v_\theta^TG(x)v_\theta)^{3/2},&G(x)>0,\\
 0,&G(x)=0.
 \end{cases}                                                       \tag{14}
\]
Fubini applies since the functions involved are measurable, and the angular distribution identity for each admissible \(x\) is equality almost everywhere in \(\theta\).

First show \(G>0\) almost everywhere. The indicator \(z(x)=1_{\{G(x)>0\}}\) equals \(1_{\{f(\theta,u_\theta\cdot x)>0\}}\) for almost every \((x,\theta)\). For each of a full-measure set of angles, the right side depends only on \(u_\theta\cdot x\), hence its derivative along \(v_\theta\) is zero in distributions inside \(\Omega\). Choose two independent such directions; both distributional derivatives of \(z\) vanish, so \(z\) is constant almost everywhere on connected \(\Omega\). If \(z=0\), (13) gives \(F=0\) almost everywhere in \(x\) simultaneously for all vectors. For any fixed nonzero direction, integrate along the parallel lines using Fubini and (12); the distance between every pair of points on almost every line meeting a small interior ball would be zero. This contradicts the metric property. Hence \(z=1\) almost everywhere.

Set
\[
 A(x)=\frac{G(x)}{(\det G(x))^{2/3}} .
\]
It is positive definite almost everywhere and finite measurable, with arbitrary positive definite values on the exceptional null set. Equation (14) becomes the ridge identity
\[
 v_\theta^T A(x)v_\theta
      =\big(2f(\theta,u_\theta\cdot x)\big)^{-2/3}                    \tag{15}
\]
for a full-measure set of angles and almost every \(x\). The right side is finite and strictly positive almost everywhere in \(x\). This is decisive because it is constant along the parallel lines directed by \(v_\theta\). A reciprocal lower bound on \(f\) has not yet been assumed.

We first prove \(A\) locally essentially bounded. Choose three pairwise nonparallel directions among the good angles. If \(v_3=\alpha v_1+\beta v_2\), both coefficients are nonzero. Use a linear coordinate basis \(E_1=\alpha v_1,E_2=\beta v_2\), so \(v_3=E_1+E_2\). Write the tensor in this basis as \(\widetilde A=E^TAE\). On any small coordinate square \((-h,h)^2\) inside \(\Omega\), with origin translated to its center, the three ridge identities give
\[
 \widetilde A_{11}=a(y),\quad
 \widetilde A_{22}=c(x),\quad
 a(y)+2\widetilde A_{12}+c(x)=b(x-y).                               \tag{16}
\]
The functions \(a,c\) are finite almost everywhere on \((-h,h)\), and \(b\) is finite almost everywhere on \((-2h,2h)\), by Fubini and the positive slice lengths. Multiplicative constants and offsets in the linear forms have been absorbed into these functions.

Choose \(M\) so that the exceptional sets where \(c>M\) on \((-h/2,h/2)\) and where \(b>M\) on \((-h,h)\) each have length less than \(h/4\). For almost every fixed \(y\in(-h/2,h/2)\), we can choose \(x\in(-h/2,h/2)\) outside both exceptional sets (the second translated by \(y\)) and outside the null set where (16) or positivity fails. The triangle inequality for the positive quadratic norm \(\|\cdot\|_{\widetilde A}\), at that point, gives
\[
 \sqrt{a(y)}\le\sqrt{b(x-y)}+\sqrt{c(x)}\le2\sqrt M.
\]
Thus \(a\) is essentially bounded on the half interval. Interchanging the two coordinates, choose a sufficiently large bound for \(a\) and \(b\) on the required intervals and repeat the same argument; hence \(c\) is also essentially bounded there. Finally \(|\widetilde A_{12}|\le\sqrt{ac}\) by positivity. Therefore \(A\in L^\infty_{\rm loc}(\Omega)\).

Return to the original Euclidean coordinates. By (15), for a full-measure set of unit vectors \(v\),
\[
 (v\cdot\nabla)(v^TAv)=0
\]
in distributions. Test against any compactly supported smooth function. The result is a homogeneous cubic polynomial in \(v\), vanishing at almost every point of the unit circle, hence identically. Equating coefficients yields the four linear Killing-tensor equations
\[
 \partial_x A_{11}=0,\quad \partial_y A_{22}=0,\quad
 \partial_y A_{11}+2\partial_x A_{12}=0,\quad
 \partial_x A_{22}+2\partial_y A_{12}=0.                            \tag{17}
\]
These can be solved directly in distributions. On a coordinate rectangle, \(A_{11}=a_1(y)\), \(A_{22}=c_1(x)\). Differentiating the last two equations and commuting mixed derivatives gives \(a_1''(y)=c_1''(x)\); a distribution in \(y\) equal to a distribution in \(x\) on a product rectangle is constant (test with tensor products whose integrals are prescribed). Integrating these equations and the last two equations in (17) gives, with real constants,
\[
 \begin{split}
 A_{11}&=k y^2+\ell y+m,\qquad A_{22}=k x^2+p x+q,\\
 A_{12}&=-kxy-\ell x/2-py/2+r .
 \end{split}                                                       \tag{18}
\]
The arbitrary integration constants are fixed by the distribution equations; these polynomial representatives agree on overlaps since they agree almost everywhere. They give a globally smooth representative of \(A\).

It is positive definite everywhere. Positivity almost everywhere and continuity imply positive semidefiniteness everywhere. Also \(\det A=(\det G)^{-1/3}\) almost everywhere. Because \(G\) is locally bounded above, \(\det A\) is locally bounded away from zero almost everywhere, and hence everywhere by continuity. Thus
\[
 \widehat G=A/(\det A)^2                                           \tag{19}
\]
is a smooth positive definite tensor on \(\Omega\) agreeing with \(G\) almost everywhere. In fact its entries are rational functions of the coordinates with nonvanishing denominator. This proves automatic Riemannian regularity, without any assumed regularity of the line density beyond the original continuity of the metric.

## 5. Equality with the smooth Riemannian distance

For any fixed \(v\ne0\), Fubini and (12) show that for almost every parallel line with direction \(v\), the distance between any two points on that line in \(\Omega\) equals the integral of \(\sqrt{v^T\widehat Gv}\) over their straight segment. Indeed the integrands in (12) and the smooth length agree almost everywhere on such a line, independently of the endpoints. Translate the line slightly in its transverse direction, using the fact that a compact interior segment has positive distance from the domain boundary. Continuity of both the metric and the smooth length extends this identity to every parallel line. As \(v\) is arbitrary, it holds on every segment.

The metric is precisely the Riemannian distance of \(\widehat G\). A segment provides a curve of length equal to its given endpoint distance, so the Riemannian distance is no larger. Conversely approximate any piecewise \(C^1\) curve by its inscribed polygonal curves in \(\Omega\), whose Riemannian lengths converge to its Riemannian length by continuity and smoothness of the tensor on a compact neighborhood of the curve. The triangle inequality bounds the given endpoint distance by each polygonal length. Taking limits and infima proves the reverse inequality.

Every straight line segment is thus Riemannian minimizing, so the given affine coordinates are projective coordinates for the Levi-Civita geodesics. The classical Beltrami theorem says that a smooth Riemannian metric whose unparametrized geodesics are straight lines has constant sectional curvature. This completes the local theorem. If the original metric is complete, the resulting simply connected Riemannian manifold is complete (the domain is convex). The standard space-form classification and Bonnet-Myers exclude positive curvature since the open convex domain is noncompact. Thus the planar metric is Euclidean or real hyperbolic. The isometry takes lines to lines in the Euclidean or Klein model, and is projective in those coordinates by the fundamental theorem of projective geometry (in its local form on convex domains). In particular a Euclidean planar domain in the original affine chart is the entire affine plane: the projective complement of the Euclidean model is a line, and its image must contain the entire line at infinity of the given affine chart, hence equals that line. A hyperbolic planar domain is the interior of a projective conic in its plane, and the distance is a positive constant times the Hilbert cross-ratio distance on every chord.

If the definition of projective metric also includes elliptic projective models with a closed minimizing metric circle on every projective line, Ptolemy fails on four points spaced by a quarter of that circle's total length. The left side of Ptolemy is then the square of half the circumference, while the right side is twice the square of one quarter. This exclusion uses the induced circle distance on the line, as in the elliptic projective-metric definition.

## 6. Extension to every finite dimension

Let now \(\Omega\subset\mathbb R^n\), \(n>2\). Restrict \(d\) to each affine two-plane meeting \(\Omega\) in an open region. The induced metric is a continuous projective metric and Ptolemaic. It is complete: the intersection of the affine plane with \(\Omega\) is closed in \(\Omega\) in the Euclidean topology, which is the metric topology. Indeed continuity yields Euclidean convergence implies metric convergence; conversely fix an interior point and a small Euclidean sphere centered there. Positivity and continuity give a strictly positive minimum of the distance from the center to the sphere. Any domain point outside that sphere is at least this distance from the center by additivity along the straight segment through the sphere. This identifies the two topologies locally, without an extra assumption. Thus Section 5 applies to every such plane.

All planar sections have the same type. A Euclidean planar section is an entire affine plane. A hyperbolic planar section is projectively the interior of a conic and contains no entire affine line: the projective completion of such a line cannot be contained in the interior of a proper conic, and an affine line with its point at infinity removed is still not contained there. Hence two planes meeting along an affine line through an interior point cannot have different types. Any two planes through an interior point may be linked by a third plane through that point containing one line from each (choose independent lines unless the planes coincide). Planes through different points are linked by planes through the line joining the points. More explicitly, given an interior point in each original plane, use a plane through both, and compare its type with each original plane by the preceding through-a-point argument. All sections therefore have one common type.

If this type is Euclidean, every line through an interior point lies in a Euclidean affine-plane section, so \(\Omega=\mathbb R^n\). On every affine two-plane the metric, in the original affine coordinates, is a translation-invariant Euclidean inner-product norm because the projective isometry of its entire affine plane to a Euclidean model is affine. To compare \(d(x,x+v)\) and \(d(y,y+v)\), take an affine plane containing \(x,y\) and parallel to \(v\) (extend a line to a plane if needed); these values agree. Consequently \(d\) is translation invariant. Its norm at the origin restricts to an inner-product norm on every two-dimensional linear subspace, so satisfies the parallelogram law and is a Euclidean norm by polarization.

In the hyperbolic case the curvature scale is the same for all planar sections. On a line through an interior point shared by two planes, both metrics are positive multiples of the Hilbert cross ratio with the same two projective endpoints, namely the ends of the actual interval in \(\Omega\). The interval is nontrivial and its ends are distinct in the projective line, so equality of distances on it forces equality of the scales. The same chain of planes as above propagates this across \(\Omega\). Hence \(d\) is this common multiple of the Hilbert distance on \(\Omega\).

For completeness we show that the domain is a projective ellipsoid, without imposing boundedness in the original affine chart. Let \(C=\overline\Omega\) in that chart. If \(C\) contained an entire affine line \(z+\mathbb Rv\), convexity would imply \(C+tv=C\) for every \(t\): for \(x\in C\), use convex combinations of \(x\) with \(z+sv\) as \(s\to\pm\infty\), with coefficient \(|t/s|\); their limit is \(x+tv\). Translation then preserves the interior, which is \(\Omega\). But no entire affine line can lie in \(\Omega\), since it would lie in a hyperbolic planar section. Thus \(C\) is line-free. Its recession cone \(K=\{v:x+tv\in C\ (x\in C,t\ge0)\}\) is closed convex and pointed. For a closed convex set, if \(x_j\in C\), \(|x_j|\to\infty\) and \(x_j/|x_j|\to v\), then \(v\in K\), by the same convex-combination limit from each \(x\in C\). If \(K=\{0\}\), \(C\) is bounded. Otherwise choose a linear \(\lambda\) strictly positive on \(K\cap S^{n-1}\): this is the usual dual-interior property of a pointed closed convex cone (also separate zero from the compact convex hull of \(K\cap S^{n-1}\), which cannot contain zero by pointedness). Compactness and the preceding normalized-sequence fact give \(\lambda(x)\ge c|x|\) for all sufficiently large \(x\in C\), for some \(c>0\). Choose \(L>0\) with \(L+\lambda(x)>0\) on all of \(C\). The projective change \(x\mapsto x/(L+\lambda(x))\) is injective on that halfspace with projective inverse, sends convex sets there to convex sets, and maps \(C\) to a bounded set. Its image \(\Omega'\) is open convex and bounded.

Every two-plane section of \(\Omega'\) through its interior is an ellipse interior, because it is a bounded affine image of the interior of a projective conic. This follows by pulling the plane back under the projective map; its inverse meets the original affine chart in an affine plane and contains exactly the pulled-back section. Translate an interior point of \(\Omega'\) to zero and let \(g\) denote its Minkowski gauge (positive homogeneous, finite, continuous, positive away from zero). On each two-dimensional linear subspace \(P\), the ellipse section has an equation
\[
 Q_P(x)+\ell_P(x)=1
\]
on its boundary, with \(Q_P\) a positive quadratic form and \(\ell_P\) linear. In particular \(g(x)>0\) for \(x\ne0\), and the two opposite gauges satisfy
\[
 g(x)-g(-x)=\ell_P(x),\qquad g(x)g(-x)=Q_P(x),\qquad x\in P.
\]
Indeed \(g(x)\) and \(-g(-x)\) are the two roots of \(t^2-\ell_P(x)t-Q_P(x)=0\). The odd difference therefore restricts to a linear function on every two-plane, and is globally linear by checking additivity and homogeneity on the span of any two vectors. The even product restricts to a positive quadratic form on every two-plane, hence globally satisfies the parallelogram law and is a positive quadratic form. Call these functions \(\ell,Q\). The positive-root equation and homogeneity imply
\[
 \Omega'=\{x: Q(x)+\ell(x)<1\},
\]
an ellipsoid. The common-scale Hilbert metric of this ellipsoid is the Klein hyperbolic model. This proves the all-dimensional statement.

## References and precise scope

* Á. Kurusa, *Metric Characterizations of Projective-Metric Spaces*, Surveys in Geometry II (2024), DOI https://doi.org/10.1007/978-3-031-43510-2_7, Open Question 7.3.3 and the preceding smooth/Finsler antecedent.
* R. V. Ambartzumian, *A note on pseudo-metrics in the plane*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 37 (1976), 145–155; J. W. Alexander, *Planes for which the lines are the shortest paths between points*, Illinois J. Math. 22 (1978), 177–190, DOI https://doi.org/10.1215/ijm/1256048729. These are the classical planar Crofton representation antecedents.
* A. V. Pogorelov, *Complete solution of Hilbert's fourth problem*, Dokl. Akad. Nauk SSSR 208 (1973), 48–51.
* L. De Rosa and D. Martínez-Granado, *Dual spaces of geodesic currents*, J. Topology (2025), DOI https://doi.org/10.1112/topo.70045, Section 5.3, actual statement of the planar representation on convex projective domains.
* I. J. Schoenberg, *A remark on M. M. Day's characterization of inner-product spaces and a conjecture of L. M. Blumenthal*, Proc. Amer. Math. Soc. 3 (1952), 961–964. The Ptolemaic norm characterization is used as a classical theorem.
* D. C. Kay, *The Ptolemaic inequality in Hilbert geometries*, Pacific J. Math. 21 (1967), 293–301, Theorem 4 and Corollary 2, https://msp.org/pjm/1967/21-2/pjm-v21-n2-p10-s.pdf. This is the exact antecedent for the Hilbert-metric subclass.
* S. M. Buckley, K. Falk and D. J. Wraith, *Ptolemaic spaces and CAT(0)*, Glasgow Math. J. 51 (2009), 301–314, Theorem 1.2 and Section 5, DOI https://doi.org/10.1017/S0017089509004984. This proves the Finsler regularity implication assuming an initially smooth Finsler structure, in contrast to the present automatic regularity.
* Beltrami's classical constant-curvature theorem for smooth projectively flat Riemannian metrics, and the classical projective and Riemannian space-form classification.

The substantive mechanism is the exact cut-mass inequality (2), which upgrades atomlessness to a quadratic angular-offset mass bound (9). Ptolemy can then be passed to almost-everywhere translation tangents, and the differentiated angular cosine transform gives the ridge identities (15). They produce a locally bounded Killing tensor even though its normalization initially involves the reciprocal determinant, and the finite-dimensional distribution equations force smoothness. We do not claim the Crofton representation, Schoenberg's norm theorem or Beltrami's smooth theorem as new. We do not assume a general Ptolemy-to-CAT(0) implication, and no such implication for arbitrary spaces is asserted.


The converse follows as well: Euclidean and hyperbolic metrics satisfy Ptolemy, for example because they are CAT(0).

## Audit and exact scope (January 1, 2027)

The 28,787-byte mathematical proof was independently reconstructed in full by root, discovery, combinatorics and prior-art lanes; all four passed. The final editorial revision explicitly proves the topology equivalence and adds the precise classical citations without changing the argument. The exact wording of Open Question 7.3.3 was directly checked in the indexed chapter text, distinguishing the Finsler antecedent and the Hilbert subclass. The actual De Rosa–Martínez-Granado source, Section 5.3 preceding Proposition 5.8, and its reference [58] to Pogorelov were directly checked; they supply all required Crofton hypotheses. The live raw WRS index (14,045 records), AIRR index (5,264 records) at 19:07 UTC, and own tree eb5c316, together with targeted contemporary primary-source queries, were screened for the exact general continuous projective-metric conclusion. No matching theorem was found outside the credited antecedents. This is a scoped literature screen rather than external certification of priority.
