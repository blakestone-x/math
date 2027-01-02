# Sharp shape stability for the circular-cone mean metric projection extremum

Kabluchko's Proposition 5.2 and Theorem 1.14 establish that circular cones maximize the norm of the Gaussian mean metric projection at fixed statistical dimension; Corollary 1.15 identifies the unrestricted Lorentz-cone maximum. We prove optimal angular Hausdorff stability for both established extrema. As for the companion intrinsic-volume variance theorem, the optimal deficit order is quadratic in ambient dimension three, quadratic divided by a logarithm in dimension four, and the power d/2 in dimensions d≥5. We use the companion sharp transform stop-loss stability theorem and prove that its explicit shape witnesses also have the correct deficit for the mean projection. A nondegenerate scalar maximum at the Lorentz angle handles the unrestricted case.

## 1. Statement

Use closed convex cones C⊂R^d, d≥3, with Gaussian mean projection
\[
 m_C=E\Pi_C(g),
\]
where g is standard Gaussian and \Pi_C is Euclidean metric projection. Their statistical dimension is \delta(C)=E\|\Pi_C(g)\|². Denote by C_R(e) the circular cone with spherical cap B_R^s(e) about axis e and angular radius R, and when no axis is needed write C_R. Fix \delta_0∈(1/2,d-1/2), and let R∈(0,\pi/2) be its matched circular angle, so \delta(C_R)=\delta_0. For a nonzero cone with this statistical dimension put
\[
 D_R(C)=\inf_e d_H^s(C\cap S^{d-1},B_R^s(e)),\qquad
 \Delta_m(C)=\|m_{C_R}\|-\|m_C\|.
\]
By Kabluchko Theorem 1.14 this deficit is nonnegative. Write
\[
 \Psi_d(u)=
 \begin{cases}
 u²,&d=3,\\
 u²/\log(e\pi/u),&d=4,\\
 u^{d/2},&d≥5
 \end{cases}
 \qquad (0<u≤\pi),\quad \Psi_d(0)=0.
\]

**Theorem 1.** For every fixed d and \delta_0 as above, there is c>0 with
\[
 \Delta_m(C)\ge c\,\Psi_d(D_R(C)).                                  \tag{1}
\]
The order is sharp among smooth strictly positively curved proper spherical cone sections, at exactly \delta_0.

**Theorem 2.** For the Lorentz cone \Lambda_d=C_{\pi/4}, define the unrestricted deficit and distance
\[
 \Delta_{m,L}(C)=\|m_{\Lambda_d}\|-\|m_C\|,
 \qquad D_L(C)=D_{\pi/4}(C)
\]
for every nonzero closed convex cone C. There is c_d>0 such that \Delta_{m,L}(C)≥c_d\Psi_d(D_L(C)), and the order is sharp. The fixed-mean witnesses with \delta_0=d/2 already suffice.

Neither the qualitative mean norm extremum nor its equality case is claimed as new. These were established in the cited December 2026 source; the new assertions are the metric stability orders.

## 2. Fixed statistical dimension lower estimate via the strict convex test

Write U uniform on S^{d-1}, \rho=\|g\|, \sigma for normalized spherical area, and H_C(u)=\|\Pi_C(u)\|². Kabluchko's exact spherical representation Lemma 5.1, equation (5.1), states
\[
 m_C=\frac{E\rho³}{2}\int uH_C(u)\,d\sigma(u),\qquad
 \delta(C)=d\int H_C(u)\,d\sigma(u).
\]
The established directional inequality in his Proposition 5.2 follows by applying a strictly convex function
\[
 \Phi_R(h)=\frac23[h^{3/2}\cos R+(1-h)^{3/2}\sin R],\quad 0≤h≤1.
\]
Indeed the source equations (5.6)–(5.7) prove for every e, with C_*=C_R(e) of the prescribed statistical dimension,
\[
 \langle m_{C_*}-m_C,e\rangle
  \ge \frac{E\rho³}{2}\left[E\Phi_R(H_{C_*}(U))-E\Phi_R(H_C(U))\right].           \tag{2}
\]
The test \Phi_R is finite continuous and strictly convex on (0,1), since R is interior. Its derivative is \sqrt h\cos R-\sqrt{1-h}\sin R. We take this pointwise optimization and the directional deficit inequality from the actual source, not as a new result.

If m_C≠0, choose e=m_C/\|m_C\|; otherwise choose any unit e. Rotational symmetry gives m_{C_R(e)}=\|m_{C_R}\|e. Thus the left side of (2) is exactly \Delta_m(C). The right-side expectation is independent of the target axis and is the nonaffine convex-test deficit of the companion *Sharp geometric stability for all upper projection-transform stop-loss extrema of convex cones*, Theorem (2), in the spherical case with transform f(h)=h and prescribed mean \delta_0/d. That theorem gives a lower bound by c\Psi_d(D_R(C)) for this precise test. This proves (1). (The immutable transform-parent link will be inserted after publication.)

The constants can be taken uniform over R in a compact neighborhood of \pi/4. To justify this rather than infer it from merely pointwise constants, the norm argument of the transform theorem gives uniform coefficient control for hinges in any fixed compact subset of (0,1): choose fixed nonempty tail-integration intervals lying strictly to the left and right of that subset. On the space of zero-total-mass coefficient vectors each interval's tail L¹ seminorm is a genuine norm, by analyticity and independence of the beta mixtures. Its positive minimum on the unit \ell_1 sphere depends only on d and the intervals. For each matched-mean pair, single crossing and equal means make its hinge deficit dominate the entire same-sign interval on one side. Thus the uniform norm bound is independent of R. Integrating over, for example, a fixed compact interval [1/4,3/4] against the second derivative of \Phi_R gives a uniform bound because
\[
 \Phi_R''(h)=\frac{\cos R}{2\sqrt h}
            +\frac{\sin R}{2\sqrt{1-h}}
\]
is uniformly positive there. Finally the local cone geometric stability estimate of the variance parent is uniform for reference angles in such compact neighborhoods, as established in its unrestricted Lorentz corollary. The resulting constants in (1) therefore have the required uniformity.

## 3. Sharp witnesses for the mean projection itself

For the matching upper order, use the mean-zero smooth radial witnesses f_\varepsilon on S^m, m=d−2, from the geometric variance parent, §§5.1–5.3. Their energy E_\varepsilon=\int(f_\varepsilon²+|\nabla f_\varepsilon|²) has the exact upper order
\[
 E_\varepsilon\le C\Psi_d(\varepsilon),
\]
their sup norm is of order \varepsilon and their C² norm is uniformly small. The same parent produces an exact statistical-dimension correction z_\varepsilon=O(E_\varepsilon) so the spherical radial bodies K_\varepsilon with angular radius function r(u)=R+z_\varepsilon+f_\varepsilon(u) about the reference axis e have cone C_\varepsilon satisfying \delta(C_\varepsilon)=\delta_0. Their angular Hausdorff distance to the fixed circular class is of exact order \varepsilon. In the critical case the parent uses the explicit smooth logarithmic bump and proves its H¹ energy bound; we import that construction, not a new heuristic witness.

We need a bound by C E_\varepsilon for the mean projection deficit to ensure that this different functional has the same sharp rates. Write (K_\varepsilon)_t for the closed angular t-neighborhood in S^{d-1} and use the layer-cake formula
\[
 H_{C_\varepsilon}(u)=\int_0^{\pi/2}
                 \sin(2t)\,1_{\{u\in (K_\varepsilon)_t\}}\,dt .    \tag{3}
\]
To verify it, if the angular distance \theta of u to K_\varepsilon is <\pi/2, the projection length is \cos\theta and integrating \sin(2t) from \theta to \pi/2 gives \cos²\theta. If the distance is ≥\pi/2, both sides are zero. This includes all cone projection cases by the standard spherical representation in the source Lemma 2.1. The endpoint t=\pi/2 is irrelevant to the integral.

In §5.2 of the variance parent we proved the radial offset expansion for each fixed small positive t. Here we require uniformity for every 0≤t<\pi/2, including offsets exceeding the hemisphere. We verify this explicitly. For the reference body let r_*=R+z_\varepsilon. A point on \partial K_\varepsilon has coordinates x=\cos r\,e+\sin r\,u, and its unit outer normal is
\[
 N=\frac{-\sin r\,e+\cos r\,u-\nabla f_\varepsilon/\sin r}
             {W},\qquad W=(1+|\nabla f_\varepsilon|²/\sin²r)^{1/2}.
\]
For 0<t<\pi/2, the normal offset x_t=\cos t\,x+\sin t\,N lies at exact distance t from K_\varepsilon. Indeed N·y≤0 for all y∈K_\varepsilon by the supporting spherical hyperplane at x, and x·y≤1, so x_t·y≤\cos t with equality at y=x. Conversely any point at distance t has a unique nearest point in K_\varepsilon, because its positive maximal dot product cannot be attained at two distinct points (the normalized midpoint would increase the value), and that point is on the smooth boundary. The minimizing geodesic meets the boundary normally. Hence these normal offsets parametrize the actual boundary of the full t-neighborhood, not merely a parallel immersed surface.

The e component of x_t equals
\[
 \cos t\cos r-\sin t\sin r/W=\cos(r+t)+O(|\nabla f_\varepsilon|²).
\]
The horizontal component is
\[
 (\cos t\sin r+\sin t\cos r/W)u
       -\frac{\sin t}{W\sin r}\nabla f_\varepsilon .
\]
Since R is fixed in (0,\pi/2), the angles r_*+t for t∈[0,\pi/2] stay a fixed positive distance from 0 and \pi, for all small \varepsilon. In particular \sin(r_*+t) is bounded below uniformly. The horizontal coefficient is consequently bounded below as well, and unit normalization gives a uniformly C¹-small deformation u↦u_t of the identity, because the geometric perturbations have uniformly small C² norm. Its local inverse exists and it is a global diffeomorphism by the same degree-one argument as in the parent: its interpolation to zero perturbation gives a degree-one homotopy, and a local diffeomorphism of the sphere with this degree and preserving orientation is a one-sheeted covering. This holds uniformly in t, and its Jacobian is bounded above uniformly. Thus the offset boundary is a single radial graph in these global angular coordinates, of radius r_t(u_t), containing e on its inside. It is the full radial neighborhood; uniqueness of the radial boundary point, e in its interior, and absence of the antipode (distance at least \pi−R−o(1)>\pi/2) give the exact radial sublevel description even beyond the original hemisphere.

The e-component equation and the uniform positive sine bound give
\[
 r_t(u_t)=r_*+t+f_\varepsilon(u)+O(|\nabla f_\varepsilon(u)|²),
 \qquad d_s(u_t,u)\le C|\nabla f_\varepsilon(u)|.
\]
By the bounded Hessian of f_\varepsilon and Taylor along the short geodesic,
\[
 |f_\varepsilon(u_t)-f_\varepsilon(u)|≤C|\nabla f_\varepsilon(u)|².
\]
Combining and changing variables using the bounded Jacobian gives
\[
 r_t(v)=r_*+t+f_\varepsilon(v)+e_t(v),\qquad
 \int_{S^m}|e_t(v)|\,d\sigma_m(v)\le C E_\varepsilon                 \tag{4}
\]
uniformly for t∈[0,\pi/2). At t=0 the formulas are the original radial graph. All estimates take place in the spherical metric, not in a gnomonic chart of a neighborhood crossing the hemisphere. The positive distance of r_*+t from the two polar singularities is why the uniform expansion remains valid.

The weighted spherical integral along e has radial primitive
\[
 \int_0^r\cos v\sin^m v\,dv=\frac{\sin^{m+1} r}{m+1},
\]
smooth also when r crosses \pi/2. Using (4), the zero mean of f_\varepsilon, smooth Taylor expansion and bounded remainder yields uniformly in t
\[
 \left|\int_{(K_\varepsilon)_t}\langle u,e\rangle\,d\sigma(u)
       -\int_{B_{r_*+t}^s(e)}\langle u,e\rangle\,d\sigma(u)\right|
 \le C E_\varepsilon .                                             \tag{5}
\]
Indeed the linear term in f_\varepsilon integrates to zero, that in e_t is O(E_\varepsilon) by (4), and the remaining quadratic terms are O(\int f_\varepsilon²+\int |e_t|²)=O(E_\varepsilon) because e_t is uniformly bounded. Replacing r_* by R in (5) adds only O(|z_\varepsilon|)=O(E_\varepsilon) uniformly in t. Apply Fubini in (3) (all integrands bounded) and the spherical representation of m_C to conclude
\[
 |\langle m_{C_\varepsilon},e\rangle-\|m_{C_R}\||
     \le C E_\varepsilon.
\]
Since \|m_{C_\varepsilon}\|≥\langle m_{C_\varepsilon},e\rangle and the deficit is nonnegative from the source, this implies
\[
 0≤\Delta_m(C_\varepsilon)\le C E_\varepsilon.
\]
Together with D_R(C_\varepsilon)\asymp\varepsilon, it proves the sharpness of (1) in all three regimes, at exactly the prescribed statistical dimension.

## 4. The unrestricted Lorentz case

The source proves that \mathcal M_d(\delta)=\|m_{C_{\alpha(\delta)}}\| is strictly concave and symmetric about d/2, with the global maximum at the Lorentz cone. To obtain a quantitative scalar term it suffices to verify that this maximum is nondegenerate. We do so directly by differentiating the source's formula (5.8).

For 0<\alpha<\pi/2 let p_\alpha be the probability density on [0,\pi] proportional to
\[
 \sin(2(\beta-\alpha))\,\sin^{d-2}\beta\,
       1_{\{\alpha<\beta<\alpha+\pi/2\}}.
\]
By Kabluchko (5.8),
\[
 \mathcal M_d'(\delta(C_\alpha))
   =\frac{E\rho³}{2d}\int\cos\beta\,p_\alpha(\beta)\,d\beta .
\]
Differentiate the expectation with respect to \alpha. The boundary terms of the moving integral vanish because the sine factor is zero at both endpoints. The derivative of the unnormalized density on the open support is that density times -2\cot(2(\beta-\alpha)); this is integrable against the density, as the singular cotangent is canceled by the original sine factor. The unnormalized sine factor extended by zero is locally Lipschitz in \alpha with bounded derivative, so dominated differentiation also shows continuity of the ratio derivative near the center. Differentiating the normalized ratio therefore gives
\[
 \frac{d}{d\alpha}E_{p_\alpha}\cos\beta
   =\operatorname{Cov}_{p_\alpha}
           (\cos\beta,-2\cot(2(\beta-\alpha)))<0.                   \tag{6}
\]
Here the strict sign follows from the independent-pair covariance identity: on the open interval the first function is strictly decreasing and the second strictly increasing, the density is positive and nondegenerate, and the pairwise product of their differences is strictly negative off the diagonal. The covariance exists by the same integrability observation. The statistical-dimension derivative \delta'(C_\alpha)>0 is given by the source formula preceding (5.8), or by §5.3 of our variance parent. Thus \mathcal M_d'' exists and is strictly negative in particular at \delta=d/2. Its first derivative vanishes there by symmetry, and the source gives a strict global maximum. Taylor expansion near d/2, together with compactness and strict maximum away from it on the closed attainable interval [1/2,d-1/2], gives
\[
 \|m_{\Lambda_d}\|-\|m_{C_\alpha}\|
     \ge c_d|\alpha-\pi/4|² .
\]
(The radius derivative \delta'(C_{\pi/4}) is finite and positive, so near the maximum one can pass between the two scalar variables; away from it the distance in angles is bounded.)

For a nontrivial cone C, match its statistical dimension by a circular angle \alpha. Its unrestricted deficit splits exactly into the above nonnegative circular deficit and the nonnegative fixed-statistical-dimension deficit of (1). If the total deficit is small, the angle is close to \pi/4. The uniform version of (1) explained in §2 applies, and |\alpha-\pi/4|≤C\sqrt{\Delta_{m,L}}. The angular Hausdorff triangle inequality, the bounded local doubling ratio of \Psi_d, and \Psi_d(\sqrt z)≤Cz for small z prove Theorem 2 in the small deficit regime. Larger deficits are handled by the boundedness of angular Hausdorff distance on the sphere; R^d has mean projection zero and hence has a fixed positive deficit, covered directly (no matching circular angle is needed). The exact fixed-statistical-dimension witnesses with \delta_0=d/2 are already sharp for this same unrestricted deficit, proving the last claim.

## 5. Sources and scope

* Z. Kabluchko, *Extremal properties of circular cones*, arXiv:2612.27645v1, https://arxiv.org/html/2612.27645v1, Theorem 1.14, Corollary 1.15, Lemma 5.1, Proposition 5.2, equations (5.1), (5.5)–(5.8). The mean-vector extrema and all geometric equality claims are established there. The quantitative metric results above are refinements.
* Companion papers *Sharp Hausdorff stability for the circular-cone intrinsic-volume variance extremum* (exact radial energy witness, coefficient recovery, exact statistical-dimension constraint, compact-angle uniformity) and *Sharp geometric stability for all upper projection-transform stop-loss extrema of convex cones* (strict convex-test geometric deficit at matched transformed mean). Both are published at immutable commits: [variance parent](https://github.com/blakestone-x/math/blob/4b3a09d47f0eb35b00267c728f5952ddf788a7e1/Geometry/KabluchkoLotz-CircularConeVariance-SharpHausdorffStability-CriticalDimension-20270102/proof.md) and [transform parent](https://github.com/blakestone-x/math/blob/316f7e5de73fb8b84d23bd68b566da357a1e0010/Geometry/Kabluchko-ProjectionTransformStopLoss-SharpHausdorffStability-AnalyticMixtureCrossing-20270102/proof.md). All three dimensional regimes and their sharp witnesses are imported from the variance parent; the uniformly weighted layer-cake transfer and the mean-vector scalar derivative are the distinct additional steps.
* No dimension-uniform constant or lower-minimizer claim is made. The angular neighborhood at t=\pi/2 is not assumed to be a smooth proper convex body; only offsets t<\pi/2 occur, with estimates uniform as t approaches that endpoint, and layer cake ignores the endpoint itself.

Current direct-source screen: exact Kabluchko 2612.27645 theorem and corollary supply qualitative extrema, but no sharp metric deficit rates. The fresh full WRS registry (14,045 records) and AIRR registry (5,356 records) scans at 06:48 UTC on 2027-01-02 found no matching projection-transform geometric stability result. The independent director's current canonical repository gate passed, apart from the explicitly credited parents. Four independent cold reconstructions (director and three mathematical reviewers) found no gap in the 16,755-byte mathematical manuscript, including the uniform parallel offset estimates and the Lorentz covariance derivative. These are internal mathematical checks, not external peer review or a machine-checked proof.
