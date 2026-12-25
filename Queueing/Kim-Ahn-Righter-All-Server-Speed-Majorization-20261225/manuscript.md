# Server-speed majorization in always-busy heterogeneous queues: an all-server theorem beyond the two-server conjecture

**Independently internally reviewed mathematics, 25 December 2026.** This theorem concerns the exact primary-plus-secondary job model of Kim–Ahn–Righter (2011), in which unused capacity always executes secondary jobs and servers do not idle. It does not claim an answer to the distinct classical nonpreemptive slow-server threshold problem with idling allowed. He (18 December 2026) already proves the exact two-server conjecture and plateau. The contribution here is the all-server majorization theorem and stationary fixed-policy comparison. Both independent skeptical mathematical reviews of the exact original 18,753-byte manuscript (SHA-256 112545d4d9d0de09ea7036eec14e65c0491cdd3db778dcaa24cf116d4bac9e02) passed: Research Director receipt 2,294 bytes, SHA-256 b5a82bd860f590c15bdf122ef810744a4cbc8212329bba43172ab4019cd3624f; independent reviewer receipt 6,855 bytes, SHA-256 9fd2aa7f5b6b6140092f7aa64f7ce06ae52701041dc9f7a225b131d886e77cec. The present version changes review status, source citation and prior-screen status only; mathematical content is unchanged.

## 1. Source and theorem

Jung Hyun Kim, Hyun-Soo Ahn and Rhonda Righter, *Managing Queues with Heterogeneous Servers*, J. Appl. Prob. 48 (2011), 435–452, DOI 10.1239/jap/1308662637 [1], Section 2.4, Conjecture 1, p445, asks whether the optimal mean time in system W(μ_2) of primary jobs is nondecreasing in μ_2 when there are two servers with fixed total service rate M=μ_1+μ_2 and 0≤μ_2≤μ_1. Their Theorems 1–2, pp439–440, establish an optimal ordered threshold policy in the always-busy model for arbitrary finite numbers of servers. Their Proposition 2 proves the desired monotonicity for thresholds 1,2,3 and in light traffic, but leaves the general case open in that paper. He [2] subsequently proved exact strict two-server monotonicity through its plateau, by a backward rank recurrence comparison, before this manuscript. We independently recover the two-server result by a stationary queue argument and prove a stronger all-server majorization theorem by considering the primary queue and the in-service occupancies jointly.

Let μ=(μ_1,...,μ_m), μ_1≥⋯≥μ_m>0, M=∑μ_j. Primary jobs arrive according to a Poisson process of rate λ with 0<λ<M. All service times on server j are independent exponential with rate μ_j; primary and secondary jobs at that server have the same service-time law. There is an infinite secondary-job supply. At every service completion the freed server receives a primary job if permitted by the control and if one is waiting, otherwise a secondary job. All assignments are nonpreemptive. Primary jobs are identical for the objective, and W*(μ) is the optimal stationary mean time in system (queue plus service) for primary arrivals. This is exactly [1] Section 2 model. The policy may deliberate over primary versus secondary service, but may not idle or preempt either type.

For rate vectors μ,ν sorted in nonincreasing order with the same number m and total M, say ν majorizes μ if

    ∑_{j=1}^r ν_j ≥ ∑_{j=1}^r μ_j     for each r=1,...,m,

with equality at r=m. Thus ν is at least as unequal (more concentrated) than μ.

**Theorem.** In the above model,

    if ν majorizes μ, then W*(ν) ≤ W*(μ).               (1)

Zero rate coordinates are also permitted by interpreting those servers as never supplying service (they are ignored for actual assignments and actual primary occupancies).

For any finite ordered threshold vector T=(T_1,...,T_m), 1=T_1≤⋯≤T_m, an exact formula for its stationary mean sojourn W_T is

    S_n=∑_{j:T_j≤n}μ_j,         n≥1;
    a_0=1, a_n=∏_{k=1}^n(λ/S_k), Z=∑_{n≥0}a_n;
    π_n=a_n/Z;
    W_T(μ)= [∑_{n≥0}n π_n+∑_{j=1}^m∑_{n≥T_j}π_n]/λ.     (2)

For zero-rate servers, omit their terms from the second sum. The fixed-threshold inequality W_T(ν)≤W_T(μ) holds for any such vector T used in both systems, not just the optima. If both rate vectors are strictly positive, this inequality is strict whenever S_n(ν)>S_n(μ) for at least one n, and is equality exactly when every selected prefix sum is identical. In particular if T is optimal for μ and some selected prefix is strictly increased by ν, then W*(ν)<W*(μ). More generally in the strictly positive case W*(ν)=W*(μ) holds if and only if there is a threshold vector optimal for both with identical selected prefix sums (equivalently, each ordered threshold vector optimal for μ remains optimal for ν with identical selected prefix sums). This is a structural equality criterion, not a claim that optimal thresholds are unique.

For positive m fixed, the all-servers threshold-one policy has

    W_all=1/(M−λ)+m/M.                                  (3)

It is optimal if and only if μ_m≥1/W_all, with ties allowing an optimal policy of that form. The optimal value has a global minimum W_min=1/(M−λ)+1/M, attained precisely when a single coordinate carries all capacity (if zero rates are allowed). It has a global maximum W_all at equal rates; the entire threshold-one region attains this maximum.

For m=2 this independently recovers the exact answer to Conjecture 1 already proved by He [2]:

    b_0=M(M−λ)/(3M−2λ).

On 0≤μ_2<b_0 the optimal waiting time W*(M−μ_2,μ_2) is strictly increasing in μ_2; it is constant on [b_0,M/2], equal to W_all=1/(M−λ)+2/M there. In addition every μ_2<b_0 has strictly smaller value than the plateau. Continuity holds on the whole interval, including the endpoint μ_2=0.

The formula (3), the value at μ_2=0 and the plateau cutoff for m=2 are already in [1]; the monotonicity between them is already proved by He [2]. The distinct mathematical contribution is the all-m majorization, stationary fixed-policy comparison, and corresponding strict/equality conditions. We do not claim discovery of the optimal-threshold theorem itself.

## 2. Primary-queue autonomous birth–death process

Fix T with T_1=1 and thresholds nondecreasing in the server index. Under the threshold policy server j, when it completes its present job (primary or secondary), receives a primary waiting job exactly when the number Q in the primary queue is at least T_j. Let I_j∈{0,1} indicate that the job currently processed on server j is primary. All servers are always busy under this model. By exponential memorylessness, server j's completion epochs form an independent Poisson process of rate μ_j, regardless of job types previously assigned there. Service-clock rates are independent of the primary arrival clock. The type reset does not change the server's service law.

The queue Q counts only waiting primary jobs, not those in service. At a primary arrival Q goes up by one. At a completion on server j with Q≥T_j, Q goes down by one and I_j is reset to one; if Q<T_j then Q stays unchanged and I_j is reset to zero. In particular the departure of a primary job already at the server does not itself change the waiting queue: it changes only the number in service. This observation prevents conflating the birth–death chain for Q with the total primary population.

It follows that Q alone is an autonomous birth–death chain with birth rate λ and death rate S_n at Q=n≥1. Since T_1=1 and μ_1>0, every S_n>0; above the largest threshold all servers participate and S_n=M. Hence this chain is irreducible and positive recurrent for λ<M, with unique stationary distribution π_n given by (2) by detailed balance. The tail is eventually geometric with ratio λ/M and has finite all integer moments.

The full CTMC (Q,I_1,...,I_m) has a stationary law. For example it is a countable-state Markov process with bounded total event rate, finite extra state on each queue level, and the autonomous stationary positive recurrent Q. Cesàro averages begun with Q stationary and arbitrary I are tight, because the marginal Q is fixed and I has finite range. Any pointwise subsequential limit is stationary by the semigroup identity for Cesàro averages, using tightness to pass through sums (or standard countable-state Markov-chain theory). Alternatively, positive-rate Poisson clocks reset each I_j independently of its initial value at its first completion given Q, so the stationary law is uniquely determined by the stationary queue and opportunity clocks from the past. A zero-rate coordinate is always ignored and may be set to zero. Thus all stationary means used below are finite and, even without using uniqueness, determined by the queue law and the balance equations.

For each positive-rate server j the infinitesimal generator applied to the bounded indicator I_j is

    L I_j = μ_j(1{Q≥T_j}−I_j).

Other events leave I_j unchanged. This formula includes the case where a primary completion immediately assigns another primary job, yielding no indicator change. Stationary generator balance gives exactly

    E I_j = P(Q≥T_j).                                  (4)

This is independent of any correlation between Q and the service occupancies. The total primary population N=Q+∑ I_j. Little's law yields λ W_T=E N. It applies because there are no primary losses and the policy is stable with finite mean population; a work-preserving discipline such as FCFS can implement exactly the same thresholds by [1], so there is no ambiguity from starvation or job identities. Combining (4) with the birth–death stationary law proves (2).

For clarity, the sojourn-time term in the source model includes waiting in queue and time in service. Formula (4) is essential: comparing just the waiting queue would not by itself compare the objective. The stationary birth–death reduction plus (4) treats both components.

## 3. Fixed-threshold majorization and strict comparison

Let ν majorize μ, first assuming all coordinates positive. For each queue length n the active server set {j:T_j≤n} is the first r(n) servers for some integer r(n) because T is ordered. Thus

    S_n(ν)=∑_{j≤r(n)}ν_j ≥ ∑_{j≤r(n)}μ_j=S_n(μ).

Consequently the two stationary distributions satisfy

    [π_n(ν)/π_n(μ)]/[π_{n−1}(ν)/π_{n−1}(μ)]
        =S_n(μ)/S_n(ν) ≤1.                             (5)

The ratio π_n(ν)/π_n(μ) is nonincreasing in n. As both distributions sum to one, they cross at most once, with excess probability at the smaller n under ν. Equivalently, for every k≥1,

    P_ν(Q≥k)≤P_μ(Q≥k).

A short direct verification is to subtract the tail differences and use the single-crossing sign: when the ratio at k is ≤1, all downstream summands are ≤0; when the ratio at k is >1, all upstream summands are ≥0 and the normalized total difference is zero. Thus ν gives a stochastically smaller waiting queue.

For every increasing nonnegative function of Q its expected value is no larger under ν (truncation handles unbounded Q). In (2), the queue term Q and every occupancy-tail indicator 1{Q≥T_j} are increasing. Hence W_T(ν)≤W_T(μ). If at least one S_n differs strictly, (5) shows the distributions are not identical; under stochastic order with finite mean and integer-valued Q, at least one tail is strictly smaller and E_ν Q<E_μQ, giving strict cost reduction. If all S_n are equal, their queue laws and indicator tails are equal, yielding equality. This proves the claimed strict fixed-threshold comparison.

If ν has zero coordinates, any trailing zero servers never offer service and their threshold can be recorded as any number since they are absent from the positive service-clock sum. The cumulative rate comparison remains valid when we use the same finite threshold vector, while the occupancy sum for ν omits all zero-rate servers. Thus the cost cannot increase and is strictly smaller than for an all-positive μ if at least one positive server of μ is replaced by zero under ν (the corresponding stationary tail is strictly positive because λ>0 and μ_i>0). More generally for μ with trailing zeros and ν majorizing μ, ν cannot have more positive coordinates: if the first p coordinates of μ sum to M, the first p of ν must also sum to M. Take any common finite extension of the positive μ thresholds to the zero suffix. The same comparison applies, keeping the thresholds on positive ν servers and omitting the larger zero suffix.

## 4. Optimization and equality

Theorems 1–2 in [1], Section 2.1, establish that for any positive rates, there exists an optimal socially optimal policy with finite ordered thresholds T_1=1≤...≤T_m. Their proof uses the last-come-first-priority individually optimal rule, but the thresholds also implement a socially optimal policy with any order among waiting primary jobs, because the jobs are identical. The exact objective is stationary mean time in system. We use this theorem as published and do not re-prove it.

Choose such an optimal T for the less unequal vector μ. By (2)–(5),

    W*(ν)≤W_T(ν)≤W_T(μ)=W*(μ).

If zeros are present, apply the source theorem after removing the zero-rate suffix and extend its threshold vector as above. This proves (1) for the entire fixed-M domain and does not require selecting a common optimizer. For positive μ,ν, equality in (1) forces equality in both comparisons for every T optimal at μ; in particular T remains optimal at ν and all its selected prefix sums agree. Conversely if a common optimal ordered threshold vector leaves all selected prefix sums equal, the values coincide by (2). The strictness statement follows immediately.

The all-threshold-one policy gives S_n=M for all n≥1, so Q is geometric with mean λ/(M−λ) and P(Q≥1)=λ/M. This proves (3). The individually optimal last-come-first-priority threshold criterion in [1] is T_j=min{k:v_k≥1/μ_j}, where v_k is expected remaining time for rank k when all servers are busy. Under the all-threshold-one policy, v_1=W_all (a random arrival has top priority, as in [1]) and the higher-rank v_k increase. Thus all-threshold-one is individually optimal, and hence socially optimal by [1], exactly when 1/μ_m≤W_all. For necessity of the plateau criterion, a purely stationary comparison suffices, without any appeal to policy-improvement arguments. Choose any slowest server j=m and change its threshold from one to two, keeping other thresholds one. This preserves ordering and positive recurrence. Write b=μ_m, a=M−b>0. For all-threshold-one, Q has stationary geometric ratio ρ=λ/M. Under the changed threshold, S_1=a, S_n=M for n≥2. Therefore a_1=λ/a and a_n=(λ/a)ρ^(n−1) for n≥1. Let p=P(Q≥1)=(λ/a)/(1−ρ+λ/a). Then E Q=p/(1−ρ) and P(Q≥2)=pρ. The W_2 policy value is

    W_2 = p [1/(1−ρ)+(m−1)+ρ]/λ.

Comparing this to W_all=ρ[1/(1−ρ)+m]/λ by elementary algebra gives

    W_2<W_all  iff b < 1/W_all.

Indeed put A=1/(1−ρ)+m; W_2=p(A−(1−ρ))/λ, p/ρ=M/[a(1−ρ)+λ]=M/[M−b(1−ρ)]. Thus W_2<W_all iff M[A−(1−ρ)]<A[M−b(1−ρ)], iff A b<M, equivalently b< M/A=1/W_all. This proves strict necessity directly. For m=1, all-threshold-one trivially optimal and the condition μ_1≥1/W_all always holds; the comparison policy is not needed.

It follows from (1) that equal positive rates maximize W*, and at equal rates all-threshold-one is optimal. The plateau region where W*=W_all is exactly the stated condition, since we have shown strict improvement over W_all outside it. With just one positive server formula (2) gives W_min. For any vector with at least two positive rates and an ordered finite optimal T, its waiting queue dominates the geometric queue with death rate M; E Q is at least λ/(M−λ), and P(Q≥1)≥λ/M. In addition at least one extra positive server has a finite threshold and a strictly positive tail P(Q≥T_j)>0. Thus its mean total population strictly exceeds λ W_min. This proves unique global minimality up to permutation.

For m=2 write b=μ_2, a=M−b. The plateau cutoff follows directly from (3). If 0<b'<b<b_0, the optimizer at b has T_2>1, so prefix sum a strictly increases at each n<T_2 when replacing b by b', and the fixed-threshold strict comparison proves W*(b')<W*(b). At b'=0 the global minimum is strict. If b<b_0, W*(b)<W_all by the stationary necessity calculation. Together these prove the precise monotonicity profile, including threshold changes and ties.

Continuity on the positive two-server interval follows because on every compact subinterval of b>0 the optimal threshold is uniformly bounded by the source's no-arrival threshold bound (Corollary 2, p441, before Section 2.2), so W* is the minimum of finitely many continuous functions (2). At b=0, choose the policy that never assigns a primary job to the slow server, which is allowed and stable for b small enough that a>λ. The slow server continues processing secondary jobs, and primary jobs form a single-server always-busy queue with service rate a. Its mean time is 1/(a−λ)+1/a→W_min. Hence W_min≤W*(b)≤this quantity, proving continuity at zero too. No derivative computation or assumption of smooth dependence of the optimal threshold has been used.

## 5. Important scope and prior credit

[1] J. H. Kim, H.-S. Ahn and R. Righter, Managing Queues with Heterogeneous Servers, J. Appl. Prob. 48 (2011), 435–452, DOI 10.1239/jap/1308662637, https://doi.org/10.1239/jap/1308662637 . Exact primary text inspected: Section 2.1 model and Theorems 1–2; Corollary 2 p441 (before Section 2.2) threshold bound and Section 2.3 waiting-time recurrences; Section 2.4 Conjecture 1, p445, and Propositions 1–2 including threshold-one plateau and partial cases t≤3. We credit all these prior results.

The decisive simplification here uses the independent always-busy opportunity clocks, so it must not be transferred to Section 3 of [1], the classical heterogeneous queue with genuinely idle servers. In that model the service-opportunity process depends on busy states and queue length is not autonomous under the same thresholds. In particular this paper does not resolve the more recent Wang et al. 2026 threshold theorem for one fast and two identical slow servers or any extension of its no-secondary-job setting. No claim is made for heterogeneous primary versus secondary service rates, nonexponential services, renewal arrivals, or finite-buffer objectives in the main theorem.

[2] Zixuan He, Balancing speeds increases optimal primary sojourn up to the two-server plateau, WRS-P010270-v1, 18 December 2026, DOI 10.5281/zenodo.25363271, https://worldresearchstate.com/research/papers/WRS-P010270/v/1/. Direct specialized prior review confirmed the exact two-server conjecture, strict monotonicity and plateau, by a same-threshold backward rank recurrence comparison. This is mandatory priority credit; no original two-server solution is claimed. The all-server extension and stationary occupation proof are the subject of the present theorem. Conventional source search and the internal repository exact DOI search found the primary 2011 paper and related slow-server literature. Broad direct WRS screening (12,635 full-text versions) found no matching all-server generalization; the closely related He result concerns two servers only. Indexed primary-literature and internal exact DOI screens likewise revealed no matching all-server theorem. These screens do not certify priority. Priority remains provisional; no external referee acceptance or formal verification is claimed.
