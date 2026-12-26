# Finite HCME Green–Kubo relation and exact correction for omitted momentum-exchange current

**Review status:** Independently internally mathematically audited; original frozen source SHA256 `963cfb2d0980238d9b39384abeebebdf03dbb14582056dd58dbf443575a82eed`. No external peer review or settled priority.
Internally audited mathematical proof, 26 December 2026. Primary source A. Kundu, C. Bernardin, K. Saito, A. Kundu, A. Dhar, *Fractional equation description of an open anomalous heat conduction set-up*, J. Stat. Mech. (2019) 013205, DOI10.1088/1742-5468/aaf630, arXiv:1808.10870, Eq(2) fixed boundary harmonic model and §4.2 printed p17 Fig6. The authors ask whether equilibrium fluctuation-response identity holds in finite HCME chains, report discrepancy of order 1/N attributed to stochastic current and interpret as failure at small N. We show exact identity for complete integrated physical heat and derive closed correction if stochastic exchange heat is omitted. We explicitly define natural bond-average normalization; the source describes a continuum space integral Q and numerical finite-chain plot without enough detail about normalization/implementation to identify its exact estimator at every finite N. We do not allege an accepted erratum or that their numerical data are wrong. Their separate §4.4 NESS covariance Eq57 is not solved. Prior: Kundu–Dhar–Narayan *The Green–Kubo formula for heat conduction in open systems*, J. Stat. Mech. (2009)L03001, DOI10.1088/1742-5468/2009/03/L03001, arXiv0809.4543, establishes general finite open-system response for Hamiltonian transport, and Dhar–Narayan–Kundu–Saito arXiv1008.4687 DOI10.1103/PhysRevE.83.011101 finite-frequency response. General fluctuation-response and martingale Poisson techniques are prior. Candidate distinction is exact all-parameter finite exchange-current correction, including its sign reversal. Direct source ID repository search finds existing §4.3 Green–Kubo zeta identity proof, explicitly leaving §4.2 finite microscopic issue and §4.4 unproved. Conventional primary searches found no exact finite exchange correction formula below, but comprehensive priority unresolved. No experimental validation or external review.

## 1. Model, measurements and theorem
Take N≥2 equal masses 1, fixed q_0=q_{N+1}=0, harmonic spring frequency ω>0, symmetric endpoint Langevin friction λ>0, independent momentum swaps between each nearest-neighbor bond at rate γ>0, exactly source Eq(2). Units k_B=1. Hamiltonian H(q,p)=1/2 Σ p_i²+ω²/2 Σ_{i=0}^N(q_{i+1}−q_i)². Temperatures T_L=T+δ/2,T_R=T−δ/2, T>0 and |δ|<2T. Stationary physical heat current across any bond is J(δ)=G δ exactly linear, G determined by second moment linear equations; see below.

Set n=N−1. Define integrated Hamiltonian-only bond-average current
 Q_A(t)=∫_0^t a(X_s) ds, a=−ω²/(2n) Σ_{i=1}^n(q_{i+1}−q_i)(p_i+p_{i+1}).
At a swap on bond i the heat transferred from left to right is c_i=(p_i²−p_{i+1}²)/(2n), where p denotes pre-swap state, so Q_S(t)=Σ_{swap times ≤t}c_i is the integrated stochastic exchange contribution to bond average, with predictable drift
 g=γ Σ c_i=γ(p_1²−p_N²)/(2n).
The complete physical bond-average integrated heat is Q=Q_A+Q_S. At equilibrium δ=0 write V_Y=lim_{t→∞} Var(Y(t))/t, and C_{Y,Z}=lim Cov(Y,Z)/t, for these currents. All limits exist. Then exact finite relations are
 V_Q/(2T²)=G,
 G−V_A/(2T²)=γ/(2n)(1−4G/λ)+γ²/(2λ n²)(1−2G/λ).
In particular when G=O(N^−1/2) as in the source large-size regime, the omitted-current discrepancy is γ/(2n)+O(N^−3/2) with λ,γ fixed. More generally G→0 suffices for leading γ/(2n) asymptotic. The finite discrepancy can be negative, e.g N=2, λ=γ=1, ω=2 gives G=7/20 and G−V_A/(2T²)=−1/20. Thus its sign is not universal. If a simulation defines integrated total sum over n bonds instead of average, its asymptotic fluctuation is n² V_Q by exact multiplication; normalization matters.

## 2. Quadratic dynamics, Gibbs equilibrium and Poisson equations
Let X=(q,p). Generator L at δ=0 acts as Hamiltonian vector field A plus Ornstein–Uhlenbeck endpoint operators λ(T∂_{p_b}²−p_b∂_{p_b}) and swap operator γΣ_i(f(S_i X)−f(X)), where S_i swaps p_i,p_{i+1}. Invariant equilibrium is Gibbs μ proportional exp(−H/T), a nondegenerate Gaussian since fixed-end stiffness positive definite; momenta iid N(0,T), independent of q. Hamiltonian part skew-adjoint, bath and swap parts selfadjoint with Dirichlet form
 −Re⟨f,Lf⟩=λT Σ_{b=1,N}||∂_{p_b} f||²+γ/2 Σ_i||f∘S_i−f||²
for complex polynomials, inner product Gibbs. Work on finite-dimensional centered quadratic-polynomial space (constants subtracted); L preserves this space. Every eigenvalue has real part ≤0. If real part 0, identity implies f independent of p1,pN and invariant under all swaps. Adjacent transpositions generate full permutations, so f independent of all momenta. Then Lf=p·∇_q f must equal eigenvalue times f; comparing p coefficients forces f constant, hence zero in centered space. Thus all eigenvalues strictly left-half-plane. In particular for every centered quadratic h there is unique centered quadratic f_h solving −L f_h=h. This is exact finite-dimensional inversion, not a formal infinite-time series. Same proof covers centered linear functions but only homogeneous second moments needed below.

For completeness stationary second moments for nonequilibrium δ exist and are affine in temperatures. The homogeneous linear state dynamics (with baths noise removed, retaining damping and swaps) has exponentially decaying expected squared norm: its second-moment generator is the homogeneous degree-two part of L, conjugate to L on centered quadratic polynomials through subtraction of Gibbs means. Thus its matrix propagators satisfy E||U(t,0)x||²≤C e^−ct ||x||². With independent Poisson swaps and deterministic drift, construct stationary state as convolution over two-sided Brownian endpoint noises through homogeneous propagator U(t,s); conditional on swaps the propagator is independent of Brownian noises. Exponential bound gives L² convergence, stationary law and convergence of second moments from any finite initial second moments. The covariance is linear in T_L,T_R by the conditional quadratic Gaussian integral (or solve stable linear covariance equations). Therefore steady heat current, a quadratic expectation or boundary drift, is exactly linear in δ and vanishes at δ=0, J=Gδ. The equilibrium fourth moments of all quadratics used below are finite by Gibbs; nonequilibrium fourth moments are not required by this proof.

Differentiate stationary moment equation at δ=0. L_δ=L+δ D with D=λ/2(∂_{p1}²−∂_{pN}²). Gibbs integration by parts gives
 ⟨D f⟩=λ/(2T²)⟨(p_1²−p_N²) f⟩.
Define b=λ(p_N²−p_1²)/2, the centered equilibrium boundary heat-difference drift. Then for any centered quadratic h, differentiate 0=⟨L_δ f_h⟩_δ=−⟨h⟩_δ+δ⟨D f_h⟩_δ, obtaining
 (d/dδ)⟨h⟩_δ|_0 = −⟨b,f_h⟩/T².
All differentiation here is finite quadratic moment differentiation (indeed exact affine dependence).

## 3. Exact physical heat continuity and finite Green–Kubo
Let Q_L,Q_R denote heats injected into the system by the corresponding reservoirs. Ito bath energy increment is
 dQ_L=λ(T_L−p_1²)dt+√(2λ T_L) p_1 dW_L,
 dQ_R=λ(T_R−p_N²)dt+√(2λ T_R) p_N dW_R.
For Q_B=(Q_L−Q_R)/2, drift at δ is λδ/2+b. Stationary total energy conservation gives expectation Q_B rate J, since mean left injection equals minus mean right injection. Thus G=λ/2−⟨b,f_b⟩/T² by §2.

Complete bond heat satisfies exact local energy conservation including swap jump c. Define H_i the sum of local energies at first i sites, split internal spring energies half to each neighboring site and assign boundary wall spring fully to endpoint site. Hamiltonian derivative telescopes with current −ω²(q_{i+1}−q_i)(p_i+p_{i+1})/2 at cut; swap across cut changes H_i by (p_{i+1}²−p_i²)/2. Bath only left acts on H_i. Thus unnormalized total heat through cut i is Q_L−(H_i(X_t)−H_i(X_0)). Averaging gives Q=Q_L−Δ(n^−1Σ_i H_i), while Q_B=Q_L−ΔH/2. Consequently Q−Q_B is a difference of a fixed quadratic state function at times t and 0. Its equilibrium L² norm is uniformly bounded. It is negligible after division by √t in L²; all asymptotic covariance rates of Q equal those of Q_B once order-t variances established.

At equilibrium write M_B for the Brownian martingale term in Q_B; its expected bracket per time is λT². For every quadratic f, let M_f=f(X_t)−f(X_0)−∫ Lf dt. Martingale-corrected additive drift ∫hdt=M_{f_h}−Δ f_h. The equilibrium bracket average of M_f,M_k is
 ⟨L(fk)−fLk−kLf⟩ = −⟨f,Lk⟩−⟨k,Lf⟩
for real f,k, by stationarity. With f=k=f_b this is 2⟨b,f_b⟩. And M_B cross bracket with M_f per time equals
 λT⟨p_1∂_{p1}f−p_N∂_{pN}f⟩=λ⟨(p_1²−p_N²)f⟩=−2⟨b,f⟩,
where the Gaussian identity E[p∂p f]=E[(p²/T−1)f] used. Therefore Q_B=M_B+M_{f_b}−Δ f_b and
 V_B=λT²+2⟨b,f_b⟩−4⟨b,f_b⟩=λT²−2⟨b,f_b⟩=2T²G.
All expectations of martingale brackets linear in time by stationarity, martingales mean zero and square-integrable (quadratic coefficients and bounded rates, Gibbs fourth moments). Endpoint differences have uniformly bounded L² norm, negligible in their t-normalized variance and covariances by Cauchy–Schwarz. Hence V_Q=V_B proves finite GK for complete heat, including all stochastic transfers.

## 4. Exact exchange correction
Let M_S=Q_S−∫gdt be compensated swap martingale. Equilibrium average bracket per time uses iid momenta; E[(p_i²−p_{i+1}²)^2]=4T², so bracket rate γ n ×T²/n²=γT²/n=:c. For any quadratic f, martingale bracket with M_f has average γΣ ⟨c_i(f∘S_i−f)⟩. Since μ invariant under S_i and c_i∘S_i=−c_i, this equals −2γΣ ⟨c_i f⟩=−2⟨g,f⟩. M_B and M_S have zero bracket because Brownian vs compensated jump. Consequently for f_g solving −L f_g=g,
 Q_S=M_S+M_{f_g}−Δ f_g,
 V_S=c−2⟨g,f_g⟩.
And
 C_{S,B}=−2⟨g,f_b⟩−2⟨b,f_g⟩+⟨f_g,b⟩+⟨f_b,g⟩=−⟨g,f_b⟩−⟨b,f_g⟩.
Here the terms are respectively the cross noise/state brackets and state/state bracket; no omission of compensator fluctuation. As b=−λn g/γ, f_b=−λn f_g/γ, so terms equal and
 C_{S,Q}=C_{S,B}=−2⟨b,f_g⟩=2T² G_S,
where G_S=(d/dδ)⟨g⟩_δ=−⟨b,f_g⟩/T² by §2. In particular ⟨g,f_g⟩=γ T² G_S/(λ n).

Compute G_S exactly from endpoint energy flux. Stationary injection relations J=λ(T_L−⟨p_1²⟩)=λ(⟨p_N²⟩−T_R), so ⟨p_1²−p_N²⟩=δ−2J/λ. Therefore
 G_S=γ/(2n)(1−2G/λ).
Since Q_A=Q−Q_S,
 V_Q−V_A=2 C_{S,Q}−V_S
 =4T²G_S−γT²/n+2γ T²G_S/(λn).
Divide by 2T² and substitute G_S, obtaining precisely
 G−V_A/(2T²)=γ/(2n)(1−4G/λ)+γ²/(2λ n²)(1−2G/λ).
This expression is exact for every finite N, r independent temperature, no large-system approximation. It also identifies complete covariance contribution of exchange rather than merely adding its shot-noise variance.

## 5. Explicit negative finite discrepancy
For N=2, λ,γ,ω>0, solve reflection-antisymmetric moment perturbations for δ. Let U=⟨qq^T⟩, Z=⟨qp^T⟩, V=⟨pp^T⟩. The nonequilibrium changes from equilibrium are U−U_eq=diag(u,−u), V−T I=diag(v,−v), Z=[[0,z],[-z,0]], by exact affine dependence and reflection symmetry (U,V symmetric, Z anti-symmetric by stationarity of U). The perturbation equations from dZ/dt and dV/dt reduce to
 ω² u=(λ+γ)z, v=2ω²u−γ z=(2λ+γ)z,
 2ω² z+2(λ+γ)v=λδ.
For derivation note Hamiltonian stiffness K=ω²[[2,−1],[-1,2]], and swap matrix P=[[0,1],[1,0]] on momenta. In dZ/dt, swap contribution γ(ZP−Z); in dV/dt, γ(PVP−V). Thus
 G = λ[ω²+γ(2λ+γ)]/[2(ω²+(λ+γ)(2λ+γ))].
With λ=γ=1 and ω=2, this is G=7/20. Exact formula §4 gives Δ= (1/2)(1−7/5)+(1/2)(1−7/10)=−1/20. Therefore Hamiltonian-only fluctuation conductance is 2/5 > physical conductance 7/20, despite omission of a positive mean exchange path under positive temperature gradient. No contradiction: the two fluctuating parts are correlated and a naive independent-variance addition is incorrect. This finite example does not assert the sign of the source plot under its particular reported parameters.

## 6. Scope and practical meaning
No failure of full finite fluctuation-response identity in this actual HCME model with physical integrated heat and bond-average normalization. There can be a finite difference when excluding stochastic transfers; the exact correction has both leading noise and correlation terms, and its sign is not universal. The source's observed O(1/N) difference is consistent with this omission and with assumed decaying conductance; the paper's precise numerical code/normalization is not available and is not claimed reconstructed. This is not a new general Green–Kubo theorem, but an explicit finite microscopic correction to a later paper's proposed failure and a rigorous simple counterexample to treating stochastic omission as universal positive adjustment. No proof of NESS spatial covariance Eq57, no new asymptotic conductivity proof, no arbitrary nonlinear dynamics or unequal-mass swap claim, and no actual thermal device claims.
