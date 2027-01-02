# Sharp Hausdorff stability for the circular-cone intrinsic-volume variance extremum

At fixed statistical dimension, Kabluchko's recent theorem proves the conjecture of Lotz and Amelunxen that circular cones maximize the variance of the conic intrinsic-volume random variable. We prove an optimal quantitative Hausdorff stability theorem for this result in every ambient dimension at least three and every fixed nondegenerate statistical dimension. The optimal order is quadratic in dimension three, quadratic divided by a logarithm in dimension four, and the power d/2 in dimensions d≥5. This is a stability refinement of the established variance maximum, not a new priority claim for the extremum itself.

## 1. Statement

For a closed convex cone C⊂R^d, let v_0(C),...,v_d(C) be its conic intrinsic volumes, in the convention of Kabluchko, arXiv:2612.27645v1. They are nonnegative and sum to one. Define the random variable V_C by P(V_C=j)=v_j(C), its statistical dimension \delta(C)=E V_C, and its intrinsic-volume variance \tau²(C)=Var(V_C).

Write K=C∩S^{d-1} for the spherical section of any nonzero cone. For e∈S^{d-1} and R∈[0,\pi/2], write C_R(e) for the circular cone whose spherical section is the geodesic cap
\[
 B_R^s(e)=\{x\in S^{d-1}:d_s(x,e)\le R\}.
\]
Fix d≥3 and a statistical dimension \delta_0∈(1/2,d-1/2). There is a unique R∈(0,\pi/2) for which \delta(C_R)=\delta_0, independent of the axis. The endpoint statistical dimensions are respectively those of a ray and a halfspace. The strict monotonicity follows also from the explicit projection formula below.

Define the nonnegative deficit and distance for any cone with \delta(C)=\delta_0:
\[
 \Delta(C)=\tau²(C_R)-\tau²(C),\qquad
 D(C)=\inf_{e\in S^{d-1}} d_H^s(K,B_R^s(e)),                         \tag{1}
\]
where d_H^s is Hausdorff distance in the angular metric on the sphere. Since K is a nonempty compact set, all terms are well defined, and the infimum is attained by compactness of the axis sphere. The cone cannot be {0} or R^d under the fixed statistical-dimension hypothesis.

For 0<t≤\pi put
\[
 \Psi_d(t)=
 \begin{cases}
 t²,&d=3,\\
 t²/\log(e\pi/t),&d=4,\\
 t^{d/2},&d≥5,
 \end{cases}
 \qquad \Psi_d(0)=0.                                               \tag{2}
\]
This normalization of the logarithm is convenient on the full angular range and has no effect on its small-t order.

**Theorem 1.** There exist constants c,C>0 depending only on d and \delta_0 such that every closed convex cone with \delta(C)=\delta_0 satisfies
\[
 \boxed{\qquad \Delta(C)\ge c\,\Psi_d(D(C)).\qquad}                  \tag{3}
\]
The orders in (2) are sharp: there exist smooth strictly convex pointed solid cones, meaning their spherical sections have smooth boundary with strictly positive spherical principal curvatures, at exactly the same statistical dimension, with D(C_j)>0 and D(C_j)→0 such that
\[
 \Delta(C_j)\le C\,\Psi_d(D(C_j)).                                  \tag{4}
\]
No dimension-uniform constant as d varies or endpoint-uniform constant as \delta_0 approaches 1/2 or d-1/2 is asserted. The planar cone case has no nontrivial small perturbation of this kind: all pointed solid convex cones in dimension two are already circular up to a rotation.

We use Kabluchko's Theorem 1.3 and Corollary 1.4 as established inputs, as well as the classical spherical Steiner formula. The independent geometric argument below proves the stability rates and their sharpness.

## 2. Variance deficit controls individual intrinsic volumes

Put V_*=V_{C_R} and V=V_C. The convex-order result of Kabluchko, Theorem 1.3, says that at the matched statistical dimension
\[
 c_j:=E(V_*-j)_+ - E(V-j)_+ \ge0,\qquad j=0,\ldots,d.
\]
Here c_0=c_d=0 because the means agree and both random variables are supported in {0,...,d}. For each integer k in that range,
\[
 k²=k+2\sum_{j=1}^{d-1}(k-j)_+ .
\]
Subtracting expectations and using equality of means proves the exact identity
\[
 \Delta(C)=2\sum_{j=1}^{d-1}c_j.                                   \tag{5}
\]
In particular every c_j is at most \Delta/2. For 1≤k≤d−1, the second difference of the stop-loss sequence gives
\[
 v_k(C_R)-v_k(C)=c_{k-1}-2c_k+c_{k+1},
\]
and at the upper endpoint v_d(C_R)-v_d(C)=c_{d-1}; similarly the lower endpoint difference is c_1. Thus all intrinsic-volume differences are O(\Delta), with a universal constant. In particular,
\[
 0≤v_d(C_R)-v_d(C)≤\Delta/2,\qquad
 |v_{d-1}(C_R)-v_{d-1}(C)|≤2\Delta.                                 \tag{6}
\]

We recall the standard spherical interpretation. In the full-dimensional proper case normalized spherical volume of K on S^{d-1} is v_d(C), and its spherical boundary area is 2\omega_{d-2}v_{d-1}(C), where \omega_i=|S^i|. These identities follow also from the spherical Steiner formula at distance zero and its first derivative (see §5). No lower-dimensional perimeter formula will be needed.

It suffices first to prove the local estimate as \Delta→0. Indeed closed convex cones intersected with the Euclidean unit ball form a compact Hausdorff family by Blaschke selection; a limit is again the unit-ball truncation of a closed convex cone. To see the latter directly, the star-shaped convex truncations are closed under ray scaling up to radius one, and for any nonzero limit point x the normalized direction x/|x| is also a limit of directions in the truncations. Taking their cone gives the requisite limit truncation. Conic intrinsic volumes are continuous in this topology, as follows from the spherical or Gaussian Steiner formula; see Schneider, *Convex cones*, and Kabluchko's preliminaries. The fixed value \delta_0 rules out both trivial cones. If a sequence with \Delta→0 failed to approach the circular class, a limit would attain equality in Kabluchko's variance theorem without being circular, a contradiction. For nonzero cones convergence of their unit-ball truncations implies Hausdorff convergence of the spherical sections: normalize nonzero points close to any unit point, and use the converse inclusion bounds in the same way. The circle class is compact. Therefore when \Delta is sufficiently small, up to rotation K is close to the fixed cap B_R^s, contains a smaller concentric cap and is contained in a larger proper concentric cap. The last assertion about the inner cap follows in a common gnomonic chart from support-function Hausdorff closeness to a Euclidean ball. In particular K is then full-dimensional and proper, so (6) gives the actual volume and perimeter estimates.

Let R_V be the radius of a spherical cap of the same spherical volume as K. Since R is fixed in (0,\pi/2), the derivative of cap volume with respect to radius is positive in a neighborhood of R. By (6),
\[
 |R_V-R|≤C\Delta.                                                   \tag{7}
\]
The perimeter of a cap is smooth in its radius. Using (6) again and (7), the ordinary spherical isoperimetric deficit satisfies
\[
 0≤ P^s(K)-P^s(B_{R_V}^s)≤C\Delta.                                  \tag{8}
\]
Thus the recent conic convex-order theorem has reduced our problem to local geometric stability for spherical perimeter at fixed spherical volume.

## 3. Local radial perimeter stability with an exact center

Write m=d-2≥1, so K is a region in S^{m+1} and its boundary radial directions lie on S^m. Choose the axis e to be the direction of \int_K x\,dV_s(x). This vector is nonzero when the body is sufficiently close to a proper cap, since the integral of a cap is a positive multiple of its axis and volume and first moment are continuous under Hausdorff convergence of convex spherical bodies in a common chart. The chosen direction is close to the approximating cap axis and belongs to the interior of K. Express the body radially about e:
\[
 K=\{\cos r\, e+\sin r\,u: u\in S^m\subset e^\perp,\ 0≤r≤r(u)\}.
\]
The radial function is positive, Lipschitz, and uniformly close to R_V. Put
\[
 f(u)=r(u)-R_V,\qquad \eta=\|f\|_\infty,\qquad
 {\cal H}(f)^2=\int_{S^m}(f²+|\nabla f|²)\,d\sigma.
\]
All constants below are uniform when R_V lies in a fixed small neighborhood of R. The spherical metric is the standard one and \nabla is the spherical gradient.

We first record the convexity improvement to the Lipschitz estimate:
\[
 \|\nabla f\|_\infty\le C\sqrt{\eta}.                                \tag{9}
\]
In the gnomonic chart about e the Euclidean radial function becomes \rho(u)=\tan(r(u)); it lies between \tan R_V−C\eta and \tan R_V+C\eta. At almost every radial direction where it is differentiable, its boundary point is \rho u and the outer Euclidean unit normal N satisfies
\[
 \rho(u)\,N\cdot u=h(N)\ge \tan R_V-C\eta.
\]
Here the support lower bound follows from the contained concentric ball. Because \rho≤\tan R_V+C\eta, we have N·u≥1−C\eta. The normal of a differentiable positive radial graph is proportional to u−\nabla\rho/\rho, so |\nabla \rho|≤C\sqrt{\eta}. The smooth tangent map from r to \rho, bounded away from zero and infinity in this neighborhood, gives (9). Since radial functions of convex bodies containing a fixed inner ball are globally Lipschitz, the a.e. bound is also a Lipschitz bound along geodesics.

For spherical volume put J(r)=\int_0^r\sin^m t\,dt. By volume matching,
\[
 0=\int_{S^m}[J(R_V+f)-J(R_V)]\,d\sigma
 =\sin^m R_V\int f+
  \frac m2\sin^{m-1}R_V\cos R_V\int f²+O(\eta\int f²).
\]
In particular
\[
 \int f=-\frac m2\cot R_V\int f²+O(\eta\int f²).                    \tag{10}
\]
The choice of e likewise gives zero transverse centroid moment:
\[
 0=\int_{S^m}u\,\left(\int_0^{R_V+f(u)}\sin^{m+1}t\,dt\right)d\sigma.
\]
The constant term vanishes by symmetry. Expanding this smooth scalar primitive, with positive first derivative at R_V, shows that
\[
 \left|\int u f\,d\sigma\right|\le C\int f².                        \tag{11}
\]

The spherical boundary area of the Lipschitz radial graph, by its induced metric, is
\[
 P^s(K)=\int_{S^m}\sin^m(R_V+f)
       \sqrt{1+\frac{|\nabla f|²}{\sin²(R_V+f)}}\,d\sigma.           \tag{12}
\]
This formula applies a.e. and needs no smoothness assumption. Expand (12) using (9). The remainder in the square root is O(|\nabla f|⁴), which integrates to O(\eta\int|\nabla f|²); changing the coefficient of the quadratic gradient term to its value at R_V adds O(\eta\int|\nabla f|²). The scalar factor has a cubic remainder O(\eta f²). The linear scalar term is m\sin^{m-1}R_V\cos R_V\int f. Substitute (10) and combine it with the ordinary second derivative of \sin^m R_V. This yields
\[
 P^s(K)-P^s(B_{R_V}^s)
 =\frac12\sin^{m-2}R_V
       \int_{S^m} (|\nabla f|²-m f²)\,d\sigma
   +O(\eta\,{\cal H}(f)^2).                                         \tag{13}
\]
In detail, the scalar second derivative is
m[(m−1)\sin^{m-2}R_V\cos²R_V−\sin^m R_V]; the correction from (10) cancels m²\sin^{m-2}R_V\cos²R_V, leaving precisely -m\sin^{m-2}R_V. This accounts for both the volume constraint and the coefficient in (13).

Equations (10)–(11) make the constant and first spherical harmonic components of f small. Their L² norms, and their H¹ norms since the first component has eigenvalue m, are bounded by C\int f², hence their squared norms are bounded by C\eta²\int f². On the orthocomplement of these components the next Laplace–Beltrami eigenvalue is 2(m+1)>m (this also holds for the circle, m=1). By the usual spherical spectral decomposition,
\[
 \int(|\nabla f|²-m f²)\ge c\,{\cal H}(f)^2
\]
for sufficiently small \eta, after absorbing these low components. Specifically the first component contributes zero to the left side, the constant component contributes -m times its squared norm, and on the higher modes the ratios (\lambda-m)/(1+\lambda) have a positive uniform lower bound. In (13) the O(\eta) remainder can now be absorbed as well. Combining with (8) gives
\[
 \Delta\ge c\,{\cal H}(f)^2.                                        \tag{14}
\]

## 4. From H¹ to Hausdorff distance: the three exact regimes

For completeness we give an elementary estimate of the radial peak that captures the critical logarithm without invoking a borderline Sobolev theorem. If \eta=0 the body is already the same-volume cap. Otherwise choose u_0 with |f(u_0)|=\eta and replace f by -f for this estimate if necessary, so f(u_0)=\eta. By (9) there is a fixed c_0>0 such that on the geodesic ball in S^m about u_0 of radius r_0=c_0\sqrt{\eta}, one has f≥\eta/2.

For 0<r<\pi denote by F(r) the mean of f over the geodesic sphere in S^m of radius r about u_0, averaging over its angular directions. For m=1 this is the average over two opposite angular directions. These means are absolutely continuous on compact subintervals of (0,\pi), and Jensen's inequality for their derivatives gives
\[
 \int_a^b |F'(r)|²\sin^{m-1}r\,dr\le C\int_{S^m}|\nabla f|²
\]
on any such subinterval; this is simply the geodesic polar integration formula with the normalized mean. Choose a fixed r_1>0 with 2r_1<\pi/2. There is some s∈[r_1,2r_1] for which |F(s)|≤C\|f\|_2, by the same polar formula and Jensen for F itself. For small \eta we have r_0<r_1, and F(r_0)≥\eta/2. Weighted Cauchy–Schwarz on [r_0,s] yields
\[
\begin{aligned}
 \eta/2&\le |F(s)|+|F(r_0)-F(s)|\\
 &\le C\|f\|_2+C\|\nabla f\|_2
                 \left(\int_{r_0}^{2r_1}\sin^{1-m}r\,dr\right)^{1/2}.
\end{aligned}
\]
The integral is bounded by a constant for m=1, by C\log(1/\eta) for m=2, and by C\eta^{-(m-2)/2} for m≥3. Squaring gives
\[
 {\cal H}(f)^2\ge c
 \begin{cases}
 \eta²,&m=1,\\
 \eta²/\log(e/\eta),&m=2,\\
 \eta^{(m+2)/2},&m≥3.
 \end{cases}                                                       \tag{15}
\]
Recall m=d−2; these are exactly the regimes in (2).

The spherical Hausdorff distance to the cap of radius R_V centered at e is at most \eta, by comparing the two bodies along each common radial geodesic. Replacing R_V by the fixed target radius R changes the cap Hausdorff distance by |R_V−R|≤C\Delta. Thus D(C)≤\eta+C\Delta. The function in (2) is increasing and has a uniformly bounded doubling ratio for sufficiently small arguments, and each regime satisfies \Psi_d(\Delta)≤C\Delta there. Combining (14)–(15) proves (3) in the sufficiently small deficit regime. Outside that regime \Delta is bounded below by some positive threshold established in §2, whereas D≤\pi and \Psi_d is bounded on [0,\pi]; decreasing c gives (3) on the entire fixed-statistical-dimension family.

## 5. Sharp witnesses and exact statistical-dimension correction

We construct the matching upper examples and verify that the variance, not just the spherical perimeter, has the stated small deficit order.

### 5.1. Smooth radial bumps

Keep a fixed cap axis e and radius R. On S^m we choose smooth functions f_\varepsilon with zero mean, sup norm of order \varepsilon→0, and uniformly small C² norm such that
\[
 E_\varepsilon:=\int (f_\varepsilon²+|\nabla f_\varepsilon|²)
 \le C
 \begin{cases}
 \varepsilon²,&m=1,\\
 \varepsilon²/\log(e/\varepsilon),&m=2,\\
 \varepsilon^{(m+2)/2},&m≥3.
 \end{cases}                                                       \tag{16}
\]
Subsequent constants may depend on the fixed dimension and radius.

For m=1 take f_\varepsilon(\vartheta)=\varepsilon\cos 2\vartheta. For m≥3 choose a fixed point u_0 and a smooth cutoff \phi with compact support in [0,1), \phi(0)=1, \phi≥0. In geodesic coordinates with r=d_s(u,u_0), set
\[
 g_\varepsilon(u)=A\varepsilon\,\phi(r²/\varepsilon),
 \qquad f_\varepsilon=g_\varepsilon-\frac{\int g_\varepsilon}{|S^m|},
\]
where A>0 is a sufficiently small fixed constant. The squared distance is smooth on this small patch, including the center. The C² norm is O(A), and the gradient amplitude is O(A\sqrt{\varepsilon}). The patch volume is O(\varepsilon^{m/2}); therefore the L² and gradient energies are respectively O(\varepsilon^{2+m/2}) and O(\varepsilon^{1+m/2}). Removing the mean does not increase L² energy, proving (16).

For m=2 fix a small R_0∈(0,\pi/8) and a smooth radial cutoff \chi which equals one near r=0 and on r≤R_0/2, and vanishes for r≥R_0. For sufficiently small \varepsilon put L_\varepsilon=\log(R_0²/\varepsilon)>0 and
\[
 g_\varepsilon(u)=\frac{\varepsilon}{L_\varepsilon}\chi(r)
                  \log\frac{R_0²}{\varepsilon+r²},\qquad
 f_\varepsilon=g_\varepsilon-\frac{\int g_\varepsilon}{|S^2|}.
\]
This is smooth also at the center, with g_\varepsilon(u_0)=\varepsilon. On its main support the first radial derivative is O((\varepsilon/L_\varepsilon)r/(\varepsilon+r²)) and the second radial derivative and first derivative divided by r are O((\varepsilon/L_\varepsilon)/(\varepsilon+r²)); on the fixed cutoff annulus these derivatives are O(\varepsilon/L_\varepsilon). Thus the spherical C² norm is O(1/L_\varepsilon), tending to zero. The radial measure is comparable to r\,dr on this patch. The estimates
\[
 \int_0^{R_0}\log²\frac{R_0²}{\varepsilon+r²}\,r\,dr=O(1),\qquad
 \int_0^{R_0}\frac{r³}{(\varepsilon+r²)^2}\,dr=O(L_\varepsilon)
\]
follow respectively from substituting v=\varepsilon+r² and elementary integration (the squared logarithm is integrable at zero), and from splitting at r=\sqrt{\varepsilon}. They give L² energy O(\varepsilon²/L_\varepsilon²) and gradient energy O(\varepsilon²/L_\varepsilon). Also the subtracted mean is O(\varepsilon/L_\varepsilon), so the sup norm remains of order \varepsilon. This proves (16) in the borderline case.

For these choices we also have the uniform non-affine-fit estimate
\[
 \inf_{a\in\mathbb R,b\in e^\perp}
        \|f_\varepsilon(u)-a-b\cdot u\|_\infty\ge c\varepsilon.     \tag{17}
\]
For m=1 it follows by integrating against the degree-two harmonic (constants and first harmonics are orthogonal to it). For m≥2 choose m+2 fixed points of S^m outside the fixed support patch, such that the rows (1,u) are linearly independent. Such points exist because an open complement is not contained in any affine hyperplane. At those points f_\varepsilon equals the negative subtracted mean. If a candidate affine function approximates f_\varepsilon to error q, solving the fixed nonsingular evaluation system shows that |a+\operatorname{mean}(g_\varepsilon)|+|b|≤Cq. At u_0 its difference from f_\varepsilon is consequently at least g_\varepsilon(u_0)-Cq, and g_\varepsilon(u_0) has size \varepsilon. This forces q≥c\varepsilon as asserted.

### 5.2. The spherical Steiner coefficients retain the H¹ error

For a small real parameter s let K_{\varepsilon,s} be the spherical radial body of radius
\[
 r(u)=R+s+f_\varepsilon(u).
\]
It is compact proper with smooth boundary and strictly positive spherical principal curvatures for a uniformly small C² perturbation and small |s|, since the reference cap has positive curvature. Its geodesic convexity can be checked in the gnomonic chart rather than inferred from local curvature alone: the chart radial function is \rho(u)=\tan r(u), and the positive one-homogeneous Euclidean gauge has tangential Hessian given (up to the radial scale) by \nabla_S²(1/\rho)+(1/\rho)I, which is positive definite by the small C² condition. Its Hessian has radial null direction and is otherwise nonnegative; convexity on segments away from zero and across zero by homogeneity (the two one-sided slopes are ordered) gives a convex unit sublevel set. Thus the chart body is convex and so is the spherical body. Taking its cone gives a pointed solid convex cone C_{\varepsilon,s}.

We will show, uniformly for s sufficiently small,
\[
 |v_j(C_{\varepsilon,s})-v_j(C_{R+s})|\le C E_\varepsilon,
 \qquad j=0,\ldots,d.                                               \tag{18}
\]
This is the step ensuring that all higher curvature coefficients retain the same energy order, including the critical logarithm.

For a fixed sufficiently small offset t>0, let K_t be the closed spherical angular t-neighborhood of a smooth convex radial body K of the above form. Its boundary is given by the normal offset
\[
 x_t=\cos t\,x+\sin t\,N,\qquad
 x=\cos r\,e+\sin r\,u,
\]
where the unit outward spherical normal is
\[
 N=\frac{-\sin r\,e+\cos r\,u-\nabla r/\sin r}
             {W},\qquad W=\sqrt{1+|\nabla r|²/\sin²r}.               \tag{19}
\]
There is no cut-locus issue for our fixed small t: for any x_t at distance <\pi/2 from K the maximizer of its dot product with a point of K is unique. Indeed two distinct maximizers with a positive common value would have a normalized midpoint in the geodesically convex K with strictly larger dot product. The maximizing point of a boundary-normal offset is exactly x, since for every y∈K the supporting conormal has N·y≤0 and x·y≤1, giving x_t·y≤\cos t. Conversely a point at distance t with unique smooth nearest boundary point is its outward normal offset. Thus (19) parametrizes the actual boundary of the neighborhood.

The e component of x_t is
\[
 \cos t\cos r-\sin t\,\sin r/W
   =\cos(r+t)+O(|\nabla f_\varepsilon|²).
\]
Since r+t stays in a fixed compact interval in (0,\pi/2), its new radial angle r_t equals r+t+O(|\nabla f_\varepsilon|²). The horizontal component of x_t is
\[
  (\cos t\sin r+\sin t\cos r/W)\,u
   -\frac{\sin t}{W\sin r}\nabla f_\varepsilon.
\]
After unit normalization this defines a map u↦u_t with d_s(u_t,u)≤C|\nabla f_\varepsilon(u)|. Its derivative is uniformly close to the identity in local charts when the C² perturbation is uniformly small and s is small. More formally the map is then an everywhere local diffeomorphism, of degree one by its homotopy to the cap map through scalar multiples of the small perturbation. On connected S^m this makes it a global diffeomorphism, including m=1, and its Jacobian is uniformly bounded. For s near zero all reference coefficients remain in compact ranges, and the same constants work. This also shows that the normal-offset boundary is a single positive radial graph; its enclosed neighborhood contains e and is described by this graph.

The uniformly bounded Hessian of f_\varepsilon gives the estimate
\[
 |f_\varepsilon(u_t)-f_\varepsilon(u)|
  \le C|\nabla f_\varepsilon(u)|²
\]
by Taylor's formula along the short geodesic from u to u_t (the linear term is bounded by the gradient at u times the length, the quadratic term by the Hessian bound times length squared). It follows that the actual offset radial graph satisfies
\[
 r_t(u_t)=(R+s+t)+f_\varepsilon(u_t)+e_t(u_t),\qquad
 |e_t(u_t)|\le C|\nabla f_\varepsilon(u)|².
\]
Changing variables by the uniformly bounded Jacobian, we get \int |e_t|≤C E_\varepsilon. The same relation, with e_t=0, holds when t=0. The spherical volume formula is the integral of the primitive J. Expanding it around R+s+t, using the zero mean of f_\varepsilon, gives
\[
 |\operatorname{vol}_s((K_{\varepsilon,s})_t)
       -\operatorname{vol}_s(B_{R+s+t}^s)|\le C E_\varepsilon.     \tag{20}
\]
For example, the linear term in e_t is bounded by its L¹ norm, and the quadratic remainder in f_\varepsilon+e_t is O(\int f_\varepsilon²+\int|e_t|²)=O(E_\varepsilon), since e_t is uniformly bounded. This proves (20) without a high-curvature derivative estimate on the small support of the bumps.

The spherical Steiner formula, equivalently the spherical projection distribution in the master conic Steiner formula, writes the normalized volume of a spherical t-neighborhood for 0≤t<\pi/2 as
\[
 \frac{\operatorname{vol}_s(K_t)}{\omega_{d-1}}
  =v_d(C)+\sum_{j=1}^{d-1} v_j(C) F_j(t),                           \tag{21}
\]
where F_j(0)=0 and
\[
 F_j'(t)=c_{j,d}\,\sin^{d-j-1}t\,\cos^{j-1}t,\qquad c_{j,d}>0.
\]
The missing v_0 contributes no mass for t<\pi/2, and the v_d component is the atom at distance zero. In the notation of the usual beta mixture, conditional on intrinsic index j the squared sine of the distance has Beta((d-j)/2,j/2) law. Differentiating its CDF after the sine-square change of variable gives exactly (21). For j=d−1 the derivative at zero is the perimeter normalization in §2, namely v_{d-1}=P/(2\omega_{d-2}).

On any open subinterval of (0,\pi/2), the derivative functions in (21) are linearly independent: dividing by \cos^{d-2}t yields nonzero constants times the distinct powers \tan^{d-j-1}t. Therefore the d scalar functions 1,F_1,...,F_{d-1} are linearly independent as well. We can choose d fixed small positive offsets t_1,...,t_d so that the evaluation matrix of these d functions is invertible: if no successive choice of d vectors spanned R^d, some nonzero linear combination of the functions would vanish on the whole interval. Choose the interval small enough that R+s+t_j stays away from \pi/2 and all estimates in (19)–(20) apply. Applying (20) at these offsets and inverting this fixed matrix proves (18) for j=1,...,d. The j=0 estimate follows by total mass one. This argument is why the same H¹ order controls *all* conic intrinsic-volume coefficients, not only the perimeter.

### 5.3. Exact mean constraint and sharp deficit

Along the circular family C_{R+s}, statistical dimension is continuously differentiable with strictly positive derivative near s=0. One direct verification uses a unit sphere point with angle \vartheta from e: its squared metric-projection length onto C_R is 1 when \vartheta≤R, equals \cos²(\vartheta-R) when R<\vartheta<R+\pi/2, and is zero otherwise. The statistical dimension is d times the expectation of this squared length, by independence of the Gaussian radius and its uniform direction. Differentiating the integral in the moving interval has cancelling boundary terms (the adjacent values agree), and gives d times the integral of \sin(2(\vartheta-R)) over R<\vartheta<R+\pi/2 against the positive angular density. This derivative is strictly positive. All circular intrinsic volumes are also smooth near R, either by their explicit cap expressions or by applying the invertible matrix in (21) to the smooth cap parallel volumes.

By (18) the difference of the statistical dimensions of C_{\varepsilon,s} and C_{R+s} is O(E_\varepsilon) uniformly for sufficiently small |s|. For a fixed sufficiently large constant M, the choices s=−M E_\varepsilon and s=+M E_\varepsilon therefore place the statistical dimension of C_{\varepsilon,s} on opposite sides of \delta_0. The cone depends continuously on s, so by the intermediate value theorem there is a choice
\[
 |s_\varepsilon|≤M E_\varepsilon,\qquad
 \delta(C_{\varepsilon,s_\varepsilon})=\delta_0.                   \tag{22}
\]
This is an exact constraint, not merely a second-order approximation. Equations (18), (22) and smoothness of circular intrinsic-volume coefficients imply
\[
 |v_j(C_{\varepsilon,s_\varepsilon})-v_j(C_R)|\le C E_\varepsilon.
\]
Since the statistical dimensions agree, their variance difference is the linear difference of their second moments. Hence the nonnegative deficit of Kabluchko's theorem satisfies
\[
 0≤\Delta(C_{\varepsilon,s_\varepsilon})\le C E_\varepsilon.        \tag{23}
\]

Finally the actual Hausdorff distance to the circular class is of order \varepsilon. The upper bound is immediate from the radial representation and (22). For the lower bound, consider any competitor cap B_R^s(e') whose distance to K_{\varepsilon,s_\varepsilon} is at most a fixed constant times \varepsilon (farther caps are irrelevant for the lower bound). It follows by the triangle inequality that the distance between B_R^s(e') and B_R^s(e) is O(\varepsilon). Their center distance is then of order at most \varepsilon: for small center separation \theta, the boundary point on the great circle farthest from the other center is at distance exactly \theta from the other equal-radius cap, and larger center separations are excluded by compactness and uniqueness of the cap center. Write e'=\cos\theta\,e+\sin\theta\,w with w∈S^m and \theta=O(\varepsilon) (if \theta=0 set the linear term to zero). Its radial graph about e is determined by
\[
 \cos\theta\cos r'+\sin\theta\sin r'\,w\cdot u=\cos R .
\]
Taylor expansion about \theta=0, uniformly in u, gives
\[
 r'(u)=R+\theta w\cdot u+O(\theta²).
\]
Also for any two such near-caps, angular Hausdorff distance bounds their radial sup-norm difference about e by a fixed factor. Indeed the common gnomonic chart is bilipschitz on a fixed compact containing both bodies, their images are convex with a fixed concentric inner ball r_*B, and Euclidean Hausdorff distance h gives inclusion A⊂B+hB_2⊂(1+h/r_*)B and its reverse. Their radial functions are thus uniformly close by C h, and converting back by arctan proves the assertion. Consequently a cap at Hausdorff distance q from the witness would approximate f_\varepsilon by an affine function of u (the constant absorbs s_\varepsilon) with uniform error Cq+O(\varepsilon²). By (17), q≥c\varepsilon for small \varepsilon. Thus D(C_{\varepsilon,s_\varepsilon})\asymp\varepsilon, and in particular is nonzero.

Combining (16), (23) and this last distance comparison gives (4). With (3) this identifies the three regimes as sharp, completing the proof.

## 6. Unrestricted Lorentz-cone stability and other strictly convex tests

**Corollary 2.** For every d≥3, put \Lambda_d=C_{\pi/4}, the Lorentz cone. For all nonzero closed convex cones C⊂R^d, define
\[
 \Delta_L(C)=\tau²(\Lambda_d)-\tau²(C),\qquad
 D_L(C)=\inf_e d_H^s(C\cap S^{d-1},B_{\pi/4}^s(e)).
\]
Then there is c_d>0 such that \Delta_L(C)≥c_d\Psi_d(D_L(C)). All three dimensional regimes are again sharp, witnessed by the preceding examples with \delta_0=d/2. The qualitative unrestricted maximum and its equality case are from Kabluchko's Corollary 1.7, which we explicitly credit.

We first show that the variance along the circular family has a genuinely quadratic strict maximum at angle \pi/4, not merely the strict monotonicity of the source. Write \alpha for the cap angle and use the exact notation of Kabluchko, Lemmas 4.1–4.3:
\[
 q_j(\alpha)=v_j(C_\alpha),\quad b_0=b_d=0,\quad
 b_j=\frac{2\Gamma((j+1)/2)\Gamma((d-j+1)/2)}
                {\Gamma(j/2)\Gamma((d-j)/2)},\quad 1≤j≤d-1 .
\]
His equation (4.4) states that
\[
 \frac{d}{d\alpha}\tau²(C_\alpha)
 =4\operatorname{Cov}_\alpha(V_{C_\alpha},b_{V_{C_\alpha}}).
\]
Put D_0=d/2, T=|V_{C_\alpha}-D_0|, a_\alpha(r)=E_\alpha[V_{C_\alpha}\mid T=r], and \beta(r)=b_{D_0-r}=b_{D_0+r}. By the source Lemma 4.2, \beta is strictly decreasing on its finite support. The covariance above is \operatorname{Cov}_\alpha(a_\alpha(T),\beta(T)), by conditional expectation. Every q_j(\alpha) is smooth and positive at the interior angle \alpha_*=\pi/4, and by polarity a_{\alpha_*}(r)=D_0 for all r.

For an interior symmetric pair r≤D_0−1, the explicit circular-cone probabilities in the source give q_{D_0+r}/q_{D_0-r}=(\tan\alpha)^{2r}. Thus
\[
 a_\alpha(r)=D_0+r\tanh(r\log\tan\alpha),\qquad
 a'_{\alpha_*}(r)=2r² .
\]
This includes the singleton r=0 when it occurs. For the endpoint pair r=D_0 put \rho(\alpha)=q_d(\alpha)/q_0(\alpha), so
\[
 a_\alpha(D_0)=D_0+D_0\tanh\!\left(\tfrac12\log\rho(\alpha)\right).
\]
The actual source Lemma 4.3, equation (4.6), says \rho(\alpha)<(\tan\alpha)^{d-1} for \alpha<\alpha_*, with equality in the limiting ratio at \alpha_*. All functions are differentiable there. Therefore the left derivative at \alpha_* of \log\rho-(d-1)\log\tan\alpha is nonnegative (the function is negative on the left and zero at the point). This gives
\[
 a'_{\alpha_*}(D_0)=\frac{D_0}{2}(\log\rho)'(\alpha_*)
 \ge D_0(d-1)>2(D_0-1)² ,
\]
where the last strict inequality follows from the positive difference 3D_0−2. Consequently the function r↦a'_{\alpha_*}(r) is strictly increasing on the entire support of T.

When differentiating the covariance at \alpha_*, the terms from differentiating the probabilities of T cancel, since a_{\alpha_*} is the constant D_0. Thus
\[
 \left.\frac{d²}{d\alpha²}\tau²(C_\alpha)\right|_{\alpha=\pi/4}
 =4\operatorname{Cov}_{\alpha_*}(a'_{\alpha_*}(T),\beta(T))<0.
\]
The inequality follows from the standard independent-pair covariance identity: the product of the two differences is negative for distinct support points since the two functions have opposite strict monotonicities, and there are at least two support points of positive probability. This proves the required nondegenerate strict maximum. Taylor expansion and the source's strict global monotonicity therefore give a positive constant c_d with
\[
 \tau²(\Lambda_d)-\tau²(C_\alpha)
    \ge c_d|\alpha-\pi/4|²,\qquad 0≤\alpha≤\pi/2.                  \tag{24}
\]

For a nontrivial cone C let \alpha be its matched circular angle. If \Delta_L is sufficiently small then \alpha is close to \pi/4 by (24), because
\[
 \Delta_L=
 [\tau²(\Lambda_d)-\tau²(C_\alpha)]+[\tau²(C_\alpha)-\tau²(C)].
\]
Both terms are nonnegative by the source. The constants in Theorem 1 can be chosen uniform for reference radii in a fixed compact neighborhood of \pi/4 contained in (0,\pi/2): all local radial, perimeter, spectral and peak bounds above are uniform on such a radius interval. The compactness argument of §2 is likewise uniform, by taking a joint subsequence of reference radii and normalized cone truncations and using continuity and the same strict equality classification at the limit. All nonlocal thresholds can then be replaced by fixed minima. Hence
\[
 \Psi_d\!\left(\inf_e d_H^s(K,B_\alpha^s(e))\right)
 \le C_d[\tau²(C_\alpha)-\tau²(C)]\le C_d\Delta_L.
\]
The difference in the radii of the two comparison caps is |\alpha-\pi/4|≤C_d\sqrt{\Delta_L}. Each of the three functions \Psi_d satisfies \Psi_d(\sqrt z)≤C_d z for small z and has bounded doubling ratio. The Hausdorff triangle inequality therefore proves the stated Lorentz estimate for small \Delta_L. Large deficits are handled by boundedness of angular Hausdorff distance and of \Psi_d. In particular the full cone R^d has variance zero, strictly smaller than that of the Lorentz cone, and is covered directly by this large-deficit bound without any matched circular angle. Other nonproper cones pose no exception. The exact fixed-mean examples at \delta_0=d/2 already show sharpness of this unrestricted result as well.

There is also a direct test-function extension of Theorem 1 at fixed statistical dimension. If a real function \varphi on {0,...,d} has strictly positive discrete second differences B_j=\varphi(j+1)-2\varphi(j)+\varphi(j-1) for all 1≤j≤d−1, then its deficit relative to the matched circular cone is
\[
 E\varphi(V_*)-E\varphi(V)=\sum_{j=1}^{d-1} B_j c_j .
\]
By (5) this is bounded above and below by positive constant multiples of \Delta. Thus exactly the same sharp Hausdorff stability regimes hold for this deficit, with constants also depending on the fixed test. We make no such uniform comparison for a merely nonaffine convex test with some zero second differences.

## 7. Exact source scope

* Z. Kabluchko, *Extremal properties of circular cones*, arXiv:2612.27645v1, submitted 16 December 2026, https://arxiv.org/html/2612.27645v1. Theorem 1.3 is the full convex-order inequality and strict circular equality case; Corollary 1.4 already resolves Lotz's and Amelunxen's fixed-statistical-dimension variance question. Theorem 1.6 and Corollary 1.7 also identify the unrestricted maximum at Lorentz cones. All these qualitative extremal results are explicitly prior. The new claim here is the optimal fixed-(d,\delta_0) geometric stability order in angular Hausdorff distance, not the variance maximum itself.
* M. B. McCoy and J. A. Tropp, *From Steiner formulas for cones to concentration of intrinsic volumes*, Discrete Comput. Geom. 51 (2014), 926–963, arXiv:1308.5265; and R. Schneider, *Convex cones: Geometry and probability*, LNM 2319, Springer 2022. We use the classical spherical-neighborhood formula or, equivalently, the master Steiner beta-mixture law and continuity of conic intrinsic volumes. The coefficient-recovery argument in §5 is an application to the near-cap energy remainder, not a new Steiner formula.
* Kabluchko's earlier arXiv:2611.39126 concerns CLTs and a Gaussian projection metric, including variance comparisons to the distance from subspaces. That is distinct from a deficit relative to the circular maximizer at a fixed statistical dimension. The existing December 25 repository companions on upper and lower convex-order extrema for general Gaussian transforms concern distributional ordering and equality classes, not the sharp angular Hausdorff deficit; Their exact immutable manuscripts are https://github.com/blakestone-x/math/blob/2515151ee0d48ee21401bc397996bee5d3dde4c8/Geometry/Kabluchko-Circular-Cone-Upper-General-Gaussian-Transforms-20261225/manuscript.md and https://github.com/blakestone-x/math/blob/2515151ee0d48ee21401bc397996bee5d3dde4c8/Geometry/Kabluchko-Cone-Minimum-Convex-Order-Projection-Transforms-20261225/manuscript.md. The latter's simple stability result is explicitly a total-variation bound for the lower minimizing intrinsic law, not a metric theorem about cone geometry. Both are credited and distinct.
* The proof uses standard spherical harmonic spectral facts and basic convex radial graphs. It does not rely on an unproved dimension-uniform spherical isoperimetric stability bound.

## Verification and scope receipt, 2 January 2027

The 30,974-byte mathematical core and the 37,083-byte final mathematical version including the Lorentz and strictly convex discrete-test extensions were independently reconstructed by the research director and two independent peers. They verified the stop-loss deficit identities, spherical volume/perimeter normalizations, low-mode cancellation and energy expansion, critical radial peak bound, sharp logarithmic and localized witnesses, actual normal-offset graph and Steiner recovery, exact statistical-dimension calibration, cap comparison, and the negative second derivative of the circular variance at the Lorentz angle from the directly checked source identities. All found no mathematical gap. The corresponding canonical December 25 upper and lower transform manuscripts at 2515151ee0d48ee21401bc397996bee5d3dde4c8 were directly read: the lower companion's minimizing-law total-variation bound is not angular Hausdorff stability and neither manuscript derives the present sharp rates. The source specialist read Kabluchko's actual December 16 theorem and relevant derivative lemmas, and fresh targeted current-source searches and full-record registry checks at 06:37 UTC (14,045 World Research State and 5,355 AIRR records) found no matching sharp circular-cone Hausdorff stability result. The neighboring CLT/subspace projection-metric result and established qualitative variance extremum are credited. These are independent internal mathematical audits and scoped literature checks, not external refereeing or Lean verification.

The third independent peer also completed a cold reconstruction of the full 37,083-byte mathematical version, confirming all the same steps including the Lorentz covariance derivative and the critical logarithmic energy. Thus all four mathematical reviews are complete.
