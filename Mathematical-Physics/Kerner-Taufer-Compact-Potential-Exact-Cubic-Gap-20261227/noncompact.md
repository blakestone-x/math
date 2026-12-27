# Cubic gap and every fixed low doublet for noncompact nonnegative potentials with finite second moment

Candidate companion, 27 December 2026, to the exact compact-support proof \`Kerner-Taufer-LargeInterval-Schrodinger-Remark10-AllCompactPotentials-Exact-CubicGap-ZeroEnergyTransfer-Resonance-Classification-Review-20261227.md\` 14978B. No public edits, independent review pending.

Source Kerner–Täufer, Archiv Math 123 (2024), 641–652, DOI10.1007/s00013-024-02060-3, direct published PDF https://d-nb.info/1355196604/34. Theorem5 physical p5 proves o(L^-2) for bounded nonnegative nonzero decaying potential faster than |x|^-2 with a power margin. Their Remark10 physical p10 expressly conjectures cubic L^-3 for compact support. The introductory p2 more broadly suggests cubic decay for short-range classes. This companion proves the exact cubic coefficient for the larger noncompact class with finite spatial second moment, but does not claim all power margins above exponent2. Classical low-energy scattering transfer and resonance machinery, notably Loran–Mostafazadeh arXiv:2102.06084, DOI10.1063/5.0050990, and discrete path-graph cubic prior Hofmann–Kerner–Pechmann arXiv:2508.16353v2 credited in parent. Direct source-specific prior queries for noncompact finite-second-moment cubic gap found no exact theorem; priority provisional.

## Theorem

Let v:R→[0,∞) bounded measurable, not zero a.e., and suppose
∫_R (1+|x|)^2 v(x) dx < ∞.                  (1)

For the Dirichlet operator -u''+v u on (-L/2,L/2), denote increasing ε_j(L), j≥0. The finite second moment includes e.g. all bounded nonnegative potentials with |v(x)|≤C(1+|x|)^(-p), p>3, no symmetry. Define free Cauchy propagation at E=k² by
P_k(x)=[[cos(kx), sin(kx)/k],[-k sin(kx),cos(kx)]],
with P_0(x)=[[1,x],[0,1]]. For R>0 let M_R(k) be actual potential Cauchy propagation from -R to R at E=k². Then
U∞ = lim_{R→∞} P_0(-R) M_R(0) P_0(-R)
    = [[a,b],[c,d]]
exists, det U∞=1 and c>0. Define
t_± = [-(a+d) ± sqrt((a-d)^2+4)]/(2c).
Then for each fixed m≥1,
ε_{2m-2}(L) = 4m²π²/L² + 16m²π² t_- / L³ + o_m(L^-3),
ε_{2m-1}(L) = 4m²π²/L² + 16m²π² t_+ / L³ + o_m(L^-3).
In particular,
L³[ε_1(L)-ε_0(L)] → 16π² sqrt((a-d)^2+4)/c, strictly positive.

No claim for sign-changing noncompact potentials, divergence of (1), different interval centering, varying potential, or unbounded local singularity.

## 1. Interaction transfer at shrinking energy

For actual solution vector Y=(u,u')^T, put Z(x)=P_k(-x)Y(x). Since P'_k(x)=[[0,1],[-k²,0]]P_k(x), the Cauchy system gives
Z'(x)=B_k(x)Z(x),  B_k(x)=P_k(-x)[[0,0],[v(x),0]]P_k(x).
Let U_R(k) be fundamental propagation for this transformed equation from -R to R. This is exactly P_k(-R) M_R(k)P_k(-R), because Y=P_k(x)Z and initial x=-R. All matrices have determinant one by Wronskian or trace zero. Throughout let any fixed matrix norm compatible with Euclidean operator norm be used.

For real |k|≤1, ||P_k(±x)||≤C(1+|x|), since |sin(kx)/k|≤|x| and all other entries bounded. Thus
||B_k(x)||≤C (1+|x|)^2 v(x),
which is integrable by (1). For k=0, finite interval fundamental matrices are uniformly bounded by exp(∫||B_0||), and their propagators over the two tails tend to identity uniformly as the inner radius grows, by the Volterra integral equation and Gronwall. The composition formula shows U_R(0) is Cauchy and has limit U∞ of determinant one.

To obtain the finite-volume spectral asymptotics a uniform small-energy statement is essential. Put R=L/2 and k=θ/R. For each fixed A>0,
U_R(θ/R)→U∞ in C¹([0,A]) as R→∞,          (2)
the right side constant in θ. Indeed k→0 uniformly and for each fixed x, P_{θ/R}(±x)→P_0(±x) uniformly θ∈[0,A]. Dominated convergence yields
∫_{-R}^R sup_{θ≤A} ||B_{θ/R}(x)-B_0(x)|| dx→0.
Stability of fundamental matrices via subtracting their integral equations, or variation of constants, gives sup_θ ||U_R(θ/R)-U_R(0)||→0 with Gronwall constants independent R. Combining with U_R(0)→U∞ proves uniform convergence.

For the derivative, use sin(kx)/k=x sinc(kx), with smooth sinc at zero. On |x|≤R and θ∈[0,A], ||∂_θ P_{θ/R}(±x)||≤C_A(1+|x|) since |x/R|≤1; each derivative tends uniformly to zero on every fixed x as R→∞. The other entries are cos(θ x/R), −(θ/R)sin(θ x/R), whose differentiated bounds are immediate. Hence ||∂_θ B_{θ/R}(x)||≤C_A(1+|x|)^2v(x), integrable, and ∫_{-R}^R sup_θ ||∂_θ B_{θ/R}||→0 by dominated convergence. Differentiate the Volterra equation on each finite interval (coefficients smooth in θ with integrable uniform derivatives). The variation-of-constants formula for the derivative bounds ||∂_θ U_R|| by exp(C∫(1+|x|)^2v) times that vanishing integral. This gives (2). No differentiability of v required.

The lower-left entry at zero is unchanged by either outer free shear P_0(-R), and equals the derivative at R of the solution initialized (1,0) at -R. Nonnegativity of v and the zero-energy Volterra equation give u≥1 on [-R,R], therefore c_R(0) ≥∫_{-R}^R v. Passing to limit proves c≥∫v>0. Unlike the raw transfer for a fixed compact support interval, a,b,d of U∞ need not all be positive and t_± need not be both negative. We do not require either property.

## 2. Exact box quantization and low-energy root count

The finite interval starts at -R and ends at R. At -R a Dirichlet solution has data proportional to (0,1); in transformed coordinates it becomes Z(-R)=P_k(R)(0,1)=(s,C), where s=sinθ/k and C=cosθ. At the right endpoint Dirichlet data proportional to (0,-1) give Z(R)=P_k(-R)(0,-1)=(s,-C). Thus the equation for positive eigenvalues is exactly
c_R(θ)s²+[a_R(θ)+d_R(θ)]s C+b_R(θ) C²=0,          (3)
where [[a_R,b_R],[c_R,d_R]]=U_R(θ/R). This uses the actual potential up to the endpoints, not a free-tail approximation. Because v≥0, all Dirichlet eigenvalues are positive by Poincaré.

On every fixed θ∈[0,A], (2) ensures c_R(θ) bounded below by c/2 for all sufficiently large R. Therefore cosθ=0 is not an eigenvalue, since s≠0 there. At all other θ>0, divide (3) by C² to get
t(θ)=R tanθ/θ = t_{R,±}(θ),
where
t_{R,±}(θ)=[-(a_R(θ)+d_R(θ)) ± sqrt((a_R(θ)-d_R(θ))²+4)]/(2c_R(θ)).
Determinant one was used in the discriminant. Both roots distinct for every θ and converge uniformly with first derivatives to constants t_± (derivative zero), by (2); hence they are uniformly bounded, with derivatives uniformly o(1).

Fix m≥1 and A beyond mπ but less than (m+1/2)π. Select disjoint neighborhoods [jπ−δ,jπ+δ], j=1,...,m, with δ∈(0,π/4) sufficiently small that A>mπ+δ. Outside these neighborhoods on (0,A], wherever cosθ≠0, |tanθ/θ| is bounded below by a positive constant. To see this, near zero the ratio extends continuously with value1; near cosine poles its magnitude tends to infinity; the remaining compact set avoids all sine zeros. Thus t(θ) grows in magnitude proportionally to R and cannot match bounded t_{R,±}. Within each chosen neighborhood derivative of tanθ/θ is strictly positive and bounded below by constant depending on A,δ: numerator θ sec²θ−tanθ positive there (shrink δ if needed; at the center equals jπ). Consequently derivative of t−t_{R,±} positive for large R. At neighborhood endpoints t(θ) tends to ±∞ with the appropriate signs. Each branch has exactly one root by IVT and monotonicity. The minus branch root comes first because t_{R,-}<t_{R,+} pointwise and both comparison functions strictly increasing. This still works if a branch equals zero at θ=jπ; unlike the compact raw transfer proof, no division by sine is used. The two roots cannot coincide. Thus for all large R the roots below A are exactly first 2m Dirichlet eigenvalues.

At each root θ is near jπ, and
θ=jπ+arctan(k t_{R,±}(θ)) = jπ + k(t_±+o(1))+O(k³).
As k=θ/R=O_j(R^-1), rearrangement gives k(R−t_±)=jπ+o(R^-1), hence
k=jπ/(R−t_±)+o(R^-2).
Squaring and recalling R=L/2,
k²=4j²π²/L²+16j²π² t_±/L³+o(L^-3).
All conclusions follow.

## 3. Compatibility with the compact theorem and scope

When v is supported in [-R0,R0], outside potential the interaction matrix B vanishes, so U∞ exactly P_0(-R0)M_{R0}(0)P_0(-R0). Its c and a−d agree with the raw transfer, while trace decreases by 2R0 c. Therefore its t_± are raw roots shifted by +R0, reproducing the parent expansions and exact gap coefficient. The noncompact proof genuinely uses finite second weighted mass to control transformed ODE and angular derivative uniformly. It does not prove sharp cubic for every faster-than-inverse-square potential covered by the weaker source theorem. The additional theorem is exact asymptotics under (1), not novelty of low-energy scattering or the first compact conjecture itself.