# Sharp Hausdorff stability for reverse inradius inequalities in three curvatures

Blake Stone — January 1, 2027

## Abstract

For ball bodies with generating radius fixed and inradius in a compact interior subinterval, we determine the sharp Hausdorff stability exponents of the reverse inradius extremal inequalities. In every dimension \(d\ge2\), the deficit of any intrinsic volume of index \(k<d\) controls the distance to the same-inradius lens with exponent \(2/d\), while the volume deficit controls it with exponent \(2/(d+2)\). Both exponents are attained by clipping the lens at one point of its seam with one additional congruent generating ball. We prove the same assertions for Crofton quermassintegrals in hyperbolic and subhemisphere spherical spaces. The argument separates two mechanisms: a linear deficit from nonantipodal balanced contacts using the conditional projection profile, and the precise local geometry of a seam cut using ball duality. The curved duality step uses quantitative Hausdorff comparability, not a false curved Minkowski identity.

## 1. Statement, normalization and prior work

Let \(M^d=\mathbb R^d,\mathbb H^d\), or \(\mathbb S^d\) of constant curvature \(0,-1,+1\) respectively, \(d\ge2\). Fix a generating radius \(r>0\), with \(r<\pi/2\) for the sphere. Let \(I\subset(0,r)\) be a compact interval of nonzero length. An \(r\)-ball body is a nonempty compact intersection of radius-\(r\) geodesic balls. Let \(K\) have inradius \(\rho\in I\), and let \(L_\rho\) be the lens obtained by intersecting two radius-\(r\) balls whose centers have distance \(2a=2(r-\rho)\). Write \(J_k\) for Euclidean intrinsic volume \(V_k\), or on the two curved spaces the invariant Crofton measure of incident codimension-\(k\) totally geodesic planes, with any fixed positive standard normalization. Thus \(J_d\) is proportional to ordinary volume. Define
\[
     D_k(K)=J_k(L_\rho)-J_k(K)\ge0,\qquad
     \mathcal D(K)=\inf_{L\cong L_\rho} d_H^M(K,L).
\tag{1}
\]
Nonnegativity follows from the full reverse inradius theorem; the distance is the intrinsic geodesic Hausdorff distance (ordinary Hausdorff distance for Euclidean space).

**Theorem 1.** There are constants \(C,\epsilon_0>0\) depending only on \(d,r,I\) and the normalization of \(J_k\), such that for every such \(K\) with \(D_k(K)\le\epsilon_0\),
\[
       \boxed{\quad \mathcal D(K)\le C D_k(K)^{2/d}
                         \quad (1\le k\le d-1),\qquad
              \mathcal D(K)\le C D_d(K)^{2/(d+2)}.\quad}
\tag{2}
\]
Both powers are optimal even at each fixed \(0<\rho<r\): a family of \(r\)-ball bodies \(K_\eta\) with that inradius satisfies
\[
 \mathcal D(K_\eta)\asymp\eta,\quad
 D_k(K_\eta)\asymp\eta^{d/2}\ (1\le k<d),\quad
 D_d(K_\eta)\asymp\eta^{(d+2)/2}
                  \qquad(\eta\downarrow0).
\tag{3}
\]
In Euclidean space one may normalize \(r=1\) by homothety and restore the scaling of each intrinsic volume. There is no claim that the constants are uniform as \(\rho/r\) tends to 0 or 1, or as sphere generating radius tends to a hemisphere. The powers for a fixed compact interior range are sharp; no global endpoint power is asserted.

**Prior and scope.** Drach–Tatarko, *Stability of reverse isoperimetric inequalities in the plane: Area, Cheeger, and inradius*, Bull. London Math. Soc. (2026), DOI [10.1112/blms.70292](https://doi.org/10.1112/blms.70292), [arXiv:2410.06096](https://arxiv.org/abs/2410.06096), Theorem C, prove a planar \(\sqrt{\varepsilon}\) Hausdorff stability estimate from the lens inradius quotient \(r(K)/\mathcal G(|\partial K|)\le1+\varepsilon\), with constants uniform over the full planar range. They explicitly discuss possible higher-dimensional reverse-inradius stability after Theorem C; Section 2.3 asks about the sharp exponent for their separate *fixed-perimeter volume* quotient. We do not claim to settle that uniform fixed-perimeter question. On a compact interior inradius range, the fixed-perimeter inradius quotient and the normalized fixed-inradius perimeter deficit are locally equivalent by the smooth strictly monotone lens perimeter function with nonzero derivative there. In dimension two our corresponding power for this fixed-inradius perimeter deficit is the sharp linear power. We also treat all higher-dimensional indices and the two curved spaces. Drach–Tatarko's [arXiv:2303.02294](https://arxiv.org/abs/2303.02294) gives reverse inradius inequalities for boundary area in the model spaces, and [arXiv:2610.40291](https://arxiv.org/abs/2610.40291) solves the distinct normalization minimizing volume at given surface area. Their [arXiv:2511.11901v1](https://arxiv.org/html/2511.11901v1) proves the Euclidean mean-width reverse inradius result, and the symmetric all-intrinsic-volume case.

We build here on our [full conditional-projection lens inequality](https://github.com/blakestone-x/math/blob/239cb632b0b7e51538c5f831ee4b74f7a156d9e7/Geometry/BezdekDrachTatarko-BallBodies-FullLensConjecture-AllIntrinsicVolumes-ThreeCurvatures-ConditionalProjection-20270101/paper.md), which resolves Euclidean Bezdek–Lángi–Naszódi Conjecture 3.12 and gives its two curved analogues; the [paired stochastic spindle comparison](https://github.com/blakestone-x/math/blob/8c3aed9fe04a8eae80195dfbe6aa291f5d32a1bb/Geometry/Bezdek-BallBodies-SpindleStochasticProjectionOrder-AllCurvatures-HalfSpindleReduction-20270101/paper.md) provides the exact equatorial representation used below. Our [earlier endpoint and local theorem](https://github.com/blakestone-x/math/blob/d8d1788476caf62f0ce57e2adc56be0e140057a7/Geometry/BezdekDrachTatarko-BallBodies-BothEndpointInradiusRegimes-UniformLocalRigidity-AllIntrinsicVolumes-20270101/paper.md), Lemmas 2.1–2.3, supplies the linear balanced-contact width estimate which we recall here. The present sharp stability powers use a new nested-lens seam argument, not only compactness, and genuinely differ from these prior local extremality comparisons.

## 2. Chart facts and quantitative ball duality

Work in the centered identity/Klein/gnomonic chart at an incenter \(o\), or later at the midpoint of a comparison lens. In the unit-curvature models write a point \(x\) in chart coordinates as \(X=(1,x)/\sqrt{1+\kappa|x|^2}\), with \(\kappa=-1\) hyperbolic, \(\kappa=1\) spherical. The chart radius of a geodesic ball of radius \(s\) about \(o\) is \(s,\tanh s,\tan s\), respectively; a hyperbolic chart is the open unit ball. Balls and ball bodies lying inside this chart are ordinary convex bodies there.

A radius-\(r\) ball centered at chart point \(c\) has inequality \(F_c(x)\le0\) where
\[
 F_c(x)=
 \begin{cases}
 |x-c|^2-r^2,&\mathbb R^d,\\
 C_0-C_{\rm sp}\cdot x-\cosh r\sqrt{1-|x|^2},
        &\mathbb H^d,\\
 \cos r\sqrt{1+|x|^2}-C_0-C_{\rm sp}\cdot x,
        &\mathbb S^d .
 \end{cases}
\tag{4}
\]
Here \(C=(C_0,C_{\rm sp})\) denotes the unit hyperboloid/sphere vector of \(c\). In each case, on a compact chart region (strictly inside the Klein unit ball), for centers in a fixed compact region, these functions are smooth; the derivatives in the center and spatial variable are bounded, and
\[
                  \nabla_x^2F_c(x)\ge m I_d
\tag{5}
\]
for some \(m>0\). This is immediate for Euclidean and follows by differentiating the square root with the indicated signs in the other two models. For the sphere, the smallest eigenvalue of the Hessian of \(\sqrt{1+|x|^2}\) is \((1+|x|^2)^{-3/2}\); for hyperbolic \(-\sqrt{1-|x|^2}\) it is at least 1. If chart \(c\) lies a fixed positive distance inside the geodesic radius-\(r\) ball about \(o\), then \(F_c(0)\le-m_0<0\) uniformly. The chart Euclidean and geodesic metrics are locally uniformly bi-Lipschitz on these compact chart regions; for the lower bound on geodesic distance between chart points one may use the straight geodesic segment remaining in the compact centered ball.

For compact \(D\), write \(D^r=\{c:d(c,x)\le r\ \forall x\in D\}\). An \(r\)-ball body satisfies \(D=D^{rr}\). The chart representation is useful because we need the following comparison instead of any curved support-function identity.

**Lemma 2.1 (local uniform dual Hausdorff equivalence for nested bodies).** Suppose \(K\subset L\) are \(r\)-ball bodies, both containing a centered geodesic ball of radius bounded below by a positive constant, and \(L\) lies in a geodesic ball of radius bounded away from \(r\) about that center. Then, writing Hausdorff distances in the centered chart and \(C=K^r,\ S=L^r\), we have
\[
                    c\,d_H(K,L)\le d_H(C,S)\le C'\,d_H(K,L)
\tag{6}
\]
with uniform constants under those bounds. In particular the bodies and both duals lie in compact chart regions.

*Proof.* Containment of a fixed centered inball implies every point of either dual has distance at most \(r\) minus that inradius from \(o\), by the exact ball-inclusion criterion (extend the geodesic away from the generating center; even on the sphere \(r<\pi/2\)). Thus all bodies and duals are in the asserted compact regions, with uniform slack at the chart origin for every relevant generating ball. Since \(S\subset C\), let \(\delta=d_H(C,S)\). For \(x\in L\), any \(c\in C\) lies within \(\delta\) of some \(s\in S\), so \(F_c(x)\le C_0'\delta\) by the uniform Lipschitz bound in the center variable, since \(F_s(x)\le0\). By convexity and \(F_c(0)\le-m_0\), choosing \(\lambda=C_0'\delta/(m_0+C_0'\delta)\) yields \(F_c((1-\lambda)x)\le0\) for every \(c\in C\). Therefore \((1-\lambda)L\subset C^r=K\), which gives \(d_H(K,L)\le C\delta\). Conversely for \(c\in C\), any \(y\in L\) lies within \(d_H(K,L)\) of some \(y'\in K\), and \(F_y(c)\le C_1' d_H(K,L)\). As \(L\) lies in a centered ball strictly smaller than \(r\), uniformly \(F_y(0)\le-m_1\). The same homothetic argument gives \((1-\lambda')C\subset S\), proving the reverse bound. QED

### Nested Crofton versus ordinary chart intrinsic deficits

If \(K\subset L\) lie in a fixed chart ball, the difference of two corresponding Crofton functionals is comparable to the Euclidean intrinsic-volume difference of their chart images:
\[
       c_{d,k}[V_k(L)-V_k(K)]
         \le J_k(L)-J_k(K)\le
             C_{d,k}[V_k(L)-V_k(K)].
\tag{7}
\]
In the curved spaces the Crofton incidence formula from the full lens proof writes \(J_k(D)\) as the integral over Haar \(k\)-planes \(E\) of \(\int_{P_E D} w_{d,k}(|z|)\,dz\). Here \(w\) is a smooth strictly positive radial density in the centered chart, bounded above and below on our compact region. Subtract the integrals for nested projections, and use Euclidean Kubota. Euclidean (7) is tautological. This is a comparison of nested deficits, not a comparison between two arbitrary translated bodies.

## 3. The linear balanced-contact deficit and reduction to a nested lens

Let the parameter \(a=r-\rho\) lie in the corresponding compact interior interval. A finite balanced set \(P\subset S^{d-1}\), \(2\le |P|\le d+1\), consists of directions of farthest centers of \(K^r\), taken with centers \(\exp_o(-ap)\). Such a set exists by the smallest-enclosing-ball condition and Carathéodory. Let
\[
 h(u)=\max_{p\in P}p\cdot u,\quad S_e(u)=|e\cdot u|,\quad
 \delta_*(P)=\min_e\max_{p\in P}\operatorname{dist}(p,\{\pm e\}).
\]
The balanced Voronoi comparison says that \(h\ge_{\rm st} S_e\). When \(\delta_*\) is small one may choose \(e\in P\) and \(\delta=\max_{p\in P}\operatorname{dist}(p,\{\pm e\})\le2\delta_*\), with both clusters nonempty and \(d_H(P,\{\pm e\})\le\delta\). Our earlier Lemma 2.2 gives
\[
       \|h-S_e\|_\infty\le\delta,\qquad
       \int(h-S_e)\,d\sigma\ge c_d\delta.
\tag{8}
\]
We recall the key argument for the latter. Split by positive and negative axial sign, let \(D_+,D_-\) be the two cluster diameters. Balance of transverse averages and a bounded ratio of the two axial masses show \(\delta\le C(D_++D_-)\), since \(e\) belongs to one cluster. On each transverse \(\delta\)-ball the map to axial coordinate \(\pm\sqrt{1-|q|^2}\) is Lipschitz with constant \(O(\delta)\), so the diameter of the transverse projections is at least a fixed multiple of that cluster diameter. Integrate \(h\) bounded below by the maximum of a diameter pair on its corresponding hemisphere. The axial error is \(O(\delta^2)\), the transverse mean cancels, and the average absolute projection of the difference gives \(c(D_++D_-)\). Summing hemispheres proves (8) for small \(\delta\), dimension uniformly. If \(\delta_*\) is bounded away from zero, compactness of the balanced lists of length \(d+1\) and strict Voronoi comparison give a uniform positive gap.

To turn (8) into a linear intrinsic/Crofton deficit uniformly on this parameter interval, use the scalar radial-lens formula from the full lens proof. In the chart a single generating ball with direction \(p\) is \(\Phi(|x|^2)+p\cdot x\le C_*\) where
\[
 (\Phi(q),C_*)=
 \begin{cases}
 (q/(2a),(r^2-a^2)/(2a)),&\mathbb R^d,\\
 (-(\cosh r/\sinh a)\sqrt{1-q},-\cosh a/\sinh a),&\mathbb H^d,\\
 ((\cos r/\sin a)\sqrt{1+q},\cos a/\sin a),&\mathbb S^d .
 \end{cases}
\tag{9}
\]
The chart radius \(B\) of the common outer centered ball solves \(\Phi(B^2)=C_*\); \(\Phi'>0\) uniformly bounded above and below on our compact charts and parameter range. The projected chart lens radius \(R(t,s)\), with cosine \(t\), complement component \(c=s\sqrt{1-t^2}\), \(s\in[0,1]\), is the largest feasible \(z\) in
\[
   \min_{0\le y\le\sqrt{B^2-z^2}}
        \{\Phi(z^2+y^2)+(zt-cy)_+\}\le C_*.
\tag{10}
\]
It is positive uniformly by the lens inball, and continuous jointly in \(a,t,s\); it strictly decreases in \(t\). We need the following uniform strengthening, on any fixed middle band \(0<\tau\le t\le1-\tau\):
\[
       R(t_1,s)-R(t_2,s)\ \ge\ c_\tau(t_2-t_1)
                   \qquad(\tau\le t_1<t_2\le1-\tau).
\tag{11}
\]
Here and below constants may depend on \(r,I,d,\tau\) but not contact lists.

To prove (11), take \(z=R(t_2,s)\), \(z\ge z_0>0\), let \(y\) be an optimizer in (10), and write \(c_i=s\sqrt{1-t_i^2}\), \(c_1\ge c_2\). Put \(d_t=t_2-t_1\); first treat \(d_t\le\tau/2\). If \(m_2=zt_2-c_2 y\ge z_0 d_t/2>0\), using the same \(y\) at \(t_1\) decreases the positive part by at least \(z_0d_t/2\). Otherwise
\[
 zt_1-c_1y\le m_2-zd_t<-z_0d_t/2,\qquad
 y\ge z_0\tau/2,
\]
where the second bound follows from \(zt_2-c_2y<z_0d_t/2\) and \(c_2\le1\). Decrease \(y\) by a sufficiently small fixed multiple of \(d_t\) (e.g. \(z_0d_t/4\), below \(y/2\) after reducing step size if necessary). Since \(c_1\le1\), the positive part remains zero, and \(\Phi\) drops by at least a fixed positive multiple of \(d_t\), using the uniform lower bound of \(y\) and \(\Phi'\). The positive part at \(t_2\) was nonnegative, so the total objective has decreased by this amount. In either case we obtain a feasible \(y'\) at \(t_1\) with objective \(\le C_*-c d_t\). This slack implies \(z^2+(y')^2\le B^2-c'd_t\) by the upper bound on \(\Phi'\). We may increase \(z\) by a sufficiently small multiple of \(d_t\) retaining feasibility, because the objective is uniformly Lipschitz in \(z\) on the compact interval and the radial-square constraint also has this slack. This proves (11) for small steps, and subdivision yields it for the full middle band.

The conditional-projection proof writes the lens deficit for \(K\) at least a fixed dimensional factor times
\[
               \int [G(S_e(u))-G(h(u))]\,d\sigma(u),\qquad
   G(t)=\int f(R(t,s))\,d\nu_{d,k}(s),
\tag{12}
\]
where \(f(z)=z^k\) in Euclidean, and \(f(z)=\int_0^z w_{d,k}(v)v^{k-1}dv\) in the curved case, with \(\nu_{d,k}\) the conditional Haar law independent of \(P,u\). The function \(G\) is decreasing and continuous. On the interval of possible \(R\)'s, \(f\) has derivative bounded below by a positive constant, since the lens inball is uniformly positive and the weights smooth positive. By (11), \(-dG\) as a Stieltjes measure dominates \(c\,dt\) on \([\tau,1-\tau]\).

When \(\delta\) is small, the integrated tail gap in (8) cannot concentrate at the two end bands. Write \(F(t)=\sigma\{h>t\}-\sigma\{S_e>t\}\ge0\). Then \(\int_0^1 F(t)dt=\int(h-S_e)d\sigma\ge c_d\delta\). Also
\[
 \int_0^\tau F(t)dt
       =\mathbb E(\min(h,\tau)-\min(S_e,\tau))
       \le \delta\,\sigma\{S_e\le\tau+\delta\},
\]
and similarly \(\int_{1-\tau}^1 F(t)dt\le\delta\,\sigma\{S_e\ge1-\tau-\delta\}\). These sphere-coordinate tail probabilities tend to zero as \(\tau+\delta\to0\), uniformly in \(e\). Choose \(\tau>0\) small fixed and then \(\delta\) sufficiently small. The middle tail gap is at least \(c_d\delta/2\). Stieltjes layer-cake in (12) now gives
\[
                           D_k(K)\ge c\delta .
\tag{13}
\]
For lists with \(\delta_*\) bounded below, strict Voronoi comparison and continuity of \(G\) jointly with \(a\) give a positive uniform lower bound in (12) on the compact family of lists and the compact parameter interval. Thus for sufficiently small deficit we are in the near-pair case and (13) applies.

Choose a positive and a negative contact \(p_+,p_-\) from the two clusters. Their geodesic centers \(c_\pm=\exp_o(-ap_\pm)\) have distance \(2a'=2a-O(\delta^2)\), and the midpoint \(o'\) is at distance \(O(\delta)\) from \(o\). In Euclidean this follows from \(|p_+-p_-|^2=4-|p_++p_-|^2\); in the other models the cosine law gives the same quadratic distance loss, uniformly since \(2a\) stays away from 0 and, in the sphere, from \(\pi\). Midpoint dependence is smooth on this compact non-antipodal range. The ball body \(K\) is contained in
\[
                         L'=B(c_+,r)\cap B(c_-,r).
\]
This lens has inradius \(\rho'=r-a'\), so \(0\le \rho'-\rho=O(\delta^2)\). Its new midpoint \(o'\) is within \(O(\delta)\) of the original incenter; for small deficit \(K\) therefore contains a uniformly positive centered inball in the chart at \(o'\). The lens \(L'\) is contained in a centered geodesic ball of radius strictly smaller than \(r\), with uniform margin (by the exact balanced-contact outer ball formula in the lens proof).

Changing the parameter of a centered lens in this compact interval by \(|a-a'|\) changes its Hausdorff distance and each \(J_k\) by \(O(|a-a'|)\): in the chart move its two generating centers by this amount and use (4), uniform slack at the origin and reciprocal homothetic inclusions as in Lemma 2.1. Projected radial functions change by \(O(|a-a'|)\), and their bounded radial volume weights give the claim for \(J_k\). Consequently
\[
             J_k(L')-J_k(K)\le D_k(K)+C\delta^2\le C' D_k(K).
\tag{14}
\]
There is a lens of the original inradius \(\rho\), centered at \(o'\) on the same axis, at Hausdorff distance \(O(\delta^2)\) from \(L'\). It remains to prove the desired powers for arbitrary nested ball bodies \(K\subset L'\) of the type just obtained.

## 4. Geometry at a lens seam and its dual spindle

For the rest of the nested proof call the comparison lens simply \(L\), centered at \(o'\), and work in its chart. Its axis is \(p\), its center parameter is \(a\) in the same compact interior interval (enlarged slightly if necessary), and its exact chart form is
\[
                 L=\{x:\Phi(|x|^2)+|p\cdot x|\le C_*\}.
\tag{15}
\]
The two generating balls are uniformly strongly convex ellipsoids in the chart (ordinary balls in Euclidean); their seam is the equatorial sphere
\[
                \Sigma=\{x=B e:\ e\in S(p^\perp)\}.
\tag{16}
\]
Here \(B\) is as in (9), stays positive and bounded, and its corresponding geodesic radius \(b\in(0,r)\) stays in a compact interior subinterval. Recall that \(S=L^r\) is the actual spindle: it is the intersection of the radius-\(r\) balls centered at every seam point of \(L\). This equatorial representation was proved directly in the paired stochastic spindle theorem (half-spindle inclusion); it follows alternatively from the cosine-law argument there. Its exact chart equation is
\[
                   S=\{c:\Psi(|c|^2)+|P_{p^\perp}c|\le C_1\},
\tag{17}
\]
with \(\Psi,C_1\) obtained from (9) by replacing the center parameter \(a\) by the seam geodesic radius \(b\). The two tips of \(S\) occur at the chart coordinates of \(\exp_o(\pm ap)\); away from the tips its boundary is smooth, because \(|P_{p^\perp}c|\ne0\) there and the gradient of the left side of (17) does not vanish. Its unique active equatorial center at a side point is the point of \(\Sigma\) opposite its nonzero transverse spatial component, by the cosine law.

Let \(C=K^r\supset S\) and let \(\eta=d_H(C,S)\) in the chart. Choose \(c\in C\) attaining this excess, with nearest point \(c_0\in S\); then \(c=c_0+\eta v\), \(v\) a Euclidean unit outward normal of \(S\) at \(c_0\). We take \(\eta>0\) sufficiently small. This restriction loses nothing locally: if the nested deficit tends to zero while the inradius parameter stays compact and the bodies have a uniform centered inball, compactness of bounded convex chart bodies, continuity of the intrinsic/Crofton functionals and their strict monotonicity under proper inclusion imply \(K\to L\) along any limiting pair. By Lemma 2.1 the corresponding \(\eta\to0\). Strict monotonicity follows also from (7) and Kubota, since a proper inclusion with common inball gives a strictly positive projected-volume gap in a positive Haar set of planes.

Since \(c\in K^r\), \(K\subset B(c,r)\). We use the protruding generating center \(c\) to force a deficit. In (4) the Euclidean/sphere/hyperbolic ball tests are symmetric up to positive bounded factors:
\[
 F_y(c)=\Lambda(c)\mathcal B(d(c,y)),\qquad
 F_c(y)=\Lambda(y)\mathcal B(d(c,y)).
\tag{18}
\]
Here \(\mathcal B(s)=s^2-r^2\) and \(\Lambda=1\) in Euclidean; \(\mathcal B(s)=\cosh s-\cosh r\), \(\Lambda(x)=\sqrt{1-|x|^2}\) in hyperbolic; \(\mathcal B(s)=\cos r-\cos s\), \(\Lambda(x)=\sqrt{1+|x|^2}\) in spherical space. The factors are bounded above and below on the charts in use. Derivatives of radial distance at the fixed positive distance \(r\) in (18) show that the gradient of any active ball defining function has its norm bounded above and below uniformly there. Equation (5) and a uniform upper gradient bound give the supporting quadratic inequality: if \(F_y(x_0)=0\), \(n=\nabla F_y(x_0)/|\nabla F_y(x_0)|\), then
\[
       n\cdot(x_0-x)\ge c|x_0-x|^2,\qquad x\in B(y,r),
\tag{19}
\]
in the chart. This follows by applying the strong convexity inequality at \(x_0\) to \(F_y(x)\le0\). This is the same unit-ball inequality in all three models.

## 5. Nested lower deficit from the two types of protrusion

### 5.1 Side protrusion

First suppose \(c_0\) is not a tip of \(S\). Let \(y_0=B e\in\Sigma\) be its unique active seam center from (17). Thus \(F_{y_0}(c_0)=0\) and its spatial gradient is a positive multiple (bounded below) of \(v\). Convexity gives \(F_{y_0}(c)\ge c_2\eta\) and (18) then \(F_c(y_0)\ge c_3\eta\). The transverse part of \(c_0\), and of its outward normal \(v\), lies in the span of \(e\), by rotational symmetry of (17). For any \(e'\in S(p^\perp)\) with \(|e'-e|\le c_4\sqrt\eta\), put \(y'=B e'\). Formula (4) on this fixed-radius seam shows that
\[
                  |F_c(y')-F_c(y_0)|\le C |e'-e|^2
\]
because its varying part on the sphere is a linear function of \(e'\) with coefficient parallel to \(e\), and \(e\cdot(e'-e)=-|e'-e|^2/2\). This includes Euclidean (the term \(|y'|^2\) is constant). Hence, for a sufficiently small fixed \(c_4>0\),
\[
                         F_c(y')\ge c_5\eta .
\tag{20}
\]
In the case \(d=2\) this seam patch is just the selected endpoint of the lens edge; its counting measure is a constant, as appropriate for dimension zero.

Let \(n_\pm(y')\) be the outer unit normals of the two generating chart ellipsoids of \(L\) at \(y'\). The cone of outer normals of \(L\) there has unit section
\[
       \mathcal N(y')=
            \{n=\tau p+\sqrt{1-\tau^2}\,e':\ |\tau|\le t_0\},
\tag{21}
\]
with \(0<t_0<1\) uniformly bounded away from both endpoints on our compact parameter range. This follows either by differentiating the two constraints in (15), whose gradients at the seam are \(2\Phi'(B^2) B e'\pm p\), or from the normal cone of two transverse smooth convex constraints. Consider middle normals \(|\tau|\le t_0/2\). Write \(n_0\) for the outer unit normal of the ball \(B(c_0,r)\) at \(y_0\). It belongs to the lens normal cone at \(y_0\), because this ball contains \(L\). Let \(\widetilde n_0\in\mathcal N(y')\) be obtained by rotating \(e\) to \(e'\) while fixing \(p\). There is a uniform \(\lambda>0\) such that
\[
     n-\lambda\widetilde n_0
                       =\alpha_+ n_+(y')+\alpha_- n_-(y'),\qquad
                       \alpha_\pm\ge c_6>0
\tag{22}
\]
for all middle normals and \(\widetilde n_0\) as above. Indeed the two normals forming the cone are uniformly noncollinear and their nonnegative coefficients for a middle unit normal are uniformly bounded below, while coefficients for any unit element of the cone are uniformly bounded above. Choose \(\lambda\) smaller than the ratio of the two uniform bounds.

The outward test direction \(n_c'=\nabla_xF_c(y')/|\nabla_xF_c(y')|\) satisfies
\(|n_c'-\widetilde n_0|\le C(|e'-e|+\eta)\), by smoothness of (4) and the uniformly nonzero gradient at \((c_0,y_0)\). Convexity, (20), and \(F_c(x)\le0\) for \(x\in K\) give
\[
                         n_c'\cdot(y'-x)\ge c_7\eta
                         \qquad(x\in K).
\tag{23}
\]
This uses the ordinary tangent inequality \(F_c(x)\ge F_c(y')+\nabla F_c(y')\cdot(x-y')\). The two lens normals satisfy (19) at \(y'\) for every \(x\in L\), hence for \(x\in K\). Combine (22) and (23):
\[
 \begin{split}
 n\cdot(y'-x)
 &\ge \lambda c_7\eta+c_8|y'-x|^2
                      -C\lambda(|e'-e|+\eta)|y'-x|\\
 &\ge \lambda c_7\eta-C'(|e'-e|+\eta)^2
 \ \ge\ c_9\eta .
 \end{split}
\tag{24}
\]
The last line follows by completing the square and choosing the seam angular constant \(c_4\) smaller if necessary (and \(\eta\) small). Since \(y'\) is the exposed point of \(L\) in direction \(n\), (24) is the uniform support gap
\[
 h_L(n)-h_K(n)\ge c_9\eta
 \quad\text{on the middle-normal patch defined by (20), (21).}
\tag{25}
\]
The spherical measure of that patch is bounded below by \(c\eta^{(d-2)/2}\): the axial coordinate interval has fixed positive length, bounded away from the poles, and the transverse cap on \(S^{d-2}\) has radius \(c_4\sqrt\eta\). 

For the nested volume deficit there is an equally direct lower patch. For seam points \(y'=Be'\) as in (20) take
\[
                  x=(1-\xi)y'+z p,\qquad
      c_{10}\eta\le\xi\le2c_{10}\eta,\quad |z|\le c_{11}\xi .
\tag{26}
\]
Choose fixed constants \(c_{10},c_{11}>0\) sufficiently small. First \(B^2-|x|^2\ge c\xi\); the lower derivative bound for \(\Phi\) in (9) implies \(\Phi(|x|^2)+|z|\le C_*\) for \(c_{11}\) small. Thus \(x\in L\). Also \(|x-y'|\le C\xi\le Cc_{10}\eta\), so \(F_c(x)>0\) by (20) and the uniform spatial Lipschitz bound, taking \(c_{10}\) small. Hence \(x\notin K\). The chart-volume Jacobian of \((e',\xi,z)\) is \(B^{d-1}(1-\xi)^{d-2}\) times the spherical measure element of \(S^{d-2}\), bounded below uniformly. The two ordinary thickness factors each have size at least a constant times \(\eta\). The removed volume is at least
\[
                          |L\setminus K|\ge c\eta^{(d+2)/2}.
\tag{27}
\]
Metric volume is comparable on the chart.

### 5.2 Tip protrusion

Suppose \(c_0\) is a tip, for example the chart point of \(\exp_o(ap)\). In (17) its outer normal cone is generated by the gradients in \(c\) of the active seam constraints \(F_y(c)=0\), \(y\in\Sigma\). Indeed these gradients have a common strictly positive axial coefficient and a fixed positive transverse length, ranging over the entire transverse normal sphere; their positive combinations give exactly the subgradient cone of \(2\Psi'(|c_0|^2)c_0+P_{p^\perp}\)-unit-ball in (17). In particular every unit \(v\) in the normal cone has a uniformly positive axial component, and there exists \(y_0\in\Sigma\) with \(\nabla_cF_{y_0}(c_0)\cdot v\ge c>0\): choose the transverse part aligned with that of \(v\). The ball \(B(c_0,r)\) is one of the two balls defining the lens. Its boundary contribution to \(L\) is a smooth ellipsoidal facet with the seam as edge. The active \(y_0\) belongs to the closure of that facet. By compactness and continuity, there is a uniformly sized smooth patch of the interior of that facet, a positive distance from the seam, on which
\[
                      F_y(c_0)=0,\qquad
                      \nabla_cF_y(c_0)\cdot v\ge c'/2 .
\tag{28}
\]
For precision, start at the selected seam direction and move a fixed small distance into the facet, then take a smaller fixed neighborhood there. All these parameterizations are rotationally symmetric with transverse radius and transverse intersection angle uniformly positive by (15) and the compact parameter interval; hence this move and the patch size can be chosen uniformly. The gradient bound remains true by the uniform modulus of continuity of (4) on the compact charts. By convexity and (18), \(F_c(y)\ge c''\eta\) on this patch.

At each such \(y\), \(n_y\) is the unit outer normal of \(B(c_0,r)\). The normalized gradient \(n'_c(y)\) of the ball test at \(y\) differs from \(n_y\) by \(O(\eta)\). We have \(n'_c(y)\cdot(y-x)\ge c\eta\) for \(x\in K\) by the convexity argument in (23), and \(n_y\cdot(y-x)\ge c|y-x|^2\) by (19). Writing
\[
 n_y\cdot(y-x)=
       \tfrac12 n'_c(y)\cdot(y-x)+\tfrac12 n_y\cdot(y-x)
                     +\tfrac12(n_y-n'_c(y))\cdot(y-x)
\]
and completing the square gives support gap at least \(c\eta-C\eta^2\ge c'\eta\) throughout the patch of normals. The ellipsoidal Gauss map has uniform positive Jacobian there, so this patch has fixed positive spherical measure. The same active facet patch has a uniform inward normal-coordinate neighborhood inside \(L\); its distance to the other generating boundary is uniformly positive. Taking an inward shell of thickness \(c\eta\) keeps \(F_c(x)>0\), so it is removed and has chart volume at least \(c'\eta\). These tip estimates are stronger than (25) and (27) for all \(d\ge2\).

## 6. From support gaps to intrinsic deficits

Let \(V_k\) be the Euclidean intrinsic volumes of the chart bodies and \(B_d\) the unit Euclidean ball (not the radius \(B\) in Section 3). For nested convex bodies \(K\subset L\), the telescoping mixed-volume difference of \(V(L[k],B_d[d-k])\) and \(V(K[k],B_d[d-k])\) consists of \(k\) terms each of which replaces one \(L\) by \(K\), hence is nonnegative by mixed-volume monotonicity. The term with all other non-ball arguments equal to \(L\) gives, with a positive dimensional constant,
\[
 V_k(L)-V_k(K)\ge c_{d,k}\int (h_L-h_K)\,
                       dS(L[k-1],B_d[d-k]).
\tag{29}
\]
Here \(S\) is the usual \((d-1)\)-argument mixed area measure. This is just the first support argument in the mixed-volume formula, applied to the difference of two supports.

For each \(1\le k\le d-1\), the mixed density in (29) is bounded below by a positive constant with respect to ordinary spherical measure. To see this explicitly, on the two smooth-facet normal regions the support Hessian plus support multiple of the identity is the curvature-radius matrix of the generating chart ellipsoid; all its eigenvalues are uniformly positive by compactness of the model parameters. On the seam-normal belt (21), the support function is \(h_L(n)=B\sqrt{1-(n\cdot p)^2}\), the support of the equatorial \(B\)-ball. Its curvature-radius matrix has one zero eigenvalue in the meridional direction and \(d-2\) equal eigenvalues \(B/\sqrt{1-(n\cdot p)^2}\) in transverse directions. These are uniformly positive on the belt. The mixed density with \(k-1\) factors from \(L\) and \(d-k\) from \(B_d\) is a positive dimensional factor times the elementary symmetric function of order \(k-1\) of these radii, and thus bounded below since \(k-1\le d-2\). The transitions have spherical measure zero; if desired use the standard density for \(C^{1,1}\) supports, since each facet support and the seam support meet with the same unique exposed-point gradient, and have uniformly bounded second derivatives on their respective closed normal regions. Any singular part of a mixed area measure would be nonnegative and not needed for this lower bound. In \(d=2,k=1\) the area measure in (29) has only unit-ball arguments and is exactly spherical angular measure.

Apply (25) or the stronger tip estimate in (29), then use (7). This gives the nested estimate
\[
                  J_k(L)-J_k(K)\ge c\eta^{d/2},
                        \qquad 1\le k\le d-1.
\tag{30}
\]
For \(k=d\), (27) or the stronger tip volume estimate gives
\[
                   J_d(L)-J_d(K)\ge c\eta^{(d+2)/2}.
\tag{31}
\]
By Lemma 2.1 the geodesic Hausdorff distance of the nested bodies is at most \(C\eta\), so (30) and (31) give the stated powers for nested bodies. Return to (14) to apply them to \(K\subset L'\), then change \(\rho'\) back to \(\rho\) at cost \(O(\delta^2)\). By (13), \(\delta=O(D_k(K))\), so this cost is \(O(D_k(K)^2)\) and is absorbed into either power in (2). This proves the upper stability estimates in Theorem 1.

## 7. One extra ball gives the sharp deficit and distance powers

Fix \(0<\rho<r\) and its centered lens \(L\), with axis \(p\) and seam chart radius \(B\) (geodesic radius \(b\)). Fix a transverse unit direction \(e\), and let \(c_0\) be the side midpoint of the spindle \(S=L^r\) on the equatorial geodesic ray \(e\); its geodesic distance from \(o\) is \(r-b\). This follows immediately by intersecting the equatorial radius-\(b\) centers: the farthest is \(-b e\), and its distance from \(c_0\) is \(r\). The side midpoint lies strictly inside the radius-\(a\) centered ball because \(r-b<a\). For Euclidean this is \(1-\sqrt{1-a^2}<a\) after normalization; in curved models the same strict triangle inequality holds for the right triangle with legs \(a,b\) and hypotenuse \(r\). In particular \(r-b<a\).

For \(\eta>0\) small move \(c_0\) a geodesic distance \(\eta\) radially outward along \(e\), obtaining \(c_\eta\), and set
\[
                         K_\eta=L\cap B(c_\eta,r).
\tag{32}
\]
As \(c_\eta\) still lies strictly within the radius-\(a\) ball, the centered radius-\(\rho\) ball remains contained in all three generating balls; the original two lens constraints enforce inradius exactly \(\rho\). The opposite seam point \(y_0=-B e\) has distance \(r+\eta\) to \(c_\eta\), and the positive seam point \(Be\) remains in \(K_\eta\).

We first bound the removed region. In the chart,
\[
                 F_{c_0}(x)\le -c\, (B+x\cdot e+|x\cdot p|)
                                       \qquad (x\in L).
\tag{33}
\]
Indeed the radial term in (4) has strictly positive derivative with respect to \(|x|^2\) on the compact chart, and the spatial linear term of this ball is \(-\gamma x\cdot e\) with \(\gamma>0\). In Euclidean this coefficient is twice the positive chart radius of \(c_0\); in the curved models it is respectively \(\sinh(r-b)\) or \(\sin(r-b)\). At \(x=-Be\) the value of \(F_{c_0}\) is zero. Since \(|x|^2\le B^2\), \(x\cdot e\ge -B\), subtracting the value at the seam point gives
\(F_{c_0}(x)\le -c[(B^2-|x|^2)+(B+x\cdot e)]\).
By (15) and the upper bound on \(\Phi'\), \(B^2-|x|^2\ge c|x\cdot p|\), proving (33). The perturbation \(c_\eta-c_0\) in chart coordinates is \(O(\eta)\), so \(F_{c_\eta}-F_{c_0}=O(\eta)\) on the whole compact region. Therefore every removed point satisfies
\[
       0\le B+x\cdot e\le C\eta,\quad
       |x\cdot p|\le C\eta,\quad
       |P_{\{p,e\}^\perp}x|\le C\sqrt\eta .
\tag{34}
\]
The last bound follows from \(|x|^2\le B^2\). This box has Euclidean volume \(O(\eta^{(d+2)/2})\), proving the upper bound for the volume deficit in (3).

Next the chart Hausdorff distance between \(K_\eta\) and \(L\) is at most \(C\eta\). Indeed \(F_{c_0}\le0\) on \(L\), \(F_{c_\eta}\le C_0\eta\) there, and \(F_{c_\eta}(0)\le-m_0<0\) by the strict center radius bound. Contract \(L\) about the chart origin by \(1-C'\eta\) and use convexity as in Lemma 2.1; this yields \((1-C'\eta)L\subset K_\eta\subset L\).

Only directions whose unique exposed point of \(L\) is removed by the new ball can have a nonzero support gap \(h_L-h_{K_\eta}\). On the seam-normal belt these are those with seam point \(B e'\) in the box (34), i.e. \(e'\) in a spherical patch of radius \(O(\sqrt\eta)\) about \(-e\); their total spherical normal measure is \(O(\eta^{(d-2)/2})\). On the two smooth-facet regions, points in (34) lie near the seam point \(-Be\) and each ellipsoid is a smooth graph over the coordinates \(x\cdot p,P_{\{p,e\}^\perp}x\) there, with bounded derivatives because the transverse outward normal component is nonzero. The patch area is \(O(\eta^{d/2})\), and the ellipsoidal Gauss maps have bounded Jacobians. Thus the total spherical measure of the directions with nonzero support gap is \(O(\eta^{(d-2)/2})\). Together with the uniform Hausdorff upper bound,
\[
                \int_{S^{d-1}}(h_L-h_{K_\eta})\,d\sigma=O(\eta^{d/2}).
\tag{35}
\]

We explain why (35) also bounds all intermediate intrinsic deficits. The chart body \(K_\eta\) is an intersection of three uniformly strongly convex smooth chart ellipsoids with a common inball. For each unit support normal \(u\) at a point \(x_0\in\partial K_\eta\), the normal cone is the positive cone of the active generating-ball outer normals, by the elementary constraint qualification from the inball. Write \(u\) as their nonnegative combination. The sum of its coefficients is at least 1 by the triangle inequality for unit normals. Apply (19) to each active generating ball and sum, to obtain \(u\cdot(x_0-x)\ge c|x_0-x|^2\) for all \(x\in K_\eta\), with uniform \(c>0\). This means the entire body is contained in a fixed-radius Euclidean ball tangent at each support point (expand the square distance to \(x_0-u/(2c)\)). Thus \(K_\eta\) is a Euclidean \(R\)-ball body for a common finite \(R\), and so is \(L\), by the same argument. Equivalently their support gradients are uniformly Lipschitz: combine the two such quadratic inequalities at support points \(x_u,x_v\) to get \(|x_u-x_v|\le |u-v|/(2c)\). Their curvature-radius matrices are positive semidefinite and uniformly bounded almost everywhere. By the standard \(C^{1,1}\) mixed area density formula (also obtained by smooth rotation averaging of the support functions and weak convergence of mixed area measures), all mixed area measures with arguments from \(K_\eta,L,B_d\) have uniformly bounded densities relative to spherical measure. Indeed smoothing preserves the curvature-radius matrix bound and nonnegativity, determinants and mixed discriminants are uniformly bounded, and the weak limit retains the measure domination.

The exact mixed-volume telescoping difference is a sum of integrals of the nonnegative support gap against such mixed area measures, now giving the upper bound
\[
          V_k(L)-V_k(K_\eta)\le
                   C\int(h_L-h_{K_\eta})\,d\sigma=O(\eta^{d/2})
\tag{36}
\]
for every \(k<d\). In curved spaces (7) transfers it to the Crofton deficits. For \(k=d\) the direct removed region estimate (34) gives the sharper upper \(O(\eta^{(d+2)/2})\).

It remains to prove that no translated or reoriented lens is appreciably closer than order \(\eta\). We use geodesic central symmetry of the comparison lenses. The support difference of \(K_\eta\) on the two opposite equatorial directions has magnitude at least \(c\eta\):
\[
              h_{K_\eta}(e)=B,\qquad h_{K_\eta}(-e)\le B-c\eta .
\tag{37}
\]
The positive seam point \(Be\) remains present. At \(-Be\) the geodesic distance to \(c_\eta\) is \(r+\eta\), and the outward normal of that chart ellipsoid at its equatorial-ray extreme point is exactly \(-e\). Its support value there is the chart radius of geodesic distance \(b-\eta\) from \(o\), hence at most \(B-c\eta\) by the positive derivative of the chart radius function. Alternatively (4) along the equatorial axis gives this same bound.

Both opposite support patches near the axial directions \(\pm p\) are unchanged by (32) for all small \(\eta\). Indeed the only contact of \(B(c_0,r)\) with \(L\) is the seam point \(-Be\), as (33) makes explicit, while these axial-direction exposed points lie a fixed positive distance from it. Consequently
\[
             h_{K_\eta}(u)=h_{K_\eta}(-u)=h_L(u)
                    \quad\text{on a fixed open patch of directions near }p.
\tag{38}
\]
We use the patches to rule out absorbing (37) by moving the comparison center.

Suppose along a sequence \(\eta\downarrow0\) there are centrally symmetric bodies \(M_\eta\) with geodesic symmetry centers \(z_\eta\) and \(d_H^M(K_\eta,M_\eta)=\epsilon_\eta=o(\eta)\). It suffices to contradict this; quantitative positive constants then follow by the usual subsequence argument. All \(M_\eta\) can here be restricted to lenses, as required in (3). Their midpoint centers are bounded and tend to \(o\): any subsequential limit of their symmetry centers preserves the limit \(L\), and a lens has unique incenter (a radius-\(\rho\) inscribed ball center must be at distance at most \(a\) from each of two generators at distance \(2a\), hence must be their unique midpoint). A symmetry of \(L\) fixes this incenter. Geodesic reflection about a point distinct from \(o\) cannot fix \(o\) in these regions. On the sphere the antipodal reflection center gives the same symmetry, but the lens midpoint lies inside the convergent bodies, so no antipodal alternative is possible. Thus use chart coordinates \(z=z_\eta\to0\). Since \(M_\eta\) is invariant under point symmetry \(\sigma_z\),
\[
               d_H^M(K_\eta,\sigma_z K_\eta)\le2\epsilon_\eta,
\tag{39}
\]
and all sets in sight lie in a uniform compact chart. 

The point symmetry about \(z\) has the smooth chart expansion
\[
       \sigma_z(x)=-x+2(I+\kappa xx^{\mathsf T})z+O(|z|^2)
                          \quad (\kappa=0,-1,+1),
\tag{40}
\]
uniformly for \(x\) in this compact chart. Euclidean is immediate. For the sphere and hyperboloid, take respectively \(X' = 2(X\cdot Z)Z-X\) and \(X'=2\langle X,Z\rangle_{\rm hyp}Z-X\), with \(Z=(1,z)/\sqrt{1+\kappa|z|^2}\) and the usual positive time-like Lorentz pairing. Dividing spatial coordinates by the first coordinate and expanding proves (40). The Euclidean chart support of the reflected body therefore satisfies, for fixed \(u\),
\[
 h_{\sigma_z K_\eta}(u)
   = h_{K_\eta}(-u)
       +2\langle (I+\kappa x_{K_\eta}(-u)x_{K_\eta}(-u)^{\mathsf T})u,z\rangle
       +O(|z|^2).
\tag{41}
\]
Here \(x_{K_\eta}(-u)\) is the unique exposed point. The bound is uniform in small \(\eta\): the strong quadratic support inequality used before (35) says that departing from that exposed point loses at least \(c|x-x_{K_\eta}(-u)|^2\) in the zeroth-order support objective. The first-order perturbation in (40) has spatial Lipschitz constant \(O(|z|)\). A maximizing point in the perturbed objective is thus within \(O(|z|)\) of the exposed point, and the error in its value is \(O(|z|^2)\), proving (41).

On the unchanged patch (38), \(x_{K_\eta}(-u)=x_L(-u)\). The vectors
\[
                     (I+\kappa x_L(-u)x_L(-u)^{\mathsf T})u
\tag{42}
\]
for \(u\) in that patch span \(\mathbb R^d\). To check this explicitly at \(u=p\), let \(\gamma\) be the chart radius of the inball, so \(x_L(-p)=-\gamma p\). The vector (42) at \(p\) is \((1+\kappa\gamma^2)p\ne0\). Its derivative in any transverse direction \(w\perp p\) is \((1+\kappa\gamma R_t)w\), where \(R_t>0\) is the transverse curvature radius of the generating chart ellipsoid at its axial endpoint. This follows by differentiating the ellipsoid support gradient at the pole: the variation of \(x_L(-u)\) is \(-R_t w\). For \(\kappa=0,1\) the multiplier is positive. In the hyperbolic case \(R_t=\tanh r<1\): if \(H=\cosh^2 r+\sinh^2 a\) is the ellipsoid denominator, its axial and transverse semiaxes are \(\cosh r\sinh r/H,\ \sinh r/\sqrt H\) respectively, so the transverse curvature radius at an axial pole is the square of the transverse semiaxis divided by the axial semiaxis, namely \(\tanh r\). Since \(\gamma<1\), the multiplier \(1-\gamma R_t\) is positive. These semiaxes follow directly by completing the square in the hyperbolic ball inequality (4). Thus (42) indeed spans, and we may select \(d\) fixed directions in the patch forming a basis.

Combining (38), (39), chart bi-Lipschitz equivalence, and (41) on these \(d\) directions yields
\[
                      |z|\le C\epsilon_\eta+C|z|^2.
\]
As \(z\to0\), this gives \(|z|=O(\epsilon_\eta)\). Equation (40) now implies that \(\sigma_z K_\eta\) and \(-K_\eta\) are within chart Hausdorff \(O(\epsilon_\eta)\). But (37) gives \(d_H(K_\eta,-K_\eta)\ge c\eta\), contrary to (39) and \(\epsilon_\eta=o(\eta)\). Therefore the optimal distance from \(K_\eta\) to same-inradius lenses is at least \(c\eta\). It is at most \(C\eta\) from the original \(L\), as already shown.

Applying the upper stability estimate (2) to these examples now gives the matching lower deficit orders: \(D_k(K_\eta)\ge c\mathcal D(K_\eta)^{d/2}\ge c'\eta^{d/2}\) for \(k<d\), and \(D_d(K_\eta)\ge c'\eta^{(d+2)/2}\). Together with (34), (36), and (7) these prove all of (3) and the sharpness assertions.

## 8. Planar quotient consequences on compact interior ranges

In the Euclidean plane the same-perimeter lens parameter has the explicit smooth formula \(P(L_\rho)=4r\arccos(1-\rho/r)\) (perimeter is \(2V_1\)), with strictly positive derivative uniformly bounded above and below on compact interior ranges. Thus if the Drach–Tatarko lens inradius quotient obeys \(\rho/\mathcal G(P(K))\le1+\varepsilon\) and \(\rho\) stays in a compact interior interval, the fixed-inradius perimeter deficit is \(O(\varepsilon)\). The \(d=2,k=1\) part of (2) gives \(d_H(K,L_\rho)\le C\varepsilon\) up to congruence; replacing its inradius by \(\mathcal G(P(K))\) changes the lens by another \(O(\varepsilon)\), so the same linear estimate holds to the same-perimeter lens. The clipping examples in (32)–(37) show that the linear power cannot be improved for this compact-range inradius-quotient estimate: the same-perimeter lens is centrally symmetric, the quotient gap is \(O(\eta)\), and distance to every such lens is \(\Omega(\eta)\). This is distinct from their globally uniform square-root estimate.

Furthermore their published Eq. (2.5) gives \(\rho/\mathcal G(P(K))\le1+C\sqrt{\varepsilon}\) from the fixed-perimeter planar volume quotient \(\mathcal I(K)\le1+\varepsilon\). Combining with the compact-range linear estimate just proved gives Hausdorff error \(O(\sqrt{\varepsilon})\) to the same-perimeter lens whenever the radii stay in a compact interior interval. This obtains the conjectured global power in that restricted range, without addressing the endpoint-uniform part or claiming an optimal local power for this separate quotient.

## 9. Scope and distinctions

The exponent difference is caused by the lens seam, which has dimension \(d-2\). A perturbation of one generating ball erases a seam patch of transverse scale \(\sqrt{\eta}\); the support deficit is of order \(\eta\) on a fixed interval of seam normals, giving \(\eta^{d/2}\) for each non-top intrinsic index. For volume the two wedge-normal depths each contribute another thickness factor \(\eta\), giving \(\eta^{(d+2)/2}\). A smooth-facet cut from a spindle-tip protrusion loses an entire patch linearly and cannot yield a worse exponent. The separation into contact defect and nested seam cut is what makes the estimate apply to all ball bodies, not just a local three-ball example.

The theorem is uniform on every fixed compact interior inradius interval in the three stated ball geometries. It does not assert uniform estimates up to the degenerating thin-lens or maximal-inball endpoints, nor the distinct global fixed-perimeter volume-exponent conjecture in the planar stability literature.
