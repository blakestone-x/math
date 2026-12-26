# First-passage resetting gas: large-population dynamic limit, Gumbel reset jitter, and phase diffusion with exact damped temporal correlations

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `69b7e638aa9b2a2dd2f62db552198c9f01070715344317672b415bb7b425f45c`. Lawley Gumbel first-passage asymptotic prior; actual tagged process limits and rotating-frame phase diffusion/damped correlations distinct scope.


Internally mathematically audited companion, 26 December 2026, to the finite-N renewal/critical aging/stationary tail/full-vector TV manuscript exact17557B SHA73f068f13a1ed5d7266b8e47548d3ee59b9c91fdfc43ee5726a2f25499535c9e. Source Biroli–Majumdar–Schehr, *First-passage resetting gas*, EPL153 (2026)31002, DOI10.1209/0295-5075/ae3f4f, arXiv2512.00440v2 https://arxiv.org/pdf/2512.00440. Their Eqs1–13 establish renewal structure, Eqs18–21 stationary large-N common uniform-variance Gaussian mixture (the parent rigorous full-vector TV theorem credits that), Eq23 arithmetic correlation candidate corrected to 1/9. New scope here is the temporal counterpart: exact tagged path law over finite rescaled horizons, microscopic reset timing fluctuations, and a longer phase-diffusion timescale with explicit correlation damping and periodicity. This is an extension, not a numbered source conjecture claim. Important prior S. D. Lawley, *Distribution of extreme first passage times of diffusion*, J. Math. Biol.80 (2020)2301–2325, DOI10.1007/s00285-020-01496-9, arXiv1910.12170, Theorems3,5 and one-dimensional Brownian example: fastest FPT reflected Gumbel scaling and all moment convergence already established, not new here. We give direct proof in this model to make the subsequent dynamic triangular array assumptions explicit. Classical Donsker invariance principle and renewal stationarity credited. Conventional exact title/authors + high-N phase diffusion/temporal correlation searches surfaced source and other exogenous/batch resetting variants, no equivalent dynamic result; specialist priority provisional. No application/experimental claim.

## 1. Model, scales and results

For N independent Brownian coordinates with variance rate 2D, threshold L>0, all return simultaneously to 0 at the first time any hits L. Let τ_N be one cycle length, μ_N=Eτ_N for N>2. Exact
  P(τ_N>t)=[erf(L/√(4Dt))]^N.
Let u_N=log N−(1/2)log log N−(1/2)log π (positive for large N), a_N=L²/(4D u_N), and scale any tagged coordinate by Z_i(t)=√u_N X_i(t)/L. Define a standard Gumbel G by P(G≤x)=exp(−e^(−x)), E G=γ, Var G=π²/6. Then
  u_N(τ_N/a_N−1) ⇒ −G
with convergence of every absolute positive moment (and signed integer moments). In particular
  μ_N/a_N=1−γ/u_N+o(1/u_N),   u_N² Var(τ_N/μ_N)→σ²=π²/6.   (1)
This single-cycle statement is prior Lawley specialized; subsequent consequences use it.

**Finite-horizon tagged dynamic law.** From all zero, for every fixed number k of tagged coordinates, (Z_i(a_N t))_{i≤k,t≥0} converges in Skorokhod J1 on D([0,∞),R^k) to independent standard k-dimensional Brownian paths on successive unit intervals, each scaled by 1/√2 and reset at each positive integer:
  Y(t)=B_j(t−j)/√2, j=floor t, B_j iid k-dimensional standard BM.
The actual j-th reset S_{N,j} satisfies jointly for every fixed finite index list
  u_N(S_{N,j}/a_N−j) ⇒ −Σ_{r=1}^j G_r,                       (2)
independent of limiting Brownian paths, G_r iid standard Gumbels. At a microscopic time j+s/u_N (in a_N time units), j≥1, fixed s∈R, the tagged vector instead has limiting law
  B_(j−1)(1)/√2 · 1{s+Σ_{r=1}^j G_r<0}.                    (3)
Jointly for finitely many j,s, use the same clock sums and respective Brownian endpoints. Thus exact-integer deterministic-time limits are not obtained by blindly evaluating J1 at jumps. The weak process limit is on the whole half-line, or any finite restriction ending away from its deterministic jumps.

**Stationary finite-horizon law.** Start the original process in its stationary marked-renewal version, available for N>2. Over time units μ_N (or equivalently a_N for this fixed-horizon limit), the tagged process converges in J1 to the stationary version of Y: choose independent U uniform[0,1], place resets at j−U for j∈Z, and concatenate independent standard k-dimensional Brownian paths B_j scaled by 1/√2 over these unit intervals. At a physical lag μ_N h, fixed h≥0, put s={h} fractional part. For any tag i,
  lim Cov(Z_i(0),Z_i(μ_N h))=(1−h)_+²/4.
For any distinct tags i,j,
  lim Corr(Z_i(0)²,Z_j(μ_N h)²)=1/9−(2/3)s(1−s).           (4)
For the same tag add (8/9)(1−h)_+³ to the right of (4). Thus cross-tag squared correlations oscillate with unit period in this ordered large-N limit, may be negative at half-period, and do not decay in the limiting clock. This does NOT assert nonmixing at fixed N; the next result resolves the increasing relaxation scale.

**Phase diffusion.** In units of the actual mean cycle μ_N, let A_N(t) be physical age since latest reset. On the circle R/Z with its usual quotient metric define rotating age
  Θ_N(t)=[A_N(μ_N u_N² t)/μ_N−u_N²t] mod 1.
Under stationary initialization, as a circle-valued càdlàg process in J1 on every fixed compact horizon,
  Θ_N ⇒ [U−σ W_t] mod1,                                   (5)
where U uniform and W standard one-dimensional BM independent of U. Starting at a reset at time0 gives the same limit with U=0. The physical age phase itself includes the rapidly rotating deterministic term, so no unrotated long-horizon process convergence is claimed.

For stationary tags at deterministic lags T_N such that
  T_N/(μ_N u_N²)→t>0,   {T_N/μ_N}→s∈[0,1],
the squared-coordinate correlation, for either same or distinct tags, converges to
  (2/(3π²)) Σ_{m=1}^∞ [cos(2πm s)/m²] exp[−(π⁴/3)m² t].   (6)
Ordinary coordinate covariance tends0. Formula (6) identifies the diffusive damping of all periodic modes, on physical timescale μ_N u_N²∼ L² log N/(4D). This is a joint limit along specified lag phases, not a claim of a uniform fixed-N spectral gap or mixing time.

## 2. Single-cycle uniform moment bounds (special case of known FPT theory)

Set Q_N=L²/(4Dτ_N). Then P(Q_N≤q)=erf(√q)^N for q>0, exact. Standard Gaussian tail estimates give erfc(√q)∼ e^(−q)/(√(πq)) as q→∞, with two-sided comparability for q≥1. The definition of u_N gives N e^(−u_N)/√(πu_N)→1. Thus for fixed x, N erfc(√(u_N+x))→e^(−x) and Q_N−u_N⇒G. Now establish uniform moments of scaled inverse Q_N to be used below. For x≥0,
  P(Q_N−u_N>x) ≤ N erfc √(u_N+x) ≤ C e^(−x).
For 0≤x≤u_N/2, N erfc √(u_N−x)≥c e^x, so
  P(Q_N−u_N<−x)≤exp(−c e^x).
For u_N/2<x≤u_N, monotonicity bounds this by exp(−c e^(u_N/2)); for x>u_N the event is empty. These imply uniform all moments of Q_N−u_N. On Q_N≥u_N/2, the absolute inverse fluctuation
  D_N=u_N(τ_N/a_N−1)=u_N(u_N/Q_N−1)
is at most 2|Q_N−u_N|. For Q_N∈[q_0,u_N/2), fixed q_0∈(0,π/4), it is O(u_N²/q_0), multiplied by doubly exponential (in u_N) probability just obtained. For 0<Q_N<q_0, the bound erf√q≤c_*√q with c_*=2/√π gives
  E[Q_N^(−p); Q_N<q_0]
  ≤ q_0^(−p) (c_*√q_0)^N + p ∫_0^{q_0} q^(−p−1)(c_*√q)^N dq
  = q_0^(−p) (c_*√q_0)^N [1+p/(N/2−p)]
for any fixed p>0 and N>2p, by integration by parts (boundary at 0 vanishes). Multiplication by polynomial u_N^{2p} still tends0. Thus sup_{N large} E|D_N|^p<∞ for every p, and higher moments give UI of every fixed order. Algebra D_N=−(Q_N−u_N)/(Q_N/u_N)⇒−G. This proves (1), and also for centered normalized durations E|u_N(τ_N/μ_N−1)|^p bounded and convergence of their variances as stated. These estimates agree with Lawley prior; no first Gumbel or FPT moment claim.

## 3. Tag–clock decoupling and finite dynamics

Represent an entire cycle by N independent Brownian paths on [0,∞), stopping all at the first threshold; generate independent arrays across cycles. Let tildeτ_N be the stop when only the N−k untagged paths are examined. It is independent of all k tagged paths in that cycle; tildeτ_N≥τ_N and they differ only if a tagged particle is first to hit. Iid continuous hit times imply no ties and probability k/N of this event. For any deterministic J_N cycles, coupling with the untagged-clock surrogate changes no tagged trajectory or reset time on those cycles except on an event of probability ≤k J_N/N. The surrogate is exactly a renewal clock with durations distributed as τ_(N−k), independent of all tagged paths. We use J_N either fixed or O(u_N²), both giving vanishing error. Scaling each tagged path in time a_N and amplitude √u_N/L gives exactly B(t)/√2 by Brownian scaling, irrespective of N.

For fixed J, independent single-cycle Gumbel convergence gives joint limit of the first J clocks and all their independent tagged Brownian paths in continuous-path topology on compact times. Since u_(N−k)−u_N→0, the removal of fixed k does not alter timing limits (or use coupling directly). Summing fixed durations yields (2). Their lengths in a_N units tend1, so for a finite time horizon ending at T not a positive integer, the number of completed cycles matches floor T with probability→1. Define the increasing piecewise linear time change from [0,T] to [0,T] mapping each deterministic reset integer less than T to its corresponding actual rescaled reset time, fixing endpoints. Its distance from identity→0 in probability. On each reset interval, evaluation of the coupled continuous Brownian path at shifted ages converges uniformly by continuity on compact times, with right-hand reset value exactly0 at mapped jumps. This gives J1 convergence, or directly the continuous mapping theorem via weak coupling of finitely many clocks and paths. On D([0,∞)) the characterization by finite restrictions at limit-continuity endpoints yields whole-path claim. At time j+s/u_N, adjacent other resets stay distance order1 away with high probability; the sign of s+Σ G_r (continuous non-atomic distribution) determines if reset j happened. Before reset, age within previous cycle tends1, after it age tends0. Brownian continuity gives (3), with independence of timing and tagged paths from coupling. Joint finite lists follow because probability of equality at any given s is zero.

## 4. Stationary construction and uniform tag decoupling there

Use the standard stationary marked renewal construction: the cycle straddling time0 is size-biased by duration, with density τ_N/μ_N relative to its original entire path-array law. Choose independent uniform V∈[0,1] as the fraction of that cycle elapsed, so A_N(0)=V τ_N^*, residual R_N(0)=(1−V)τ_N^*, and neighboring cycles independently have the usual law. Here τ_N^* denotes duration under size bias. Equation (1) and moment bounds imply τ_N^*/μ_N→1 in probability and its fixed powers uniformly bounded (one higher moment of ordinary ratio suffices); initial phase tends uniform V. If finer central fluctuation is desired, size-biased duration differs from ordinary duration in total variation by half E|τ_N/μ_N−1|→0, so same Gumbel limit; no stronger independence needed.

To rigorously decouple tagged paths from the central clock as well, couple ordinary full and untagged path arrays as before. Write tildeμ_N=E tildeτ_N. Since the durations differ only on event E probability k/N, Cauchy–Schwarz and ordinary second moments give
  E|tildeτ_N−τ_N| ≤ E[tildeτ_N 1_E] ≤ C a_N √(k/N),
  |tildeμ_N−μ_N| ≤ C a_N √(k/N).
The total variation distance of the two size-biased array measures with respective densities τ_N/μ_N and tildeτ_N/tildeμ_N is at most half E of their absolute difference, hence O(√(k/N)), by these bounds and μ_N,tildeμ_N∼a_N. Under the untagged-size-biased measure, the event E still has probability O(√(k/N)) by Cauchy–Schwarz or the same weighted bound. Therefore the actual central cycle and untagged surrogate, using maximal coupling of these probability measures on the common path-array space and the same uniform fraction V, coincide in both tagged paths and duration except with probability O(√(k/N)). In the surrogate, the bias depends only on untagged paths and thus the tagged Brownian paths remain independent free BMs, independent of central clock and V. Future ordinary cycles independently coupled with per-cycle error k/N. This proves decoupling also from stationary time0, with vanishing total error on O(u_N²) cycles. Use deterministic bounds on required cycle number and high-probability clock inverse estimates below; no infinite-horizon coupling asserted.

Finite stationary horizon now follows exactly the time-change reasoning of §3, with central age fraction V→U and clock lengths→1, future and preceding Brownian paths independent. On a finite horizon endpoint reset coincidence has probability zero due uniform U. This establishes stationary J1 limit. For moments, prior companion proves uniform higher moments of any fixed order for √logN X_i/L under stationarity (via age mixture, Cauchy–Schwarz and survival profile tails); ratio √u_N/√logN→1. Thus all fixed products at any deterministic pairs of times have UI uniformly in those times by stationarity and Hölder, using a higher fixed single-coordinate power. Joint distributional convergence accordingly implies every moment needed in the correlation formulas.

## 5. Finite-horizon exact correlations

In the limiting stationary sawtooth process, given U, age at time0 is U, and at lag h is U_h={U+h}. Conditional tagged variances are U/2 and U_h/2; stationary means zero. For the same tag, ordinary covariance is U/2 if U+h<1 (same Brownian path segment), otherwise zero. Integrating U∈[0,(1−h)_+] gives (1−h)_+²/4. Distinct tags ordinary covariance zero.

For squared coordinates with i≠j, conditional independence holds even in same cycle because their Brownian paths independent; hence covariance is (1/4) Cov(U,U_h). Elementary integration across the breakpoint U=1−s, s={h}, gives Cov(U,U_h)=1/12−s(1−s)/2 (periodic Bernoulli polynomial). Single-coordinate squared variance is E[3(U/2)²]−(E U/2)²=1/4−1/16=3/16. Therefore the normalized coefficient is 1/9−(2/3)s(1−s), exactly (4). For i=j, conditional Gaussian fourth cross moment adds 2 times conditional ordinary covariance squared. Integrated over same cycle U<1−h, this contributes ∫_0^(1−h)_+ U²/2 dU=(1−h)_+³/6 to covariance, or (8/9)(1−h)_+³ to correlation. UI from §4 makes these actual finite-N limiting correlations. In particular h=0 distinct gives 1/9, agreeing with the parent correction.

## 6. Rotating-frame phase diffusion on O(u_N²) cycles

Let ε_(N,j)=τ_(N,j)/μ_N−1 for ordinary iid cycles. These have mean0, u_N² E ε²→σ² and sup E|u_N ε|^4<∞ by §2. The functional triangular-array CLT gives
  F_N(t)=Σ_{1≤j≤floor(u_N²t)} ε_(N,j) ⇒ σ W_t
in J1 on compact horizons. Explicit assumptions: independent increments, cumulative variance floor(u_N²t) E ε²→σ²t, and for each δ>0 on a finite horizon J_N=O(u_N²),
 Σ_{j≤J_N} E[ε²1_{|ε|>δ}]≤J_N δ^(−2) E ε^4=O(u_N^(−2))→0.
This is the standard Lindeberg functional CLT for independent triangular arrays with deterministic variance clock (equivalently martingale FCLT with deterministic predictable quadratic variation and vanishing large jumps). Limit is continuous, so F_N is uniformly tight and stochastic equicontinuity follows. The clock sums in mean units are S_j/μ_N=j+F_N(j/u_N²). Uniform sup tightness and monotonicity of positive durations imply for counting process K_N from reset
  sup_{t≤T}|K_N(μ_N u_N² t)/u_N²−t|→0 in probability
for every finite T: bound |S_j/μ_N−j| by O_P(1) uniformly over j≤(T+1)u_N², ensure last such j covers the horizon, then compare the index of last renewal by the bracketing inequalities. Consequently F_N composed with this count clock converges to σW, by the continuous limit and uniform inverse convergence.

From reset, exactly
  Θ_N(t)=[−F_N(K_N(μ_N u_N²t)/u_N²)] mod1,
since A_N=calendar time minus last renewal and the integer part of the sum disappears on R/Z. Thus (5) with U=0. The projection to the circle is continuous and Lipschitz, including at integers in the quotient metric.

From stationarity, let A^*=A_N(0)/μ_N and R^*=R_N(0)/μ_N be initial age and residual in mean units. Their sum τ_N^*/μ_N→1 and (A^*,R^*)⇒(U,1−U). Initial (A^*,R^*) independent of ordinary future durations by stationary renewal construction. Until the first reset, Θ_N is constant A^* mod1. At later times write K'_N(t) for the number of complete ordinary cycles after this first reset and before calendar μ_N u_N²t. The last reset in mean units is R^*+K'_N+F_N(K'_N/u_N²), giving exactly Θ_N=[−R^*−F_N(K'_N/u_N²)] mod1. The first reset occurs at macroscopic time R^*/u_N²=o_P(1). Uniform inverse convergence holds with the same proof, since R^*=O_P(1). Before that reset, the circle distance between A^* and −R^* is at most |A^*+R^*−1|→0, and F_N evaluated near time0 vanishes in probability by continuous functional limit. Thus the entire rotating process converges jointly with initial phase to [U−σW_t] mod1, with independence from future clock fluctuations. Uniform in probability approximation in the circle metric plus continuous-limit FCLT gives the claimed J1 convergence. Actual jumps vanish macroscopically in the rotating frame; no path claim for real unwrapped age. This also justifies the O(u_N²) high-probability bound on total cycles needed by §4 coupling for finite macroscopic horizons.

## 7. Damped oscillatory correlations at long lags

Take stationary initialization and T_N with t_N=T_N/(μ_N u_N²)→t>0 and s_N={T_N/μ_N}→s in [0,1] (s=1 interpreted modulo1). From (5) evaluated at t_N, jointly with initial phase, age modulo1 at T_N converges to [U+s−σW_t] mod1. Actual age divided μ_N converges jointly to
  (A_N(0)/μ_N, A_N(T_N)/μ_N) ⇒ (U, V_t), V_t={U+s−σW_t}.
Indeed by stationarity either marginal A_N/μ_N converges to uniform[0,1], so the probability of age>1 tends0 (use Portmanteau on [1,∞), limiting atom absent); converting circle to representative in [0,1) is continuous except at0, which has zero probability in both limit marginals because U independent uniform. This proves joint ordinary-age convergence.

The two times are in different cycles with probability→1: the residual of the central cycle in mean units is tight, but lag T_N/μ_N→∞, so first reset occurs earlier with high probability. Using central and O(u_N²) future tag decoupling (§4 and inverse estimate §6), the surrogate clocks are independent of all tagged BM paths, with actual two-time law matched in probability except vanishing event. Even if observing the same tagged coordinate, conditional on all clock variables and different cycle indices, the two sampled Brownian paths are independent, and their centered Gaussian variances are
  (2D μ_N u_N/L²) (A_N(0)/μ_N), respectively same factor times A_N(T_N)/μ_N,
with factor→1/2 from (1). Thus joint tagged values converge to conditionally independent normals of variances U/2,V_t/2. Independence here is conditional on the limiting phases; no unconditional independence at finite t. UI of actual stationary moments §4 permits covariance calculation from this limit.

Ordinary coordinate covariance limit zero. Squared covariance =1/4 Cov(U,V_t); variance at each observation 3/16. Use the mean-zero periodic L² function f(u)=u−1/2 on [0,1), Fourier coefficients f̂_m=−1/(2π i m) for m≠0 (sign depends convention but magnitude exact). Conditional on W_t and integrate uniform U, periodic autocovariance of f at shift s−σW_t equals Σ_{m≠0}|f̂_m|² exp[2π i m(s−σW_t)]; absolute summability and L² Parseval validate. Taking Brownian expectation gives
  Cov(U,V_t)= (1/(2π²)) Σ_{m≥1} cos(2πms) exp(−2π²m²σ²t)/m².
Divide one-quarter this by 3/16 to obtain precisely (6), since 2π²σ²=π⁴/3. It interpolates the periodic covariance from §5 at t↓0 and damps every Fourier mode exponentially as t→∞ after this large-N scaling limit. No claim on t depending on N after convergence, uniform mixing estimates, or fixed-N spectral asymptotic.

## Scope and references

Original threshold model and one-time distribution: Biroli, Majumdar, Schehr arXiv2512.00440v2. Fastest-FPT reflected Gumbel and moment laws already Lawley arXiv1910.12170 Theorems3,5 and Brownian example. Parent manuscript supplies rigorous stationary fixed-order moments and actual equal-time 1/9 arithmetic correction; no accepted erratum. New dynamic content tagged path convergence including microscopic event-time boundary, stationary periodic covariance, rotating phase diffusion and explicit long-lag damping. All tagged dimensions fixed while N→∞; no full moving-N path TV claim, no clinical implications, no originality priority claim before independent audits.
