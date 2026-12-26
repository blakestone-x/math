# Oldest-binomial-count gated renewal polling: FIFO large-setup uniform limit and reconciliation with Winands

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `0db8175e7291b8adab8c940dcbc5b22d08e770474852de7052294b0dac6a3667`. No external peer review or settled priority.

Independently internally audited companion to the stationary fluid theorem (exact parent SHA d8aa3455ebfb95ed1028f671653b6c9a0c5129f204d010451d621df325fb0fec) and independent-tag binomial-gated companion (exact SHA5fcb855e…). This establishes the alternative globally FIFO implementation, which is essential for interpreting the published literature accurately. It is not a second named conjecture resolution.

## 1. Source and two different service mechanisms

Winands, *Branching-type polling systems with large setups*, OR Spectrum 33 (2011), 77–97, DOI10.1007/s00291-009-0174-7, full institutional author copy https://pure.tue.nl/ws/portalfiles/portal/1931233/617175.pdf. The source §2 (PDF index3) assumes within-queue first-come first-served; Example3.1(4) (index5) describes binomial-gated policy and gives offspring PGF (10) with exhaustiveness p_i(1−ρ_i); Example3.8(4) (index9) gives the large-setup waiting law

Uniform[c(1−p_i(1−ρ_i))/p_i,c/p_i],   c=1/(1−ρ).

The description of each present customer being served with probability p_i is operationally ambiguous alongside the global FCFS assumption. Two natural mechanisms with identical binomial service counts are:
(A) choose every present customer using a fresh independent Bernoulli(p_i), serve the chosen customers in their original relative order, leaving unchosen ones to later gates;
(B) draw B∼Binomial(n,p_i) if n are present, then serve the B *oldest* present customers and nobody arriving during the current visit.

Policy A satisfies independent per-customer choices but not global FCFS across visits. The prior companion proves its unbounded geometric-mixture waiting limit. Policy B is globally FCFS (the individual service selection probabilities depend on position, though the total selected count is binomial). We now prove its exact uniform waiting law under general renewal arrivals, which coincides with the formula printed by Winands for Poisson input. We consequently do not assert an error in the globally FCFS reading of the published source. The constructive distinction is that tagged waiting laws are not determined by branching population counts alone.

The parent source Boon–Boxma–Winands *On open problems in polling systems*, Queueing Systems 68 (2011), arXiv:1408.0142v1 §4.2 Conj4.2/Open Problem2, seeks extension of the Poisson deterministic fluid behavior to renewal inputs. This manuscript treats the FIFO binomial-count family, alongside the already proved exhaustive/gated and independent-tag versions. It does not claim priority for the Poisson uniform formula, source population law, or an accepted erratum. Ordinary exact-source and later literature checks found the source prior, not a general-renewal proof; priority remains provisional.

## 2. The model and theorem

Use the stationary cyclic renewal polling model of the predecessor, with independent finite-mean stationary renewal inputs λ_i>0, independent nonnegative iid service requirements of finite positive mean b_i, ρ_i=λ_i b_i and ρ=Σρ_i<1. Deterministic switch lengths S s_i(S), Σ_i s_i(S)=1, s_i(S)→s_i, S→∞; at least one limiting s_i positive. Assume stationary versions with finite workloads and counts almost surely, as in the source. The gate mechanisms are exhaustive FCFS, ordinary gated FCFS, or policy B oldest-binomial-count gated with fixed p_i∈(0,1]. Each gate draws its binomial count freshly conditional on the number present, independently of marks and the prior history. No service requirements are consulted by the scheduling rule until an actual service begins. As throughout the prior results, service requirements can be drawn at exogenous arrival but remain unused until service; this is equivalent to drawing them just in time. A customer's own mark cannot affect its trajectory before it is selected.

All stationary fluid conclusions of the predecessor hold for arbitrary mixtures of these disciplines: cycle duration C/S→c in probability and L1, deterministic scaled visit durations v_i=ρ_i c, deterministic periodic work/count profiles on any fixed finite number of cycles, and uniform phase sampling at an arbitrary stationary time. The visit factor h_i is 1/(1−ρ_i) for exhaustive and p_i for FIFO-binomial (ordinary gated p_i=1). The work at own visit start is v_i/h_i. For FIFO-binomial queues the stationary arrival-Palm waiting time T_i excluding own service satisfies

T_i/S ⇒ Uniform[c(1/p_i−1+ρ_i), c/p_i].

For p_i=1 this is the ordinary gated case. Exhaustive retains Uniform[0,(1−ρ_i)c]. We claim distributional convergence of waiting, not its finite-S moment convergence.

## 3. Stationary count and old-cohort tightness under FIFO-binomial

The predecessor's cycle intensity and Palm input law are unaffected by the new discipline. At stationarity work balance gives serving fraction ρ, switch fraction 1−ρ, cycle intensity r_S=(1−ρ)/S, exact mean own cycle Sc. The uniform input functional law about any queue gate is transferred from a deterministic switch interval of positive limiting scaled length, not obtained by assuming PASTA. The expected number of arrivals in every own cycle is λ_i Sc by Campbell reward, and their marked input work mean is ρ_i Sc. Finite numbers of preceding and future cycles divided by S are tight by Palm index stationarity and these exact cycle means.

Fix a FIFO-binomial queue, write p=p_i, q=1−p, λ=λ_i, b=b_i. Work under its own gate Palm law. Let N_j be the present customer count just before gate j, B_j the newly drawn Binomial(N_j,p) count, and A_j the number of new arrivals between gates j and j+1. For a consistent after-gate arrival convention, N_{j+1}=N_j−B_j+A_j. All selected jobs are completely served before next own gate, no newcomer selected during that visit. The gate Palm process is stationary under the index shift. Conditional binomial law at a gate under Palm follows by applying the predictable conditional expectation of fresh gate coins at each gate within a fixed deterministic observation interval and invoking Campbell's formula; gate occurrence time is measurable before the new coins.

We may not assume EN_j finite. For f_K(n)=min(n,K), stationarity and the count identity give

E[f_K(N_j)−f_K(N_j−B_j)]
= E[f_K(N_j−B_j+A_j)−f_K(N_j−B_j)] ≤ E A_j=λ Sc.

The left difference is nonnegative and increases pointwise to B_j as K→∞. By monotone convergence, E B_j≤λ Sc. Since E(B_j|N_j)=p N_j, we deduce E N_j finite. Taking expectation in the full recurrence now yields

E N_j=λ Sc/p.

To control truly old customers, regard all customers present just before gate −h as an old population. At each successive gate any survivors of this old population form the oldest prefix of the present list, because future arrivals are younger and service uses the FIFO policy. If the total count is n and old count m≤n, then after selecting the oldest B∼Binomial(n,p) customers the old count is max(m−B,0). Conditional on n,m, couple B=B_m+B_{n−m}, with independent binomials of those sizes. Then max(m−B,0)≤m−B_m, so conditional expected old survivors≤q m. Iterating gives E number of customers at gate0 already present before gate−h ≤q^h λ Sc/p. This argument only bounds the entire old prefix, not each individual recent cohort's survival probability (which in this policy is not a fresh Bernoulli per tag).

The corresponding work bound follows because an unserved customer's own requirement does not affect its history before selection. For precision one may use stationary transport from arrivals to own gates. A given arrival is counted once at each eligible gate through and including its selection gate; call their number J. J depends on other service requirements, arrival clocks and gate counts, but not on the tag's requirement B, since the tag is not served and its mark is not consulted before selection. Under arrival Palm, B has its original input-mark law independent of J. The nonnegative stationary mass-transport identity between arrival point process and gate point process therefore gives

r_S E^{gate} N_0 = λ E^{arr} J,
r_S E^{gate} W_0 = λ E^{arr}(B J)= λ b E^{arr} J.

(The expectation identities are legitimate for extended nonnegative integrals, and the count identity already gives finiteness.) Similarly, the gate incidences for jobs also present h gates earlier number (J−h)_+ for each arrival, so the same transport shows that the original work of this oldest population has expectation b times its expected count. Thus

E W_0=ρ_i Sc/p,   E old work before gate−h at gate0 ≤ρ_i Sc q^h/p.

This uses only independence of the tag's exogenous service mark prior to its own service and the count gate selection rule; it is not an assertion that an arbitrary size-biased stationary observational residual mark is IID. In particular any job currently in service will be handled separately. The argument can equivalently be expressed using deferred reveal of pending service marks. It covers heavy-tailed integrable service requirements.

The old-count and old-work tail estimates make scaled anchor states tight at every queue, including anchors at other queue gates: bound by the most recent own pre-gate state plus arrivals since, and use tightness of preceding cycles and uniform input law. For finite collections of cycles and observations, choose h large and discard customers already present h own gates earlier; their scaled original total work and count are arbitrarily small in probability by the displayed bounds and a finite union. All newer customers arrived within a tight finite number of cycles; the uniform marked input law bounds their largest original service mark divided by S by o_P(1). Consequently the maximum job size among any present lists over fixed finite windows in scaled cycles is o_P(1), including the one in service.

## 4. Fluid visit map and global FCFS count/work conversion

Because global FIFO never serves a younger job while an older job is left unserved, the present list consists of a contiguous final segment of all arrival history up to that instant (apart from the single possibly partially served job). At a gate there is no partially served job. Uniformly over each prefix of a present list, its original marked work divided by S differs from b times its count divided by S by o_P(1): first truncate the old jobs by the tail estimate, then apply the uniform marked renewal cumulative laws on the tight window containing recent arrivals. Taking differences of cumulative count/work at raw arrival-time endpoints yields the uniform relation for all contiguous portions, with maximum-mark endpoint error o_P(1). The old truncation error is arbitrarily small as h↑∞. During a visit the partial-job residual error is bounded by its original mark, vanishing on this scale. This proves the relation also for count and work throughout the queue path.

Conditional B_j Binomial(N_j,p), N_j/S tight, so (B_j−p N_j)/S→0 in probability: conditional variance pq N_j and truncation at N_j≤KS give a Chebyshev bound O(K/S), then K large. The actual selected work is the original work of the oldest B_j jobs, so by the uniform prefix relation it equals b B_j+o_P(S), which in turn equals p x_i S+o_P(S) if x_i is the scaled present workload. Thus h_i=p_i. This avoids an invalid claim that weighted oldest selections thin *each* arrival-order prefix proportionally.

With r=(ρ_1,…,ρ_N), the same affine visit+switch map
F_i(x)=x+(r−e_i)h_i x_i+r s_i
holds with uniform additive o_P(1) errors over any fixed number of cycles. Exhaustive remains as in the predecessor. Its linear part nonnegative, column i sum 1−(1−ρ)h_i, others one. Each initial unit basis mass in coordinate j remains at least one there until its own visit and then loses at least (1−ρ)h_j total mass. Hence full-cycle matrix ℓ1 norm ≤1−(1−ρ)min_i h_i<1. By anchor tightness and Palm point-shift stationarity, every weak limit of scaled anchor workload is invariant under the deterministic contraction, hence point mass at its unique fixed point. Work balances give cycle duration c and individual visit duration v_i=ρ_i c, own gate workload x_i=v_i/h_i, N_i/S→x_i/b_i. Exact expected C/S=c plus convergence gives L1, and the uniform fluid profile and arbitrary-time uniform phase follow by the predecessor's continuous-time work balance and Palm inversion. This derivation holds for every combination of the specified policies.

## 5. Tagged FIFO-binomial waiting law

Fix queue i, p=p_i, q=1−p, use its own gate Palm anchor g_0. Put R=q/p, v=ρ_i c, and let u∈[0,c] denote the scaled arrival phase of a customer between g_0 and g_1. Define t=u/c. At g_0, the present count divided by S tends to λ_i c/p, and the number selected divided by S tends to λ_i c; the retained count is the oldest-list suffix, all of them older than this tagged arrival, and has scaled limit λ_i c q/p. New arrivals before the tag have scaled count λ_i u by the uniform arrival LLN. Hence total older count at first eligible gate g_1, divided by S, is

λ_i c(R+t)+o_P(1),

uniformly over all arrivals of the cohort. This is a count, and the uniform prefix count/work relation gives the same expression multiplied by b_i for their work.

At each future gate j, the selected count divided by S converges to λ_i c, simultaneously on any fixed number of gates by the fluid theorem and conditional binomial bound. All selected jobs are oldest. Therefore until the tag is selected, every job served is older than the tag and each such gate removes its selected count from the count ahead. Since no younger arrival can ever become older, the tag's first selection gate converges to the deterministic integer

J(t)=floor(R+t)+1

uniformly over arrival phases bounded away by a fixed small positive distance from phase endpoints and from the finitely many t with R+t integer. Indeed at the J−1 first future gates the cumulative selection capacity is strictly less than the older count ahead on the limiting scale, and at J it strictly exceeds it; the strict margins make these inequalities uniform on the retained phase intervals. The possible J belong to a fixed finite set depending only on p. For the retained phases, the ahead count at gate J, divided by S, tends to λ_i c(R+t−J+1). All these older jobs are selected first at gate J and their work divided by S tends to v(R+t−J+1), using the uniform list-prefix relation. Since gate time (g_J−g_0)/S→Jc for every fixed J, the tag's scaled waiting time tends uniformly on these phases to

w(t)=c(J(t)−t)+ρ_i c(R+t−J(t)+1)
    =c[(1−ρ_i)(J(t)−t)+ρ_i(R+1)].

Boundary phase values need not be specified, as their empirical arrival mass tends to zero with the discarded interval lengths.

Under the stationary arrival-Palm reward argument, phase t is uniform on [0,1]. Explicitly, the cohort arrival count divided by S converges to λ_i c in probability and has exact expectation λ_i c, hence is L1 convergent. Uniform LLN gives normalized empirical arrival phase measure λ_i c times Lebesgue measure in probability. On each retained interval the uniform delay approximation holds, and the discarded small intervals contribute at most the bounded test-function bound times their arrival count. This proves convergence in probability of the scaled cohort sum of any bounded continuous delay test, with UI by the scaled count, and stationary arrival-Palm inversion then gives limit ∫_0^1 f(w(t))dt. No PASTA is assumed.

For uniform t∈[0,1], the fractional part frac(R+t) is uniform on [0,1]. Therefore

J(t)−t=R+1−frac(R+t) ∼ Uniform[R,R+1].

It follows that w(t) is uniform on
[c(R+ρ_i),c(R+1)] = [c(1−p_i(1−ρ_i))/p_i,c/p_i],

exactly the published Winands formula for Poisson systems, now proved under general renewal inputs for this explicit globally FIFO mechanism. For p_i=1 this reduces to [ρ_i c,c].

## 6. Why the two mechanisms cannot be identified by population counts

The independent-tag selection version independently first selects each present tag with probability p at any eligible gate, and serves selected tags in their original relative order. Its first selection index is genuinely geometric, so waiting has unavoidable tail P(T_i/S≥j−1)≥q_i^{j−1}, regardless of preceding cycle sizes. The separately proved fluid limit is the unbounded mixture of uniforms, not the FIFO bounded uniform. Both limit means coincide:
c(1/p−1/2)+ρ_i c/2,
which follows directly from the FIFO endpoints and the prior geometric-mixture formula. Mean-delay analysis cannot distinguish them, but their distributions and tails are fundamentally different.

At every gate, both mechanisms draw the same Binomial(n,p) total selected count distribution. With independent iid service requirements and a policy not consulting the unserved marks, one may use deferred service-requirement reveal: each next service begins with a fresh iid requirement, independent of count, input clocks and selection order. Starting from matching population counts and renewal residual states, couple the two mechanisms using the same gate counts, arrival clocks and ordered revealed service requirements; their visit durations and unlabelled population-count paths then agree, even though the identities and arrival order of which jobs enter service differ. For example the Poisson branching population PGF (10) of Winands follows in both from the binomial count and iid offspring over each selected service, despite the generally different tag service selection rules. The equality claim is for unlabelled count dynamics under these assumptions (and compatible initial undisclosed-mark histories), not equal marked workload paths or identical tagged trajectories. In stationarity it identifies compatible invariant unlabelled count laws, without asserting uniqueness of unrelated stationary models.

The source's explicit global FCFS assumption makes mechanism B a natural interpretation of its uniform timing result; one should not call that result false simply because mechanism A has different delays. The mechanisms constitute a useful explicit limitation on what information a branching population PGF encodes.

No assertion is made about arbitrary branching-compatible service disciplines, random visit orders, general setup-time heavy traffic, moment convergence of finite waiting delays, or physical deployment. The Poisson FIFO timing formula is fully credited to Winands; the new scoped contribution is the renewal extension and the rigorous comparison between two concrete service mechanisms.
