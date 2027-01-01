# Reverse perpendicular medians and altitudes characterize hyperbolic Hilbert planes

## 1. Source, theorem and definitions

The two literal questions are in Á. Kurusa, *Metric Characterizations of Projective-Metric Spaces*, Surveys in Geometry II (2024), pp. 225–256, DOI https://doi.org/10.1007/978-3-031-43510-2_7, printed p. 242:

* Open Question 7.4.8 asks whether a Hilbert geometry is hyperbolic if the reverse perpendicular median lines of every triangle form a pencil.
* Open Question 7.4.12 asks the analogous question for reverse altitudes.

Kurusa distinguishes ordinary perpendicularity from reverse perpendicularity in Section 7.4. The original Kozma–Kurusa theorems establish ordinary perpendicular median and ordinary altitude pencil rigidity for Hilbert planes under their stated boundary hypotheses, and the Minkowski counterparts for both perpendicularity conventions. We prove the two remaining reverse Hilbert statements, using tangent limits. We also supply a short direct projective-gradient proof for the needed norm rigidity, so the limit need not have assumed smoothness.

Let \(D\) be a bounded open convex planar domain and \(d\) its Hilbert distance in the usual normalization
\[
 d(x,y)=\tfrac12\log\frac{|y-a||x-b|}{|x-a||y-b|},
 \qquad a,x,y,b\text{ in this order on their line},\quad a,b\in\partial D.
                                                                    \tag{1}
\]
The source works with the strictly convex straight-projective convention; the theorem below also applies to an arbitrary bounded convex domain if the pencil condition is imposed on the indicated affine lines whenever the requisite choices are made. All perpendicularity here is explicitly in the sense of the defined metric distance to an entire affine line inside \(D\), not an infinitesimal angle convention.

For lines \(L,L'\) meeting in \(M\in D\), write \(L\perp_d L'\) when
\[
 d(X,M)\le d(X,Y)\quad
 \text{for every }X\in L\cap D,\ Y\in L'\cap D.                    \tag{2}
\]
This is exactly the source's definition that the intersection is a metric foot of each point on the first line onto the second. A reverse perpendicular median line for side \(AB\) is a line \(L'\) through its metric midpoint \(M\) such that the side line \(L=AB\) satisfies \(L\perp_d L'\). A reverse altitude from the opposite vertex \(C\) is a line \(L'\) through \(C\), meeting side line \(L\) at \(M\in D\), for which \(L\perp_d L'\). A pencil means projective concurrency of the extended lines, allowing the common point at infinity or outside the domain, as in the source; for a chosen triple it is expressed by vanishing of the determinant of their three homogeneous line-coordinate vectors.

**Theorem.** If every nondegenerate triangle of \(D\) admits a choice of three reverse perpendicular median lines forming a pencil, then \(D\) is an ellipse and its Hilbert geometry is the Klein model of the hyperbolic plane. The same conclusion holds under the corresponding existence assumption for three reverse altitudes. Conversely hyperbolic geometry has both pencil properties.

No differentiability of the boundary is required. The existence formulation is at least as weak as the unique-line statements contemplated in the strictly convex source; in a less regular convex domain we do not assume that every reverse line is unique or even exists separately unless the stated triangle condition supplies it.

## 2. The rescaled Hilbert metric

Fix an arbitrary interior base point \(p\). Translate it to zero for the following formulas. For a unit vector \(e\), let \(r_+(x,e)\) and \(r_-(x,e)\) be the two positive Euclidean distances from \(x\in D\) to the boundary along \(e,-e\). They are continuous jointly in \(x,e\): for a compact interior range of \(x\)'s the positive ray-intersection parameter is bracketed by smaller parameters strictly inside and larger parameters outside the closed convex domain, and compactness gives convergence of boundary intersections. Equivalently they are reciprocals of the translated convex gauges on unit vectors. Boundedness of \(D\) and distance from the boundary give uniform finite upper and positive lower bounds on compact interior ranges.

The tangent norm of (1) is
\[
 N_p(v)=\frac{|v|}{2}
 \left(\frac{1}{r_+(p,v/|v|)}+\frac{1}{r_-(p,v/|v|)}\right),
 \quad N_p(0)=0.                                                \tag{3}
\]
It is a norm: it is the half sum of the Minkowski gauge of \(D-p\) and its reflection, both positive homogeneous convex gauges, finite and bounded below away from zero on the unit circle. This expression is classical harmonic symmetrization; see for instance Papadopoulos–Troyanov, *Harmonic symmetrization of convex sets and of Finsler structures, with applications to Hilbert geometry* (2009), DOI https://doi.org/10.1016/j.exmath.2008.10.001, treating the weak Finsler metric without boundary differentiability.

For \(x,y\) ranging over a fixed bounded affine set, we have the uniform tangent limit
\[
 \epsilon^{-1}d(p+\epsilon x,p+\epsilon y)\longrightarrow
       N_p(y-x),\qquad \epsilon\downarrow0.                     \tag{4}
\]
Indeed set \(l=\epsilon|y-x|\), \(q=p+\epsilon x\), and \(e=(y-x)/|y-x|\) for distinct \(x,y\). Formula (1) is
\[
 d(q,q+le)=\tfrac12\left[-\log(1-l/r_+(q,e))
                          +\log(1+l/r_-(q,e))\right].
\]
On the bounded rescaled set the ranges of \(q\) stay in a common compact interior set for small \(\epsilon\), so a uniform Taylor estimate gives
\[
 d(q,q+le)=\frac l2(r_+(q,e)^{-1}+r_-(q,e)^{-1})+O(l^2).
\]
Joint continuity of the endpoint distances, uniformly in \(e\), gives (4); at \(x=y\) both sides vanish. This also proves continuity of \(N_p\) in the base point \(p\).

We will use one further uniform bound. If \(D\) has Euclidean diameter \(L_D\), then for all \(x,y\in D\),
\[
 d(x,y)\ge |x-y|/L_D.                                          \tag{5}
\]
If their Euclidean separation is \(l\) and the distances of the nearer endpoints from the corresponding domain endpoints are \(A,B>0\), the right-hand logarithm expression is \(\tfrac12[\log(1+l/A)+\log(1+l/B)]\). Each logarithm is at least \(l/(A+l)\) or \(l/(B+l)\), hence at least \(l/L_D\). This proves (5).

## 3. A short norm-rigidity lemma using only differentiable side directions

Let \(N\) be any norm on \(\mathbb R^2\), not assumed smooth or strictly convex. At a nonzero point where it is differentiable write \(g(u)=\nabla N(u)\). Then \(g(u)\cdot u=N(u)\) by homogeneity, and for \(v\ne0\)
\[
 N(u+tv)\ge N(u)\ \ \forall t\in\mathbb R
 \quad\Longleftrightarrow\quad g(u)\cdot v=0                    \tag{6}
\]
by convexity and differentiability. This is the Birkhoff orthogonality relation (with the vector \(u\) as first argument). It is exactly (2) for translations of lines in the normed plane: the side-direction vector \(u\) is the one whose norm is minimized against the other line, giving the reverse direction \(\ker g(u)\) at a differentiable \(u\).

We distinguish the following sufficient, deliberately weak norm hypothesis:

> For every triangle whose three side directions are differentiability directions of \(N\) and for which at least two normal covectors are independent, the three reverse altitude lines through its vertices with directions \(\ker g(\text{opposite side})\) are concurrent.

The analogous reverse midpoint-median condition implies this hypothesis, since the affine homothety with center the centroid and ratio \(-2\) takes each side midpoint to its opposite vertex and preserves line directions and concurrency.

**Lemma.** This weak norm hypothesis forces \(N\) to be a Euclidean inner-product norm.

**Proof.** Choose constants \(c,L>0\) with \(c|x|\le N(x)\le L|x|\), so at every differentiability point \(|g(x)|\le L\) (the norm is globally Euclidean \(L\)-Lipschitz) and \(g(x)\cdot x\ge c|x|\). There is a full-measure, hence dense, set of differentiability directions on the unit circle. Indeed the norm is Lipschitz and differentiable almost everywhere by Rademacher; homogeneity makes its nonzero differentiability set radial, so almost every direction is a differentiability direction.

We can choose independent unit differentiability directions \(u,v\) with both
\[
 g(u)\cdot v>0,\qquad g(v)\cdot u>0
\]
and with independent covectors \(g(u),g(v)\). To see this, any two unit differentiability directions at distance less than \(c/(2L)\) have both cross products positive by the preceding bounds. If no such close pair had independent covectors, their gradient directions would all be parallel: join any two directions by a finite chain of sufficiently close differentiability directions, possible by density on the circle. But a fixed covector line for all gradients contradicts \(g(x)\cdot x\ge c|x|\), \(|g|\le L\) for differentiable directions arbitrarily near a direction perpendicular to that line. Thus the pair exists. Its vectors themselves are independent since positive or negative multiples have parallel gradients and the selected directions are close.

For every \(t\ne0\) such that \(w=u+tv\) is a differentiability direction, take the triangle with vertices \(0,u,w\). These are noncollinear. Its three opposite-side directions are \(tv,-w,u\); derivatives in opposite directions or at different positive scales only change sign or not at all, so the reverse altitude normals are \(g(v),g(w),g(u)\). The hypothesis applies because \(g(u),g(v)\) are independent. Write their common intersection as \(X\). The three altitude equations are
\[
 g(v)\cdot X=0,\qquad
 g(u)\cdot X=g(u)\cdot(u+tv),\qquad
 g(w)\cdot X=g(w)\cdot u.                                      \tag{7}
\]
Write \(g(w)=A\,g(u)+B\,g(v)\). Substitution of the first two equations into the third gives
\[
 A t\,g(u)\cdot v=B\,g(v)\cdot u.                               \tag{8}
\]
Since the two cross products are strictly positive and \(g(w)\ne0\), \(A\ne0\) and
\[
 [g(u+tv)]=[\,g(u)+t\alpha g(v)\,],\qquad
 \alpha=\frac{g(u)\cdot v}{g(v)\cdot u}>0,                       \tag{9}
\]
where brackets mean the one-dimensional real direction of a nonzero covector, identified with a vector by the ordinary Euclidean coordinates.

Define the invertible linear operator \(T\) by \(Tu=g(u)\), \(Tv=\alpha g(v)\). Equation (9) gives \([g(x)]=[Tx]\) for almost every \(x\ne0\): the projective directions of \(u+tv\), \(t\in\mathbb R\), cover every direction except the one spanned by \(v\), and differentiability holds for almost every direction. Indeed the parameter map \(t\mapsto[u+tv]\) is locally a smooth diffeomorphism onto its angular interval, so measure-zero exceptional directions give measure-zero \(t\)'s. Homogeneity then extends the projective relation along their rays. The exceptional directions \(v,u\) themselves are immaterial.

For these differentiability points,
\[
 \frac{|x\cdot Tx|}{|x||Tx|}
    =\frac{|x\cdot g(x)|}{|x||g(x)|}\ge c/L.
\]
By the invertibility of \(T\) and continuity, this lower bound holds in every direction on the unit circle. Thus \(x^T T x\) never vanishes away from zero, and has constant sign; replace \(T\) by \(-T\) if necessary. The symmetric part \(S=(T+T^T)/2\) is positive definite. The identity \(x\cdot g(x)=N(x)\) and projective relation determine the multiplier exactly:
\[
 \nabla\log N(x)=\frac{Tx}{x^T T x}
             =\frac{Sx+\beta Jx}{x^T Sx}\quad\hbox{a.e.},       \tag{10}
\]
where \(J(x_1,x_2)=(-x_2,x_1)\) and the skew part of a real two-by-two matrix is \(\beta J\).

To eliminate the skew part, restrict to the unit circle \(x_\theta=(\cos\theta,\sin\theta)\). The function \(\log N(x_\theta)\) is Lipschitz and periodic, so its derivative integrates to zero. At almost every \(\theta\) its derivative is given by (10) dotted with \(Jx_\theta\). The symmetric contribution is \(\tfrac12(d/d\theta)\log(x_\theta^T Sx_\theta)\), whose integral is zero, and the skew contribution is \(\beta/(x_\theta^T Sx_\theta)\). Its integral is zero only if \(\beta=0\), since the denominator is everywhere positive. Equation (10) now equals the gradient of \(\tfrac12\log(x^T Sx)\). The difference of the two locally Lipschitz functions is constant on the connected punctured plane (or integrate on the unit circle and use homogeneity). Thus
\[
 N(x)=C\sqrt{x^T Sx},\qquad C>0.
\]
This proves the lemma. \(\square\)

The Euclidean norm rigidity for reverse median/altitude concurrence in Minkowski planes is a classical antecedent in Kozma's work, cited as Theorems 3.1, 3.2, 4.1, 4.2 in Kurusa's 2024 Theorems 7.4.6, 7.4.9, 7.4.11. We have provided an independent short lemma with the weaker differentiability-direction hypothesis needed for arbitrary tangent norms, not a priority claim about the older smooth or strictly convex Minkowski result.

## 4. Transfer of reverse perpendicularity and concurrence under blow-up

Keep the arbitrary base point \(p\) and consider any triangle \(A,B,C\) in the tangent affine plane whose three side directions are differentiability directions of \(N_p\) and at least two corresponding covectors are independent. For small \(\epsilon>0\), the actual Hilbert triangle with vertices \(p+\epsilon A,p+\epsilon B,p+\epsilon C\) lies in \(D\). We extract limits of its chosen reverse lines under the inverse affine homothety \(x\mapsto (x-p)/\epsilon\).

### 4.1. Reverse perpendicular median lines

For a side \(AB\) write its actual metric midpoint as \(p+\epsilon M_\epsilon\), with \(M_\epsilon\in[A,B]\). Its parameter on the affine segment tends to \(1/2\): any subsequential limit \(M\) has \(N_p(M-A)=N_p(B-M)\) by (4) and the two equal midpoint distances; homogeneity on the segment yields \(M=(A+B)/2\).

Choose a unit direction \(w_\epsilon\) along the reverse median line at \(M_\epsilon\). Pass to a subsequence so that these unit directions converge for all three sides, choosing arbitrary signs. Their limits \(w\) are unit, and the scaled lines pass through the limiting affine side midpoints. For any real \(s,t\), choose the original points
\[
 x_\epsilon=p+\epsilon(M_\epsilon+s(B-A)),\qquad
 y_\epsilon=p+\epsilon(M_\epsilon+t w_\epsilon).
\]
They lie in \(D\) for all sufficiently small \(\epsilon\) and on the requisite side and reverse lines. Formula (2) gives \(d(x_\epsilon,p+\epsilon M_\epsilon)\le d(x_\epsilon,y_\epsilon)\). Divide by \(\epsilon\) and use (4), giving
\[
 N_p(s(B-A))\le N_p(s(B-A)-t w)
 \quad\hbox{for all }s,t.
\]
In particular differentiability of the norm at the side vector yields \(g(B-A)\cdot w=0\) by (6). Thus the limiting line is exactly the reverse norm median of that side (at these directions its orientation is unique up to sign).

The original three extended lines form a projective pencil by assumption. An affine rescaling is a projectivity, and concurrency of the extended lines is the vanishing of their homogeneous line-coordinate determinant. The limiting lines are nonzero well-defined lines, since their anchor points converge and their directions are unit; their determinant still vanishes by continuity. The two independent covectors for the chosen triangle ensure that at least two limiting median directions are nonparallel. Hence the limiting pencil has its concurrence at a finite affine point. The centroid-centered ratio \(-2\) homothety converts these concurrent reverse medians to concurrent reverse altitudes of the tangent triangle, as in Section 3.

### 4.2. Reverse altitude lines

Now assume instead the reverse altitude pencil condition. For a side \(AB\) let \(p+\epsilon M_\epsilon\) denote the point where the chosen reverse altitude from the opposite vertex \(p+\epsilon C\) meets its side line. This foot is not a priori bounded in the rescaled domain. But because the side line is perpendicular to the chosen altitude, (2) applied to \(X=p+\epsilon A\) and \(Y=p+\epsilon C\) gives
\[
 d(p+\epsilon A,p+\epsilon M_\epsilon)
 \le d(p+\epsilon A,p+\epsilon C)=O(\epsilon)
\]
by (4). By (5), \(|M_\epsilon-A|\) is uniformly bounded. Pass to a subsequence where all three feet converge. The limit \(M\) lies on the side line and is distinct from \(C\) since the fixed tangent triangle is nondegenerate. Thus the limiting altitude through \(C\) and \(M\) has a nonzero direction \(w\), and its unit direction is the limit of a consistent subsequential choice of the rescaled altitude directions.

The same rescaled points on the side and altitude as in Section 4.1, now centered at the varying bounded foot \(M_\epsilon\), and the same use of (2) and (4), show that \(g(B-A)\cdot w=0\). Thus the limiting line is the reverse norm altitude through \(C\). Again the projective line determinants converge, yielding a limiting pencil, and again two independent covectors force finite concurrency.

In either case every tangent triangle covered by the weak hypothesis in Section 3 has concurrent reverse norm altitudes. That lemma therefore implies \(N_p\) is an inner-product norm. The base point \(p\) was arbitrary, hence all Hilbert tangent norms are Euclidean.

## 5. Euclidean tangent norms imply an elliptic domain, with or without strict convexity

For the strictly convex source class we can finish immediately with the classical result of Kay, *The Ptolemaic inequality in Hilbert geometries*, Pacific J. Math. 21 (1967), 293–301, Theorem 2 and Corollary 1 on pp. 295–296: perpendicularity under the local Minkowski metric coincides with Hilbert perpendicularity in its straight geometry, and locally Euclidean Hilbert geometry is hyperbolic. The actual PDF https://msp.org/pjm/1967/21-2/pjm-v21-n2-p10-s.pdf explicitly states Corollary 1. Kay's standing hypotheses make his Hilbert metric a straight-space metric, so for the potentially nonsmooth, non-strictly convex domain extension we give the following direct argument, reusing the regularity mechanism already published for Ptolemaic projective metrics.

For an arbitrary bounded convex domain we have the continuous norm field (3), now Euclidean at each point:
\[
 N_p(v)=\sqrt{v^TG(p)v}.
\]
Polarization shows \(G\) is continuous positive definite. The Hilbert distance along every affine segment is the integral of this norm, by (1) and (3), with its endpoints \(a,b\) fixed along the line. We show the smoothness needed to apply Beltrami, without assuming this continuous tensor is already smooth.

Use the classical positive planar Crofton line measure \(\mu\) with null pencils for the continuous metric with additive affine segments, as in De Rosa–Martínez-Granado (2025), Section 5.3 before Proposition 5.8, and the [companion regularity proof](https://github.com/blakestone-x/math/blob/28d6c8e709970f6f43834b9a9da8964b5928c063/Geometry/Kurusa-OpenQuestion7-3-3-PtolemaicProjectiveMetrics-AutomaticCroftonRegularity-BeltramiClassification-20270101/paper.md), Section 1. Write \(u_\theta\) for the line normal and let
\[
 d\Xi(x,\theta)=d\mu(\ell)\,d\mathcal H^1|_{\ell\cap D}(x).
\]
This denotes the ordinary locally finite incidence measure on points and their incident normal directions, and let \(\sigma\) be its spatial projection.

Fix any unit vector \(v\). Disintegrate lines by their intersection with affine parallel lines directed by \(v\). Projection of the arc length along \(\ell\) to the transverse coordinate has Jacobian \(|u_\theta\cdot v|\). The cut measure on any fixed such \(v\)-line interval is exactly its Hilbert endpoint distance by the Crofton formula (null pencils remove the endpoints and parallel coincidences). But the Hilbert distance along that interval is the integral of \(N_x(v)\,dt\) along the line. Consequently Tonelli and the projection Jacobian give the spatial measure equality
\[
 \int |u_\theta\cdot v|\,d\Xi(x,\theta)=N_x(v)\,dx .             \tag{11}
\]
Explicitly, integrate the interval measures over the transverse affine coordinate; the resulting measure is the weighted incidence measure on the left, and their one-dimensional Hilbert length densities give the right. Local finiteness suffices for this disintegration (or verify first on compact test rectangles and exhaust).

Taking \(v=e_1,e_2\), and using \(|u_\theta\cdot e_1|+|u_\theta\cdot e_2|\ge1\), shows \(\sigma\) is absolutely continuous with locally bounded density (the norm field is continuous). Disintegrate the angular probability kernel with respect to \(\sigma\); by (11) for a countable dense set of unit \(v\), extended to all unit \(v\) by continuity, the Euclidean norm \(N_x(v)\) is the cosine transform of its finite angular incidence measure for almost every \(x\). Apply the angular distribution identity
\[
 \left(\frac{d^2}{d\phi^2}+1\right)|\cos(\phi-\theta)|
       =2\delta_{\theta+\pi/2}
\]
and the elementary differentiation formula for \(\sqrt{v_\phi^TG(x)v_\phi}\). The angular incidence measure at almost every \(x\) has the locally bounded positive density
\[
 h(x,\theta)=\frac{\det G(x)}
                {2(v_\theta^TG(x)v_\theta)^{3/2}},
 \qquad v_\theta=u_\theta^\perp .                              \tag{12}
\]
The incidence coordinate change \(x=b u_\theta+s v_\theta\) has product Jacobian one in \(b,s\) for each \(\theta\). In these coordinates incidence is \(d\mu(\theta,b)\,ds\). Locally any fixed line meeting \(D\) has a neighborhood and a common interval of \(s\)'s of positive length lying inside \(D\). Absolute continuity of \(h\,dx\,d\theta\) then forces \(\mu\) absolutely continuous in \((\theta,b)\), by testing null sets of those variables times that interval. Write \(\mu=f(\theta,b)\,d\theta\,db\); the same coordinate equality gives
\[
 f(\theta,u_\theta\cdot x)=
 \frac{\det G(x)}{2(v_\theta^TG(x)v_\theta)^{3/2}}
 \quad\hbox{a.e. }(x,\theta).
\]

With \(A=G/(\det G)^{2/3}\), the function \(v_\theta^TA(x)v_\theta\) therefore depends only on \(u_\theta\cdot x\) for almost every angle. Here \(A\) is already continuous positive definite, so it is locally bounded. Thus exactly the distributional cubic argument in Section 4 of the pinned companion applies: \((v\cdot\nabla)(v^TAv)=0\) for almost every \(v\), and testing against arbitrary compact test functions makes this a vanishing homogeneous cubic polynomial in \(v\). It gives
\[
 \partial_1 A_{11}=0,\quad\partial_2 A_{22}=0,\quad
 \partial_2 A_{11}+2\partial_1 A_{12}=0,\quad
 \partial_1 A_{22}+2\partial_2 A_{12}=0.
\]
On a coordinate rectangle the first two entries depend only on the perpendicular coordinate; the mixed derivative of the last two equations forces their second derivatives to agree and be constant. Integrating gives
\[
 A_{11}=k y^2+\ell y+m,\quad
 A_{22}=k x^2+q x+r,\quad
 A_{12}=-kxy-\ell x/2-qy/2+s,
\]
for real constants locally. Since this equality is in distributions and the original tensor is continuous, it holds pointwise. Therefore \(G=A/(\det A)^2\) is smooth positive definite. The smooth length integral on every segment equals the original Hilbert distance, and polygonal approximation plus the metric triangle inequality shows the metric agrees with the smooth Riemannian distance.

Beltrami's theorem gives constant curvature, and the complete simply connected Hilbert domain cannot have positive curvature. It also cannot be Euclidean: an isometry from this domain onto the entire affine Euclidean plane would carry its straight geodesics to straight lines and be projective on the domain by the fundamental theorem of projective geometry. The inverse image of the Euclidean line at infinity would then be a projective line, constituting the complement of the whole affine image in \(\mathbb{RP}^2\); but a bounded domain in an affine chart has complement containing a nonempty open set. Equivalently the Hilbert cross ratio along four equally metric-spaced points is \(4\cosh^2 h>4\), whereas in a Euclidean projective model it is \(4\), as in the companion finite curvature calibration. Thus the model is hyperbolic. A projective isometry to its Klein disk sends \(D\) to the interior of a conic; in the original bounded affine chart this is an ellipse. This proves the forward implication also under the stated more general convex-domain existence formulation.

## 6. Hyperbolic converse: both types of pencil

In hyperbolic geometry perpendicularity is symmetric. The usual perpendicular medians and altitudes of a triangle form projective pencils; we recall the linear algebra to make clear that the common point need not lie in the Hilbert domain.

Represent the three vertices by future unit timelike vectors \(X,Y,Z\) in the Lorentz space \((\mathbb R^3,B)\) of signature \((-,+,+)\). The equidistant line for \(X,Y\) in the hyperboloid/Klein model has homogeneous equation \(B(W,X-Y)=0\), because the distance is determined by \(-B(W,X)\); it is the ordinary perpendicular median, including its projective extension. The three vectors \(X-Y,Y-Z,Z-X\) sum to zero, so their three homogeneous linear equations have a common nonzero solution, yielding their projective pencil.

For altitudes let \(N_{XY}\) be any nonzero Lorentz normal of the plane spanned by \(X,Y\), which is the pole of the side line. The perpendicular line to that side through \(Z\) is the projective line spanned by \(Z,N_{XY}\): the Lorentz normal direction to the side geodesic is represented by \(N_{XY}\) along it, which makes its perpendicular geodesic lie in that plane. More explicitly a point on the side determines the foot by Lorentz orthogonal projection of \(Z\) to the side plane and normalization; this is timelike, so the foot is inside hyperbolic space. A homogeneous normal covector of the altitude plane is represented via \(B\) by
\[
 H_{XY,Z}=B(Z,Y)X-B(Z,X)Y,
\]
since it is orthogonal both to \(Z\) and to \(N_{XY}\) and nonzero for a nondegenerate triangle. The analogous three vectors sum to zero by symmetry of \(B\). The altitude planes therefore have a common nonzero homogeneous point; these are again a projective pencil. Symmetry of hyperbolic perpendicularity makes these precisely the reverse altitude and reverse median pencils as well.

This completes both classifications.

## References and novelty scope

* Á. Kurusa, *Metric Characterizations of Projective-Metric Spaces*, Surveys in Geometry II (2024), DOI https://doi.org/10.1007/978-3-031-43510-2_7, pp. 228, 241–242, definitions and Open Questions 7.4.8/7.4.12; preceding Theorems 7.4.6, 7.4.7, 7.4.9–7.4.11 give the credited prior ordinary-Hilbert and Minkowski results.
* J. Kozma, *Characterisation of geometries in projective-metric spaces*, PhD abstract (2018), actual author PDF https://www.math.u-szeged.hu/~hajnal/phd2/Dissertations/phdtheses/kozma-jozsef-a.pdf, Section 3.2, Theorems 3.15–3.18 explicitly state the Minkowski both-convention concurrence results, citing the original theorems. The direct differentiability-direction lemma here is a replacement for, not a first claim of, that norm characterization.
* J. Kozma and Á. Kurusa, ordinary Hilbert perpendicular-bisector and altitude characterizations, author PDFs https://www.math.u-szeged.hu/tagok/kozma/public/HilbertCM-birk.pdf and https://publicatio.bibl.u-szeged.hu/15935/1/hilbertorto.pdf. The ordinary perpendicularity results, with their stated strict-convexity and boundary regularity assumptions, are antecedents, not the reverse questions solved here.
* D. C. Kay, *The Ptolemaic inequality in Hilbert geometries*, Pacific J. Math. 21 (1967), 293–301, actual Theorem 2 and Corollary 1 (pp. 295–296), https://msp.org/pjm/1967/21-2/pjm-v21-n2-p10-s.pdf: prior local Euclidean Hilbert characterization and tangent metric relation under the straight-space assumptions.
* A. Papadopoulos and M. Troyanov, *Harmonic symmetrization of convex sets and of Finsler structures, with applications to Hilbert geometry*, Expositiones Math. 27 (2009), 109–124, DOI https://doi.org/10.1016/j.exmath.2008.10.001: exact weak Finsler metric / tangent gauge antecedent for arbitrary convex domains.
* [Continuous projective Ptolemy regularity, pinned companion](https://github.com/blakestone-x/math/blob/28d6c8e709970f6f43834b9a9da8964b5928c063/Geometry/Kurusa-OpenQuestion7-3-3-PtolemaicProjectiveMetrics-AutomaticCroftonRegularity-BeltramiClassification-20270101/paper.md), angular inversion and distributional Killing-tensor equations, reused in the non-strictly convex extension.

The new result is the passage of the given **reverse Hilbert** triangle pencils to the tangent norms, including bounded-foot control for reverse altitudes and preservation of projective concurrency. A direct norm lemma then forces the Euclidean tangent geometry under a weak a.e. differentiability-direction premise. No novel claim is made about ordinary Hilbert concurrence, the prior Minkowski characterization, or the classical local Euclidean Hilbert conclusion.

## Independent audit and exact prior scope (January 1, 2027)

Combinatorics, discovery and prior-art lanes independently reconstructed the complete 28,544-byte mathematical proof and passed it. The final editorial revision preserves the mathematics and clarifies the boundary hypotheses of the prior ordinary-perpendicular Hilbert theorems. The two exact reverse questions were checked in the indexed 2024 source (printed p. 242 and the perpendicular definition p. 228). The actual 2016 Kozma–Kurusa primary paper distinguishes the reverse notion in its footnote and proves the forward theorem under its stated strict convexity and differentiability assumptions; the Minkowski both-convention antecedents and Kay's strict/straight Hilbert local Euclidean theorem are explicitly credited. Fresh full raw WRS (14,045 records), AIRR (5,265 records, 19:31 UTC), own repository screening and directed current primary-source searches found no matching reverse Hilbert pencil classification outside these exact antecedents. This is a scoped literature check rather than a claim of externally certified priority.
