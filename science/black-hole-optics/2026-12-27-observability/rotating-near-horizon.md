# Exact Kerr exterior arbitrarily close to its horizon: genuine massive Einstein–Vlasov Cauchy data and domain exhaustion at fixed spin

Private analytic candidate, 27 December 2026. No claim of novelty, global absence of an event horizon, future noncollapse, stationary microscopic equilibrium, or nonlinear stability. Builds on checkpoint 94's fixed-width velocity moment construction but removes its diffuse-compactness restriction for initial data and finite exterior experiments.

## Theorem (quantifiers)

There exist constants a_*>0 and delta_*>0 such that for every mass M>0, fixed |a|/M<a_* (including nonzero spin), and every matching radius R0=r_+(M,a)+delta M with 0<delta<delta_*, there is a smooth, complete, one-ended Einstein–Vlasov initial datum (h,K,f) on R^3, with nonnegative unit-rest-mass particle density of compact phase-space support, such that:

1. The first and second fundamental forms exactly coincide with Kerr(M,a)'s Boyer–Lindquist (BL) t=0 data at every r>=R0. The distribution vanishes there. ADM mass and angular momentum are M and Ma.
2. All coordinate spheres r>0 have strictly positive geometric outward mean curvature and zero tangential trace of K. No closed smooth embedded strictly future-trapped surface or marginally outer trapped surface contained in this initial slice (with outer orientation towards the asymptotically flat end) exists. This is an initial-slice assertion: an event horizon can exist without one of these surfaces.
3. Its genuine EV maximal globally hyperbolic development contains an isometric copy of the Kerr exterior determination region D_K(U), U={t_BL=0,r>R0}, or at least every relatively compact causal diamond with initial base in U by geometric uniqueness. In particular a sufficient two-sided gate for a point is
       |t_BL| < L_{R0}(r) := int_{R0}^r [(s²+a²)^2-a² Delta(s)]^(1/2)/Delta(s) ds,
   where Delta=s²−2Ms+a². At a fixed equatorial point this sufficient gate is sharp (the fastest radial Kerr causal trajectory is equatorial and zero-angular-momentum). No smallness or absorption estimate is involved.
4. At each fixed spin in the stated range, for any compact set of bounded BL time in the exterior r>r_+, a sufficiently small delta puts the entire set in the gate. Thus exact equality of finite exterior observations whose full causal support is confined to that region can hold arbitrarily deep in the exterior, and arbitrarily long (each interval finite). The parameter delta depends on the experiment, not the spin. In particular any prescribed finite number of windings of exterior near-critical equatorial null returns can be realized in one such genuine coupled EV spacetime, with exactly the same return times, directions and ray transport as Kerr.

The construction also allows hollow matter and a prescribed bounded subluminal mean outward radial velocity on the particle support, as in section 5. This does not establish global dispersion. A BH could still form later; this theorem must not be advertised as a horizon/horizonless counterexample in the global event-horizon sense.

## 1. Scale and mass profile

Set M=1. Restore units by scaling spacetime lengths by M, density and distribution by M^-2 in a physical orthonormal unit-mass momentum frame; extrinsic curvature scales as M^-1 in physical unit frames. Define r_h=1+sqrt(1−a²), r_-=1−sqrt(1−a²), m_h=r_h/2, R0=r_h+delta. Restrict |a|<=1/4 and 0<delta<1/4 initially, so r_h>1.96 and R0<2.25. Further decrease a_* below as needed, independently of delta.

Let w=delta/12. Fix a smooth density shape equal zero for r<=r_i=1/2, monotonically increasing to one on [1/2,3/4], one on [3/4,R0−w], decreasing smoothly to zero on [R0−w,R0], and zero beyond. All joins infinitely flat; any fixed flat bump transition scaled to the respective interval works. Normalize rho(r)=rho_delta b(r) by 4pi int rho(s)s² ds=m_h. The plateau on [3/4,1.8] gives rho_delta bounded above, and the fixed outer radius upper bound and m_h lower bound give rho_delta bounded below, uniformly in a and delta. Define m(r)=4pi int_0^r rho s² ds and F=1−2m/r, extended F=1 at the center. Then F=1−r_h/r=:F_K for r>=R0, but F>0 everywhere. Proof: on 0<r<=R0−w the profile is nondecreasing, so m/r³<=4pi rho/3 and (m/r)'=(r m'−m)/r²>=0. Consequently 2m/r<=r_h/(R0−w)<1 there. For r>=R0−w, 2m/r<=r_h/(R0−w) as well. Uniform lower bound F>0 is not needed across delta. F' is uniformly bounded on every fixed annulus r>0 since m and rho are. On [3/2,R0] rho is nonincreasing, and d=m_h−m obeys 0<=d<=4pi R0² (R0−r)rho(r), d'=-4pi r²rho. In particular d+m'<=C rho. No rho'/rho bound is imposed.

## 2. Kerr factorization extends to r below the horizon

In the BL exterior define Sigma=r²+a² cos²theta, Delta=(r−r_h)(r−r_-), A=(r²+a²)²−a² Delta sin²theta. Define
    C_K=Sigma/[r(r−r_-)],
    gamma_K=Sigma dtheta²+(A/Sigma) sin²theta dphi²,
    ntilde=sqrt(Sigma r(r−r_-)/A), beta=-2 a r/A.
Then h_K=C_K dr²/F_K+gamma_K. The spacetime lapse is sqrt(F_K) ntilde and the shift equals beta partial_phi. With convention K=−(1/2) Lie_n h, stationarity gives
    (K_K)_{rphi} = F_K^(-1/2) L_K,   L_K=(gamma_K)_{phiphi} beta_r/(2 ntilde),
    (K_K)_{thetaphi} = F_K^(1/2) N_K,
    N_K=(gamma_K)_{phiphi} [−4 a³ r²(r−r_-) sin(theta) cos(theta)/A²]/(2 ntilde).
Indeed beta_theta=F_K[−4 a³ r²(r−r_-) sin(theta) cos(theta)/A²]. Every other K component is zero. (Switch K sign and momentum constraint convention together if necessary.)

The key: C_K, gamma_K, L_K, N_K and ntilde have smooth real-analytic continuations on fixed r>=1, including r=r_h, because C_K>0, Sigma>0 and A>0 there. The unphysical F_K sign below r_h causes no problem since no square root of F_K remains in these coefficients. In angular charts, gamma_K−r² dOmega²=(Sigma−r²)dOmega²+a²(1+2r/Sigma)(sin²theta dphi)^2. Thus axis-regular. L_K dphi is a scalar smooth multiple of sin²theta dphi; likewise N_K dtheta dphi is a smooth multiple of d(cos theta) (sin²theta dphi), symmetrized as needed. For r in any fixed compact subannulus [1,Rmax], C_K−1, gamma_K−r²dOmega² and their fixed-order coordinate derivatives are O(a²), L_K and derivatives O(a), N_K and derivatives O(a³), in regular angular charts.

Choose a fixed smooth radial cutoff chi equal zero for r<=1 and one for r>=3/2. Use coefficients
    C=1+chi(C_K−1), gamma=r² dOmega²+chi(gamma_K−r²dOmega²),
    L=chi L_K, N=chi N_K.
For r<=1 choose spherical coefficients C=1, gamma=r² dOmega², L=N=0 without evaluating the continuation. Define
    h=(C/F) dr²+gamma,
    K_{rphi}=F^(-1/2)L, K_{thetaphi}=F^(1/2)N, other components zero.
These fields are smooth and positive where required; they are Euclidean and K=0 near the regular center, exactly Kerr outside R0, with axis and infinity regular. h and K may become large in the near-horizon shell as delta->0, but for every fixed positive delta smoothness and completeness are clear, and the constraints below are controlled without dividing by F. K has trace zero, because h is diagonal in regular polar patches and K is purely mixed with phi.

## 3. Hamiltonian and momentum constraints with no inverse-F loss

Let B=sqrt(C), k0=(1/(2B)) partial_r gamma, H0=tr_gamma k0. The mean curvature and second fundamental form of r-spheres in h are H=sqrt(F) H0 and k=sqrt(F) k0. Denote by R_gamma and Delta_gamma the intrinsic scalar curvature and Laplace-Beltrami operator on each sphere. Gauss-Codazzi gives (with positive curvature convention on a round sphere)
    R_h=R_gamma−|k|²−H²−2 sqrt(F)/B partial_r H−2/B Delta_gamma B
       =R_gamma−2 B^-1 Delta_gamma B
        −F(|k0|²+H0²+2 B^-1 partial_r H0)−F' H0/B.
Derivation: radial lapse in h is B/sqrt(F); standard normal foliation scalar-curvature formula uses −2 (radial lapse)^-1 partial_r H and −2 (radial lapse)^-1 Delta_gamma(radial lapse). Since F depends only on r, both simplify as displayed. This identity can be verified on a general diagonal block metric or by differentiating the first/second forms. It is exact, not a perturbation.

The K norm is
    |K|²=2 gamma^{phiphi}[ L²/C + F gamma^{thetatheta} N²].
Thus the Hamiltonian source 16pi e=R_h+(tr K)²−|K|²=R_h−|K|² is
    16pi e = E0+F E1+F' E2,
    E0=R_gamma−2 B^-1 Delta_gamma B−2 gamma^{phiphi} L²/C,
    E1=−|k0|²−H0²−2 B^-1 H0'−2 gamma^{phiphi} gamma^{thetatheta} N²,
    E2=−H0/B.
For spherical coefficients E0=2/r², E1=−2/r², E2=−2/r, giving 16pi rho=4m'/r². For Kerr coefficients the formal expression E0+F_K E1+F_K' E2 vanishes (vacuum constraint) on r>r_h. Since the coefficients and F_K are analytic on r>=1 independently of sign of F_K, the identity extends below r_h there; use an angular patch then continuity across axis. Note in particular no second F derivative and no F^-1 multiplier.

The momentum source depends only on the axial component j_phi. For symmetric K and a coordinate index j the divergence satisfies
    D_i K^i_j = (1/sqrt(det h)) partial_i(sqrt(det h) K^i_j) − (1/2)K^{ik} partial_j h_ik.
By axisymmetry all derivatives phi vanish, all h_ik are diagonal, and K is offdiagonal, so j_r=j_theta=0. Put G=sqrt(det gamma) in the polar chart. We have
    sqrt(det h)=B G/sqrt(F),
    sqrt(det h) K^r_phi=G L/B,
    sqrt(det h) K^theta_phi=B G gamma^{thetatheta}N,
    8pi j_phi= sqrt(F)/(BG) [partial_r(G L/B)+partial_theta(B G gamma^{thetatheta}N)].
The bracket is independent of F and vanishes whenever the coefficients are uncut Kerr ones: it vanishes for vacuum on r>r_h and again extends analytically through r_h. Therefore there is **exactly zero current in the entire outer collar r>=3/2** despite the density profile change. All angular-axis estimates below mean invariant spatial norm of j, using regular frames. The factor sqrt(F) in j's norm, not its inverse, is crucial.

## 4. Uniform positive constraint energy for a fixed small spin; exact particle constraints

On r<1, e=rho and j=0. On the fixed transition 1<=r<=3/2, all coefficient differences in the preceding Hamiltonian formula from their spherical counterparts are uniformly O(a²) (derivatives of C,gamma in fixed atlas bounded through second order), while F and F' uniformly bounded by section 1. Hence |e−rho|<=C_* a²; rho is uniformly bounded below on this plateau, so |e−rho|<=C_*' a² rho. Similarly |j|_h<=C_* |a| (cutoff derivatives fixed), hence <=C_*' |a|rho. At the edge r>=3/2 compare Kerr-coefficient Hamiltonian against the exact vacuum identity:
    16pi e=E1(F−F_K)+E2(F'−F_K'),
    16pi rho= (−2/r²)(F−F_K)+(−2/r)(F'−F_K').
Here F−F_K=2d/r, F'−F_K'=−2m'/r−2d/r². The coefficients differ from the spherical ones by O(a²), uniformly on the fixed bounded annulus. By the tail estimate d+m'<=C rho,
    |e−rho|<=C a² rho
through the entire flat edge, with constant independent of delta. Outside both vanish. This bypasses the divergent rho' of very thin smooth tapers and does not require positive principal pressures of any stationary effective stress.

Thus decrease a_* uniformly so e>=rho/2 and |j|_h<=C|a|rho. Use a fixed normalized radial C-infinity nonnegative velocity bump psi supported |v|<=1/4 with int v_i v_j psi = sigma² delta_ij>0. In a local physical orthonormal spatial frame set
    W(x,v)=(e+j dot v/sigma²)psi(v),
    f(x,p)=W(x,v)(1−|v|²)^3,  v=p/sqrt(1+|p|²).
Decrease a_* further to guarantee |j|/(4 sigma²)<=e/2. Then f>=0 and its exact mass-shell energy/current equal e,j because p^0 d³p=(1−|v|²)^(-3)d³v. This is the same frame-independent expression as checkpoint 94; no density division and no shrinking velocity support at the flat edge. It is globally smooth for each fixed delta; smooth orthonormal frames in local charts suffice because the definition is rotation-invariant. The actual constraint equations have been solved exactly for nonnegative unit-mass particles. The subsequent Einstein–Vlasov evolution uses their true stress; there is no claim of a preexisting stationary four-dimensional metric consistent with these particles. Smooth fixed-delta Cauchy data imply the usual local EV existence and unique maximal globally hyperbolic development. No uniform Sobolev bound in delta or all-time evolution theorem is used.

## 5. Optional radial current without changing the Hamiltonian

To add genuinely outward particle mean motion, add a diagonal radial component K_{rr}=(C/F) k with k=q(r)/(sqrt(F) B). This adds k to tr K and k² to |K|², so (tr K)²−|K|² stays unchanged exactly. By the same divergence identity as section 3:
    8pi delta j_r = k partial_r(log G)=k B H0,
    8pi delta j_A = −k partial_A log B−partial_A k=0.
Thus in the outward unit radial normal n=(sqrt(F)/B) partial_r, 8pi delta j(n)=sqrt(F) k H0=q H0/B. For q=4pi r rho u with smooth 0<=u<=u_max<1, radial physical j becomes rho u times (r H0/(2B))=rho u (1+O(a²)) on the modified collar and exactly rho u on the spherical region. Fix e.g. u_max=0.8; choose a sufficiently small independent of delta to ensure |j|<e with a uniform gap. Compact support of q (rho times bounded smooth function) gives exact Kerr outside and smoothness, including the flat edge and inner vacuum. The radial trace of K does not affect tangential trace on r-spheres.

For an explicitly supported *outgoing* distribution rather than just mean current, choose u=u0 in (0,1) on all rho support, with hollow center as above. Define W=e b_e(v−j/e) where b_e is a fixed normalized smooth radial bump in velocity ball radius eta about zero, choosing eta < min(u0/4,(1−u0)/4). Then its mean is j/e, all v_rad>u0/2 and |v|<1 if a small. Caution: j/e at boundary need not have smooth derivative limits. Avoid this ratio entirely with a fixed centered bump around u0 n and **linear** moment perturbation. On matter and neighboring annuli n is smooth (no support near center); let z=v−u0 n, choose psi(z) normalized radial with covariance sigma_eta². Put
    W=(e+(j−u0 e n) dot z/sigma_eta²) psi(z).
Since |j−u0 e n|<=C|a| rho, shrink a_* independent delta to ensure positivity prefactor. Then int W=e, int vW=j. Convert W to f as in section 4. Every particle initially has strictly positive outward radial velocity, bounded away from zero and one in local normal frames; f is smooth including vacuum boundaries, with fixed momentum support. This is not a proof of all-time outward motion, because metric evolution can subsequently decelerate particles. Also not a claim that all such data lie in published outgoing-shell dispersion criteria.

## 6. No trapped surface contained in the initial slice

Every coordinate sphere has tr_{sphere} K=0 (mixed components with phi off the diagonal; optional radial trace component orthogonal to sphere). Its mean curvature with outward spatial normal is sqrt(F)H0>0. On r<=1 spherical H0=2/r. On [1,3/2] it stays positive by coefficient perturbation. For r>=3/2 Kerr det gamma=A sin²theta and H0=A_r/(2BA), A_r=4r(r²+a²)−2a²(r−1)sin²theta>0; axis by smooth continuation.

Let S be any smooth closed embedded surface in the slice, with outer normal oriented toward the asymptotically flat end, and pick a point of maximal r on an outer boundary component (or any maximum on a connected S). Its tangent plane is that of the r-sphere and its outward normal equals the outward radial normal. Since Delta_S r=tr_S Hess_h r−H_S n(r)<=0 at maximum, H_S>=H_{sphere}>0. At that point tr_S K=0 because their tangent planes agree. With null expansions theta_+=H_S−tr_S K and theta_-=−H_S−tr_S K for this K convention, theta_+>0. This rules out a closed strictly future-trapped surface or a MOTS **contained on the initial slice**. It does not rule out a later trapped surface or event horizon.

## 7. Exact causal gate and fixed-spin exhaustion

In the common vacuum region r>R0 of the Kerr exterior, complete the azimuthal square in the ADM form. Every causal curve with increasing BL t satisfies
    |dr/dt|<=Delta/sqrt(A(r,theta))<=Delta/sqrt(A_min(r)),
    A_min=(r²+a²)^2−a² Delta.
The second inequality uses Delta>0. Equivalently |dL_R0/dt|<=1. A point with |t|<L_R0(r) cannot have a causal curve reaching r=R0 before t=0 (past-directed for t>0, future-directed for t<0). Escape to infinity in bounded t is impossible by the same speed bound and smooth angular charts; r stays bounded away from R0. Thus every relevant inextendible causal curve meets the open exterior U at t=0 and the point is in D_K(U). On equator, the null curves dtheta=0 and dphi/dt=−beta, with radial speed saturating the bound, realize the earliest arrival from r=R0. Such curves suffice to show sharpness of this gate there. Isometry on D(U), equivalently on compact determined subdomains, follows by local uniqueness and finite propagation of Einstein–Vlasov; the common initial particle density vanishes on U, so both developments vacuum there. One uses the subextremal Kerr exterior Cauchy problem on BL t=0; no assumption that the EV global solution is stationary or extends through the same horizon. Kerr time coordinate on this common region is inherited from the isometry.

At fixed a with |a|<a_*<1, the integrand has a pole with positive coefficient: as r approaches r_h,
    sqrt(A_min)/Delta = [(r_h²+a²)/(r_h−r_-)]/(r−r_h)+O(1).
Consequently for any r_min>r_h, L_R0(r_min)->+infinity as delta->0. Given any compact exterior set K with r>=r_min>r_h and |t|<=T finite, choose delta small enough that R0<r_min and L_R0(r_min)>T. All of K lies in an exactly matched vacuum region in a smooth real-particle Einstein–Vlasov development. This is stronger than checkpoint 94's diffuse one-way result and checkpoint 93's stationary prescribed-stress ray result: all finite experiments satisfying this matching support hypothesis can be moved into a true coupled exterior for FIXED spin. For any finite near-critical returning equatorial ray (including arbitrarily many windings for each selected ray) from the standard Kerr geodesic calculation of checkpoint 93, its compact worldline segment fits in such a K; both exterior return trajectories, local clock readings, parallel transport and Jacobi fields coincide exactly. Test-wave data agree only for compatible initial or source data whose causal determination region is contained in D(U). No claim about the full image, arbitrary incoming/outgoing radiation, observation windows reaching the horizon, or nonlinear back-reacting probes without solving their modified common constraints.

## Prior art and known limitations

- Corvino–Schoen vacuum exact Kerr-ended constraint gluing (https://arxiv.org/abs/gr-qc/0301071) and Aretakis–Czimek–Rodnianski characteristic gluing (https://arxiv.org/abs/2107.02456) are established. Neither is used as an unproved prescribed-small-radius theorem here; their aims differ. No priority claim.
- BL Kerr and standard constraint/Gauss foliation formulas are classical. The factorization is designed to avoid inverse-F divergences and angular stress pressure issues when only constraints, and not a stationary metric, are required. This addresses the specific gap from checkpoint 94, not all rotating matter existence questions.
- Spherical and axially symmetric stationary Vlasov existence, global outgoing solutions and stability have separate hypotheses. We do not infer future geodesic completeness of these data from small spin or compact-vacuum domain. The high-order norms can diverge as the outer taper shrinks and F becomes small. Actual compact rotating dispersion or equilibria remain unresolved.
- In particular a regular initial slice without MOTS is compatible with a global event horizon that forms later or already exists. This is an exact **finite-exterior inverse ambiguity of regular versus black-hole initial interiors**, not proof of permanent horizonlessness or impossibility of BH identification under stronger physical assumptions. The optional outgoing moment control is only initial. Future robustness would require genuine coupled global control or a new theorem establishing escape to null infinity. 

## 8. Winding cost and optimal placement in the two-sided gate

There is a quantitative limitation even to the above exact finite-experiment statement. Define c_h=(r_h²+a²)/(r_h−r_-)=1/(2 kappa), with Kerr surface gravity kappa=(r_h−r_-)/[2(r_h²+a²)] (physical M=1 units here). The gate at fixed exterior receiver radius r_D>r_c has L_R0(r_D)=c_h log(1/delta)+O(1) as delta->0. The pole coefficient, not a tiny absorption amplitude, controls the time window.

For either sign of an exterior equatorial near-critical null return, let r_t>r_c be its turning radius, t=0 at the turn, and T(r)>0 the elapsed time from r_t to r on either half (stationary and equatorially symmetric radial first integrals). Let t_ret=2T(r_D). The radial speed inequality gives T'(r)>=L'_R0(r), hence L_R0(r)−T(r) nonincreasing for r_t<r<=r_D. Thus the entire symmetrically timed ray fits in the gate exactly when t_ret/2<L_R0(r_D); in particular it is not necessary to compare the largest elapsed time to L_R0(r_t). The same condition is necessary for any translation of the ray in BL time, because both endpoints satisfy |t|<L_R0(r_D) and their elapsed time separation t_ret is fixed.

Near criticality, |phi_ret| and t_ret have logarithmic divergence from the nondegenerate double root. Their ratio converges to the critical angular frequency |Omega_c|=|N_phi(r_c,b_c)/N_t(r_c,b_c)|: for a fixed small neighborhood of r_c where N_t>0, the quotient of integrands converges uniformly close to |Omega_c| as the neighborhood shrinks, while integrals outside this neighborhood are bounded and total time diverges. Let n=|phi_ret|/(2pi) (not necessarily integer); then t_ret/n -> P_c=2pi/|Omega_c|. Combining with the gate gives the leading scaling n_max(delta)~ log(1/delta)/(kappa P_c) for the family of near-critical symmetric returns, in the following precise asymptotic sense: if n(delta)->infinity along any such family satisfying the receiver gate, limsup n/log(1/delta)<=1/(kappa P_c); any smaller positive coefficient can be realized by picking a near-critical return with that n and delta sufficiently small, by continuity and unboundedness of the family. For Schwarzschild P_c=6pi sqrt(3)M, kappa=1/(4M), hence kappa P_c=3pi sqrt(3)/2 (~8.162). Arbitrarily many **exact** finite windings thus cost exponentially close initial matching, approximately delta=exp(−kappa P_c n) at the maximal centered time budget. This does not yield a realistic compactness/stability claim. 
