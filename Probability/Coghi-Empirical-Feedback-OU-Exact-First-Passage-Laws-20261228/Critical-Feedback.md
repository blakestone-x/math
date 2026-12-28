# Critical empirical feedback OU: exact heavy tail, moment threshold, and weak-noise logarithmic Gaussian law

28 December 2026. Two independent internal cold mathematical/source audits passed. The critical boundary β=1 is excluded by the source's Eq(1) printed range; this is a distinct exact extension of the mathematical model, not an alleged disproof at an allowed parameter. No empirical or engineering claims.

## 1. Source and theorem

Coghi–Duvezin–Wettlaufer, *Accelerated First-Passage Dynamics in a Non-Markovian Feedback Ornstein–Uhlenbeck Process*, J Stat Phys 192:128 (2025), DOI10.1007/s10955-025-03509-7, latest arXiv:2505.04489v3 https://arxiv.org/html/2505.04489v3, lines62–77. Eq(1) is dX^ε=(-X^ε+βM^ε)dt+√ε dB, M^ε=t^-1∫_0^t X^ε, zero initial history. Eq(1) restricts β<1; critical β=1 is natural flat-background boundary of this same model. One-sided threshold b>0, ε>0. Scale X=X^ε/√ε, M=M^ε/√ε, ℓ=b/√ε. Let τ=inf{t≥0:X_t>ℓ}.

Set
  g(u)=u e^u ∫_u^∞ e^-s s^-2 ds = ∫_0^∞ e^-ut/(1+t)^2 dt,
  v=∫_0^∞ g(u)^2du = ∫_0^1∫_0^1 xy/(x+y−2xy) dxdy,
  γ=1/(2v).
The integral v=π²/8−1/2 by the [exact variance addendum](Critical-Variance.md), hence γ=4/(π²−4)≈0.6815. Write Φ for standard Gaussian CDF. Let r_T be the large solution of T r_T e^(-r_T²)/√π=1 (unique >1 for all sufficiently large T). In particular r_T²=log T+0.5 log log T−0.5 log π+o(1).

**Theorem (exact critical heavy tail).** At β=1, every fixed b,ε>0 gives τ<∞ a.s. and
  P(τ>T) ∼ Γ(1+γ) Φ((ℓ−r_T)/√v).                     (1)
Thus the survival tail varies regularly with index −γ, including explicitly
  P(τ>T) ∼ C_ℓ T^-γ (log T)^(-γ/2−1/2) exp(ℓ√log T/v),
  C_ℓ=Γ(1+γ) √(v/(2π)) π^(γ/2) exp(−ℓ²/(2v)).
Consequently E τ^p<∞ exactly when 0<p<γ, and Eτ^p=∞ for every p≥γ, in particular the mean is infinite at every positive noise strength. At fixed b>0 as ε↓0, under common unit-noise coupling,
  (log τ−ℓ²)/(2ℓ) → −M∞ in probability,    M∞~N(0,v). (2)
Hence a logarithmically Gaussian first-passage fluctuation of order 1/√ε around exponent b²/ε coexists with an infinite annealed mean. No claim for β>1, moving β, two-sided threshold, resetting, or ℓ=0. All asymptotics (1) pointwise for every fixed ℓ>0, not uniform joint limit in ℓ,T.

Priority: Zixuan He WRS-P001361-v1, Dec 1 2026 https://worldresearchstate.com/research/papers/WRS-P001361/v/1/, direct previously inspected in parent subcritical note, already proves corrected ordinary mean exponent/prefactor for 0<β<1 and common-path memory decay mechanism, finite-time action transition and negative plateau. No first subcritical correction or first OU reduction claim; He fixed positive-subcritical theorem does not include β=1. Ordinary stationary high-level OU extremes and the Gumbel law are classical; below gives the elementary killed spectral reconstruction needed for uniform left tail. New substance is critical frozen random mean plus exact annealed mixture, moment threshold, and weak-noise log law. Direct current source v3 checked, indexed exact ID and “critical empirical feedback OU first-passage” searches surfaced original paper only, including publisher Eq(1) confirmed β<1. Earlier direct WRS broad prior gate located He; no critical match there in inspected theorem. Direct current WRS broad source/critical/negative aliases found only He’s prior fixed positive β mean and deterministic negative action results; Diderot and Luminary had no relevant matches, indexed Physics Commons broad queries found source mirrors only. External novelty remains provisional; not a complete full-text corpus certification.

## 2. Critical Gaussian decomposition

Put Z=X−M. For t>0,
  dZ=−(1+1/t)Zdt+dB, dM=Zdt/t.
Solving from zero gives Z_t=e^-t/t ∫_0^t s e^s dB_s and M_t=∫_0^t Z_s ds/s. Integrals at zero well defined: E Z_s²≤s/3 (use kernel ≤s'/s), hence Minkowski ∫_0^t ||Z_s||₂ ds/s≤C√t; absolute pathwise integrability follows expectation. Also Z_t→0 continuously at zero by integration by parts against Brownian (t^-1 times ∫s e^s dB bounded by C sup_{s≤t}|B_s|), M_t→0 a.s. Formula X=Z+M solves original equation, and solving the linear difference equation gives uniqueness with continuous zero start.

For t≥s>0, Cov(Z_s,Z_t)=(s/t)e^{-(t−s)} E Z_s² and E Z_s²≤1/2. Consequently Var(∫_t^T Z_s ds/s)≤C/t uniformly T≥t≥1 by integrating the covariance on the triangular region and using 1/u≤1/s for u≥s. Thus M_t converges in L² to M∞; stochastic Fubini on finite t (kernel integrability at zero as above) gives M_t=∫_0^t [u e^u ∫_u^t e^-s s^-2 ds]dB_u. Nonnegative kernel monotone to g, and dominated convergence in L² (g(u)≤min(1,1/u)) gives M∞=∫_0∞g dB. The v identity follows Tonelli in Laplace representation, substitution x=1/(1+t), y=1/(1+s). Weighted Jensen with probability density 4xy on unit square gives v≥(1/4)/(E[x+y−2xy])=(1/4)/(4/9)=9/16. Bound g ensures finite v. No closed form required.

Take independent ξ~N(0,1/2); stationary reference Y_t=e^-t ξ+∫_0^t e^{-(t−s)}dB_s. Then
   X_t=M∞+Y_t+E_t, E_t=(M_t−M∞)+(Z_t−Y_t).
For t≥1, ||Z_t−Y_t||₂≤C/t by integral kernel difference (t−s)e^{-(t−s)}/t plus e^-t ξ; ||M_t−M∞||₂≤C/√t. On each [n,n+1], n≥1, Δ=Z−Y solves Δ'=−Δ−Z/t, while M increment is ∫Z/t. Thus for p≥2,
  ||sup_[n,n+1]|E_t|||_p ≤ C √p /√n.                    (3)
This follows from pointwise Gaussian moments, Minkowski for ∫|Z|, and initial E_n. Optimizing p in Markov's inequality gives P(sup|E|>h)≤C exp(−c n h²), enlarging constant for small nh². Therefore
  P(sup_{t≥U}|E_t|>h)≤C (1+h^-2)exp(−c' U h²)         (4)
for U≥2, 0<h≤1. Also M_t→M∞ a.s. by integer Gaussian tail summability, unit increments and continuity; E_t→0 a.s. likewise. For X uniform unit sup Gaussian tails, on n≥1 use X_t=Z_t+M_t with uniform pointwise norms and Z stochastic OU equation with bounded coefficient <2, M increments ∫Z/t. On [0,1] use explicit Brownian formula and Minkowski ∫||Z_s||_p/s≤C√p. Thus ||sup_[n,n+1]|X|||_p≤C√p all n≥0.

Define a_t=Cov(X_t,M∞)/v (a_0=0), and centered Gaussian residual R_t=X_t−a_t M∞. Continuous process R independent of M∞ (zero covariance for every t, Gaussian finite-dimensional vectors and rational-time generated path). For each t>0, a_t>0: stochastic kernel for X_t=Z_t+M_t is strictly positive on 0<u<t, and g(u)>0. From decomposition and Cov(Y_t,M∞)=∫_0^t e^{-(t−u)}g(u)du=O(1/t) (split u<t/2) we have a_t=1+O(t^-1/2). Hence a_t bounded and inf_[δ,∞)a_t>0 for every δ>0. R_t−Y_t=E_t+(1−a_t)M∞; (3) and (4) also hold with E replaced by R−Y, because |1−a_t|≤C/√n and M∞ Gaussian. R has uniform unit-interval Gaussian sup tails, including first interval, from X bound and bounded a_t. No independence of Y and M∞ is assumed anywhere; only R independent M∞.

## 3. Stationary high-level OU maximum, uniform tails

Recall ordinary OU generator 1/2 f''−x f', invariant π(dx)=π_math^-1/2 e^-x²dx. H_q=inf{t≥0:Y_t>q}. For high q, m(q)=E_π H_q∼√π_math e^{q²}/q, more precisely mean from x<q equals 2∫_x^q e^{u²}∫_-∞^u e^-z² dz du. This is solution by integrating generator ODE with natural lower endpoint (bounded truncation and monotone convergence); integrating π establishes the stated endpoint asymptotic. Standard self-adjoint Dirichlet kill on (-∞,q) has compact resolvent, eigenvalues 0<λ_1(q)<λ_2(q)≤..., λ_2≥1 by full-line OU minmax on zero extensions. λ_1→0 by smooth cutoff test near q with Gaussian small energy. Principal normalized positive ψ_1 has ||ψ_1||₂=1, projection weight w_1=(∫ψ_1 dπ)^2≥1−λ_1 via full-line Gaussian Poincare gap1; hence w_1→1. Stationary survival P(H_q>t)=Σ w_j e^-λ_j t, Σ w_j=π((-∞,q))≤1, so ≤exp(−λ_1(q)t). Integrating gives m(q)=w_1/λ_1+O(1), hence
  λ_1(q)∼q e^-q²/√π_math.                             (5)
This classical reference mechanism also proved in companion fixed-subcritical manuscript. For stationary maximum V_H=sup_[0,H] Y and H=T−U with U=o(T), (5) gives
  W_T=2r_T(V_H−r_T) ⇒ G,  P(G≤x)=exp(−e^-x).           (6)
Indeed set q=r+x/(2r), λ(q)H→e^-x, other spectral mass→0. Moreover uniform for 0≤x≤r², threshold q=r−x/(2r)≥r/2 and (5) gives
  P(W_T≤−x)≤exp(−c e^{3x/4}),                         (7)
for large T since r²−q²=x−x²/(4r²)≥3x/4 and q/r≥1/2. For x≥r² this probability bounded by exp(−c e^{3r²/4}) via monotonicity. These are uniform relative-tail controls, not merely weak convergence.

## 4. Exact critical annealed tail

Fix ℓ>0, abbreviate r=r_T and p_T=Φ((ℓ−r)/√v). Choose startup U=(log T)^5 and h=r^-2; (4) for R−Y gives failure o(T^-A) every fixed A>0, thus o(p_T), since r²~log T. Let V_R=sup_[U,T] R, V_Y=sup_[U,T]Y, with stationary V_Y law in §3 for H=T−U. Marginally |V_R−V_Y|≤h except failure. R independent M∞; V_Y need not be. Take fixed C>2 and truncate |M∞|≤Cr, whose complementary probability o(p_T) by Gaussian tails. On this event |(a_t−1)M∞|≤C' r/√U=o(h) for all t≥U. Therefore exact sandwich for late survival (any issue of equality at boundary immaterial by continuous Gaussian or strict thresholds):
  E Φ((ℓ−V_R−h)/√v)−o(p_T)
  ≤ P(X_t≤ℓ all U≤t≤T)
  ≤ E Φ((ℓ−V_R+h)/√v)+o(p_T).
Comparing V_R to V_Y in marginal expectations, shifts ±2h suffice, error o(p_T). For any |δ_T|≤2h we now show
  E Φ((ℓ−V_Y+δ_T)/√v)/p_T → Γ(1+γ).                 (8)
When W_T=x lies in compact range, Gaussian Mills ratio yields ratio →exp(−γ x) uniformly (rδ_T→0). For x≥0 ratio bounded by 2 for large T, and tightness controls positive tail. For −r²≤x≤0 ratio bounded by C exp(C|x|). To see it, derivative of log Φ(y) is inverse Mills ratio, bounded by C(1+|y|) for y≤0 and constant for y≥0. As x decreases argument increases, derivative with respect to argument never exceeds C r (all arguments at least (ℓ−r−2h)/√v); argument increment |x|/(2r√v)+O(h), giving stated bound. Uniform (7) and integration by parts give negligible contribution from x<−K in this range as K→∞; below −r² ratio≤p_T^-1, and double-exponential bound makes expectation negligible. Weak (6) thus integrates to E e^-γG=∫_0∞z^γ e^-z dz=Γ(1+γ) since e^-G is Exp1. This proves exact late survival equivalent and upper bound (1).

For the lower including startup, fix K>0 and restrict to M∞=m=ℓ−r+x/(2r), −K≤x≤K. Uniformly on these m, conditional process is R_t+a_t m. Early threshold on t∈[0,1] is ℓ+|m|a_t; probability of crossing tends0 uniformly: for every continuous sample R with R_0=0 choose a small δ such that sup_[0,δ]|R|<ℓ (and a_t≥0), then inf_[δ,1]a_t>0 and finite R supremum makes crossing impossible eventually as |m|→∞. Dominated convergence. On [1,U], a_t≥c>0, threshold ≥c'r; the uniform unit Gaussian sup bound and polylog U give O(U exp(−c'' r²))=o(1), regardless constant c''. Thus early failure conditional uniformly o(1). Its unconditional probability on the restricted m window is o(p_T), because Gaussian density under change m=ℓ−r+x/(2r) divided by p_T converges uniformly there to γ e^{γ x} dx (Mills ratio). On that window, late threshold uniformly equals r−x/(2r)+o(1/r); comparison R to Y and (6) implies conditional late survival→exp(−e^x) uniformly in x∈[-K,K] by monotonicity/continuity. Lower normalized full survival ≥∫_-K^K γ e^{γ x} exp(−e^x) dx+o(1) after subtracting early failure. Let K→∞: substitution z=e^x gives γ Γ(γ)=Γ(1+γ). Match upper. This proof addresses original process starting from zero, not a stationary mixture assumed at time zero.

Mills formula and r asymptotic give explicit coefficient in §1, since exp(−γ r²)=T^-γ r^-γ π_math^(γ/2) via defining equation, exp(ℓ r/v)~exp(ℓ√logT/v), 1/(r−ℓ)~1/√logT. Integrating p T^{p−1} survival gives finite p<γ and infinite p>γ by power comparison. At p=γ, u=log T produces integral proportional to ∫u^{-(γ+1)/2} exp(ℓ√u/v)du, divergent since ℓ>0. Tail→0 proves a.s. hitting. No inference of mean from weak-noise law.

## 5. Weak-noise logarithmic fluctuation

For ℓ→∞ take U_ℓ=ℓ^8, h=ℓ^-1. By (4) P(sup_{t≥U}|E_t|>h)→0. Startup crossing before U negligible from uniform unit Gaussian tails of X, bounded by C(1+U)e^-c ℓ²→0. On good event, subsequent hitting times of X at ℓ bounded between Y crossing times at levels ℓ−M∞−h and ℓ−M∞+h, observed after U. Y stationary; for every fixed real z, (5) and spectral weights show H_{ℓ−z}/m(ℓ−z)⇒Exp1, so (log(U+H_{ℓ−z})−ℓ²)/(2ℓ)→−z in probability (log m=q²+O(log q), log normalized H tight away from atom at0 since Exp1 continuous, U polynomial negligible). For random correlated M∞ no independence required: truncate |M∞|≤L, mesh the interval [-L,L] with fixed small width η, use monotonicity of threshold crossings bounded by two deterministic mesh values enlarged by η. Finitely many deterministic crossings satisfy their limits simultaneously in probability; on good startup/coupling event the normalized log τ is within 2η+o_P(1) of −M∞. Send η↓0, L↑∞. This proves common-coupling convergence in probability (2), beyond marginal distribution. Nonzero noise implies strict upcrossing time equals hitting a.s. by Brownian small-time oscillation at stopping time against locally bounded adapted drift. No claim for simultaneous β→1, or a uniform weak-noise tail expansion (1) as ℓ grows.

## 6. Interpretation and limitations

At subcritical fixed feedback the ergodic mean erases memory and the rare-event waiting law is exponential (positive mean prefactor already He prior; all negative and all moments in separate candidate). At exact critical feedback a finite random offset is retained indefinitely, causing a Gaussian mixture of extremely different first-passage scales. Long waiting histories select negative offsets of order −√log T, producing an exact power law despite finite a.s. passage. Noise scaling changes the slowly varying factor, not exponent. The full mean is infinite, a sharp qualitative transition, but because β=1 is not within the source parameter range this is a boundary extension, not a refutation of its stated theorem. All claims mathematical for original one-dimensional additive Brownian model and a positive one-sided target. Independent review and refreshed direct priors before release.