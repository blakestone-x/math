# Supercritical empirical-feedback OU: exact Gaussian escape coefficient, defective first passage and conditional moment phase

Two independent internal mathematical audits passed. Source Coghi–Duvezin–Wettlaufer, *Accelerated First-Passage Dynamics in a Non-Markovian Feedback Ornstein–Uhlenbeck Process*, J Stat Phys 192:128 (2025), DOI10.1007/s10955-025-03509-7, current arXiv:2505.04489v3 https://arxiv.org/html/2505.04489v3. Eq1 lines62–77 defines zero-history feedback OU, formal analysis β<1. Their §II.3 lines132–160 explicitly identifies instability for β>1 and, after explaining deterministic dominance conditional on positive escape, says escape-time fluctuations in this omitted regime would be interesting to study (line157). We give full weak-noise limit laws for that omitted regime, one-sided with conditioning on eventual hit and defective law, and two-sided unconditional. This is not refutation of a theorem at permitted β<1. Same program as fixed and near-critical companion, not an additional named conjecture count.

Mandatory prior He WRS-P001361-v1 https://worldresearchstate.com/research/papers/WRS-P001361/v/1/ gives exact ordinary mean exponent/prefactor for fixed positive β<1, common path argument and deterministic action analysis, not credited as new here. Coghi et al. cite Krapivsky–Meerson, *Finite-time blowup of a brownian particle in a repulsive potential*, Phys Rev E 112 (2025) 024128 as inspiration at [59]; their problem is different repulsive potential finite-time explosion, not this linear empirical feedback. We treat this SDE globally finite every finite time. Classical Kummer ODE and variation of constants are standard, explicit asymptotic and passage transfer below.

## 1. Statements
Fix β>1, a=β−1>0. Let unit-noise coupled X start zero, M_t=t^-1∫_0^t X_s ds and
 dX=(-X+β M)dt+dB, X0=M0=0.
Define
 g_a(u)=u U(a+2,2,u)=Γ(a+1)^-1 ∫_0∞ e^-us s^a/(1+s)^(a+2) ds,
 A=∫_0∞g_a(u)dB_u,
 v_a=Var A=Γ(a+1)^-2 ∫_0^1∫_0^1 (1−x)^a(1−y)^a xy/(x+y−2xy) dxdy.
Here U is the Tricomi Kummer solution (integral definition below). Then v_a∈(0,∞) and A centered nondegenerate Gaussian. Joint path limit, almost surely and in every finite Lp,
 t^-a M_t→A,  t^-a X_t→βA.                         (P)

For ℓ=b/√ε, b>0 fixed, ℓ→∞ (weak noise), define τ_ℓ=inf{t:X_t>ℓ} (∞ if never) and σ_ℓ=inf{t:|X_t|>ℓ}. Under the common Brownian coupling,
 τ_ℓ/ℓ^(1/a)→ (βA)^(-1/a) if A>0, ∞ if A<0   a.s. (D)
 σ_ℓ/ℓ^(1/a)→ (β|A|)^(-1/a) a.s., and exit sign tends sign A.
In particular P(τ_ℓ<∞)→1/2. For every finite ℓ>0, in fact 1/2<P(τ_ℓ<∞)<1, so the ordinary unconditioned one-sided expected passage is infinite for every ε>0. The conditional scaled τ given finite hit and unconditional scaled σ share weak law
 T=(β|A|)^(-1/a),  P(T≤s)=2[1−Φ(1/(β√v_a s^a))], s>0.
For both conditional one-sided and unconditional two-sided, all normalized positive moments of orders p<a converge to
 (β√v_a)^(-p/a) 2^(-p/(2a)) Γ((1−p/a)/2)/√π,
and for p≥a the corresponding normalized moments tend to ∞ (extended expectation allowed, no fixed-ℓ finiteness claim for the conditional moment). This gives the complete sharp asymptotic moment scaling at fixed β>1. At a=0 the g_0 integral reduces to previously derived critical g with v=π²/8−1/2, but the polynomial escape theorem requires a>0. No moving supercritical β↓1 claim.

## 2. Exact fundamental solutions with elementary estimates

Using M'= (X−M)/t, X=M+tM', the system is equivalent on t>0 to the forced second-order equation
 t M''+(t+2)M'−aM=dot B
interpreted as first-order stochastic system in M and V=M'. We solve explicitly without assuming the source's instantaneous eigenvalue approximation implies global growth.

Set G=Γ(a+2), and define positive functions
 φ(t)=e^-t Σ_(k≥0) [(a+2)_k/(2)_k] t^k/k!,
 ψ(t)=e^-t U(a+2,2,t),
 U(a+2,2,t)=G^-1∫_0∞e^-ts [s/(1+s)]^(a+1) ds.
Both solve t y''+(t+2)y'−a y=0. Indeed y=e^-t z transforms into Kummer t z''+(2−t)z'−(a+2)z=0. The series solves by coefficient recursion, the integral solves by differentiating and integration by parts (boundary e^-ts s^(a+2)(1+s)^(-a) vanishes at zero and infinity; alternatively standard Kummer integral). For detail, with h(s)=s^{a+1}(1+s)^(-a−1), derivative of s(1+s)h(s) is [2s+a+2]h(s); then ∫e^-ts[t(s²+s)−(2s+a+2)]h(s) ds=0, precisely transformed equation. Both differentiation and by parts valid t>0. At zero φ(0)=1, derivative finite, and ψ(t)~1/(Gt), ψ'(t)~−1/(Gt²), by scaling y=ts in U and its derivative using h(s)→1, dominated convergence. The Wronskian W=φψ'−φ'ψ therefore solves W'=−(1+2/t)W and exactly
 W(t)=−e^-t/(Gt²).                              (W)

As t→∞,
 φ(t)~t^a/G,  tφ'(t)~a t^a/G,
 U(a+2,2,t)~t^-a−2, U'(a+2,2,t)~−(a+2)t^-a−3.
For φ write r_k=(a+2)_k/(2)_k = Γ(k+a+2)/(G Γ(k+2)) and φ=E r_K for K∼Poisson(t). Gamma quotient r_k∼k^a/G, bounded comparably by (k+1)^a on all k. Poisson concentration at K/t→1 plus exponential tail and polynomial moment bounds implies expected ratio→1/G; differentiate Poisson series to get φ'=E(r_(K+1)−r_K)=a E[r_K/(K+2)] and analogous asymptotic. The latter also valid a<1 where the power negative since low K has exponentially small probability and function bounded there. This proves global bounds φ(t),|φ+tφ'|≤C(1+t)^a for t≥1. For U and U' use integral scaling s=y/t, factor t^-a−2 and t^-a−3, dominated by e^-y y^{a+1} and e^-y y^{a+2}; obtain above constants. Hence for t≥1,
 |ψ(t)|≤C e^-t t^-a−2, |ψ+tψ'|≤C e^-t t^-a−1.    (A)
Also g_a(t)=t U≤C t^-a−1 for large t, bounded near0 by 1/G. Its alternate Laplace integral follows integrating by parts derivative h'(s)=(a+1)s^a/(1+s)^(a+2), so g_a>0 and L² integrable. Tonelli square Laplace product and substitutions x=1/(1+s), y=1/(1+t) give displayed v_a integral. The Gaussian coefficient variance is strictly positive.

## 3. Stochastic variation of constants and global limits

Define martingales I_1(t)=∫_0^t u U(a+2,2,u)dB_u, I_2(t)=∫_0^t u e^u φ(u)dB_u. The exact solution from zero is
 M_t=G[φ(t) I_1(t)−ψ(t) I_2(t)],
 X_t=G[(φ(t)+tφ'(t)) I_1(t)−(ψ(t)+tψ'(t))I_2(t)].      (F)
To verify rigorously on t>0, noise terms in dM cancel identically because φ tU=ψ t e^t φ; hence M' =G(φ'I1−ψ'I2), X=M+tM'. For dM', the martingale coefficient is Gt e^t(φ'ψ−ψ'φ)=−Gt e^t W=1/t by (W), and drift follows ODE. This gives dX=(aM−tM')dt+dB=(−X+βM)dt+dB and tM'=X−M. Near0 I1 has bounded kernel and tends0 continuously; I2 quadratic variation O(t³), hence by Brownian deterministic clock and small time LIL, I2=o(t) a.s. Since ψ,ψ+tψ'=O(1/t) near0 from above, M,X→0 a.s.; all equations extend in integral form from zero, and d(tM)=Xdt gives empirical mean. Existence and uniqueness of original continuous zero-start solution also follow mild Volterra Picard iteration (averaging bounded by running sup, factorial bounds on fixed finite interval), so formula is the intended causal process. No genuine singularity at startup or explosive finite time.

I1(t)→A almost surely and all finite Lp by finite deterministic quadratic variation. Moreover for integer n≥1, for p≥2,
 ||sup_[n,n+1]|I1(t)−A|||_p≤C√p n^-a−1/2,
because tail variance ∫_n∞g_a²≤C n^-2a−1, plus Doob or Brownian sup on unit-interval increment. I2 variance through n+1 ≤C e^{2(n+1)}(n+1)^{2a+2}, so its entire [n,n+1] sup Lp at most C√p e^{n+1}(n+1)^{a+1}, using Brownian deterministic clock and reflection. By (A) the I2 contribution in X has uniform unit sup Lp≤C√p (in M even smaller O(1/n)). Hence with deterministic c0(t)=G(φ+tφ')~βt^a,
 X_t=c0(t) A+G_t,       ||sup_[n,n+1]|G_t|||_p≤C√p       (S)
for n≥1, all p≥2, constants fixed β. Similarly M_t=Gφ(t)A+remainder with same or smaller bound. Markov with integer p>1/a gives summable P(sup |remainder|>η n^a); intersect countably η>0 to obtain a.s. remainders o(t^a) over all continuous time. Uniform Lp bound gives same Lp convergence for all finite p>0. This establishes (P) rigorous enough to invert actual first passage. Alternatively Gaussian optimized tails are summable even faster. We will also use their implication P(unit sup |G|>h)≤Ce^-ch².

For moment proofs regress exactly on A: c(t)=Cov(X_t,A)/v_a, R_t=X_t−c(t)A. R independent of A as continuous Gaussian process (finite-dimensional independence plus rational-time path sigma field). From (S), c(t)−c0(t)=Cov(G_t,A)/v_a bounded for t≥1, so c(t)~βt^a and eventually c(t)≥c_* t^a. R has the same uniform unit-interval bound C√p, since deterministic bounded coefficient times Gaussian A. Also c(t)>0 for every t>0: use original mild X=O+βKX with K positive Volterra averaging convolution and β>0; Picard series yields strictly positive stochastic kernel on 0<u<t, starting with O positive kernel. A has strictly positive g_a, so covariance positive. c continuous by Gaussian mean-square continuity (or exact formula), c0 of residual unrelated symbol.

## 4. Defective and two-sided path limits, nontrivial eventual hit probability

Almost surely A≠0. If A>0 then X_t→+∞; for every small η>0 and all large t,
 (βA−η)t^a≤X_t≤(βA+η)t^a.
Earlier compact-time sup finite. For sufficiently large ℓ the first crossing occurs after that compact interval and is between (ℓ/(βA+η))^(1/a) and (ℓ/(βA−η))^(1/a), with negligible strict equality handled by continuous path or tiny change of η. Let η↓0 gives scaled positive inverse Gaussian path limit. If A<0, X_t→−∞ and sup_{t≥0} X_t finite by continuity and asymptotic over all t, not merely integer times. Thus τ_ℓ=∞ for all sufficiently large ℓ on that path. Therefore indicators 1_{τℓ<∞}→1_{A>0} almost surely and probability→1/2. Applying identical bound to |X_t| yields two-sided inverse |A| limit and sign tends sign A. This also shows actual finite two-sided passage a.s. every ℓ>0. Brownian oscillations at finite hits (locally bounded drift on every path, strong Markov B) make strict crossing and hitting equivalent.

For every fixed ℓ>0, positive-hit probability exceeds 1/2: on A>0 success certain, and any t>0 has nondegenerate joint (X_t,A) since X_t uses only B up to t and A has independent future stochastic integral with positive variance, while X_t nondegenerate. Thus Gaussian P(X_t>ℓ,A<0)>0. On the other hand failure also has positive probability: independently of A, R continuous R0=0, and R_t/c(t) bounded above for large t almost surely by unit Gaussian tail and Borel–Cantelli (indeed R_t/t^a→0). For a given R path choose small δ so R_t<ℓ on [0,δ], and on [δ,∞), c(t)>0 continuous and asymptotic βt^a, hence L_R=max(0,sup_{t≥δ}(R_t−ℓ)/c(t)) finite measurable (equivalently threshold inf over rational times with R_t>ℓ). Then A<−L_R ensures X_t≤ℓ for all t, including near0 where A negative and c≥0. Conditional probability Φ(−L_R/√v_a)>0, integrate over R. Thus actual one-sided waiting has positive mass∞ for every ℓ>0, not only asymptotically, unconditioned expectation infinite.

From a.s. limits and dominated convergence of bounded continuous tests times hit indicator, conditional one-sided scaled law given finite hit is inverse positive A conditioned A>0, same as inverse |A|. Two-sided unconditioned law same. CDF explicit as stated, with symmetry of A. Source's conditioning on X_T positive is not used as identical to hitting conditioning; actual eventual-hit and two-sided regimes are the natural escape-time laws.

## 5. Sharp asymptotic moment transfer
Weak law alone insufficient. We prove uniform upper tails for conditioned finite passage and two-sided passage. Take t large enough c(t)≥c_*t^a. On A>0 and τℓ>t, X_t≤ℓ, so A∈(0,(ℓ+|R_t|)/(c_*t^a)]. Conditional on R_t, A has centered Gaussian density bounded by C and independent. Therefore
 P(τℓ>t,A>0)≤C(ℓ+1)t^-a
using uniform E|R_t|≤C. On A<0 and t<τℓ<∞, later hit at some s≥t requires |A|≤c_*^-1 sup_{s≥t}|R_s|/s^a. Since R independent A, bounded Gaussian density gives
 P(t<τℓ<∞,A<0)≤C E sup_{s≥t}|R_s|/s^a
 ≤C t^-a sqrt(log(e+t)).                          (T)
The last inequality follows split into dyadic intervals [2^k t,2^{k+1}t], each has O(2^k t) unit intervals, union Gaussian tails give expected sup ≤C√log(e+2^k t). Multiply each by (2^k t)^-a and upper bound sup by sum, converges to stated. No conditional survival independence assumption. For two-sided survival σℓ>t, |X_t|≤ℓ outright, Gaussian conditional A interval gives ≤C(ℓ+1)t^-a.

Set t=ℓ^(1/a)r, ℓ≥1 and r≥r0 large enough. For τ conditional on finite hit divide combined bounds by P(hit)≥1/2; first term ≤C r^-a, second ≤C ℓ^-1 r^-a √log(e+ℓ^(1/a)r)≤C_η r^{-a+η} uniformly ℓ≥1 for every η>0. Two-sided has same/better bound. Thus for p<a choose η<a−p, scaled p tails uniformly integrable. Weak convergence established above yields exact limiting p moments; half-normal negative-power integral is E|Z|^-p/a=2^-p/(2a)Γ((1−p/a)/2)/√π for Z standard Gaussian, valid precisely p<a. For p≥a the weak-limit moment is infinite; bounded continuous truncated moment convergence and monotone exhaustion imply normalized expectations→∞, allowing actual values∞. We do not infer finite or infinite fixed-ℓ conditional moments at these larger p from weak law.

## 6. Scope and priority
Primary exact source current HTML §II.3 line157 explicitly proposes studying fluctuations for β>1 omitted from Eq1's focused parameter range. Its reference [59] Krapivsky–Meerson is analogy, not identical empirical feedback problem (nonlinear repulsive finite-time blowup). Classical special functions, Poisson asymptotic/gamma ratios, stochastic variation of constants and Gaussian regression are known tools. Standard unstable linear diffusion escape asymptotics for time-homogeneous exponential drifts are also distinct, not claimed new. This result is fixed β>1, exact in weak-noise scaling and conditional moment threshold. Earlier fixed-subcritical He WRS-P001361 credited in antecedents, no supercritical fluct theorem in his stated fixed-subcritical result. Conventional targeted searches for Coghi–Duvezin–Wettlaufer supercritical feedback escape fluctuations, empirical feedback polynomial growth, Kummer and inverse half-normal exit found source and unrelated OU works not matching. Direct live WRS text 13,878 PDF versions/100,792 pages: 'feedback Ornstein supercritical', 'Coghi Duvezin Kummer', 'empirical feedback polynomial escape' all zero; 'feedback Ornstein inverse Gaussian' returned WRS-P000005 Wigner entropy and WRS-P003909 dephasing, unrelated. Additional Diderot/Luminary live refresh recommended. Novelty provisional, no external acceptance. No public edits. No claim actual finite-time blowup, moving β>1, or general nonlinear memory.