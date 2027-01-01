# Hyperbolic spindle extremality at fixed circumradius: all Crofton quermassintegrals

Blake Stone — January 1, 2027

## Abstract

Among intersections of geodesic balls of a prescribed radius in hyperbolic \(d\)-space, with given circumradius, the hyperbolic spindle uniquely minimizes every nonconstant Crofton quermassintegral. In particular it minimizes hyperbolic volume, boundary area, and all intermediate Crofton intrinsic-volume functionals. We construct a growing convex support sweep from balls whose centers run along finitely many balanced contact rays and whose radii decay explicitly. In the Klein model, local first variation reduces to a positive density on ordinary Euclidean support normals. For the antipodal contact pair the only moving pieces are genuine geodesic-ball patches; for any other balanced contact set all additional pieces contribute nonnegatively. Unlike the spherical case, the hyperbolic reparametrization makes the patch density increasing with the polar cosine. A sharp spherical Voronoi comparison thus completes the proof. The construction treats every radius and every dimension simultaneously, without a smoothness assumption on the original ball body.

## 1. Statement, conventions and prior scope

Write \(\mathbb H^d\) for simply connected real hyperbolic space of curvature \(-1\), \(d\ge2\). An \(r\)-ball body is a nonempty compact intersection of closed hyperbolic balls of radius \(r>0\). For a set \(E\), define
\[
                 E^r=\{x:E\subseteq B(x,r)\}.
\]
The \(r\)-ball convex hull of \(E\) is \(E^{rr}\) if \(E^r\ne\varnothing\). The \(r\)-spindle of circumradius \(a\in(0,r)\) is the \(r\)-ball convex hull of two points a distance \(2a\) apart.

For \(j=1,\ldots,d\), let \(\mathcal W_j(K)\) be the invariant Crofton measure of the totally geodesic \((d-j)\)-planes meeting \(K\), with any fixed positive standard normalization depending only on \(d,j\). Thus \(\mathcal W_d\) is proportional to hyperbolic volume and \(\mathcal W_{d-1}\) to boundary area; the other \(\mathcal W_j\) are the usual hyperbolic Crofton quermassintegrals, indexed here by the **codimension** of the test plane. Equivalently, if the standard convention numbers quermassintegrals \(W_m\) by the dimension \(m\) of the incident geodesic plane, \(\mathcal W_j\) is a positive multiple of \(W_{d-j}\). The constant \(W_d\) is not included. We use Crofton quermassintegrals, not raw integrals of elementary symmetric curvature polynomials; those are different linear combinations in curved space. See G. Wang and C. Xia, *Isoperimetric type problems and Alexandrov–Fenchel type inequalities in the hyperbolic space*, Advances in Mathematics 259 (2014), 532–556, [DOI 10.1016/j.aim.2014.01.024](https://doi.org/10.1016/j.aim.2014.01.024), [Section 2, printed p.538](https://www.sciencedirect.com/science/article/pii/S0001870814001406/pdf#page=7), for this definition by invariant measures of incident totally geodesic planes and the distinction from curvature integrals. No curvature-integral re-indexing or Euclidean ball-dual summand relation is used in this argument.

**Theorem 1.** Let \(r>0\), \(0<a<r\). For every compact \(r\)-ball body \(K\subset\mathbb H^d\) of circumradius \(a\), and the \(r\)-spindle \(S\) of circumradius \(a\),
\[
                 \mathcal W_j(K)\ge\mathcal W_j(S),
                 \qquad 1\le j\le d.
\tag{1}
\]
Equality in any one of these inequalities is equivalent to \(K\) being congruent to \(S\). In particular both volume and boundary-area minimization are exact for all radii. The endpoint \(a=0\) is a single point; at \(a=r\) the only \(r\)-ball body is an \(r\)-ball, so the endpoint is trivial. Arbitrary negative constant sectional curvature follows by scaling lengths and the corresponding invariant measures.

The Euclidean fixed-circumradius spindle problem is posed by K. Bezdek in *Volumetric bounds for intersections of congruent balls* [arXiv:1912.05118](https://arxiv.org/abs/1912.05118), and in Bezdek–Lángi–Naszódi, *Selected topics from the theory of intersections of balls*, Discrete Applied Mathematics 382 (2026), 60–82, DOI 10.1016/j.dam.2025.11.040, [arXiv:2411.10302v2](https://arxiv.org/html/2411.10302v2), Conjecture 3.15. The literal conjecture there is Euclidean. Drach–Tatarko [arXiv:2511.11901v1](https://arxiv.org/abs/2511.11901v1) established the Euclidean mean-width endpoint and related fixed-inradius results. Their later reverse isoperimetric work [arXiv:2610.40291](https://arxiv.org/abs/2610.40291) concerns volume at fixed boundary area under a curvature condition, also in space forms, which is a distinct normalization. We use the sharp balanced spherical contact/Voronoi mechanism from the mean-width work. The earlier [Euclidean all-intrinsic-volume support sweep](https://github.com/blakestone-x/math/blob/86a1f8675260f86eb59696f789c71c699cead7ee/Geometry/BezdekDrachTatarko-BallBodies-FullSpindleConjecture-AllIntrinsicVolumes-MonotoneSupportSweep-20270101/paper.md) is the immediate conceptual antecedent, but not a theorem about geodesic balls: the present proof changes both the envelope geometry and all the local variation measures. Current source screening is specifically for the hyperbolic fixed-circumradius result, not for a first general ball-body inequality.

## 2. Hyperbolic contact geometry and a ball sweep

Use the hyperboloid model
\[
 \mathbb H^d=\{(x_0,x)\in\mathbb R^{1+d}:x_0^2-\|x\|^2=1,\ x_0>0\},
 \qquad O=(1,0).
\]
Its distance satisfies \(\cosh d(X,Y)=X_0Y_0-X_{\mathrm{sp}}\cdot Y_{\mathrm{sp}}\). Write \(p_v=(\cosh v,\sinh v\,p)\) for the point at distance \(v\) along the ray of a unit vector \(p\).

Translate the hyperbolic circumcenter of \(K\) to \(O\). The usual contact argument gives a finite set \(P\subset\mathbb S^{d-1}\), of distinct vectors, with
\[
  \{p_a:p\in P\}\subset K,\qquad
  0\in Q=\operatorname{conv}P,\qquad 2\le |P|\le d+1.
\tag{2}
\]
Indeed compactness gives actual contacts at distance \(a>0\). If all their tangent unit directions lay in a strict open halfspace, moving \(O\) slightly toward that halfspace would strictly decrease their distances; the first variation of distance and compactness, including the noncontact points, would decrease the circumradius. Thus zero lies in the convex hull, and Carathéodory gives (2).

Define
\[
 A=\bigcap_{p\in P}B(p_a,r),\qquad C=A^r.
\tag{3}
\]
This \(C\) is the \(r\)-ball convex hull of the contacts and is contained in \(K\), simply because every radius-\(r\) ball used to define \(K\) contains them. Put
\[
  \cosh b=\frac{\cosh r}{\cosh a},\quad
  c(v)=\operatorname{arcosh}(\cosh b\,\cosh v),\quad
  s(v)=r-c(v),\qquad 0\le v\le a.
\tag{4}
\]
Here \(0<b<r\), \(s(0)=r-b>0\), \(s(a)=0\), and \(s(v)>0\) on \([0,a)\). By averaging the defining inequalities for \(A\) with balanced weights from (2),
\[
                         A\subset B(O,b).
\tag{5}
\]

**Lemma 2.1.** For each \(p\in P\) and \(0\le v\le a\),
\[
                         B(p_v,s(v))\subset C.
\tag{6}
\]
**Proof.** Write \(Y=(Y_0,Y_{\mathrm{sp}})\in A\). From (5), \(Y_0\le\cosh b\), and the particular ball about \(p_a\) yields
\[
  \cosh a\,Y_0-\sinh a\,p\cdot Y_{\mathrm{sp}}\le\cosh r
                   =\cosh a\cosh b.
\]
Therefore
\[
\begin{split}
 \cosh d(p_v,Y)
 &\le \cosh v\,Y_0
       +\sinh v\,\coth a\,(\cosh b-Y_0)\\
 &\le \cosh v\,\cosh b=\cosh c(v).
\end{split}
\]
In the second inequality we used
\(\cosh v-\sinh v\coth a=\sinh(a-v)/\sinh a\ge0\).
For \(X\in B(p_v,s(v))\), the triangle inequality gives
\(d(X,Y)\le s(v)+c(v)=r\) for every \(Y\in A\). This is (6). \(\square\)

Let
\[
 D_\lambda(P)=\operatorname{conv}_{\mathbb H}
          \bigcup_{p\in P,\ 0\le v\le\lambda} B(p_v,s(v)),
             \qquad 0\le\lambda\le a,
\tag{7}
\]
where a radius-zero ball is a point, and the convex hull is geodesic. By (6), since balls in \(\mathbb H^d\) and their intersections are geodesically convex,
\[
 D_\lambda(P)\subset C\subset K,\qquad
 D_0(P)=B(O,r-b).
\tag{8}
\]
The family is nested, and continuous in the Hausdorff metric since the centers and radii depend continuously on a compact parameter interval. We identify the endpoint of the antipodal sweep exactly.

**Lemma 2.2.** If \(P=\{e,-e\}\), then \(D_a(P)\) is precisely the \(r\)-spindle joining \(e_a\) and \((-e)_a\).

**Proof.** In that case \(A\) is the intersection of the two radius-\(r\) balls about the endpoints. Its equatorial sphere at central distance \(b\), namely
\[
        T=\{(\cosh b,\sinh b\,w):w\perp e,\ \|w\|=1\},
\]
lies in \(A\), because the distance from any such equatorial point to either endpoint is \(r\). Let \(S'=T^r\). In hyperboloid coordinates \(X=(x_0,x_e e+x_\perp)\) it is
\[
            \cosh b\,x_0+\sinh b\,\|x_\perp\|\le\cosh r.
\tag{9}
\]
Thus \(C\subset S'\), and \(S'\subset B(O,a)\); the latter follows by dropping the nonnegative second term. Also \(S'\) has nonempty interior and is geodesically convex.

It is enough to show that every point of its boundary lies in one of the swept balls of (7). Choose such a point \(X\). By reflection about the equator and a rotation around the axis, assume that \(x_e\ge0\), \(x_\perp=\rho w\), \(\rho\ge0\). If \(\rho=0\), (9) with equality implies \(X=e_a\), which is included as the radius-zero endpoint. If \(\rho>0\), choose the equatorial point \(Y=(\cosh b,-\sinh b\,w)\in T\). Then \(d(X,Y)=r\). The segment \(YX\) crosses the axis at some point \(e_v\) with \(0\le v\le a\): in the hyperboloid model its interior consists of normalized positive linear combinations of \(X,Y\), so the perpendicular coordinate changes continuously from negative to positive while the axial coordinate stays nonnegative. At the crossing the ratio of the axial coordinate to the zeroth coordinate is at most \(x_e/x_0\le\tanh a\), using \(X\in B(O,a)\); hence \(v\le a\). Along this geodesic, \(d(Y,e_v)=c(v)\) by (4), so \(d(X,e_v)=r-c(v)=s(v)\). Thus \(X\in B(e_v,s(v))\). The reflection handles \(x_e<0\).

The Klein image of \(S'\) is an ordinary compact convex body, and is the convex hull of its boundary. Consequently \(S'\subset D_a(P)\subset C\subset S'\), proving equality. In particular the circumradius of this spindle is \(a\) as asserted, since it is contained in \(B(O,a)\) and contains the two points at mutual distance \(2a\). \(\square\)

## 3. The positive-derivative region of the Klein support sweep

Write \(Y=x_{\mathrm{sp}}/x_0\) for Klein coordinates, so \(\mathbb H^d\) is the open unit ball in \(\mathbb R^d\) and geodesic convexity is ordinary convexity. We write the same symbol for a hyperbolic convex body and its Klein image when using a Euclidean support function. With \(0<v<a\) and \(s=s(v)>0\), the Klein image of \(B(p_v,s)\) is an ellipsoid centered at \(\eta p\) with axial and transverse semiaxes \(A_\parallel,A_\perp\):
\[
 \begin{gathered}
    H=\cosh^2 s+\sinh^2 v,\qquad
    \eta=\frac{\cosh v\sinh v}{H},\\
    A_\parallel=\frac{\cosh s\sinh s}{H},
            \qquad A_\perp=\frac{\sinh s}{\sqrt H}.
 \end{gathered}
\tag{10}
\]
To see this, square the ball inequality
\[
    \frac{\cosh v-\sinh v\,p\cdot Y}{\sqrt{1-\|Y\|^2}}
                       \le\cosh s
\]
(which has a strictly positive numerator on the Klein ball), and complete the square in \(p\cdot Y\). The resulting ellipsoid is inside the Klein ball since the unsimplified squared inequality cannot hold on or outside its boundary. Its support function at a unit normal \(u\), with \(t=u\cdot p\), is
\[
           F(v,t)=\eta t+\sqrt{A_\perp^2
                         -(A_\perp^2-A_\parallel^2)t^2}.
\tag{11}
\]
For fixed \(v>0\) this is strictly increasing in \(t\in[-1,1]\). Indeed its derivative is bounded below by the derivative at \(t=1\), equal to
\[
  \eta-\frac{A_\perp^2-A_\parallel^2}{A_\parallel}
       =\frac{\sinh v}{H}(\cosh v-\tanh s\,\sinh v)>0.
\tag{12}
\]
At \(v=0\) the support is constant in \(t\); at \(v=a\) the ellipsoid degenerates to a point and its support is \(\tanh a\,t\). Both endpoints are continuous. Because of monotonicity,
\[
 h_\lambda(u)=h_{D_\lambda(P)}(u)
        =\max_{0\le v\le\lambda}F(v,h_Q(u)),
             \qquad 0\le h_Q(u)=\max_{p\in P}u\cdot p\le1.
\tag{13}
\]

We next identify the sign of \(\partial_v F(v,t)\) and its threshold. At the center \(p_v\), write the outward radial normal to its ball in tangent polar coordinates
\[
 T=z\,(\sinh v,\cosh v\,p)
                    +\sqrt{1-z^2}(0,w),\quad w\perp p,\ \|w\|=1.
\]
Here \(z\in[-1,1]\) is the cosine with the center velocity, which is the displayed axial unit tangent. The boundary point of the ball is \(X=\cosh s\,p_v+\sinh s\,T\), and its unit hyperbolic outer normal is
\[
 N=\sinh s\,p_v+\cosh s\,T .
\tag{14}
\]
The supporting hyperplane in Klein coordinates has equation \(N_{\mathrm{sp}}\cdot Y=N_0\), since the hyperboloid tangent condition is Lorentz orthogonality. Thus its Euclidean outer unit normal \(u\) is in the direction of \(N_{\mathrm{sp}}\). Define
\[
 \alpha=\tanh s\,\sinh v,\quad \beta=\cosh v,\quad
 U(z)=\alpha+\beta z,\quad
 D(z)=\sqrt{U(z)^2+1-z^2}.
\]
The polar relation is
\[
     t=t(z;v)=\frac{U(z)}{D(z)},\qquad
     \frac{dt}{dz}=\frac{\beta+\alpha z}{D(z)^3}>0.
\tag{15}
\]
Here \(\beta>\alpha\), so this is a smooth, strictly increasing bijection from \([-1,1]\) onto \([-1,1]\); the endpoints have \(D>0\). The transverse direction \(w\) is unchanged.

When the center travels along \(p_v\) and the radius changes at speed \(s'(v)\), the hyperbolic outward normal speed of its sphere at the displayed polar direction is
\[
                f(v,z)=z+s'(v)=z-z_0(v),
       \qquad z_0(v)=c'(v)=\frac{\cosh b\,\sinh v}{\sinh c(v)}.
\tag{16}
\]
Indeed first variation of the distance from the moving center to the moving sphere is \(s'=-z+\langle N,X'\rangle_{\mathbb H}\). The Euclidean support-function derivative at fixed outer unit normal has the same sign as this normal speed: Klein coordinates are a smooth diffeomorphism and their Euclidean boundary normal annihilates the boundary tangent space, with a positive factor on the hyperbolic outward normal. Thus \(\partial_v F(v,t)>0\) iff \(z>z_0(v)\).

For \(0<v<a\), \(0<z_0(v)<1\), because
\(\sinh^2 c(v)-\cosh^2 b\sinh^2 v=\sinh^2 b>0\).
Set \(t_v=t(z_0(v);v)\). From (15)–(16),
\[
 \frac{t_v}{\sqrt{1-t_v^2}}
   =\frac{\sinh v\,\cosh r}{\sinh b\,\cosh s(v)}.
\tag{17}
\]
Indeed \(U(z_0)=\sinh v(\tanh s+\coth c)=
\sinh v\cosh(s+c)/(\sinh c\cosh s)\), and
\(\sqrt{1-z_0^2}=\sinh b/\sinh c\). The right-hand side of (17) is strictly increasing in \(v\), since \(\sinh v\) increases and \(s(v)\) decreases. It starts from zero, and its limit at \(a\) is finite and positive, so \(0<t_v<1\) throughout \(0<v<a\).

For each fixed \(t\), \(F(v,t)\) is therefore increasing as long as \(t>t_v\), and decreasing when \(t<t_v\). It follows from (13) that its swept support derivative exists for \(0<\lambda<a\) and is
\[
        \dot h_\lambda(u)=
        \big(\partial_v F(\lambda,h_Q(u))\big)_+.
\tag{18}
\]
This derivative is uniform in \(u\) on the sphere locally in \(0<\lambda<a\): the right-hand side is jointly continuous, including at the switching set where it vanishes, and the scalar fundamental theorem of calculus gives uniform difference quotients on compact parameter subintervals. Set
\[
 U_{\lambda,p}=\{u : u\cdot p> u\cdot q\ \forall q\in P\setminus\{p\},
                                 \quad u\cdot p>t_\lambda\}.
\tag{19}
\]
On this open set, the support of \(D_\lambda(P)\) agrees locally with that of the current ball \(B(p_\lambda,s(\lambda))\), and its derivative is that of this ball. On the complement of the union of (19), its derivative is nonnegative by (18). For the antipodal pair, the only tied normals are equatorial, where \(h_Q=0\) and the derivative vanishes.

## 4. Local first variation of hyperbolic Crofton quermassintegrals

We provide the necessary nonsmooth variation statement in the Klein model, so that no assertion concerning a formal curvature derivative of nonsmooth sets is required.

The smooth manifold of totally geodesic codimension-\(j\) planes in hyperbolic space is identified in the Klein model with the usual affine codimension-\(j\) planes in \(\mathbb R^d\) meeting the open unit ball. Such a plane is parametrized by a \(j\)-dimensional Euclidean normal subspace \(E\in G(d,j)\) and its offset \(z\in E\), \(\|z\|<1\), and consists of \((z+E^\perp)\cap B\). In these smooth coordinates the positive invariant Crofton measure has a smooth positive density
\(w_j(E,z)\,dE\,dz\), where \(dE\) is the usual rotation-invariant Grassmann measure and \(dz\) Lebesgue measure on \(E\). One may use any standard invariant measure: this density assertion is simply the smooth change of local coordinates on the homogeneous space of totally geodesic planes, and invariance under rotations about \(O\) ensures compatibility of the Grassmann charts. In particular it and its relevant boundedness on a compact subregion of the unit ball do not depend on a special formula for the density. For \(j=d\), \(G(d,d)\) is one point, and the statement is just the hyperbolic volume density in Klein coordinates.

Since a plane meets the body exactly when its offset lies in the Euclidean projection to its normal subspace, for a compact convex body \(D\) in the Klein ball,
\[
 \mathcal W_j(D)=
     \int_{G(d,j)}\int_{\pi_E D} w_j(E,z)\,dz\,dE.
\tag{20}
\]
Here \(\pi_E\) denotes ordinary orthogonal projection. This is an identity for the Crofton measure of incident planes, not a Euclidean identification of hyperbolic quermassintegrals with unweighted projection volumes.

For such a body, define a finite nonnegative measure \(\nu_{j,D}\) on \(\mathbb S^{d-1}\) by
\[
 \int g\,d\nu_{j,D}
  =\int_{G(d,j)}\int_{\partial(\pi_E D)}
           g(n_E(z))\,w_j(E,z)\,d\mathcal H^{j-1}(z)\,dE,
\tag{21}
\]
where \(n_E(z)\in\mathbb S(E)\) is the outer Euclidean unit normal, defined almost everywhere on the convex boundary. For \(j=1\) the boundary of the interval consists of its two endpoints and this is counting measure with their two normals. Formula (21) is finite on any full-dimensional family contained in a compact subset of the unit ball; the projected surface areas are uniformly bounded there by the ordinary Euclidean intrinsic-volume monotonicity.

**Lemma 4.1 (Support variation).** Suppose a path of full-dimensional Klein convex bodies \(D_\lambda\) contains a fixed positive-radius Euclidean ball and is contained in a fixed compact subset of the unit Klein ball. If its support function is uniformly differentiable in \(\lambda\) with jointly continuous derivative, then
\[
        \frac{d}{d\lambda}\mathcal W_j(D_\lambda)
                         =\int \dot h_\lambda\,d\nu_{j,D_\lambda}.
\tag{22}
\]
The same local statement holds for a smoothly varying ellipsoid even if its center varies: on a sufficiently small parameter interval one can take a common interior point as the radial origin of the projected bodies.

**Proof.** We prove the weighted volume variation in each projection in (20); the derivative in the Grassmann integral is then justified by a uniform bound. With a common interior point chosen as origin, the radial function of a projected body \(M_\lambda\subset E\) is
\[
 \rho_\lambda(\theta)=\min_{\substack{u\in\mathbb S(E)\\u\cdot\theta>0}}
                               \frac{h_{M_\lambda}(u)}{u\cdot\theta}.
\]
If all bodies contain a ball of radius \(\epsilon>0\) and are contained in radius \(R<\infty\) about this origin, every minimizing denominator is at least \(\epsilon/R\). The minimization is therefore on a common compact set away from zero denominators and the radial difference quotients are uniformly bounded by a constant times the support difference quotients. At every radial boundary point with a unique outer normal \(u\), the minimizer is unique, and from uniform support differentiability the derivative of the minimum is \(\dot h_{M_\lambda}(u)/(u\cdot\theta)\). For explicit justification, upper-bound the difference using the old minimizer and lower-bound it using the new minimizer; compactness makes all limit points of new minimizers old minimizers, and uniqueness gives the limit of the two bounds. Such radial directions constitute a full-measure set because the boundary of a full-dimensional convex body has a unique normal at almost all points, and the radial map and its inverse between the boundary and the unit sphere are Lipschitz when the inner and outer radii are bounded as above. In dimension one the formula holds separately at the two endpoints.

Integrating the weighted volume in polar coordinates and using bounded convergence, its derivative is
\[
 \int_{\mathbb S(E)}
        w_j(E,\rho_\lambda\theta)\rho_\lambda^{j-1}
              \frac{\dot h_{M_\lambda}(u)}{u\cdot\theta}\,d\theta
 =\int_{\partial M_\lambda}
                w_j(E,z)\dot h_{M_\lambda}(n_E(z))\,d\mathcal H^{j-1}(z).
\]
The last equality is the ordinary area change of variables for radial graphs,
\(d\mathcal H^{j-1}=\rho^{j-1}(u\cdot\theta)^{-1}d\theta\), valid almost everywhere for the Lipschitz radial function. If the common origin was translated, its only effect is to translate the weight's argument and the support functions by a fixed linear form, leaving the derivative formula unchanged. In (20) for the swept bodies all *original* projections contain the same origin-centered ball, the same outer bound away from the Klein surface, and the same uniform derivative bounds. Smooth weights and compactness of the Grassmann manifold give an integrable common bound for the derivative. Integrating yields (22). \(\square\)

**Lemma 4.2 (Locality against a smooth ball).** If the support function of a full-dimensional Klein convex body \(D\) agrees on an open set \(U\) of unit directions with that of the Klein ellipsoid \(L\) corresponding to a geodesic ball, then
\[
                          \nu_{j,D}|_U=\nu_{j,L}|_U.
\tag{23}
\]
**Proof.** For each \(E\), support functions of the two projections agree on the open set \(U\cap\mathbb S(E)\). The exposed faces for these normals are identical, since the subdifferential of the homogeneous convex support function is locally determined. The projected ellipsoid is still a full-dimensional smooth strictly convex ellipsoid. Its support point map is smooth and injective on normals. Thus, for normals in this open set, the boundary points of the projection of \(D\) agree with those of the projected ellipsoid, and have the same unique normals. For the uniqueness assertion, if the point had another different normal, the spherical normal cone joining the two would contain nearby distinct normals in the open set with the same support point, contradicting injectivity for the ellipsoid. In one-dimensional projections the endpoint statement is immediate. The boundary parts corresponding to any Borel subset of \(U\cap\mathbb S(E)\) are consequently identical with identical normals and weight values in (21). Integrate over \(E\) to obtain (23). \(\square\)

**Lemma 4.3 (Ball variation measure in geometric normal coordinates).** For a geodesic ball of radius \(s>0\), the Crofton first variation under any prescribed smooth hyperbolic outward normal speed \(f\) along its boundary is
\[
               \gamma_{d,j}(s)\int_{\partial B_{\mathbb H}(s)}
                                               f\,dA_{\mathbb H},
                    \qquad \gamma_{d,j}(s)>0.
\tag{24}
\]
The scalar depends only on \(d,j,s\), not the center or its placement. Moreover the corresponding localized identity holds for any Borel portion of the sphere's normal directions.

**Proof.** For clarity this follows directly from (20)–(22) and invariance, without using a special curvature normalization. At a fixed smooth geodesic ball, any smooth normal speed \(f\) can be realized by a sufficiently small smooth boundary deformation whose Klein body remains strictly convex: start with the smooth positive-curvature Klein ellipsoid and perturb in \(C^2\) by a small parameter along the prescribed smooth normal speed. The derivative of its support is a pointwise positive smooth multiple of \(f\), as the Euclidean support normal annihilates tangential velocities and is positive on the hyperbolic outward normal. Hence (22) defines a finite positive linear functional of \(f\). The geodesic ball is invariant under rotations around its own center; by invariance of the Crofton functional, its derivative functional is invariant under this rotation group acting transitively on the sphere. The unique rotation-invariant finite measure on the sphere is a scalar multiple of its area measure, so the functional has the form (24). Its constant is strictly positive: expand the ball at unit normal speed \(f=1\); the support-function derivative is positive at every Euclidean normal and the measure (21) has positive mass. An ambient hyperbolic isometry mapping balls of the same radius identifies their variation measures, proving center independence. The measure identity, established for smooth test functions, extends by density to continuous functions and then identifies the finite Borel measures. It therefore holds under restriction to any Borel set of normals, as claimed. \(\square\)

In particular every convention for positive normalizations of Crofton quermassintegrals only changes the common positive scalar in (24). For the proof below it is unnecessary to express \(\gamma_{d,j}\) using curvature polynomials.

## 5. All indices: monotonicity of the moving-patch density

Apply (22) to the swept family (7) on \(0<\lambda<a\); the common ball and outer compactness hypotheses follow from (8), and (18) gives the uniform derivative. In the variation integral, discard the nonnegative contribution outside the disjoint open sets \(U_{\lambda,p}\) of (19). On each such set, replace the measure by that of the current ball \(B(p_\lambda,s)\) using (23), and replace the support derivative by that of this ball. Lemma 4.3 identifies the integral as a positive common factor times the integral of the hyperbolic normal speed \(z-z_0\) in geometric polar directions around that ball center.

Express it instead in ordinary Euclidean sphere directions \(u\) as in (15). In center polar coordinates \((z,w)\) the sphere area element is
\[
                    dA_{\mathbb H}=(\sinh s)^{d-1}
                          (1-z^2)^{(d-3)/2}\,dz\,d\sigma_{d-2}(w).
\]
In Euclidean normal coordinates \((t,w)\) the usual unit-sphere area element is
\((1-t^2)^{(d-3)/2}\,dt\,d\sigma_{d-2}(w)\). Since
\(1-t^2=(1-z^2)/D(z)^2\) and \(dt/dz=(\beta+\alpha z)/D(z)^3\), their Jacobian ratio is
\[
  \frac{(1-z^2)^{(d-3)/2}\,dz}
       {(1-t^2)^{(d-3)/2}\,dt}
                       =\frac{D(z)^d}{\beta+\alpha z}.
\tag{25}
\]
The formula holds off the two poles, which have surface measure zero; it also covers \(d=2\) with \(\mathbb S^0\) counting measure. It extends continuously to the endpoint cosines by the displayed expression.

Define the scalar weight (with the polar relation \(z=z(t;\lambda)\) from (15))
\[
 g_\lambda(t)=
 \gamma_{d,j}(s)(\sinh s)^{d-1}\,
             (z-z_0)_+\frac{D(z)^d}{\beta+\alpha z}.
\tag{26}
\]
It is zero for \(t\le t_\lambda\), positive for \(t>t_\lambda\), and is strictly increasing on \((t_\lambda,1]\). To see the last assertion, on \(z>z_0\ge0\), the factor
\((z-z_0)/(\beta+\alpha z)\) has derivative
\((\beta+\alpha z_0)/(\beta+\alpha z)^2>0\). Further
\[
        D(z)^2=1+\alpha^2+2\alpha\beta z+(\beta^2-1)z^2
\]
is nondecreasing in \(z\ge0\), since \(\alpha\ge0,\beta\ge1\). The other factors are positive constants and \(z(t;\lambda)\) is strictly increasing. This is where the hyperbolic sign is decisive.

Distinct \(p\)'s have tied projections only on a finite union of spherical great hyperspheres, of ordinary area measure zero. Therefore the preceding localization and (26) give
\[
 \frac{d}{d\lambda}\mathcal W_j(D_\lambda(P))
           \ge \int_{\mathbb S^{d-1}}
                        g_\lambda(h_Q(u))\,d\sigma(u),
                         \qquad 0<\lambda<a.
\tag{27}
\]
For the antipodal pair \(I=\{e,-e\}\), this is exactly an equality:
the tied normals are equatorial, with \(h_I=0\le t_\lambda\), where the support derivative is zero. On normals with unique winner but outside the active moving patch it is also zero by (18). There is no discarded positive mass, even if one of the first-variation measures puts mass on a switching or tied set. Consequently
\[
 \frac{d}{d\lambda}\mathcal W_j(D_\lambda(I))
             =\int_{\mathbb S^{d-1}}
                           g_\lambda(|u\cdot e|)\,d\sigma(u).
\tag{28}
\]
This step does not assume absolute continuity of the first-variation measure of an arbitrary swept body: singular contributions were either retained on exact smooth patches or discarded with their correct nonnegative sign in (27), while in (28) the speed vanishes on the entire remainder.

## 6. Balanced spherical comparison and completion

The ordinary spherical measure comparison needed in (27) is independent of hyperbolic geometry. For completeness, for a finite balanced \(P\) it is
\[
 \sigma\{u:h_Q(u)>t\}\ge \sigma\{u:|u\cdot e|>t\},
                          \qquad 0<t<1.
\tag{29}
\]
If \(|P|\ge3\), the inequality is strict at every such \(t\).

Here is the proof (the radial Voronoi mechanism of Drach–Tatarko). The spherical Voronoi cell of \(p\) is defined by \(u\cdot p\ge u\cdot q\) for all \(q\in P\). Because \(0\in Q\), it is contained in the hemisphere with pole \(p\). Parametrize the hemisphere by \(u=\cos\theta\,p+\sin\theta\,w\) with \(w\perp p\), \(0\le\theta\le\pi/2\). Each defining inequality cuts out an initial radial interval, since
\((1-p\cdot q)\cos\theta-(w\cdot q)\sin\theta\ge0\).
Thus the cell along this meridian is \([0,\ell]\) with \(0<\ell\le\pi/2\); the positive lower length holds because the other points are distinct. Let \(G(\theta)=\int_0^\theta\sin^{d-2}t\,dt\). For a cap threshold \(t\in(0,1)\), the fraction of the measure on this interval with cosine \(>t\) is
\[
       \frac{G(\min\{\arccos t,\ell\})}{G(\ell)}
                \ge \frac{G(\arccos t)}{G(\pi/2)},
\]
strict whenever \(\ell<\pi/2\). Weight by the interval measure and sum over meridians and cells. An antipodal pair gives two full hemispheres and attains the right-hand side exactly. Three or more cells cannot all be hemispheres up to null sets, since their interiors partition the sphere up to tie sets of area zero; at least one has a positive-measure set of shortened radial intervals, giving strictness as claimed. The \(d=2\) two-meridian convention gives the same argument.

The nonnegative nondecreasing scalar weight (26) is continuous, zero on \([0,t_\lambda]\) and strictly increasing above \(t_\lambda<1\). Applying (29) through the usual layer-cake identity for such a scalar weight, we have
\[
       \int g_\lambda(h_Q(u))\,d\sigma(u)
            \ge \int g_\lambda(|u\cdot e|)\,d\sigma(u)
\tag{30}
\]
with strictness for \(|P|\ge3\). One can see strictness directly by integrating the positive-measure range of levels of \(g_\lambda\) on \((t_\lambda,1)\); the corresponding cosine thresholds there lie in \((0,1)\), where (29) is strict.

From (27)–(30),
\[
       \frac{d}{d\lambda}\mathcal W_j(D_\lambda(P))
          \ge \frac{d}{d\lambda}\mathcal W_j(D_\lambda(I))
                 \qquad (0<\lambda<a),
\tag{31}
\]
strict if \(|P|\ge3\). Both paths start at the identical ball \(D_0=B(O,r-b)\). The two functions are continuous on \([0,a]\) and differentiable on \((0,a)\) by (20), (22) and the Hausdorff continuity of the paths. Continuity of (20) follows from convergence of the projections in Hausdorff distance and their uniformly bounded weights on the common compact Klein region; boundaries of full-dimensional convex bodies have zero projected Lebesgue measure. Therefore the elementary monotonicity theorem for differentiable functions, followed by endpoint continuity, gives
\[
                 \mathcal W_j(D_a(P))
                            \ge\mathcal W_j(D_a(I)).
\tag{32}
\]
If \(|P|\ge3\) it is strict: the continuous difference is strictly increasing at all interior parameters and starts at zero, so is positive at every positive interior parameter and remains so at \(a\).

Finally (8), Lemma 2.2 and monotonicity of the Crofton incidence functional imply
\[
           \mathcal W_j(K)\ge\mathcal W_j(D_a(P))
                              \ge\mathcal W_j(S).
\tag{33}
\]
If \(|P|\ge3\), strictness was just proved. If \(|P|=2\), balance makes it an antipodal pair. Then \(K\) contains its spindle, and equality in a Crofton quermassintegral forces the two full-dimensional convex bodies to coincide. To verify strict monotonicity for proper inclusion, use (20): if two nested full-dimensional Klein bodies are unequal, their Euclidean support difference is positive on a nonempty open set of unit directions. For a positive-Grassmann-measure set of \(j\)-subspaces intersecting that open set, the projected bodies are properly nested and full-dimensional in that subspace. Their weighted volumes differ strictly, since the weight is positive and proper nested convex bodies have a volume difference of positive measure. Integrate. The case \(j=d\) is the same assertion for volume. This proves the equality characterization.

At \(a=r\), (5) becomes \(A=\{O\}\) because \(\cosh b=1\), and the inclusion \(A^r=B(O,r)\subset K\subset B(O,r)\) gives the stated trivial endpoint. At \(a=0\) the body is a point. The proof therefore covers the full parameter interval and completes Theorem 1. \(\square\)

## 7. Scope and distinction from the spherical case

The preceding argument establishes the whole family of **hyperbolic Crofton quermassintegrals**, not merely hyperbolic volume. The first-variation mechanism is a consequence of the positive smooth Crofton density on the manifold of planes and does not assert that hyperbolic quermassintegrals are Euclidean mixed volumes. In particular it does not require the Euclidean identity \(K+(-K^r)=rB\), which is unavailable in that form in the hyperbolic setting. The real geometric inputs are the hyperboloid cosine law, the exact antipodal spindle sweep, the sign-monotone normal reparametrization and the spherical contact comparison.

This paper itself makes no full spherical-space claim. The separate [spherical companion](../Bezdek-SphericalBallBodies-FullSpindleCroftonQuermassintegrals-IntegratedSupportSweep-20270101/paper.md) establishes the positive-curvature analogue by an integrated support sweep. In a spherical gnomonic analogue the normal reparametrization replaces the positive coefficient \(\alpha=\tanh s\,\sinh v\) by a negative one, and the Jacobian factor \(D(z)^d\) can decrease rather than increase on the active range. Consequently the key monotonicity in (26) is not automatic in positive curvature, and the present proof must not be presented as a space-form-independent argument. Nor does it address the different fixed-inradius intermediate-index lens conjecture.

## References and final gate

- Bezdek, *Volumetric bounds for intersections of congruent balls*, arXiv:1912.05118 (Euclidean).
- Bezdek–Lángi–Naszódi, *Selected topics from the theory of intersections of balls*, Discrete Applied Mathematics 382 (2026), 60–82, DOI 10.1016/j.dam.2025.11.040, arXiv:2411.10302v2, Conjecture 3.15 (Euclidean).
- Drach–Tatarko, *A solution to Bezdek's conjecture*, arXiv:2511.11901v1 (mean-width and Voronoi-contact mechanism); arXiv:2610.40291 (fixed boundary-area reverse inequality).
- G. Wang and C. Xia, *Isoperimetric type problems and Alexandrov–Fenchel type inequalities in the hyperbolic space*, Advances in Mathematics 259 (2014), 532–556, DOI 10.1016/j.aim.2014.01.024, Section 2, printed p.538; and L. A. Santaló, *Integral Geometry and Geometric Probability*, Part IV, as cited there, for the invariant measures on totally geodesic planes. The Crofton definition is used here directly in (20).
- Prior Euclidean full spindle manuscript, *The full spindle conjecture: every intrinsic volume at every circumradius* (support sweep antecedent), [Immutable manuscript](https://github.com/blakestone-x/math/blob/86a1f8675260f86eb59696f789c71c699cead7ee/Geometry/BezdekDrachTatarko-BallBodies-FullSpindleConjecture-AllIntrinsicVolumes-MonotoneSupportSweep-20270101/paper.md).
- Standard Euclidean convexity facts: support functions, radial graphs and their area Jacobian, uniqueness of outer normal almost everywhere for full-dimensional convex bodies, and the Hausdorff continuity of ordinary projection volumes, as in Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, second expanded edition (2014).

The statement here concerns the full hyperbolic fixed-circumradius analogue, not the literal Euclidean Conjecture 3.15. The separate spherical theorem has its own proof.
