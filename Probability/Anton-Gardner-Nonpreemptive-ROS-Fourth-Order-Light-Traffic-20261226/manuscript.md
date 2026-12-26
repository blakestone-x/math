# Nonpreemptive random-order versus FCFS redundancy: exact fourth-order light-traffic distinction on three servers

**Internally audited mathematical manuscript, 26 December 2026.** The model is cancel-on-completion redundancy-2 on three identical servers, all copies independent exponential of mean one. We compare genuine nonpreemptive local random order of service (ROS) against local FCFS. An exact stationary coefficient recursion proves that ROS produces a strictly different, and slightly larger, mean queue length at all sufficiently light positive loads. This is a quantitative refinement and direct nonpreemptive ROS answer, not a first disproof claim of the broader policy-insensitivity conjecture. Prior Xie–Anton–Gardner–Righter (2025) expressly disprove that broader conjecture, as explained below.

## 1. Model and results

There are three servers labelled 0,1,2. Jobs arrive by a Poisson process of total rate a, and choose their two distinct servers uniformly among the three pairs. The two replicas have independent Exp(1) service requirements, independent across arrivals and from the process. Each server serves one replica at unit speed whenever nonempty. The first completion of any replica removes that job, including its other replica whether waiting or in service, instantaneously. A server whose active job leaves starts another compatible present job if one exists. FCFS chooses the oldest waiting replica; ROS chooses uniformly and independently among waiting replicas of that server. Existing active replicas of other jobs are not preempted. If two servers simultaneously become free by the same cancellation, each independently chooses from its available waiting replicas. They are allowed to select replicas of the same remaining job, exactly as the model allows simultaneous replication. Exponential memorylessness gives a unit-rate completion clock for every busy server even conditional on the state below.

Let N be the stationary number of distinct jobs in the system and Q be the stationary number of replicas at a specified server, including active service. By symmetry the distribution of Q is the same at every server. Subscripts F and R distinguish FCFS and ROS. Both stationary laws exist for 0<a<2 (the true stability range extends farther, not needed here). As a decreases to zero:

1. P_F(N=2)/P_F(N=0)=7a²/36 exactly, and P_R(N=2)/P_R(N=0)=7a²/36+a⁴/26244+O(a⁵).
2. P_R(Q=1)−P_F(Q=1)=−a⁴/19683+O(a⁵).
3. P_R(Q=2)−P_F(Q=2)=a⁴/19683+O(a⁵).
4. E_R[N]−E_F[N]=a⁴/13122+O(a⁵), and E_R[Q]−E_F[Q]=a⁴/19683+O(a⁵).

Thus the stationary distributions disagree even at individual server marginals, and ROS has strictly larger expected distinct-job count, replica count, and (by Little's law) mean response time for all sufficiently small a>0. The last expected response time difference is a³/13122+O(a⁴). These statements are for total arrival rate a; if each class arrival rate is denoted λ, substitute a=3λ; e.g. per-server Q=2 difference λ⁴/243+O(λ⁵). No global-load monotonicity or many-server limit is asserted.

The proof below combines exact finite arithmetic with a deterministic completeness argument. It is not a truncation approximation to the stationary distribution at nonzero load.

## 2. Countable state and transition rates

Represent a state s=(J,A), where J=(J_0,...,J_{m−1}) lists the classes of all present distinct jobs in their order of arrival, each J_l one of {01,02,12}; A=(A_0,A_1,A_2) records the index of the job being served at each server, or −1 for idle. Each A_h≥0 must satisfy h∈J_{A_h}; and A_h=−1 iff no present job is compatible with h. Under FCFS A_h is necessarily the first compatible index. Under ROS there is no further restriction; every compatible active assignment is included in the finite enumeration even if unreachable. State space is countable, with finitely many states at every job count. No residual service times are needed due to independent exponential memorylessness and nonanticipating service choices. Ordered positions identify jobs even when classes coincide, allowing distinct active copies of distinct jobs of the same class.

Arrivals: each class J' appends to J at rate a/3. A formerly idle server h starts this new job iff h∈J'; all other active indices stay unchanged.

Departures: for each busy server h, at rate one the job j=A_h departs. Delete J_j, decrement active indices larger than j, and mark each server whose previous index was j as free. Existing active assignments are retained. At every free compatible server choose the smallest available remaining index (FCFS) or independently uniformly among compatible indices (ROS). If none is available, the server is idle. Multiply probabilities of the independent selections, and sum transition rates when distinct completion clocks or random choices have the same target state. The total departure rate b(s) is the number of busy servers, independent of policy conditional on J. For every m>0, b(s) is either 2 (all jobs same pair) or 3 (at least two pairs).

Write B(t,s) for the sum of normalized arrival transition probabilities from t at count m−1 to s at count m: arrival rate a B(t,s). Write D(t,s) for the sum of departure rates from t at count m+1 to s. These are nonnegative rational numbers, with row sums 1 and b(t) respectively. They have no dependence on a. All transitions change job count by exactly one. In particular the total event rate at every nonempty state is a+b(s)≤a+3.

## 3. Existence and a rigorous tail bound

For 0<a<2, count drift outside the empty state is a−b(s)≤−(2−a). The process is nonexplosive by bounded rates. Applying the stopped drift inequality to N until the empty-state hitting time gives E_s τ_empty≤N(s)/(2−a), e.g. first stop at deterministic time t and at count cutoff L, then let L and t increase using nonexplosion and monotone convergence of stopped times. From empty the mean holding time is 1/a, and it returns after a one-job state in finite mean. Every state can reach empty via consecutive departure events without arrivals; consequently the communicating class reachable from empty is positive recurrent by regeneration and has the unique stationary distribution supported there. Any legally assigned states not reachable from empty have zero stationary probability. This covers the expanded state enumeration without an irreducibility assumption on all formal assignments.

Let p_s be stationary probabilities, p_m=P(N=m), p_0=p_empty>0. Equate stationary flux from {N≤m−1} into its complement and back (bounded rates allow using the indicator as test), obtaining for every m≥1
    a p_{m−1} = Σ_{|s|=m} b(s)p_s ≥ 2 p_m.
Therefore p_m/p_0≤(a/2)^m. In particular with relative weights R_s(a)=p_s/p_0, every level-m state has R_s(a)=O(a^m) and total relative weight of all levels m≥K is O(a^K); the same holds for the first-moment weighted sum over m≥K. These are uniform in a in any fixed small interval (e.g. 0<a≤1). This controls omitted high levels irrespective of the number of states.

## 4. Exact coefficient recursion, rigorously justified

Set R_empty=1. For each nonempty state s at level m, exact stationary balance after division by p_0 is
    (b(s)+a) R_s(a)
      = a Σ_{|t|=m−1} B(t,s)R_t(a)
        + Σ_{|t|=m+1}D(t,s)R_t(a).                 (1)

For a fixed cutoff K, define c_{s,k}=0 whenever k<m and c_empty,0=1, c_empty,k=0 for k>0. For k=1,...,K compute levels m=k,k−1,...,1 in decreasing order, all legal states at that level, by
    b(s)c_{s,k}
      = Σ_{|t|=m−1}B(t,s)c_{t,k−1}
        + Σ_{|t|=m+1}D(t,s)c_{t,k}
        − c_{s,k−1}.                              (2)
All coefficients on the right are already known: first and last have previous degree; second has larger level except when m=k, where its terms are zero. There is no same-level inversion. The recursion uses at most all legal states with at most K jobs, and old coefficients of states in impossible levels are exactly zero.

Induction establishes R_s(a)=Σ_{k=0}^K c_{s,k}a^k+O(a^{K+1}) for all |s|≤K. Base K=0 for empty exact and higher states O(a); for induction increase K and descend m=K,...,1. Terms R_t on the previous degree in (1) are multiplied by a and known with remainder O(a^K), hence O(a^{K+1}) after multiplication. Terms at larger level either already expanded to current degree (by descending induction) or have level K+1 and are O(a^{K+1}) by the flux bound. Divide by constant b(s)>0 after moving aR_s to right. This proves exactly (2) to current order with controlled remainder; only finitely many states occur in each sum. All statewise errors remain O(a^{K+1}) on a finite collection. No differentiability assumption or interchange of infinite series is made. Full normalization, probabilities of level/marginal events and expectation then follow by summing coefficients through level K, because the omitted tails and weighted tails are O(a^{K+1}).

## 5. Finite exact certificate at K=4

All masks are 3,5,6 in binary (three possible pairs). Enumerate all 3^m ordered sequences of masks. Given a sequence, each server's legal active index set consists of all compatible positions, or singleton −1 if empty. For FCFS restrict nonempty set to its first position; for ROS take all combinations across the three servers. The resulting counts at levels 0,1,2,3,4 are
    FCFS: 1,3,9,27,81
    ROS:  1,3,24,183,1272.
The companion JS checker is dependency-free exact BigInt rational arithmetic. It enumerates all legal states, generates arrivals and each separate service completion followed by all independent reassignment choices, constructs incoming B and D, and performs (2). It asserts the tables below. No numerical matrix inverse or random simulation. The initial independent implementation instead used reachability through cutoff 6 and gave the same fourth-degree coefficients; the released checker explicitly enumerates all compatible assignments.

Define Z=Σ_s R_s=1/p_0, and T_2=Σ_{|s|=2}R_s. Columns are coefficients for a^0,...,a^4.
    Z_F:   1, 1/2, 7/36, 5/72, 31/1296
    Z_R:   1, 1/2, 7/36, 5/72, 2515/104976
    T_2,F: 0, 0, 7/36, 0, 0
    T_2,R: 0, 0, 7/36, 0, 1/26244
As a check on the FCFS exact leading ratio, the classical order-independent FCFS formula gives a two-job sequence weight (a/3)^2 divided by the union-server counts for prefix lengths one and two. There are 3 same-class sequences with denominators 2·2 and 6 different-class sequences with 2·3, yielding 7a²/36 exactly. The finite recurrence independently confirms this through order four.

To normalize a statistic w(s), take Y=Σ_s w(s)R_s and expand Y/Z. Since Z_0=1, if U=Y/Z then U_k=Y_k−Σ_{j=1}^k Z_j U_{k−j} by coefficient multiplication. For H_r=P(Q=r), set w(s)=1 when exactly r masks in J contain server 0; no dependence on active assignment. For M=E[N], set w(s)=|s|. The exact normalized coefficient tables:
    H_0,F=H_0,R: 1, −1/3, 0, 0, 0
    H_1,F: 0, 1/3, −5/54, −1/243, −1/2187
    H_1,R: 0, 1/3, −5/54, −1/243, −10/19683
    H_2,F: 0, 0, 5/54, −19/972, −1/486
    H_2,R: 0, 0, 5/54, −19/972, −79/39366
    H_3,F=H_3,R: 0,0,0,23/972,−19/5832
    H_4,F=H_4,R: 0,0,0,0,101/17496
    M_F: 0,1/2,5/36,1/24,17/1296
    M_R: 0,1/2,5/36,1/24,1385/104976.
All remainders O(a^5) are rigorous by Section 4. As a separate exact sanity check, stationarity of aggregate birth/death rates gives E[b(s)]=a and symmetry P(Q>0)=a/3, hence H_0=1−a/3 exactly in both policies. Every job has exactly two replicas, so sum of three server queue lengths is 2N pathwise; symmetry E[Q]=2E[N]/3. Arithmetic of the table yields the reported fourth-order differences. In particular the sign is strict for all sufficiently small positive a because the coefficient is nonzero. Little's law is justified by positive recurrence and finite queue expectation from the geometric tail bound. The proof does not give an explicit nonasymptotic numerical threshold a_0, nor require one to establish counterexamples to universal policy-insensitivity.

## 6. Prior art and scope

Primary named source: Elene Anton and Kristen Gardner, The stationary distribution of the redundancy-d model with random order of service, ACM SIGMETRICS Performance Evaluation Review 51(2) (2023), 9–11. Author's own bibliography verifies exact title and issue, and Dorsman–Gardner, New directions in pass-and-swap queues, Queueing Systems 107 (2024), 205–256, DOI10.1007/s11134-024-09914-1, explicitly describes their conjecture that cancel-on-completion redundancy FCFS and ROS steady-state distributions coincide, with numerical evidence to contrary and then-unresolved exact question. The original 2023 full text was not available via the checked author publication list; we rely on the direct follow-up's description, not inferred assumptions beyond the explicit symmetric redundancy model. DOI source indexed primary excerpt verified 26 December 2026.

IMPORTANT: Runhan Xie, Elene Anton, Kristen Gardner and Rhonda Righter, Insensitivity for Matching Systems, Queueing Systems 109 (2025), article 15, DOI10.1007/s11134-025-09943-4, §4.2, explicitly disproves their own broader Conjecture4.1 for random versus first-come matching in the M-model, and states an extension to redundancy-d with three servers and d=2 as a definitive disproof of Anton–Gardner's broad conjecture. This prior conclusion must be credited. Their proof concerns random selection at matching/service events, not independently choosing and retaining an active replica until completion/cancellation in genuine nonpreemptive local ROS. The comparison of random matching with processor-sharing-like state-departure rates is distinct from the active-state recursion here. We do not rely on whether the authors intended random matching and ROS to be equivalent. Even if interpreted as a prior disproof in precisely this model, the explicit fourth-order individual-server marginal and mean coefficients remain the present quantitative contribution.

Nicolas Gast and Benny Van Houdt, Approximations to Study the Impact of the Service Discipline in Systems with Redundancy, Proc ACM Measurement and Analysis of Computing Systems 8(1) (2024), DOI10.1145/3639040, arXiv:2401.07713 §2.2 Table1, already give numerical comparison of exactly the same 3-server d=2 model for PS versus FCFS, using truncated count-level Markov chains and simulations. They find distinct queue distributions, not an exact small-load coefficient for nonpreemptive ROS. Their arrival notation is nλ total, equivalent to our a=3λ. Standard product-form FCFS prior Gardner et al., Redundancy-d: The Power of d Choices for Redundancy, Operations Research 65(4) (2017), 1078–1094, is credited for exact baseline as used in §5. Anton–Ayesta–Jonckheere–Verloop 2021 prior proves larger stability range for ROS/FCFS; this manuscript uses only the elementary a<2 bound.

Conventional direct indexed primary queries for exact title, ROS/FCFS light traffic counterexamples, Anton–Gardner and exact cited source surfaced the above prior, not the exact fourth-order ROS coefficients. Repository search for pass-and-swap and DOI found existing Dorsman–Gardner non-Markovian exogenous independent swapping-limit product-form packet, not a ROS computation; no duplicate old claim. Search for redundancy-d model with random order returned zero. Special archive-level direct priority gate not performed due previously unavailable authorized access; no first priority claim. No new external communication, no GitHub edits, and no claim about empirical hardware or real-world performance. Independent cold review required before publication.
