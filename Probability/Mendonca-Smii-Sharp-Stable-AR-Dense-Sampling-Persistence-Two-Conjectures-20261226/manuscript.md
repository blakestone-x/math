# Sharp dense-sampling persistence for stable AR(1) and Ornstein–Uhlenbeck processes

Internally audited research manuscript, 26 December 2026. Source José Ricardo G. Mendonça and Boubaker Smii, *Near-unit-root persistence of symmetric and asymmetric stable autoregressive sequences*, arXiv:2608.17927v3, 28 September 2026, §6 Conjectures6.1 and6.2, https://arxiv.org/pdf/2608.17927. We establish the exact limits conjectured there for every admissible symmetric and asymmetric stable law, and also include the drifted Cauchy case left open in their Remark3.2. We use a fixed-large-time weighted contraction and then let the sampling mesh shrink; this controls persistence without requiring a separate small-mesh rescued-crossing overshoot estimate. The stable-supremum estimate, classical fluctuation theory, existing logarithmic rate existence, and source upper bounds are credited; no first-priority or external review claim.

## 1. Model and theorem

Let L be a nondegenerate strictly α-stable Lévy process, \(0<\alpha\le2\), using the strict self-similarity convention
\[
(L_{ct})_{t\ge0}\stackrel d=(c^{1/\alpha}L_t)_{t\ge0},\qquad c>0.
\]
Let \(\rho=P(L_1>0)\in(0,1)\). Thus both signs occur, excluding the degenerate one-sided monotone cases. This includes the symmetric law for every α, all the source's nonsymmetric admissible laws for α≠1, and α=1 Cauchy processes with arbitrary finite drift (strictly self-similar because both the symmetric Cauchy part and drift scale linearly). It does not claim the result for non-strictly stable asymmetric index-one laws with logarithmic centering. At α=2 only the centered Gaussian strict case occurs.

For a fixed positive initial x and independent innovations ξ_n of the law of any positive multiple of L_1, set \(X_0=x,\ X_n=aX_{n-1}+\xi_n\), \(0<a<1\). The source exponential rate is
\[
\Lambda(a,\alpha,\rho)=-\lim_{n\to\infty}n^{-1}\log P_x(X_1>0,\ldots,X_n>0).
\]
Existence and independence of x and positive innovation scale follow from Hinrichs–Kolb–Wachtel (HKW), as in source Proposition1.1 and §3.1: all stable laws here have \(E|\xi|^s<\infty\) for 0<s<α (Gaussian all moments), in particular the required positive power and logarithmic moments, and both signs positive probability. Strictly stable laws in this scope have continuous full-support marginal density; the one-sided α<1 cases were excluded. Thus HKW theorem1 and its stationary-law argument apply also to drifted Cauchy.

**Theorem.**
\[
\boxed{\lim_{a\uparrow1}\frac{\Lambda(a,\alpha,\rho)}{\log(1/a)}
=\alpha(1-\rho).}
\tag{1}
\]
Equivalently if R is the stationary log-time Lamperti process \(R_t=e^{-t/\alpha}L_{e^t}\), and \(\lambda(h)=-\lim_{n\to\infty}n^{-1}\log P(R_0>0,R_h>0,\ldots,R_{nh}>0)\), then
\[
\boxed{\lim_{h\downarrow0}\lambda(h)/h=1-\rho.}
\tag{2}
\]
For the symmetric case ρ=1/2 this is source Conjecture6.1; for its asymmetric cases it is Conjecture6.2; for α=1 drift the formulas settle the case conditionally excluded in Remark3.2. For the physical stable OU process with damping θ>0 and positive noise scale η, the limiting sampled rate per unit physical time is \(\alpha\theta(1-\rho)\), equal to the continuously monitored rate. No uniformity in α,ρ or second-order convergence rate of the mesh limit is claimed.

The key estimate used below has independent value. Write
\[
\beta=\alpha(1-\rho),\qquad q=\beta/\alpha=1-\rho\in(0,1).
\]
For any \(p\in(\beta,\alpha)\), let \(W(x)=1+x^p\) for x≥0. If the log-time OU process starts at x≥0 and is killed when it does not remain positive, its continuous killed transition K_T satisfies
\[
\boxed{\sup_{x\ge0}K_TW(x)/W(x)\le C e^{-qT},\quad T\ge1.}
\tag{3}
\]
The constant may depend on the stable law and p, not T or x. A fixed large finite-time contraction with arbitrarily small mesh error suffices to compare the two asymptotic persistence rates. Thus one need not bound the probability of each individual rescued submesh crossing under a long-conditioned law.

## 2. Stable supremum estimate, including the drifted Cauchy case

We include a direct derivation using standard Wiener–Hopf and Karamata theorems so that the argument remains valid in the α=1 drift case excluded in the source. For all its original admissible laws, the same estimate is already given by its Lemma3.1 based on Bingham and later fluctuation literature; no novelty is claimed for those existing cases or for the classical machinery below.

Write \(Y=-L\), \(M_t=\sup_{0\le s\le t}Y_s\), and \(F(y)=P(M_1\le y)\) for y≥0. Let p_0=P(Y_1>0)=1−ρ=q. Nondegenerate stable marginal densities are bounded and continuous (e.g. Fourier inversion of the integrable characteristic function modulus), and have finite absolute power moments of all positive orders less than α. The standard Wiener–Hopf identity at an independent rate-one exponential time e gives for λ>0
\[
E e^{-\lambda M_{\mathbf e}}
=\exp\left[-\int_0^\infty
\frac{e^{-t}}t E\big[(1-e^{-\lambda Y_t})\mathbf1_{\{Y_t>0\}}\big]\,dt\right].
\tag{4}
\]
This is the usual supremum Laplace factor (for an explicit identical infimum version, Sato's Eq47.9 and the proof of Theorem2.1 in *Asymptotics for the first passage times of Lévy processes and random walks*, Appendix A EqA.1). Apply it to Y with strict scaling and substitute s=λ^α t. Define
\[
g(s)=E[(1-e^{-s^{1/\alpha}Y_1})\mathbf1_{\{Y_1>0\}}].
\]
Then \(g(s)\to p_0\) at ∞. Near zero, for any \(0<r<\min\{1,\alpha\}\), use \(1-e^{-z}\le C_r z^r\) to get \(g(s)=O(s^{r/\alpha})\). For s≥1,
\[
0\le p_0-g(s)=E[e^{-s^{1/\alpha}Y_1};Y_1>0]
\le \|f_{Y_1}\|_\infty s^{-1/\alpha}.
\]
Hence \([g(s)-p_0\mathbf1_{\{s\ge1\}}]/s\) is absolutely integrable over (0,∞). Equation (4) becomes
\[
-\log E e^{-\lambda M_{\mathbf e}}
=p_0\int_1^\infty e^{-s/\lambda^\alpha}\frac{ds}{s}
+\int_0^\infty e^{-s/\lambda^\alpha}
\frac{g(s)-p_0\mathbf1_{\{s\ge1\}}}{s}\,ds.
\]
The second integral has a finite limit by dominated convergence; the first equals \(\alpha\log\lambda+c_1+o(1)\) times p_0, since substituting u=s/λ^α and splitting at1 gives \(\int_1^\infty e^{-s/\lambda^\alpha}ds/s=\alpha\log\lambda + \int_0^1(e^{-u}-1)du/u+\int_1^\infty e^{-u}du/u+o(1)\). Consequently
\[
E e^{-\lambda M_{\mathbf e}}\sim C_0\lambda^{-\beta},\quad \lambda\to\infty,\quad \beta=\alpha p_0,\ C_0\in(0,\infty).
\tag{5}
\]

The classical Laplace–Stieltjes Karamata Tauberian theorem at zero yields
\[
P(M_{\mathbf e}\le y)\sim \frac{C_0}{\Gamma(1+\beta)}y^\beta,\qquad y\downarrow0.
\tag{6}
\]
Now use self-similarity at deterministic times and de-Poissonize the exponential observation time by a second Tauberian argument. Let \(f(t)=P(M_t\le1)=F(t^{-1/\alpha})\), nonincreasing. Then
\[
P(M_{\mathbf e}\le y)=\int_0^\infty e^{-t} F(y t^{-1/\alpha})\,dt
=y^\alpha\int_0^\infty e^{-y^\alpha s} f(s)\,ds.
\]
Combining with (6) shows the Laplace transform of f at z→0 is asymptotic to \(C_0 z^{p_0-1}/\Gamma(1+\beta)\). Since 0<p_0<1 and f is nonincreasing, Karamata's Laplace version and its monotone density theorem give
\[
 f(t)\sim \frac{C_0}{\Gamma(1+\beta)\Gamma(1-p_0)}t^{-p_0}.
\]
Setting t=y^{-α} proves
\[
F(y)\sim C_* y^\beta,\quad y\downarrow0,\quad
C_*=\frac{C_0}{\Gamma(1+\beta)\Gamma(1-p_0)}>0.
\tag{7}
\]
In particular M_1 has no atom at0.

For completeness M_t has no atoms at any positive level, without needing a sophisticated density theorem. By splitting increments at t/2,
\[
M_t=\max(M_{t/2},Y_{t/2}+\widetilde M_{t/2}),
\]
where the tilde supremum of fresh increments is independent of the marginal \(Y_{t/2}\), which has a continuous density. Thus the second argument of the max has no atoms, and for x>0,
\(P(M_t=x)\le P(M_{t/2}=x)\). Iterate and use stable scaling \(M_{t/2^j}\stackrel d=(t/2^j)^{1/\alpha}M_1\to0\) in probability to get zero positive-level atom. No zero atom follows from (7) and scaling. This proves continuity of the distribution function at every y≥0.

For x>0, survival of \(x+L_s\) up to time S on the positive half-line has probability \(F(x S^{-1/\alpha})\) by self-similarity, since its equivalence with supremum threshold can differ only on the atomless event \(M_S=x\). Thus (7) gives exact exponent and the uniform bound
\[
P(A_S(x))\le C\min\{1,x^\beta S^{-q}\},\quad
A_S(x)=\{x+L_s>0\text{ all }0\le s\le S\},
\tag{8}
\]
for x>0, S>0, and also zero at x=0 (even if positivity demanded only for s>0, the event is contained in M_S=0). If a path approaches zero without attaining it, the distinction is again contained in an atomless supremum-level event, so all expectation bounds hold with either strict or non-strict version. For fixed x>0 as S→∞, (7) yields asymptotic \(C_* x^\beta S^{-q}\). This proves precisely the small-deviation estimate required in source Remark3.2 for drifted Cauchy; the argument works for all the strict self-similar laws stated above.

## 3. A killed endpoint-moment estimate by splitting into dyadic increments

Choose a real p with β<p<α; such a choice is possible because 0<q<1. We claim for all S>0 and \(0<x\le S^{1/\alpha}\),
\[
 E[(x+L_S)^p; A_S(x)]\le C x^\beta S^{(p-\beta)/\alpha}.
\tag{9}
\]
The quantity inside the expectation is evaluated only where x+L_S>0. To prove this, decompose
\[
L_S=\sum_{j=0}^\infty \Delta_j,\qquad
\Delta_j=L_{S\,2^{-j}}-L_{S\,2^{-j-1}}.
\]
The series here telescopes; partial sums converge a.s. because \(L_{S2^{-J}}\to L_0=0\) by right continuity. The increments are independent, but the important independence is that Δ_j is independent of the process up to \(t_j=S2^{-j-1}\), hence independent of \(A_{t_j}(x)\). Since \(A_S(x)\subseteq A_{t_j}(x)\) and stable moment scaling \(E|\Delta_j|^p=(S2^{-j-1})^{p/\alpha} E|L_1|^p\),
\[
E[|\Delta_j|^p;A_S(x)]
\le E|\Delta_j|^p P(A_{t_j}(x))
\le C x^\beta S^{(p-\beta)/\alpha}2^{-(j+1)(p-\beta)/\alpha}.
\tag{10}
\]
Here we used the bound in (8) by its power term even when that term exceeds 1; this remains valid. Thus no conditioning on overshoots or future increments is made.

The deterministic term also satisfies
\[
x^p P(A_S(x))\le C x^{p+\beta}S^{-q}
\le C x^\beta S^{(p-\beta)/\alpha}
\]
using \(x^p\le S^{p/\alpha}\). For 0<p≤1, use \(|x+\sum_{j=0}^J\Delta_j|^p\le x^p+\sum_{j=0}^J|\Delta_j|^p\); multiply by the survival indicator and take expectations. The geometric sum in (10) is finite uniformly in J because p>β. Fatou as J→∞ proves (9). For p>1, apply the Lp triangle inequality to \(x\mathbf1_{A_S(x)}+\sum_{j=0}^J\Delta_j\mathbf1_{A_S(x)}\), take p-th roots of the same bounds, and sum the geometric series with exponent \((p-\beta)/(\alpha p)>0\). Then raise to power p and use Fatou as before. Thus (9) is proved for all required p, including p>1 and infinite first-moment cases where only p<1 is available.

For x≥S^{1/\alpha}, the unconditional moment estimate
\[
E|x+L_S|^p\le C(x^p+S^{p/\alpha})\le C' x^p
\tag{11}
\]
follows from the ordinary p-norm or subadditivity inequality and the stable p moment. This will control large starting positions. These two bounds together avoid requiring any known stable meander moment theorem.

## 4. Continuous log-time OU weighted contraction

For an arbitrary starting position x, the log-time stable OU transition law can be realized for all t≥0 as
\[
R_t^{(x)}=e^{-t/\alpha}(x+L_{e^t-1}).
\tag{12}
\]
Its Markov property and transition law are immediate from independent increments: the coefficient over a time interval h is \(e^{-h/\alpha}\) and the new increment is a positive multiple \((1-e^{-h})^{1/\alpha}L_1\), independent of the past. L_1 is stationary by strict stability. This is equivalently the source's stationary Lamperti realization \(e^{-t/\alpha}L_{e^t}\), since after t=0 it has the same initial marginal L_1 independent of future increments and the same transitions. The positive multiplier outside the parentheses means continuous survival over [0,T] is exactly A_S(x) up to the preceding atomless boundary convention, with S=e^T−1.

Let \(W(x)=1+x^p\) for x≥0 and define the continuous killed transition on nonnegative functions f by
\[
 K_T f(x)=E[f(R_T^{(x)}); R_t^{(x)}>0\ \text{for all }0\le t\le T].
\]
For T≥1, S=e^T−1 is comparable to e^T. If \(0<x\le S^{1/\alpha}\), equations (8) and (9) give
\[
K_TW(x)\le C x^\beta S^{-q}
+ C e^{-pT/\alpha}x^\beta S^{(p-\beta)/\alpha}
\le C' e^{-qT} x^\beta
\le C' e^{-qT} W(x).
\tag{13}
\]
The final inequality uses p>β and \(x^\beta\le 1+x^p\), valid all x≥0. At x=0, K_TW=0. For x≥S^{1/\alpha}, (11) gives
\[
K_TW(x)\le 1+C e^{-pT/\alpha}x^p,\quad
\frac{K_TW(x)}{W(x)}
\le S^{-p/\alpha}+C e^{-pT/\alpha}\le C'e^{-pT/\alpha}.
\tag{14}
\]
Since p/α>q, this implies the same bound as (13) on the complementary range. Combining proves the key estimate (3). Its constant is uniform in T≥1 and the entire half-line, including starting positions far larger than the scale of typical excursions.

## 5. Finite sampled block convergence uniformly in the weighted sense needed

For h>0 let \(P_h f(x)=E[f(R_h^{(x)});R_h^{(x)}>0]\), the one-step sampled killed transition. For a fixed T≥1 put \(N_h=\lceil T/h\rceil\), \(T_h=N_h h\in[T,T+h)\), \(S_h=e^{T_h}-1\). Then by Markovianity
\[
D_h(x):=P_h^{N_h}W(x)=
E[(1+(e^{-T_h/\alpha}(x+L_{S_h})_+)^p);
 x+L_{e^{jh}-1}>0\ (j=1,\ldots,N_h)].
\tag{15}
\]
The positive part is only for convenient continuous definition outside the survival event; on this event the endpoint is positive.

As h↓0, \(S_h\downarrow S=e^T-1\) in the limiting sense \(S_h\ge S\), \(S_h\to S\); no monotone dependence of S_h on h is assumed. We show for each fixed x≥0,
\[
 D_h(x)\longrightarrow K_TW(x).
\tag{16}
\]
For any càdlàg realization, the minimum over observation times \(e^{jh}-1\), j=1,…,N_h, tends to the infimum of L over [0,S]. Indeed the grid has maximal gap→0 and starts arbitrarily near 0. Every time in [0,S] can be approximated from the right by a grid point converging to it; right-continuity gives the upper bound for the limiting grid minimum by the path infimum. The lower bound follows because the grid is inside [0,S_h] and the infimum on those intervals converges to the one on [0,S] by right-continuity at S (values just after S cannot drop a fixed extra amount). This reasoning also covers t=S via S_h→S from above. Thus the sampled survival indicators converge a.s. to the continuous one for every fixed x except possibly where \(\inf_{[0,S]} L=-x\). That event has probability zero, by Section2, even for x=0. Also \(L_{S_h}\to L_S\) a.s. by right-continuity. Hence the integrands in (15) converge a.s. to the continuous killed integrand. They are uniformly integrable for x fixed or bounded: choose \(p'\in(p,\alpha)\); the p'-moments of L_{S_h} are uniformly bounded for h≤1 by strict scaling, and the integrands have bounded L^{p'/p} norms. Thus Vitali (or elementary truncation) proves (16).

Moreover the convergence (16) is uniform on every compact x interval [0,B]. For both sampled and continuous expressions, the endpoint weight evaluated with positive part is nondecreasing in x, and the survival event is increasing in x for each realization; the nonnegative product is nondecreasing. The limit \(K_TW(x)\) is continuous in x on [0,B]: for x_n→x, the integrand converges a.s. except at the zero-probability boundary \(M_S=x\); its weights are dominated by a fixed integrable multiple of \(1+(B+|L_S|)^p\). Thus dominated convergence applies. Pointwise convergence of nondecreasing functions to a continuous function on a compact interval is uniform (finite partition and endpoint sandwich); this applies to all h→0, not only nested grids. Dividing by continuous W≥1 preserves uniform convergence of the ratios.

The starting positions outside compact intervals can be controlled directly without boundary estimates. Dropping survival in (15) yields
\[
D_h(x)\le 1+ e^{-p T_h/\alpha} E[(x+|L_{S_h}|)^p].
\]
For \(0<p\le1\), \(E[(x+|L_{S_h}|)^p]\le x^p+E|L_{S_h}|^p\); for p>1 the p-th root is bounded by \(x+(E|L_{S_h}|^p)^{1/p}\). The moments on the right are uniformly bounded for h≤1 and fixed T. Therefore
\[
\limsup_{B\to\infty}\ \sup_{\substack{x\ge B\\0<h\le1}}
\frac{D_h(x)}{W(x)}\le e^{-pT/\alpha},
\tag{17}
\]
since \(T_h\ge T\). Combining compact convergence, (17), and (3) gives
\[
\limsup_{h\downarrow0}\ \sup_{x\ge0}\frac{P_h^{N_h}W(x)}{W(x)}
\le \max\{C e^{-qT}, e^{-pT/\alpha}\}.
\tag{18}
\]
This fixed-block estimate neither assumes uniform conditioned near-zero mass nor makes an illicit interchange of a long time and small mesh. The long-time iteration is done only after obtaining the finite-block uniform bound.

## 6. Iteration and sharp persistence rates

Take any \(\epsilon\in(0,q)\). Choose a finite T≥1 so large that the right side of (18) is strictly less than \(e^{-(q-\epsilon)T}\); this is possible since p/α>q and C is independent of T. Fix this T. For every sufficiently small h, (18) then ensures
\[
 P_h^{N_h}W(x)\le b\,W(x)\quad\text{all }x\ge0,\qquad
 b=e^{-(q-\epsilon)T}<1.
\tag{19}
\]
Positivity of P_h and W≥1 give for each positive integer k,
\[
 P_h^{kN_h}\mathbf1(x)\le P_h^{kN_h}W(x)\le b^k W(x).
\]
For n=kN_h+r, \(0\le r<N_h\), use \(P_h^r\mathbf1\le1\) and positivity to get the same upper bound. Hence for every fixed x≥0
\[
\liminf_{n\to\infty}-\frac1{nh}\log P_x(R_{jh}>0,\,1\le j\le n)
\ge (q-\epsilon)\,\frac{T}{N_h h}.
\tag{20}
\]
The same lower bound holds when the initial position is stationary and constrained positive, because \(E[W(L_1)\mathbf1_{L_1>0}]<\infty\). The outer limit as h↓0 gives at least q−ε, and ε was arbitrary.

Conversely continuous survival through log-time nh implies all sampled values positive. For x>0 the probability of continuous survival is
\[
P(A_{e^{nh}-1}(x))\sim C_* x^\beta (e^{nh}-1)^{-q},
\]
by Section2. Thus for each h the upper limiting rate per unit log-time of the sampled process is at most q, also for stationary initial law by integrating over any fixed bounded interval of positive initial masses with positive probability (monotonicity in x or direct bound). Combining with (20) proves the asserted limit q for all h↓0, for stationary or fixed positive start. In fact this comparison bounds liminf and limsup of logarithmic long-time rates directly; existing HKW rate existence allows the stated Λ and λ notation.

By (12) the sampled process is an AR(1) recursion with a=e^{-h/α} and innovation scale \((1-e^{-h})^{1/\alpha}\), which is irrelevant to its exponential persistence rate by rescaling and independence from positive starting x. These are the exact source Lemma5.1/Theorem5.4 relations. Thus h=α log(1/a) and Λ(a,α,ρ)=λ(h). The limit q of the log-time rate gives (1) and (2). For symmetric laws q=1/2. 

Finally, for physical OU \(dZ_t=-\theta Z_t\,dt+\eta\,dL_t\) with θ,η>0, the stable stochastic integral in its variation-of-constants solution has the same independent increments before discount as a stable process with clock \(\eta^\alpha(e^{\alpha\theta t}-1)/(\alpha\theta)\). This follows by independent stable integral scaling over disjoint intervals (or step-function approximation). Positive spatial rescaling by \((\eta^\alpha/(\alpha\theta))^{1/\alpha}\) and log-time change \(s=\alpha\theta t\) therefore give (12), preserving every sign condition. Thus sampled log-time mesh h corresponds to physical mesh h/(αθ), and the physical rate tends αθq=αθ(1−ρ), equal to the continuous rate. This covers also drifted strictly stable Cauchy because positive integral coefficients scale the drift linearly, exactly as α=1 requires.

## 7. Source and prior

- Mendonça–Smii arXiv2608.17927v3, https://arxiv.org/pdf/2608.17927 . Direct source pp19–20 (PDF pages18–19) Conjectures6.1/6.2 (68)–(71) state exactly our α/2 and α(1−ρ) limit targets; source already proves existence and upper bounds and identifies the continuous-time exponent. §6 Remark6.3 raises rescued-crossing overshoots, which our fixed-block contraction bypasses. Source §3 Lemma3.1 has the stable small-deviation bound for its admissible laws; Remark3.2 explicitly leaves α=1 drifted Cauchy because of the small-deviation estimate. We supply the estimate by classical fluctuation theory in Section2, which is not claimed new in existing cases. Gaussian α=2 dense sampling already known and credited.
- G. Hinrichs, M. Kolb, V. Wachtel, *Persistence of one-dimensional AR(1)-sequences*, arXiv:1801.04485, Theorem1 and proof (stationary Eq10, equality with deterministic rate after Eq12). These establish existence and positivity under finite logarithmic and positive power moments and both innovation signs; strict full-support stable laws here satisfy them. Their regularly-varying-tail conjecture was already disproved for stable innovations in the Mendonça–Smii source, not a new claim of this paper.
- Bingham (1975), fluctuation theory; existing stable supremum work and Gaussian reflection estimate cited by the source. Standard Wiener–Hopf supremum transform at exponential time (Fristedt formula; Sato Eq47.9, Kyprianou Chapter6, or *Asymptotics for the first passage times of Lévy processes and random walks*, publisher https://www.cambridge.org/core/services/aop-cambridge-core/content/view/6357EEC7743C736AB94AFFA1DF31D06C/S0021900200119370a.pdf/asymptotics-for-the-first-passage-times-of-levy-processes-and-random-walks.pdf AppendixA EqA.1 for the infimum version), and standard Karamata Tauberian and monotone density theorems. No new general fluctuation theorem claimed. The explicit small-deviation deduction retains strict self-similarity and bounded density and does not cover non-strict α=1 laws.
- Conventional searches 26 Dec 2026 for exact source identifier, authors, Conjectures6.1/6.2, stable OU dense sampling sharp persistence, and asymmetric Cauchy supremum found the source and its listed problem (EmergentMind), existing Gaussian and fluctuation references and general AR theory, but no matching fixed-block weighted proof of the two conjectures. Repository exact ID query zero. This is a limited conventional priority gate, not proof of priority; further specialist searches and independent audit warranted. No formal verification or external peer review claimed.

All statements are mathematical asymptotic sign-survival facts, not empirical model predictions, finite-parameter exact eigenvalue formulas, or quantitative rates uniform over the stable-law parameters.