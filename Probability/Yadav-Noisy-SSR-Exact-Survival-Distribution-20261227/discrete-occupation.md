# Discrete noisy sample-space reduction: joint local times, exact first-hit law, and complete random occupation-profile crossover

AI-assisted companion dated 27 December 2026. Two independent internal mathematical audits passed for the distinct proof; priority provisional. Same research program.

## 1. Source and conventions

A. C. Yadav, “Correspondence between noisy sample space reducing process and records in correlated random events,” Physical Review E 96, 032134 (2017), DOI 10.1103/PhysRevE.96.032134, arXiv:1609.05727v2, https://arxiv.org/pdf/1609.05727. Printed p. 2 specifies the finite noisy SSR with uniform descending move and random move to a different site. Printed pp. 2–3 distinguish first-hit and occupancy probabilities, define visit counts, and deduce survival mean from their sum (Eqs. (6)–(7)). Printed p. 4, Eq. (11) suggests the record/site-visit equivalence, with exponent λ(c)=1−θ(c); the proposed equality of statistics is stronger than equality of exponents. The source's Zipf exponent itself is already known.

The exact product for mean visits of a uniform-start excursion is prior-derived: B. Corominas-Murtra, R. Hanel and S. Thurner, “Understanding scaling through history-dependent processes with collapsing sample space,” PNAS 112 (2015), arXiv:1407.2775v3 https://arxiv.org/pdf/1407.2775, printed p. 3, Eqs. (3)–(6), especially the exact stationary ratio product displayed between (5) and (6). Their reinjected process has ratio of stationary occupation probabilities equal to the expected occupation per cycle with terminal visit as normalization. The interior Green product below must not be called new. Their p. 2 Eq. (1) also proves the pure SSR first-hit law 1/i. Pure survival statistics and the record-renewal formula are prior: arXiv:1602.08413 and the generalized Sparre Andersen theorem, respectively. The distinct scope here is arbitrary-start killed Green/first-hit and repeated-visit law, complete multivariate generating function and joint random occupation measures in the full varying-noise phase diagram. A direct public repository exact-ID search for 1609.05727 on 27 December returned zero file matches; this is provisional, not a priority certificate. The preceding lifetime and continuous companions are credited as part of this same research program.

Initially work with the inclusive-reset model on {1,...,N}, N≥2. From i≥2 the next site is chosen uniformly among {1,...,i−1} with probability λ∈[0,1], or uniformly among all N sites with probability q=1−λ. Stop forever on first hitting 1. Start at i unless stated otherwise, especially i=N. Put T=inf{t≥0:X_t=1} and V_j=Σ_{0≤t<T}1{X_t=j}, 2≤j≤N; so T=Σ V_j. This convention includes the starting state and excludes the deterministic terminal state. If source counts the updates instead, replace one initial visit by one terminal visit. No interior count changes when starting at N.

Source's exclusive reset to another site with downward mixing probability p corresponds exactly to the above model after deleting holding steps: λ=p(N−1)/(N−p), h=q/N=(1−p)/(N−p). At each transient site the inclusive transition has self-holding probability h, independent of the site, and its conditional nonholding transition has the exclusive probabilities. One may independently insert a geometric(1−h) positive number of copies of each exclusive preterminal visit. This gives the exact coupling including absorption. Consequently first-hit probabilities are unchanged, inclusive expected visit counts are 1/(1−h) times exclusive counts, and the two models have identical limiting laws below after translating parameters.

## 2. Exact finite multivariate PGF

For arbitrary real marks z_j∈[0,1], let g_i(z)=E_i ∏_{j=2}^N z_j^{V_j} and g_1=1. Write S_i=Σ_{j=1}^i g_j. The first-step equations give
[
 g_i=z_i\bigl(\lambda S_{i-1}/(i-1)+qS_N/N\bigr),\qquad
 S_i=(1+\lambda z_i/(i-1))S_{i-1}+qz_i S_N/N .
]
Define P_1=1, Q_1=0, and for 2≤i≤N,
[
 P_i=\prod_{k=2}^i(1+\lambda z_k/(k-1)),\qquad
 Q_i=\sum_{k=2}^i z_k\prod_{\ell=k+1}^i(1+\lambda z_\ell/(\ell-1)).
]
Induction gives S_i=P_i+qS_NQ_i/N; evaluating at i=N solves the scalar equation:
[
 \boxed{S_N=\frac{P_N}{1-qQ_N/N},\quad
 S_i=P_i+\frac{qQ_iP_N}{N(1-qQ_N/N)},\quad g_i=S_i-S_{i-1}.}
]
All denominators are positive. At z=1 absorption is a.s. (pure descending when q=0, and when q>0 a reset to 1 has uniformly positive probability at each step), hence S_N=N and 1−qQ_N(1)/N=P_N(1)/N>0. The nonnegative coefficients of Q imply positivity for 0≤z≤1. This PGF determines the entire joint visit law, including occupancy correlations and all finite moments. For the exclusive model substitute inclusive marks z'_j=z_j/(1−h+h z_j), because the conditional positive geometric multiplicity PGF at z'_j is z_j. This inversion lies in [0,1].

## 3. Exact killed Green and first-hit laws

Introduce an independent coin at every update to decide downward or reset. An attempt begins at i and follows a strictly descending pure path until either hitting 1 before a reset or first using a reset. Let a_i be its success probability. From a_1=1 and a_i=λΣ_{k<i} a_k/(i−1), induction gives
[
 a_i=\prod_{m=1}^{i-1}\frac{m-1+\lambda}{m},\quad
 r:=N^{-1}\sum_{i=1}^N a_i
 =\frac{\Gamma(N+\lambda)}{\Gamma(N+1)\Gamma(1+\lambda)}.
]
The product is interpreted literally at λ=0, giving a_i=0 for i>1. The identity for r follows by telescoping the recurrence, or induction of the binomial-series coefficients.

For j≥2 let b_i^j be the probability an attempt visits j before ending. Then b_i^j=0 for i<j, b_j^j=1, and
[
 b_i^j=\frac{\lambda}{i-1}\prod_{m=j}^{i-2}(1+\lambda/m),\quad i>j.
]
Indeed the same partial-sum recursion starts at b_j^j=1. Thus for a uniform initial site the mean number of visits to j within an attempt (at most one) is B_j=N^{-1}∏_{m=j}^{N−1}(1+λ/m). Following a failure, the reset destination is an independent uniform start for the next attempt. The renewal equation for a uniform-start full path gives B_j/r visits on average, where
[
 v_j:=B_j/r=\frac{\Gamma(j)\Gamma(1+\lambda)}{\Gamma(j+\lambda)}.
]
This recovers the exact stationary product of Corominas-Murtra et al. for the corresponding killed uniform-start excursion, not a novel formula for Zipf means.

For arbitrary start i, expected visits are therefore
[
 \boxed{U_{ij}:=E_i V_j=b_i^j+(1-a_i)v_j.}
]
For i=N and 2≤j<N, b_N^j=a_Nv_j (literal at λ=0), so U_Nj=v_j exactly, independent of N other than the range. With j=N the initial visit contributes the boundary correction U_NN=1+(1−a_N)v_N = v_N+(N−1)/(N−1+λ). More generally U_jj=1+(1−a_j)v_j. The identity a_jv_j=λ/(j−1+λ) is direct from the products. Absorption probabilities are 1 for all transient starts, and terminal site 1 is visited once if included.

By the strong Markov property at the first visit to j,
[
 H_{ij}:=P_i(V_j>0)=U_{ij}/U_{jj}.
]
Conditional on V_j>0 the total number of visits to j is geometric on {1,2,...} with mean U_jj: after each visit, the probability of a further return before absorption is the same, by the Markov property, and finite expected total count implies it is <1. Explicitly P_i(V_j=k)=H_{ij}U_{jj}^{-1}(1−U_{jj}^{-1})^{k−1} for k≥1. In particular for N>j the exact first-hit probability is v_j/[1+(1−a_j)v_j]. This distinguishes first-hit probability and occupation count (different for noisy SSR), including endpoints λ=0 (v_j=1, first-hit probability 1/2 for interior j), and λ=1 (v_j=1/j; no repeat visits).

### The proposed record correspondence at individual sites

Fix physical p∈(0,1), and take j→∞ with j<N→∞. The corresponding inclusive λ differs by O(1/N); gamma ratio uniformly gives v_j∼Γ(1+p)j^{-p}. Since v_j→0, first-hit probability has the same asymptotic. The exclusive adjustment 1−h→1 does not change the expected-count coefficient. On the drifted Cauchy-walk side the source chooses upper records relative to X(0)=0 (printed p. 4, discussion following Eq. (12)); θ=P(X(k)>0)=1/2+arctan(c)/π is constant in k, and matched parameter is θ=1−p. Reverse increments at time j: upper-record probability equals positive survival through j. Generalized Sparre Andersen gives generating series (1−z)^{-θ}, hence for time j it is Γ(j+θ)/(Γ(j+1)Γ(θ))∼j^{-p}/Γ(1−p). Consequently the ratio of the actual SSR first-hit (or expected visit count) to the record probability converges to Γ(1+p)Γ(1−p)=πp/sin(πp)>1. The same power exponent is correct; equality of the unnormalized marginal probabilities with exact leading constant is false. This supplements the lifetime disproof and does not refute the source's exponent-only Eq. (11). A separately normalized rank profile could have the same exponent and is not ruled out by this comparison.

## 4. Full many-reset random occupation measure

Let N→∞ and allow λ=λ_N, q=1−λ to vary arbitrarily. Put L=log N. Assume qL→∞. Set
[
 M_N=\Gamma(1+\lambda)N^q/q,\qquad
 s_j=q\log(N/j),\qquad
 \Xi_N=M_N^{-1}\sum_{t<T}\delta_{s_{X_t}}
]
for start N, a finite nonnegative random measure on [0,∞). Let m(ds)=e^{-s}ds. Then
[
 \boxed{\Xi_N\Rightarrow E m,\quad E\sim\operatorname{Exp}(1)}
]
in the weak topology of finite measures, including total mass. All finite joint moments of bounded-test integrals converge, including products of integer powers of real signed bounded continuous tests. Thus the lifetime and all profile integrals converge jointly; a single exponential multiplier governs the full limiting shape.

**Mean.** Uniformly over λ∈[0,1] and integer j≥2, Stirling's ratio estimate gives v_j=Γ(1+λ)j^{-λ}(1+O(1/j)). The error summed over all j is O(log N), hence o(M_N), since L/M_N=O(qL e^{-qL}). The boundary correction at N is ≤1. For a fixed s≥0, J=⌊N exp(−s/q)⌋→∞, because qL→∞. The integral test, uniform over λ∈[0,1), gives Σ_{j≤J} j^{-λ}=(J^q−1)/q+O(1). Dividing by N^q/q yields e^{-s}+o(1); changing the floor, deleting j=1, and the extra N atom contribute o(1). Consequently E Xi_N([s,∞))→e^{-s}, including s=0, and the deterministic mean measures converge weakly to m.

**Attempt decomposition.** From its start, generate independent pure descent and geometric(q) G on {1,2,...} (the number of updates until the first reset). An attempt contains D=min(T_pure,G) preterminal visits, including the current site when a reset is made but excluding the reset destination. Success is T_pure<G; an initial or reset start at 1 gives length zero and immediate success. Since q>0 eventually, E[(qG)^2]≤2 and more generally sup_{q∈(0,1]}E[(qG)^p]<∞ for each fixed p>0, by P(qG>t)≤exp(1−t). All attempts after the initial reset have independent uniform starts and independent pure paths and coins. Their success probability r above satisfies r∼N^{-q}/Γ(1+λ)→0 and rqM_N→1; the initial success probability a_N tends to zero (a_N≤C N^{-q} for N≥2 uniformly λ, including λ=0).

The initial attempt contributes expectation ≤1/(qM_N) to Xi_N total mass. Conditional on initial failure, the number K of failed uniform attempts before terminal success has the geometric-failures law P(K=k)=(1−r)^kr. Conditional on K, their reward measures are independent, with common failed-attempt conditional distribution, and independent of the final successful reward (this is simply the product of independent attempts conditioned on their indicator sequence). The scaled terminal reward has expectation bounded by
[
 (qM_N)^{-1}E[qD\mid\mathrm{success}]
 \le \sqrt{2}/(qM_N\sqrt r)=O(\sqrt r)=o(1).
]
Each failed measure, multiplied by q, has total-mass second moment ≤2/(1−r).

Write m_{f,N}=E[q × failed reward | failure], where each reward places unit atoms at the logarithmic coordinates of visits. The exact decomposition of E Xi_N, just obtained, is the negligible initial term plus
[
 \frac{1-a_N}{qM_N}\left(\frac{1-r}{r}m_{f,N}+E[q\,\mathrm{reward}\mid\mathrm{success}]\right).
]
The scalar coefficient of m_{f,N} tends to 1 and the residual tends to zero in total variation. Therefore m_{f,N}⇒m, with total masses converging. For any bounded continuous f, the conditional variance of the sum of centered failed q-rewards is ≤2K||f||_∞²/(1−r). Since r² E K=r(1−r)→0, multiplication by r makes the centered sum vanish in probability. Combining rqM_N→1 with rK⇒Exp(1), the initial and terminal terms and the event of initial success are negligible. Hence for each finite family of bounded continuous functions f, jointly Xi_N(f)−rK m(f)→0 in probability, using an auxiliary independent K on the negligible initial-success event if needed.

To upgrade to random finite measures in weak topology, restrict BL tests (Lipschitz norm ≤1 and sup norm ≤1) to [0,S], where they have finite uniform ε-nets by Arzelà–Ascoli; extend representatives continuously to the full half-line by constants. The total masses of Xi_N and rKm are tight, and E Xi_N((S,∞)) and E[rK m((S,∞))] are small by the deterministic mean tail convergence and E rK≤1. Markov's inequality, the finite family result, and then ε→0 and S→∞ give bounded-Lipschitz distance between Xi_N and rKm tending to zero in probability. This proves the boxed assertion.

**Moments.** For each fixed integer p≥2, each scaled failed q-reward total has conditional p-moment ≤C_p/(1−r). Conditional Jensen for a sum of K nonnegative such terms gives E[(rΣ_{i≤K} qD_i)^p]≤C_p E[(rK)^p]/(1−r), uniformly bounded as r→0. Initial scaled p-moment is bounded. The success scaled p-moment is ≤(qM_N)^{-p}C_p/r=O(r^{p−1}). Therefore all fixed-order normalized lifetime moments are uniformly bounded, using p above any target joint moment order to obtain uniform integrability. This also independently justifies moment convergence for the occupation measures.

## 5. Finite logarithmic crossover, including the pure endpoint

Suppose qL→a∈[0,∞). Use coordinates y_j=log(N/j)/L∈[0,1] and define Upsilon_N=L^{-1}Σ_{t<T}δ_{y_{X_t}}. For a>0 let K be geometric failures with success parameter e^{-a}; conditional on K, G_1,...,G_K independent with the law Exp(a) conditioned to be <1. Equivalently take these iid independently of K. Then
[
 \boxed{\Upsilon_N\Rightarrow\mathcal U_a(dy)=dy+\sum_{\ell=1}^K1_{[0,G_\ell]}(y)dy\quad\text{on }[0,1].}
]
At a=0 the right side is just Lebesgue measure (K=0). Total mass equals 1+ΣG_l, the known crossover lifetime random variable; the law of the full profile now additionally records its random step heights and descending endpoints. For each bounded nonnegative continuous f the exact limit Laplace functional is
[
 E e^{-\mathcal U_a(f)}=
 \frac{e^{-a-\int_0^1 f(y)dy}}
 {1-\int_0^1 a e^{-at-\int_0^t f(y)dy}dt}.
]
All mixed bounded-test moments converge.

**Pure path profile.** For a pure strictly descending path started at i>1, the transient site i occurs once. The indicators for all sites 2≤j<i are mutually independent Bernoulli(1/j). Proof: if the path visits exactly a prescribed subset S⊂{2,...,i−1}, in decreasing order and then 1, multiplication of transition probabilities gives (i−1)^{-1}∏_{j∈S}(j−1)^{-1}. The product of independent Bernoulli probabilities gives the same expression because ∏_{j=2}^{i−1}(1−1/j)=1/(i−1). Thus the full pure visit process has this exact representation (not merely equal expected counts).

A deterministic initial site i with log i/L→1 has pure-profile cumulative count at y≤u, divided by L, converging to u for every u∈[0,1]. Indeed the mean is the appropriate harmonic sum over j between N^{1−u} and i−1, plus the possible starting atom, divided by L, and differs from u by o(1) (the starting gap is |log i/L−1| and integer endpoints are O(1/L)). The variance is at most Σ_{j≤N}1/j divided by L², or O(1/L). A uniform random i satisfies log i/L→1 in probability since P(i<N^{1−η})≤N^{-η}; conditional on i the variance bound remains uniform, proving the same result unconditionally. Monotonicity and finite deterministic grids give uniform CDF convergence in probability to u, including total mass T_pure/L→1. Pure paths are strictly increasing in y, so the profile of their first D transient visits has cumulative count exactly min(full pure cumulative count,D/L). This formula holds for arbitrary cutoffs D≤T_pure, including 0.

**One attempt and geometric composition.** Independently of the pure path, G/L⇒Exp(a) when a>0 and qL→a; if a=0, G/L→∞ in probability (put G=∞ at q=0). Therefore at a>0 the success indicator 1{T_pure<G} and the attempt measure converge jointly to the indicator that Exp(a)>1 and restricted Lebesgue to [0,min(Exp(a),1)], respectively; ties in the limit have probability zero. At a=0 success occurs with probability tending to one and measure tends to full Lebesgue. All attempts are independent before selecting the first success, initial N and later uniform starts having the same asymptotic law. Fixed finite families consequently converge jointly to independent copies. Their stopping index is tight: the uniform-start success probability r→e^{-a}, and the probability of more than J failed attempts is bounded by (1−r)^{J−1} for J≥1 (allow the first deterministic start to fail). Truncate after J attempts, use finite-product convergence including all marks, and then let J→∞. This proves the boxed result; conditioning a failed gap below 1 gives the truncated exponential law; the successful attempt gives full Lebesgue. The Laplace functional is the sum of the geometric series of first-success and failed-weight factors in the display.

**Moments including a=0.** The pure T_pure≤1+Σ_{j=2}^{N−1} Bernoulli(1/j) stochastically, so its pth moment divided by L^p is bounded uniformly over all starts and N≥2 (e.g., expand integer powers into factorial moments bounded by powers of the harmonic mean). Since D≤T_pure, every attempt has a uniform p-moment of D/L. The event that the kth uniform attempt is reached depends only on earlier attempts and is independent of kth length; its probability is at most (1−r)^{k−1}, k≥1 when indexing after the initial attempt. Minkowski in L^p, p≥1, yields a uniform bound on the normalized full sum via the convergent geometric series Σ(1−r)^{(k−1)/p}, since r is bounded away from zero. This avoids conditioning on failures when a→0. Thus moments of every finite product of bounded-test integrals converge by uniform integrability.

## 6. Actual exclusive-reset model and arbitrary oscillating noise

Write p=p_N for physical downward probability and q_ex=1−p. Then q_inc=N q_ex/(N−p) and h=q_inc/N≤1/N. In the finite-crossover regime q_inc L−q_ex L→0. In the many-reset regime q_inc/q_ex→1 and |q_inc−q_ex|L=O(L/N), so the normalizations M_N in the two parametrizations have ratio tending to 1 by continuity of Gamma and exponentiation. Coordinates s_j differ by at most |q_inc−q_ex|L→0; y_j are identical. By the exact holding coupling, inclusive extra mass over the exclusive path has mean h/(1−h)E T_ex, hence normalized expectation tends to zero by the already-proved inclusive mean bounds and T_ex≤T_inc in that coupling. The BL metric then gives the same weak random-measure limits; moments follow by bounding exclusive total mass by inclusive total mass, with equivalent normalizations. The source's endpoint convention change of one starting and one terminal visit is also negligible in either scaling. Every subsequence of arbitrary p_N has a further subsequence with q_ex log N converging to a∈[0,∞] in the compactified line, so these two alternatives are the complete regime classification at the stated regime-dependent coordinate/normalization (without claiming a single limit when this parameter oscillates).

These results characterize the random empirical profile of one trajectory up to absorption, rather than the stationary occupation of the reinjected model, and do not assert any physical data or experiential validation. The known exact stationary product, pure visitation, Sparre Andersen marginal law and previous same-program survival and continuum results are credited; new claims remain candidates pending independent mathematical and prior review.
