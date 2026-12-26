# Strong law and sharp endpoint fundamental-diagram asymptotics for Blank's random weak-normalized continuum exclusion

Mathematical manuscript, 26 December 2026. Two independently assigned cold mathematical audits passed on exact frozen source SHA256 a01718478a7be41b6825be7edeabda8f8c1c749c0c671c4456e7202bc1c7b96b. No external acceptance or settled first-priority claim.

## 1. Primary question and prior

M. Blank, “Metric properties of discrete time exclusion type processes in continuum,” J. Stat. Phys. 140 (2010), 170–197, DOI10.1007/s10955-010-9983-y, arXiv:0904.4585v2, https://arxiv.org/pdf/0904.4585. The source §1 pp.2–4 defines nonnegative iid bounded velocities in BOTH labels and time and weak normalization moving as far as the current gap permits. Section 2 defines configuration density, §4.1 proves common asymptotic-velocity bounds under dynamical coupling, and §7.6 p26 expressly conjectures a deterministic LLN in the random setting. We solve this weak-normalization LLN for every bounded iid velocity law and every deterministic initial configuration of defined density (indeed only a right asymptotic spacing is needed). We do not resolve the separate strong-normalization, signed conflicting-motion, nearly-successful-coupling or invariant-measure uniqueness conjectures.

Material prior: Blank's own “Stochastic stability of traffic maps”, Nonlinearity 25 (2012), 3389, arXiv:1210.2236, https://arxiv.org/pdf/1210.2236, Section 5 and Corollary7 explicitly solve the Bernoulli slow-particle law: proposed jumps v or zero, and transfer from lattice to continuum. Its discussion before §2 (document lines253–264) says the earlier broad iid local velocity setting remained conditional on invariant measures, then derives explicit speed for this particular model. His 2011 heterogeneous-continuum paper arXiv:1105.4232 concerns deterministic obstacles; related later “Discrete time TASEP in heterogeneous continuum” treats jump probabilities and auxiliary lattice dynamics. Min-plus traffic formulation for finite rings and particular two-valued velocity laws is prior Baccelli et al., “A min-plus derivation of the fundamental car-traffic law” (2004), primary https://jpquadrat.github.io/bouchonIEEE17.pdf. The strict-weak directed FPP geometry and Legendre-dual connection to parallel TASEP are also prior (e.g. Knizel–Petrov–Saenz arXiv:1808.09855 Appendix A.3; recent McKeown arXiv:2510.19159, strict-weak FPP, Busemann and particular integrable laws). We do not claim invention of min-plus or FPP approaches. For the universal large-spacing asymptotic we use Martin “Limiting shape for directed percolation models”, Ann. Probab. 32 (2004), arXiv:math/0301055, https://arxiv.org/pdf/math/0301055, Corollary2.5(ii) exact near-axis first-passage expansion for bounded weights. This is essential prior and not a new FPP shape theorem.

Direct current source/author and exact random weak-normalization/continuum velocity/shape searches retrieved these priors, not a later exact all-law Blank LLN and sharp edge expansion. Live repo source ID 0904.4585 returned zero, but specialist archive coverage incomplete and novelty provisional. This is a mathematical traffic model, not a validated empirical speed prediction.

## 2. Full weak-normalization theorem

Let (V_i^t)_{i∈Z,t≥0} be iid law V supported on [0,v], v<∞. For particles of radius r≥0 in admissible ordered configuration x_i^t, the source weak-normalization dynamics is
    x_i^{t+1}=x_i^t+min(V_i^t,x_{i+1}^t−x_i^t−2r)
             =min(x_i^t+V_i^t,x_{i+1}^t−2r).                       (1)
Write y_i^t=x_i^t−2ri, so y_i^{t+1}=min(y_i^t+V_i^t,y_{i+1}^t), and y_i^t is nondecreasing in i. Suppose for one, hence every, fixed i the right free spacing tends to h∈[0,∞]:
    (y_{i+m}^0−y_i^0)/m→h  as m→∞.                              (2)
For finite positive source density ρ satisfying the source definition, h=1/ρ−2r by count inversion (see below). Then simultaneously for all fixed particles almost surely,
    (x_i^n−x_i^0)/n → μ_V(h),                                    (3)
where μ_V(h) is deterministic and depends only on the common velocity law and h. Endpoint h=∞ has limit E V. All convergence also holds in every finite L^p for the bounded normalized displacement.

Here is an exact variational formula valid for every distribution V. Let W_{m,j} be independent copies of V on the nonnegative integer quadrant. Give directed east edges cost h (deterministic) and north edges cost W at their departure vertex. Let A_n(h) be the minimum cost among all n-step directed paths starting at origin, endpoint freely chosen on m+j=n. Then
    μ_V(h)=lim_n E A_n(h)/n = inf_{n≥1} E A_n(h)/n.                 (4)
Equivalently, if f_SW(s,t) is the strict-weak directed first-passage shape with east edges zero and north edges W,
    μ_V(h)=min_{0≤s≤1}{h s+f_SW(s,1−s)}.                         (5)
The shape exists and is continuous for this bounded law; proof below. No closed expression for arbitrary V is claimed. Formula (4) is an explicit finite-horizon subadditive characterization with deterministic monotone envelope inf_n.

In particular μ_V(0)=0, μ_V is nondecreasing, concave, and 1-Lipschitz in h≥0. Denote a=ess inf V, m=EV, σ²=Var V.
* If V=a a.s., μ_V(h)=min(h,a).
* For nonconstant V, μ_V(h)=h for 0≤h≤a. For every finite h>a,
    a<μ_V(h)<min(h,m).                                            (6)
Thus μ_V is strictly increasing on [0,∞), tending to m. Its derivative from the right at the transition h=a is
    lim_{s↓0} [μ_V(a+s)−a]/s = P(V>a).                            (7)
For a=0 this is the exact high-density free-gap slope; if a>0 there is an exact linear branch below a. These are one-sided slopes, not global differentiability claims.
* The sharp low-density expansion for every bounded nonconstant law is
    μ_V(h)=m−σ²/h+o(1/h),   h→∞.                                (8)
For a homogeneous spacing with finite h and t=n, bounded-differences concentration gives
    P(|x_i^n−x_i^0−EA_n(h)|≥s)≤2 exp(−2s²/(n v²)),                (9)
when v>0. For general initial configuration (2), add its deterministic shape error o(n). This centers at the exact finite-horizon expectation, not a claimed CLT scale or universal rate to μ.

The traffic flux in terms of a finite density ρ is ρ μ_V(1/ρ−2r); (3) is the tagged LLN itself. No empirical claim.

## 3. Min-plus path representation and almost-sure LLN

Iterate (1) in the shifted coordinates. At backward time from (i,n), either stay at label i paying V_i^{n−1}, or move to i+1 paying zero. Repeat one layer at a time until time zero. After n steps the endpoint label is i+m, 0≤m≤n. Thus
    y_i^n−y_i^0=min_{paths} [y_{i+m}^0−y_i^0+Σ stay-edge velocities].
This is an exact identity by induction (min over first step followed by optimal remainder), no approximation or anticipation in the original synchronous dynamics.

When the initial spacing is linear h, each right step contributes h to the terminal difference. In a fixed finite backward triangle the random stay costs are independent with law V on distinct time-label sites, and every path uses exactly one edge per layer. Under the deterministic coordinate change m = number right steps, j=number stays, elapsed backward time m+j, a north edge departure (m,j) uses V_{i+m}^{n−1−(m+j)}, an east edge has cost h. This index change is injective for departure vertices, so the entire finite random array has iid law W. Consequently the tagged displacement for linear spacing has exactly the law of A_n(h). The coupling can vary with n; we use concentration margins rather than incorrectly treating the original backward arrays as a single forward subadditive array.

For the fixed forward iid quadrant model, A_{n+l}(h)≤cost of optimal n-prefix plus optimal l-suffix from its endpoint. Choose a deterministic tie-breaking among finitely many paths. Its endpoint is measurable in layers m+j≤n−1, and the future layers ≥n are independent of the entire first-layer history. Conditional on that history, translation from the random endpoint therefore gives suffix minimum mean EA_l(h) exactly. Hence EA_{n+l}(h)≤EA_n(h)+EA_l(h); nonnegative finite costs and Fekete's lemma give (4). All paths use one edge per layer, so changing the whole independent random array in one layer changes every candidate cost by at most v (only one V used, or an east edge unaffected); the minimum therefore changes by at most v. McDiarmid yields (9), either in the forward array or the actual backward triangle. Since EA_n(h)/n→μ(h), deviations by any fixed multiple of n are summably unlikely, and Borel–Cantelli establishes a.s. convergence for the actual time sequence. The case v=0 is deterministic and immediate. Intersect over the countably many fixed initial labels to obtain simultaneous statement.

For a general initial configuration with (2), comparison with linear spacing is pathwise:
    |(y_i^n−y_i^0)−A^{back}_{i,n}(h)|
       ≤ max_{0≤m≤n}|y_{i+m}^0−y_i^0−hm| = o(n),
where A^{back} is the same triangle with each right-step terminal charge replaced by h. The uniform o(n) follows from the ordinary right-spacing limit by splitting m below a fixed cutoff and m above. This bound even allows an environment-dependent initial configuration provided its right slope h is deterministic or the uniform-in-h version described below. For h=∞, for every finite H the terminal difference is at least Hm−C_H with finite C_H, so liminf normalized displacement≥μ(H). Stay-only path gives upper ≤n^{-1}Σ_{t<n} V_i^t→m a.s. and μ(H)→m by (8) below. Let H→∞ through integers. In all cases the physical displacement is nonnegative and ≤vn, so almost-sure convergence yields every finite L^p moment convergence.

Uniform-in-h event if desired: for each label, take the probability-one convergence event for every rational h≥0; A^{back}(h)/n and μ(h) are 1-Lipschitz, so convergence uniform on every compact h interval by a finite rational net. Then (3) also holds pathwise for a random slope h, with random limit μ(h), not deterministic unless h itself deterministic.

Source density: if finite positive density ρ exists in the source sense of nested long intervals, the right counting function N_i(R)=#{j≥i:x_j^0−x_i^0≤R} satisfies N_i(R)/R→ρ (finite initial point multiplicities irrelevant). Its generalized inverse positions satisfy (x_{i+m}^0−x_i^0)/m→1/ρ by bounding count at radii (1±ε)m/ρ; integer end offsets vanish. Subtracting 2rm gives (2). Zero density gives infinite right spacing under the same inversion, and maximum-packing right spacing h=0 gives zero velocity. The formulation (2) avoids needing any interpretation of infinite multiplicities outside these density regimes. It is weaker than the source’s uniform-in-interval density condition for finite positive ρ.

## 4. Shape formula and point-to-line passage

For clarity, (5) follows standard bounded directed FPP arguments; we provide details sufficient for the variational use and high-spacing expansion. Define S(m,j) as the directed minimum from (0,0) to (m,j), east cost zero, north cost W at departure. At lattice direction z=(m,j), the translated stationary subadditive distance S(az,bz) has bounded nonnegative increments, and iid environment is ergodic for nonzero shift z. Kingman's subadditive theorem gives limit S(nz)/n=f_SW(z) a.s. and in L¹, deterministically. By scaling rational directions obtain homogeneous convex f_SW on nonnegative rational quadrant; convexity follows expectation subadditivity E S(u+v)≤E S(u)+E S(v) by concatenation and translation invariance, then limits along common integer multiples. Norm bound 0≤f_SW(s,t)≤v t. Hence it extends continuously to the interior by convexity/boundedness, and to the horizontal boundary t=0 by this bound.

For the vertical boundary use ordinary vertex-weight FPP S_V(m,j) in the same field W, assigning the departure vertex weight to every step (Martin's §2 excludes final endpoint). For any fixed path there are m additional east weights in the latter, each between 0 and v, so
    S(m,j)≤ S_V(m,j) ≤ S(m,j)+v m.                              (10)
By Martin's shape existence and boundary continuity for bounded nonnegative laws, f_V continuous and f_V(0,t)=m t where here m=EV (write expectation m separately from integer east coordinate). Passing inequality (10) at rational directions gives f_V(s,t)−v s≤f_SW(s,t)≤f_V(s,t). Thus continuity also near s=0 and equality on vertical axis. This argument credits Martin continuity, not new general shape regularity.

We need uniform endpoint convergence on the unit line for the forward array. For every fixed rational vector q in a bounded quadrant, deriving from lattice direction and coordinatewise floor rounding yields S(floor(nq))/n→f_SW(q): along multiples known, compare to nearest such exact multiples below/above coordinatewise and use bounded extension. The extension inequalities are one-sided: for lattice a≤b, S(b)≤S(a)+v||b−a||_1. To control arbitrary z/n on the unit line, choose finite rational grid corners q^-≤z/n≤q^+ within any fixed fine mesh. Then
    S(floor(n q^+))−v||floor(nq^+)−z||_1 ≤ S(z)
       ≤ S(floor(n q^-))+v||z−floor(nq^-)||_1.
Use all finitely many grid-direction limits, uniform continuity of f_SW on compact box, and mesh→0 through a countable sequence. This proves uniform a.s. endpoint convergence after division by n. The same argument applies to f_V with bounded vertex costs. Consequently for forward A_n(h)=min_{0≤m≤n}[hm+S(m,n−m)], its normalized limit a.s. is min_{s∈[0,1]}[h s+f_SW(s,1−s)] by uniform convergence/Riemann discretization of continuous function. Dominated convergence (A_n/n≤v by stay-only path) identifies this with μ(h) in (4). This proves (5). The shape input is used only to clarify the exact variational characterization and asymptotic (8); the strong LLN itself already follows elementary layer concentration and mean subadditivity.

## 5. Qualitative diagram and strictness

Each A_n(h)/n is a minimum of finitely many affine nondecreasing functions in h with slopes horizontal fraction in [0,1]. It is concave, nondecreasing and 1-Lipschitz. Expectations and pointwise limit preserve these properties. Since paths entirely horizontal cost nh and entirely vertical cost sum copies of V, μ≤min(h,m); at h=0 all-horizontal cost zero. If h≤a, every step costs ≥h, so equality. If V constant a, all paths cost a times number of vertical steps plus h times horizontal, giving min(h,a) exactly.

For h>a and V not constant, use the greedy path choosing on each fresh layer the cheaper of stay V or move-right h. Its current departure location depends only on previous layers, thus its sampled V is iid law V across layers by independent future randomness. Expected cost is n E min(V,h). By definition μ≤E min(V,h)<h because P(V<h)>0. To prove strict μ<m for all finite h, take n large and compare two explicit paths: all stays at first label with sum S_n, or one east step at first layer and n−1 stays at second label with cost h+S'_{n−1}. Their velocity sets disjoint, hence independent sums. Nonconstant V gives numbers a'<b' such that P(V≤a')>0 and P(V≥b')>0. For n large nb'>h+(n−1)a', so with positive probability the second cost is strictly smaller than first. Therefore EA_n≤E min(S_n,h+S'_{n−1})<n m and (4) gives μ<m. No optimal path independence is assumed.

For strict lower μ>a when h>a, write X=V−a, nonnegative bounded with mean m−a>0. If a path has total ≤n(a+ε), at most ε n/(h−a) edges can be horizontal, and its remaining vertical costs X sum to ≤ε n. Choose ε small so this horizontal fraction δ≤1/2 and ε/(1−δ)<(m−a)/2. For any fixed path with ℓ horizontal edges, the n−ℓ vertical weights are independent. Hoeffding or bounded nonconstant-variable Chernoff gives probability at most exp(−c n) that their X sum is so small, with c>0 uniform for ℓ≤δ n and all sufficiently small ε. Number of such paths ≤(n+1)exp(n H_2(δ)), H_2 the binary entropy in natural logs, and δ→0 as ε→0. Make ε smaller so H_2(δ)<c/2. Union bound gives probability ≤(n+1)e^−cn/2 for ANY such path. Thus EA_n/n liminf≥a+ε by nonnegative cost, proving μ>a. Combined with upper strict inequalities gives (6). Once μ(h)→m is proved below, concavity implies strict increase: equality at any two finite h values would force it constant to their right by concavity and monotonicity, contradicting strict μ<m and limiting m. This includes h≤a branch; if a=0 the strict interval still gives positive speed at every h>0.

## 6. Exact congested-edge slope using prior Bernoulli speed

For h≥a, subtract a from both step costs. Every path has n steps, so exact identity μ_V(h)=a+μ_{V−a}(h−a). It suffices to prove for nonnegative V and h↓0,
    μ_V(h)/h→P(V>0).
Upper bound from greedy E min(V,h) gives limsup ≤P(V>0) by dominated convergence. For any t>0 define coupled Bernoulli velocity W=t 1_{V≥t}, ≤V. Pathwise all costs monotone in velocity weights, hence μ_V(h)≥μ_W(h). The Bernoulli trajectory law is exactly the one treated in Blank arXiv1210.2236 Corollary7, whose continuum density formula with point radius zero and density 1/h reads
    μ_W(h)=[h+t−sqrt((h+t)^2−4p t h)]/2,
    p=P(V≥t).
(The p=0,1 endpoints follow directly.) For fixed t>0 this divided by h tends to p as h↓0, by rationalization or first-order differentiation. Thus liminf μ_V(h)/h≥P(V≥t). Let t↓0 to get the claimed equality, and apply the shift identity to prove (7). This uses the prior exact Bernoulli formula explicitly; no new proof or priority claim for it. For a=ess inf V>0, left slope at a is 1; right slope is P(V>a), giving an exact slope jump when the infimum has an atom. If the infimum has no atom, both one-sided slopes are one. No statement about derivative elsewhere.

## 7. Sharp free-flow expansion from the ordinary FPP boundary law

Let ν(h)=min_{s∈[0,1]}[h s+f_V(s,1−s)] be conventional vertex FPP point-to-line time constant with additive east penalty. Inequality (10), after scaled limit, gives for h≥v
    ν(h−v)≤μ_V(h)≤ν(h).                                         (11)
Indeed f_SW≥f_V−v s and ≤f_V. Martin arXiv:math/0301055 Corollary2.5(ii) gives ordinary directed first-passage shape for bounded weight law, as t↓0,
    f_V(t,1)=m−2σ sqrt(t)+o(sqrt(t)),
by symmetry of the identical vertex weights in the two coordinate directions. Homogeneity then yields as s↓0,
    f_V(s,1−s)=m(1−s)−2σ sqrt(s(1−s))+o(sqrt(s)).
All hypotheses of Martin are automatic for bounded nonnegative weights (both square-root tail integrals finite); first-passage rather than last-passage sign is exactly his corollary.

Assume σ>0. Since f_V≥0 and option s=0 gives ν(h)≤m, any minimizer s_h≤m/h→0 as h→∞. Therefore for every ε>0 and h sufficiently large the value at minimizer is bounded below by
    m+(h−m)s_h−(2σ+ε)sqrt(s_h)
    ≥ m−(2σ+ε)^2/[4(h−m)].
This uses sqrt(1−s)≤1 and the uniform small-s meaning of the o(sqrt(s)) asymptotic. Conversely choose s=(σ/h)^2, giving
    ν(h)≤m−σ²/h+o(1/h)
by direct substitution. Let ε↓0 in the lower estimate; it follows h(m−ν(h))→σ². In (11), replacing h by h−v does not alter the leading 1/h coefficient, so squeeze to h(m−μ_V(h))→σ². In particular μ(h)→m, completing all qualitative and infinite-spacing statements. If σ=0, V deterministic and the exact min(h,m) gives (8) with zero coefficient beyond h≥m. No simultaneous velocity-law/h limit or higher-order generic expansion asserted.

## 8. Scope and status

This supplies the strong tagged LLN in the source's actual iid nonnegative weak normalization for every bounded local velocity distribution, a deterministic variational characterization of its fundamental diagram, strict qualitative shape and sharp two endpoint slopes/corrections. The bounded-differences rate centers only at finite-time mean. Prior Bernoulli explicit law, strict-weak geometry, min-plus traffic and Martin boundary coefficient are essential credited ingredients; no claim of first general directed FPP shape. The full strong-normalization conjecture, signed moves, temporal/spatial dependence beyond iid, invariant measure uniqueness, strict concavity/differentiability in the interior, CLT/KPZ fluctuation law and empirical traffic validation remain outside. Two independent source and mathematical audits passed; priority not settled.
