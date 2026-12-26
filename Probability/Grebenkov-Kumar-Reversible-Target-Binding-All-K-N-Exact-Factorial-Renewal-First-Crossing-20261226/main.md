# Exact all-K,N reversible binding first-crossing distribution by factorial renewal series

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `d5f8e2f6644773c525d9ee4906241a4a9af5f22438d1f05ed6ef21e97e843cbf`. No external review or settled priority. Earlier Grebenkov 2017 JCP147 134112 gives exact mean for two particles via PDE; credited and distinct from the current all-K density and conditional occupancy.

Internally audited mathematical proof; comprehensive priority provisional, 26 December 2026.

D. S. Grebenkov, A. Kumar, *First-passage times of multiple diffusing particles with reversible target-binding kinetics*, J Phys A55 (2022)325002, DOI10.1088/1751-8121/ac7e91, arXiv:2202.07354, §3 pp5–6 explicitly leaves exact computation of remaining N−K free particle average at first crossing open; their Eq(5)/(10) approximation assumes uniform free-particle positions. Exact K=N solution is earlier Grebenkov–Kumar arXiv2112.15069, J Chem Phys156 084107, DOI10.1063/5.0083849; K=1 trivial; Lawley–Madrid J Chem Phys150 214113 DOI10.1063/1.5098312 prior approximate Markov counts. We give an exact convergent scalar renewal-kernel series, all K≤N and independent arbitrary initial particle positions/laws, with explicit error control for finite observation horizons. It computes the full reaction-time distribution, an almost-everywhere density, and exactly the conditional post-hit occupancy average whose calculation was left open. No claim of a simple finite scalar Laplace ratio for K<N, polynomial complexity, physical device validation, or priority before independent review.

## 1. Exact source model and abstract renewal version

The source §2 specifies N independent diffusing particles, partially reactive target Γ with finite positive reactivity, exponential residence of rate k_off=μ>0 when bound, then independent uniformly distributed release point on Γ (PDF p3 lines107–110). The free durations after each release are therefore iid with density h(t)=|Γ|^-1∫_Γ H(t|x)dx, positive times, independent of prior history and residence times. Initial free duration for particle i has density h_i^0(t) (fixed start or initial spatial law averaged); source uniform start is one case. Thus each indicator B_i(t) of bound status is an independent alternating renewal process, first free duration h_i^0, subsequent free duration h, bound duration Exp(μ). We allow nonidentical h_i^0 and even per-particle h_i, μ_i; formulas below write common h,μ for source clarity. Initially all unbound. Assume absolutely continuous positive-duration free laws; source finite partially reactive diffusion satisfies this. The formulas on finite horizons also allow defective free law (never returns) if wanted; no universal eventual binding claim for such laws. Atom at release/immediate binding of a perfectly absorbing boundary is excluded, not silently treated.

Let T=min{t≥0:Σ_i B_i(t)≥K}; since no simultaneous bind/unbind events almost surely (continuous independent distributions and countably many event times), first hit K is exactly an upcrossing K−1→K. Let process M(t) count all such upcrossings by t, regardless whether first reaction would stop original experiment; we use independent unrestricted particle histories for all t, and event first hit same as M(t)≥1.

## 2. Four scalar single-particle kernels

Write residence survival E(t)=e^-μt, residence density e(t)=μe^-μt. Convolution on positive half-line. Let c=e*h be full duration bound→release→next bind. Denote renewal measure U=δ_0+Σ_{n≥1} c^{*n}; here δ_0 is unit mass at0, not a noise level. Define
    R_i(t)=(h_i^0*U)(t),     R_B(t)=(c*U)(t),
    P_i(t)=(R_i*E)(t),       Q(t)=E(t)+(R_B*E)(t).          (1)
R_i is mean counting-measure density of binding events starting originally unbound; R_B analogous starting already bound (first future binding after unbinding and rebind, exclude time0). P_i,Q are occupancy probabilities, starting original unbound or bound. These follow from disjoint alternation of free and bound intervals, Tonelli, and exponential survival; source Appendix D Eq(D.1)–(D.2) are these P,Q via Laplace transforms. For s>0 (transforms denoted ~),
    R_B~= c~/(1−c~), R_i~= h_i^0~/(1−c~),
    Q~= E~/(1−c~), P_i~=h_i^0~ Q~,
    c~=μ h~/(s+μ), Q~=1/[s+μ(1−h~)].
The scalar renewal series locally integrable, since number of binding events by T is at most 1+Poisson(μT) under coupling described below. This includes all repeat binding histories; no truncation assumption.

**Mixed-query factorization.** For a single particle and ordered distinct times 0<s_1<...<s_l, each query is of type E (binding event at that time; use counting-measure density ds) or B (bound occupancy status at deterministic time; no ds factor except if externally integrated). Joint mixed density/probability is exactly a product:
- first query contributes R_i(s_1) if E, P_i(s_1) if B;
- subsequent query after gap u=s_j−s_(j−1) contributes R_B(u) if E, Q(u) if B.
Empty query contributes1. Justification: after a binding event the particle restarts in a new bound state independent of past. After a deterministic queried bound status, conditional on all history up to time, residual residence remains independent Exp(μ), and subsequent release free duration law h independent of history. Thus either query ends with identical future bound law. For rigorous density multiplication when E times integrated, decompose counting measure by its nth binding time (stopping time, independent future), apply conditional expectation to future queries, and sum by Tonelli. Deterministic B queries use same conditional identity on B(t)=1 at fixed t. For mixed interspersed event and status times, induction on chronological queries using this strong renewal property gives joint measures on E time simplex. If a B query follows a prior event at s, integrate occupancy with time gap as above; if fixed B precedes E, condition on B then use renewed bound event intensity. This proves factorization also for density functions evaluated at event times belonging to other independent particles, by Fubini. All identities interpreted a.e. in event-time variables; no conditioning on a null event without a density. No true Markov assumption on free indicator; its memory is retained in the renewal kernel between queries. A queried FREE status is instead handled by inclusion–exclusion, not an erroneous reset.

## 3. Explicit joint factorial densities of the upcrossing point process

For ordered times 0<t_1<...<t_m, assign at each time r a binding label i_r∈{1,...,N}, then a bound set A_r⊂{1,...,N}∖{i_r} of size K−1. Let F_r be the complement excluding i_r and A_r, of size N−K. On probability-one no-simultaneity event, an upcrossing at this binding label/time is exactly all A_r bound and all F_r unbound, since the binding particle was free before, bound after, and no other instantaneous status changes. Write indicator of latter as ∏_{j∈F_r}(1−B_j(t_r)), expand over C_r⊂F_r with sign (−1)^|C_r|. For each configuration (i_r,A_r,C_r) assemble the chronological queries separately for each particle j:
    query E at t_r if j=i_r;
    query B at t_r if j∈A_r∪C_r;
    no query otherwise.
No same particle simultaneous query. Use (1)–(2) mixed factorization to obtain product G_j of explicit scalar kernels; empty product1. By independent particles the ordered factorial density of M is
    J_m(t_1,...,t_m)
       = Σ_{i_1,...,i_m} Σ_{A_r size K−1, i_r∉A_r}
          Σ_{C_r⊂F_r} (−1)^(Σ_r |C_r|) ∏_{j=1}^N G_j.       (2)
J_0=1. Although represented as alternating finite sum, J_m≥0 a.e. because it is the actual nonnegative ordered factorial counting measure density. This means for any nonnegative measurable g on increasing m-tuples,
    E Σ_{a_1<...<a_m, crossing times} g(a_1,...,a_m)
        =∫_{0<t_1<...<t_m} g(t) J_m(t) dt.
Proof uses event query factorization on same-label repeated bindings and independent event measures across labels, together with occupancy expansion; exact finite sums, no approximated free position law. In particular define b_m(T)=∫_{0<t_1<...<t_m≤T} J_m dt. Then b_m(T)=E binom(M(T),m).

## 4. Exact survival and density, certified truncation

Pathwise inclusion–exclusion for integer M≥0 gives 1{M=0}=Σ_{m=0}^M (−1)^m binom(M,m). Therefore
    P(T>t)=Σ_{m=0}^∞ (−1)^m ∫_{0<t_1<...<t_m≤t} J_m dt.   (3)
Absolute convergence in expectation and uniform on bounded t follows below. This is an exact distribution from scalar single-particle free binding laws for every K,N. No fixed-dimensional configuration-space solve needed; term number may be large.

Explicit density for almost every t>0:
    H_{K,N}(t)=Σ_{m=0}^∞ (−1)^m
      ∫_{0<t_1<...<t_m<t} J_(m+1)(t_1,...,t_m,t) dt_1...dt_m.    (4)
To justify, pathwise measure of first crossing is sum over each crossing time a_j of δ_(a_j) times indicator no previous crossing. Expand as finite alternating binomial sum with m earlier crossings, then expectation and Fubini. On bounded horizon, absolute summability in L¹ follows from exponential count bound. Hence converges absolutely a.e. and L¹. This proves actual density (away from t=∞) not simply derivative interchange without control. We make no pointwise differentiability claim of the entire series at arbitrary singular free densities.

Count domination: generate homogeneous Poisson μ-clock independently per particle throughout time, ignoring ticks when unbound, and each tick when bound unbinds. At binding wait for next tick, by independent future increments at stopping times residual is Exp(μ), matching source, with all free durations sampled independently of clocks. Thus actual unbinding count≤Poisson ticks. Each particle initially free, total binding count over [0,t]≤unbinding count+1. Consequently M(t)≤B(t)≤N+Z(t) a.s. under coupling, Z(t) Poisson mean Nμt (sum if heterogeneous). For any z>0,
    E binom(M(t),m)≤ z^-m E(1+z)^M(t)
       ≤ z^-m(1+z)^N exp(N μt z).                       (5)
For each fixed T and any z>1 this decays geometrically, uniform t≤T; choosing z growing with m gives supergeometric bound if desired. Expectation absolute sum in (3)≤E2^M finite. Integrating density absolute terms sum ∑_{m≥0} E binom(M(T),m+1) finite. Even absolute sum after expanding all finite signs in (2) is finite over all m: ignoring all bound queries makes each term at most pure binding-event measure, each actual ordered binding tuple has its unique sequence of labels and at most [binom(N−1,K−1)2^(N−K)]^m choices of A,C. So ∑ integral absolute expanded terms ≤E(1+c_*)^{B(T)} finite for c_*=binom(N−1,K−1)2^(N−K). This additionally validates any termwise Fubini/rearrangement on finite horizons.

Let truncate (3) at m=L. Pathwise Bonferroni inequalities give alternating upper/lower bounds and absolute pointwise error≤E binom(M(t),L+1), hence explicit (5). For truncating density (4) at m=L, signed approximation integrated over any Borel set, error in total variation on [0,T] ≤∫absolute error ≤E binom(M(T),L+2). Indeed for each crossing j, residual of alternating partial binomial sum for its j−1 earlier crossings bounded by binom(j−1,L+1); sum j=1..M gives binom(M,L+2) (hockey-stick). This is rigorous despite signed term cancellation. The truncated density itself need not nonnegative; odd/even truncations bound true measure, useful for certification. No uncontrolled infinite time numerical tail claim.

## 5. Exact post-hit occupancy average left open in source

For t>0,v>t and desired j∈{0,...,N}, multiply each event-query contribution in (2) by terminal indicator Σ B_i(v)=j. Expand it as Σ_{A⊂[N],|A|=j} ∏_{i∈A}B_i(v)∏_{i∉A}(1−B_i(v)); expand free factors again. This adds only terminal B queries to each particle's chronological list, so exactly the same scalar mixed factorization applies. Denote resulting joint factorial density with terminal query by J_m^{(j,v)}. Then exact joint measure density of first hit at t and occupancy j at v is
    H^{(j,v)}(t)=Σ_{m≥0}(−1)^m ∫_{0<t_1<...<t_m<t} J_(m+1)^{(j,v)}(t_1,...,t_m,t) dt_1...dt_m, 0<t<v.  (6)
Same finite-horizon absolute summability and Bonferroni argument, since terminal indicator≤1; additional finite inclusion-exclusion factor independent m. The conditional probability P(Σ B_i(v)=j | T=t) equals H^{(j,v)}(t)/H_{K,N}(t) for a.e. t<v with positive denominator, in density/disintegration sense. Taking j=K supplies exactly the source's post-hit occupancy average for the renewal expression (the dependence on first hit t and later v is retained). If desired use joint kernel H^{(j,t+s)} for measurable s>0 by same Fubini proof with parameter-dependent terminal query; determining source's separate conditional free positions individually is not needed to compute occupancy average. This resolves their specific missing quantity without assuming uniform free positions at T.

For K=N all particles bound at first hit; strong renewal property means subsequent occupancy probability P(N at v | T=t)=Q(v−t)^N, recovering source exact K=N convolution. K=1 first binding survival independent first free durations, product_i (1−∫_0^t h_i^0). If μ=0 (irreversible) no repeated crossings; M(t)∈{0,1}, product/order-statistic binomial result. These sanity identities follow directly underlying process and thus from series. For K between, genuinely non-convolution conditional average kept.

## 6. Scope, significance and prior

Primary source §2 pp3–4 defines independent exponential residence and uniform release (lines107–110), §3 p5 lines191–206 explicitly says exact free-particle average open, Eq(5) approximation uniform at hit, Appendix C-D scalar occupancy prior; source concludes distribution approximation. Prior exact K=N JCP (2022), earlier Lawley–Madrid approximations and single-particle renewal treatment credited. Generic factorial cumulant/Janossy inclusion-exclusion is standard point-process theory; not claimed new. Contribution sought is the explicit mixed bound/bind query factorization and finite-horizon certified factorial series solving all intermediate K by one-particle kernels, also the exact source missing average. This is not a closed rational formula and combinatorial cost can be exponential; no practicality claim without numerical work. No spatial geometry claim outside actual independent i.i.d. uniform-release renewal and finite positive reactivity scope.

Direct live repository ID2202.07354 returned no matching result; conventional title/authors all-K exact distribution, prior works, indexed WRS/TrueTuring/aiXiv search found 2019/2022 approximate and exact K=N, 2023 generalized single-particle binding/unbinding not same multi-particle first-hit result. Specialist priority incomplete, provisional. No external edits/contact.