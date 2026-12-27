# Critical periodic cubic absorption: exact logarithmic Gaussian amplitude

Candidate companion, independently review prior and mathematics. No experimental assertions. Same research program, not an additional full conjecture count.

Source G. A. Braga, F. Furtado, J. M. Moreira, L. T. Rolla, *Renormalization Group Analysis of Nonlinear Diffusion Equations with Periodic Coefficients*, SIAM MMS1(2003)630–644, latest arXiv:0906.2206v2, https://arxiv.org/pdf/0906.2206 physical p4 Remark following Conjecture2.1 identifies cubic reaction as marginal and notes logarithmic corrections not handled efficiently by their numerical RG. Separate exact candidate main note treats all strictly irrelevant analytic Taylor terms; none of its nonlinear fixed-point proof is assumed here. Its linear Nash/Bloch tools are used and can be rederived as there. Constant-coefficient critical absorption asymptotics and Gaussian logarithmic corrections classical (e.g. Gmira–Véron, Kamin–Peletier, Bricmont–Kupiainen–Lin), no priority claimed for constant coefficient case; source acknowledges logarithmic prior. Source-specific and targeted periodic cubic absorption searches found mostly classical constant-coefficient reaction/absorption and unrelated periodic dispersion, not exact periodic theorem. Priority provisional.

## Theorem
Let a(x) smooth positive P-periodic, σ=[P^-1∫_0^P a^-1]^−1, ρ=σ/a so mean 1, dμ=ρ dx. For λ>0 let u solve
   u_t=a(x)u_xx−λu³,  u(0,x)=f(x),
where f ≥0, nonzero in L¹, bounded and ∫x² f(x) dx<∞ (measurable sufficient). Then global bounded nonnegative solution has exact uniform asymptotic
   sup_x | √(t log t) u(t,√t x) − √(2πσ√3/λ) g_σ(x) |→0,               (1)
where g_σ(x)=(4πσ)^−1/2 e^(-x²/(4σ)). Its actual weighted mass M(t)=∫u(t)dμ satisfies
   M(t)√log t→ √(2πσ√3/λ).                                          (2)
No smallness assumption for this dissipative sign. No positive-reaction, sign-changing or derivative-marginal conclusion.

## 1. Linear inputs and elementary global estimates
L=a∂xx symmetric nonpositive on L²(ρ dx) with form σ∫|u'|². Markov conservative semigroup S and Nash bounds ||S(t)||_{1→∞}≤Ct^-1/2. Its heat kernel relative to μ satisfies uniform leading local limit
   sup_{x,y}|√t p_t(x,y)−g_σ((x−y)/√t)|→0.                            (3)
This follows by the direct one-dimensional Floquet argument in main Conj2.1 proof, §3: fiber B(ξ)=−a(D+iξ)², simple λ(ξ)=σξ²+O(|ξ|³), cell eigenfunction converges uniformly to 1/√P, reconstruction P dξ/(2π), g_σ from dominated Gaussian low branch, other branches uniformly exponentially small. No nonlinear hypothesis.

Standard bounded semilinear comparison yields global nonnegative u with u(t)≤S(t−s)u(s) for t≥s≥0 (positive solution for t>0 by comparison to e^(-λ||f||∞²t)S(t)f). Mild equation u(t)=S(t−s)u(s)−λ∫_s^t S(t−r)u(r)^3 dr. Bounded data may be obtained by regularization or local semigroup fixed point and comparison; reaction locally Lipschitz and uniform ||u||∞≤||f||∞ gives global. For t>0 classical regularity. Since S conserves μ integral, M positive nonincreasing absolutely continuous,
   M'(t)=−λ∫u(t)^3 dμ.
In particular total spacetime absorbed mass λ∫u³≤M(0), and
   ||u(t)||∞≤ C t^-1/2 M(t/2),   t>0.                                (4)
Also E2(t)=∫ x²u(t,x)dμ finite and satisfies
   E2(t)≤E2(0)+C∫_0^t M(r)dr.                                       (5)
For rigor test weak equation against bounded nonnegative smooth φ_R=x²/(1+x²/R²), φ_R↑x², φ_R'' uniformly bounded above, Lφ_R=a φ_R''. Bounded derivatives and mass permit testing via an additional large spatial cutoff, sending it to infinity (all derivative errors bounded and vanish pointwise, integrate finite mass over compact time). Absorption has nonpositive contribution. Integrate the inequality, monotone convergence R→∞ gives (5), so no unexplained moment boundary terms.

## 2. Eventual mass zero and slow variation
First show uniform unnormalized Gaussian limit √t u(t,√t x)→M_∞g_σ(x) as t→∞. Initial linear step by (3) and dominated convergence for f∈L¹. Source integral over r≤t/2 similarly converges to total absorbed mass times g_σ, by domination C||u(r)^3||_1, integrable. Late integral r∈[t/2,(1−ε)t] for fixed ε∈(0,1/2) has scaled sup ≤C ε^-1/2∫_{t/2}^∞||u³||_1→0. Last r∈[(1−ε)t,t] has scaled sup ≤ √t εt max_{r≥t/2}||u(r)||∞³≤Cε via (4) and M≤M(0). Let ε→0. Thus coefficient M(0)−λ∫_0∞∫u³=M_∞. This late-split argument does not presume a strictly irrelevant decay rate.

If M_∞>0, uniform profile on any fixed finite x interval with g_σ bounded below gives u(t,x)≥c/√t for |x|≤√t for all large t. Density ρ bounded below, ∫u³≥c'/t; contradict total finite absorption. Hence M(t)↓0.

Mass equation and (4) give
   0≤−d/dt log M(t) ≤ C t^-1 M(t/2)^2.
On [t/2,t], integrate and bound by C log2 M(t/4)^2→0, so M(t/2)/M(t)→1. By monotonicity and finite dyadic iteration, M(ct)/M(t)→1 for every fixed c>0. In particular slowly varying and for each δ0∈(0,1), choose T0 so M(t/2)≤2^δ0 M(t) when t≥T0. Iteration gives for sufficiently large t, M(t)≥c t^-δ0 and tM(t)→∞. Also dyadic split of ∫_0^t M(s)ds bounds it by C t M(t): on dyadic interval [t/2^{j+1},t/2^j] above T0 ratio ≤2^{δ0(j+1)}, length t/2^{j+1}; sum converges, and residual fixed interval integral negligible compared to tM(t). Thus from (5),
   E2(t)≤C t M(t) for large t.                                      (6)

## 3. Gaussian profile at the true mass scale
Let δ∈(0,1/2). Restart at s=δt. By (3) uniformly in all source and target positions, 
   (√t/M(t)) S((1−δ)t)u(δt)(√t x)
differs by o(1), uniform x for this fixed δ, from
  (M(δt)/M(t)) ∫ (1−δ)^−1/2 
       g_σ((x−y/√t)/√(1−δ)) u(δt,y)dμ(y)/M(δt).
Here M(δt)/M(t)→1. Probability measure in integral has E[|y|/√t]≤C√δ by (6). Gaussian bounded Lipschitz, dilation factors uniformly bounded for δ<1/2, so integral differs uniformly from g_σ(x) by ≤C√δ+o_δ(1), using uniform continuity in dilation of Gaussian on R. The late absorption correction obeys
   (√t/M(t)) λ∫_δt^t ||u(r)||∞³ dr
      ≤ C δ^-1/2 M(δt/2)^3/M(t)→0
for fixed δ, by slow variation and M→0. Sending t→∞ then δ↓0 yields
   sup_x | v_t(x)−g_σ(x)|→0,  v_t(x)=√t u(t,√t x)/M(t).                (7)
We also have ∫v_t(x)ρ(√t x)dx=1 exactly and ∫x² v_t(x)ρ(√t x)dx≤C by (6). Thus weighted tails uniformly small, and v_t uniformly bounded by (4) and slow variation. Consequently
   ∫v_t(x)^3 ρ(√t x)dx→∫g_σ³ dx=1/(4πσ√3).                           (8)
Indeed on compact x use uniform convergence and bounded ρ; tails of v_t³ controlled by uniform squared sup times mass tail O(R^-2), Gaussian tail integrable. Periodic averaging ρ(√t x) weakly to its mean1 (direct Riemann sums on compact continuous functions then tails) gives limit of Gaussian integral. No pointwise oscillatory density convergence claimed.

Convert (8):
   ∫u(t,x)^3 dμ(x) = t^-1 M(t)^3 [1/(4πσ√3)+o(1)].
Hence differentiating positive M,
   d(M(t)^−2)/dt =2λ t^-1[1/(4πσ√3)+o(1)].
Integrate; the o(1) average weighted by dr/r is o(log t). Thus M(t)^−2/log t→λ/(2πσ√3), proving (2), and multiply (7) by M(t)√log t to obtain (1). Exact amplitude independent of initial positive mass, determined solely by harmonic-mean diffusion and absorption strength.

This is a distinct critical-logarithmic companion to source marginal comment, not a full classification of marginal/relevant nonlinearities. Constant coefficient formula is classical, no novelty for it. Need independent audit and final direct prior check.
