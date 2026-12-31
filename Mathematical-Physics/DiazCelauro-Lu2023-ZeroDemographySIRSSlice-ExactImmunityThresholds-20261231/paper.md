# Closed-form immunity-loss thresholds on the zero-demography SIRS Hopf slice

## Abstract

Díaz Celauro, Balenzuela, Gómez-Gardeñes and Kuperman (arXiv:2612.47717v1, §5.3 and §6) ask for an analytical characterization of the numerically observed Bautin point in their constant-population pair–triangle SIRS model. The closely related general quadratic-incidence SIRS system was already classified by Lu, Gao, Huang and Wang (J. Math. Biol. 86 (2023), 52, Theorem 2.9, Eqs. 2.26–2.27), who proved a positive second focal value at the degenerate Hopf locus, as well as a codimension-three Bogdanov–Takens cusp (Theorems 2.5, 2.7). The recent source model is the zero-demography boundary slice of that earlier parametrization. We identify the exact relationship and give closed-form immunity-loss thresholds on this slice, including the pure-triangle boundary where the earlier parametrization becomes singular. The thresholds are `r_A=(√13−3)/2` and the unique positive root `r_B` of `2r³+3r²+r−1=0`. For every fixed intermediate r, the unique generalized Hopf point is an explicit quadratic root in susceptible fraction. An elementary independent Liénard calculation verifies the entire boundary slice, including fixed-r transversality and the sign of the second coefficient; this is not a claim of the first general focal-value formula or the first degenerate Hopf phenomenon.

## 0. Exact connection to Lu–Gao–Huang–Wang (2023)

Write the variables of the source as (s,i,R) with s+i+R=1, the pair/triangle rates p,h, the loss-of-immunity ratio r, and the normalized recovery rate 1. For p>0, introduce the earlier paper's variables

$$
 I_L=(p/r)i,\qquad R_L=(p/r)R,\qquad t_L=rt,
$$

and parameters (using subscript L to avoid collision with the source's transmission rate p)

$$
 q_L=1/r,\qquad A_L=p/r,\qquad R_{0,L}=p,\qquad p_L=hr/p^2.
$$

Then the earlier system (Lu et al. Eq. 2.2) is exactly the transformed source:

$$
 dI_L/dt_L=I_L(1+p_LI_L)(A_L-I_L-R_L)-(A_L/R_{0,L})I_L,
\quad dR_L/dt_L=q_LI_L-R_L.
$$

Lu et al. assume strict inequalities q_L R_{0,L}<A_L<(q_L+1)R_{0,L} in Eq. 2.4, corresponding to positive demographic turnover. The recent source satisfies the boundary equality A_L=q_L R_{0,L}; the p=0 physical endpoint is not represented by this map.

Their first focal-value sign numerator in Eq. 2.26, with x_L=I_L at the Hopf equilibrium, is

$$
 \sigma_{11}=2p_L^2x_L^3+p_L(2x_L+3)x_L+1
 -q_L(p_L^2x_L^3+3p_Lx_L^2+2x_L+1).
$$

Substituting the source Hopf parametrization in §2 below yields the exact identity

$$
 \sigma_{11}=P_r(v)/(r^2(1-r-v)),
$$

where P_r is the quadratic in §4. The denominator is strictly positive for source p>0. Thus the polynomial sign is an explicit specialization of their existing formula, not a new general coefficient calculation. The earlier paper also gives a positive second focal value at its zero (the displayed formula following Eq. 2.27 and Theorem 2.9); we independently prove positivity on the boundary slice rather than assume a strict-domain theorem extends to its boundary. Their codimension-three cusp condition p_L=(q_L³+2q_L²)/4 (Eq. 2.11) reduces at v=r² to the cubic factor defining r_B. We do not claim their cusp theorem, nor investigate its versality on the boundary. The source-specific contribution is the exact two numerical thresholds, unique fixed-r locus and endpoint, with a self-contained direct boundary calculation.

## 1. Statement

Use the dimensionless system of source Eqs. (23)–(24), with (p=r_p\ge0), (h=r_h\ge0), (r=\rho>0):

$$
 \dot s=-psi-hsi^2+r(1-s-i),\qquad \dot i=psi+hsi^2-i.
$$

The physical region is (s,i\ge0, s+i\le1). At a positive endemic equilibrium (i=r(1-s)/(1+r)), (p+hi=1/s). Source Eqs. (29)–(33) identify the admissible Hopf curve, existing exactly for (0<r<(\sqrt5-1)/2). We retain this antecedent, parameterizing the curve by (s\in[s_0,s_{BT})), where

$$
 s_0=\frac r{1+r-r^2},\qquad s_{BT}=\frac1{1+r+r^2}.
$$

Set

$$
 Q_r(s)=(2r^4+2r^3+r^2+r+1)s^2
 +(4r^3+2r^2-2r-2)s+2r^2+r.
$$

**Theorem.** At every admissible Hopf point the sign of the first Lyapunov coefficient is exactly the sign of (Q_r(s)). In particular:

* For (0<r<r_A=(\sqrt{13}-3)/2), every Hopf point has negative first coefficient (supercritical).
* At (r=r_A), the first coefficient vanishes only at (s=s_0), the physical boundary (p=0); all other Hopf points have negative coefficient.
* For (r_A<r<r_B), there is exactly one zero (s_G) in ((s_0,s_{BT})), with positive coefficient when (s<s_G) and negative coefficient when (s>s_G). It is given by the smaller quadratic root
$$
 s_G=\frac{-B_r-\sqrt{B_r^2-4A_r C_r}}{2A_r},
\quad (A_r,B_r,C_r)=(2r^4+2r^3+r^2+r+1,4r^3+2r^2-2r-2,2r^2+r).
$$
  The physical parameters are then obtained from (v=r(1-s_G)/((1+r)s_G)),
  (p=(1-r-v)/s_G, h=(r+v)/(s_G^2v)).
* For (r_B\le r<(\sqrt5-1)/2), every admissible Hopf point has positive coefficient (subcritical). Here (r_B) is the unique positive root of (2r^3+3r^2+r-1=0).

At each zero in the stated admissible locus, including the endpoint (r=r_A,p=0), the second Lyapunov coefficient is strictly positive; the equilibrium is a repelling weak focus of order exactly two. For fixed (r_A<r<r_B), the parameters (p,h) give a nondegenerate two-parameter generalized Hopf unfolding. At the boundary point (r=r_A), the same local unfolding is nondegenerate if the vector field is analytically extended to real (p); no claim is made that its entire unfolding remains within the nonnegative physical quadrant.

The thresholds are (r_A\simeq0.3027756), (r_B\simeq0.39816095). The endpoint (s_{BT}) is excluded throughout because the Hopf frequency vanishes there. We make no statement about the global termination of limit cycles.

## 2. Liénard coordinates and exact rational functions

Write (x=i), (R=1-s-i), (k(x)=x(p+hx)), and (F(x)=1-x-1/(p+hx)). The system becomes

$$
 \dot x=k(x)(F(x)-R),\qquad \dot R=x-rR.
$$

In a neighborhood of the positive equilibrium (x_0=i), (k>0). Change time by (d\tau=k(x)dt) and set (y=F(x)-R); then

$$
 \frac{dx}{d\tau}=y,\qquad \frac{dy}{d\tau}=-g(x)-f(x)y,
\quad g(x)=\frac{x-rF(x)}{k(x)},\quad f(x)=\frac r{k(x)}-F'(x).
$$

The Hopf condition is (f(x_0)=0, g'(x_0)>0). Set (v=x_0/s>0). The equilibrium and trace equations give

$$
 s=\frac r{r+(1+r)v},\quad x_0=sv,\quad h=\frac{r+v}{s^2v},\quad p=\frac{1-r-v}{s}.
$$

In fact (F'(x_0)=-1+hs^2), (k(x_0)=v), so (f(x_0)=0) is (hs^2=1+r/v). Also direct differentiation yields (g'(x_0)= (v-r^2)/v^2), hence the admissible range is exactly (r^2<v\le1-r).

Use (u=(x-x_0)/x_0), (a=r+v), (w=v-r^2>0), (D(u)=(1+u)(1+au)^2), and

$$
 A=v+2av+a(r-1),\quad B=va(2+a),\quad C=va^2,\quad b=\frac{(1+r)va}{w}.
$$

Substitution, using (p+hx=(1+au)/s), gives the exact identities

$$
 f(x)=\frac{u(A+Bu+Cu^2)}{vD(u)},\qquad
 g(x)=\frac{swu(1+bu)}{vD(u)}.
\tag{1}
$$

These identities, in particular the common denominator, are the main simplification.

## 3. An elementary focus-sign lemma

Let (g,f) be real analytic at (x_0), (g(x_0)=f(x_0)=0), (g'(x_0)>0). Define the analytic, orientation-preserving coordinate

$$
 z=\operatorname{sgn}(x-x_0)\sqrt{2\int_{x_0}^x g(t)dt}.
$$

Its derivative is positive locally and (zz'=g(x)), where the prime now denotes (d/dx). Another positive time change (d\sigma=z'(x)d\tau) reduces the equation to

$$
 \frac{dz}{d\sigma}=y,\quad \frac{dy}{d\sigma}=-z-d(z)y,
 \qquad d(z)=\frac{f(x)}{z'(x)}=z\frac{f(x)}{g(x)}.
\tag{2}
$$

The latter expression extends analytically through zero. Suppose (d(0)=0), and that the first nonzero even Taylor coefficient of (d) is (d_{2k}\ne0). Then the first nonzero radial return displacement has order (2k+1) and sign (-d_{2k}).

Here is a proof, including the contributions from the odd terms. If only the odd part (d_o(z)=(d(z)-d(-z))/2) is retained, the vector field is reversible under ((z,y)\mapsto(-z,y)), a reflection fixing the line (z=0). Near the origin the polar angular velocity is uniformly positive; an orbit starting on the fixed line meets it again after half a turn, remains small, and the time-reversed reflected segment completes a closed orbit. The odd system is thus locally a center and its full radial return is the identity.

In polar coordinates (z=R\cos\theta, y=-R\sin\theta), the radial ODE is

$$
 \frac{dR}{d\theta}
 =\frac{-R d(R\cos\theta)\sin^2\theta}{1-d(R\cos\theta)\cos\theta\sin\theta}.
$$

Both systems have (R(\theta)=R_0+O(R_0^2)) uniformly over one revolution, because their right sides are (O(R^2)); their derivatives in (R) are (O(R)). Subtract the radial equation for (d_o) from that for (d). At a common radius the difference equals

$$
 -d_{2k}R^{2k+1}\cos^{2k}\theta\sin^2\theta+O(R^{2k+2})
$$

uniformly in the angle. The mean-value theorem and Gronwall's inequality first bound the solution difference by (O(R_0^{2k+1})), then show that substituting (R_0) in the displayed leading term and accounting for the differing radii costs only (O(R_0^{2k+2})) over one turn. Since the odd system returns exactly to its starting radius, the actual return displacement is

$$
 -d_{2k}R_0^{2k+1}\int_0^{2\pi}\cos^{2k}\theta\sin^2\theta\,d\theta
 +O(R_0^{2k+2}).
$$

The integral is strictly positive. This proves the lemma. For (k=1,2) it gives the signs and zero/nonzero assertions for the first and second Lyapunov coefficients, in the usual convention where negative first coefficient means a supercritical Hopf. Positive smooth time changes and local orientation-preserving coordinate changes do not affect the sign of the first nonzero return coefficient.

## 4. First coefficient and sharp immunity thresholds

By (1)–(2),

$$
 d(z)=\frac{z}{sw}\frac{A+Bu+Cu^2}{1+bu}.
$$

Moreover (z=\kappa u+O(u^2)) for some \(\kappa>0\). Thus the coefficient of (z^2) in (d(z)) is

$$
 d_2=\frac{B-Ab}{sw\kappa}.
$$

A direct expansion gives

$$
 w(B-Ab)=-va P_r(v),
\quad P_r(v)=(1+2r)v^2+(4r^2+2r-2)v+2r^3+2r^2-r.
$$

The focus-sign lemma gives first Lyapunov sign equal to that of (P_r(v)). Substituting (v=r(1-s)/((1+r)s)) gives

$$
 Q_r(s)=\frac{r(1+r)^2}{(rv+r+v)^2} P_r(v).
$$

The multiplier is positive. The endpoints and the quadratic discriminant are

$$
 Q_r(s_0)=\frac{r(r+1)^2(r^2+3r-1)}{(r^2-r-1)^2},
\quad Q_r(s_{BT})=\frac{(r+1)^3(2r^3+3r^2+r-1)}{(r^2+r+1)^2},
$$
$$
 B_r^2-4A_rC_r=-4(r+1)^2(2r^3+3r^2+r-1).
$$

The quadratic is strictly convex. The polynomial (2r^3+3r^2+r-1) increases strictly for positive (r); its unique positive root lies between (0.39) and (0.40), while (r_A\in(0.30,0.31)). For (r<r_A) both endpoints have negative values, and strict convexity gives negativity throughout. At (r_A) the left endpoint is zero and all points to its right are negative. Between the thresholds the left endpoint is positive and the right negative; because the quadratic opens upward, exactly its smaller simple root lies between the endpoints. At (r_B) the discriminant is zero and the root is at (s_{BT}), hence is excluded. Above (r_B) the discriminant is negative, so the quadratic is everywhere positive. This proves all assertions about the first coefficient.

## 5. Exact second coefficient and nondegenerate unfolding

At a zero of the first coefficient (B=Ab), we have

$$
 d(z)=\frac{z}{sw}\left(A+\frac{Cu^2}{1+bu}\right).
$$

Let (d_1^*=1+2a), the coefficient of (u) in (D(u)). From (1), (g(x)=(sw/v)u(1+(b-d_1^*)u+O(u^2))), and integrating with (dx=x_0du) gives

$$
 z=\kappa u\left(1+\frac{b-d_1^*}{3}u+O(u^2)\right),
 \quad \kappa^2=x_0sw/v>0.
$$

Inverting and substituting,

$$
 u=\frac z\kappa-\frac{b-d_1^*}{3\kappa^2}z^2+O(z^3),
\quad
 \frac{u^2}{1+bu}=\frac{z^2}{\kappa^2}+\frac{2d_1^*-5b}{3\kappa^3}z^3+O(z^4).
$$

Consequently the even coefficient of order four is

$$
 d_4=\frac{C(2d_1^*-5b)}{3sw\kappa^3}.
$$

We show it is strictly negative. Multiplying (5b-2d_1^*) by (w) yields the quadratic

$$
 T_r(v)=(1+5r)v^2+(9r^2+r-2)v+2r^2+4r^3.
$$

Its discriminant is (r^4-38r^3-43r^2-4r+4). This is negative for (3/10\le r<1): at (3/10) it is negative, and its derivative (4r^3-114r^2-86r-4) is strictly negative on ((0,1)). Every first-coefficient zero has (r\ge r_A>3/10), so (T_r>0), and (w>0, C>0). Hence (d_4<0). The lemma proves the second Lyapunov coefficient is positive and the weak-focus order exactly two.

To verify the fixed-(r) two-parameter unfolding, use ((s,h)) as coordinates for the equilibrium and parameters near any point on the admissible Hopf locus: (i=r(1-s)/(1+r)), (p=1/s-hi). Its Jacobian in the map to ((p,h)) is (-1/s^2+hr/(1+r)=-\det J/[is(1+r)]\ne0), where (J) is the original two-dimensional equilibrium Jacobian and (det J>0) at Hopf. The trace is

$$
 \operatorname{tr}J=shi-i/s-r,
$$

whose derivative with respect to (h) at fixed (s) equals (si>0). Along the zero-trace curve the first radial coefficient is a nonzero smooth multiplier times (Q_r(s)). Its derivative with respect to (s) at the zero is nonzero because the smaller root is simple (including (s=s_0) at (r_A)). Therefore the trace and first Lyapunov coefficient give independent local scalar unfolding parameters. Together with the positive second coefficient and nonzero frequency, the standard generalized Hopf theorem yields the asserted nondegenerate Bautin unfolding. At (r_A) this is a statement in the analytically extended parameter plane only.

## 6. Scope and antecedents

The source is Díaz Celauro, Balenzuela, Gómez-Gardeñes, Kuperman, *Multimolecular transmission kinetics on hypergraphs*, arXiv:2612.47717v1 (2026-12-30), https://arxiv.org/abs/2612.47717 . Section 5.3, Eqs. (23)–(33) and Result 6 already establish the mean-field equations, Hopf location and golden-ratio bound; their numerical observation locates the two critical ratios near 0.303 and 0.40. Section 6 explicitly calls for analytical determination of the Bautin point.

M. Lu, D. Gao, J. Huang and H. Wang, *Relative prevalence-based dispersal in an epidemic patch model*, J. Math. Biol. 86 (2023), 52, https://doi.org/10.1007/s00285-023-01887-8 (author PDF https://www.math.ualberta.ca/~hwang/LuGaoHuangWang-JMB2023.pdf), already give the focal-value formulas and general interior codimension-two classification in §2.3, including the same positive second coefficient, and the codimension-three BT cusp and unfolding in §2.2. Section 0 maps the equations exactly to the zero-demography boundary of their parameter region. The present note gives the explicit closed-form slice thresholds and independent boundary proof, not the first general Hopf/BT classification.

Wang, Zhao, Luo and Leng, *Simplicial SIRS epidemic models with nonlinear incidence rates*, Chaos 31 (2021), DOI:10.1063/5.0040518, is the direct earlier higher-order-model antecedent cited by the source; Alexander and Moghadas, *Bifurcation analysis of an SIRS epidemic model with generalized incidence*, SIAM J. Appl. Math. 65 (2005), DOI:10.1137/040604947, is an earlier general nonlinear-incidence bifurcation antecedent. Van den Driessche and Watmough, *Epidemic Solutions and Endemic Catastrophes* (2003), and Jin, Wang and Xiao, *An SIRS model with a nonlinear incidence rate* (2007), DOI:10.1016/j.chaos.2006.04.022, are earlier quadratic-incidence SIRS model and Hopf/BT antecedents. Classical planar focus and generalized Hopf theory are used only for the standard interpretation of the explicitly calculated return coefficients; the sign calculation itself is independently proved above.

The companion symbolic replay checks the algebraic identities but is not needed for the analytical argument. No global cycle-termination claim is made.
