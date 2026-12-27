# All positive parameters in the Nyström Adam-inspired stochastic model: a fading-velocity recurrence theorem
## Status and exact source
Candidate, two independent mathematical/source audits passed. Kaj Nyström, “Fokker-Planck analysis and invariant laws for a continuous-time stochastic model inspired by Adam”, arXiv:2604.00840v2, 21 October 2026, https://arxiv.org/abs/2604.00840 and https://arxiv.org/html/2604.00840v2. The current unversioned abstract directly lists stability restrictions b<4a or γ L_f≤a(σ/√2+ε)/4. Section 7.1, paragraph on parameter range (HTML line 1375), explicitly asks whether other Lyapunov functions extend the range or instability occurs for excluded choices. This proof answers the recurrence part for the complete positive parameter range, in every dimension, under exactly A1–A2. It also obtains unique invariant law, qualitative total variation convergence for every initial law, full polynomial invariant moments and a stronger explicit exponential tail for the natural state size, and the limiting law of the bias-corrected nonautonomous diffusion. It does NOT claim quantitative exponential convergence outside the source regimes, a statement about exact Adam iterates, the invariant law of its discretization, convergence to a minimizer, or empirical performance.
 
The source autonomous process (1.1), for i=1,...,m, is
  dx_i=−γ z_i/(√y_i+ε) dt,
  dz_i=a(g_i(x)−z_i)dt+aσ dB_i,
  dy_i=b(g_i(x)^2+σ²−y_i)dt.
Here g=∇f, f smooth on R^m, |g(x)−g(x')|≤L|x−x'|, x·g(x)≥m0|x|²−c0 with m0>0. All five parameters a,b,γ,σ,ε strictly positive. State space Ebar=R^m×R^m×[0,∞)^m. Source Prop3.2 provides nonexplosive, continuous, unique strong solutions. Its closed forward strip S has each y_i≥σ²/2, and all states enter by log(2)/b. The source bias-corrected diffusion (1.3) replaces a,b everywhere in the last two equations by a_t=a/(1−e^(−at)), b_t=b/(1−e^(−bt)). It is started at any δ>0, or via the source entrance construction from time zero, which gives a finite random state at δ. A2 implies f has a finite global minimum f_*, and constants c,C>0 obey
  c(1+|x|)≤F(x):=√(1+f(x)−f_*)≤C(1+|x|),
  |g(x)|≤C(1+|x|), |g(x)|≥c|x| for large |x|.
For completeness, integrate radial derivative g(rω)·ω≥m0r−c0/r from r=1 to R to obtain quadratic lower growth with a logarithmic correction; Lipschitz gradient gives quadratic upper growth, and Cauchy-Schwarz on A2 gives the lower gradient bound. Enlarging constants handles the bounded ball.

### Priority gate
Direct live arXiv abs latest v2 and exact source HTML read. April v1 has older wording and cannot determine current question. Search on exact ID, title, author with terms all parameters and recurrence yielded source, older abstract mirrors, and MathAudit October 24 (https://mathaudit.org/paper/2604.00840), whose AI audit is explicitly limited to the stated regimes and supplies no removal. The nearest actual older deterministic continuous-time Adam work is Barakat–Bianchi, SIAM J Optim 31 (2021), DOI 10.1137/19M1263443, arXiv:1810.02263; it studies deterministic ODE limit and discrete iterates under different stability assumptions, not this fixed-positive-noise modified second-moment closure. Credit it and source Section 1.3 and 7.2 prior on scaling and ODE.
Current live repository exact code search 2604.00840 no match, “Nyström Adam”/“Nystrom Adam” yielded RESEARCH-HIGHLIGHTS-2026-12-27.md fragments for unrelated Belabbas–Wolfe matrix Nyström column selection and Cartan–Hadamard; no actual source match. Exact source ID/title query across WRS/LeftToSolve/Hexagon/certXiv/TrueTuring/GitHub and author/title combined with Project Diderot/AI Proof Watch found no matching prior resolution in visible results, not an exhaustive proof of priority. Project Diderot directly searched via current public 325-paper browse UI: Nyström, 2604.00840 and adaptive stochastic give no papers; Adam gives unrelated Orlandella spectral entropy (Hadamard), Romashov Hadamard integer sequences and Rozhon–Zamecnik Walsh–Hadamard KDE. No claim of first historical proof until independent current priority audit.

## Theorem
Under the above assumptions and all positive parameters:
(i) the autonomous Markov semigroup has exactly one invariant probability π, on S and in fact y_i≥σ² π-a.s.;
(ii) for every initial probability μ0 on Ebar, ||μ0 P_t−π||_TV→0, uniformly for deterministic initial state in each compact subset of Ebar; for deterministic initial states convergence holds also in every finite Wasserstein p distance, p≥1, for the full original (x,z,y) state;
(iii) there exists η>0 such that ∫ exp[η(|x|+|z|+√(|y|_1))] dπ<∞. The same exponential bound holds uniformly for all times from deterministic initial states in compact subsets of S, with constants uniform over the initial compact. Consequently all polynomial moments of the full state are finite. For general initial probability there is no uniform moment assertion;
(iv) the bias-corrected diffusion considered at t≥δ>0 converges weakly to the same π from every initial probability on Ebar at δ, including the source entrance solution at zero. From deterministic initial states at δ the same uniform tail bound holds after the strip-entry waiting time, with moment convergence for t→∞.
The proof of recurrence is a new deterministic a priori estimate of adaptive velocities with a Gaussian forcing envelope. It avoids a sign requirement on the source cancellation energy derivative.

## 1. A coefficient-uniform pathwise estimate
Prove simultaneously for
  dx_i=−γ z_i/d_i dt, d_i=√y_i+ε,
  dz_i=A(t)(g_i(x)−z_i)dt+σ A(t)dB_i,
  dy_i=B(t)(g_i(x)^2+σ²−y_i)dt,
where deterministic continuous relaxation functions obey 0<a_-≤A(t)≤a_+<∞ and 0<b_-≤B(t)≤b_+<∞. This includes constants and both time-dependent source functions on every half-line t≥δ, after shifting time. Start at t=0 in S. Then y_i≥σ²/2 for all times and d_i≥d0=σ/√2+ε.

Define
  E_A(t,s)=exp(−∫_s^t A(r)dr), E_B(t,s)=exp(−∫_s^t B(r)dr),
  n(t)=σ ∫_0^t E_A(t,s) A(s)dB_s.
The exact variation-of-constants formulas, coordinatewise, are
  z_i(t)=E_A(t,0) z_i(0)+∫_0^t A(s)E_A(t,s) g_i(x_s) ds+n_i(t),
  y_i(t)=E_B(t,0)y_i(0)+∫_0^t B(s)E_B(t,s)[g_i(x_s)^2+σ²]ds.
All estimates below are sample-path on any finite interval. Let 0<c<min(a_-, b_-/2), let v(t)=|dx/dt|, and set
  M_t=max_{0≤s≤t} exp(−c(t−s)) v(s),  N_t=max_{0≤s≤t} exp(−c(t−s)) |n(s)|.
Paths are continuous with x differentiable because z,y continuous on S. The maxima are finite for each finite t. For 0≤r≤t,
  |g_i(x_{t−r})−g_i(x_t)|≤L∫_{t−r}^t v(u)du≤(L/c) M_t(e^{cr}−1). (1)
Write D=1+|x0|+|z0|+√(|y0|_1), a deterministic initial size if conditioning on initial state. In particular |g(x0)|≤C D.

**Claim 1:** for some p∈(0,1), constants C independent of path/t/initial state,
  v(t)≤C(1+M_t^p+e^(−a_- t)D+|n(t)|). (2)
To prove it, fix coordinate i and first consider t<1. By Cauchy–Schwarz applied to the exact y formula,
 |∫_{t−T}^t A(s) E_A(t,s) g_i(x_s)ds| / d_i(t)
 ≤ [∫_{t−T}^t A(s)^2 E_A(t,s)^2 /(B(s)E_B(t,s)) ds]^{1/2}
 ≤ C e^{b_+ T/2}, 0≤T≤t. (3)
The first inequality uses y_i(t)≥∫ B(s)E_B(t,s)g_i² ds and d_i≥√y_i; the second uses A≤a_+, B≥b_-, E_A≤1, E_B≥e^(−b_+(t−s)), and b_+>0. Take T=t<1; the residual initial z and Gaussian term divided by d0 prove (2).

Next t≥1. If |g_i(x_t)|≥C1 M_t, choose C1≥2(L/c)(e^c−1). For r∈[0,1], (1) gives |g_i(x_{t−r})|≥|g_i(x_t)|/2. Thus y_i(t)≥c1 |g_i(x_t)|² from the last unit in its integral; c1=b_-e^(−b_+)/4 suffices. Also
 |z_i(t)−g_i(x_t)−n_i(t)|
 ≤ E_A(t,0)|z_i(0)−g_i(x0)| 
 + E_A(t,0)|g_i(x0)−g_i(x_t)|
 + ∫_0^t A(s)E_A(t,s)|g_i(x_s)−g_i(x_t)| ds
 ≤ C e^(−a_- t)D+C M_t. (4)
The exact weights sum to one, and (1), c<a_- control both historic terms. Divide |z_i|≤|g_i|+right by d_i≥max(d0,c1^1/2|g_i|). The large-gradient branch therefore yields |z_i|/d_i≤C(1+e^(−a_- t)D+|n(t)|); if M_t=g_i=0 the unnormalized historical term vanishes and d0 controls it. 

In the complementary small-gradient branch |g_i(x_t)|≤C1 M_t, (1) implies |g_i(x_{t−r})|≤C M_t e^{cr}. Choose κ>0 with b_+ κ/2<1, set T=min(t, κ log(1+M_t)). Split the momentum integral into recent [t−T,t] and older [0,t−T]. By (3), recent normalized magnitude ≤C(1+M_t)^(b_+κ/2). If T=t, older integral is zero. Otherwise its magnitude before normalization is ≤C M_t ∫_T^∞ e^{−(a_-−c)r}dr≤C(1+M_t)^(1−κ(a_-−c)); divide by d0. In either case initial term e^(−a_- t)|z0| and noise divided by d0 remain. Take p=max(b_+κ/2,1−κ(a_-−c))∈(0,1) and sum coordinates in Euclidean norm with fixed γ. This proves (2). In particular this argument does not assume b<4a or γ small.

**Claim 2:** M_t≤C W_t with
  W_t=1+e^(−ct)D+N_t. (5)
Indeed M_s≤e^{c(t−s)} M_t for all s≤t. Multiply (2) at s by e^(−c(t−s)), take the supremum, and use e^(−c(t−s))M_s^p≤M_t^p and a_->c. This gives M_t≤C[1+M_t^p+e^(−ct)D+N_t]. Since p<1, absorb C M_t^p≤M_t/2+C' via Young. This is a finite algebraic bootstrap: no infinite-time supremum or hidden boundedness assumption. It proves v(t)≤M_t≤C W_t directly.

**Claim 3:** |z(t)−g(x_t)|≤C W_t and √(|y_t|_1)≤C[F(x_t)+W_t]. (6)
First bound is (4), valid for all t≥0 by the same integral estimate, plus (5) and |n(t)|≤N_t. For the second, use |g(x_{t−r})|≤|g(x_t)|+C M_t e^{cr} and the y formula. Since b_->2c,
  |y_t|_1≤e^(−b_- t)|y0|_1+C(1+|g(x_t)|²+M_t²).
Take square roots and use F~1+|x|, c<b_-/2, (5). In particular |z(t)|+√(|y_t|_1)≤C(F_t+W_t).

## 2. A deterministic dissipative barrier for the position energy
Because x has finite variation and f smooth,
  (d/dt) f(x_t)=−γ Σ_i g_i z_i/d_i
    ≤−(γ/2) Σ_i g_i²/d_i+C |z−g|².
This follows from g_i z_i=g_i²+g_i(z_i−g_i)≥g_i²/2−(z_i−g_i)²/2 and d_i≥d0. By (6) every d_i≤C(F_t+W_t), and |g|≥c|x| for large |x|. Thus whenever F_t≥Fbig,
  F'_t=(d f/dt)/(2F_t)≤−c2 F_t/(F_t+W_t)+C2 W_t²/F_t. (7)
Here F_t=F(x_t)>0. W_t≥1; choose a sufficiently large fixed H≥Fbig so that on F_t>H W_t² we have W_t/F_t≤1/H and W_t²/F_t<1/H, hence F'_t≤−k for some k>0. All constants depend only on objective assumptions, coefficient bounds, γ,σ,ε and m, not on t/path/initial condition.

**Last-crossing bound:**
  F_t ≤ max{F0−kt, sup_{0≤s≤t}[H W_s²−k(t−s)]}. (8)
W_t is continuous since n continuous and N_t=e^(−ct)max_{s≤t}e^{cs}|n_s|. If F_t≤H W_t², use s=t. Otherwise take the most recent s≤t where F_s≤H W_s², if it exists. The strict inequality holds thereafter, integrate derivative≤−k. If no such s exists, use 0 and integrate. This proves (8) even if crossing derivative is undefined at an isolated time, since F is absolutely continuous and (7) holds pointwise on S. It also demonstrates why a large transient momentum does not permit unbounded position on the relevant scale.

## 3. Uniform Gaussian forcing bound and exponential tail
The deterministic-coefficient stochastic convolution n_t solves dn=−A(t)n dt+σ A(t)dB_t with n0=0. It is centered Gaussian, each one-time covariance uniformly bounded by σ² a_+²/(2a_-). On each unit block [j,j+1], it has the representation
 n_{j+s}=e^{−∫_j^{j+s}A} n_j+
  σ e^{−∫_j^{j+s}A}∫_j^{j+s} A(u)e^{∫_j^u A}dB_u.
The stochastic integral has deterministically bounded quadratic variation on that block, by σ² a_+²e^{2a_+}. Scalar exponential martingale maximal inequality and a union bound over coordinates give constants C,c'>0 independent of j with
 P(Q_j>r)≤ C e^{−c' r²}, r≥1, Q_j=sup_{j≤s≤j+1}|n_s|.
No independence of blocks needed. For s in [j,j+1], N_s≤max_{0≤h≤j} e^{−c (j−h−1)_+} Q_h. Another union bound yields
 P(sup_{j≤s≤j+1}N_s>r)
 ≤ Σ_{l≥0} C exp(−c' r² exp[2c(l−1)_+])
 ≤ C' exp(−c''r²), r≥1, uniformly j. (9)
The last sum is bounded by its leading exponential times a convergent series, since r²≥1. Arbitrary sliding intervals of length one intersect at most two integer blocks.

W_s²≤3(1+D²+N_s²); by (8), using sliding previous blocks [max(0,t−l−1),t−l] for integer l≥0 with t−l≥0,
 P(F_t>F0+3H(1+D²)+u)
 ≤ Σ_{l≥0} P(sup on that block N_s²>(u+kl)/(3H))
 ≤ C e^{−c3 u}, u sufficiently large, uniformly t≥0. (10)
For u≥1 a change in constants covers very small r. This union bound uses no independence whatsoever and controls the entire finite path supremum in (8). From (9), (10) and (6), there is η>0 independent of initial state with
  sup_{t≥0} E exp[η(|x_t|+|z_t|+√(|y_t|_1))] ≤ C_D<∞ (11)
for every deterministic initial state in S, with C_D≤C exp(Cη(1+D²)) and C_D uniform for bounded D, by the explicit translation in (10) and corresponding tail of W_t. The stochastic convolution starts at the strip-start time, independently of the state conditioned at that time. For arbitrary initial law, strip-entry state is finite almost surely, and compact truncation shows that all future laws are uniformly tight with no moment hypothesis. For deterministic compact initial data in Ebar the same exponential conclusion actually holds with possibly smaller η. To verify this carefully, on the deterministic finite entry interval [0,t_*] use d_i≥ε, the exact momentum formula, |g(x)|≤C(1+|x|), and integrate x'=−γz/d: Gronwall gives sup(|x|+|z|)≤C(1+|x0|+|z0|+sup|n|); the exact y formula then gives sup √|y|_1≤C(D0+sup|n|). The constants depend on the fixed entry interval, uniformly for initial compact. The Gaussian OU supremum on this fixed interval has a subGaussian tail by the preceding block estimate. Hence the random strip-entry size D_entry has E exp(θ D_entry²)<∞ for sufficiently small θ>0 uniformly over compact deterministic initial data. Condition on the entry state in (11) and choose η smaller so Cη≤θ. This proves uniform exponential natural-size moments also after entry for deterministic compact initial states (and during the entry interval itself). In particular all desired higher polynomial moments for Wasserstein convergence follow. For the nonautonomous source at any fixed δ>0 the same argument applies with coefficient bounds on the finite entry interval depending on δ. No finite moment claim for arbitrary initial probability.

## 4. Autonomous invariant law and TV convergence
Source Proposition 3.2 and its additive noise solution map give Feller continuity on S. For clarity, localization on compact smooth coefficients (since y_i≥σ²/2) gives finite-time continuous dependence; Gronwall on x,z using d≥d0 and Lipschitz g gives localization probability →1 as radius→∞, proving Feller. Tightness of Cesàro averages from a fixed deterministic strip state follows (11). Krylov–Bogoliubov then yields invariant probability π on closed S, with the exponential moment by weak lower semicontinuity and (11).
Source Proposition 6.1 (proof §6.3) establishes for every compact K⊂S a threshold T_K such that for each T≥T_K there exist ε_K,T>0 and common probability ν_K,T on S with P_T(u,·)≥ε_K,T ν_K,T for all u∈K. Importantly, this proposition uses only (A1)-(A2) and positivity of parameters, no stability condition; inspect its hypothesis directly and its control proof uses deterministic smooth equations, not Props4.1/4.3. We credit that essential source result; no need to reprove it. 

Here is a direct coupling argument avoiding any unverified irreducibility assumption. Fix δ>0. For a deterministic initial compact family in S, (11) permits one compact K with sup_{u in initial compact,t≥0}P_t(u,K^c)≤δ and π(K^c)≤δ. Choose a fixed T≥T_K. At successive multiples of T, couple a trajectory started at u with one started from π: whenever they coincide, run synchronously thereafter; if unequal and both in K, use the common ε ν portion of both transition probability laws to make them equal with conditional probability ≥ε, otherwise arbitrary coupling. The kernels are Borel: subtract common part and normalize on K, use product outside, diagonal on already equal. Let q_n be probability still unequal. The unconditional probability that both are in K and unequal is at least q_n−2δ, since each marginal stays within δ of K in probability. Hence
 q_{n+1}≤(1−ε)q_n+2εδ,
 and limsup q_n≤2δ (or bound by (1−ε)^n+2δ). Total variation distance ≤q_n with convention sup_A. For arbitrary t=nT+r contraction of Markov kernels gives same upper bound. Taking δ→0 proves full TV convergence uniformly over initial compact; T,ε and coupling may depend on δ, so this does not prove a geometric rate. From arbitrary initial law, truncate to a compact or condition on deterministic initial points and dominated convergence; from Ebar use the fixed strip-entry time. Any invariant probability on Ebar must be supported on S at that time, and by the same convergence must equal π. The explicit y solution further gives y_i≥σ²(1−e^(−bt)) at all t; invariant π thus has y_i≥σ² almost surely. 

For deterministic initial states, uniform all polynomial moments established in §3 and TV convergence imply convergence in Wasserstein p for each finite p≥1, by uniform integrability of p-th powers with higher moment and the common-part coupling (or usual characterization of W_p convergence by weak convergence and p-th moments). No quantitative W_p rate or arbitrary infinite moment claim.

## 5. Time-dependent bias correction
Fix any δ>0. Source functions a_t,b_t are bounded above and below on [δ,∞) and preserve positivity and the strip after a deterministic waiting time. They converge to autonomous coefficients as t→∞. Therefore §1–3 gives uniform tightness of all future distributions for every initial probability at δ, by compact truncation after waiting. The source Appendix B.2 proves comparison of time-dependent and autonomous evolution over each fixed time window, uniformly for starting state in compact sets, in weak/bounded-Lipschitz tests, solely by convergence of coefficients and localized Lipschitz dependence on S. This comparison needs no original stability inequality. Alternatively couple with same Brownian increments; on each bounded localization set coefficients are uniformly Lipschitz in state and converge uniformly on the fixed future window; Gronwall/Doob control the difference and bounded increments provide uniform exit-probability estimates from compact starting states. This proves the comparison directly.

For any ε_test>0, choose compact K such that the time-t laws put at least 1−ε_test on K uniformly for all sufficiently large t. From §4, choose fixed T so P_T(u,·) uniformly within ε_test of π in TV on K. Compare the inhomogeneous evolution from t−T to t with P_T started at that same random state. Fixed-time comparison tends to zero as t→∞ on K; contribution from K^c at most 2ε_test for bounded normalized BL test. Thus nonautonomous law converges weakly to π. For arbitrary entrance solution, its finite state at δ transports to this argument by truncation. Deterministic starts yield uniform polynomial moments (as handled after strip entry in §3), hence weak convergence plus higher moments gives all polynomial moment convergence. Not TV claim for inhomogeneous process, and not a comparison with discrete iterates.

## 6. Scope, caveats, and proof audit checklist
The novelty is a fading-history sublinear normalization bootstrap, followed by a moving random dissipativity threshold; not the standard Harris minorization or OU Gaussian bounds. This resolves all excluded positive parameter recurrence in exact source state model (1.1), and similarly limiting law (1.3), under A1–A2. It does not determine the strongest quantitative mixing rate, and the existence proof uses source unconditional minorization credited. Since no lower bound on γ/a or upper on b/a enters, arbitrarily large learning parameter or arbitrarily fast tracker are included. Constants may deteriorate with parameter ratios, e.g. p approaches one. No claim at σ=0 or ε=0 or parameters zero, nor for genuine Adam where the variance tracker has different noise and correlations.
Audit focus: verify (3) for small T and y floor, (4) cancellation of exact memory weights including time-dependent A; high gradient branch denominator lower; small branch T=t vs T< t; absorption step taking weighted sup; deterministic crossing (8); Gaussian block union (9) and stationarity tail (11); source minorization exact unconditional scope and Appendix B.2 fixed-window assumption; Wasserstein moment handling from Ebar separately. Priority independently recheck current source and registries before release.