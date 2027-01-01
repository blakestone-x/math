# Spherical spindle extremality at fixed circumradius: an integrated support sweep

Blake Stone — January 1, 2027

## Abstract

We establish the spherical counterpart of the fixed-circumradius spindle extremality theorem for every Crofton quermassintegral: among intersections of geodesic balls of a common radius strictly less than a hemisphere, with prescribed smaller circumradius, the spherical spindle uniquely minimizes all nonconstant Crofton intrinsic-volume functionals. The proof is not the pointwise hyperbolic derivative argument, whose key sign changes in positive curvature. Instead we integrate across the increasing branch of an explicit support-function sweep. The spherical normal Jacobian and the radius derivative of the geodesic-ball Crofton functional cancel to an exact scalar density. After changing the sweep variable to its attained support value, this accumulated density is increasing with the contact cosine, for every index. A sharp balanced spherical Voronoi comparison then gives the result. Together with the hyperbolic and Euclidean companion theorems this proves the fixed-circumradius spindle extremality in all three constant-curvature settings, with the natural subhemisphere restriction in positive curvature.

## 1. Statement and conventions

Work on the unit round sphere \(\mathbb S^d\), \(d\ge2\), with its geodesic distance. Let \(0<a<r<\pi/2\). An \(r\)-ball body is a nonempty compact intersection of closed geodesic balls of radius \(r\). For a compact set \(E\), let \(E^r=\{y:E\subseteq B(y,r)\}\); the \(r\)-ball convex hull of \(E\) is \(E^{rr}\). The \(r\)-spindle of circumradius \(a\) is the \(r\)-ball convex hull of a pair of geodesic distance \(2a\).

For \(j=1,\ldots,d\), define \(\mathcal W_j(K)\) to be the rotation-invariant Crofton measure of the totally geodesic great \((d-j)\)-subspheres that meet \(K\), with any positive fixed standard normalization. We may take the probability Haar measure on the Grassmann space of corresponding \((d-j+1)\)-subspaces of \(\mathbb R^{d+1}\). With the conventional indexing by dimension of the incident plane, this is a positive multiple of \(W_{d-j}\). For \(j=d\), the incident great zero-sphere is a pair of antipodes; a convex body in an open hemisphere cannot contain both, so the incidence measure is a positive constant times its spherical volume. For \(j=d-1\), the incidence measure is proportional to spherical boundary area by Crofton. The other indices are the nonconstant spherical Crofton quermassintegrals, not uncorrected integrals of elementary symmetric curvature polynomials. The distinction between these notions in curved spaces matters. We use the Crofton measure directly.

**Theorem 1.** If \(K\) is an \(r\)-ball body in \(\mathbb S^d\) of circumradius \(a\), and \(S\) is the \(r\)-spindle of circumradius \(a\), then
\[
                       \mathcal W_j(K)\ge \mathcal W_j(S),
                      \qquad 1\le j\le d.
\tag{1}
\]
Equality in any one of these inequalities holds if and only if \(K\) is congruent to \(S\). The proof treats every \(0<a<r<\pi/2\); at the limiting parameter \(a=r<\pi/2\), the only such ball body is the radius-\(r\) ball, as noted below. The parameter \(a=0\) consists of a point. Rescaling proves the corresponding result in positive constant curvature whenever the generating radius is less than the hemisphere radius. There is no claim for balls of radius greater than or equal to a hemisphere.

**Scope.** The fixed-circumradius spindle conjecture in Bezdek–Lángi–Naszódi, *Selected topics from the theory of intersections of balls*, Discrete Applied Mathematics 382 (2026), 60–82, DOI 10.1016/j.dam.2025.11.040, [arXiv:2411.10302v2](https://arxiv.org/html/2411.10302v2), Conjecture 3.15, literally concerns Euclidean space. Earlier mean-width work by Drach–Tatarko, *A solution to Bezdek's conjecture*, [arXiv:2511.11901](https://arxiv.org/abs/2511.11901), is Euclidean, as is Bezdek's original fixed-circumradius volume result [arXiv:1912.05118](https://arxiv.org/abs/1912.05118). The later reverse isoperimetric theorem in all space forms by Drach–Tatarko [arXiv:2610.40291](https://arxiv.org/abs/2610.40291) minimizes volume at fixed boundary area, a different normalization. Our [Euclidean support-sweep theorem](https://github.com/blakestone-x/math/blob/86a1f8675260f86eb59696f789c71c699cead7ee/Geometry/BezdekDrachTatarko-BallBodies-FullSpindleConjecture-AllIntrinsicVolumes-MonotoneSupportSweep-20270101/paper.md) and [hyperbolic support-sweep companion](../Bezdek-HyperbolicBallBodies-FullSpindleCroftonQuermassintegrals-FixedCircumradius-20270101/paper.md) address the corresponding fixed-circumradius spindle inequalities. This paper proves the spherical analogue without pretending that the original Euclidean conjecture was formulated on the sphere. We credit the balanced Voronoi radial comparison from the mean-width work and distinguish the genuinely new positive-curvature integrated variation mechanism.

## 2. Spherical geometry of contacts and the exact antipodal sweep

Choose the circumcenter \(O=(1,0)\in\mathbb S^d\subset\mathbb R^{1+d}\). Write \(p_v=(\cos v,\sin v\,p)\) for the point on the geodesic contact ray labeled by \(p\in\mathbb S^{d-1}\). The usual smallest-enclosing-ball contact argument yields distinct points \(P\subset\mathbb S^{d-1}\), with \(2\le |P|\le d+1\), such that
\[
   \{p_a:p\in P\}\subset K,
                  \quad 0\in Q=\operatorname{conv}P.
\tag{2}
\]
The fact that the contacts are balanced follows by the first variation of the distance under motion of the center: if their tangent unit directions were all strictly separated from zero, moving the center in a separating direction would decrease the maximum distance, using compactness for the points away from the contact set. The distance \(a\) is strictly below \(\pi/2\), so the contact directions and these variations are well-defined. Carathéodory gives the finite set.

Define
\[
 A=\bigcap_{p\in P} B(p_a,r),\qquad C=A^r\subset K,\qquad
 \cos b=\frac{\cos r}{\cos a},\qquad
 c(v)=\arccos(\cos b\cos v),\quad s(v)=r-c(v),\quad 0\le v\le a.
\tag{3}
\]
Since \(0<a<r<\pi/2\), \(0<b<r\), \(s(0)=r-b>0\), \(s(a)=0\), and \(s(v)>0\) for \(v<a\). The inclusion \(C\subset K\) follows from the definition of ball convex hull, because every ball defining \(K\) contains the contacts. For a point \(Y=(Y_0,Y_{\mathrm{sp}})\in A\), the ball inequalities read
\[
                  \cos a\,Y_0+\sin a\, p\cdot Y_{\mathrm{sp}}\ge\cos r
                            \qquad(p\in P).
\]
Average them with balanced contact weights. Then \(Y_0\ge\cos b>0\), i.e.
\[
                              A\subset B(O,b).
\tag{4}
\]

**Lemma 2.1.** For every \(p\in P\) and \(0\le v\le a\), \(B(p_v,s(v))\subseteq C\).

**Proof.** From the particular ball inequality at \(p\), we have \(p\cdot Y_{\mathrm{sp}}\ge\cot a(\cos b-Y_0)\). Thus
\[
\begin{split}
 \cos d(p_v,Y)&=\cos v\,Y_0+\sin v\,p\cdot Y_{\mathrm{sp}}\\
 &\ge\cos v\,Y_0+\sin v\,\cot a\,(\cos b-Y_0)\\
 &\ge\cos v\cos b=\cos c(v).
\end{split}
\]
The second coefficient of \(Y_0\) is nonnegative because
\(\cos v-\sin v\cot a=\sin(a-v)/\sin a\ge0\). We used (4). Thus \(d(p_v,Y)\le c(v)\), and for any point in \(B(p_v,s(v))\) its distance to \(Y\) is at most \(s(v)+c(v)=r\), by the triangle inequality. This holds for all \(Y\in A\) and proves the lemma. \(\square\)

For \(0\le\lambda\le a\), form the nested family
\[
 D_\lambda(P)=\operatorname{conv}_{\mathbb S}
                   \bigcup_{p\in P,\ 0\le v\le\lambda} B(p_v,s(v)).
\tag{5}
\]
Every member lies in \(C\subset K\), since the generating balls of radius \(r<\pi/2\) and their intersections are geodesically convex. All bodies in (5) contain the common ball \(B(O,r-b)\) and lie in the central ball \(B(O,a)\), hence in the open hemisphere about \(O\). To see the latter also directly for \(C\), a central ball of radius \(a<r<\pi/2\) is an \(r\)-ball body: take all radius-\(r\) balls centered at distance \(r-a\) from \(O\). Every point in \(B(O,a)\) lies in all of them by the triangle inequality. If \(X\notin B(O,a)\) has \(d(O,X)\le\pi-r+a\), choose the center a distance \(r-a\) from \(O\) in the opposite tangent direction; then its distance to \(X\) is \(d(O,X)+r-a>r\). If \(d(O,X)>\pi-r+a\), that same choice gives the circular shorter distance \(2\pi-(d(O,X)+r-a)\ge\pi-r+a>r\), since \(r<\pi/2\). At the antipode any center works. Thus the central ball is precisely that intersection, so the ball convex hull of contacts lies inside it. (The assumed inclusion in \(K\) gives this bound in any event.) In the gnomonic model these are ordinary convex bodies and (5) is a Hausdorff-continuous path, by continuity of the centers and radii and compactness of the parameter interval.

**Lemma 2.2 (Antipodal endpoint).** If \(I=\{e,-e\}\), then \(D_a(I)\) equals the spherical \(r\)-spindle with endpoints \(e_a,(-e)_a\).

**Proof.** The equatorial sphere
\[
      T=\{(\cos b,\sin b\,w):w\perp e,\ \|w\|=1\}
\]
is in the lens \(A=B(e_a,r)\cap B((-e)_a,r)\), since both distances are \(r\). Its ball-dual \(S'=T^r\) has the spherical description
\[
                   \cos b\,x_0-\sin b\,\|x_\perp\|\ge\cos r,
\tag{6}
\]
where the axial coordinate is along \(e\). Consequently \(C\subset S'\subset B(O,a)\), and \(S'\) is a geodesically convex body in the open hemisphere.

For a boundary point \(X\) of \(S'\), by reflection and rotation write \(x_e\ge0\), \(x_\perp=\zeta w\) with \(\zeta\ge0\). If \(\zeta=0\), then equality in (6) gives \(X=e_a\), a swept endpoint. Otherwise let \(Y=(\cos b,-\sin b\,w)\) be the opposite equatorial point. The distance \(d(X,Y)=r\). Their shorter geodesic consists of normalized positive linear combinations of \(X,Y\) and crosses the axis at \(e_v\) for some \(0\le v\le a\): the perpendicular coordinate changes sign, the axial coordinate stays nonnegative, and the ratio of the axial to zeroth coordinate at the crossing is at most \(x_e/x_0\le\tan a\). Thus \(d(Y,e_v)=c(v)\) by (3), and along this geodesic \(d(e_v,X)=r-c(v)=s(v)\). Hence \(X\in B(e_v,s(v))\). Reflection gives all boundary points. Since in the open hemisphere a convex body is the convex hull of its boundary (via gnomonic coordinates), we obtain \(S'\subset D_a(I)\subset C\subset S'\). Equality proves the lemma. \(\square\)

## 3. The gnomonic support sweep, its exact active branch and center polar coordinates

In the hemisphere about \(O\), write \(Y=x_{\mathrm{sp}}/x_0\in\mathbb R^d\) for gnomonic coordinates. Geodesic convex hulls are Euclidean convex hulls. For the ball centered at \(p_v\) of radius \(s=s(v)>0\), \(0<v<a\), one has \(v+s<r<\pi/2\), since \(c(v)>v\) in (3). Its gnomonic image is an ellipsoid with center \(\eta p\), axial semiaxis \(A_\parallel\) and transverse semiaxis \(A_\perp\), where
\[
 H=\cos^2 s-\sin^2 v>0,\qquad
 \eta=\frac{\cos v\sin v}{H},\quad
 A_\parallel=\frac{\cos s\sin s}{H},\quad
 A_\perp=\frac{\sin s}{\sqrt H}.
\tag{7}
\]
Indeed the inequality
\((\cos v+\sin v\,p\cdot Y)/\sqrt{1+\|Y\|^2}\ge\cos s\)
squares to this ellipsoid by completing the axial square. The entire ellipsoid is on the positive-numerator side: the numerator cannot vanish on any point of the squared ellipsoid because the constant \(\cos^2s>0\), and at its center the numerator is positive. The gnomonic image is therefore exactly the claimed ellipsoid.

Its Euclidean support at a unit normal \(u\), \(t=u\cdot p\), is
\[
             F(v,t)=\eta t+\sqrt{A_\perp^2+
                               (A_\parallel^2-A_\perp^2)t^2}.
\tag{8}
\]
This is strictly increasing in \(t\in[-1,1]\) for \(0<v<a\). In fact the derivative of the square-root term is increasing, and the smallest derivative of (8) is at \(t=-1\), where
\[
   \eta-\frac{A_\parallel^2-A_\perp^2}{A_\parallel}
          =\frac{\sin v}{H}(\cos v-\tan s\,\sin v)>0
\]
because \(v+s<\pi/2\). At \(v=0\) the support is constant \(h_0=\tan(r-b)>0\); at \(v=a\) it is the point support \(\tan a\,t\). These are continuous endpoints. Thus the support of (5) is
\[
 h_\lambda(u)=\max_{0\le v\le\lambda}F(v,h_Q(u)),
              \qquad 0\le h_Q(u)=\max_{p\in P}u\cdot p\le1.
\tag{9}
\]

At \(p_v\), write the initial radial polar direction of a sphere point as
\[
       T=z(-\sin v,\cos v\,p)+\sqrt{1-z^2}(0,w),
                    \qquad w\perp p,\quad \|w\|=1 .
\]
Here \(z\) is the cosine with the center velocity, an axial unit tangent. The boundary point and its outward unit spherical normal are respectively
\[
           X=\cos s\,p_v+\sin s\,T,\qquad
           N=-\sin s\,p_v+\cos s\,T .
\tag{10}
\]
In gnomonic coordinates the supporting plane is
\(N_{\mathrm{sp}}\cdot Y=-N_0\), so its Euclidean outer unit normal is parallel to \(N_{\mathrm{sp}}\). Put
\[
 \alpha=-\tan s\,\sin v,\quad \beta=\cos v,\quad
 U(z)=\alpha+\beta z,\quad D(z)=\sqrt{U(z)^2+1-z^2}.
\]
The Euclidean support cosine and its derivative are
\[
         t=\frac{U(z)}{D(z)},\qquad
         \frac{dt}{dz}=\frac{\beta+\alpha z}{D(z)^3}>0.
\tag{11}
\]
Here \(\beta>|\alpha|\) by \(v+s<\pi/2\), so the relation is a smooth increasing bijection of \([-1,1]\), and the transverse direction remains \(w\).

The spherical outward normal speed of the moving ball is
\[
      f(v,z)=z+s'(v)=z-z_0(v),
             \qquad z_0(v)=c'(v)=\frac{\cos b\sin v}{\sin c(v)}.
\tag{12}
\]
This is the first variation of distance from the moving center to the moving sphere, exactly as usual for geodesic balls: \(s'=-z+\langle X',N\rangle\). Since the geodesic distances \(s\) are \(<\pi/2\), there are no cut-locus problems. The derivative \(\partial_vF\) has the same sign as this speed, because Euclidean support displacement is a positive smooth multiple of spherical normal displacement. An explicit conversion, to be used below, is given in (17).

For \(0<v<a\), \(0<z_0(v)<1\), because
\(\sin^2 c(v)-\cos^2 b\sin^2 v=\sin^2 b>0\). The corresponding Euclidean threshold is \(t_v=t(z_0(v);v)\). Directly from (11)–(12),
\[
              \frac{t_v}{\sqrt{1-t_v^2}}
                    =\frac{\sin v\,\cos r}{\sin b\,\cos s(v)}.
\tag{13}
\]
Indeed \(U(z_0)=\sin v(\cot c-\tan s)=
\sin v\cos r/(\sin c\cos s)\), and \(\sqrt{1-z_0^2}=\sin b/\sin c\). The right-hand side is strictly increasing on \(0<v<a\): its logarithmic derivative is
\(\cot v+\tan s\,s'(v)=\cot v-\tan s\,c'(v)>0\), since \(c'<1\) and \(v+s<\pi/2\) implies \(\cot v>\tan s\). It starts from zero and has finite value at \(a\), so \(0<t_v<1\).

Hence for each fixed cosine \(t\), \(F(v,t)\) rises until the threshold \(t_v\) reaches \(t\), then decreases. The maximum over \(0\le v\le a\) is attained uniquely at \(v_*(t)\) for all \(0<t<1\); specifically \(v_*(t)=a\) if \(t\ge t_a\), and otherwise it is the unique solution of \(t_v=t\). This also defines the endpoints \(v_*(0)=0,\ v_*(1)=a\). The map \(t\mapsto v_*(t)\) is nondecreasing. In particular the swept support derivative for \(0<\lambda<a\) is the uniform derivative
\[
                \dot h_\lambda(u)=
                   (\partial_vF(\lambda,h_Q(u)))_+.
\tag{14}
\]
Indeed the scalar derivative is positive on the rising branch, vanishes after the maximum is saturated, and is continuous when the threshold is crossed; joint continuity and integration in the parameter prove uniform difference quotients on the unit sphere on compact parameter subintervals.

For each \(p\in P\), define the open active patch of Euclidean normals
\[
 U_{\lambda,p}=\{u:u\cdot p>u\cdot q\ \forall q\ne p,\quad u\cdot p>t_\lambda\}.
\tag{15}
\]
On this patch the support of \(D_\lambda(P)\) agrees locally with the support of the current ball \(B(p_\lambda,s(\lambda))\) and its derivative agrees with that of the current ball. On all other normals the support derivative is still nonnegative. For the antipodal pair the tied normals are equatorial, where the derivative vanishes by \(h_Q=0\). No smoothness of the swept bodies themselves is asserted.

## 4. Crofton variation in a hemisphere

We need the local support first variation for all spherical Crofton functionals, including nonsmooth convex bodies. The following elementary construction is identical in form to the hyperbolic companion's weighted projection proof; we include its details in the spherical setting.

The Haar measure on the Grassmann manifold \(G(d+1,d-j+1)\) parametrizes great subspheres of dimension \(d-j\). The subspheres that meet the open hemisphere about \(O\) are identified in gnomonic coordinates with all Euclidean affine \((d-j)\)-planes in \(\mathbb R^d\), with the exceptional subspaces contained in the equator discarded (they meet none of our bodies). A plane is specified by its normal Euclidean \(j\)-subspace \(E\in G(d,j)\) and its offset \(x\in E\). Haar measure in these smooth coordinates is \(w_j(E,x)\,dE\,dx\), with a smooth positive weight; this follows from the smooth change of coordinates on the open part of the Grassmann manifold and the usual invariant smooth volume element. Here \(dE\) is the standard rotation-invariant Grassmann measure and \(dx\) is Lebesgue measure on \(E\). For \(j=d\), this is just the pushforward of spherical area on antipodal pairs restricted to the hemisphere, proportional to spherical volume. A plane meets a body precisely when its offset belongs to its Euclidean projection. Thus for each compact convex gnomonic body \(D\),
\[
 \begin{split}
 \mathcal W_j(D)&=\int_{G(d,j)}\int_{\pi_E D}w_j(E,x)\,dx\,dE,\\
 \int g\,d\nu_{j,D}
   &=\int_{G(d,j)}\int_{\partial(\pi_E D)}
      g(n_E(x))\,w_j(E,x)\,d\mathcal H^{j-1}(x)\,dE.
 \end{split}
\tag{16}
\]
The first line is the incidence identity; the second defines a finite nonnegative variation measure on the Euclidean unit sphere. The normal \(n_E\) exists at almost all boundary points; for \(j=1\) use the two interval endpoints with their two outward normals. All relevant bodies are uniformly bounded in the gnomonic chart, so weights and Euclidean projection boundary areas are uniformly bounded.

**Variation.** If \(D_\lambda\) is a Hausdorff-continuous convex path with uniformly differentiable support function and jointly continuous derivative on an interior parameter interval, and contains a common positive-radius ball, then
\(\frac d{d\lambda}\mathcal W_j(D_\lambda)=\int\dot h_\lambda\,d\nu_{j,D_\lambda}\).
Here is a direct proof. In a projection \(M_\lambda=\pi_E D_\lambda\), translate a common inner point to zero, and use the polar function
\[
       \rho_\lambda(\theta)
          =\min_{u\cdot\theta>0} \frac{h_{M_\lambda}(u)}{u\cdot\theta}.
\]
All minimizing denominators have a positive common lower bound, by the inner and outer radii. At almost every radial direction, the boundary point has a unique normal \(u\) and hence a unique minimizing direction. Uniform support differentiability and compactness of the directions in the minimum imply \(\rho'=\dot h(u)/(u\cdot\theta)\), by using the old and new minimizers to sandwich the difference quotient. The exceptional set is null: a convex boundary has a normal almost everywhere and the radial map between it and the sphere is Lipschitz with Lipschitz inverse under the radius bounds. Uniform support bounds also give a uniform bound on the radial difference quotient. Differentiate the weighted volume in polar coordinates and use the radial area element \(d\mathcal H^{j-1}=\rho^{j-1}/(u\cdot\theta)\,d\theta\); the derivative is exactly the weighted boundary integral in (16). The differentiations and Grassmann integration are justified by bounded convergence from the uniform radii, support derivative bounds and weights on a compact region. A varying smooth ellipsoid also has a common interior point locally in its parameter, so the same statement holds locally there.

**Locality.** If \(h_D=h_L\) on an open set \(U\) of unit normals and \(L\) is a smooth ellipsoid, then \(\nu_{j,D}|_U=\nu_{j,L}|_U\). For each \(E\), their projected support functions agree on \(U\cap\mathbb S(E)\). Exposed faces are subdifferentials of the homogeneous support function and are determined by local equality, so the two projected bodies have identical exposed faces for these normals. The projected ellipsoid is smooth and strictly convex, so its support point map is injective in the normal. The identical support points of the other body have no additional normal: joining any distinct additional normal to one in the open set would give coincident support points for two nearby normals in that open set, contradicting injectivity for the ellipsoid. Therefore for all Borel subsets of that open normal set the boundary parts, normals and weights are identical. Restrict and integrate (16). This proves the locality assertion, including the projected interval case.

**Geodesic ball normalization.** At a smooth geodesic ball of radius \(s\), the first variation of the invariant Crofton functional under a spherical outward normal speed \(f\) is \(\gamma_{d,j}(s)\int f\,dA_{\mathbb S}\). Indeed the first variation just proved defines a positive linear functional of normal speeds, since Euclidean support displacement is a positive factor times spherical normal displacement; all smooth speed fields are realized by small smooth convex perturbations of the gnomonic ellipsoid, by stability of its positive curvature. Rotation invariance of the Crofton functional under the stabilizer of the geodesic ball makes this measure a scalar multiple of the ordinary spherical surface area of the ball, by transitivity. Its constant is obtained from the derivative under unit radial expansion. For a uniformly random great \((d-j)\)-subsphere arising from a \((d-j+1)\)-dimensional subspace \(L\), the square of the sine of its closest distance to a fixed center \(O\) equals \(\|P_{L^\perp}O\|^2\). This has the beta law with parameters \(j/2,(d+1-j)/2\): for a random rotation, equivalently project a uniform unit vector in \(\mathbb R^{d+1}\) onto a fixed \(j\)-subspace, and use its representation by independent standard Gaussian coordinates divided by their length. The numerator and complementary squared lengths are independent chi-squared variables of degrees \(j,d+1-j\), giving exactly the beta density. Therefore, up to the positive Crofton normalization,
\[
      \frac{d}{ds}\mathcal W_j(B(s))
             =C_{d,j}\sin^{j-1}s\cos^{d-j}s,\quad C_{d,j}>0,
                              \quad 0<s<\pi/2 .
\]
Comparing with the sphere area \(\omega_{d-1}\sin^{d-1}s\), the factor in the normal-speed first variation is a positive constant times \(\cot^{d-j}s\). The same identity holds on all Borel portions of the boundary/normal coordinates, by uniqueness of the measures after testing all smooth speed fields. This argument explicitly fixes the Crofton normalization used below; no identification with raw curvature integrals is required.

## 5. Exact cancellation and monotonicity of the integrated moving-patch density

This is the essential difference from the hyperbolic proof. In positive curvature, the ordinary normal-coordinate Jacobian can decrease with polar cosine, so dropping nonvertex terms and comparing at each parameter separately by monotonicity is not justified. We instead integrate that density over the support sweep.

At a smoothly moving sphere point \(X\) with outer unit normal \(N\) as in (10), write its gnomonic coordinate \(Y=X_{\mathrm{sp}}/X_0\) and its Euclidean support plane \(u\cdot Y=h\). Then
\[
 \begin{gathered}
  X_0=\cos s(\beta+\alpha z),\qquad
  \|N_{\mathrm{sp}}\|=\cos s\,D(z)=(1+h^2)^{-1/2},\\
            f(v,z)=\langle N,X'\rangle
                =X_0\|N_{\mathrm{sp}}\|\,\partial_vF(v,t).
 \end{gathered}
\tag{17}
\]
Indeed \(N_0=-h\|N_{\mathrm{sp}}\|\) and \(\|N\|=1\) give the middle formula. To verify the last identity, differentiate \(X=(X_0,X_0Y)\) along a support point path of fixed Euclidean normal \(u\). The terms involving \(X'_0\) cancel by \(N_0+N_{\mathrm{sp}}\cdot Y=0\), giving \(\langle N,X'\rangle=X_0N_{\mathrm{sp}}\cdot Y'=X_0\|N_{\mathrm{sp}}\|\,\partial_v F\). This is the asserted positive conversion between spherical normal speed and Euclidean support derivative.

In center angular coordinates \((z,w)\), the geodesic sphere area element is
\[
            (\sin s)^{d-1}(1-z^2)^{(d-3)/2}\,dz\,d\sigma_{d-2}(w).
\]
The ordinary Euclidean unit-sphere normal element in \((t,w)\) is
\((1-t^2)^{(d-3)/2}dt\,d\sigma_{d-2}(w)\). From (11) their angular Jacobian ratio (before the factor \((\sin s)^{d-1}\)) is
\[
    \frac{(1-z^2)^{(d-3)/2}\,dz}
             {(1-t^2)^{(d-3)/2}\,dt}
                     =\frac{D(z)^d}{\beta+\alpha z}.
\tag{18}
\]
These formulas include \(d=2\) with the two-point transverse sphere; poles have measure zero. The right side extends continuously to endpoint cosines.

For \(0<v<a\), let \(g_v(t)\) be the normal-coordinate density contributed by the moving ball's positive-velocity patch. By the spherical ball normalization in §4 and (12), (18), this equals
\[
       g_v(t)=c_{d,j}\sin^{j-1}s\cos^{d-j}s\,
                    (z-z_0)_+\,\frac{D(z)^d}{\beta+\alpha z},
                \quad c_{d,j}>0.
\tag{19}
\]
On the active increasing branch \(t>t_v\), substitute the identities (17) into (19). All polar reparametrization factors cancel:
\[
 \begin{split}
 g_v(t)
 &=c_{d,j}\,\partial_v F(v,t)\,
           \sin^{j-1}s\cos^{d-j+2}s\,D(z)^{d+1}\\
 &=c_{d,j}\,\partial_v F(v,t)
                \frac{\tan^{\,j-1}s(v)}
                     {(1+F(v,t)^2)^{(d+1)/2}} .
 \end{split}
\tag{20}
\]
For \(t\le t_v\) the density is zero, including the switching value. The equality \(\|N_{\mathrm{sp}}\|=\cos s\,D=(1+F^2)^{-1/2}\) is why the exponent of \(\cos s\) becomes \(1-j\) in the cancellation. This formula is exact, not an approximation in small curvature, small radii or the parameter \(a\).

We now integrate over the positive branch. For \(0\le t\le1\) let
\[
            H_a(t)=\max_{0\le v\le a}F(v,t),\qquad
            G_a(t)=\int_0^a g_v(t)\,dv.
\]
For \(0<t\le1\), the function \(v\mapsto F(v,t)\) is strictly increasing on \([0,v_*(t)]\), from the common value \(h_0=\tan(r-b)\) to \(H_a(t)\), with a possible zero derivative at the right endpoint only. Denote its inverse by \(v(t,h)\) for \(h\in[h_0,H_a(t)]\). Then changing variables \(h=F(v,t)\) in (20) yields
\[
         G_a(t)=c_{d,j}\int_{h_0}^{H_a(t)}
             \frac{\tan^{\,j-1}s(v(t,h))}
                  {(1+h^2)^{(d+1)/2}}\,dh .
\tag{21}
\]
At \(t=0\), this integral is zero, as no positive branch exists. The change of variables is justified on the open branch by positive derivative and by taking endpoint limits; all integrals are finite. For \(j=1\) the numerator is identically 1, including at a possible zero-radius endpoint.

**Lemma 5.1.** The accumulated weight \(G_a(t)\) is continuous and strictly increasing on \([0,1]\).

**Proof.** Continuity follows already from (19) and bounded convergence: the inverse polar relation (11) and the threshold are continuous up to the endpoints; \(\beta+\alpha z\) is bounded away from zero since \(v+s<r<\pi/2\); the factors \(\sin^{j-1}s\cos^{d-j}s\) have finite continuous limits, interpreted with exponent zero as 1. The positive-part velocity factor is continuous as well.

Let \(0<t_1<t_2\le1\). Since each \(F(v,t)\) with \(v>0\) is strictly increasing in \(t\), \(H_a(t_2)>H_a(t_1)>h_0\) by using the maximizing parameter for \(t_1\), which is positive. Also \(v_*(t_2)\ge v_*(t_1)\) from the threshold description. For any \(h\in(h_0,H_a(t_1)]\), at parameter \(v(t_1,h)>0\) the support value for \(t_2\) is strictly larger than \(h\), and this parameter still lies in the latter's rising branch. As the initial value is common, the latter reaches \(h\) at a smaller parameter:
\[
                              v(t_2,h)<v(t_1,h).
\]
The radius \(s(v)\) is decreasing and \(\tan^{j-1}s\) is nondecreasing in \(s\), for every \(j\ge1\). Consequently the integrand in (21) for \(t_2\) is nowhere smaller over the common \(h\)-interval. The additional \(h\)-interval \((H_a(t_1),H_a(t_2))\) has positive length and the integrand is strictly positive there: its inverse parameter is strictly below \(a\) before the final endpoint, so \(s>0\). Thus \(G_a(t_2)>G_a(t_1)\). Since \(G_a(0)=0<G_a(t)\) for \(t>0\), this proves the lemma. \(\square\)

The proof of Lemma 5.1 avoids any assertion that the instantaneous density \(g_v(t)\) itself is monotone. That stronger assertion need not hold in positive curvature.

## 6. Intrinsic-volume comparison by integrated Voronoi averaging

Apply the variation and locality of §4 to the path (5) for \(0<\lambda<a\). The support derivative is nonnegative by (14), so discard the nonnegative variation outside the disjoint open patches (15). On each \(U_{\lambda,p}\), the measure is that of the current ball by locality, and the support derivative is its derivative. With the positive-velocity density (19), we obtain
\[
           \frac{d}{d\lambda}\mathcal W_j(D_\lambda(P))
            \ge \int_{\mathbb S^{d-1}}
                             g_\lambda(h_Q(u))\,d\sigma(u),
                       \qquad 0<\lambda<a.
\tag{22}
\]
Ties between distinct \(p\)'s occur in a finite union of great hyperspheres, of ordinary spherical area zero. This is why the disjoint-patch comparison equals the entire spherical integral on the right, after setting \(g_\lambda=0\) on the inactive set. Potential extra first-variation mass on tied or switching normals has the correct nonnegative sign and was not assumed zero for a general contact hull.

For the antipodal pair \(I=\{e,-e\}\), the tied normals are equatorial and inactive, with \(h_Q=0\le t_\lambda\), and everywhere outside the active patches the support derivative vanishes. Thus (22) is an exact equality in that case:
\[
          \frac{d}{d\lambda}\mathcal W_j(D_\lambda(I))
            =\int_{\mathbb S^{d-1}}
                              g_\lambda(|u\cdot e|)\,d\sigma(u).
\tag{23}
\]
No possible singular variation measure on the equatorial or switching directions contributes, because the derivative itself is zero there.

Both curves start from the same central ball \(D_0\). They are continuous in the parameter, including endpoints, by (16) and Hausdorff continuity of their full-dimensional bodies and projections with uniformly bounded weights. We may integrate (22)–(23): more explicitly, the nonnegative density \(g_\lambda(t)\) from (19) is jointly continuous and bounded on the closed parameter/cosine rectangle, with the limiting conventions from Lemma 5.1. Subtract its cumulative integral from the left-hand function in (22); the resulting continuous function has nonnegative derivative at each interior parameter, so is nondecreasing. In (23) the derivative difference is zero. Hence at \(a\), by Fubini and the definition of \(G_a\),
\[
 \begin{split}
 \mathcal W_j(D_a(P))-\mathcal W_j(D_0)
                  &\ge\int_{\mathbb S^{d-1}}G_a(h_Q(u))\,d\sigma(u),\\
 \mathcal W_j(D_a(I))-\mathcal W_j(D_0)
                    &=\int_{\mathbb S^{d-1}}G_a(|u\cdot e|)\,d\sigma(u).
 \end{split}
\tag{24}
\]
One does not need continuity of any nonsmooth curvature derivative for this integration; the differentiable-function monotonicity principle and the continuous lower comparison density suffice.

We recall the sharp spherical comparison for the balanced contact set. For every \(0<t<1\),
\[
     \sigma\{u:h_Q(u)>t\}\ge\sigma\{u:|u\cdot e|>t\},
\tag{25}
\]
strict if \(|P|\ge3\). To see this directly, the Voronoi cell with pole \(p\in P\) consists of directions with maximal \(u\cdot p\); it is contained in the hemisphere about \(p\) because \(0\in Q\). Each radial meridian \(u=\cos\theta\,p+\sin\theta\,w\) inside that hemisphere intersects the cell in an initial interval \([0,\ell]\), \(0<\ell\le\pi/2\): apply each inequality
\((1-p\cdot q)\cos\theta-(w\cdot q)\sin\theta\ge0\).
With \(J(\theta)=\int_0^\theta\sin^{d-2}v\,dv\) and \(\theta_t=\arccos t\), its fraction of measure where the cosine exceeds \(t\) is
\[
     \frac{J(\min\{\theta_t,\ell\})}{J(\ell)}
                    \ge\frac{J(\theta_t)}{J(\pi/2)},
\]
strict whenever \(\ell<\pi/2\). Multiply by its radial mass, integrate over meridians, and sum over cells, whose overlaps are null. Two antipodal cells are exactly full hemispheres and attain equality. With three or more cells at least one has a positive-measure set of shortened radial intervals (otherwise more than two full hemispheres would partition the sphere), proving strictness. This argument includes \(d=2\) by the two-meridian convention.

Apply (25) to the continuous strictly increasing accumulated weight \(G_a\) of Lemma 5.1. The scalar layer-cake identity gives
\[
                \int G_a(h_Q(u))\,d\sigma(u)
                  \ge\int G_a(|u\cdot e|)\,d\sigma(u),
\tag{26}
\]
strict if \(|P|\ge3\): the positive-length interval of nonendpoint levels of \(G_a\) corresponds to cosine thresholds strictly between zero and one, where (25) is strict. Thus (24) proves
\(\mathcal W_j(D_a(P))\ge\mathcal W_j(D_a(I))\), with the indicated strictness, for all \(j\).

By (5), \(D_a(P)\subseteq K\), and by Lemma 2.2 \(D_a(I)\) is the \(r\)-spindle of radius \(a\). The Crofton incidence functional is monotone by definition. This proves (1). If \(|P|\ge3\), strictness already follows from (24)–(26). Otherwise \(P\) is an antipodal pair by balance, and \(K\) contains that spindle. Every Crofton quermassintegral is strictly monotone under proper inclusion of full-dimensional convex bodies in the open hemisphere: in their gnomonic projections, a strict support difference occurs on an open set of directions. A positive-Grassmann-measure set of \(j\)-dimensional normal subspaces intersects this open set. In such projections there is proper inclusion of full-dimensional convex bodies and hence strictly greater weighted volume, since the weight is positive. Integrate (16). Thus equality forces \(K\) to be the spindle, proving Theorem 1.

At \(a=r<\pi/2\), the same contact averaging in (4) gives \(\cos b=1\), so \(A=\{O\}\). The inclusion \(A^r=B(O,r)\subseteq K\subseteq B(O,r)\) is equality. The case \(a=0\) is trivial.

## 7. Interpretation and limits

The new mechanism is (20)–(21). In the hyperbolic companion, a positive pointwise monotonicity of the moving-sphere density suffices before its integration. Here the spherical normal map involves the negative polar shift \(-\tan s\sin v\), which does not have that monotonicity. The exact cancellation after taking account of the radius derivative of the Crofton functional replaces it with monotonicity of the **accumulated** support sweep. This works for all Crofton indices, including boundary area and ordinary volume. Merely comparing the instantaneous angular integrands would leave a genuine gap.

The theorem compares ordinary geodesic convex bodies given by intersections of geodesic balls strictly smaller than a hemisphere. Larger generating balls are not geodesically convex in general; the proof does not extend to that different setting. The theorem also does not compare the raw curvature integrals without taking their spherical Crofton correction terms, and it is not an assertion about the fixed-inradius lens-maximization conjecture. Its specific subject is the full spherical fixed-circumradius spindle problem with standard incidence quermassintegrals.

The proof is independent of the mathematical validity of the linked Euclidean and hyperbolic companion papers. It establishes the spherical analogue, not the literal Euclidean Conjecture 3.15.
