# Exact pairwise reverse intrinsic-volume asymptotics of thin ball bodies in three curvatures

Blake Stone — January 1, 2027

## Abstract

Let a ball body be an intersection of geodesic balls of a fixed radius. For every pair of intrinsic-volume indices \(1\le j<k\le d\), we determine the sharp small-\(j\)-volume asymptotic of the minimum \(k\)-volume, including its beta-function constant, a relative \(O(v^{1/j})\) error, and complete anisotropic limit-shape rigidity. In curved spaces the functionals are the invariant Crofton measures, normalized to their Euclidean tangent-space limits. The optimal exponent is \((2k-j)/j\); the limit consists of a \(j\)-disk with transverse parabolic ball fibers, governed by the curvature of the generating sphere. We credit the complete earlier Euclidean fixed-enclosed-volume hierarchy (the case \(k=d\)), its parabolic variance envelope, the exact envelope minimization, and its anisotropic rigidity. The new Euclidean result is the pairwise intermediate-order hierarchy \(j<k<d\), and the new curved results encompass all pairs. A Steiner coefficient extraction under the anisotropic blow-up identifies every higher intrinsic volume with an integral of an intrinsic volume of the transverse sections. This permits the sharp variance-envelope inequality to control every pair, not just ordinary volume.

## 1. Exact scope, normalization and theorem

Let \(d\ge2\), \(1\le j<k\le d\), and put
\[
 m=d-j,\qquad q=k-j\quad(1\le q\le m).
\]
Fix generating radius \(R>0\), with \(R<\pi/2\) on the unit sphere. In \(M=\mathbb R^d,\mathbb H^d,\mathbb S^d\) (curvature \(0,-1,+1\)), an \(R\)-ball body is a nonempty compact intersection of closed geodesic radius-\(R\) balls. The positive intrinsic-volume constraint below forces a full-dimensional body in this class, as also follows from the quantitative inball observation in §2. Write
\[
 \Lambda_R=
 \begin{cases}
 1/R,&\mathbb R^d,\\
 \coth R,&\mathbb H^d,\\
 \cot R,&\mathbb S^d .
 \end{cases}
\]
This is the positive normal curvature of the generating sphere.

In Euclidean space \(J_\ell=V_\ell\) with the usual Steiner convention
\[
 |K+zB^d|=\sum_{\ell=0}^d\kappa_{d-\ell}V_\ell(K)z^{d-\ell}.
 \tag{1}
\]
Here \(\kappa_\ell\) is the volume of the Euclidean unit \(\ell\)-ball and \(\kappa_0=1\). In the two curved spaces \(J_\ell\) is the invariant Crofton measure of incident totally geodesic codimension-\(\ell\) planes, normalized so that its small-scale tangent-space limit is \(V_\ell\). An explicit description of this normalization is in §2. For \(\ell=d\), this is ordinary geodesic volume; for \(\ell=d-1\), half of ordinary boundary area, under the normalization here. The other indices are Crofton quermassintegrals, not uncorrected curvature integrals.

Define \(N_{d,j,k,R}(v)=\inf\{J_k(K):J_j(K)=v,\ K\text{ an }R\text{-ball body}\}\), for sufficiently small \(v>0\).

**Theorem.** For all these indices and radii, as \(v\downarrow0\),
\[
 \boxed{\
 N_{d,j,k,R}(v)=C_{d,j,k,R}\,v^{(2k-j)/j}
                    \big(1+O(v^{1/j})\big),\
 }\tag{2}
\]
where
\[
 C_{d,j,k,R}
  = \binom{m}{q}\frac{\kappa_m}{\kappa_{m-q}}\Lambda_R^q
      \frac{\kappa_j^{-2q/j}}{2^q}\,\frac j2\,
                              {\rm B}(j/2,q+1). \tag{3}
\]
Constants in the error may depend on the fixed dimension, indices, radius and curvature.

In addition, if \(J_j(K_i)=v_i\downarrow0\) and \(J_k(K_i)/(C_{d,j,k,R}v_i^{(2k-j)/j})\to1\), put \(t_i=v_i^{1/j}\), \(b=\kappa_j^{-1/j}\). There are isometries of the ambient space (ordinary translations and rotations in Euclidean space) and centered identity, Klein or gnomonic charts in which the anisotropic images
\[
 \operatorname{diag}(t_i^{-1}I_j,t_i^{-2}I_m)\,\widehat K_i
\]
converge in Hausdorff distance to precisely
\[
 W_*=\{(x,y)\in\mathbb R^j\oplus\mathbb R^m:
          |x|\le b,\ |y|\le\tfrac{\Lambda_R}{2}(b^2-|x|^2)\}. \tag{4}
\]
Here \(\widehat K_i\) denotes the chart image after the isometry. The ball hulls of shrinking \(j\)-disks, adjusted to the exact prescribed \(J_j\), realize (2) and (4).

**Priority and relationship to the earlier theorem.** In Euclidean space, the case \(k=d\) of (2) and (4) is already the complete small-volume solution and anisotropic profile of our December 28 study of Bezdek–Lángi–Naszódi Problem 3.8:
- [*Reverse isoperimetry of ball bodies in the small-volume limit: all intrinsic volumes, exact beta constants and universal disk limit shapes*](https://github.com/blakestone-x/math/blob/52c690109828ac3f92f9f329920d3fefba4489a9/Geometry/Bezdek-Langi-Naszodi-BallBodies-AllIntrinsicVolumes-SmallVolume-20261228/README.md).
- [*Universal anisotropic extremal parabolic lens and all dual intrinsic-volume asymptotics*](https://github.com/blakestone-x/math/blob/52c690109828ac3f92f9f329920d3fefba4489a9/Geometry/Bezdek-Langi-Naszodi-BallBodies-AllIntrinsicVolumes-SmallVolume-20261228/Anisotropic-Profile-All-Dual-Orders.md).

The first manuscript already proves the variance-inball lemma, the envelope minimizer for every positive exponent by strong concavity, the ordinary volume asymptotic, and the sharp isotropic disk shape. The second already establishes the full Euclidean anisotropic shape at fixed enclosed volume and its dual consequences. We use these ideas with explicit credit and do not claim them anew. The new Euclidean result is strictly the intermediate hierarchy \(1\le j<k<d\), and the new curved result is the all-pair extension with the correct generating-sphere curvature and Crofton normalization. The source survey [arXiv:2411.10302v2](https://arxiv.org/html/2411.10302v2), published Discrete Applied Mathematics 382 (2026), 60–82, DOI 10.1016/j.dam.2025.11.040, formulates its Problem 3.8 at fixed enclosed volume (\(k=d\)), not the entire intermediate hierarchy. The exact finite-volume fixed-surface, volume-minimizing theorem of Drach–Tatarko [arXiv:2610.40291v1](https://arxiv.org/html/2610.40291v1), including its constant-curvature extensions, is also credited: in the particular pair \(j=d-1,k=d\), the finite extremizer is known and our curved formula agrees with its small-size limit. No finite positive \(v\) optimizer classification is asserted here.

## 2. Chart normalization and a uniform variance-ball bound

Use the identity chart in Euclidean space, the Klein chart in hyperbolic space, and the gnomonic chart in a centered open hemisphere of spherical space. Geodesics become straight lines and geodesic convexity becomes ordinary Euclidean convexity. Charts at geodesic points are tangent-isometric at the origin.

For the invariant Crofton measure in codimension \(\ell\), the affine chart of incident planes \(z+E^\perp\), \(E\in{\rm Gr}(\ell,d), z\in E\), gives exactly the weighted projection representation
\[
 J_\ell(K)=c_{d,\ell}\int_{{\rm Gr}(\ell,d)}
                    \int_{P_E\widehat K}w_{d,\ell}(|z|)\,dz\,dE,\qquad
 c_{d,\ell}=\frac{\binom d\ell\kappa_d}{\kappa_\ell\kappa_{d-\ell}},
 \quad w_{d,\ell}(0)=1. \tag{5}
\]
Haar \(dE\) is probability. The smooth positive radial density follows from the invariant smooth measure on the plane Grassmannian and the rotational invariance of its chart; this was established explicitly in §6 (19)–(21) of our [three-curvature lens comparison](https://github.com/blakestone-x/math/blob/239cb632b0b7e51538c5f831ee4b74f7a156d9e7/Geometry/BezdekDrachTatarko-BallBodies-FullLensConjecture-AllIntrinsicVolumes-ThreeCurvatures-ConditionalProjection-20270101/paper.md). For the Klein chart \(|z|<1\); in the gnomonic chart omitted planes in the equator have measure zero. Multiplying by a positive constant makes the weight at zero equal to one and leaves the Kubota constant in (5). Smoothness in the vector \(z\) and invariance under \(z\mapsto-z\) imply \(w(|z|)=1+O(|z|^2)\) near zero. In particular, when \(\widehat K\subset B(0,\epsilon)\),
\[
 J_\ell(K)=V_\ell(\widehat K)(1+O(\epsilon^2)). \tag{6}
\]
This multiplicative comparison is uniform even for very anisotropic small bodies, since it holds pointwise on each projected region, not by an additive error estimate.

The local ball tests in these charts are especially useful. Let \(Y=(Y_0,Y_{\rm sp})\) be the ambient hyperboloid or unit-sphere coordinates of the generating center, and let \(c\) be its ordinary coordinate in the Euclidean case. The radius-\(R\) ball consists of points satisfying
\[
 F_c(x):=
 \begin{cases}
 |x-c|^2-R^2\le0,&\mathbb R^d,\\
 Y_0-Y_{\rm sp}\cdot x-\cosh R\sqrt{1-|x|^2}\le0,&\mathbb H^d,\\
 \cos R\sqrt{1+|x|^2}-Y_0-Y_{\rm sp}\cdot x\le0,&\mathbb S^d.
 \end{cases} \tag{7}
\]
These are the Euclidean distance test, Lorentz scalar-product test and spherical scalar-product test, respectively. The Hessian with respect to \(x\) is uniformly positive definite on every compact chart region. This holds even if a spherical generating center lies outside the chart hemisphere, because its ambient coordinates appear linearly.

First normalize any generating center of \(K\) to the chart origin. Then \(K\) lies in the bounded chart image of the radius-\(R\) ball, strictly inside the chart domain. The defining centers are at geodesic distance at most \(2R\) from this origin, since they contain a common point of \(K\). Consequently the tests and their first derivatives have uniform bounds on a fixed larger compact chart region, and their Hessians have a uniform positive lower bound there. Strong convexity gives the following elementary fact: if \(x_i\in\widehat K\) and \(x_0=\sum_i\lambda_i x_i\) is a convex combination, subtracting the squared-variance term in the convexity inequality gives
\[
 F_c(x_0)\le-\frac{\mu}{2}\sum_i\lambda_i|x_i-x_0|^2
\]
for every generating center, with \(\mu>0\) uniform. Increasing \(x_0\) in any direction by at most a fixed small multiple of this variance preserves every inequality, by the uniform gradient bound. Thus \(\widehat K\) contains an ordinary Euclidean ball of radius at least \(c\sum_i\lambda_i|x_i-x_0|^2\). The larger compact chart region can be chosen first, then the constant \(c\) reduced so that the added ball stays in that region even for the largest possible variance. In particular a nonpoint \(K\) has nonempty interior, and using two diameter endpoints with equal weights gives
\[
 \text{chart inradius}(\widehat K)\ \ge c\,\operatorname{diam}(\widehat K)^2.
 \tag{8}
\]
This bound with a positive constant depending only on the fixed parameters suffices for localization. The Crofton weights in (5) have a uniform positive lower bound on this first compact chart. Thus if \(J_j(K)\to0\), (8), monotonicity and the intrinsic volume of an ordinary ball imply the chart diameter, and hence geodesic diameter, tends to zero.

We can now center a small-body chart at any point of \(K\). If the chart diameter is \(D\), then \(|x|\le D\) for every chart point of \(K\) and each generating center has geodesic distance at most \(R\) from the origin. There is a *sharp asymptotic* variance estimate. For \(x_i\in \widehat K\) and weights as above, write \(W=\sum_i\lambda_i|x_i-x_0|^2\). Uniformly for small \(D\),
\[
 B^d\left(x_0,\big(\Lambda_R-O(D)\big)W/2\right)
                                  \subset\widehat K. \tag{9}
\]
Indeed in Euclidean space the Hessian of the test is \(2I\), and its gradient on an \(O(D)\)-neighborhood of zero has norm at most \(2R+O(D)\), since \(|c|\le R\). In hyperbolic space the Hessian near zero is \(\cosh R\,I+O(D^2)\), and the gradient has norm at most \(|Y_{\rm sp}|+O(D)\le\sinh R+O(D)\). In spherical space the corresponding bounds are \(\cos R\,I+O(D^2)\) and \(\sin R+O(D)\), using \(R<\pi/2\). Their ratios give \(\Lambda_R-O(D)\) in each case. Apply the Jensen strong-convexity estimate with the lower Hessian bound and use the gradient bound along displacements of order \(W=O(D^2)\). This keeps the displacement within the region of validity and proves all ball inequalities simultaneously. The estimate is uniform over arbitrary defining families and uses no boundary smoothness. It specializes to the earlier exact Euclidean variance estimate \(R-\sqrt{R^2-W}\ge W/(2R)\).

## 3. A global sectional bound and the exact envelope constant

For an ordinary full-dimensional compact convex body \(D\subset\mathbb R^j\), define its half-variance roof
\[
 g_D(x)=\tfrac12\max\left\{\sum_i\lambda_i |x_i|^2-|x|^2:
       x_i\in D,\ \lambda_i\ge0,\ \sum_i\lambda_i=1,\
                              \sum_i\lambda_i x_i=x\right\},\quad x\in D. \tag{10}
\]
The maximum is attained by a finite family, by Carathéodory on the compact convex hull of \((x,|x|^2)\). It is nonnegative, upper semicontinuous, and \(g_D+|x|^2/2\) is concave. These are the exact envelope facts and normalization of our December 28 base paper. Its sharp integral inequality for all \(q>0\) reads
\[
 \int_D g_D(x)^q\,dx\ge
 L_{j,q}|D|^{1+2q/j},\qquad
 L_{j,q}=\frac{\kappa_j^{-2q/j}}{2^q}
                    \frac j2{\rm B}(j/2,q+1), \tag{11}
\]
with equality if and only if \(D\) is a Euclidean ball. We recall its short proof to make the present use self-contained. Choose a maximizer \(x_0\) of the strongly concave envelope. Applying strong concavity on the segment \([x_0,y]\), comparing to its maximum and taking the segment parameter down to zero gives \(g_D(x_0)\ge g_D(y)+|y-x_0|^2/2\). Substitution into the same inequality gives
\[
 g_D(x_0+t(y-x_0))\ge g_D(y)+(1-t^2)|y-x_0|^2/2
                     \ge(1-t^2)|y-x_0|^2/2 .
\]
Writing \(r(u)\) for the radial function of \(D-x_0\), integrate this lower bound in polar coordinates (allowing zero radii if \(x_0\) is on the boundary). The inner beta integral yields
\[
 \int_D g_D^q\ge
 \frac{\kappa_j}{2^q}\frac j2{\rm B}(j/2,q+1)
                       {\mathbb E}_{u} r(u)^{j+2q},
\]
where \(u\) is uniform on the unit sphere. Jensen and \(|D|=\kappa_j{\mathbb E}r^j\) give (11). Strict Jensen implies that equality forces \(r\) constant almost everywhere, hence the closed convex body is the centered ball. For the ball of radius \(b\), \(g_D(x)=(b^2-|x|^2)/2\), by barycentric combinations of boundary points of common norm. Thus every constant is exact. No rearrangement or dimension restriction is needed for (11).

Fix an orthogonal \(j\)-plane \(E\subset\mathbb R^d\), write \(F=E^\perp\) of dimension \(m\), and let \(D=P_E\widehat K\). For each \(x\in D\), choose maximizing points in (10), with arbitrary lifts to \(\widehat K\). The total variance of the lifts is at least the projected variance \(2g_D(x)\). By (9) the fiber \(\widehat K_x=\{y\in F:x+y\in\widehat K\}\) contains an ordinary \(m\)-ball of radius \((\Lambda_R-O(D_K))g_D(x)\), where \(D_K\) is the chart diameter of the body. Thus, using intrinsic-volume monotonicity in the fiber,
\[
 V_q^{(m)}(\widehat K_x)\ge
 \binom{m}{q}\frac{\kappa_m}{\kappa_{m-q}}
                (\Lambda_R-O(D_K))^q\,g_D(x)^q. \tag{12}
\]
Here \(V_q^{(m)}\) denotes the ambient \(m\)-dimensional Steiner normalized intrinsic volume. Equation (12) holds pointwise; the measurable fiber functionals can be integrated without selecting barycenters measurably.

The new direct sectional inequality is
\[
                 V_k^{(d)}(\widehat K)
                  \ge \int_D V_q^{(m)}(\widehat K_x)\,dx.
 \tag{13}
\]
For a proof, regard the unit ball \(B_F\) in \(F\) as a degenerate convex subset of \(\mathbb R^d\). By mixed-volume monotonicity, the coefficient of \(z^{d-k}\) in \(|\widehat K+zB^d|\) is at least that in \(|\widehat K+zB_F|\), since both coefficients are the same positive binomial factor times mixed volumes with \(d-k\) entries \(B^d\) or \(B_F\), and \(B_F\subset B^d\). On the other hand Fubini gives
\[
 |\widehat K+zB_F|
 =\int_D|\widehat K_x+zB^m|_m\,dx
 =\sum_{\ell=0}^m\kappa_{m-\ell}
                  \left(\int_D V_\ell^{(m)}(\widehat K_x)dx\right) z^{m-\ell}.
\]
Since \(m-q=d-k\), the coefficient in question is \(\kappa_{d-k}\int_D V_q^{(m)}(\widehat K_x)dx\). Divide by the positive \(\kappa_{d-k}\) to obtain (13). This comparison uses *mixed-volume monotonicity for individual coefficients*, not an inference of coefficient domination from pointwise polynomial domination.

Combining (11)–(13) yields the sharp leading sectional lower bound
\[
 V_k(\widehat K)\ge
 \binom{m}{q}\frac{\kappa_m}{\kappa_{m-q}}
       (\Lambda_R-O(D_K))^q L_{j,q}|P_E\widehat K|^{1+2q/j}.
 \tag{14}
\]
In Euclidean space the \(\Lambda_R-O(D_K)\) factor can be replaced exactly by \(1/R\), using the earlier exact variance-inball lemma. Thus the Euclidean (14) is a global inequality with every \(j\)-plane projection on its right.

## 4. John localization and the uniform lower asymptotic

Write \(t=v^{1/j}\). For every small positive prescribed \(J_j(K)=v\), §2 guarantees that a centered chart at a point of \(K\) has diameter \(D_K\to0\). Let \(a_1\ge\cdots\ge a_d>0\) be the semiaxes of its John ellipsoid. John's theorem, monotonicity of intrinsic volumes and comparison with the coordinate boxes inscribed into and circumscribed about the ellipsoid show
\[
 V_i(\widehat K)\asymp \prod_{r=1}^i a_r\quad(1\le i\le d),
 \qquad D_K\asymp a_1 .
 \tag{15}
\]
Indeed \(V_i\) of an orthogonal box is the sum of the \(i\)-fold products of side lengths, and its largest such product bounds the sum up to a dimension constant. Constant-factor inclusions between a box and its ellipsoid transfer the estimates. By (8), or its local (9) version, projecting an inscribed ball of radius \(cD_K^2\) onto the shortest John axis shows \(a_d\ge cD_K^2\). Also (6) gives \(V_j(\widehat K)\asymp t^j\). Thus
\[
 V_k(\widehat K)\ge c t^j D_K^{2q},
 \qquad t^j\le C D_K^j,\qquad
 J_k(K)\ge c t^{j+2q}. \tag{16}
\]
The forthcoming disk-hull construction gives an upper competitor \(J_k\le (C_{d,j,k,R}+o(1))t^{j+2q}\). For the sharp lower bound it suffices to study competitors \(J_k\le 2 C_{d,j,k,R}t^{j+2q}\), as all others trivially satisfy the desired lower bound. For these competitors (16) gives \(D_K\asymp t\). Each top \(j\) John axis is then comparable to \(t\), because their product is comparable to \(t^j\) and none exceeds \(Ct\). Every remaining axis is at least \(ct^2\). The product of axes \(a_{j+1},\ldots,a_k\) is at most \(Ct^{2q}\), so each of them is also at most \(Ct^2\); all subsequent axes are no larger than \(a_k\). We conclude that
\[
                 a_r\asymp t\ (r\le j),\qquad
                 a_r\asymp t^2\ (r>j). \tag{17}
\]
Translate the ordinary chart John center to zero and align its top \(j\) principal axes with \(E=\mathbb R^j\). For \(D=P_E\widehat K\) in these coordinates we have the ordinary inclusion \(\widehat K\subset D+Ct^2B^d\). Also \(D\) lies in a \(j\)-ball of radius \(Ct\). The intrinsic-volume Steiner expansion, as follows by comparing coefficients in the volume Steiner formula, gives
\[
 V_j(\widehat K)\le V_j(D+Ct^2B^d)
                        =|D|+O(t^{j+1}).
\]
In particular \( |D|\ge t^j(1-O(t))\) by (6). The estimates (13)–(14) are translation invariant in the ordinary chart (the variance inclusion is translation invariant as a geometric statement); the initial chart remains centered at a point in the small body for the original application of (9). Now (14), \(D_K=O(t)\), and the Crofton comparison give
\[
 J_k(K)\ge C_{d,j,k,R}\,t^{j+2q}(1-O(t)).
 \tag{18}
\]
This proves the uniform lower remainder in (2), leaving only the matching upper construction.

## 5. A Steiner coefficient limit under anisotropic blow-up

This is the second key new mechanism. Suppose ordinary chart bodies \(K_i'\) have been translated and rotated and put in the axes of (17), and
\[
 W_i=\operatorname{diag}(t_i^{-1}I_j,t_i^{-2}I_m)K_i'
               \ \longrightarrow\ W
\]
in Hausdorff distance, for \(t_i\downarrow0\). The bodies \(W_i\) are bounded and contain a fixed positive ball. Write \(D=P_E W\), and denote the transverse fiber by \(W_x\). For any fixed \(z\ge0\), the volume Steiner formula (1) gives
\[
 \begin{split}
 t_i^{-(2d-j)}|K_i'+t_i^2 z B^d|
 &=\sum_{\ell=0}^d\kappa_{d-\ell}
          \frac{V_\ell(K_i')}{t_i^{2\ell-j}}z^{d-\ell}\\
 &=|W_i+z\,\operatorname{diag}(t_i I_j,I_m)B^d|
          \longrightarrow |W+z B_F|. \tag{19}
 \end{split}
\]
The limit follows by Hausdorff continuity of Minkowski addition and of volume; the ellipsoid on the right converges to the embedded \(B_F\). The limiting function is a polynomial in \(z\) of degree at most \(m\):
\[
 |W+z B_F|=\sum_{\ell=0}^m\kappa_{m-\ell}
         \left(\int_D V_\ell^{(m)}(W_x)dx\right)z^{m-\ell}.
 \tag{20}
\]
Since (19) holds at any \(d+1\) distinct nonnegative choices of \(z\), the fixed Vandermonde inverse proves coefficient convergence. Comparing the coefficients of \(z^{d-k}\) with \(k=j+q\) gives the exact identity
\[
 \boxed{\ \frac{V_k(K_i')}{t_i^{2k-j}}
                      \longrightarrow\int_D V_q^{(m)}(W_x)\,dx. \ } \tag{21}
\]
The lower-index coefficients for \(\ell<j\) tend to zero, and at \(\ell=j\), (21) with \(q=0\) gives \(V_j(K_i')/t_i^j\to|D|\). This is also immediate from the isotropic limit \(K_i'/t_i\to D\times\{0\}\). For curved bodies (6) implies the same coefficient limit with \(J_k\) instead, provided the chart origin was a point within \(O(t_i)\) of the body. Translation/rotation of the ordinary chart image does not change its ordinary intrinsic volumes. Moreover if the convergence of \(W_i\) to \(W\) in Hausdorff distance is \(O(t_i)\) and the bodies stay in a common bounded region, then the convergence in (19) at each fixed \(z\) is \(O(t_i)\): the ellipsoid differs from \(B_F\) by \(O(t_i)\), and uniform Hausdorff continuity of volume with a Lipschitz modulus on bounded convex families follows from the outer parallel volume formula. The same fixed coefficient interpolation yields an \(O(t_i)\) error in (21).

## 6. Disk-hull upper asymptotic and exact prescribed parameter

In the chosen centered chart, take the \(j\)-dimensional disk of radius \(a\) in \(E\) and let \(K_a\) be its geodesic \(R\)-ball hull, that is, the intersection of all geodesic radius-\(R\) balls containing it. For small \(a>0\) it lies in the centered chart and has all transverse fibers centered by invariance under orthogonal transformations fixing \(E\). Here \(a\) is a chart radius. We show that the anisotropic images \(W_a=\operatorname{diag}(a^{-1}I_j,a^{-2}I_m)\widehat K_a\) satisfy the uniform estimate
\[
 d_H\left(W_a,\,W_1\right)=O(a),\qquad
 W_1=\{(x,y):|x|\le1,\ |y|\le\tfrac{\Lambda_R}{2}(1-|x|^2)\}. \tag{22}
\]

For the upper inclusion, use just the generating balls centered on the transverse geodesic sphere with equatorial direction \(w\in S(F)\) and geodesic radius \(b_a\) specified by
\[
 \sqrt{R^2-a^2}\quad(\mathbb R^d),\qquad
 \cosh b_a=\cosh R\sqrt{1-a^2}\quad(\mathbb H^d),\qquad
 \cos b_a=\cos R\sqrt{1+a^2}\quad(\mathbb S^d). \tag{23}
\]
For the hyperbolic and spherical cases the equalities are admissible for small \(a\); in all cases \(b_a\to R\). Formula (7) at the points of the top disk proves that these balls all contain it. In the sphere, the pair of opposite transverse centers already forces the intersection into the centered open hemisphere: adding the two ambient scalar-product inequalities gives \(\cos b_a X_0\ge\cos R>0\). Thus the chart is available for every point of \(K_a\).

For a chart point \((a x,a^2 y)\), choose the transverse ball center opposite \(y\). The test for this ball gives
\[
 \begin{array}{ll}
 a^2|y|\le\sqrt{R^2-a^2|x|^2}-\sqrt{R^2-a^2},
                  &\mathbb R^d,\\[2mm]
 a^2\sinh b_a|y|
 \le\cosh R\big(\sqrt{1-a^2|x|^2-a^4|y|^2}-\sqrt{1-a^2}\big),
                  &\mathbb H^d,\\[2mm]
 a^2\sin b_a|y|
 \le\cos R\big(\sqrt{1+a^2}-\sqrt{1+a^2|x|^2+a^4|y|^2}\big),
                  &\mathbb S^d.
 \end{array}\tag{24}
\]
When \(y=0\) use any transverse direction. In each case the right side must be nonnegative, forcing \(|x|\le1\). Dropping the terms involving \(|y|^2\) from the upper bounds where present and rationalizing the differences gives first a uniform bound on \(|y|\), and then
\[
 |y|\le\tfrac{\Lambda_R}{2}(1-|x|^2)+O(a^2)
\]
uniformly. This gives the desired upper Hausdorff bound relative to \(W_1\), and the projection of \(K_a\) is exactly the original top chart disk, which it contains by definition.

For the lower inclusion, for each \(x\) of the unit top disk choose a finite barycentric combination of its boundary points with mean \(x\). The lifts \((a x_i,0)\) all belong to \(K_a\), and their variance is exactly \(a^2(1-|x|^2)\). The diameter of \(\widehat K_a\) is \(O(a)\) by (24), and the origin belongs to it, so (9) applies. The fiber at \(a x\) therefore contains the centered transverse ball of radius at least
\[
 a^2(\Lambda_R-O(a))(1-|x|^2)/2 .
\]
Together with the upper bound this proves (22), uniformly even at the rim where the fiber radius vanishes.

Apply the quantitative version of (21) with \(t_i=a\), followed by (6). For the disk-hulls we obtain
\[
 \begin{split}
 J_j(K_a)&=\kappa_j a^j(1+O(a)),\\
 J_k(K_a)&=a^{j+2q}\binom{m}{q}\frac{\kappa_m}{\kappa_{m-q}}
       \frac{\Lambda_R^q}{2^q}
       \kappa_j\frac j2{\rm B}(j/2,q+1)\,(1+O(a)).
 \end{split}\tag{25}
\]
The integral over \(W_1\) was evaluated in polar coordinates.

For completeness the disk-hull family depends continuously on \(a\) in a sufficiently small positive interval. Its generating center set is \(C_a\), the intersection of all radius-\(R\) balls centered at points of the disk \(aB_E\). These center sets lie in the fixed radius-\(R\) ball about the origin (the disk contains zero), and contain a common centered positive inball for \(a\) in a sufficiently small bounded interval. In the centered chart, their defining tests (7) with centers at points of \(aB_E\) converge uniformly, since the disk and all parameters vary continuously. Hausdorff continuity of the intersections follows by compactness for the outer limit and by contraction toward a common strictly interior point for the inner limit: the tests are convex in the variable \(x\), so a convex interpolation with the interior point gives uniform strict slack. The hull \(K_a=C_a^R\) depends continuously on \(C_a\) by the same argument locally around any fixed \(a>0\), since by (9) or the variance lower bound for two opposite points it has a positive centered inball locally uniformly for such \(a\). The common chart regions for \(C_a\) and \(K_a\) are compact and, in the spherical case, inside the hemisphere. The hulls are nested as disk radii increase, and (24) shows convergence to a point as \(a\downarrow0\). Hence their continuous \(J_j\) values range over an interval \((0,v_0)\). Every sufficiently small \(v>0\) is attained at some \(a(v)\), and (25) implies
\[
 a(v)=(v/\kappa_j)^{1/j}(1+O(v^{1/j})).
\]
Substitution into the second formula of (25) gives the matching upper remainder in (2) with exactly the constant (3). This argument avoids assuming that a Euclidean dilation of a curved-space ball body remains such a body.

## 7. Full anisotropic rigidity

Let \(K_i\) be any near-minimizing sequence as in the theorem. John localization (17) gives bounded and nondegenerate anisotropic images in centered small-body charts after ordinary chart translations and rotations. Extract a subsequential limit \(W\). The isotropic limit is \(D=P_EW\) and (19)–(21) imply
\[
 |D|=1,\qquad
 \int_D V_q^{(m)}(W_x)\,dx=C_{d,j,k,R}. \tag{26}
\]
The \(j\)-volume assertion also follows by continuity of \(V_j\) on the isotropic limit and (6).

For any finite points \((x_\ell,y_\ell)\in W\) and weights \(\lambda_\ell\), let \((\bar x,\bar y)\) be their mean. Approximate each by points in the anisotropic images of \(K_i\). In the ordinary chart the physical variance is
\[
 t_i^2\sum_\ell\lambda_\ell|x_{\ell,i}-\bar x_i|^2+
 t_i^4\sum_\ell\lambda_\ell|y_{\ell,i}-\bar y_i|^2.
\]
By (9), the body contains the corresponding variance ball; restrict it to the transverse fiber at its mean and rescale. Passing to the limit gives
\[
 \{\bar x\}\times\left[\bar y+
      \frac{\Lambda_R}{2}\sum_\ell\lambda_\ell|x_\ell-\bar x|^2 B^m
                            \right]\subset W. \tag{27}
\]
Ordinary translations and rotations made before the anisotropic normalization preserve the physical variance estimate, so the argument is valid in the coordinates chosen. This is the earlier Euclidean variance transfer extended to the local curved coefficient.

For each \(x\in D\), use a maximizing barycentric family for \(g_D(x)\) with arbitrary lifts in \(W\). By (27) the fiber contains a ball of radius \(\Lambda_R g_D(x)\). Thus its \(q\)-th intrinsic volume satisfies (12) with the exact limiting curvature coefficient. Integrating, (11) and (26) imply equality in the sharp envelope integral inequality. Therefore \(D\) is a Euclidean \(j\)-disk of radius \(b=\kappa_j^{-1/j}\), up to translation.

Every interior fiber contains an \(m\)-ball of radius \(r(x)=\tfrac{\Lambda_R}{2}(b^2-|x|^2)\), and equality of the integrated intrinsic volumes gives exactly its \(q\)-th intrinsic volume almost everywhere. In fact equality holds for *every* interior fiber: the fibers of a bounded closed convex set vary continuously in Hausdorff distance on the interior of their projection. For the lower semicontinuity, write \(x_i=(1-\epsilon_i)x+\epsilon_i z_i\) with \(\epsilon_i\to0\), \(z_i\in D\), and choose any bounded lift at \(z_i\). Interpolating every point of the fiber at \(x\) gives a uniformly close point in the fiber at \(x_i\); upper semicontinuity follows from compactness. Thus the intrinsic volume, by its continuity, is continuous in the interior. If a compact convex set contains a positive-radius ball and has its \(q\)-th intrinsic volume with \(1\le q\le m\), it equals that ball. Indeed any strictly exterior point gives a strict projection-volume increase for an open positive-Haar set of \(q\)-planes near those containing a separating direction (project the contained ball and the exterior point), contradicting Kubota. It follows that every interior fiber is exactly the ball of radius \(r(x)\) with a unique center.

For every boundary point \(x\in bS^{j-1}\), any two lifts at \(x\) and any lift at \(-x\) yield, by (27) and averaging, two balls of full radius \(r(0)\) in the center fiber. They must equal that fiber, so the two lifts coincide. Denote the unique lift by \(f(x)\) on the boundary and the fiber center by \(f(x)\) in the interior. All boundary barycentric combinations with mean \(x\) yield by (27) the exact radius \(r(x)\), hence
\[
 f(x)=\sum_\ell\lambda_\ell f(x_\ell)
              \quad\text{whenever }x=\sum_\ell\lambda_\ell x_\ell,
                       \ |x_\ell|=b.
\]
Combining representations proves Jensen affinity of \(f\) on the whole disk. Since \(W\) is bounded, the center map is affine, \(f(x)=A x+z_0\). Consequently
\[
 W=\{(x,y): |x|\le b,\ |y-Ax-z_0|\le
                      \tfrac{\Lambda_R}{2}(b^2-|x|^2)\}. \tag{28}
\]
This closely follows the earlier Euclidean anisotropic rigidity proof, with equality of the fiber volume replaced by equality of \(V_q^{(m)}\) and exact identity (21).

We justify that all the chart coordinate normalizations and removal of the affine center map can be implemented by actual ambient isometries, not arbitrary affine changes of the metric. Starting with a chart centered at a point of \(K_i\), the ordinary John center lies at chart distance \(O(t_i)\). In the curved cases recenter the chart at the corresponding geodesic point using its ambient isometry. In coordinates along its displacement direction, a chart recentering from \(0\) to \(c\) has parallel and perpendicular formulas
\[
 x'_{\parallel}=\frac{x_\parallel-|c|}{1\mp |c|x_\parallel},\qquad
 x'_\perp=\frac{\sqrt{1\mp |c|^2}}{1\mp |c|x_\parallel}x_\perp
\]
with the minus sign in the hyperbolic case (Lorentz boost), plus sign in the spherical case (ordinary ambient rotation). Therefore \(x'=x-c+O(t_i^3)\) uniformly when \(|x|,|c|=O(t_i)\). The error tends to zero even after division by \(t_i^2\). Orthogonal axis alignment is exact in centered charts. Remove the limiting transverse translation \(z_0\) in (28) by a further geodesic recentering at chart displacement \(t_i^2 z_0\), and the top translation of the disk by one of order \(t_i\); the same recentering estimate applies. In Euclidean space all these steps are exact translations. Then apply the orthogonal rotation of spatial axes
\[
 \exp\left(t_i
    \begin{pmatrix}0&A^{\mathsf T}\\-A&0\end{pmatrix}\right).
\]
This is an actual isometry fixing the chart origin in all cases. Acting on \((t_i x,t_i^2 y)\) and rescaling, its limit is \((x,y-Ax)\): the top error is \(O(t_i^2)\) and the bottom error \(O(t_i^2)\) in normalized coordinates, by the expansion of the exponential of the skew block matrix. Thus the limit (28) is exactly (4) after these isometries. The entire sequence admits such alignments: if its infimal Hausdorff distances of canonically rescaled isometric images from \(W_*\) did not tend to zero, compactness (17) would yield a further subsequence with the preceding limit and alignments, a contradiction. The disk hulls in §6 give the converse.

## 8. Consequences and limits of the result

The theorem supplies an entire hierarchy of sharp two-order asymptotic inequalities at small prescribed intrinsic volume. In particular, taking \(j<d-1,k=d-1\) gives an exact leading minimum boundary area at fixed small \(j\)-th intrinsic volume, without constraining ordinary volume. More generally each \(j<k<d\) describes a genuinely intermediate order in Euclidean geometry. The minimizers have a \(j\)-dimensional large-direction disk and \(d-j\) directions of quadratically smaller scale, including when the optimized \(k\) is strictly intermediate. Thus the profile depends on the constrained index \(j\), not on the optimized \(k\). Both the exponent and the full thin-body geometry are shared across the possible higher orders. The coefficient depends on the ambient dimension, the two indices and the generating-sphere curvature through formula (3).

In fact, near-optimality for just one pair \(j\to k\) forces the complete asymptotic intrinsic-volume spectrum. For the same sequence and \(t_i=J_j(K_i)^{1/j}\),
\[
 \frac{J_\ell(K_i)}{t_i^{2\ell-j}}\longrightarrow
 C_{d,j,\ell,R}\qquad(j<\ell\le d),\qquad
 \frac{J_\ell(K_i)}{t_i^\ell}\longrightarrow
 \binom j\ell\frac{\kappa_j}{\kappa_{j-\ell}}\kappa_j^{-\ell/j}
                    \quad(1\le\ell\le j).
\]
The first assertion follows from (21) for every higher coefficient, using the full aligned anisotropic limit (4). The second follows from the isotropic collapse onto the \(j\)-disk of \(j\)-volume one, ordinary intrinsic-volume continuity, and (6). Thus every such near-minimizer is simultaneously near-minimizing for each higher order at the same prescribed \(J_j\), even if the original optimized index was intermediate. For \(k=d\) in Euclidean space this recovers exactly the earlier December 28 theorem, not a new priority claim. For \(j=d-1,k=d\) in any geometry it is the infinitesimal form of the finite-volume surface-area lens extremality, already known in all space forms by Drach–Tatarko. In the curved spaces with the generating balls specified here, the complete pairwise asymptotics follow from the local variance curvature, the exact higher-order section identity, and the Crofton normalization, rather than from any assumed curved Steiner formula for the geodesic bodies themselves: (19) uses only the ordinary Euclidean chart images. We make no claim for horoball or equidistant intersections, dimensions tending to infinity, or exact finite-volume optimizers for intermediate indices.
