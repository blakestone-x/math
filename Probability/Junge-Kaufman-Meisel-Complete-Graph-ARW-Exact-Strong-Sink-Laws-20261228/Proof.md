# Junge–Kaufman–Meisel: exact stationary supremum law and full Gaussian/Ornstein–Uhlenbeck critical strong-sink window

Two independent mathematical/source cold audits passed on the exact frozen proof; not externally verified. No claim of full weak-sink asymptotics or the lattice density conjecture.

## 1. Primary source, statement and prior

Matthew Junge, Harley Kaufman and Josh Meisel, *Scaling limit and density conjecture for activated random walk on the complete graph*, current arXiv:2604.04747v2 (19 May 2026), https://arxiv.org/abs/2604.04747 and https://arxiv.org/pdf/2604.04747. Source §1.1 uses the complete graph on n ordinary vertices with self-loops and one sink, sleep probability p∈(0,1), independent sink probability q_n∈(0,1] per jump, otherwise uniform target among all n ordinary vertices including itself. Let S_n be stationary sleeping count. Source Proposition 5 identifies S_n in law with the first equality of the stationary binomial update process and decreasing boundary. Theorem 1 proves density p iff q_n=e^{-o(n)}. Theorem 3, Eq.(2), proves Gumbel with variance convergence under n^(1/2+ε) ≪ 1/q_n = exp(o(n^(1/3))) for some ε>0; our result concerns the missing strong-sink and transition regimes only. Source §1.5 p5 explicitly predicts persistence of Gaussian behavior through 1/q_n=O(n^(1/2−ε)) with transition around n^(1/2+o(1)). It notes q_n=1 is exactly binomial. The source credits Karlin–McGregor for the Ehrenfest process and explicitly discusses the rate-one urn, sink Poisson clock and OU scaling in §6.2, p10; Járai–Mönch–Taggi §7 earlier heuristically linked OU to the first-order shift. We credit both, the exact sampling theorem of Levine–Liang, and particularly source Proposition 5; no new ARW representation via purgatory claimed.

**Theorem.** Fix p∈(0,1) and σ=√[p(1−p)]. For 0<q<1, let Y_n(t) be the stationary continuous-time sum of n independent Bernoulli(p) coordinates, each refreshed at rate one, and N_β(t) independent Poisson process of rate β=nq/(1−q). Then the exact finite-n identity is

(1)              S_n =_d sup_{t≥0} [Y_n(t)−N_β(t)].

For q=1, S_n is Bin(n,p) as in the source. Put v_n=β/(σ√n), interpreting v_n=∞ when q_n=1. For every sequence with v_n→v∈(0,∞), i.e. q_n√n→σv,

(2)   (S_n−np)/(σ√n) ⇒ H_v := sup_{t≥0} [U(t)−vt],

where U is stationary unit-variance OU with covariance exp(−|t−s|), equivalently dU=−Udt+√2 dB. For every sequence with v_n→∞, equivalently q_n√n→∞,

(3)   (S_n−np)/(σ√n) ⇒ N(0,1).

Both limits hold with convergence of every positive absolute moment (and every integer signed moment). In particular all q√n→∞, not merely a polynomial margin, have exact Gaussian fluctuations and Var(S_n)/n→p(1−p). Critical H_v strictly stochastically exceeds a standard normal in the sense of stochastic dominance and strict at some threshold, with strictly positive mean, and is not any Gaussian. It varies continuously in law and moments with v over (0,∞), tending to standard normal as v→∞ and diverging to +∞ a.s. along v↓0 under the natural common OU coupling. These are exact crossover statements, not an assertion that all smaller q already have Gumbel normalization. The rare weak-sink variance regime prior remains credited.

Live GitHub exact ID and terms Junge Kaufman Meisel, activated random walk complete graph Gumbel, Ehrenfest binomial update all returned no paths. Indexed WRS, LTS, certXiv, AIProofWatch and exact source/title/moving-OU-boundary searches returned source and related original works, no exact crossover or supremum formula located. These are provisional prior checks, not priority assurance.

## 2. Exact time reversal and removal of random horizon

Use source Proposition 5. At discrete steps, starting from Y_0∼Bin(n,p), with probability q a lazy step occurs lowering boundary by one and leaving Y unchanged; otherwise choose coordinate uniformly and refresh with independent Bern(p), leaving boundary unchanged. Let initial boundary n, with equality stopping when Y first equals B (Y≤n initially). Since decrements of B and changes of Y are at most one and do not occur simultaneously, equality is equivalent to first crossing Y≥B. Poissonize by giving each coordinate an independent rate-one refresh clock and an independent rate-β clock to the sink. The total clock rate n+β gives sink probability β/(n+β)=q and each coordinate refresh probability (1−q)/n. Thus the discrete embedded chain is exactly the one in Proposition 5, without changing the sleeping count at stopping. The independent stationary coordinate refresh process Y_n is reversible: for a single coordinate, transitions 0→1 at rate p and 1→0 at rate 1−p satisfy detailed balance for Bern(p); product process reversible, hence the sum reversible.

Fix a threshold k∈{1,…,n}. Let T be the (n−k+1)-st arrival of N_β, so boundary B(t)=n−N_β(t) drops below k at T, having been k just before. Then S_n≥k iff some t in [0,T) has Y_n(t)≥B(t). If the stopping occurs at T this is not counted, because equality there is k−1. Extend Y_n to a two-sided stationary process independent of sink clocks, solely to make reversal convenient.

Condition on all the interarrival lengths up to T. Reversed process (Y_n(T−s):0<s<T) has the stationary path law on that interval by reversibility, independent of these lengths in the following precise sense: conditional on their values, this path is a restriction of the same stationary process law to deterministic interval (0,T). The left/right conventions at its jumps can be chosen by a càdlàg modification; neither changes whether a threshold is reached over a nonzero holding interval. The reversed sink interarrival lengths E_{n−k+1},…,E_1 are iid Exp(β), of exactly the same joint law as fresh forward lengths. At reversed time s∈(0,T) the boundary is k+N'_β(s), except at clock endpoints where the appropriate one-sided limit is used. Here N'_β counts arrivals after the reversal start from those reversed lengths. Indeed between s=0 and E_{n−k+1}, the original boundary is k, and each subsequent reverse arrival increases it by one. The original t=0 event if Y_0=n is also present over a nonzero holding interval until the first clock event, almost surely. At other jumps no sink and coordinate times coincide, and any crossing holds on an interval of positive length; strict [0,T) and values at endpoints thus cause no extra event. The reversed s=0 limit corresponds to the original pre-T boundary k, not B(T)=k−1; including s=0 in the reversed event agrees a.s. with inclusion of a sufficiently short positive interval.

We may extend the reversed sink interarrivals by new independent Exp(β) variables. Conditional on their whole sequence use one independent stationary Y_n on [0,∞), whose restriction agrees with the preceding conditional law. T is now its (n−k+1)-st sink time. Hence

P(S_n≥k)=P(exists 0≤s<T : Y_n(s)−N'_β(s)≥k).

But Y_n≤n always, N'_β(s)≥n−k+1 for s≥T; the difference is at most k−1 there. So the horizon can be removed exactly. The supremum of Y_n−N'_β is an integer in [0,n] (at s=0 it is Y_n(0)≥0); it is measurable, eventually below zero and attained on a finite interval a.s. Equality of all integer tails proves (1). At q=1 the original Y never changes before enough sinks, so exact binomial as already stated by the source.

## 3. A uniform moment bound and stationary functional limit for the urn

Set X_n(t)=(Y_n(t)−np)/(σ√n). For independent refresh coordinates initially stationary, X_n(0) has uniformly bounded moments of every fixed order by Hoeffding's inequality for bounded independent variables. Drift of Y_n is np−Y_n; the martingale representation for the normalized process is

X_n(t)=X_n(0)−∫₀ᵗ X_n(s) ds+M_n(t),

where M_n jumps by ±1/(σ√n) (self-refreshes cause zero), its predictable quadratic variation is

⟨M_n⟩(t)=∫₀ᵗ [p(n−Y_n(s))+(1−p)Y_n(s)]/(σ² n) ds.

The density is bounded by a p-dependent fixed constant. For every real r≥2 and all n, the stationary process obeys

(4) sup_n E [sup_{0≤s≤1}|X_n(s)|^r] <∞.

Indeed the martingale BDG inequality and bounded jumps / expected bracket imply a uniform r-th moment of the unit-window martingale maximum. More explicitly the exponential martingale Bernstein bound for bounded jumps J=1/(σ√n)≤1/σ and bracket≤C gives P(sup|M_n|>x)≤2 exp[−x²/(2(C+Jx/3))], whose moments are uniformly finite. Grönwall bounds sup|X_n| by e (|X_n(0)|+sup|M_n|). By stationarity (4) holds over every deterministic unit interval. The same calculation, using Doob L² on a time window δ≤1, gives

(5) E sup_{0≤s≤δ}|X_n(s)−X_n(0)|² ≤ C δ

uniformly in n: martingale sup second moment ≤4Cδ, drift square ≤δ² sup_{[0,1]} E or the sup bound (4).

On any compact time interval, X_n ⇒ stationary OU U in the Skorokhod topology, with continuous limit. For finite-dimensional distributions, each X_n coordinate sum is a normalized sum of independent centered Bernoulli path vectors; multivariate CLT applies, and the covariance of an individual coordinate at times t,s is σ² e^{−|t−s|}, since if refreshed at least once it is independent of its earlier value. Thus joint vector Gaussian limit with OU covariance. Tightness follows from the above martingale representation: the jump bound goes to zero; conditional expected squared martingale increment at bounded stopping times on intervals length δ is ≤Cδ, and the stopped drift bound is ≤δ sup|X_n|, with the latter tight on any compact interval by (4) and covering. This is Aldous' criterion, and ordinary compact containment follows from same bounds. The stationary Gaussian limit with this covariance is the claimed OU, and is continuous. Consequently uniformly continuous functionals on compact time windows, including maxima, converge by continuous mapping. No strong approximation of long urn trajectories needed.

## 4. Uniform localization and uniform integrability for all v_n bounded away from zero

For q<1, by (1) we can use the normalized count in law as

Z_n = sup_{t≥0} [X_n(t)−N_β(t)/(σ√n)].

It is always ≥X_n(0). Suppose v_n≥v_*>0, so β≥σv_*√n. For each integer j≥1 let A_j={N_β(j)<βj/2}. The standard Poisson Chernoff bound gives P(A_j)≤exp(−c βj). Let A=union of all A_j. Then P(A)≤C exp(−c'√n) for all sufficiently large n, uniformly over the indicated v_n; constants can depend on p,v_*. On Aᶜ, every t∈[j,j+1], j≥1, has N_β(t)/(σ√n)≥v_n j/2≥v_* j/2. This is a deterministic consequence of clock monotonicity on this one good event. Set W_{n,j}=sup_{j≤t≤j+1}|X_n(t)|. All its moments are uniformly bounded by (4). In particular for any L≥2 and level K≥0, on Aᶜ,

P(exists t≥L with X_n(t)−N_β(t)/(σ√n)>−K, Aᶜ)
≤ Σ_{j≥floor L} P(W_{n,j}>v_*j/2−K).

For sufficiently large L (relative to K), using order r>1 moments yields C Σ_{j≥floor L} j^(−r)→0 uniformly. Together with P(A) and X_n(0) tight, this shows that maxima over [0,L] agree with the full supremum up to a probability tending to zero when n→∞ then L→∞: on {X_n(0)≥−K}, any competing late maximum must exceed or equal −K; use threshold −K−1 above to cover equality, then K→∞.

For moment convergence, lower tail satisfies (−Z_n)_+≤|X_n(0)|. For upper tail and x≥1, on Aᶜ a maximum >x requires W_{n,0}>x or W_{n,j}>x+v_*j/2 for some j≥1. Thus

P(Z_n>x,Aᶜ) ≤ C_r Σ_{j≥0}(x+v_*j/2)^(−r) ≤ C'_r x^(1−r).

On A the boundedness of Y_n and nonnegativity of Poisson clock give |Z_n|≤C√n on both sides. Therefore E[|Z_n|^m;A]≤C_m n^(m/2) exp(−c'√n)→0 for every fixed m>0. The polynomial good-event bound with r>m+2 supplies tail uniform integrability of all positive absolute moments. Finite exceptionally small n are irrelevant; if q_n=1 in a fast subsequence Z_n=X_n(0), so moment convergence is automatic there. All signed integer moments follow from the same UI. This proof uses the exact nonnegative penalty and does not require independence of urn values at different times.

## 5. Critical OU window and full fast Gaussian regime

If v_n→v∈(0,∞), then on a fixed [0,L] the process N_β(t)/(σ√n) converges uniformly in probability to vt: Poisson martingale Doob bound gives

E sup_{t≤L}|N_β(t)−βt|²/(σ² n) ≤4βL/(σ²n)→0,

since β=O(√n). Deterministic mean βt/(σ√n)=v_n t. Joint convergence with X_n to U and deterministic line follows by the functional limit, so each compact-time supremum converges to sup_{0≤t≤L}[U(t)−vt]. Stationary OU has finite all-order unit-max moments, so the same localization proof with deterministic drift ensures its supremum finite and late-window competitors negligible; Borel–Cantelli from those unit bounds also shows U(t)/t→0 a.s., so maximum attained. Taking n→∞ then L→∞ yields (2). Previous UI proves all moments.

If v_n→∞, choose δ_n=v_n^(−1/2)≤1 for n large (q<1). Then δ_n→0 and v_nδ_n=√v_n→∞. On [0,δ_n], by (5) and nonnegative penalty, the maximum lies between X_n(0) and X_n(0)+o_P(1). On [δ_n,1], with probability tending to one N_β(δ_n)≥βδ_n/2 by Chernoff, since βδ_n=σ√n√v_n→∞. Thus the penalty there≥v_nδ_n/2→∞; unit-window urn maximum is tight, so this interval cannot improve over X_n(0) w.h.p. For [1,∞), use the same good event A and union over j≥1 of stationary moment bounds at thresholds v_n j/2−K, obtaining O(v_n^(−r)) for fixed K large enough, and P(A)→0. Hence Z_n−X_n(0)→0 in probability. The initial Binomial CLT gives (3), and UI gives all moments. Allowing q_n=1 values causes no issue by exact binomial law. This proves the whole fast regime without a polynomial gap.

## 6. Nature of the critical law and parameter dependence

Use one stationary OU path for all v>0. Since U(t)/t→0 a.s., on each compact interval of positive slopes the supremum can be restricted pathwise to a finite random horizon: if slopes ≥v_*, beyond some T all U(t)−v_*t<U(0)−1. Hence H_v is almost-sure continuous and nonincreasing as function of v>0. The same unit-window moment bounds give integrable dominating |H_v|^r over compact positive slopes (lower bound U(0), upper H_{v_*}), so moments are continuous. As v→∞, continuity of U at zero plus sublinear growth at infinity give H_v→U(0) a.s. (outside a small interval all ratios [U(t)−U(0)]/t have finite supremum); moments follow by domination. As v↓0, H_v increases to sup_{t≥0} U(t)=∞ a.s., since stationary OU is ergodic and every upper level has positive normal probability. These statements use standard stationary OU ergodicity (its covariance decays exponentially).

H_v≥U(0) and E H_v>E U(0)=0: there is positive probability U(1)−v>U(0), since U(1)−U(0) is a nondegenerate centered normal. Thus it is strictly stochastically larger than standard normal (not identical). To show it is not any shifted/rescaled Gaussian, we verify

(6) log P(H_v>x)=−x²/2+O(log x) as x→∞ for each fixed v>0.

Lower bound is ordinary normal upper tail by including t=0. For upper bound partition [0,∞) into intervals [jδ,(j+1)δ] with δ=x^(−4). OU unit-variance stationary Gaussian, continuous paths, and m_δ=E sup_{0≤s≤δ}U(s)≤C√δ (e.g. OU martingale/Doob and drift, subtract U(0) of mean zero). Gaussian Borell–TIS inequality for this compact index supremum gives P(sup interval U≥x+vjδ)≤exp[−(x+vjδ−m_δ)²/2] for x sufficiently large. Stationarity, union bound, and (A+y)²≥A²+2Ay with A=x−m_δ>0 give

P(H_v>x) ≤ exp(−A²/2) Σ_{j≥0} exp(−A vjδ)
          = exp(−A²/2)/(1−exp(−Avδ)).

Here A=x−O(x^−2), denominator reciprocal grows O_v(x³); hence log upper ≤−x²/2+O(log x). This proves (6). If H_v were a nondegenerate Gaussian N(μ,s²), its log upper tail would be −x²/(2s²)+(μ/s²)x+O(log x). Comparing (6) forces s²=1 and μ=0, contradicted by the strict positive mean. Degenerate Gaussian impossible by unbounded upper tail. Thus the critical scaling limit is genuinely neither Gaussian nor the source's Gumbel; the latter has log upper tail asymptotic linear and also cannot satisfy (6).

## 7. Limits and remaining question

The finite-n reversal/supremum identity (1) is an exact all-parameter distributional consequence of the source's purgatory Proposition 5 and stationary reversible Ehrenfest urn, not a new stabilization algorithm. It identifies stationary count law through the OU crossover and all strong sinks. The known Gumbel theorem covers a substantial but separate weak-sink range. We do not claim here uniform small-v Gumbel asymptotics or arbitrary exponentially weak sinks; the source's Theorem1 density statement remains prior. No graph without self-loops or interacting lattice dimension conjecture is inferred. Both independent cold mathematical/source audits checked threshold endpoint conventions, conditional reversal, removal of horizon, uniform tail/moment proof, and primary prior. No numerical simulation required.
