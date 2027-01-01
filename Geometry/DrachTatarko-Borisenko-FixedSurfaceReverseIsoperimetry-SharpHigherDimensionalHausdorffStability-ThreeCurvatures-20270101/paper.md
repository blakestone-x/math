# Sharp stability of Borisenko's fixed-surface reverse isoperimetric inequality in every dimension and three curvatures

Blake Stone — January 1, 2027

## Abstract

For intersections of fixed-radius geodesic balls, the lens minimizes volume at prescribed boundary area. We establish the optimal Hausdorff stability power \(2/d\) in dimension \(d\ge2\), uniformly when the comparison lens inradius ranges over a compact interior interval. This applies in Euclidean, hyperbolic and subhemisphere spherical spaces, with ordinary boundary area and volume. The central new estimate is a linear bound on the inradius excess by the fixed-surface volume deficit. We extract two nonnegative terms from the radial comparison proof of Drach–Tatarko: a radial-distribution deficit on middle polar angles, and an angle-of-incidence deficit. The first controls the deviation of the balanced inball contacts from antipodality; the second measures the radial gap of each active generating center from the outer center ball. A single middle-angle ball test then controls the distance of every generating center from the ideal two centers by the sum of these two deficits. This linear inradius control transfers the sharp fixed-inradius surface stability theorem to the fixed-surface volume problem, and also gives a sharp linear symmetric-difference stability estimate. Seam clipping gives the matching optimal power.

## 1. Statement, scope, and inputs

Work in \(M^d=\mathbb R^d,\mathbb H^d\), or \(\mathbb S^d\) of curvature \(0,-1,+1\), \(d\ge2\). Fix a generating geodesic radius \(R>0\), with \(R<\pi/2\) in the unit spherical case. An \(R\)-ball body is a compact intersection of closed geodesic balls of radius \(R\), with nonempty interior. Let \(L_s\) denote the centered \(R\)-lens of inradius \(s\in(0,R)\), whose two centers are at distances \(R-s\) from its center along opposite axial rays. Define
\[
 S(s)=|\partial L_s|,\qquad V(s)=|L_s|.
\]
These functions are smooth and strictly increasing in the open interval, and \(S'\) is bounded below on compact interior subintervals. For example the surface area is twice the area of the spherical cap on a generating radius-\(R\) sphere, with its normal opening \(\beta(s)\) satisfying
\[
 \cos\beta(s)=
 \begin{cases}
 (R-s)/R,&M=\mathbb R^d,\\
 \tanh(R-s)/\tanh R,&M=\mathbb H^d,\\
 \tan(R-s)/\tan R,&M=\mathbb S^d.
 \end{cases}
\]
The cap area is a fixed positive constant times \(\int_0^{\beta(s)}\sin^{d-2}\theta\,d\theta\), since the generating radius sphere has its standard round metric scaled by the corresponding radial sine. These formulas follow by the right-triangle identities at the equatorial seam. They verify the stated derivative bounds, and smoothness of lens volume follows also from integrating the radial formula below.

Let \(K\) be an \(R\)-ball body, \(s_0\) the inradius of the lens \(L_{s_0}\) of the same boundary area, and
\[
 |\partial K|=S(s_0),\quad \Delta=|K|-V(s_0),\quad
 \mathcal D(K)=\inf_{L\cong L_{s_0}}d_H^M(K,L).
\]
The reverse isoperimetric theorem of Drach–Tatarko, [arXiv:2610.40291v1](https://arxiv.org/html/2610.40291v1), establishes \(\Delta\ge0\), with equality only for lenses. This is their complete resolution of Borisenko's conjecture, and we do not claim the extremal inequality anew.

**Theorem.** For every compact interval \(I\subset(0,R)\) there exist \(C,\varepsilon_0>0\) depending only on \(I,R,d\) and the curvature, such that whenever \(s_0\in I\) and \(\Delta\le\varepsilon_0\),
\[
 0\le r(K)-s_0\le C\Delta,\qquad
 \boxed{\ \mathcal D(K)\le C\Delta^{2/d}\ },\qquad
 \Delta\le\inf_{L\cong L_{s_0}}|K\triangle L|\le C\Delta . \tag{1}
\]
Here \(r(K)\) is the inradius. The power \(2/d\) is optimal at every fixed interior limiting lens parameter: there is a sequence of bodies whose comparison lens parameters tend to that parameter in a compact interior interval, for which \(\mathcal D(K)\asymp\Delta^{2/d}\). The same power is optimal even at exactly fixed boundary area, by the parameter-adjusted examples in §6.

Our inputs are the actual radial-angle comparison and cutoff argument in Drach–Tatarko, arXiv:2610.40291v1 §§3–4, and the sharp fixed-inradius comparison theorem in our earlier [*Sharp Hausdorff stability of reverse inradius inequalities in every intrinsic-volume order and three curvatures*](https://github.com/blakestone-x/math/blob/044e0a7dac5168db0300e5f86d034c7d1b9fb36c/Geometry/BezdekDrachTatarko-ReverseInradius-SharpHausdorffStability-AllIntrinsicVolumes-ThreeCurvatures-20270101/paper.md), Theorem 1, including its sharp clipping examples and their symmetry-based distance lower bound. That theorem in particular proves
\[
 \inf_{D\cong L_s}d_H^M(K,D)
 \le C\big(S(s)-|\partial K|\big)^{2/d},\qquad s=r(K),
 \tag{2}
\]
on compact interior ranges, with a common constant. Indeed the Crofton functional of codimension \(d-1\) is proportional to ordinary boundary area by the invariant line Crofton formula (each incident line meets the boundary twice except for a null set). The new step below is the *linear* estimate \(S(s)-S(s_0)\le C\Delta\); a weaker conclusion by discarding the nonnegative radial-angle error from the source's proof does not yield the sharp exponent.

In dimension two and the Euclidean case, our [separate sharp global fixed-perimeter theorem](https://github.com/blakestone-x/math/blob/8c91e6774343cd21214ec724ec5858dfb28e72b5/Geometry/DrachTatarko-PlanarReverseIsoperimetricStability-OptimalGlobalHalfExponent-CircularTransport-20270101/paper.md) improves the original \(1/4\) exponent of Drach–Tatarko, doi:10.1112/blms.70292, Theorem A, to the conjectured \(1/2\) uniformly up to the endpoints, and gives a linear compact-interval estimate. The present theorem recovers the latter power and extends it to every dimension and all three geodesic ball settings. No global endpoint claim is made here for higher dimensions or curved spaces, nor do we treat hyperbolic horoballs or equidistant supporting hypersurfaces.

## 2. Two retained terms in the fixed-surface comparison

Put \(s=r(K)\), fix an incenter \(o\), and write \(a=R-s\) for the radial bound on the set of generating centers. By the known reverse inradius inequality, \(s\ge s_0\).

We first reduce to a compact interior range for \(s\) as well. The source's fixed-surface reverse isoperimetric theorem, equality statement, and ordinary convex-body compactness imply that when \(s_0\in I\) and \(\Delta\to0\), the difference \(s-s_0\to0\) uniformly. Indeed normalize each body by an isometry putting one generating center at a fixed point, so all bodies lie in the radius-\(R\) ball; extract a Hausdorff convergent subsequence and a convergent sequence of parameters \(s_0\). The limit is full-dimensional because \(|K|\ge V(s_0)\) is bounded away from zero. The class of ball bodies is closed under such full-dimensional limits (extract the compact center sets and use strict interior approximation of points in their limiting intersection), boundary area, volume, and inradius are continuous, and the equality statement forces a lens. This is equally valid in the fixed compact Klein or gnomonic regions; ordinary chart convexity and the smooth metric weights give continuity. Hence for sufficiently small \(\Delta\), both \(s,s_0\) range over a common enlarged compact interior interval \(I'\), and all constants below are uniform.

For the centered tangent radius-\(R\) sphere at distance \(s\) from \(o\), let \(\ell_s(\vartheta)\) be its radial distance along a ray making angle \(\vartheta\in[0,\pi/2]\) with the inball contact normal (the direction opposite the generating center). Let \(\varphi_s(\vartheta)\) be the radial incidence angle between that ray's outward tangent and the outer normal of the sphere. In the notation of the source, put
\[
 A_s(\vartheta)=\frac{\operatorname{sn}(\ell_s(\vartheta))^{d-1}}
                       {\cos\varphi_s(\vartheta)},\qquad
 V_s(\vartheta)=\int_0^{\ell_s(\vartheta)}
                          \operatorname{sn}(t)^{d-1}\,dt,\qquad
 {\cal R}_s(\vartheta)=\frac{V_s'(\vartheta)}{A_s'(\vartheta)}. \tag{3}
\]
Here \(\operatorname{sn}(t)=t,\sinh t,\sin t\) in the three cases. On each compact angular subinterval inside \((0,\pi/2)\), \(\ell_s\) is strictly increasing with positive derivative, \(A_s'>0\), and \({\cal R}_s\) is strictly increasing on the full angular interval. All these functions and the strict inequalities on separated compact angular ranges are uniform for \(s\in I'\). These are the actual source Lemma 3.1 and Lemma 4.1, (4.1)–(4.8); the proof in the geodesic sphere case uses \(b(s)>0\) throughout, which holds here because \(s<R\). In Euclidean space the normalization of generating radius to one in the source is restored by scaling. In particular \({\cal R}_s\) is positive throughout the compact middle and terminal angular ranges.

Let \(P\subset S^{d-1}\) be the directions of at most \(d+1\) balanced contact points of the inball. Thus \(0\in\operatorname{conv}P\), and each corresponding generating center lies at \(\exp_o(-ap)\), \(p\in P\). Such a balanced finite contact set is obtained by the first-order incenter optimality condition and Carathéodory, as in the source before (3.18), and (4.6). For a radial direction \(u\), put \(d_P(u)=\min_{p\in P}\arccos(p\cdot u)\). Let \(t_K(u)\) be the geodesic radial distance of \(K\) from \(o\). The radial comparison and balance imply
\[
 s\le t_K(u)\le \ell_s(d_P(u))\le\ell_s(\pi/2).
\]
In particular the entire body is in a compact centered geodesic ball of radius strictly less than \(R\) (the comparison lens seam radius), so our centered spherical charts stay strictly inside the hemisphere. Define \(\Theta(u)\in[0,\pi/2]\) by
\[
 t_K(u)=\ell_s(\Theta(u)).
\]
Then \(\Theta\le d_P\), and the source's Voronoi comparison gives, for every \(0\le v\le\pi/2\),
\[
 F_\Theta(v)\le F_{d_P}(v)\le F_{d_{\pm e}}(v),\qquad
 F_f(v)=\sigma\{u:f(u)>v\},\quad
 d_{\pm e}(u)=\arccos|e\cdot u|. \tag{4}
\]
Here \(\sigma\) denotes unnormalized spherical area; the distribution of \(d_{\pm e}\) is independent of \(e\).

The source's radial-angle comparison gives a nonnegative area error
\[
 B:=\int A_s(\Theta(u))\,d\sigma(u)-|\partial K|\ge0. \tag{5}
\]
At a.e. radial direction the actual incidence angle \(\varphi_K(u)\) is defined, and
\[
 |\partial K|=\int\frac{\operatorname{sn}(t_K(u))^{d-1}}
                           {\cos\varphi_K(u)}d\sigma(u),\qquad
 |K|=\int V_s(\Theta(u))\,d\sigma(u). \tag{6}
\]
These are (3.18)–(3.20) and (4.7) of the source, where \(\cos\varphi_K\ge\cos\varphi_s(\Theta)\). They hold also for arbitrary ball bodies by the radial area formula for convex Lipschitz boundaries, or their polytopal approximation.

Choose the unique \(T\in[0,\pi/2]\) satisfying
\[
 \int A_s(\min(d_{\pm e}(u),T))d\sigma=|\partial K|=S(s_0).
\]
This is the source's area cutoff (3.7), (4.10). Write \(\widetilde V(s)=\int V_s(\min(d_{\pm e},T))d\sigma\). The source's Lemma 3.3 and Lemma 4.3 give \(\widetilde V(s)\ge V(s_0)\) for \(s\ge s_0\) in our case of geodesic spheres. By the uniform smallness of \(s-s_0\), \(T\to\pi/2\) uniformly (strict monotonicity in \(T\), continuity, and the identity at \(s=s_0\)).

The volume and area layer-cake formulas give the following retained inequality, by the same subtraction as in the source (3.21) and subsequent displayed formulas:
\[
\begin{split}
 \Delta\ \ge\ &
 {\cal R}_s(T)B\\
 &+\int_0^{\pi/2} A_s'(v)
  \big({\cal R}_s(v)-{\cal R}_s(T)\big)
  \big(F_\Theta(v)-F_{\min(d_{\pm e},T)}(v)\big)\,dv. \tag{7}
\end{split}
\]
Indeed the exact volume difference from \(\widetilde V(s)\) is the integral with coefficient \(V_s'\) in place of the displayed product, and the area difference is exactly \(B\). Their combination gives (7), after dropping the nonnegative \(\widetilde V(s)-V(s_0)\). Each integrand in (7) is nonnegative: below \(T\) both parentheses are nonpositive by (4), and above \(T\) both are nonnegative. Thus for every fixed compact middle interval \(J\subset(0,\pi/2)\), provided \(\Delta\) is sufficiently small that \(T\) is separated from \(J\), we obtain
\[
 B\le C\Delta,\qquad
 \int_J (F_{d_{\pm e}}(v)-F_\Theta(v))\,dv\le C_J\Delta . \tag{8}
\]
The constants are uniform in \(s_0\in I\) and \(K\). This is the starting quantitative input.

## 3. Balanced directions and a middle-angle radial loss bound

We recall the balanced-direction estimate used in our earlier [endpoint/local lens proof](https://github.com/blakestone-x/math/blob/d8d1788476caf62f0ce57e2adc56be0e140057a7/Geometry/BezdekDrachTatarko-BallBodies-BothEndpointInradiusRegimes-UniformLocalRigidity-AllIntrinsicVolumes-20270101/paper.md), Lemma 2.2, and in the fixed-inradius stability paper. Set \(h_P(u)=\max_{p\in P}p\cdot u\) and
\[
 \delta_*=\inf_{e\in S^{d-1}}\max_{p\in P}\operatorname{dist}(p,\{\pm e\}).
\]
Here the distance of directions is their Euclidean chord distance. The stochastic domination \(h_P\ge_{\rm st}|e\cdot u|\) follows from the spherical Voronoi comparison. Equality in distribution, or equality of their integrals, forces an antipodal pair (allowing repeated labels). If \(\delta_*\) is small, one can choose \(e\in P\) such that both clusters at \(\pm e\) are nonempty and
\[
 \delta=\max_{p\in P}\operatorname{dist}(p,\{\pm e\})\le2\delta_*,
 \qquad
 \|h_P-|e\cdot u|\|_\infty\le\delta,\qquad
 \int(h_P-|e\cdot u|)\,d\sigma\ge c_d\delta. \tag{9}
\]
Briefly, in the two clusters the axial errors are \(O(\delta^2)\), and balance controls the total spread by their transverse diameters. In each hemisphere the maximum of a diameter pair of transverse vectors has integrated linear gain by the integral of their absolute difference, whereas the mean axial error is quadratic. The stated earlier lemma contains the full proof and is independent of the current volume comparison.

We need the integrated gap on a compact middle band of \(h\), rather than the whole interval. Let \(h_0=|e\cdot u|\) and let \(H_P(z)=\sigma\{h_P>z\}\) (similarly \(H_0\)). The difference \(H_P-H_0\) is nonnegative. For small \(\delta\), its integral on \(z\in[0,\tau]\cup[1-\tau,1]\) is bounded by
\[
 \int |h_P-h_0|\,\mathbf1_{\{h_0\in[0,\tau+\delta]\cup[1-\tau-\delta,1]\}}\,d\sigma
 \le\delta\,\sigma\{h_0\in[0,\tau+\delta]\cup[1-\tau-\delta,1]\}.
\]
This follows by integrating the absolute difference of the two pointwise threshold indicators. The distribution of \(h_0\) has no atoms at zero or one. Thus choose a sufficiently small fixed \(\tau>0\) and then a sufficiently small fixed bound on \(\delta\) so that the last expression is at most \(c_d\delta/2\). Equation (9) yields a lower bound \(c_d\delta/2\) for the middle integral.

For lists not within the chosen small bound of any antipodal pair, compactness gives a uniform positive full integrated gap: use lists of lengths \(2,\ldots,d+1\), allowing repetitions, the closed balance condition, strictness of the Voronoi comparison, and continuity of the integrals. By decreasing \(\tau\) further if necessary, the tail integrals are at most half this positive minimum (the integrands are bounded by total spherical area). Consequently the middle gap cannot be small in this case.

The substitution \(z=\cos v\) converts these middle integrals into those of \(F_{d_{\pm e}}-F_{d_P}\) on a compact angular interval inside \((0,\pi/2)\), with smooth positive Jacobian. By (4), this difference is bounded above pointwise by \(F_{d_{\pm e}}-F_\Theta\). Applying (8) on that interval therefore first excludes the far case for sufficiently small \(\Delta\), and then implies
\[
 \delta\le C\Delta,\qquad
 \|h_P-|e\cdot u|\|_\infty\le C\Delta. \tag{10}
\]
We fix this axis \(e\) for the rest of the proof. In particular the comparison lens \(L_s\) with this axis and incenter \(o\) has geodesic radial function
\[
 t_0(u)=\ell_s(d_{\pm e}(u)),
\]
and
\[
 t_K(u)\le t_0(u)+C\Delta\qquad \text{for every }u. \tag{11}
\]
Indeed the contact ball radial functions are uniformly Lipschitz in their generating center vectors on the compact chart, so the nearest contact to each of the two ideal directions gives this estimate. Alternatively, the tangent radial function is smooth as a function of \(\cos\vartheta\) on the full compact interval \([0,1]\) in the geodesic ball case; thus the pointwise comparison follows from (10).

Choose nested compact angular intervals \(J_0\subset\operatorname{int}J_1\subset(0,\pi/2)\) containing \(\pi/3\) in the interior of \(J_0\); they can be fixed once and for all. Define
\[
 \psi_s(t)=\int_{J_1}\mathbf1_{\{t>\ell_s(v)\}}\,dv .
\]
This nondecreasing function is uniformly Lipschitz, and its derivative is bounded below by a positive constant on \(\ell_s(J_0)\) and in a fixed larger neighborhood, because \(\ell_s'\) is positive and finite on \(J_1\). Formula (8) on \(J_1\) and layer cake yield \(\int[\psi_s(t_0)-\psi_s(t_K)]d\sigma\le C\Delta\). The negative part of the integrand is pointwise \(O(\Delta)\) by (11). Hence
\[
 \int[\psi_s(t_0(u))-\psi_s(t_K(u))]_+d\sigma(u)\le C\Delta. \tag{12}
\]
For \(d_{\pm e}(u)\in J_0\) and \(s\le t\le t_0(u)\), compactness implies
\[
 \psi_s(t_0(u))-\psi_s(t)\ge c\, (t_0(u)-t).
 \tag{13}
\]
To see this, integrate the uniform positive derivative from \(\max(t,\ell_s(\min J_1))\) to \(t_0\). The interval from \(\ell_s(\min J_1)\) to \(t_0\) has a uniform positive length, and the full radial range is bounded. Reducing \(c\) gives the stated bound even when \(t\) lies below this interval. In particular (12) controls the integrated positive actual radial loss on any fixed-cap subset of these middle directions.

## 4. A single middle-angle test for each generating center

Use the ordinary centered identity, Klein or gnomonic chart at \(o\). Let \(p=e\) be the established axial unit vector, and let \(A\) be the chart radius corresponding to the geodesic distance \(a=R-s\), namely \(a,\tanh a,\tan a\). It lies in a compact interior range bounded away from zero. Every generating center \(c\in C=K^R\), in these chart coordinates, satisfies \(|c|\le A\), because its radius-\(R\) ball contains the centered inball. Write
\[
 G(c)=A^2-|c|^2,\qquad
 D(c)=\min(|c-Ap|,|c+Ap|). \tag{14}
\]
We prove the pointwise center estimate
\[
                       D(c)\le C(G(c)+\Delta)\quad(c\in C). \tag{15}
\]

Choose the sign of \(p\) so that \(c=b(\cos\theta\,p+\sin\theta\,w)\), where \(b=|c|\), \(0\le\theta\le\pi/2\), and \(w\perp p\) is a unit vector. If the transverse part is zero choose any \(w\); if \(b=0\), the argument works with any \(\theta,w\), or (15) follows at once from \(G=A^2\). The nearer ideal center is \(c_0=Ap\). Set \(\alpha=\pi/3\) and \(u_*=-\cos\alpha\,p-\sin\alpha\,w\). Then \(d_{\pm e}(u_*)=\alpha\), and
\[
\begin{split}
 -u_*\cdot(c-c_0)
 &= b\sin\theta\sin\alpha-(A-b\cos\theta)\cos\alpha\\
 &\ge b\sin\theta(\sin\alpha-\cos\alpha)
                      -(A-b)\cos\alpha\\
 &\ge c_1 D(c)-C_1G(c). \tag{16}
\end{split}
\]
We used \(1-\cos\theta\le\sin\theta\) on this quadrant, \(D(c)\le 2b\sin\theta+(A-b)\), and \(A-b=G/(A+b)\le G/A\). The positive coefficient \(\sin\alpha-\cos\alpha\) is fixed. On a spherical cap of fixed small chord radius \(\zeta>0\) about \(u_*\), the variation of the left side is at most \(\zeta D(c)\). Choose \(\zeta\) small enough to preserve half the coefficient \(c_1\) and to keep all polar angles inside \(J_0\), in the hemisphere opposite \(p\). The cap has a positive dimension-dependent area independent of \(c\) and \(K\).

For such a unit \(u\), let \(x=\widehat t_0(u)u\) be the chart endpoint of the ideal lens ray, where a hat denotes the chart radius corresponding to the geodesic radius. Its active ideal generating ball has center \(c_0\), precisely because \(u\) is in the opposite hemisphere. We use the following exact chart ball tests \(B_c^R=\{x:F_c(x)\le0\}\):
\[
 F_c(x)=
 \begin{cases}
 |x|^2+|c|^2-R^2-2c\cdot x,&\mathbb R^d,\\
 1-c\cdot x-\cosh R\sqrt{1-|c|^2}\sqrt{1-|x|^2},
                   &\mathbb H^d,\\
 \cos R\sqrt{1+|c|^2}\sqrt{1+|x|^2}-(1+c\cdot x),
                   &\mathbb S^d .
 \end{cases} \tag{17}
\]
They follow respectively from the Euclidean squared-distance formula, hyperboloid scalar product in Klein coordinates, and spherical scalar product in gnomonic coordinates. They are uniformly smooth over the compact chart region in question. At this \(x\), \(F_{c_0}(x)=0\). Subtracting the expressions in (17) with centers \(c,c_0\) gives in all three cases
\[
 F_c(x)\ge -\kappa_0 x\cdot(c-c_0)-C_2G(c),
 \quad \kappa_0=2 \text{ Euclidean},\quad
 \kappa_0=1 \text{ curved}. \tag{18}
\]
Indeed the remaining terms depend smoothly on \(|c|^2\) and differ from their values at \(A^2\) by at most a fixed multiple of \(G\). Since \(\widehat t_0\) is bounded above and below by positive constants, combining (16)–(18) shows throughout the cap that
\[
 F_c(x)\ge c_3 D(c)-C_3G(c). \tag{19}
\]
On the radial endpoint \(\widehat t_K(u)u\) of \(K\), the same ball test is nonpositive. If the right side of (19) is positive, then \(t_K(u)<t_0(u)\): along a radial ray a ball containing \(o\) is exactly an initial segment in these charts. The uniform Lipschitz bound for the test, and uniform comparability of geodesic and chart distances on the compact region, imply
\[
 [t_0(u)-t_K(u)]_+\ge c_4[c_3 D(c)-C_3G(c)]_+
\]
on the cap. Apply (13) and integrate (12) over this cap of fixed positive area. We obtain \([c_3 D(c)-C_3G(c)]_+\le C\Delta\), proving (15). This argument handles all generating centers, active or inactive, with no tip or side exception.

We now use (15) at an active generating center at a regular radial boundary point. All such centers exist because the center set is compact: at a boundary point one defining ball must be tight. At a regular point its outer tangent normal agrees with the unique outer normal of \(K\). Let \(b_g\) be the geodesic distance of the active center from \(o\), so \(b_g\le a\). The triangle identities for ball incidence give at geodesic radial distance \(t=t_K(u)\)
\[
 \cos\varphi_K=
 \begin{cases}
 (R^2+t^2-b_g^2)/(2Rt),&\mathbb R^d,\\
 (\cosh R\cosh t-\cosh b_g)/(\sinh R\sinh t),&\mathbb H^d,\\
 (\cos b_g-\cos R\cos t)/(\sin R\sin t),&\mathbb S^d.
 \end{cases} \tag{20}
\]
In the Euclidean case this is the scalar product of outward radial and ball normals; in the hyperboloid and spherical models it follows by the corresponding scalar products of tangent unit normals. The comparison incidence \(\cos\varphi_s(\Theta(u))\) has exactly the same formula with \(b_g=a\), because its tangent sphere center has this geodesic distance and the radial distance is \(t\). Consequently their difference is nonnegative and uniformly comparable to \(G(c)=A^2-|c|^2\). In the curved cases the numerator difference, respectively \(\cosh a-\cosh b_g\) or \(\cos b_g-\cos a\), is comparable to \(a^2-b_g^2\) on the compact range, and the chart squared-radius difference is likewise comparable. Denominators in (20) are uniformly positive and finite, because \(t\ge s\) and all radial endpoints stay in the compact region.

Using (5)–(6) and the incidence inequality, we therefore have
\[
 B=\int \operatorname{sn}(t_K(u))^{d-1}
 \frac{\cos\varphi_K(u)-\cos\varphi_s(\Theta(u))}
      {\cos\varphi_K(u)\cos\varphi_s(\Theta(u))}\,d\sigma(u)
 \ \ge c\int G(c(u))\,d\sigma(u). \tag{21}
\]
The measure-zero irregular radial points may be omitted. The quantity \(G(c(u))\) is measurable without choosing a measurable active-center selector: (20) determines the geodesic norm, and hence \(G\), from the actual incidence angle and radial distance at almost every regular point. All active centers at such a point have the same radial norm. With (8),
\[
 \int G(c(u))\,d\sigma(u)\le C\Delta. \tag{22}
\]

Finally compare any such active-center ball to its nearer ideal generating ball. The geodesic radial functions of all radius-\(R\) balls with center radii at most \(a\) are uniformly Lipschitz in their chart centers on this range, since every ball contains the common positive centered inball. For detail, along a radial line the chart ball tests (17) have strictly positive radial derivatives at their unique boundary roots, uniformly: the underlying tests are convex in \(x\) with uniform negative value at zero and bounded root radii; (17) differs from those tests by bounded positive center factors. Convexity bounds the derivative below by the secant from zero. The derivative bound, smooth dependence on the center and compactness give the claimed Lipschitz bound. If \(c_0\) is the nearer ideal center, the endpoint of its ball on the ray is at least \(t_0(u)\), since the lens is the intersection of both ideal balls. The active center's endpoint is \(t_K(u)\). Thus by (15),
\[
 [t_0(u)-t_K(u)]_+\le C D(c(u))
                              \le C(G(c(u))+\Delta).
\]
Integrating and using (22) proves
\[
 \int[t_0-t_K]_+\,d\sigma\le C\Delta. \tag{23}
\]
Together with (11), this actually bounds the full \(L^1\) radial difference by \(C\Delta\).

## 5. Linear inradius control and sharp Hausdorff bound

As a function of radial distance \(t=\ell_s(\vartheta)\), the virtual surface density \(A_s(\vartheta)\) is uniformly Lipschitz on the full interval \([s,\ell_s(\pi/2)]\). This follows directly from
\[
 A_s(\vartheta)=\frac{\operatorname{sn}(t)^{d-1}}
                         {\cos\varphi_s(\vartheta)}
\]
and (20) with \(b_g=a\); all denominators are uniformly bounded away from zero because the tangent sphere has a uniformly positive radial angle thanks to the contained inball. No division by \(\ell_s'\) at a pole is needed. The ideal lens surface is exactly the integral of \(A_s(d_{\pm e})\); it uses the tangent generating sphere except on the null seam. Consequently
\[
\begin{split}
 S(s)-S(s_0)
 &= \int[A_s(d_{\pm e}(u))-A_s(\Theta(u))]d\sigma(u)+B\\
 &\le C\int |t_0(u)-t_K(u)|d\sigma(u)+B\\
 &\le C\Delta . \tag{24}
\end{split}
\]
Here we used (8), (11), and (23). Since \(S'\) is bounded below on \(I'\) and \(s\ge s_0\), (24) proves the linear inradius estimate in (1).

Now invoke the sharp fixed-inradius boundary-area stability (2) for \(K\), with its actual inradius \(s\). It gives a lens \(D\) of inradius \(s\) at distance at most \(C\Delta^{2/d}\). Center and orient the lens of inradius \(s_0\) the same way as \(D\). Lens radial functions are uniformly Lipschitz in their parameter on the compact interval (by the same ball radial Lipschitz estimate for their two generating centers). Their Hausdorff distance is therefore \(O(s-s_0)=O(\Delta)\). The triangle inequality and \(2/d\le1\) give \(\mathcal D(K)\le C\Delta^{2/d}\), as desired.

For the symmetric-difference claim, use instead the original centered axial lens from §3. The full radial \(L^1\) bound in §4 and the polar volume formula give
\[
 |K\triangle L_s|=\int_{S^{d-1}}\left|\int_{t_0(u)}^{t_K(u)}\operatorname{sn}(v)^{d-1}dv\right|d\sigma(u)\le C\Delta.
\]
Its centered same-axis lens of inradius \(s_0\) is nested inside it, and their volume difference is \(V(s)-V(s_0)\le C(s-s_0)\le C\Delta\). The symmetric-difference triangle inequality gives the upper bound in (1). For every comparison lens the symmetric-difference volume is at least the absolute difference of the two volumes, exactly \(\Delta\). Thus this linear bound is optimal in power as well.

## 6. Sharpness, including at exactly prescribed boundary area

We explain the adaptation of the sharp fixed-inradius examples to the present normalization. Fix an interior target \(s_*>0\). In the earlier sharp stability theorem, §§6–7, take the centered lens \(L_s\) and clip it by one additional ball at a transverse side seam, moving the clipping center a chart distance \(\eta\) outward from a smooth side point of the dual spindle. The resulting ball body \(K_{\eta,s}\) contains the same centered inball and retains the two opposite axial contacts, so its inradius remains exactly \(s\). For \(s\) near \(s_*\), all estimates are uniform on a compact interior interval. In particular the earlier construction gives
\[
 S(s)-|\partial K_{\eta,s}|\asymp\eta^{d/2},
 \qquad 0\le V(s)-|K_{\eta,s}|\le C\eta^{(d+2)/2}. \tag{25}
\]
It also gives distance at least \(c\eta\) from every congruent same-inradius lens, by a central-reflection obstruction. We recall the stronger form of that obstruction that is relevant here: the proof retains two opposite patches of axial normals with unchanged support values and a transverse pair with an asymmetry of size \(c\eta\). If \(K_{\eta,s}\) were \(o(\eta)\)-close to *any* centrally symmetric lens whose center remained near the original center, the central-reflection support expansion on the retained axial patches would force its center displacement to be \(o(\eta)\), contradicting the transverse support asymmetry. This proof relies only on central symmetry of the comparison and convergence to the original lens, not on equality of its inradius. In Euclidean space this follows immediately from the linear support translation formula; in the curved cases the earlier paper proves the uniform expansion \(\sigma_z(x)=-x+2(I+\kappa xx^{\mathsf T})z+O(|z|^2)\), \(\kappa=-1,+1\), and uses the spanning coefficients of the unchanged axial-normal patches. In any near comparison the centers must converge to the lens center by compactness and symmetry. Hence the same lower distance \(c\eta\) holds uniformly for lenses with parameters tending to \(s_*\), including the comparator of the same boundary area.

For an initial fixed \(s=s_*\), choose \(s_0(\eta)\) by \(S(s_0)=|\partial K_{\eta,s}|\); (25) and the positive derivative of \(S\) give \(s-s_0\asymp\eta^{d/2}\). Also the exact fixed-inradius volume comparison gives \(|K_{\eta,s}|\le V(s)\). Therefore
\[
 0\le |K_{\eta,s}|-V(s_0)\le V(s)-V(s_0)\le C\eta^{d/2}.
\]
The distance lower bound \(c\eta\) and (1) imply the matching lower deficit \(c'\eta^{d/2}\). Thus the power \(2/d\) is sharp for the compact parameter theorem.

To keep the boundary area exactly equal to \(S(s_*)\), use the same continuous clipping construction with variable \(s\) and fixed small \(\eta\). The chart ball tests and center choices in the earlier example depend continuously on \(s\) (use a fixed axis, fixed transverse direction, and the exact seam and equatorial midpoint formulas). Hence \(s\mapsto|\partial K_{\eta,s}|\) is continuous. At \(s=s_*\) it is smaller than \(S(s_*)\). At \(s=s_*+C_0\eta^{d/2}\), it is larger for a sufficiently large fixed \(C_0\), by the lower derivative bound for \(S\) and the uniform upper clipping deficit in (25). The intermediate value theorem gives a parameter \(s(\eta)\) in this interval with exact prescribed surface area. All estimates in (25) and the symmetry obstruction remain uniform, so
\[
 |\partial K_{\eta,s(\eta)}|=S(s_*),\qquad
 \mathcal D(K_{\eta,s(\eta)})\asymp\eta,\qquad
 |K_{\eta,s(\eta)}|-V(s_*)\asymp\eta^{d/2}.
\]
Thus the power is optimal even at each fixed nondegenerate boundary-area level in all three geometries.

## References and conclusion

K. Drach and K. Tatarko, [*A complete solution to the reverse isoperimetric problem for \(\lambda\)-convex bodies*](https://arxiv.org/html/2610.40291v1), arXiv:2610.40291v1. The source establishes the extremal inequality and rigidity in every dimension, with a more general hyperbolic notion as well. We use its exact comparisons in §§3–4, especially Lemmas 3.1, 3.3, 4.1 and 4.3 and equations (3.18)–(3.21), (4.6)–(4.11).

K. Drach and K. Tatarko, *Stability of reverse isoperimetric inequalities in the plane: Area, Cheeger, and inradius*, Bulletin of the London Mathematical Society (2026), [doi:10.1112/blms.70292](https://doi.org/10.1112/blms.70292). The separate two-dimensional result has a uniform endpoint question, addressed in our [global planar companion](https://github.com/blakestone-x/math/blob/8c91e6774343cd21214ec724ec5858dfb28e72b5/Geometry/DrachTatarko-PlanarReverseIsoperimetricStability-OptimalGlobalHalfExponent-CircularTransport-20270101/paper.md).

Our earlier [sharp fixed-inradius theorem](https://github.com/blakestone-x/math/blob/044e0a7dac5168db0300e5f86d034c7d1b9fb36c/Geometry/BezdekDrachTatarko-ReverseInradius-SharpHausdorffStability-AllIntrinsicVolumes-ThreeCurvatures-20270101/paper.md), and the [balanced-contact lemma](https://github.com/blakestone-x/math/blob/d8d1788476caf62f0ce57e2adc56be0e140057a7/Geometry/BezdekDrachTatarko-BallBodies-BothEndpointInradiusRegimes-UniformLocalRigidity-AllIntrinsicVolumes-20270101/paper.md), supply the stated quantitative inputs. The present proof adds the middle-angle center test (16)–(19), the exact incidence-to-center-radius conversion (20)–(22), and the linear surface-deficit transfer (24). It is a new stability theorem for the *fixed-boundary-area, volume-minimizing* normalization, not the earlier *fixed-inradius, intrinsic-volume-maximizing* normalization, and requires no additional regularity on the competing bodies.

