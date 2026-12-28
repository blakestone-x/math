# True first passage of the empirical-feedback OU model: all fixed β<1, exact law and all moments

28 December 2026. Two independent internal cold mathematical/source audits passed. **Mandatory prior** Zixuan He WRS-P001361-v1 (Dec 1, 2026), *Action-time transitions and the true mean exit under empirical feedback*, https://worldresearchstate.com/research/papers/WRS-P001361/v/1/, Thm4 §6 and Appendix B: already proves exactly the ordinary OU mean exponent **and prefactor** for every fixed positive 0<β<1 using common-path late feedback estimates and a survival-integral comparison. This manuscript is an extension to all fixed negative feedback (no lower bound on β), the full standardized distribution, and every positive moment, with a stationary killed-spectrum proof of the reference all-moment result. No first positive-β mean correction or first common-path mechanism.

## 1. Source and statement

Francesco Coghi, Romain Duvezin, and John S. Wettlaufer, *Accelerated First-Passage Dynamics in a Non-Markovian Feedback Ornstein–Uhlenbeck Process*, J Stat Phys 192:128 (2025), DOI10.1007/s10955-025-03509-7, latest arXiv:2505.04489v3, https://arxiv.org/html/2505.04489v3, Eq (1), zero initial history:
  dX_t^ε = (−X_t^ε+β M_t^ε)dt+√ε dB_t,
  M_t^ε=t^-1∫_0^t X_s^ε ds, X_0^ε=M_0^ε=0, β<1.
The source §III Eq (24)–(25) defines one-sided actual first passage to b=x_f>0; Eq (39)–(41) and line278, §IV.3 lines411–416 distinguish optimal controlled hit time but interpret optimized finite-time action U as mean waiting exponent. The previously known positive-β disproof by He is explicitly credited, including his proof of strict reduced controlled action U<b², exact transitions and the separate negative-feedback action plateau. A. Aleksian, A. Kurtzmann and J. Tugaut, *Exit-problem for a class of non-Markov processes with path dependency*, arXiv:2306.08706v2 (2025), Thm1.1, already gives under its hypotheses the bounded-domain exit log-scale in probability and exit location; He explains the positive-feedback specialization already transfers logarithmic scale in probability to the one-sided event and disproves smaller mean-exponent via lower bound. Source acknowledges (its Eq20) this probability-scale result but suggests a reduced mean waiting barrier contrary to He. We do not take an expectation from probability convergence alone.

**Theorem.** For every fixed real β<1, every b>0, and τ_ε=inf{t≥0:X_t^ε>b} (equivalently first hit of b almost surely), put
             m_ε=√(πε)/b · exp(b²/ε).
Then τ_ε/m_ε⇒Exp(1), and for **every p>0**
             E τ_ε^p ∼ Γ(1+p) m_ε^p.
Hence true mean and all positive moment limits, including standardized variance and exponential waiting law, have no fixed-β feedback dependence at leading scale or prefactor. For positive β mean part is He prior, not new. For negative β ordinary action is He prior, but all waiting-time prefactors/law are not stated by his theorem (he explicitly excludes negative mean). Valid for arbitrary fixed β<1, not β varying with ε, β=1, nonzero deterministic history, repeated reset protocol, two-sided exit (different prefactor), or nonlinear feedback. No claim that finite-time hit probabilities are unchanged; transient variance effects are real and logically distinct.

## 2. Uniform covariance and memory decay for all fixed β<1

Scale by √ε: write X,M unit-noise and threshold ℓ=b/√ε→∞. The mild equation X=O+βQ, where O_t=∫_0^t e^{-(t-s)} dB_s zero-start ordinary OU, Q_t=∫_0^t e^{-(t-s)} M_s ds, gives continuous Gaussian solution by linear Volterra Picard iteration on compact intervals; running supremum contraction after time iteration factorial bound because averaging has norm≤1. M_0=0 by continuous zero start. Local moments finite from mild equation and Brownian moments. The construction is causal linear in B, no future dependence in X. Strict upcrossing and hitting coincide since continuous path locally bounded drift and nondegenerate Brownian positive fluctuations immediately after any finite stopping hit dominate the finite variation drift (strong Markov and small-time LIL).

For 0≤β<1, Minkowski and ||O_t||₂≤1/√2 imply on each finite interval running sup norm K≤1/√2+βK, hence sup_t||X_t||₂<∞ and same for M. This is exactly the elementary positive-β prior argument.

To extend to **all β<0**, write κ=−β>0 and exploit storage in both variables. For t>0 dM=(X−M)dt/t and Itô gives
     d E[X_t² + κ t M_t²]/dt = 1−2 E X_t²−κ E M_t².
Indeed cross −2κ E XM from X cancels +2κ E XM from tM² derivative. Integrate from 0 by local moment continuity (initial storage0), giving E[X_t²+κ t M_t²]≤t, thus sup_t||M_t||₂≤κ^-1/2. Mild X=O−κQ then sup_t||X_t||₂≤1/√2+√κ. This avoids any |β|<1 restriction on negative feedback. β=0 trivial. The storage identity is akin to He's deterministic negative-action proof; its stochastic uniform-norm use and distribution extension are distinct.

Let I_t=tM_t=∫_0^t X_s ds. Integrated equation gives dI_t=β I_t/t dt+dB_t−dX_t. For t≥1 multiply by t^-β, integrate and integrate by parts in X:
  M_t=t^(β−1)[ I_1+X_1+∫_1^t s^-β dB_s −β∫_1^t s^(-β−1) X_s ds ]−X_t/t.      (2)
Uniform X L² bound controls initial and finite-variation terms. For β>0 ∫_1∞ s^(-β−1) ds finite; for β<0 it grows O(t^-β), resulting O(t^-1) after exterior factor. β=0 term absent. Stochastic integral L² from ∫_1^t s^-2β ds. Consequently 
  ||M_t||₂ ≤ C [
     (1+t)^(-1/2)                      β<1/2;
     (1+t)^(-1/2)√log(e+t)              β=1/2;
     (1+t)^(β−1)                       1/2<β<1 ].
All constants fixed β. For every 0<q<min(1/2,1−β), both ||M_t||₂ and ||Q_t||₂≤C(1+t)^(-q): split Q convolution at t/2, earlier exponentially damped and later polynomial bound. (He used a similar inverse integral and decay bound for positive β; ours extends to all negative.)

Introduce stationary reference **on the same Brownian path** Y_t=O_t+e^-t ξ where ξ∼N(0,1/2) independent of B. Then Y is stationary ordinary OU, and difference D_t=X_t−Y_t=βQ_t−e^-t ξ. It is centered Gaussian. For every integer n≥0,
  sup_(n≤t≤n+1)|D_t| ≤ |β|(|Q_n|+∫_n^(n+1)|M_s|ds)+e^-n |ξ|,
by Q'=−Q+M and exponential solution. For all p≥2, Gaussian moments and integral Minkowski give
  ||sup_(n≤t≤n+1)|D_t|||_p ≤ C√p(1+n)^(-q).
Optimization of Markov bound with integer p≈c h²(1+n)^{2q} for large standardized h, enlarging prefactor for small h, yields
  P(sup_(n≤t≤n+1)|D_t|>h)≤C exp(−c h²(1+n)^{2q}).              (3)
This avoids any unproved supremum Gaussian inequality. Since q>0, union bound to infinity gives almost-sure decay of D and quantitative tail over entire future. Y has standard unit-interval Gaussian sup tails uniformly n: OU restart Y_(n+u)=e^-u(Y_n+∫_n^(n+u)e^(s−n)dB_s); Y_n Gaussian and the integral is deterministic-time-change Brownian over bounded clock, reflection gives Gaussian tail. No independence with D needed.

## 3. Stationary ordinary OU law at a high threshold

Let H_a=inf{t≥0:Y_t>a} for independent equilibrium start of stationary unit-noise OU, a→∞, with H_a=0 if Y0≥a. Classical exact mean from deterministic x<a:
  h_a(x)=2∫_x^a e^{u²}∫_(-∞)^u e^-v² dv du; h_a=0 if x≥a.
This solves (1/2)h''−x h'=−1 on x<a, zero at a. To verify natural left boundary, for x<0, h_a(x)−h_a(0)≤C(1+x²) uniformly a>0 (Gaussian tail e^{u²}∫_-∞^u e^-v²≤1/(2|u|) for u<−1). Stop OU at t∧H_a and −R, Dynkin, send R∞ using fixed-time sup moments and growth. This gives E_x(t∧H_a)=h_a(x)−E_x[h_a(Y_t)1_{H_a>t}]. Nonnegativity implies E H_a≤h_a(x); survival→0, remainder→0 by Cauchy-Schwarz and uniform fixed-start fourth moment. So exact formula. This classical formula and high-threshold h_a(0)∼√π e^{a²}/a also appear in He Appendix B.

Stationary density π(x)=e^-x²/√π. Average and use Tonelli:
  E_π H_a=(2/√π)∫_(-∞)^a e^{u²}[∫_(-∞)^u e^-v²dv]^2 du
          ∼ m(a):=√π e^{a²}/a.
The negative half integral is finite by Gaussian tail. Positive upper endpoint gives the asymptotic since inner integral→√π and ∫_0^a e^{u²}du∼e^{a²}/(2a).

For distribution and all positive moments, kill OU on (-∞,a) and work in L²(π), extending by zero for x≥a. Dirichlet form (1/2)∫|f'|²dπ, domain H¹(π) with zero trace at a and support left, selfadjoint, compact resolvent: conjugation by π^1/2 identifies −L with harmonic oscillator −(1/2)∂²+(x²−1)/2 on half-line Dirichlet, confining as x→−∞. Let eigenvalues 0<λ1(a)≤λ2(a)… and orthonormal eigenfunctions φ_i. The unrestricted unit OU spectrum 0,1,2,… is classical Hermite, or gap1 Gaussian Poincare. By zero extension min-max λ_i(a)≥i−1 for i≥2; λ1>0 since zero form means constant, prohibited by support. Survival from stationary initial law (including initial atom0 of H) is
  P(H_a>t)=〈1, e^{−t A_a}1〉 =∑_{i≥1} c_i(a)e^{−λ_i(a)t},
where c_i=|〈1,φ_i〉|²≥0 and ∑c_i=π((−∞,a))≤1. Since E H_a→∞ and ≤1/λ1, λ1→0. Gaussian Poincare for normalized zero-extended φ1 gives 1−c1≤λ1, hence c1→1 and λ1 E H_a→1 by remaining λ_i≥1. Thus λ1(a)m(a)→1, H_a/m(a)⇒Exp(1). For every p>0 integrating positive survival expansion gives E H_a^p=Γ(1+p)∑ c_i λ_i^-p ∼Γ(1+p)m(a)^p. Also uniform survival bound P(H_a>t)≤exp(−λ1(a)t), crucial for all moments under feedback. This is an elementary spectral proof of standard OU high-threshold exponential law, not priority claim on OU itself.

## 4. Coupling on late times and expectation tails

Set threshold ℓ=b/√ε, d_ℓ=ℓ^-2, startup T_ℓ=ceil(ℓ^K), choose K>3/q. From (3),
  P(sup_{t≥T_ℓ}|D_t|>d_ℓ) ≤ ∑_(n≥T_ℓ−1) C exp(−c ℓ^-4 (1+n)^{2q})=o(1).
Indeed split half exponent at T_ℓ and bound remaining full series by a polynomial in ℓ (integral comparison scale ℓ^{2/q}). Since 2qK−4>2, even the extracted factor decays super-exponentially in log ℓ / faster than e^-c'ℓ². Early passage probability o(1): on each unit interval [n,n+1] X=Y+D, if hits ℓ then Y≥ℓ/2 or |D|≥ℓ/2; individual Gaussian sup tails O(e^-cℓ²) by stationary Y and (3). Number of intervals polynomial. Thus the good event of no early hit and uniform late |D|≤d_ℓ has probability→1.

On this event the true stopping time satisfies the pathwise sandwich
  T_ℓ + H_{ℓ−d_ℓ}^{Y}(T_ℓ) ≤ τ_X ≤ T_ℓ + H_{ℓ+d_ℓ}^{Y}(T_ℓ),
where H_a^Y(t0) is ordinary reference waiting time from t0 (0 if already above). If needed use first hitting ≥, equivalent to strict upcrossing. These inequalities are deterministic once effort and initial no-hit are fixed, and require no conditioning of the reference laws. Since Y stationary, each H_a^Y(T_ℓ) has the unconditioned law H_a of §3 (Y_T independent of future Brownian increments). T_ℓ/m(ℓ)→0 and m(ℓ±d_ℓ)/m(ℓ)→1 because ℓd_ℓ→0. As both bounding variables converge after normalization to Exp(1) and event probability→1, τ_X/m(ℓ)⇒Exp(1).

This high-probability law alone does not give any moment conclusion; we control the entire survival tail. For t≥2T_ℓ, if τ_X>t and |D|≤d_ℓ on [t/2,t], then Y has not hit ℓ+d_ℓ in that interval. Thus
  P(τ_X>t) ≤ exp(−λ1(ℓ+d_ℓ)t/2)+∑_(n≥floor(t/2)) C exp(−c ℓ^-4 (1+n)^{2q}).    (4)
First term unconditional by stationarity and spectral bound. No independence with D or conditioning on survival. For each p>0, weighted integral of second term over t≥2T_ℓ is bounded by
 C_p ∑_(n≥T_ℓ−1) (1+n)^p exp(−c ℓ^-4 (1+n)^{2q}),
by Tonelli since contributing times t≤2(n+1). Extract half exponential at T_ℓ and bound remaining sum by O(1+ℓ^{2(p+1)/q}); hence negligible even before dividing by m(ℓ)^p. This proves finite all positive moments for each sufficiently large ℓ (indeed fixed ℓ with any fixed d, choose any T; same tail bound), and for scaled tails t=m(ℓ)r≥M m(ℓ), first term ≤e^-r/4 eventually by λ1(ℓ+d_ℓ)m(ℓ)→1. Thus ∫_M∞ p r^{p−1} survival scaled tends to zero uniformly as M∞ after ℓ∞. Probability convergence and tail integrability give E(τ_X/m(ℓ))^p→∫_0∞ p r^{p−1}e^-r dr=Γ(1+p). This covers all positive fractional moments as well, and improves the mean upper bound without any inference from log-scale convergence in probability. The stationary killed-spectrum argument is useful precisely to get law and all moments rather than just mean. Substituting ℓ=b/√ε yields m(ℓ)=m_ε.

## 5. Prior gate and limitations

Direct exact source arXiv2505.04489v3 §III.1 Eq (24)–(25), lines264–280 and §IV.3 lines413–416, actual zero-history SDE and β<1 all signs verified. Direct WRS source ID exact search returned misleading zero; broader *feedback Ornstein* search located WRS-P001361-v1, current version Dec1, and direct full text checked §2, Thm3 negative action, Thm4 positive mean, Appendix B late coupling and ordinary mean/second-moment formulas. Credit his exact positive-β prefactor and common-path mechanism; no new claimed solution of his four source questions. The stochastic negative range, exponential law and all moments above are specific extensions, not in his stated mean theorem, which explicitly excludes negative feedback. Classical Aleksian–Kurtzmann–Tugaut bounded-domain probability log law directly verified arXiv2306.08706v2 and credited. Standard OU spectral asymptotics, Gaussian Poincare and Markov inequalities prior. Repo exact source ID 2505.04489 zero; ordinary recent searches including OpenRSI exact ID and author title found source and references but no additional matching all-sign/all-moment law. New result historical priority provisional; direct Diderot/Luminary and any newer related papers should be checked before release. No claim that β near1 uniformly, β=1 or feedback varying with ε is covered. No experimental or implementation assertions.

## The full feedback transition: three additional audited companions

- [Moving subcritical](Moving-Subcritical.md): exact crossover from exponential waiting-time fluctuations through Gaussian-lognormal mixing to a Gaussian logarithmic phase, with the stated moment window.
- [Fixed supercritical](Fixed-Supercritical.md): exact Gaussian escape amplitude, defective one-sided passage and inverse-half-normal conditional and two-sided scaling, with sharp conditional moment range.
- [Moving supercritical](Moving-Supercritical-LambertW.md): sharp log-log transition, Lambert W limit for the scaled log passage time and exact Gaussian eventual-hit threshold. The central proof controls the entire future, not just a finite-time hazard estimate.

Each has two separate mathematical audits; see [shared audit](Audit-Moving-and-Fixed-Hypercube.md), [subcritical](Audit-Moving-Subcritical-Energy.md), [fixed supercritical](Audit-Fixed-Supercritical-Energy.md), [moving supercritical first](Audit-Moving-Supercritical-Prior.md), and [second](Audit-Moving-Supercritical-Hypercube.md). He fixed-positive ordinary mean prior remains credited. These are extensions of the same model (not three unrelated source conjectures) and cover the precisely stated regimes only. External priority provisional; no engineering claims.

- [Moving supercritical outer windows](Moving-Supercritical-Outer-Windows.md): complete eventual-escape probability limits at both outer regimes and deterministic action-root precision for favorable escape. [Two audits](Audit-Outer-Hypercube.md), [independent review](Audit-Outer-Energy.md). No added named conjecture count.
