# Empirical-feedback OU: exact near-critical moving-parameter waiting-time crossover and Gaussian log phase

Two independent internal mathematical audits passed. Source Coghi–Duvezin–Wettlaufer, *Accelerated First-Passage Dynamics in a Non-Markovian Feedback Ornstein–Uhlenbeck Process*, J Stat Phys 192:128 (2025), DOI10.1007/s10955-025-03509-7, current arXiv:2505.04489v3 https://arxiv.org/html/2505.04489v3 lines62–77 Eq1, zero initial position and history, additive √ε Brownian noise, feedback β<1, positive one-sided threshold b. Source lines278,413,428 interpret reduced finite-time action as mean exponent. Mandatory He WRS-P001361-v1 Dec1 2026 https://worldresearchstate.com/research/papers/WRS-P001361/v/1/ Thm4 and Appendix B already give positive fixed β<1 exact ordinary mean prefactor, use common-path late feedback decay, and negative-action plateau: no originality claim for those. This companion specifically addresses moving β↑1, not handled there or in independently audited fixed subcritical and exact critical results.

Audited antecedents (energy-lane author; I was cold auditor, not author): Coghi-Duvezin-Wettlaufer-EmpiricalFeedbackOU-AllFixedSubcriticalFeedback-Exact-ExponentialFirstPassage-AllPositiveMoments-StationaryKilledSpectralCoupling-PriorAware-Companion-20261229.md and Coghi-Duvezin-Wettlaufer-CriticalEmpiricalFeedbackOU-Exact-HeavyTail-FirstPassage-GammaGumbelMixing-AllMomentThreshold-GaussianWeakNoise-Companion-20261229.md and Coghi-Duvezin-Wettlaufer-CriticalFeedbackOU-GaussianOffset-ExactVariance-PiSquared-Addendum-20261229.md. Energy author confirms no nearcritical overlap. Use their critical Gaussian offset and standard stationary killed OU law, recalled below with exact constants. Same research program, no additional named conjecture count.

## 1. Main theorem

Use common unit-noise Brownian B, threshold ℓ=b/√ε→∞:
 dX_t=(-X_t+β_ℓ M_t)dt+dB_t, M_t=t^-1∫_0^t X_s ds, X_0=M_0=0.
Set β_ℓ=1−δ_ℓ with 0≤δ_ℓ→0 (δ=0 allowed as boundary), τ_ℓ=inf{t≥0:X_t>ℓ},
 m=m(ℓ)=√π exp(ℓ²)/ℓ, b_ℓ=ℓ m^-δ.
Let A_0=M∞ of the exactly critical unit-noise path on the same B, centered Gaussian of variance v=π²/8−1/2. Then all possible moving regimes are classified subsequentially by b_ℓ in extended [0,∞]:

(I) If b_ℓ→b_*∈[0,∞), then joint convergence
 (A_0,τ_ℓ/m) ⇒ (A_0, E exp(−2 b_* A_0)),
where E∼Exp(1) independent of A_0 in the limit. In particular every p>0,
 E τ_ℓ^p/m^p → Γ(1+p) exp(2 p² b_*² v).
The normalized law is ordinary Exp exactly at b_*=0, and strictly non-exponential lognormal rate mixture for b_*>0. No mean inference from weak convergence; prove full moment UI below.

(II) If b_ℓ→∞, then
 (log τ_ℓ−log m)/(2 b_ℓ) → −A_0 in probability under the common coupling.
No all-moment assertion in this regime (β=1 itself has infinite mean). In particular if δℓ²→c∈[0,∞], with b_ℓ→∞, then normalization by 2ℓ gives −e^-c A_0 (zero if c=∞).

Equivalent simple control parameter w_ℓ=δ_ℓ ℓ²−log ℓ: w_ℓ→a finite gives b_*=e^-a, +∞ gives 0, −∞ gives ∞, since log b_ℓ=−w_ℓ+δ_ℓ(logℓ−.5logπ); in finite/negative w case δ_ℓ=O(logℓ/ℓ²) so correction o(1). In positive divergent case either δℓ²≤2logℓ with same correction, or ≥2logℓ where its dominant term exceeds logℓ and δlogℓ=o(δℓ²). Thus near-critical boundary layer for complete rare-time distribution occurs at δ=(logℓ+a)/ℓ², not merely at δ~1/ℓ². In original scale ℓ=b/√ε. The symbol b_* in limit is crossover constant, not physical threshold b. No claim β>1, varying threshold sign, nonzero history or repeated reset.

## 2. Uniform coupled Gaussian decomposition near one

Work uniformly in δ∈[0,1/4], β=1−δ∈[3/4,1]. Mild X=O+βK X where O zero-start unit-noise OU, (K f)(t)=∫_0^t e^{-(t-s)}s^-1∫_0^s f(u)du ds. On every bounded time [0,T] the Volterra iteration converges uniformly on each continuous O path: repeated integral operator absolute sup ≤T^k/k!, since averages bounded by prior running sup. O_t is deterministic nonnegative-kernel stochastic integral; stochastic Fubini iterates K preserve nonnegative kernels. Thus X_t for each β is a Gaussian stochastic integral with deterministic nonnegative kernel monotone in β. For β≤1, pointwise variance of X_t and of M_t at most their β=1 counterparts. At β=1 exact Z=X−M=e^-t/t ∫_0^t s e^s dB_s, M_t=∫_0^t Z_s/s ds, Var Z≤1/2 and M_t kernel increasing to g(u)=∫_0∞e^-ut/(1+t)^2dt with ∫g²=v=π²/8−1/2 (antecedent exact derivation). Hence sup_{β≤1,t}||X_t||₂+||M_t||₂≤C. Local uniform L² continuity in β from Picard series and stochastic Minkowski; no requirement pathwise order in B, only monotone deterministic kernels. Also sup unit interval X Lp≤C√p for p≥2 uniformly β: O restart standard Brownian time change gives uniform Gaussian sup moments, βQ convolution Q'=−Q+M gives supremum ≤|Q_n|+∫_n^{n+1}|M_s|ds, pointwise norms bounded. Therefore early crossing before polynomial T is O((1+T)e^-cℓ²). Continuous solution and strict crossing equivalent to first hit by local Brownian oscillation.

The integrated equation dI=βI/t dt+dB−dX with I=tM and t≥1 gives exactly
 t^δ M_t=I_1+X_1+∫_1^t s^-β dB_s−β∫_1^t s^-β−1 X_s ds−t^-β X_t.
Define Gaussian
 A_δ=I_1+X_1+∫_1∞ s^-β dB_s−β∫_1∞ s^-β−1 X_s ds.
First integral L² converges uniformly β≥3/4, second absolutely in L² via sup X bound; centered Gaussian. Under same B all Aδ→A0 in L² by compact-time continuous dependence and uniform tail estimates. At δ=0, exact critical identity shows A0=M∞ and Var=v. Denote Aδ^(t) its finite upper-limit version before −t^-βX_t; it is B-adapted at t, bounded L² uniformly. Tail norm
 ||Aδ−Aδ^(t)||₂≤C t^{1/2−β}, all t≥1,
so ||M_t−t^-δ Aδ||₂≤Ct^-1/2 (since δ+β=1). No finite moment growth assumption on shifted time.

Introduce stationary reference Y_t=O_t+e^-t ξ, ξ∼N(0,1/2) independent B. For t≥2,
 X_t=Y_t+β t^-δ Aδ+E_t,   ||E_t||₂≤C t^-1/2.       (D)
Indeed X−Y=βQ−e^-tξ. Compare Q_t with t^-δAδ by splitting s≤t/2 (exponential damping, bounded M; include t^-δ times missing mass) and s≥t/2 (M_s−s^-δ Aδ O(s^-1/2), and |s^-δ−t^-δ|≤C(t−s)/t by scalar derivative). More explicitly the early interval integral of |M_s−t^-δ Aδ|≤C exponential small, avoiding s=0 inverse power. On unit intervals E obeys E'=−E+β(M_t−t^-δ Aδ)+βδ t^-δ−1 Aδ, so Gaussian Lp/Minkowski give
 ||sup_[n,n+1]|E_t|||_p≤C√p n^-1/2.
Optimization in p≥2 yields uniform tail Ce^-c n h².

For the independent residual, regress on Aδ, taking δ sufficiently near0 so variance bounded below:
 aδ(t)=Cov(X_t,Aδ)/Var(Aδ), Rδ(t)=X_t−aδ(t)Aδ.
Rδ independent Aδ as Gaussian process, by all finite-dimensional covariance and continuity/rational-time sigma field. Then
 |aδ(t)−β t^-δ|≤C t^-1/4, t≥2,               (R)
since E pointwise O(t^-1/2); Cov(Y_t,Aδ) estimate split at t/2, adapted Aδ^(t/2) gives e^-t/2Cov(Y_{t/2},Aδ^(t/2)), and remaining tail C(t/2)^{1/2−β}≤Ct^-1/4. This weaker exponent avoids assuming exact critical formula for varying β. Thus Rδ−Y=E+(βt^-δ−aδ(t))Aδ has unit sup Lp≤C√p n^-1/4. The same weaker tail can be used for E as well. For T≥2 and 0<h≤1,
 P(sup_{t≥T}|E_t|>h) + P(sup_{t≥T}|Rδ(t)−Y_t|>h)
 ≤ Σ_{n≥⌊T⌋} C exp(−c h² n^1/2).          (G)
Constants uniform for small δ. This is a marginal comparison; Rδ independent Aδ, Y in general correlated with Aδ (never assume otherwise).

## 3. Stationary OU reference and startup bound over moving logarithmic bins

For stationary unit OU, H_q=inf{t≥0:Y_t>q}, allowing zero. Its mean m(q)(1+o(1)), m(q)=√π e^{q²}/q, principal Dirichlet eigenvalue λ1(q)~1/m(q), survival expansion Σc_i e^-λ_i t, coefficients c_i≥0 and Σc_i≤1. Zero-extension into full Gaussian space gives λ2≥1 by minmax, c1≥1−λ1 by gap1. These facts proved in audited antecedent: exact mean from x<q is 2∫_x^q e^{u²}∫_-∞^u e^-v²dv du, equilibrium average asymptotic m(q); compact resolvent killed harmonic oscillator; integrate survival to obtain λ1m→1, c1→1. In particular
 H_q/m(q)⇒Exp(1),  P(H_q>t)≤e^-λ1(q)t,
 P(H_q≤t)≤λ1(q)(1+t)                         (O)
from c1≥1−λ1. The last bound crucial for exponentially earlier windows and applies at every deterministic starting time by stationary Y. Only standard reference facts, not originality.

Take startup T0=ceil(ℓ^24), h=ℓ^-2. From (G), failure to compare E globally on t≥T0 is o(e^-ℓ²) (extract half exponent h² T0^1/2=ℓ^8 and integrate remaining bound); startup X hit probability o(1). Fix L≥1 and restrict |Aδ|≤L. We need a uniform bound on hits long before m, stronger than poor unit Gaussian union bound at that scale. Split [T0,m] into truncated bins [m e^{-(j+1)},m e^{-j}] for integers j≥0, stop at the bin containing T0. On good E event, any X hit in bin j entails a Y hit at least at q_j=ℓ−L(m e^{-(j+1)})^-δ−h over length ≤m e^-j. All lower bin endpoints ≥T0/e≥1, so q_j≥ℓ−L−h→∞. Using (O), λ1(q)≤C q e^-q² uniformly all large q and m e^-j≥1, unconditional reference chance bounded by
 C exp{−j+2L b_ℓ e^{δ(j+1)}+2ℓ h}.           (B)
This bound on intersections with good E and |Aδ|≤L does not assume independence. To control uniformly even very early times, convexity of exponential over 0≤u≤log m:
 b_ℓ e^{δ u}≤b_ℓ+[ℓ−b_ℓ]u/log m≤b_ℓ+C u/ℓ,
since b_ℓ=ℓ m^-δ≤ℓ and log m∼ℓ². For j+1≤log m (true for T0≥e), exponent (B) ≤−j/2+2L b_ℓ+C_L when ℓ large. Hence for any integer J≥0,
 P(τ_ℓ≤m e^-J, |Aδ|≤L)
 ≤o(1)+C_L exp(−J/2+2L b_ℓ),               (Early)
where o(1) includes startup/failure. This is uniform J with cutoff≥T0, and if cutoff below T0 only startup applies. For bounded b_ℓ it yields early bound O_L(s^1/2) after ℓ→∞ at sm (take J=floor(−log s), 0<s<1). For b_ℓ→∞ it yields vanishing early on m exp(−K b_ℓ) whenever K>4L. Constants L fixed before ℓ limit.

## 4. Finite crossover and fast decay: joint limit and all moments

Suppose b_ℓ→b_* finite. Fix 0<s<t and compact z values. For u∈[sm,tm], (R) gives uniformly
 ℓ aδ(u)=β ℓ m^-δ(u/m)^-δ+O(ℓ(sm)^-1/4) →b_*.
Conditional on Aδ=z, X=Rδ+aδ(u)z. Rδ independent Aδ. Thus the conditional late survival (no X hit in [sm,tm]) is bounded between marginal Rδ survival probabilities at constant levels ℓ−(b_*z±o(1))/ℓ, uniform z∈[-L,L]. Using (G) marginally to compare Rδ with Y over interval, shifts ±h=±ℓ^-2 negligible, failure o(1), so the conditional late survival converges uniformly on compact z to exp(−(t−s)exp(2b_* z)). Uniformity follows also from (O) and λ1(q)m(ℓ)→exp(2b_*z) uniformly z bounded: q=ℓ−b_*z/ℓ+o(1/ℓ), q²−ℓ²→−2b_*z; c1→1. No conditioning reference Y on Aδ.

By (Early), excluding hit before sm changes unconditional joint survival with any bounded test function supported on |Aδ|≤L by o(1)+C_L√s. Since Aδ→A0 in L², and Aδ uniformly tight, integrate late conditional probabilities against bounded continuous test of Aδ, send ℓ→∞ then s↓0 and L↑∞. For all t>0 obtain
 E[g(Aδ)1_{τ_ℓ/m>t}]→E[g(A0) exp(−t exp(2b_* A0))]
for every bounded continuous g. This identifies joint weak law with independent Exp factor, A0 replacing Aδ by convergence in probability. With b_*=0 gives same reference Exp; arbitrary finite b_* gives nontrivial lognormal hazard mixture. Non-exponential for b_*>0 as variance of rate positive, or moments.

For all moments, control far tail uniformly. For r≥2, if τ_ℓ>r m it implies no X hit on [r m/2,r m]. For u≥m, (R) and bounded b_ℓ give |aδ(u)|≤C/ℓ (since δ≥0). Thus conditional on Aδ=z, survival implies Rδ stays below q(z)=ℓ+C|z|/ℓ. Compare Rδ/Y by (G) on u≥r m/2, marginal error e_ℓ(r)=Σ_{n≥⌊rm/2⌋}C exp(−cℓ^-4 n^1/2). Use stationarity and upper survival bound at q(z)+h. Since q+h≥ℓ large, uniformly all z
 λ1(q+h)m(ℓ) ≥ c exp(−D_ℓ(z)),
 D_ℓ(z)=C'(1+|z|)+C' z²/ℓ².
Indeed ratio principal asymptotic ≥c(q+h)/ℓ exp(ℓ²−(q+h)²), drop ratio≥1 and expand square. Therefore
 P(τ_ℓ/m>r) ≤ E exp(−c r e^-Dℓ(Aδ))+e_ℓ(r), r≥2.
For any p>0, Gaussian Aδ centered with variances uniformly bounded, so sup large ℓ E exp((p+1)Dℓ(Aδ))<∞ as quadratic coefficient tends0 (complete square). The first bound is survival mixture with bounded (p+1)-moments; using e.g. r^{-(p+1)} moment Markov yields uniformly vanishing integrated p tails. Error integrated for p or p+1:
 ∫_2∞ r^{p−1} e_ℓ(r)dr ≤ C_p m^-p Σ_{n≥m−1}(n+1)^p exp(−cℓ^-4 n^1/2)=o(1)
by extracting half exponent at m−1 and comparing remaining sum to polynomial in ℓ. Thus scaled moment UI, all p>0. For each large ℓ in this regime δ>0 and fixed-path waiting finite moments also follows subcritical antecedent. The limit conditional moment E^p factor Γ(1+p) times Gaussian E exp(−2p b_* A0)=exp(2p²b_*²v), as claimed.

## 5. Slow phase: diverging Gaussian logarithmic scale

Now b_ℓ→∞. We have b_ℓ≤ℓ and δ b_ℓ≤ℓ/(e log m)→0 (maximize x e^-x with x=δ log m). Hence log-relative time changes of order b_ℓ do not change memory scale at leading order. Fix L, choose K>4L+4. Start S=m exp(−K b_ℓ), end T=m exp(K b_ℓ), both →∞ faster than any polynomial since b_ℓ≤ℓ. By (Early), with |Aδ|≤L early crossing by S has probability o(1), using J≈K b_ℓ. Uniformly u∈[S,T] and |Aδ|≤L,
 β u^-δ Aδ=(m^-δ)(Aδ+o(1))
because β→1 and δ b_ℓ→0. By (G) E sup≤h except o(1); h/m^-δ=1/(ℓ b_ℓ)→0. On good event, sandwich subsequent crossing between reference Y crossings of constant levels ℓ−m^-δ(Aδ±η) for any fixed η>0 for ℓ large, provided upper hit occurs by T. To rigorously handle correlated Aδ, mesh [-L,L] at fixed step η, enlarge each comparison endpoint by ±2η. For each deterministic mesh z define q_z=ℓ−m^-δ z, and stationary reference waiting from deterministic S: O holds. Then
 [log(S+H_{q_z}^Y(S))−log m]/(2b_ℓ) → −z in probability,
since log m(q_z)−log m = −2b_ℓ z +m^-2δ z²+log(ℓ/q_z) and remainder o(b_ℓ); normalized H/m(q)⇒Exp so log H/m(q) tight, atom at zero negligible, and S/m(q_z)→0 as K>2(|z|+1). Finitely many mesh endpoints all obey this with probability→1, and all their hit times occur before T as K>2(|z|+1). Thus sandwich valid on [S,T], no early hit except o(1) for truncated Aδ. Normalized log true τ is within 2η+o_P(1) of −Aδ. Send η↓0,L↑∞ and use Aδ→A0 in L². This proves (II), including δ=0 itself, and normalization exactly by log m (important when b_ℓ grows slowly relative to logℓ). No statement on rare annealed moments in slow phase; at δ=0 previous exact finite-noise tail proves infinite mean.

## 6. Priority and scope

Direct current source Eq1 and mean discussion as above. Earlier He exact fixed positive β mean and common path prior explicitly credited. The two independently audited antecedents give fixed β all moments and β=1 critical offset exact distribution/tail, not the moving β triangular crossover. Ordinary OU spectral theory, Gaussian regression and Volterra mild formulas standard. Conventional exact author/source and 'near critical empirical feedback Ornstein Uhlenbeck first passage crossover', 'critical feedback lognormal mixture' search found original source/current journal and unrelated nonautonomous OU/SIS papers, no matching moving theorem. Direct live WRS full text (13,878 PDF versions /100,792 pages) 'feedback Ornstein crossover', 'empirical feedback lognormal', 'Coghi Duvezin critical' all zero; 'feedback first passage critical' one unrelated WRS-P006752 thermal/tumbling quartic RTP. Known He exact fixed result remains mandatory prior. Diderot/Luminary refreshed live gate still pending; external priority provisional. No public edits and no claim general feedback memory, multivariate, β>1, or historical novelty of the ingredients.