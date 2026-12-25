# Sharp universal threshold-equilibrium cost ratio, and finite social-threshold optimization for first-queue observations in a tandem

Internally reviewed mathematical companion, December 25, 2026. This extends the separately frozen first-queue conditional-monotonicity manuscript on D’Auria Problem1, exact v2 19,742 bytes SHA256 7cf4c9265babdc73d169b3c0158717e6cd1803ad9c6bb6fc8a6168cbf805403e [1]. It does not alter that proof. The new result shows that the cost restriction in its equilibrium theorem is sharp as a universal statement. It also establishes finite attainable social threshold optimization. Priority remains provisional.

Two independent internal mathematical audits (Director and Taranenko2) passed on the exact v2 source, 19,498 UTF-8 bytes, SHA256 65a933555d4de593b515e9c19e29c55094f6371069b51b8bef7de38dbe73068e. Both reviews are internal and do not establish priority or peer review; the manuscript mathematics is unchanged.

## 1. Exact statements

Use the first-queue observation model, mixed threshold convention, arrival rate λ, service rates μ₁,μ₂, station sojourn costs C₁,C₂>0, and finite reward R≥0 of [1]. For each fixed model, a symmetric stable threshold X means that the resulting stationary tandem is well-defined and that the specified pure/mixed actions are individually optimal at all observations having positive stationary probability, given all other customers using X. Problem2 in D’Auria (2022) asks existence of a symmetric threshold equilibrium and social optimum in one-queue observations.

**Theorem 1 (sharp universal equilibrium classification).** For fixed C₁,C₂>0, there exists a stable symmetric (possibly mixed) first-observation equilibrium threshold for every choice of positive λ,μ₁,μ₂ and finite R≥0 if and only if C₁≥C₂. If C₁<C₂, the counterexamples can all be chosen with stable threshold range strictly below 1, so every positive stable threshold mixes at observation zero and balks at observation one. No existence or nonexistence assertion for arbitrary nonthreshold strategies or for second-queue observation is made. The criterion is universal across system parameters, not necessary for existence in each *particular* parameter choice.

**Theorem 2 (social optimization).** For every positive cost pair, stable social welfare per time under first-observation thresholds,

    W(X)=R a_X−C₁ E Q₁^X−C₂ E Q₂^X,

is continuous on the stable threshold range, and achieves its maximum at a finite stable threshold. It suffices to search

    0 ≤ X ≤ max(0,ceil(R μ₁/C₁))

among the stable thresholds (if R=0, X=0 is optimal). This is an exact finite-interval variational characterization and existence theorem, not a closed-form location of the maximizing threshold or a claim that it must be pure. It uses the exact conditional hidden-queue formula and stationary first weights of [1]; one-dimensional numerical optimization is possible in this bounded interval using those formulas. We do not claim a universal comparison between individual equilibrium and social optimum.

The sufficiency direction of Theorem1 was proved in [1] using exact hidden-length prefix coupling, continuity, and the divergence at a finite stability boundary. We now prove its converse. We then prove Theorem2 for all cost pairs, not just C₁≥C₂.

## 2. Counterexample for every cost ratio C₁<C₂

Fix any C₁<C₂ and choose arbitrary μ₁>0 and r with

    1/(2−C₁/C₂) < r < 1.

Set μ₂=r μ₁. Define κ*=μ₁ μ₂/(μ₁−μ₂)=μ₁r/(1−r), and choose offered λ>κ*. Every threshold X∈(0,1) permits first queue sizes 0 and 1 only, with birth rate κ=λX from 0 to 1 and death rate μ₁ from 1 to 0. Its throughput a_X=μ₁ κ/(μ₁+κ) equals μ₂ precisely at X*=κ*/λ<1. The finite autonomous first chain is reversible, and a_X is increasing with admission threshold. Therefore stable thresholds are exactly X∈[0,X*) (stationary downstream at critical a=μ₂ does not exist; see [1, §4] and the argument below). In particular all positive stable thresholds are mixed, requiring indifference at n=0 and balking at n=1.

For κ<κ*, let M_0^κ,M_1^κ denote stationary second queue length conditional on first observation 0 or 1, in the joint representation [1, Eq3]

    M_i^κ = sup_{t≥0} [B_i^κ(t)−P(t)],

where B_i counts births of the reversed finite first-queue chain started at i and P independent rate μ₂ potential service count. Use shared birth and death opportunity clocks while comparing the chains started at 0 and 1. Until their first clock mark the states differ by one. At that mark they coalesce: if the birth clock rings first, the lower chain accepts and the higher one cannot, so future birth-prefix difference is permanently 1. If the death clock rings first, the higher chain dies and lower cannot, so birth-prefix difference is permanently 0. Write τ_κ for that first clock time and D_κ for the indicator that the first mark was a birth. Then

    P(D_κ=1)=κ/(κ+μ₁),
    B_0^κ(t)−B_1^κ(t)=0 for t<τ_κ,
    B_0^κ(t)−B_1^κ(t)=D_κ for t≥τ_κ.

Before the coalescence there are no births, and at coalescence there is at most one. In particular both net-input functions have early sup at most one. As κ↑κ*, both conditional hidden queues tend to infinity in probability by [1, §4]: at critical rate a=μ₂ the reversed birth-count-minus-service process, sampled at successive excursions from zero, is a zero-drift random walk with iid finite nonzero variance increments, hence has infinite supremum a.s.; finite time laws converge continuously to it as κ→κ*. This also shows that finite stationary downstream law is impossible at critical throughput. On event M_1^κ>1 both maxima necessarily come from times t≥τ_κ, where the pointwise difference is exactly D_κ. Globally 0≤M_0^κ−M_1^κ≤1. Hence

    E[M_0^κ−M_1^κ] = E D_κ + o(1)
                         → κ*/(κ*+μ₁)
                         = μ₂/μ₁ = r.                        (1)

This is a bounded-difference limit, not subtraction of two divergent means.

Couple hypothetical joining tagged customers observing upstream state 0 and 1, using the coupled initial hidden lengths M_0^κ,M_1^κ. Future upstream services E₁,E₂ independent Exp(μ₁), independent of initial states. Tag at upstream observation0 departs first stage at E₁; tag at observation1 departs at E₁+E₂ with its one upstream predecessor joining second at E₁. Couple the second-stage service opportunity process in both systems, independent of initial and upstream variables. Let U be its count on [0,E₁], V its count on (E₁,E₁+E₂], so E U=E V=μ₂/μ₁=r. Later customers cannot overtake either tag, as in [1]. Just before the respective tag arrives at second queue, the numbers of predecessors are

    K_0=(M_0^κ−U)_+,
    K_1=((M_1^κ−U)_++1−V)_+.

Their difference differs from −(M_0^κ−M_1^κ)+1−V only when M_1^κ<U or when M_1^κ−U+1<V. Those exceptional events have probability →0 since M_1^κ→∞ in probability and U,V have fixed finite distributions independent of κ. Furthermore

    |K_1−K_0| ≤ |M_1^κ−M_0^κ|+|1−V| ≤ 2+V

by two uses of the positive-part Lipschitz bound, and the unreflected comparison also has absolute ≤2+V. Thus expectation of the difference between reflected and unreflected expressions tends to zero by uniform integrability (2+V has a fixed integrable law). Equation (1) now gives

    E[K_1−K_0] → −r+1−r = 1−2r.

By memorylessness at each second-queue arrival, expected time there is (K_i+1)/μ₂. The first-stage mean time difference is exactly 1/μ₁. Consequently for costs C_X(i) in [1],

    C_X(1)−C_X(0)
      → C₁/μ₁ + C₂(1−2r)/μ₂
      = [C₁−C₂(2−1/r)]/μ₁ <0         as X↑X*.             (2)

Strict negative sign follows from our choice of r. This limit is the crucial obstruction: near the stability boundary, customers observing one upstream job have **lower** expected weighted cost than customers observing an empty upstream queue, despite the longer first-stage queue.

Choose δ>0 sufficiently small that C_X(1)<C_X(0) whenever X*−δ<X<X*. By [1, §4], C_X(0) is continuous and increasing in X on stable thresholds, finite for X<X*, and tends to ∞ near X* (hidden mean diverges, fixed first-stage transit removes at most integrable Poisson service count). In particular the quantity R₀=sup_{0≤X≤X*−δ} C_X(0) is finite. Choose any finite R>R₀. There is no stable symmetric threshold equilibrium:

- At X=0, state 0 occurs and C_0(0)<R, so all-balk is not an optimal action.
- At any 0<X<X*, mixed action at observation0 requires C_X(0)=R. This cannot occur when X≤X*−δ. In the remaining near-critical interval, (2) gives C_X(1)<R. Observation1 has positive stationary probability since κ>0, so balking there is strictly suboptimal.
- At X≥X*, stationary joint queue law does not exist; these are not stable stationary equilibria.

We did not require uniqueness or strict monotonicity of C_X(0). Near the critical boundary its divergence and continuity ensure the mixing equation itself has a solution, but its balking inequality fails. This establishes a counterexample for every C₁<C₂. Combined with [1]'s sufficiency proof it proves Theorem1. The completely explicit stationary calculation and rational-reward counterexample in the next subsection corroborate this conclusion without a large-reward existence argument.

### 2.1 Fully explicit stationary distribution and rational counterexample

The preceding near-critical proof can be supplemented by a closed capacity-one stationary calculation, avoiding any implicit large reward in a concrete example. Retain general μ₁,μ₂=rμ₁, 0<r<1, and 0<κ<κ*. There is a unique σ∈(0,1) with

    κ = μ₂ σ[1+r(1−σ)]/(1−rσ).                              (4)

Indeed the right side strictly increases from zero to κ* as σ increases from zero to one: σ(1+r−rσ) is strictly increasing (derivative ≥1−r>0), and the positive denominator strictly decreases. Define

    A=κ/[κ+μ₂(1−σ)], B=1/[1+r(1−σ)], c=1/(1+r).

Equation (4) is equivalent to σ=AB. The stationary conditional hidden-length tails, in the two first-queue states, are exactly

    P(M_0≥k)=A σ^(k−1),     P(M_1≥k)=σ^k,       k≥1.         (5)

To verify directly rather than assume a queueing approximation, put π₀=μ₁/(μ₁+κ), π₁=κ/(μ₁+κ), p_{0,0}=π₀(1−A), p_{0,m}=π₀ A(1−σ)σ^(m−1) for m≥1, and p_{1,m}=π₁(1−σ)σ^m for m≥0. These are normalized nonnegative. The four types of stationary balance equations are

    κ p_{0,0}=μ₂ p_{0,1},
    μ₁ p_{1,0}=κ p_{0,0}+μ₂ p_{1,1},
    (κ+μ₂)p_{0,m}=μ₁ p_{1,m−1}+μ₂ p_{0,m+1},  m≥1,
    (μ₁+μ₂)p_{1,m}=κ p_{0,m}+μ₂ p_{1,m+1},     m≥1.

All follow by substitution from (κ+μ₂(1−σ))A=κ, (1+r(1−σ))σ=A, and μ₁π₁=κπ₀. The irreducible stable CTMC has unique stationary law. Dividing by π_i proves (5). In particular E M_0−E M_1=(A−σ)/(1−σ)=rσ, which directly confirms the bounded-difference critical limit (1).

For an Exp(μ₁) duration the independent service opportunity count U is geometric on {0,1,...}, with P(U=0)=c and E[σ^U]=B. Thus K₀=(M₀−U)_+ has tail AB σ^(k−1)=σ^k and E K₀=σ/(1−σ). For K₁, the intermediate Y=(M₁−U)_+ has tail σ B σ^(k−1). Following the preceding upstream customer transfer, another independent geometric service count V during the next Exp(μ₁) yields K₁=(Y+1−V)_+. For k≥2 its tail is σ B² σ^(k−2). For k=1 separate V=0 (always succeeds) from V≥1 (use Y's geometric tail), giving P(K₁≥1)=c+B(B−c). Summing all tails,

    E K₀=σ/(1−σ),
    E K₁=c(1−B)+B²/(1−σ).
    C_X(0)=C₁/μ₁+C₂/[μ₂(1−σ)],
    C_X(1)−C_X(0)=C₁/μ₁+(C₂/μ₂)[c(1−B)+(B²−σ)/(1−σ)].

The cost0 is strictly increasing in κ by (4). These explicit formulas also give the same cost-gap limit (2) as σ→1, since B=(1+r(1−σ))^(−1) and (B²−σ)/(1−σ)→1−2r.

For the concrete parameter choice μ₁=1, μ₂=3/4, λ=4, C₁=1/3, C₂=1, choose σ=9/10 in (4). Then κ=1161/520, threshold X=1161/2080, c=4/7, B=40/43 and choose the **exact rational reward R=41/3**, equal to C_X(0). The weighted cost difference at n=1 versus n=0 is exactly

    1/3 + (4/3)[(4/7)(1−40/43)+((40/43)^2−9/10)/(1−9/10)]
      = −2941/38829 <0.

Hence this unique positive stable threshold satisfying mixed-state indifference fails the balking inequality at observed state1. X=0 has cost0=1/3+4/3=5/3<R so all-balk fails; X≥3/4 is unstable. This is a completely explicit rational counterexample, in addition to the all-cost-ratio proof above.

The counterexample uses an offered arrival rate high enough that the uncontrolled tandem would be overloaded. The exact model in D’Auria [2, Problem statement] specifies positive Poisson rate without an explicit additional assumption λ<min(μ₁,μ₂), and discusses controlled thresholds and stationary laws. Our universal classification concerns the stable **controlled** model. If one imposes an extra condition of an already underloaded uncontrolled tandem, the negative direction here is not asserted; the sufficient-equilibrium and social theorems still apply.

## 3. Social welfare objective: finite optimization and attainment

Under any stable threshold, the stationary rate of admitted and completed jobs is a_X, and stationary mean population at node j equals a_X times the mean sojourn there of an admitted job by Little's law. Therefore the social reward rate less time cost rate is W(X) as stated. All these means are finite by [1, §4].

We first prove unconditional stationary queue monotonicity in X, stronger for this purpose than the conditional result. Start two first-observation tandems from empty at time −T with thresholds X≤Y, and use common arrival opportunities and acceptance uniforms, shared first-stage service clocks, shared second-stage clocks. As in [1, §3], their first queues satisfy Q₁^X≤Q₁^Y at all times. Every actual first-stage departure epoch in the low-threshold system is also a departure epoch in the high-threshold system, because the shared service clock finds both nonempty whenever low is nonempty. The independent second potential services are shared, so the second queues also stay pathwise ordered, Q₂^X≤Q₂^Y. Starting empty at −T and taking a stationary limit (both stable finite chains and their reflected queues), gives unconditional stochastic monotonicity and in particular E Q₂^Y≥E Q₂^X. For clarity the stationary convergence follows by coupling first-chain states under common clocks: any two initial states in the same finite chain have a positive-probability fixed finite block of no arrivals and sufficient service marks that forces both empty and thereafter identical. Such blocks iid, so coupling almost surely eventually. Then the common future departure stream has drift below μ₂ and erases any finite discrepancy of second queue by an empty reflected point. This proves convergence from empty and validates the order limit without assuming a common stationary realization.

Now fix an integer K≥0 and two thresholds X≤Y in [K,K+1]. On this interval the first stationary law has weights for states 0,...,K independent of most recent fractional parameter θ=X−K; the sole extra state K+1 has weight linear in θ. Therefore the higher law is an exact mixture of the lower law and a point mass at K+1:

    π_Y=(1−w)π_X+w δ_{K+1},       0≤w<1,

with w>0 if X<Y (including endpoints, positive λ,μ₁). This follows simply by rescaling common weights and adding the extra highest weight; both probabilities normalize. The corresponding changes are

    Δ E Q₁ = w (K+1−E_X Q₁)
           ≥ w (K+1) π_X(0),
    Δ a= μ₁ [π_X(0)−π_Y(0)] = μ₁ w π_X(0),

since K+1−n≥0 for every state and equals K+1 at zero. Hence

    E_Y Q₁−E_X Q₁ ≥ (K+1)/μ₁ · (a_Y−a_X).

Using stationary monotonicity of the second population gives the key welfare inequality

    W(Y)−W(X) ≤ [ R−C₁(K+1)/μ₁ ] (a_Y−a_X).                 (3)

In particular W is strictly decreasing throughout every stable unit interval with K+1>Rμ₁/C₁, including mixed thresholds. This does **not** rely on nested accepted-arrival epoch sets, which can fail at mixed thresholds. Chaining adjacent intervals yields that no maximizer needs X>ceil(Rμ₁/C₁). For R=0, W(X)<0 when X>0 stable and W(0)=0.

Continuity of W inside the stable range follows from first weights and [1, §4]'s continuity and moment control of conditional Q₂. At integer boundaries an additional state K+1 may get vanishing stationary probability when approached from above; its conditional hidden mean remains uniformly bounded by any fixed higher stable threshold using (3) of [1] started from K+1 and the common-clock bound, so its unconditional contribution vanishes. At a finite critical stability boundary Xcrit, conditional E[Q₂|Q₁=0]→∞ by [1, §4]. π_X(0) tends to a strictly positive probability because the first chain has bounded support near this finite boundary. Hence unconditional E Q₂→∞, while a_X≤μ₁ and reward finite; W→−∞ since C₂>0. Thus the bounded search interval can be further cut to a compact subset of stable thresholds without losing a maximizer. In the case that the finite bound is already below any critical boundary, ordinary continuity on that compact interval suffices. The maximum exists and is achieved at finite stable threshold, proving Theorem2.

Formula (3) is a genuine finite global restriction on social optimization, even for arbitrary offered λ and mixed thresholds. We do not assert monotonicity of welfare within the remaining intervals or solve their final scalar maximization symbolically. These require the actual conditional Q₂ laws; the exact conditional representation of [1] supplies them.

## 4. Prior and scope

[1] Companion theorem *Conditional tandem-queue laws by reversal: first-queue observation, all-parameter monotonicity and threshold equilibrium*, exact 19,742-byte SHA256 7cf4c9265babdc73d169b3c0158717e6cd1803ad9c6bb6fc8a6168cbf805403e, separately audited by two independent internal mathematical reviewers. We depend explicitly on its established reversal, conditional coupling, sufficient equilibrium and critical divergence arguments. No independent audit is claimed by the author.

[2] B. D’Auria, Conditioned tandem networks, Queueing Systems100 (2022), 405–407, DOI10.1007/s11134-022-09775-6, https://pmc.ncbi.nlm.nih.gov/articles/PMC8990281/ . Problem2 asks symmetric threshold equilibrium and corresponding socially optimal threshold for one-queue scenarios. This companion proves a sharp universal existence/nonexistence classification for first-queue observation and finite attained social threshold search; not a second-observation or arbitrary-strategy equilibrium theorem, not closed-form social maximizer.

Earlier D’Auria–Kanta (2015) and Kim–Kim (2016) and overtaking-free network work Mathematics12:2987 (2024) treat partially observed total customer count, not first queue alone. All prior total-observation equilibrium and social results remain credited. Direct WRS exact original title/DOI/first-queue threshold-equilibrium phrase found no matching works; additional direct supplemental counterexample/cost-ratio scope search pending, and conventional first-queue exact queries found no matching result. Internal exact DOI search zero. No external referee or formal review and no settled priority claimed.
