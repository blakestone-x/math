# Heterogeneous molecular motors at exact thermodynamic stall: phase cancellation, deterministic and random disorder, and a complete logarithmic diffusivity classification
Candidate research companion, 27 December 2026. AI-assisted proof pending independent review. No experimental or device claim.

## 1. Model, source and result
The actual permanently attached motor lattice/cargo diffusion of Bhat–Gopalakrishnan, *Transport of organelles by elastically coupled motor proteins*, Eur. Phys. J. E 39 (2016), 71, https://arxiv.org/pdf/1412.5343, Eqs(1),(2),(16)–(18), allows motor-dependent stiffness and kinetic parameters. Their Eq(21), physical p5, is an all-N conjecture only for the linearized identical-motor approximation; the independently audited companion resolves that formula and proves genuine nonlinear exponential suppression at identical thermodynamic stall. Here we address the heterogeneous version of the actual source model, not the linearization.

Their 2017 follow-up *Stall force of a cargo driven by N interacting motor proteins*, EPL 117 28004, https://arxiv.org/pdf/1702.08682, physical p3 Eqs(15),(17), explicitly gives the relative Gibbs form with chemical-potential tilt and additive equilibrium stall force. Those are credited prior results, including heterogeneous/opposite motors at stall. In this paper no additional motor–motor potentials, attachment/detachment, exclusion, disparate lattice spacings, or nonequilibrium drive are included. The new content is exact heterogeneous diffusion bounds and their universal phase-distribution consequences. A standard scalar periodic diffusion has the classical Lifson–Jackson resistance formula; this jump-diffusion is not itself a scalar diffusion. The exact upper and lower comparisons below require the lattice conditional corrector bound. A conventional search for heterogeneous stall diffusivity and random chemical shifts found the 2016–17 source, other models with attachment/detachment and substrate sequence heterogeneity, and the nonidentical two-motor multiscale model (https://pmc.ncbi.nlm.nih.gov/articles/PMC8049358/), which uses different tracking dynamics. No matching all-N phase-oscillation/random-shift law surfaced; specialist priority remains provisional.

Let common step length be ℓ>0, inverse thermal energy β>0 and d0=(βγℓ²)^−1>0, where γ is cargo drag. Coordinates X∈R, M∈Z^N are dimensionless. For motor i let a_i=βκ_iℓ²>0, w_i,v_i>0, θ_i∈[0,1]. At extension Δ_i=m_i−X the jump rates are
   W_i^+(Δ)=w_i exp(−a_i θ_i(Δ+1/2)),
   W_i^−(Δ)=v_i exp(a_i(1−θ_i)(Δ−1/2)).
The cargo obeys dX=[d0 Σ_i a_i Δ_i + F/(ℓγ)]dt+√(2d0)dB.
Define
   s_i=log(w_i/v_i)/a_i,  c_i=w_i^(1−θ_i)v_i^θ_i.
At thermodynamic stall set F=−Σ_i log(w_i/v_i)/(βℓ). Then in the shifted extension E_i=m_i−X−s_i the rates become c_i exp(−a_i θ_i(E_i+1/2)) and c_i exp(a_i(1−θ_i)(E_i−1/2)), and cargo drift is b=d0 Σ_i a_i E_i. No common coordinate shift is assumed; s_i may be different. Integer parts of s_i only relabel the i-th motor, so phase s_i mod1 is the relevant heterogeneity.

The following fixed-array theorem holds for all N≥1. For uniform asymptotics over arrays suppose
   0<a_-≤a_i≤a_+<∞,   0<c_-≤c_i≤c_+<∞,
with fixed d0 and arbitrary phase offsets and θ_i. Put
   Θ_a(x)=Σ_{j∈Z} exp(−a(j−x)^2/2),
   L_N(x)=Σ_i log Θ_{a_i}(x+s_i),
   I_N=(∫_0^1 exp L_N)(∫_0^1 exp(−L_N)),
   osc L_N=max_{x∈T}L_N(x)−min_{x∈T}L_N(x).
Define D_N as the long-time dimensionless stationary quotient lift diffusivity, conditional on this parameter array. Then there are positive finite constants C1,C2,C3 depending only on the displayed uniform bounds and d0, not on N, s_i,θ_i, such that
   C1/[(1+N) I_N] ≤ D_N ≤ min(d0/I_N,C2/N),                    (1)
   |−log D_N−osc L_N| ≤ C3 log(N+1)+C3.                       (2)
Physical diffusivity is ℓ²D_N. In particular bounded oscillation gives exactly order N^-1, while an oscillation of linear order N gives an explicit exponential rate, and an oscillation of order √N gives its own stretched-exponential limit. There is no sharp polynomial prefactor asserted in the latter two cases. We prove (1),(2) before stating precise asymptotic classification.

## 2. Exact reversible quotient and variational formula
Identify (X,M) with (X+1,M+1) and use x=X mod1, n_i=m_i−floor X. The branch gluing is (1,n)=(0,n−1). The invariant law in dx times counting measure is
   π(dx,n)=Z^-1 exp(−(1/2)Σ_i a_i(n_i−x−s_i)^2)dx,
   Z=∫ exp L_N.
At fixed x labels are independent with laws ν_i,x(j)=exp(−a_i(j−x−s_i)^2/2)/Θ_ai(x+s_i); phase density ρ=exp L_N/Z. This is the normalized periodic quotient realization of the prior thermodynamic Gibbs weight. Its derivative equals b/d0 times the density on each branch; gluing cancels endpoints. Forward/reverse jump ratio exp(−a_i(E_i+1/2)) is exactly density ratio. Therefore the quotient is reversible. Average drift is zero by integration of the periodic density derivative.

For nonexplosion use V=Σ E_i². Its cargo generator contribution is −2d0(Σ E_i)(Σ a_i E_i)+2Nd0, bounded above by C_N(1+V) even when the two sums have different signs. Uphill jumps contribute at most C_N(1+√V) because rate≤c_i; downhill are nonpositive. Stopped Lyapunov estimate and local bounded rates on relative compacts imply conservativity and the lifted X also cannot escape. The symmetric diffusion-jump form on smooth compact relative-label cutoff functions is regular and conservative; Gaussian tails allow cutoffs of fixed phase functions, affine label-average minus phase and constants. Fixed-array positivity of the Poincaré gap is established below. Its generator L and energy form are
   ℰ(h,h)=∫_0^1ρ(x)[d0 E_x |h_x|²+J_x(h)]dx,
   J_x(h)=Σ_i E_x[r_i^+(n_i,x)(h(x,n+e_i)−h(x,n))²].
Forward edges only are correct since reverse conductances agree. Denote by h a quotient periodic function, h(x+1,n+1)=h(x,n), and by f=x+h its affine-periodic lift. The exact diffusion variational formula is
   D_N=inf_h ∫ρ[d0 E_x |f_x|²+J_x(f)]dx.                       (3)
Here J_x(f)=J_x(h), since x unchanged in jumps. Infimum over closed form domain agrees with test-core infimum.

For clarity, (3) is not an assumption from scale separation. With the gap, solve −Lh_*=b in the mean-zero space. Integration by parts gives ⟨b,h⟩=−d0 Eπ h_x. Thus (3)'s functional equals d0−2⟨b,h⟩+ℰ(h,h), minimized by h_*. The stationary Dynkin martingale M^h for h_* satisfies
   X_t−X_0=√(2d0)B_t+M_t^h−[h_*(Y_t)−h_*(Y_0)].
The endpoint has uniformly bounded L² norm, and martingale quadratic and cross expectations are 2tℰ(h_*,h_*) and 2d0t Eπ ∂_x h_* respectively. They hold for smooth functions by Ito/jump isometry and for generator-domain h_* by form-energy martingale approximation. Consequently E(X_t−X_0)^2/(2t) tends to (3); no convergence from arbitrary deterministic initial quotient state is needed.

## 3. A uniform conditional comparison
For completeness, here is the uniform local Poincaré argument. With m nearest integer to x+s_i, for n>m telescope h(n)−h(m) along adjacent labels. Weighted Cauchy–Schwarz yields
   |h(n)−h(m)|² ≤ (1−e^(−a_-/2))^-1 Σ_{j=m}^{n−1}
                  e^[(a_-/2)(n−j−1)] |h(j+1)−h(j)|².
After multiplying by ν(n) and interchanging nonnegative sums, ratio ν(j+1+k)/ν(j+1)≤e^(-a_- k) since j+1≥m+1. The geometric factor sums to at most (1−e^(−a_-/2))^-1. Identical estimate for n<m. The farther endpoint on every edge has the downhill rate≥c_- (including ties and θ_i=0,1). Thus Var_νi h≤C_P J_i(h) with C_P uniform. Also Var_νi j≤C_V uniformly, by geometric tails around m, regardless of integer parts of s_i. Independent product variance tensorization gives
   Var_x h≤C_P J_x(h),    Var_x(Σ_i a_i n_i)≤N a_+² C_V.
For affine f as above let U(x)=E_x f. Then U(x+1)=U(x)+1 and derivative of each conditional law gives
   U' = E_x f_x + Cov_x(f,Σ_i a_i n_i).
Constants depending on x+s_i cancel from the covariance. Hence
   |U'|² ≤ (d0^-1+C_P a_+² C_V N)[d0 E_x |f_x|²+J_x(f)].        (4)
For periodic h the same holds with U periodic. Fixed-array phase ρ positive continuous bounded above/below; combining circle Poincaré for U with variance decomposition Varπ h = Eρ Var_x h+Varρ U and (4) proves positive gap for fixed N. Form closure extends the inequality. This provides the gap used above without any uniform global mixing assumption.

Weighted Cauchy against ρ^-1 with ∫ U'=1 gives (3)'s lower bound
   D_N≥[(d0^-1+C_P a_+² C_V N)I_N]^-1.
The phase-only competitor f' = ρ^-1/I_N, periodic h=f−x, has zero jump energy and yields D_N≤d0/I_N. A distinct affine competitor is f(x,n)=N^-1Σ_i n_i on branch coordinate, so h=f−x is gluing-compatible, f_x=0 and each jump is 1/N. Conditional forward rate has uniformly bounded expectation: for E=j−x−s, |θ|≤1, exp(−aθ(E+1/2))≤exp(a_+(|E|+1/2)), whose conditional Gaussian expectation is bounded by a fixed constant thanks to a≥a_- and a uniformly bounded-below Gaussian normalizer. Hence J_x(f)≤C2/N, and the corresponding h belongs to the form domain by Gaussian compact cutoffs (h magnitude grows at most linearly in relative labels; s_i finite for fixed array). This proves (1) including N^-1 independent of phase.

## 4. Exact oscillation error
By uniform smoothness of log Θ_a for a∈[a_-,a_+] and x∈T, sup |L_N'|≤K N. Write M_N=max L_N,m_N=min L_N. Each extremizer has a phase arc of length at least c/(N+1) where its deviation is at most 1, by the Lipschitz bound (if K=0 the whole circle works). Therefore
   c² e^-2 (N+1)^−2 exp(M_N−m_N) ≤ I_N ≤ exp(M_N−m_N).
Combine with (1) to obtain (2), absorbing fixed constants. This estimate remains valid even for extreme phase cancellations, and does not assume a nondegenerate or unique maximum.

## 5. Deterministic arrays: exact empirical-phase criterion
If the empirical probability law of (a_i,s_i mod1) converges weakly to a probability μ on [a_-,a_+]×T, uniformly in x we have
   N^-1 L_N(x)→ F_μ(x)=∫ log Θ_a(x+s) μ(da,ds).
Indeed pointwise follows weak convergence, common Lipschitz bounds give uniform convergence via finite nets. By (2)
   lim_{N→∞} −N^-1 log D_N=osc F_μ.                            (5)
This is an exact classification for arbitrary convergent empirical arrays with bounded kinetic constants, including correlated stiffness and phases. The coefficient is zero exactly when F_μ constant; equivalently all nonzero Fourier coefficients of F_μ vanish. There is no blanket equivalence with uniform phases when stiffness and phase correlated.

For fixed a this criterion simplifies completely. Jacobi triple-product (with q=exp(−2π²/a)) and absolute geometric convergence give
   log Θ_a(x)=K_a+2 Σ_{k≥1} b_k(a) cos(2πk x),
   b_k(a)= (−1)^(k+1) q^k/[k(1−q^(2k))].                     (6)
Derive it by factorizing Θ/√(2π/a)=∏_{j≥1}(1−q^{2j})(1+q^{2j−1}e^{2πix})(1+q^{2j−1}e^{−2πix}), expanding log(1+z) for |z|<1 and summing j. Each b_k nonzero. For common a, zero exponent in (5) iff the limiting empirical phase law is Haar measure (since each Fourier coefficient equals b_k times that of μ_phase, and Fourier coefficients determine finite measures on T). For general stiffness, zero exponent iff ∫ b_k(a)e^{2πiks} μ(da,ds)=0 for every k≥1. In particular uniform phases independent of stiffness suffice.

Unbiased phase empirical distribution alone does not force N^-1 rate: the rate error in (2) resolves sublinear barriers. For exact equally spaced phases s_i = s0+(i−1)/N mod1 with common a, all Fourier terms in L_N except k multiples N cancel. From (6) and |b_k|≤Cq^k/k,
   ||L_N−N K_a||∞≤2N Σ_{j≥1}|b_{jN}|≤C' q^N/(1−q^N).
Thus osc→0 exponentially, I_N→1, and (1) gives D_N=Θ(N^-1). More generally any sequence with uniformly bounded osc L_N satisfies this order. Exact aligned phases reproduce osc L_N=N osc log Θ_a>0 and prior identical motor exponential; no requirement that rates c_i/θ_i identical for this logarithmic phase result. These statements are for fixed arrays, not phase-dependent time dynamics.

## 6. Independent quenched disorder: all leading and centered limits
Sample parameters (A_i,S_i) independently identically distributed from μ as above (other kinetics arbitrary under the uniform c constants; they may depend on sampled parameters). They are drawn once and held fixed during the stationary diffusion; D_N is a function of the array. By uniform LLN (finite nets and common Lipschitz), −log D_N/N→osc F_μ almost surely. More precisely let
   Z_N(x)=N^-1/2 Σ_i [log Θ_Ai(x+S_i)−F_μ(x)].
Then Z_N converges weakly in C(T) to centered continuous Gaussian process G with covariance
   K(x,y)=Cov_μ(log Θ_A(x+S), log Θ_A(y+S)).
Proof: fixed finite coordinates have ordinary multivariate iid CLT; summands and derivatives uniformly bounded. The centered independent increment terms have |ξ_i(x)−ξ_i(y)|≤C dist(x,y), whence E|Z_N(x)−Z_N(y)|^4≤C dist(x,y)^4 by expansion (only fourth and pairwise second terms survive), uniform N. Tightness by one-dimensional Kolmogorov criterion and a bounded fourth moment at one point. This establishes actual uniform process convergence, irrespective of flat/multiple extrema.

For any fixed continuous F and ε_n→0+, if g_n→g uniformly, the deterministic directional derivative of max is
   [max(F+ε_n g_n)−max F]/ε_n→max_{argmax F} g.
Lower bound evaluate at argmax F; upper choose maximizers x_n, use compactness to extract subsequences with x in argmax F (since perturbation uniformly small), drop F(x_n)−max F≤0, and use uniform convergence of g_n. Identical min derivative. Thus using weak convergence in C(T), via Skorokhod representation on separable C(T) or the directional continuous mapping theorem,
   [−log D_N−N osc F_μ]/√N ⇒
     max_{x∈argmax F_μ} G(x)−min_{x∈argmin F_μ} G(x).           (7)
The uniform O(log N) error in (2) is negligible. This encompasses nonunique extrema and degenerate limits without artificial uniqueness assumptions. At unique max/min it is a (possibly degenerate) centered normal. If F constant, the limit is osc G, not a centered normal.

A particularly sharp contrast is iid uniform phases S, independent of A in the compact stiffness interval. Then F constant, covariance stationary with explicit Fourier series
   K(x,y)=Var(K_A)+2 Σ_{k≥1} E[b_k(A)^2] cos(2πk(x−y)).
This follows from (6) and orthogonality after shift integration. The constant covariance contribution arises when A varies, because the mean over x of log Θ_A is K_A; it is independent of the nonzero harmonics and cancels from osc. One representation is
   G(x)=σ0 Z0+√2 Σ_{k≥1} (E b_k(A)^2)^1/2
                   [Z_k cos(2πk x)+Z'_k sin(2πk x)],
with independent standard real Gaussians, σ0²=Var(K_A). Uniform absolute convergence almost surely follows from geometric coefficient decay and ∑q_+^k E|Z_k| finite. All nonzero harmonics, in particular k=1, have positive variance since a_->0. Thus osc G>0 almost surely; its law is nonconstant: there is positive probability its first Fourier coefficient is arbitrarily large (giving an unbounded range), and positive probability total nonconstant series norm≤any prescribed ε (control finitely many Gaussians and independent tail of arbitrarily small expected norm). Consequently
   −log D_N/√N ⇒ osc G,                                       (8)
a finite nondegenerate strictly positive law. For every fixed exponent p>0, N^p D_N→0 in probability: choose any ε>0 such that P(osc G≤ε) arbitrarily small, eventually ε√N>p log N−log δ for any fixed δ>0, and use convergence in law. Meanwhile −log D_N/N→0 almost surely. This is a typical quenched-array statement, not a claim about annealed E D_N or an almost sure stretched-exponential coefficient along every sample sequence. Even when the limiting empirical phase distribution is the same Haar measure as the equally spaced array, the random phases have a strong residual barrier and entirely different diffusivity order.

## 7. Scope and audit priorities
This is a source-model mathematical theorem for stationary quotient initialization and permanently attached motor labels. It uses compact uniform stiffness and kinetic scale bounds, fixed common lattice spacing and drag, no motor–motor interactions beyond shared cargo, and exact thermodynamic stall. A common source LFPE approximation with positive α_i can have order 1/N, but does not see the lattice free-energy fluctuation. Finite-N exact (1), log classification (5), deterministic cancellation, random all-centered law (7) and explicit uniform-phase nondegenerate (8) require no adiabatic motor relaxation or extrapolated physical transport. Check prior 2017 equilibrium weight plus force explicitly; source-model true stall and heterogeneity; uniform conditional Poincaré; average motor affine competitor with gluing; phase oscillation log error; Fourier signs/constant covariance; iid random-array vs dynamic probabilities. No publication without independent review.
