# Riemann's Nobili streamlines for arbitrary interior sources in every radial dimension

## Statement and scope

Riemann's 1855 electrochemical Nobili-ring model poses a curvature question for axisymmetric current lines. Our earlier January 1 proof established nonnegative curvature and absence of sign-changing inflections for arbitrary source height in the physical radial dimension two; a separate December 31 paper established the stronger strictly positive curvature conclusion for SURFACE sources in every radial dimension but explicitly left interior sources open. This companion extends the arbitrary-height sign theorem to every radial dimension, finite or infinite insulating cylinder. Its mechanism is the dimension-dependent Bessel hitting-time law and a Gaussian bridge with common Gamma scale, which produces exactly the convex perspective required for the streamfunction.

Let d>=1 be an integer, β>0, 0<α<=β and c in (0,infty]. In the cylinder |x|<c, 0<z<β in R^{d+1}, set r=|x|. Let u(r,z) be the radial harmonic potential of a single positive axial point source at z=α, with grounded bottom, insulated top and insulating lateral wall. Away from the source its meridian equation and boundary conditions are
```
u_rr+(d-1)r^-1 u_r+u_zz=0,
u(r,0)=0, u_z(r,β)=0, u_r(c,z)=0 if c<infty.            (1)
```
At infinite radius use the bounded Green potential. When α=β the source is understood by the usual even reflection across the insulating surface. For d=1 the radial coordinate describes the even problem on a one-dimensional horizontal interval (the underlying potential is two-dimensional and logarithmic at the source). Define the streamfunction up to a constant by
```
v_r=r^(d-1)u_z,  v_z=-r^(d-1)u_r,
```
normalized to have zero lower-axis trace. These equations are compatible by (1). Let C>0 be the full meridian flux through the source and put
```
w=1-v/C.
```
Extend w evenly across the bottom to the open reflected meridian domain D=(0,c)x(-β,β), with (0,infty) in place of (0,c) when c=infty.

**Theorem.** For every d>=1 and all parameters above,
```
0<w<1 on D, and F_d(r,z)=r/w(r,z)^(1/d) is convex on D.
                                                               (2)
```
Furthermore grad v is nowhere zero in D. With the signed meridional curvature convention of Riemann's modern problem formulation, every interior streamline has
```
κ = [v_rr v_z² -2v_rz v_r v_z+v_zz v_r²]/
                 (v_r²+v_z²)^(3/2) >= 0.
                                                               (3)
```
Its curvature zeros, if any, are isolated along the streamline; in particular there are no sign-changing inflections, for arbitrary interior source height in every radial dimension. No strict pointwise curvature assertion is made here, especially for interior sources.

### Sources, connection to earlier results and exact claim

- B. Riemann, *Zur Theorie der Nobili'schen Farbenringe*, Annalen der Physik und Chemie 95 (1855), 130–139; historical original https://www.maths.tcd.ie/pub/HistMath/People/Riemann/Nobili/Nobili.pdf . The modern problem list *Forgotten Open Questions II*, Question 8 pp17–18, December 2026, https://hexagonmath.org/pdf/2612.08091v1#page=17, distinguishes the original bound on sign-changing inflections from the stronger pointwise strict-curvature and surface-source test cases.
- Earlier arbitrary-source physical-dimension theorem: *Convexity of Riemann's Nobili streamlines in a finite or infinite cylinder*, January 1, 2027, immutable version https://github.com/blakestone-x/math/blob/e55a57f1d832e846264fdfe4734097d726ad97ea/Geometry/Riemann-Nobili1855-StreamlineConvexity-FullCylinder-BesselBridgeBorell-20270101/paper.md . It establishes exactly (2) with d=2 and the curvature consequences for all 0<α<=β, using an exponential scale and four-dimensional bridge. We do not claim a new result in that already-proved physical dimension; the present argument generalizes its mechanism.
- Earlier, separate, stronger surface-source result: *Nobili's streamlines have strictly positive curvature for every cylindrical slab with a surface source*, December 31, 2026, immutable https://github.com/blakestone-x/math/blob/e55a57f1d832e846264fdfe4734097d726ad97ea/Differential-Equations/Riemann-ForgottenQuestionsII-Q8-NobiliSurfaceStreamlines-AllCylinders-AllDimensions-StrictPositiveCurvature-20261231/manuscript.tex . Its theorem is κ>0 for α=β in all d, every finite/infinite c, by complementary theta products and Neumann heat kernel logarithmic-slope monotonicity. It explicitly does not treat α<β. Thus the present all-d surface specialization is weaker and already covered as to curvature; the new geometric range is arbitrary interior source in radial dimensions other than two, plus the convex-perspective statement (2). No first surface-source claim is made.
- J. Pitman and M. Yor, *A decomposition of Bessel bridges*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 59 (1982), 425–457, DOI 10.1007/BF00532802, provides the classical time reversal; we include a density derivation in the needed general dimension.
- C. Borell, *Convex set functions in d-space*, Period. Math. Hungar. 6 (1975), 111–136, and H. J. Brascamp and E. H. Lieb, *On extensions of the Brunn–Minkowski and Prékopa–Leindler theorems, including inequalities for log concave functions, and with an application to the diffusion equation*, J. Functional Analysis 22 (1976), 366–389, give the measure-concavity inequality used below.

## 1. Flux equation, boundary values and boundedness

Differentiation of the streamfunction identities gives
```
L_d v=0,   L_d=∂_rr-(d-1)r^-1∂_r+∂_zz,
                                                               (4)
```
on the actual open meridian domain. The same holds for w. Along the axis away from the source the Cartesian potential is smooth and radial, so u_r=O(r), and v_z=-r^(d-1)u_r has zero axis trace. Hence v is constant on each axis segment, with the lower one normalized to zero.

Here are the flux constants in every dimension. If d>1, the interior point-source singular part is a (r²+(z-α)²)^(-(d-1)/2) with a>0; if d=1 it is -a log sqrt(r²+(z-α)²), with a>0. In either case its singular contribution to
```
v_z = -r^(d-1)u_r
```
is
```
b_d r^d (r²+(z-α)²)^(-(d+1)/2),
 b_d=a(d-1) for d>1, b_1=a.
                                                               (5)
```
Integrating in z across the source, with substitution t=(z-α)/r, shows that the jump between the two axis traces equals
```
C=b_d integral_R (1+t²)^(-(d+1)/2) dt >0
                                                               (6)
```
for an interior source. The integral is finite for every d>=1. The nonsingular locally smooth radial part gives no jump (its contribution to v_z is O(r^d)). This also shows directly the streamfunction is bounded near the singularity: start at a fixed regular height below the source in a small neighborhood and integrate v_z in z; the singular integral is uniformly bounded by (6), and regular contributions are bounded. For a source on the insulated top, reflection gives the corresponding full local point source with doubled singular coefficient a and the physical trace at z=β is half the displayed full jump, so use C equal to half of (6), computed with the reflected coefficient. The trace argument does not require choosing a particular unit for source strength.

The insulating boundaries satisfy v_r=0 on the top and v_z=0 on the side, so v is constant there. Their off-source traces at axis/top and top/side intersections show that both constants equal C. In the surface-source case the top trace C follows directly from the half-jump calculation by approaching (0,β) horizontally along the boundary. Away from the source, the regularity/continuous trace statements are the standard ones for the mixed-boundary Green solution, obtained equivalently by reflection at the bottom and top and regularity at the cylindrical Neumann wall. In particular the top/side corner is regular by the local independent reflection across the flat top and radial Neumann condition (or ordinary mixed-boundary regularity for the cylinder). At the grounded bottom u_r=0, hence v_z=0; the even extension of v through z=0 solves (4) smoothly for r>0, also by the odd reflection of u across that plate.

Thus in the reflected domain the data for w are
```
w(0,z)=1_{|z|<α} (away from |z|=α),
w(r,±β)=0,
w(c,z)=0 if c<infty.                                  (7)
```
The finite-cylinder solution is bounded by the singularity calculation and regularity. For the infinite slab one can also check boundedness of v directly from the assumed bounded Green potential. On any radial region r>=R>0, expand u in the vertical Dirichlet–Neumann sine basis sin(k_m z), k_m=(m+1/2)π/β. Each coefficient solves the modified Bessel equation of the d-dimensional radial Laplacian, and boundedness selects the decaying radial solution
```
r^{-(d-2)/2} K_{|(d-2)/2|}(k_m r).
```
For d>=2 the ratio at r>=R to its value at R is at most exp(-k_m(r-R)): the prefactor ratio is <=1 and the integral representation K_ν(x)=integral_0^infty e^{-x cosh t} cosh(ν t)dt gives this estimate for the Bessel factor. For d=1 use K_{1/2}(x)=sqrt(π/(2x))e^{-x} and the prefactor cancels the square-root radial ratio, giving exactly the same exponential bound. The coefficients at R are uniformly bounded. Hence the vertical sine expansion and its differentiated series for u_z converge absolutely and uniformly for r>=R+1, with exponentially decaying u_z uniformly in z. Integrating v_r=r^(d-1)u_z in r yields bounded v uniformly over z, since every fixed finite polynomial radial weight is integrable against the exponential tail. This verifies boundedness needed for optional stopping in the unbounded case.

## 2. Killed Bessel process and dimension-dependent hitting time

Let a=d/2>0 and let R_t be the Bessel diffusion of dimension δ=2-d, started at r>0 and absorbed at zero. This means it solves the stochastic equation
```
dR_t=dW_t+(δ-1)/(2R_t)dt
     =dW_t-(d-1)/(2R_t)dt
```
until its first hit of zero. For δ<=0 this is the killed positive-half-line diffusion; no continuation below zero is used. Independently let Z_t be standard one-dimensional Brownian motion from z. Write T for the first hit of zero by R, T_c for its first hit of c (infty when c=infty), and T_β for the first exit of Z from (-β,β). The generator before exit is L_d/2.

The zero hitting time has the exact law
```
T = r²/(2E) in distribution,   E ~ Gamma(a,1),
f_t(r)= r^{2a} e^{-r²/(2t)}/[2^a Γ(a) t^(a+1)].
                                                               (8)
```
For example P_r(T<=t)=Γ(a,r²/(2t))/Γ(a), using the upper incomplete Gamma function. This follows from the standard killed Bessel hitting law; alternatively the displayed survival-boundary expression solves the one-dimensional backward equation ∂_t H=(∂_rr-(d-1)r^-1∂_r)H/2 with zero initial interior value and unit value at r=0, as can be checked by putting x=r²/(2t), H_x=-x^(a-1)e^{-x}/Γ(a). In detail the generator gives [x H_xx+(1-a)H_x]/t=-x H_x/t=∂_t H. Bounded-solution uniqueness by stopping the killed diffusion identifies the law. As t tends to infinity, the probability in (8) tends to 1. Thus T is finite almost surely, strictly positive and atomless.

Apply Itô's formula to the bounded harmonic function w on compact exhaustions of D, stop upon exit, and pass to boundary traces by dominated convergence. The finite exit time is bounded by T almost surely, and compact-exhaustion stopping times converge to it by continuous paths; the drift is nonsingular on compact interior regions and the process does not explode before its hit of zero. By independence, the vertical endpoint at any independent strictly positive time has an atomless distribution, and a vertical wall hitting time is atomless. The radial lower and upper endpoints cannot be hit simultaneously. Hence the exceptional trace coordinates |z|=α or the coincidences of radial absorption with vertical exit have probability zero. We obtain exactly
```
w(r,z)=P_{r,z}(T<T_c, T<T_β, |Z_T|<α).
                                                               (9)
```
For finite c the harmonic function r^d in the radial generator, stopped on hitting zero or c, gives P_r(T<T_c)=1-(r/c)^d>0 (apply optional stopping to the bounded stopped radial harmonic martingale; exit occurs by T). For c=infty this probability is 1. At any strictly positive deterministic t, Brownian motion killed on the vertical interval has a strictly positive heat kernel between interior points, so it has positive probability to survive and end in (-α,α). Integrating over the independent radial law in (9) proves w>0. The corresponding vertical exit probability is positive for every t>0, showing w<1. When c=infty and z fixed, (8) gives T→infty in probability as r→infty, while T_β is almost surely finite independent of r. Thus w(r,z)→0 as r→infty.

## 3. General Bessel time reversal and Gamma-scaled Gaussian paths

The reverse of the killed δ=2-d radial path conditional on T=t is a Bessel bridge of dimension δ'=4-δ=d+2 from zero to r of duration t. We give the density computation to verify every normalization, including the d=1 case.

For x,y>0 and s>0, the killed positive-half-line radial transition density for δ, and the transition density for δ', respectively, are
```
p_s^-(x,y) = (x/y)^a (y/s) exp(-(x²+y²)/(2s)) I_a(xy/s),
p_s^+(x,y) = (y/x)^a (y/s) exp(-(x²+y²)/(2s)) I_a(xy/s).
                                                               (10)
```
Here I_a is the modified Bessel function. The positive-dimension formula is the ordinary radial Brownian transition density. The killed formula follows also by the Doob h-transform of δ' with harmonic function h(x)=x^{-d}, giving the killed kernel h(y)/h(x) times p_s^+ and changing the radial drift to -(d-1)/(2x); this is the absorbing rather than reflecting version for d=1. The entrance density of δ' from zero is
```
p_s^+(0,y)= y^(d+1) exp(-y²/(2s))/
                       [2^a Γ(a+1) s^(a+1)].
                                                               (11)
```
This is the length density of a centered (d+2)-dimensional Gaussian vector of time s. Equations (8), (10), (11) give
```
p_s^-(x,y)=(y/x)p_s^+(y,x), 
f_s(y)= a p_s^+(0,y)/y.
                                                               (12)
```
Given 0<t_1<...<t_m<t and values y_1,...,y_m>0, the conditional density of (R_{t_i}) given T=t is
```
[p_{t_1}^-(r,y_1) p_{t_2-t_1}^-(y_1,y_2)... 
 p_{t_m-t_{m-1}}^-(y_{m-1},y_m) f_{t-t_m}(y_m)]/f_t(r).
```
Substituting (12) telescopes the y_m/r factors and the final a/y_m against the denominator a/r. The remaining density is the bridge density for p^+ from zero to r of duration t, at the reversed observation times. Continuous path laws follow from these finite-dimensional identities.

Let E have the Gamma(a,1) law, B_s be scalar standard Brownian motion on [0,1], and W_s a standard centered (d+2)-dimensional Brownian bridge on [0,1]. Take them mutually independent. Conditional on the duration T=t, the δ' bridge norm has the law of the norm of a Brownian bridge from the zero vector to r e_1 of duration t (conditional on the endpoint length, rotation invariance makes the radial path law identical to that for any fixed endpoint direction). Conditional Brownian scaling and (8) thus give the simultaneous path representation
```
Z_{Ts} =_law z + r B_s/sqrt(2E),
R_{T(1-s)} =_law r ||s e_1+W_s/sqrt(2E)||, 0<=s<=1.
                                                               (13)
```
This is a law of the pair jointly, with common duration; the two original paths are independent conditional on that duration. Only the radial path is reversed. This is harmless in (9), which tests each path's wall avoidance and only the vertical endpoint, not coincidences of the paths at matching times.

## 4. Dimension-independent grid step with exponent -1/d

We prove (2) through finite grids and a limit, as in the physical-dimension precursor but with the exact new Gamma shape. Fix a finite grid 0<s_1<...<s_m=1. Let G be the joint Gaussian vector of scalar Brownian samples B_{s_i} (including the endpoint) and bridge blocks W_{s_j} for j<m (omit the deterministic bridge at time 1). Its covariance Σ is positive definite by independent Brownian increments and the usual conditional interior bridge covariance. Write N for its total number of scalar coordinates (do not confuse N with d). Integrating over the common independent Gamma(a,1) scale in (13), the vector Y=G/sqrt(2E) has positive probability density
```
f(y)=const_Σ (1+y^T Σ^{-1}y)^(-(N+d)/2).
                                                               (14)
```
Indeed the conditional Gaussian factor is a constant times e^{N/2} exp(-e y^TΣ^{-1}y), and the Gamma density contributes e^{a-1} exp(-e)/Γ(a); integrating e>0 gives the asserted power N/2+a=(N+d)/2.

The density (14) is s-concave for s=-1/(N+d), since f^s is a positive constant times sqrt(1+y^TΣ^{-1}y), a convex function. Here d>=1 ensures -1/N<s<0. The measure form of the Borell–Brascamp–Lieb inequality gives, for measurable sets A,B of positive measure,
```
μ(η A+(1-η)B) >=
 [η μ(A)^(-1/d)+(1-η) μ(B)^(-1/d)]^(-d),
        0<η<1.
                                                               (15)
```
This uses the standard exponent s/(1+Ns)=-1/d. The crucial fact is that it depends on the radial dimension d, not on the grid dimension N.

Write y_i^v for the scalar coordinates and y_j^r∈R^{d+2} for the bridge blocks. The grid event is the convex open set
```
A(r,z)={y: |z+r y_i^v|<β for all i,
           |z+r y_m^v|<α,
           ||r(s_j e_1+y_j^r)||<c for j<m}.
                                                               (16)
```
Omit the last constraints for c=infty; the radial endpoints are automatic because the reversed path has endpoints 0 and r<c. Put w_grid(r,z)=μ(A(r,z)), which is at least w(r,z)>0 by (9) and (13).

For x_i=(r_i,z_i) in D, bar x=(1-λ)x_1+λx_2 and bar r its radial coordinate, define η=(1-λ)r_1/bar r, so 1-η=λr_2/bar r. If y_i∈A(x_i), each constrained vertical scalar at (bar x,η y_1+(1-η)y_2) is exactly the convex combination with weights 1-λ,λ of the old scalars. The analogous identity for each radial bridge block is
```
bar r(s_j e_1+η y_{1j}^r+(1-η)y_{2j}^r)
 =(1-λ)r_1(s_j e_1+y_{1j}^r)
    +λ r_2(s_j e_1+y_{2j}^r).
```
The norm triangle inequality shows that all radial constraints persist. Thus
```
η A(x_1)+(1-η)A(x_2) subset A(bar x).
```
Applying (15) and multiplying after taking the inverse d-th root by bar r gives
```
bar r w_grid(bar x)^(-1/d) <=
 (1-λ) r_1 w_grid(x_1)^(-1/d)+λr_2 w_grid(x_2)^(-1/d).
                                                               (17)
```
Hence this grid perspective is convex for every finite grid.

Choose nested grids with dense union, keeping the vertical endpoint. The events decrease to the event in (9) almost surely. The only potential discrepancy from continuity is a boundary wall touched at some non-grid time without crossing. For the original radial diffusion, a first hit of the finite wall c strictly before absorption is followed by values above c arbitrarily immediately almost surely: its drift is bounded in a neighborhood of c>0, so its law up to a small exit from that neighborhood is locally absolutely continuous with respect to Brownian motion, which has immediate two-sided oscillation, and apply the strong Markov property. This transfers to the reversed radial path because the wall event is unchanged by reversal. Vertical Brownian motion has the same crossing property at either wall. The coincidences of a wall hit with the independent absorption time T and of the vertical endpoint with ±α have probability zero by the atomless laws. The starting point is strictly inside and the reversed radial endpoint constraints are automatic. These arguments prove exact decreasing-event convergence, not just a heuristic discretization.

Since w_grid decreases to the positive w, the perspective functions converge pointwise to F_d=r w^-1/d. Passage to the limit in (17) proves its convexity.

## 5. Curvature and isolated zeros in every radial dimension

For each γ∈(0,1) convexity of F_d implies the strict superlevel is convex:
```
{w>γ} = {F_d - γ^(-1/d) r <0}.
                                                               (18)
```
The relative closed superlevel is likewise convex. On D the equation L_d w=0 has real-analytic coefficients (r>0) and uniformly elliptic principal part; analytic elliptic regularity makes w real analytic locally. It is nonconstant by positivity and its zero wall values (7).

There are no interior critical points. If grad w(x_0)=0, its first nonzero homogeneous Taylor term P_m of w-w(x_0) has m>=2 and is harmonic, since the lowest-degree term of L_d w is ∆P_m. Such a nonzero homogeneous harmonic in two variables is, after rotation and a coefficient, Re(x+iy)^m. For m=2 take opposite positive directions; their midpoint is zero and its w-value is w(x_0). For m>=3 take consecutive maximum directions, separated by 2π/m; their midpoint is nonzero and has negative P_m. Multiplying these directions by sufficiently small positive ε and translating to x_0, the two points belong to the strict superlevel w>w(x_0), but their midpoint does not, by Taylor expansion. This contradicts (18). Hence grad w, and thus grad v, never vanishes.

For a nonzero tangent vector T=(w_z,-w_r) to the level curve, D w[T]=0. Differentiating F_d=r w^-1/d along T twice at the point gives
```
D²F_d[T,T] = -(r/d) w^(-1/d-1) D²w[T,T].
```
All mixed or quadratic terms involving D w[T] vanish; the radial factor r is affine. Convexity yields D²w[T,T]<=0. Since v=C(1-w) with C>0, this is precisely the signed curvature inequality (3) for its regular level curves.

Finally no level curve contains a straight segment. If a line segment in D had constant w=γ∈(0,1), analyticity along that line would extend constancy throughout its connected intersection with the convex domain D. At least one end of this interval reaches a strip wall or finite radial side with zero trace, or radial infinity in the unbounded slab (where w tends to zero for fixed z). If one endpoint is on the axis, select the other, which has positive r or is at infinity; both endpoints cannot lie on the axis unless the whole line does. Thus one avoids any possible axis-source discontinuity. In the unbounded slab an unbounded line remaining in the strip must be horizontal, so the fixed-z decay applies. Every case contradicts γ>0.

Since regular analytic level curves have analytic signed curvature in a regular local parameter, a curvature zero set can accumulate in the interior of a connected local arc only if curvature vanishes identically nearby, which would give a straight segment. Hence zeros are isolated. The nonnegative sign excludes every sign-changing inflection, as claimed. This curvature deduction is the same planar-meridian analytic argument as in the d=2 precursor, now driven by the convex perspective (2) for every radial dimension.

## Scope and review status

The earlier December 31 source-at-surface theorem is strictly stronger regarding curvature for α=β in every d. The earlier January 1 physical-dimension theorem already supplies the complete arbitrary-height sign result for d=2. Both own antecedents are explicitly pinned above, and the present result extends the arbitrary-height argument in dimension with the different Gamma shape and Bessel bridge. It does not assert new strict-curvature results for general interior sources. Classical Bessel hitting/reversal and the measure-concavity theorem are credited. Fresh targeted current queries for all-dimensional arbitrary interior-source Nobili curvature and convex streamline perspectives returned only the modern historical problem itself and the credited own surface-source and physical-dimension results. Own repository aliases and raw WRS 14,045/AIRR 5,212 entries likewise yielded no matching all-dimensional arbitrary interior-source theorem. Independent cold reviews of the full 23,921-byte mathematical manuscript passed, including logarithmic/point-source flux normalization, the bounded infinite-radius expansion, killed-Bessel Gamma law and time reversal densities, common-scale Student measure, exact exponent and perspective interpolation, wall-crossing limit, no critical or straight-line level and analytic curvature conclusion. Both exact own predecessors and the classical analytic/probabilistic inputs are expressly credited.
