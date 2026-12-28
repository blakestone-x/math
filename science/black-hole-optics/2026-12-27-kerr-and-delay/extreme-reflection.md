# Near-extremal Kerr throat reflection: the entire regularity hierarchy
27 December 2026. Analytic theorem candidate. No priority, observational-feasibility or formal-verification claim.

## A. Exact nonstationary comparison theorem

Use G=c=1 and normalize fixed M=1 (physical lengths below are multiplied by M, K components in orthonormal frames by M^-1). Fix a Kerr observer radius r_D>1. Let b=sqrt(1−a²)>0 (dimensionless nonextremality), r_+=1+b, matching radius R=1+b+δ, δ>0. Consider a smooth complete connected Cauchy slice with no boundary, containing the exact Kerr Boyer–Lindquist t=0 initial data h,K for r≥R; both forms match smoothly, S_R separates a compact interior from a noncompact exterior. Allow arbitrary matter, arbitrary interior symmetry, no stationarity assumption. For incompleteness use global hyperbolicity of its development and null convergence R_{ab}l^a l^b≥0; for exclusion of initial MOTS no matter assumption needed. The sign of K is immaterial, fix one convention throughout for null expansion θ+=H+tr_S K.

Write u_R=arcosh(1+δ/b)>0. Assume a uniform Gaussian normal inward collar from S_R with signed proper distance z∈[−z0,0], and uniform positive ellipticity on fixed regular angular charts (labels θ,φ transported from S_R along unit normal geodesics). For a specified integer k≥2, assume uniform bounds on h in C^{k+1} and K in C^k on this collar, measured in those charts, all b,δ in the family. The bound includes all mixed angular and z coordinate derivatives, not just curvature scalars. Normalize angular charts from the usual two-sphere; use a fixed finite atlas with compact chart subsets. Then there are constants c,C,u0>0 independent of b sufficiently small and δ, such that **if the data are initial-MOTS-free or their future development is null complete**,

    u_R ≥ c b^{1/(k−1)},     δ ≥ (c²/2) b^{1+2/(k−1)}.              (A1)

These inequalities hold on the entire family after shrinking c: if u_R≥u0 they hold trivially. A more explicit alternative for u_R≤u0 is a strictly negative outgoing null expansion on an inward embedded graph at proper depth O(u_R), unless a corresponding C^{k+1}/C^k bound is at least of order b/u_R^{k−1}. For this last assertion, the expansion comparison constants may depend on lower-order norms and ellipticity; it is a growth statement with lower orders uniformly controlled, not a norm-independent constant for arbitrary jets.

If L=∫_R^{r_D} sqrt((r²+a²)²−a²Δ)/Δ dr, Δ=(r−1)²−b², is the previously derived sufficient exterior Kerr one-way causal gate (require R≤r_D), then

    b L ≤ C_D [1+ (1/(k−1))log(1/b)] .                            (A2)

More precisely limsup_{b→0} b L/log(1/b) ≤ 2/(k−1). Uniform bounds for EVERY finite k (constants allowed to depend on k) imply the stronger consequence

    lim_{b→0} b L/log(1/b)=0.                                      (A3)

Thus a near-extremal sequence with δ/b decaying like any positive power of b and a corresponding log-enhanced gate is impossible for future-null-complete or initial-MOTS-free models with uniformly bounded local geometric derivatives of all finite orders. The regime δ~b is not excluded and may still permit L of order b^-1. No conclusion for exactly extremal b=0; its slice has no finite-distance bifurcation sphere. The result is about the geometric resource price of a guaranteed **exact** Kerr causal gate, not an upper bound on all possible actual observational indistinguishability durations.

## B. Smooth reflected reference and sign of its expansion

For b>0 use r(u)=1+b cosh u for |u| in a fixed small neighborhood of zero, and signed sqrt(Δ)=b sinh u. This is the ordinary extension of the BL spatial slice through its minimal sphere. Set Σ=r²+a² cos²θ, A=(r²+a²)²−a²Δ sin²θ, w=A sin²θ/Σ, Ω=2ar/A. The reference metric is

    h_ref=Σ du²+Σ dθ²+w dφ².

The reference extrinsic curvature, using stationary axial shift −Ω∂φ and signed lapse N_s=b sinh u sqrt(Σ/A), has only uφ and θφ components (overall sign depends on convention):

    K_uφ= ± w sqrt(A/Σ) Ω_r /2,
    K_θφ= ± w sqrt(A/Σ) (b sinh u) C_θ /2,
    C_θ=Ω_θ/Δ=4a³r sinθ cosθ/A².

Indeed ∂uΩ=b sinh u Ω_r, ∂θΩ=Δ C_θ; cancel the apparent zero of N_s. These formulas are smooth across u=0, analytic in u,b and in fixed regular angular charts for 0≤b≤b0<1/2 when a=±sqrt(1−b²), and are uniformly bounded in any finite derivative order on compact u interval. Axis regularity follows by expressing γ=Σ dΩ²+[(w/sin²θ−Σ)/sin²θ](sin²θ dφ)² with bounded smooth coefficient at poles; K_uφ du dφ terms have sin²θ factor, K_θφ has sin³θ cosθ factor. Thus no use of a singular chart at the pole. A and Σ uniformly positive; metric uniformly elliptic in the chosen charts, including at b=0 (limiting cylinder). The reflected K is not simply an even tensor; the signed lapse choice is essential, particularly K_θφ.

The outward orientation everywhere points toward increasing u. Sphere u=const has tr_S K_ref=0 and

    θ_ref(u)= (b sinh u) A_r/(2 sqrt(Σ) A).

At r≥1 for b small, r bounded near 1, A_r=4r(r²+a²)−2a²(r−1)sin²θ uniformly positive. Hence on reflected sphere u=−u_R for 0<u_R≤u0,

    θ_ref ≤ −c0 b sinh u_R ≤ −c0 b u_R.                           (B1)

At u=u_R the expansion is positive. The magnitude vanishes with b: unlike fixed subextremal cases, keeping finitely many derivatives bounded may no longer force a trapped surface at all sufficiently small matching depths.

## C. Transplant reflected sphere using Gaussian charts

For b∈[0,b0], u_R∈[0,u0] the reference h_ref family and embedded spheres u=u_R have compact smooth parameter dependence and uniformly positive normal injectivity radius in a fixed larger u-band. Explicit justification: the normal exponential map at z=0 has Jacobian with columns unit normal and sphere tangents giving uniformly positive determinant in a fixed atlas. Compactness and smooth dependence of geodesic ODE yields a uniform interval of local invertibility. If injectivity failed on arbitrarily small intervals, subsequences of colliding base-point pairs would converge to either two distinct points of the limiting embedded sphere (impossible by injectivity at z=0) or the same point (impossible by uniform local invertibility). Hence choose z0_ref>0 uniform. On such Gaussian collars all reference metric/K derivatives and inverse metric entries are bounded uniformly to every finite order, by smooth parameter dependence and compactness.

In reference normal-exponential coordinates u=u(z,ω), u(0,ω)=u_R, ∂_z u(0,ω)=1/sqrt(Σ) uniformly positive. Shrink z0_ref to ensure ∂_z u≥c1>0 throughout. For u_R sufficiently small so −u_R lies in range over z∈[−min(z0,z0_ref),0], the reflected sphere u=−u_R is the graph z=Z(ω), where −C u_R≤Z≤−c u_R. Uniform implicit-function differentiation bounds its C^m angular jets (all fixed m) uniformly; in fact O(u_R), since the zero-depth function at u_R=0 is identically zero and the solution depends smoothly on u_R. Select u0 sufficiently small for these conclusions. This graph is embedded in the actual collar with same z,ω and bounds compact interior by hypothesis, normal toward increasing z.

The normal coordinate metrics on both sides agree at z≥0 sufficiently small (starting geodesics stay in exterior initially) because the exact Cauchy exterior h,K coincides. Both are smooth through z=0. Thus all z and angular derivatives agree on z=0. For actual h−h_ref and K−K_ref, repeated Taylor integration of the k-th normal derivative from zero implies that pointwise on the graph,

    |h−h_ref|+|∂h−∂h_ref|+|K−K_ref| ≤ C_k |Z|^k ≤ C'_k u_R^k.     (C1)

Here ∂ ranges over normal and angular first coordinate derivatives; for ∂h estimate we need ∂_z^k∂h bounded, hence C^{k+1} h. Bounds for K use ∂_z^k K. Each lower Taylor jet vanishes (including mixed derivatives) by exact matching, not by approximate observable data. C1 holds at each fixed angular coordinate; we need not differentiate the composition Z inside it. The formula for outgoing null expansion of a graph is a smooth function of h,∂h,K,Z,∂Z,∂²Z, including reciprocal lengths of normals and inverse induced metric. Uniform ellipticity and graph jet bounds keep this function uniformly Lipschitz in h,∂h,K. Hence the actual outward expansion differs from B1 by at most C''_k u_R^k. If C''_k u_R^{k−1}<c0 b, then it is strictly negative everywhere on the actual reflected graph. The exterior S_R has strictly positive expansion, so inner/outer barriers give a stable MOTS in the compact annular region (Andersson–Metzger), or use the one-sided Penrose theorem for compact interior boundary and noncompact Cauchy surface under null convergence, yielding future null incompleteness. These are exactly the hypotheses checked in preceding checkpoint's skeptic-kerr-collar-obstruction.md. Neither theorem claims an event horizon without further global conditions. Contrapositive gives (A1), using cosh u−1≥u²/2. QED.

## D. Gate bound, precise coefficient, and scaling

In normalized units, changing radial variable to u gives

    b L = ∫_{u_R}^{u_D} sqrt((r(u)²+a²)²−a² b² sinh²u)/sinh u du,
    u_D=arcosh((r_D−1)/b).

The numerator q(r,b) is uniformly bounded for r≤r_D; for u_R≥u0, bL is bounded by C_D ∫_{u0}^∞ csch u du. For u_R≤u0, decompose at u0. On [u_R,u0], q(r,b)=2+O(b) uniformly (r=1+O(b), a²=1−b²); on [u0,u_D] the integral is bounded by C_D independent of b. Since ∫_{u_R}^{u0} csch u du= log(tanh(u0/2)/tanh(u_R/2))=log(1/u_R)+O(1),

    bL=(2+O(b))log(1/u_R)+O_D(1)  whenever u_R≤u0.

Together with (A1), this gives (A2) and exact limsup coefficient; letting k→∞ proves (A3) by nonnegativity. In dimensionful units b=√(1−(a/M)²), δ=(R−r_+)/M and L means L_phys/M. Surface gravity κ=b/[2 M (1+b)]. In particular κ L_phys/log(1/b)→0 under all-order uniform regularity. At fixed b>0, the same reflected-sphere argument recovers a positive lower bound on δ given collar regularity.

## E. Optional stronger stationary resource consequence, different mechanism

Use checkpoint96's stationary maximal lapse identity and exact boundary flux formula only under its assumptions (compact interior D with no inner boundary, stationary maximal slice and positive lapse N, EV 0≤S≤e). Write b dimensionless as above, M=1. With n_R=max_S N=√(Δ/(R²+a²)), Q=∫|K|², P=∫e,

    Q+8πP ≥ F_R/n_R;
    F_R=π∫_-1^1 [2(b+δ)+Δ(2R/Σ−A_R/A)] dx.

The second factor in parentheses is uniformly bounded for b,δ small, so F_R=4π(b+δ)+O(δ(2b+δ)), uniformly even as b→0. Since Δ=δ(2b+δ)≤(b+δ)², for b+δ sufficiently small

    Q+8πP ≥ c (b+δ)/sqrt(δ(2b+δ)) = c coth u_R.

Thus any uniform finite stationary bound on Q+8πP forces u_R≥c'>0 and δ≥c'' b uniformly, giving sup bL<∞ without any derivative hypotheses. More precisely, if stationary resources diverge no faster than B(b)>0, then u_R≥c/B(b), and bL≤C_D+(2+O(b))log_+ B(b) (constants dimensionalize through Q/M,P/M). This estimate is a direct variable-spin consequence of prior lapse identity, not an independent global no-go. Exactly extremal b=0 is not ruled out (flux/lapse quotient tends to finite nonzero constant). Nor does it prove stability or existence; uniform proper matter P alone does not bound Q. For a sequence where b stays positive, prior fixed-spin exponential cost is recovered. These two bounds distinguish the long extremal-throat delay scale 1/κ from the additional subextremal logarithmic hiding scale requiring severe geometric loss.

## F. Gevrey-type regularity: log-log rather than log enhancement

A quantitative strengthening if the inward Gaussian collar controls all normal jets with common constants. Suppose in addition to uniform lower-order bounds there exist A_*, B_*>0 and s>1 such that for every integer n≥1, both actual and reference initial data in fixed Gaussian charts satisfy

    |∂_z^n h|+|∂_z^n ∂h|+|∂_z^n K| ≤ A_* B_*^n (n!)^s.

This is an explicit normal-direction Gevrey bound including first angular derivatives; no claim that EV data naturally obey this prior. Reference bounds follow from real-analytic compact parameter dependence, or may simply be part of the hypothesis. Taylor's integral remainder now yields for 0<u_R≤u0, for all n,

    |h−h_ref|+|∂h−∂h_ref|+|K−K_ref| ≤ C (C' u_R)^n (n!)^{s−1}.

Choose n=floor((2 C' u_R)^(-1/(s−1))) for u_R sufficiently small. Using n!≤n^n gives ≤C 2^(−n)≤C'' exp(−c u_R^(-1/(s−1))). The graph expansion error has this same bound. Absence of strictly outer trapped surfaces forces

    c0 b u_R ≤ C'' exp(−c u_R^(-1/(s−1))).

Let y=u_R^(-1/(s−1)). Taking logs and rearranging gives c y ≤ log(C''/c0)+log(1/b)+(s−1)log y. For y sufficiently large, (s−1)log y≤c y/2. Thus y≤C[1+log(1/b)], and consequently

    u_R ≥ c'[1+log(1/b)]^{-(s−1)},
    δ ≥ c'' b [1+log(1/b)]^{-2(s−1)},
    b L ≤ (2+O(b))(s−1)log(1+log(1/b))+O(1).

Hence no polynomial enhancement in log(1/b) is available under fixed Gevrey data. The bound is stated only for smooth matching and uniform Gevrey jets in the Gaussian charts. For s=1, Taylor estimates imply the actual/reference difference vanishes identically on a fixed small inward collar, making the reflected sphere strictly outer trapped for all sufficiently small u_R>0, regardless of b>0. This is not a theorem that realistic matter distributions are analytic; compactly supported analytic phase distributions on a connected smooth mass shell would in fact be identically zero. The Gevrey s>1 case accommodates smooth flat vacuum interfaces, subject to the explicit uniform prior.

## G. Prior art, status, and falsification notes

- Standard Kerr coordinates, extremal infinite throat and near-horizon scaling: see H. Yan, M. Guo, B. Chen, *Observability of zero-angular-momentum sources near Kerr black holes*, EPJC 81 (2021) 847, DOI 10.1140/epjc/s10052-021-09649-w (near-extremal geometry appendix); and standard Kerr literature. The normal reflected slice is a known geometric object, not new in this note.
- R. Meinel, *On the black hole limit of rotating fluid bodies in equilibrium*, CQG 23 (2006) 1359, DOI 10.1088/0264-9381/23/4/016 and *Quasi-stationary routes to the Kerr black hole*, https://arxiv.org/abs/gr-qc/0612011: stationary rigid perfect fluid black-hole limit is extremal; distinct hypotheses from the present arbitrary nonstationary collar theorem. Lemos–Zaslavskii, *Angular momentum and mass formulas for rotating stationary quasiblack holes*, DOI 10.1103/PhysRevD.79.044020: relates stationarity and extremality similarly, not the derivative hierarchy asserted here. No exhaustive priority assessment.
- Andersson–Metzger, *The area of horizons and the trapped region*, CMP 290 (2009) 941–972, inner outer-trapped / outer untrapped barrier theorem; Galloway, *Topology and general relativity* (2017), Theorem 3.2, strict outer-trapped compact-region incompleteness variant. Preceding checkpoint gives detailed proof and references. The present argument uses only the future outgoing expansion, does not claim future two-sided trappedness.
- Important attempted falsification: at b=0, r(u)=1 for every finite u, θ_ref≡0 and reflected-sphere sign disappears. Therefore no exact extremal noncollapse claim and no uniform-in-spin fixed-spin exponential derivative lower bound; that shortcut is false. Reflection comparison also does not imply a pointwise spacetime curvature divergence, nor follow from proper mass control. The geometric collar and chart regularity priors are substantive.
- If one controls only finite derivatives, the power threshold is not claimed optimal. If exact exterior matching is weakened to approximate optical/wave data, the jet equality fails unless an independent inverse/stability theorem supplies sufficient bounds. A finite-duration causal gate is only a sufficient domain-of-dependence matching time, not a universal detector resolution limit. No stable rotating Vlasov interior, collapse classification or event-horizon existence established.
- The companion script checks the algebraic signed-lapse cancellation, reflection signs, moving-spin gate coefficients, and the exact stationary flux asymptotic numerically. It is not a formal verification of geometric comparison, the regularity of a genuine development, or a field solution.
