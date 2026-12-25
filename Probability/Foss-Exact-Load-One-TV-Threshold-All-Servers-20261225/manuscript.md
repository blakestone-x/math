# Exact single-server-load threshold for total-variation convergence of stationary-ergodic multiserver FCFS queues, with exponentially mixing counterexamples at every higher stable load

Independently audited mathematical manuscript, 25 December 2026. The exact original 22,000-byte manuscript (SHA-256 6795a404c80394e15967cdfb1095c4fb72237f4b8475d807d7f9590f1ceda88f) received two independent internal mathematical PASS reviews. This revision changes review metadata only; theorem and proof are unchanged. Neither human external peer review nor formal Lean verification is claimed. Literature priority remains provisional. The original conjecture of Foss (2009, [arXiv:0909.0462](https://arxiv.org/abs/0909.0462), §1.1 p.2; ORdős Problem 132) is already known false. Zixuan He, *Maximal total-variation separation in stable stationary-ergodic multiserver queues*, [WRS-P001255-v1](https://worldresearchstate.com/research/papers/WRS-P001255/v/1/), 1 December 2026, DOI [10.5281/zenodo.24701176](https://doi.org/10.5281/zenodo.24701176), gives TV distance one at every finite time for all m≥2 even with unit interarrivals. The separate previous repository result [Maximal total-variation separation in a stable two-server queue with exponentially mixing regenerative input](https://github.com/blakestone-x/math/tree/aa3d75e2c8a5b5e905d6e5fc04cf3aa40b319b45/Probability/Foss-Exponentially-Mixing-Regenerative-GG2-Maximal-TV-Separation-1353), 23 December 2026, gives an exponentially strongly mixing regenerative-input example at m=2 and load 8/5. Both results are fully credited. The distinct contribution here is the sharp load threshold for the universal guarantee, including the load-one endpoint, and a single construction realizing every prescribed higher stable load for every m≥2 even under exponentially strong mixing. Our variable-length block construction has bounded positive inputs; the emitted blocks are dependent through neighboring marks, not independent regenerative input blocks. We do not claim unit interarrival times, the first negative answer to Foss, or priority for the elementary stationary conservation or Loynes arguments.

## 1. Model, theorem and source scope

Fix an integer m≥2. Let (σ_n,t_n) indexed by n∈Z be stationary ergodic service/interarrival pairs, with positive entries almost surely, 0<E t_0<∞, and E σ_0<∞. Here t_n is the time *after* customer n until n+1. Define ρ=E σ_0/E t_0, the load measured in single-server capacity units, not divided by m. Assume ρ<m. The exact Kiefer–Wolfowitz recursion for the ordered FCFS workload vector at customer arrivals is

    W_{n+1}=F_{σ_n,t_n}(W_n)
            =sort((W_n+σ_n e_1−t_n 1_m)^+),                                                 (1)

where sorting is nondecreasing, 0≤W_{n,1}≤…≤W_{n,m}, and the positive part is coordinatewise. Formula (1) is the exact recursion printed in Foss §1.1. The underlying mean-load stability hypothesis guarantees the finite minimal stationary workload constructed by starting (1) at zero arbitrarily far in the past (this is the known Loynes–Kiefer–Wolfowitz stability fact recalled in Foss; we use it only on the positive side, and prove finiteness directly for the negative construction). Write π_min for the law of that stationary vector. Initialize the forward trajectory at W_0=0. Use total variation distance ||μ−ν||_TV=sup_B |μ(B)−ν(B)|, so the maximum is one.

**Theorem.** For every fixed m≥2:

(a) If ρ≤1, all stationary ergodic inputs as above give finite almost-sure coalescence of the empty-start process with the minimal stationary process on the same future input. In particular ||Law(W_n)−π_min||_TV→0. This assertion also holds for nonnegative service/interarrival times, with positive finite E t_0 and finite E σ_0, if the finite minimal stationary workload exists.

(b) For every real prescribed ρ∈(1,m) there is a stationary ergodic input with all service and interarrival times bounded and strictly positive, with exponentially decaying strong-mixing coefficients, and with exactly E σ_0/E t_0=ρ, for which

    ||Law(W_n)−π_min||_TV=1        for every finite n≥0,

yet Law(W_n) converges weakly to π_min. Thus the threshold ρ≤1 is exact for the universal empty-start total-variation guarantee, even within the strongly mixing class on the failure side. The failure-side construction uses random customer-block lengths m and m+1, with dependence between consecutive blocks via two neighboring iid marks.

The question in Foss is precisely empty-start TV to stationarity with strict subcritical load ρ<m under arbitrary stationary ergodicity; it is not an assertion that every stationary law is unique. Our theorem refines the already-known negative answer by load regime. The positive side concerns the minimal law and the empty start, not arbitrary deterministic initial workloads at the endpoint.

## 2. Universal positive side, including ρ=1

Let W_n^* be the finite minimal stationary workload, obtained by the backwards monotone construction, and couple the empty-start process W_n to it on the same future. The maps (1) are coordinatewise monotone on sorted vectors (coordinate addition, clipping and sorting are each monotone). Thus W_n≤W_n^* coordinatewise; whenever W_n^*=0, the two vectors coincide and remain equal in the future. It is enough to show P(W_0^*=0)>0, since W_n^* is a measurable, shift-equivariant function of the two-sided ergodic input, so its zero event then recurs infinitely often almost surely.

Write V_n=Σ_i W_{n,i}^*. The total work delivered in the interarrival interval after customer n is

    D_n=∫_0^{t_n} b_n(s) ds,
    b_n(s)=#{i: (W_n^*+σ_n e_1)_i>s}.

This identity is exactly the amount subtracted by coordinatewise positive-part operations in (1); no independence assumptions are needed. Thus V_{n+1}−V_n=σ_n−D_n, and 0≤D_n≤m t_n. In particular this increment is integrable even if E V_n=∞. Stationarity implies E(V_{n+1}−V_n)=0: truncate both variables at a common M, subtract expectations, and let M→∞ by dominated convergence since the absolute truncated difference is bounded by |V_{n+1}−V_n|. Consequently E D_n=E σ_n.

Suppose P(W_0^*=0)=0. By stationarity this means every workload vector at every integer customer index is nonzero, almost surely. In particular each interarrival interval ends with positive total residual workload, so b_n(s)≥1 throughout 0≤s<t_n. Hence E σ_n=E D_n≥E t_n, contradicting ρ<1. When ρ=1, we must also exclude equality in this bound. On a customer arrival with σ_n>0, pre-arrival workload is nonzero. If its smallest coordinate is zero, the new job occupies that coordinate while some other remains positive. If its smallest coordinate is positive, all m≥2 coordinates are already positive. In either case at least two coordinates of W_n^*+σ_n e_1 are strictly positive. For strictly positive t_n, b_n(s)≥2 on a positive-length initial part of that interval. Therefore D_n>t_n on this event and D_n≥t_n everywhere, contradicting E D_n=E t_n. The assumed positive service times make the event certain, but positivity with nonzero probability suffices.

For the nonnegative-times extension at ρ=1, E σ_n=E t_n>0 implies that with positive probability there is a strictly positive arriving service. At such an arrival the same argument gives at least two positive coordinates immediately after assignment. If the current gap is zero, no residual service is subtracted; this remains true through any subsequent zero gaps, since adding other service cannot remove positive coordinates. Almost surely some subsequent gap is strictly positive by ergodicity and E t_n>0. At that gap b≥2 for positive duration. The countable union over candidate gap indices has positive probability, so by stationarity at least one, and hence the prescribed time index, has positive probability of D>t. Again E D>E t. If ρ=0 the earlier strict inequality already applies. Thus for ρ≤1 we necessarily have positive probability of the zero workload vector.

Coupling finishes the proof: the stationary zero event is recurrent at arrivals, and the first future such event occurs at an almost-surely finite customer index τ. Since W_n=W_n^* for all n≥τ, ||Law(W_n)−π_min||_TV≤P(τ>n)→0. This argument proves the exact endpoint without any moment condition on the stationary workload itself.

## 3. Parameters and stationary strongly mixing input at any prescribed 1<ρ<m

Fix m≥2 and ρ∈(1,m). Put

    h_set=H={3^−k:k=1,2,…},        h_* = 1/3,       L=2m.

Let h_j be iid marks, each in H with every possible value having positive probability (for example P(h_j=3^−k)=2^−k), indexed by blocks. Almost surely their past and future infima are zero. Critically

    H ∩ (H−H)=∅.                                                                             (2)

Indeed differences of two equal powers are zero; differences with negative sign are negative; a positive difference of distinct powers is 3^−k(3^r−1) with r a positive integer, and cannot be a power of 3 because the integer factor is not divisible by 3 and is at least 2.

Use independent block types b∈{0,1}, equally likely. Within each block, arrival ages are integers, measured from its beginning. All blocks have the same elapsed time T, a large positive real number chosen below. Let type zero be the following m customers:

- For j=0,…,m−2, a dummy job arrives at age u_{0,j}=2j.
- The final job arrives at age L=2m.

Type one contains m+1 customers:

- One short job of service 1 arrives at age 0.
- For j=0,…,m−2, a dummy job arrives at age u_{1,j}=2j+2.
- The final job arrives at age L.

In each block let the dummy jobs have service requirements A_b−u_{b,j}, so each dummy completes at age A_b if it entered an idle server. Let the final job's service be T+Δ_j, where Δ_j=h_{j+1}−h_j is the difference between the marks of the next and current block. All interarrival times are differences between the displayed ages, plus the gap T−L from the last age to the next block start. They are strictly positive.

Choose

    A_b = [(ρ−1)T−b+Σ_{j=0}^{m−2}u_{b,j}]/(m−1).                                           (3)

Since 0<(ρ−1)/(m−1)<1, choose T large enough that

    2L+2 < A_b < T       for both b, and T>L+1.                                              (4)

All service times are then positive and bounded (T+Δ_j> T−1/3). The total service of the short and dummy jobs in either type is b+Σ(A_b−u)= (ρ−1)T by (3); adding the final service gives ρT+Δ_j. The total elapsed gap time is T.

We construct the two-sided stationary input by a finite stationary Markov chain of phases: phases are (b,k) for b=0,1 and customer indices k=0,…,m+b−1 within the corresponding block. It moves deterministically within a block, and from the last phase independently chooses the next first phase (0,0) or (1,0) with equal probabilities. The chain is irreducible and aperiodic, since the first phase of type zero has possible return lengths m and 2m+1 (gcd one). Each phase has invariant probability 1/(2m+1), as direct balance (flux into each type's first phase from the two last phases) verifies. The intensity of block starts is 2/(2m+1), and the next type at starts is an independent fair choice in both forward and stationary renewal representations.

Attach an independent iid sequence of H-valued random variables to all integer customer indices, and use the mark at each block start as that block's h_j. Then conditional on the phase chain the marks of successive blocks are iid with the prescribed distribution. Each emitted pair (σ_n,t_n) is a measurable function of the phases and iid raw marks in a bounded window [n−m,n+1]: the only mark-dependent emission is the last service, using its own block-start mark and the next block-start mark (the latter at index n+1). Hence the emitted two-sided input is strictly stationary and exponentially strongly mixing. Explicitly a finite irreducible aperiodic Markov chain has a geometric minorization over some fixed number of steps, and has α-mixing coefficients ≤Cq^k for q<1. Its independent product with iid raw marks retains that bound (couple the future phase chains and use identical future iid marks). Taking functions of a bounded observation window shifts the mixing lag by at most m+1, so the bound remains exponential after changing C. In particular the input is ergodic. There is no claim of independent service and interarrival coordinates, and no claim that emitted blocks are iid: the Δ_j share adjacent h_j. Both dependencies are permitted by Foss's original stationary-ergodic model.

Compute the means under the stationary law using the phase probabilities. For a complete block of either type the sum of interarrival times is T and expected total service is ρT, since EΔ_j=0 conditional on phases. Thus stationary E t_0=2T/(2m+1) and Eσ_0=2ρT/(2m+1). The offered load is exactly ρ.

## 4. Exact block map and bounded invariant domain

At the start of a block suppose the sorted state consists of m−1 zeros and a single coordinate w, with

    0≤w≤L+h_*.

For a type-one block its first short job enters an empty coordinate (there is one because m≥2), completes by age 1, and has disappeared before the first dummy arrival at age 2. The previously positive coordinate has simply fallen to (w−2)^+. In type zero there is no short job. Each of the next m−1 dummy jobs enters an empty coordinate. To verify this without relying on identities, proceed inductively: after j<m−1 dummy placements there are at least m−1−j zeros in the remaining coordinates, and all placed dummy residuals are positive until at least the final age L because A_b>L. The old coordinate follows (w−u)^+ until the final age u=L, independently of the dummy placements. If it becomes zero, ties among zeros do not change the resulting workload multiset.

At the last arrival age L, the state therefore consists of m−1 identical dummy residuals A_b−L, and one old coordinate (w−L)^+≤h_*<A_b−L. The final job is assigned to this smaller coordinate. During the final gap T−L all dummy coordinates reach zero by (4). The surviving coordinate is

    w' = (w−L)^+ + (T+Δ_j)−(T−L)
       = max(w,L)+Δ_j.                                                                      (5)

This quantity is strictly positive since L≥4, |Δ_j|<h_*. For z=(w−L)^+, the exact induced map is

    z' = (z+Δ_j)^+.

When a forward trajectory starts empty at a block boundary j_0, we have z_{j_0}=0. The scalar recursion telescopes, giving at every later block boundary j

    z_j = h_j−min_{j_0≤i≤j} h_i,
    w_j = L+h_j−min_{j_0≤i<j} h_i        for j>j_0.                                          (6)

These identities by induction also verify the invariant upper bound w≤L+h_*: hence every use of (5) is justified, not a formal extrapolation beyond its domain.

If the forward trajectory starts empty at an interior customer phase instead, all remaining dummy jobs of that block enter empty coordinates and no old persistent workload exists. At any subsequent arrival in that incomplete block, prior dummy residuals are all equal A_b−age and are above L+2 (by (4)); the optional short job is absent or has completed before the next arrival. In particular the final job is placed in an empty coordinate since at most m−1 dummies were placed. After the final gap the first complete-block boundary has w=L+Δ_j=L+h_{j+1}−h_j. This lies in [0,L+h_*], and its z-value is max(h_{j+1}−h_j,0). The same induction as (6) applies to later boundaries, using the mark of the incomplete initial block in the minimum. Thus all reachable states satisfy the claimed bounded-domain formulas, whether initial phase is a block start or not.

## 5. Exact minimal stationary workload and mutual singularity

For each block j, prescribe the boundary workload m−1 zeros plus

    w_j^*=L+h_j.

This obeys the exact map (5) on its invariant domain. At each arrival age u within the block (including the optional short-job time and the final-job time), the old coordinate is L−u+h_j>0; each placed dummy has positive residual A_b−u>L+2; all other coordinates are zero. The short job, if present, finishes between arrivals and is not among the pre-arrival residuals. Thus these vectors specify a stationary solution throughout the full two-sided phase+mark environment.

To check minimality, fix a block start j, initialize at zero at a sequence of earlier full block starts j_0→−∞, and use (6). The past iid marks have infimum zero almost surely, so their backward finite minima decrease to zero. For each fixed j the resulting w_j increases to L+h_j. Monotonicity of all maps ensures backward initialization at intermediate phases is squeezed between the trajectories started at neighboring full block starts. For intermediate observation times, continuity of the finitely many maps from the preceding block start yields the same stationary vectors. This is exactly the backward zero-start limit, which is minimal since every nonnegative stationary workload trajectory on the same driving environment dominates each finite past zero-start trajectory. In particular π_min is this law and not an arbitrarily chosen stationary solution.

Define the fixed countable Borel set of scalar residuals

    S_0 = ⋃_{u∈{0,2,4,…,L}} (L−u+H),

and the workload event S={at least one coordinate belongs to S_0}. All members of S_0 are strictly positive, at most L+1/3. For the stationary workload every arrival age u is an even integer in the displayed set and its old coordinate L−u+h_j belongs to S_0. Thus π_min(S)=1.

For a finite trajectory from empty, before the first complete block start it has no old coordinate and all earlier placed dummy residuals are above L+2, so has no coordinate in S_0. This also holds at the initial zero vector. At all subsequent block starts the boundary formula (6) or its incomplete-block counterpart gives w=L+h_j−h_i for some actual past mark h_i∈H, except a possible initial zero boundary. At age u within that block, the old residual is either zero or L−u+(h_j−h_i). If a strictly positive such value could belong to S_0, we would have

    (h_j−h_i)−h_k = u−v

for some h_k∈H and even age v in the same displayed set. The left side lies strictly between −2/3 and 1/3, so the integer on the right must be zero. This contradicts (2). If the old coordinate clips to zero there is no issue because 0∉S_0. Every placed dummy residual is above L+2, and the short job is never present at a later arrival. During the first complete block that starts with w=0 the same argument applies directly (old coordinate remains zero until its final service). Hence W_n∉S for every finite n almost surely. This proves ||Law(W_n)−π_min||_TV=1 at all finite customer indices, with an explicit single fixed separating event.

Finally couple finite and stationary trajectories on the same future input. At successive complete block starts, (6) shows their coordinate difference is the minimum of finitely many visited H-marks since initialization. These minima decrease almost surely to zero. The finitely many maps within each block are each nonexpansive in supremum norm, because addition of a common vector, positive-part clipping, and sorting each preserve this nonexpansiveness. Thus ||W_n−W_n^*||_∞→0 almost surely along all customer indices, not merely along block starts. Stationary W_n^* has constant law π_min, proving weak convergence. The maximal TV failure therefore genuinely separates weak and TV convergence rather than disproving queue stability.

## 6. Scope and priority

Foss's original source was inspected directly: arXiv:0909.0462v1 §1.1 PDF p.2 formulates the strict load condition Eσ<mEt and empty initial vector, and explicitly asks for TV convergence under stationary ergodicity alone. The cited original Kiefer–Wolfowitz recursion agrees with (1). Earlier work on Loynes monotonicity, coupling, stationary empty events, queue-specific renovation conditions, and stability is extensive; the positive-side argument uses standard work conservation and the known minimal stationary construction. A one-server workload bound immediately gives elementary finite coupling below single-server capacity, so no priority is asserted for the basic sub-one mechanism. The precise load-one endpoint and matching all-load strongly-mixing counterexample constitute the combined sharp classification.

A direct priority lane inspected He WRS-P001255-v1 full text: Theorem 1 gives maximal TV separation for every m≥2 at some strictly subcritical load with unit gaps and bounded positive stationary ergodic service process, using fixed m-customer blocks and random phase. It does not state either every prescribed load or a universal guarantee at load≤1, and its mechanism is related through scalar block workload maps. Our earlier repository packet above handles strong mixing only at m=2 and load 8/5 with independently regenerative blocks of lengths 3 and 5, by a scalar maximum map. The present sharp-threshold theorem and all-m/all-load exponentially mixing construction use a different scalar map (reflected coboundary with countable independent marks and adjacent differences). The old result with independent blocks is not claimed here at all m. At no point is the original disproof presented as new.

Conventional searches for the exact Foss conjecture, stationary ergodic multiserver total variation, load-one and irrational/block constructions found Foss and known related queueing literature, as well as the earlier internal and He results identified by the priority lane. This does not establish absolute priority of the combined classification. A separate direct WRS priority lane inspected the 12,447-work catalogue with queries 'Foss exact load total variation' (two unrelated stationary shortest-count/sparse-delay-history works), 'multiserver queue total variation load threshold' (zero), and 'stationary ergodic multiserver queue exponential mixing' (zero). It confirmed the original He theorem's distinct scope from the new load classification. Two independent internal mathematical audits passed the original theorem; this is not external expert validation or formal verification.


Review receipts accompanying this manuscript:

- [Director independent mathematical audit](audit-director.md).
- [Taranenko3 independent mathematical audit](audit-taranenko3.md).
