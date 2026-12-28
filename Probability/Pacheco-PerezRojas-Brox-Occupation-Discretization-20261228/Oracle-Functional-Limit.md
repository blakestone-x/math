# Exact optimal occupation-time fluctuation law in every continuous potential: oracle bridges, several thresholds and all time horizons jointly

Two independent internal mathematical audits passed; external review and priority remain provisional. Companion to exact rate proof 20876B [Sharp-Occupation-Rate.md](Sharp-Occupation-Rate.md). This is for the oracle conditional-mean estimator knowing the fixed diffusion law, NOT necessarily the raw Riemann estimator of source. No claim of a feasible estimator when environment unknown, nor of raw Riemann CLT.

## Source and exact prior

Pacheco–Pérez-Rojas, Environment Reconstruction for a Class of Diffusions (Jan2026), DOI10.1007/s11009-025-10231-0, publisher https://link.springer.com/article/10.1007/s11009-025-10231-0, Eqs1–6 continuous potential scale-speed diffusion and §5 Open Problem2 about nondifferentiable occupation Riemann error rate. Our parent answers their rate theorem, and this companion establishes the sharper law for optimal conditional projection.

Mandatory prior, directly checked: Jevgenijs Ivanovs and Mark Podolskij, Optimal estimation of the supremum and occupation times of a self-similar Lévy process, EJS16(2022)892–934, arXiv2001.02517 https://arxiv.org/pdf/2001.02517 Theorem3 p11 Eq(17), gives **functional stable convergence of the oracle halfline occupation estimator for linear Brownian motion**, including exact variance
 v_o²=(13√2−15 log(1+√2))/(45√π)≈0.065.
This is precisely our limiting constant, not a new Brownian calculation or new Brownian CLT. Their Eq15 / Thm3 assumptions linear Brownian with constant drift and volatility; Remark2 discusses local-time estimator for smooth diffusion SDE (not our arbitrary continuous potential and true oracle occupation law). Altmeyer–Le Guével arXiv2108.11632 Thm5 gives exact optimal L² risk across symmetric stable family, credits Ivanovs–Podolskij Brownian case Remark8. Follow-up arXiv2210.07672 gives functional stable oracle laws for symmetric pure jump α-stable. Altmeyer–Chorowski stationary spectral estimator approach and smooth occupation literature credited in parent. Classical local Gaussian/conditional bridge and independent increment array CLT prior. Our distinction: all continuous potential speed/scale diffusions (need not be semimartingales in physical coordinate), quenched deterministic start, several thresholds jointly, exact all-observation oracle risk and process law. Direct source and earlier WRS/Diderot/Luminary exact Brox priority checks parent negative; conventional broader oracle occupation searches found the above prior, no exact arbitrary rough potential result, provisional.

## 1. Statement

Fix V:R→R continuous with conservative regular diffusion X of generator L=(1/2)e^V(d/dx)(e^(−V)d/dx), starting at x0, source's speed 2e^(−V)dx scale derivative e^V. Work quenched. Define chronological local occupation density ℓ_t(z) by
 ∫_0^t f(X_s)ds=∫ f(z)ℓ_t(z)dz.
It is a.s. jointly continuous in (t,z); normalization is Lebesgue density, not source speed-local-time (which is ℓ_t(z)/(2e^(−V(z)))). Indeed X=s^-1(B_{A_t}) with s'=e^V, dt=e^(−2V(X_t))du, so
 ℓ_t(z)=e^(−V(z)) L^B_{A_t}(s(z)),
where standard Brownian occupation local time L^B uses ds and spatial Lebesgue. B may start s(x0), and A_t inverse clock. Joint continuity follows Brownian local time and continuous clock, scale and potential. No semimartingale local time of rough X used.

Fix T>0 and distinct thresholds a_1,...,a_k, real finite. For t∈[0,T] let O_t^j=∫_0^t 1_{X_s≥a_j}ds. Observe whole grid G_Δ=σ(X_{iΔ}:0≤i≤floor(T/Δ)). Oracle estimator Ō^j_Δ(t)=E[O_t^j|G_Δ] (a.s. choose continuous versions by 1-Lipschitz bound and countable rational extension). Then jointly in C([0,T],R^k), relative to σ(X_s:0≤s≤T) stably,
 Δ^{−3/4}(Ō_Δ^j(t)−O_t^j)_{j≤k,t≤T}
  ⇒ [√C W_j(ℓ_t(a_j))]_{j≤k,t≤T},                       (1)
where W_j independent standard Brownian motions independent of original path, and
 C=(13√2−15 log(1+√2))/(45√π).
Signs of centered residual symmetry irrelevant. This is full vector functional stable limit, not only finite-dimensional. For finite interval occupation [a,b], apply difference O^a−O^b (endpoint equality times zero), variance at t is C[ℓ_t(a)+ℓ_t(b)]. Different interval estimators sharing endpoints have signed covariance from this same vector law. At fixed t exact optimal risk:
 lim Δ^{−3/2} E|O_t^j−Ō_Δ^j(t)|² = C Eℓ_t(a_j), and for linear combination ∑c_j O_t^j, right side C∑c_j² Eℓ_t(a_j), finite. This is exact minimization among all G_Δ-measurable estimators by L² conditional projection (known property); no estimator can have smaller RMSE constant. Brownian prior constant and law explicitly acknowledged. Fixed T and finitely many fixed thresholds; no uniform in level, unknown-V feasible statistic, annealed uniform moments, shrinking windows, or raw Riemann limit claim.

## 2. Local near-boundary conditional variance universality

Use halfline level a and one full mesh interval of duration Δ with starting point x. Set U=Δ^-1 ∫_0^Δ 1_{X_s≥a} ds, Y=X_Δ, define
 v_{Δ,a}(x)=E_x Var_x(U|Y), 0≤v≤1.
For a standard Brownian motion W starting0 define
 g(z)=E Var(∫_0^1 1_{z+W_s≥0}ds | W_1), z∈R.
It is nonnegative bounded, even by sign complement, and g(z)≤P(sup_{s≤1}|W_s|≥|z|)≤C_0e^{−c_0 z²}. We prove
 sup_{|z|≤M}|v_{Δ,a}(a+√Δ z)−g(z)|→0 for each fixed M.            (2)
Do not infer from joint weak convergence alone (conditional distributions may fail under weak convergence); use moment measures and killed kernel convergence.

For fixed J=(-A,A) with A>M+2, kill the rescaled process on leaving J, corresponding to X killed on a+√Δ J. The fixed rescaled interval has weight w_Δ(z)=e^(−V(a+√Δ z))→w_0=e^(−V(a)) uniformly, form (1/2)∫w_Δ|f'|² on H¹_0(J). Parent §5 proves uniform Dirichlet kernel convergence for any rescaled times in a fixed compact positive interval, by eigenvalue minmax to standard Brownian, H¹ compact eigenfunction convergence, Weyl k² comparison and uniform domination of kernel series. After multiplying by w_Δ(y), the Lebesgue density kernels q^J_Δ(r,z,y) converge uniformly to Brownian killed Lebesgue kernels for r bounded away from zero.

For fixed starting z, define subprobability endpoint measure m_0(dy)=P_z(Y_scaled∈dy, survival in J), first moment m_1(dy)=E_z[U;Y_scaled∈dy,survival], second moment m_2 analog. All satisfy 0≤m_2≤m_1≤m_0. For killed law, m_0 density q^J_Δ(1,z,y). The first moment density is
 ∫_0^1∫_J q^J_Δ(r,z,u)1_{u≥0}q^J_Δ(1−r,u,y)du dr,
and second moment density uses twice the time simplex 0<r<s<1 and three killed kernels (both indicators). Truncate times r near0,1 or simplex gaps near0 by δ. Removed mass in total variation ≤Cδ uniformly starts, because integrating over endpoint and step positions gives killed mass≤1 at every time configuration. On retained time compact, uniform kernel convergence implies uniform convergence of first/second densities on J̄ and hence total variation. Let δ↓0. Thus all three finite measures converge TV to Brownian killed measures, uniformly |z|≤M, no need occupation density pointwise conditional version.

Functional F(m_0,m_1,m_2)=m_2(R)−∫ (dm_1/dm_0)^2 dm_0 equals integrated conditional variance, also for subprobabilities. It is continuous/Lipschitz in total variation on triples 0≤m_1≤m_0, because
 ∫(dm_1/dm_0)^2 dm_0 = sup_{0≤h≤1} [2∫h dm_1−∫ h² dm_0].
This identity by pointwise quadratic max at h=dm_1/dm_0; difference bounded by 2||m_1−m'_1||_{TV norm}+||m_0−m'_0||_{TV norm}. Hence killed conditional variance functional converges uniformly.

Now remove killing. Difference of each full moment measure from killed one ≤P(exit in unit scaled time before terminal). This is uniformly ≤2exp[−c(A−M)²] for |z|≤M, all sufficiently small Δ for each fixed A. Proof: on the physical interval a+√Δ J, s'(x)=e^V uniformly near e^{V(a)}. Natural scale Y_t=s(X_t) continuous local martingale with time change d⟨Y⟩/dt=e^{2V(X_t)}, by source Brownian representation; stopped at interval exit, bracket over Δ ≤CΔ and scale displacement needed ≥c√Δ(A−M). Exponential martingale maximal inequality (or DDS Brownian reflection with bracket bound) gives displayed tail, constants uniform as Δ→0 for each A and absolute after scale ratios bounded by2. Brownian analogue same. Let A→∞ after Δ→0, use Lipschitz functional to get (2).

Also need global crossing envelope for fixed a: for x in a compact K containing a and x0 in its interior, choose larger compact K' so distance of x to outside K' ≥dist(x,a) (possible since K bounded); local scale derivative and bracket bounds yield
 v_{Δ,a}(x)≤P_x(hit a by Δ)≤ C exp(−c|x−a|²/Δ), x∈K.          (3)
Indeed conditional projection MSE≤error of constant 1_{x≥a}, and nonzero error requires crossing/touching threshold. The event of hitting a implies either hitting it before exit K' or prior exit K'; both require scale displacement≥c|x−a| from initial, use stopped maximal inequality and bounds on K'. For x outside K, reaching a requires first hitting one of K's boundary points (distance to a positive), strong Markov plus same bound over remaining time≤Δ gives sup_{x∉K}v≤C exp(−c/Δ). All constants finite environment-dependent, no global weight bound. This envelope also holds for fixed finitely many thresholds simultaneously after enlarging K.

## 3. Kernel grid local time consistency at width sqrtΔ, deterministic start

Let g be above bounded exponential envelope. Choose fixed compact K containing all a_j and x0 in interior. Define for each a
 h_{Δ,a}(x)=Δ^-1/2 g((x−a)/√Δ) 1_{x∈K}.
Then ||h||²_{L²(μ)}≤C Δ^-1/2 and ∫|h|dμ≤C by weight bounds and g integrability. Parent spectral inequality (3) gives for any block of m full intervals, invariant σ-finite integrated error
 E_μ |∫ h(X_s)ds−Δ Σ h(X_{iΔ})|² ≤ C(mΔ)Δ ||h||²₂ ≤C(mΔ)Δ^{1/2}.
Transfer to deterministic start by same dyadic block and local PHI p_s(x0,y)≤Cs^-1/2 (parent §§2,4). L² norm block ≤ C s^{1/4} Δ^{1/4}; sum dyadic scales ≤C_T Δ^{1/4}. First interval and extra partial time have errors ≤C√Δ since ||h||∞≤C/√Δ. Thus for each fixed t
 Δ Σ_{i<t/Δ full} h_{Δ,a}(X_{iΔ})−∫_0^t h_{Δ,a}(X_s)ds→0 in L².        (4)
Here full intervals mean i=0,...,floor(t/Δ)−1. No differentiability of h or g; bounded compact support enough.

Continuous integral =∫ h_{Δ,a}(x) ℓ_t(x) dx. Almost surely ℓ jointly continuous and bounded on K; substituting x=a+√Δz and dominated convergence gives →ℓ_t(a)∫g=C ℓ_t(a). This convergence also in L¹: second moments uniformly bounded, since for 0<s<u≤t, using local PHI p_s(x0,y)≤Cs^-1/2 and uniform p_{u−s}(x,y)≤C(u−s)^−1/2 for x∈K, ∫h dμ≤C, we have E|h(X_s)h(X_u)|≤C s^-1/2(u−s)^−1/2, integrable on simplex. This gives uniform L² for continuous integrals and L¹ convergence by UI, also Eℓ_t(a)<∞. Using (4), grid convergence in L¹ and probability.

By (2),(3), can replace Brownian g((x−a)/√Δ)1_K by v_{Δ,a}(x):
 √Δ Σ_{i<t/Δ full} [v_{Δ,a}(X_{iΔ})−g((X_{iΔ}−a)/√Δ)1_K(X_{iΔ})]→0 in L¹.   (5)
Proof i=0 term bounded C√Δ. For |x−a|≤M√Δ, sup difference→0 (2); integrate each i≥1 using p_{iΔ}(x0,x) ≤C(iΔ)^−1/2 and local μ band length C M√Δ. Multiply by √Δ and sum, bounded by C_T M sup diff since Δ∑_{i≥1}(iΔ)^−1/2≤C_T. For x∈K outside this scaled band use tails of (3), g, integral μ ≤C√Δ∫_{|z|>M}e^{−c z²}dz, same sum → small uniformly as M→∞. For x∉K use sup ≤Ce^{−c/Δ}, multiplied by O(Δ^-1/2) →0. Thus (5) and
 √Δ Σ v_{Δ,a}(X_{iΔ}) → Cℓ_t(a) in L¹.                           (6)
This yields conditional bracket in next section.

## 4. Actual conditional bridge covariance clocks and their fluctuations

On full grid G_Δ, U_i^j=∫_{iΔ}^{(i+1)Δ}1_{X_s≥a_j}ds satisfy vectors conditionally independent across i by Markov bridges (the whole grid beyond interval endpoints changes neither conditional law nor independence). Let 
 b_i^j=Δ^-2 Var(U_i^j | X_{iΔ},X_{(i+1)Δ})∈[0,1].
As function of consecutive endpoints, E[b_i^j | grid up to i]=v_{Δ,a_j}(X_{iΔ}) by definition. Differences b_i−v_i are martingale differences relative to skeleton filtration. By envelope (3) and one-sided heat bound,
 Σ_{i<M} E b_i =Σ E v_i ≤ C Δ^-1/2
(same estimate as (5), using g envelope and i0 separately). Since b_i²≤b_i, orthogonality and Doob inequality give
 E sup_{t≤T}|√Δ Σ_{i<t/Δ full}(b_i^j−v_i^j)|² ≤ 4 Δ Σ E b_i≤C√Δ→0.              (7)
Therefore conditional variance clock of scaled residual
 Q^j_Δ(t)=Δ^(-3/2) Σ Var(U_i^j|G_Δ)=√Δ Σ b_i^j 
 → Cℓ_t(a_j)
in probability uniformly t≤T and in L¹ at each t. Uniform convergence follows fixed-t convergence (6),(7) and monotonicity of Q, limit continuous increasing; standard deterministic finite mesh argument using continuity and tight modulus of limit on compact, no functional assumption. 

For j≠l, conditional covariance of U_i^j,U_i^l divided by Δ² has conditional absolute expectation given starting x ≤√(v_{Δ,a_j}(x) v_{Δ,a_l}(x)) by Cauchy–Schwarz twice. Since distinct thresholds separated by fixed positive distance, at least one is at distance≥|a_j−a_l|/2 from x, so envelope (3) and outside-K bound imply sup_x expected absolute covariance ≤C e^{−c/Δ}. Consequently scaled accumulated cross covariance vanishes in L¹ uniformly t, by √Δ×M×exponential. All finite threshold conditional covariance matrix clocks converge uniformly in probability to diagonal diag(Cℓ_t(a_j)), confirming no hidden dependence from common diffusion path.

## 5. Functional stable oracle limit

Let R_i^j=Δ^(-3/4)(E[U_i^j|G_Δ]−U_i^j). Given G_Δ, centered independent vectors across full intervals. Their max Euclidean norm ≤√k Δ^{1/4} deterministically. Conditional covariance clock of cumulative step process S_Δ(t)=Σ_{i<t/Δ full}R_i equals §4 Q matrix. Along any Δ sequence, convergence of these random covariance clocks in probability uniformly permits subsubsequence on which covariance clocks converge uniformly a.s. For any such fixed path/skeleton realization with clock convergence, ordinary functional Lindeberg CLT for independent centered triangular arrays with cumulative covariance matrices converging uniformly to continuous deterministic nondecreasing diagonal clocks applies to the conditional laws. Explicitly FDD from Taylor characteristic product or ordinary triangular Lindeberg and Cramér–Wold, independent increments; tightness from independent-vector martingale FCLT with deterministic conditional brackets on this fixed row (Lindeberg and uniform continuous limiting bracket, maximum jump→0). This works even with zero clock or flat periods. Thus conditional law in D([0,T],R^k) converges weakly to independent standard Brownian motions with these fixed clock functions multiplied by √C. Equivalently for bounded continuous tests of residual path, conditional expectation converges in probability to that random law's expectation by subsequence principle. The desired oracle continuous error process differs uniformly from S_Δ by ≤2√k Δ^{1/4}, due to last partial mesh contribution and its conditional mean each bounded by Δ; changing G_Δ to grid observed only up to t produces same complete-interval predictions and negligible partial. Hence convergence in C topology (limit continuous; D J1 and uniform approximation suffice for continuous oracle paths).

To prove stability relative to original continuous path sigma field, first test against bounded continuous F(X_[0,T]) using polygonal interpolation of observed grid (extend constantly on final unobserved fragment). This G_Δ-measurable approximation converges uniformly a.s. to X by continuity, so F approximation converges L¹. Hence joint test expectation tends to E[F(X) times conditional Brownian-limit test] by conditioning, boundedness, convergence in probability above. For any bounded σ(X)-measurable variable, approximate in L¹ under fixed path law by bounded continuous functions (Polish probability regularity); gives stable convergence. Equivalently (X,scaled oracle error) joint limit continuous with independent new Brownian drivers and clocks determined by X. No assertion of quenched rate in independent environment conditional on all randomness beyond path; here fixed V and stability relative to path exactly.

For fixed t, conditional squared error of oracle prediction equals variance of sum of independent full bridges plus final partial, whose variance ≤Δ² and independent conditional on grid by Markov factorization. Even without independence tail error ≤Δ and full L² bound enough. By L¹ convergence of Q, scaled RMSE²→C Eℓ_t(a_j); linear combinations use cross-clock vanishing L¹. Conditional expectation is exact L² minimizer among grid estimators for every Δ and bounded target. This proves risk claim.

## 6. Universal C evaluation, matches exact Brownian prior

By definition C=∫_R g(z)dz. Compute via two standard Brownian paths B,B' conditionally independent given same endpoint B_1=B'_1, with each marginal standard (construct independent Brownian bridges + common N(0,1) endpoint). For each z,
 g(z)=.5 E[(∫_0^1 (1_{z+B_s≥0}−1_{z+B'_s≥0})ds)^2].
Integrate z and expand s,t; Fubini justified by ∫ |indicator diff at s × diff at t| dz≤min(|B_s−B'_s|,|B_t−B'_t|), expected bounded. For reals u,v,a,b,
 ∫ (1_{z+u≥0}−1_{z+v≥0})(1_{z+a≥0}−1_{z+b≥0})dz
 = .5(|u−b|+|v−a|−|u−a|−|v−b|).
Same-path B_s−B_t variance |s−t|, cross B_s−B'_t variance s+t−2st (Cov=st by shared endpoint). Thus
 C=(1/2)√(2/π) ∫_0^1∫_0^1 [√(s+t−2st)−√|s−t|]dsdt.
Second double integral 8/15. First set s=(1+u)/2,t=(1+v)/2, sum signs and integrate v to get
 J=1/(3√2)∫_0^1[(1+u)^{3/2}−(1−u)^{3/2}]/u du.
Substitute r=√(1±u). Both antiderivatives F(r)=(2/3)r³+2r+log|(r−1)/(r+1)| (different orientations on second). At u↓0 the logs cancel, F(√2)−F(0)=(10/3)√2−2log(1+√2). Hence J=10/9−(√2/3)log(1+√2), and
 C=(1/√(2π))(26/45−(√2/3)log(1+√2))
  =(13√2−15log(1+√2))/(45√π)>0.
Positivity also obvious since s+t−2st>|s−t| for s,t interior. This is **identical** to Ivanovs–Podolskij Theorem3 constant v_o²; independent evaluation above is not novelty. 

## 7. Exactly what is new and not claimed

True oracle occupation process law for arbitrary continuous recurrent potential, even nowhere differentiable Brownian environment, exact constant universally determined by local unit diffusivity; independent threshold clocks and all fixed finite interval combinations. Mechanism local rescaled killed moment convergence (not invalid conditional inference from weak joint convergence), global crossing envelope, spectral kernel grid consistency and independent conditional bridges. Brownian limit theorem and constant are prior, as are stable-process oracle results and standard martingale CLTs. Parent sharper RMSE rate for literal raw Riemann estimator remains separate. No unknown-potential practical oracle, raw Riemann efficiency/CLT, local time estimator law (different exponent), simultaneous infinitely many thresholds, or annealed uniform control. No public edits.