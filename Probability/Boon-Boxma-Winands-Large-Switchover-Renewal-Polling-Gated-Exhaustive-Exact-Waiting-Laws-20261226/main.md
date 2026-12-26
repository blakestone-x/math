# Large deterministic switch-over limits for general renewal polling: stationary fluid cycle and exact waiting laws

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `d8aa3455ebfb95ed1028f671653b6c9a0c5129f204d010451d621df325fb0fec`. No external peer review or settled priority.

Independent internal mathematical audits passed. The result gives a rigorous affirmative answer in the full classical mixed gated/exhaustive service family to the stationary limit conjecture of Marko Boon, Onno J. Boxma and Erik M. M. Winands, *On open problems in polling systems*, Queueing Systems 68 (2011), 365–374, DOI 10.1007/s11134-011-9247-9, arXiv:1408.0142v1, §4.2 Conjecture 4.2 and Open Problem 2, https://arxiv.org/pdf/1408.0142#page=5 and #page=7. The source §4 asks for a deterministic scaled cyclic system under general renewal arrivals as deterministic switch-over times diverge with fixed ratios, extending Winands' Poisson-arrival results credited in source [27]. Eq(7) gives the corresponding uniform waiting law for branching-type Poisson systems. The source experiments explicitly use exhaustive service; its model also identifies gated service as a basic branching type. We prove the theorem for arbitrary mixtures of these two disciplines, for all fixed stable loads, requiring finite first moments only and the existence of the stationary polling system as assumed in the source model §2. We do not assert the conclusion for every conceivable discipline that happens to admit a branching interpretation under Poisson arrivals, or for dynamic visit-order or limited-service regimes.

Direct exact source-ID repository gate returned zero. The existing Boon–Winands positive-switch paper in the research repository concerns simultaneous critical heavy-traffic limited service under Poisson input, not fixed load and large deterministic switch-overs with renewal input. Direct conventional exact problem and title/author searches found the original and subsequent related literature, but no exact affirmative proof for this full classical mixed family; a 2021 polling review (DOI 10.3390/math9020117) still describes the two source open problems. Priority remains provisional and no first-priority or expert acceptance is asserted. The essential argument below is stationary Palm transfer through the deterministic switch intervals, followed by a strict contraction of the fluid cycle map.

## 1. Model and main theorem

There are N≥1 queues, visited in the fixed cyclic order. Queue i has a stationary renewal point process of strictly positive finite-mean interarrivals, independent iid service requirement marks B_i≥0 with finite positive mean b_i, independent across queues and independent of the arrival processes. Assume independent stationary renewal inputs of rates λ_i>0. Write ρ_i=λ_i b_i and ρ=Σ_iρ_i<1. Each queue serves in FCFS order, and independently of the index choices each discipline is fixed as either gated (serve exactly the customers present when the server arrives, in their arrival order) or exhaustive (serve until empty, in arrival order). No idle time occurs except the specified switch-over intervals; an empty visit has zero duration. Arrivals and service marks are exogenous.

The switch times after visits to queue i are deterministic S s_i, where S→∞ and s_i≥0, Σ_i s_i=1; the proof also allows s_i=s_i(S)→s_i. At least one limiting s_i is positive. By a cyclic relabeling let s_N>0. If visits coincide because some switch times or services are zero, the cyclic indexing distinguishes them; a full cycle still has length at least S. Workload and waiting times are measured in original time units, with a work-conserving unit-rate server during each nonempty visit.

Assume a stationary version of this polling system, with finite workloads and every arrival eventually served, for each S. This is the source §2 stationarity assumption; the theorem is a stationary asymptotic, not a new general stability theorem. No finite expected stationary workload is required. The input process is stationary in continuous time; one need not assume PASTA or a renewal residual distribution at polling instants.

Let P_S^0 be the Palm law at successive visits to queue 1, a cycle anchor, and C_S its next return time. Let W_S(t) be the vector of remaining service work in the queues. Use right-continuous states and a fixed consistent simultaneous-event convention; boundary effects of individual jobs do not affect the scaled limits. Write c=1/(1−ρ).

Then under P_S^0:
* C_S/S→c in probability and L1; each visit duration divided by S converges to ρ_i c.
* The entire workload path on any fixed finite number of cycles, with time and work scaled by S and anchored at a visit to queue 1, converges in probability, uniformly after the vanishing phase-time errors, to a deterministic periodic fluid profile. The initial vector is the unique fixed point of the explicit affine cycle map below.
* The queue-length profile divided by S converges to the corresponding workload coordinates divided by b_i. This applies at polling and arbitrary positions along a cycle (the single job in service does not affect the limit).
* In a stationary continuous-time observation, the limiting fluid phase is uniform on [0,c]; the deterministic periodic profile is evaluated at that phase.
* Under the stationary Palm law of arrivals of class i, its waiting time T_i (excluding its own service) satisfies

  T_i/S ⇒ Uniform[0,(1−ρ_i)c]  if queue i is exhaustive,

  T_i/S ⇒ Uniform[ρ_i c,c]      if queue i is gated.

These are exactly the source Eq(7) laws for respectively Φ_i=1 and Φ_i=1−ρ_i, now proved for renewal arrivals in arbitrary mixtures. No assertion of finite stationary second moments or a variance convergence rate is necessary.

The proof also establishes an explicit simple contraction framework for visit disciplines whose fluid behavior can be separately justified; the present proof's workload tightness and exact waiting formula are specific to the two disciplines just described.

## 2. Stationary cycle intensity and exact mean cycle

Use P_S for the time-stationary law, and let r_S denote the stationary intensity of the queue-1 poll point process. Its consecutive gaps are at least S, so the intensity is finite. Polls recur in both directions almost surely in a stationary finite-workload system: gated visits have finite duration, and exhaustive visits terminate because the input work rate ρ_i<1 and an isolated continuously working queue with finite starting work must eventually empty by the strong law. A countable sequence of visits is finite at each step. Stationary recurrence then excludes a left endpoint in time.

For each i, denote cumulative marked input work over an interval by R_i(a,b], and let A_i(a,b] be its count. Standard renewal-reward strong laws for stationary renewal inputs yield, for each fixed T,

Σ_i R_i(0,t]/t→ρ almost surely as t→∞.

Conservation of total remaining workload gives
W_tot(t)−W_tot(0)=Σ_i R_i(0,t]−B(0,t],
where B is cumulative time that the server is actively serving. Because workloads are stationary and finite almost surely, (W_tot(t)−W_tot(0))/t→0 in probability. Therefore B(0,t]/t→ρ in probability. This fraction is bounded by one, so its expectation converges to ρ. But by time stationarity that expectation equals the stationary serving probability for all t. The fraction of time switching is consequently 1−ρ, since all other time is serving, up to instantaneous transitions. A cycle contains exactly S units of switching. The stationary Campbell/Palm reward formula consequently gives r_S S=1−ρ. This also proves r_S>0.

The standard Palm inversion formula for a recurrent stationary simple point process gives E_S^0 C_S=1/r_S, hence

E_S^0(C_S/S)=c.

The sequence of indexed interpoll gaps is stationary under the Palm law (the point shift preserves Palm measure), so every fixed predecessor and successor cycle gap divided by S has this same expectation. All such gaps are tight by Markov's inequality. This step does not use Wald identities at dependent random polling times, nor finite expected stationary queue workload.

For later use, the same intensity/reward formula for class-i arrival counts N_i^cyc assigned to the containing cycle yields
E_S^0 N_i^cyc=λ_i/r_S=λ_i S c.
This is valid even when an arrival coincides exactly with a poll: use consistent half-open cycles to allocate each point exactly once. It does not require arrival times independent of the cycle boundaries.

## 3. Palm transfer of input functional laws

A critical issue in the source heuristic is dependence between cycle start and renewal-input phases. We resolve it without assuming renewal equilibrium at a polling instant.

For a time origin t and fixed M>0 define signed cumulative counts A_i(t,t+Su] for u∈[−M,M], with negative u interpreted by reversing the interval and sign. Define R_i similarly. For every fixed M and ε>0 the time-stationary probability of failure of

sup_{|u|≤M} |A_i(t,t+Su]/S−λ_i u|≤ε,
sup_{|u|≤M} |R_i(t,t+Su]/S−ρ_i u|≤ε

for all i tends to zero as S→∞. This is the usual uniform-on-compact functional strong law for two-sided stationary renewal processes and iid integrable reward marks. It follows directly from the scalar strong laws in both directions and monotonicity on each side, via a finite rational mesh; the law of the exogenous input does not depend on S or on the server policy.

The same functional laws hold in probability under P_S^0 with the origin at the poll. Indeed each queue-1 poll at time τ is immediately preceded by the deterministic switch interval [τ−S s_N(S),τ). These intervals are disjoint for distinct polls. Let Bad(τ) denote failure of the above inequalities with window M and threshold ε at origin τ. For every t in its preceding switch interval, if the time-origin inequalities on the larger window M+1 hold at t with threshold ε/2, then the inequalities at τ with threshold ε hold, by subtracting the two cumulative quantities at arguments u+(τ−t)/S and (τ−t)/S. Thus Bad(τ) implies the larger-window failure at every t in that switch interval. Campbell's formula for the union of disjoint switches gives

r_S S s_N(S) P_S^0(Bad(0))
 ≤ P_S(Bad_{M+1,ε/2}(0)).

Here the left side is the expected fraction of time in preceding switch intervals attached to bad polls, and the right side is the stationary failure probability at an arbitrary origin. Since r_S S=1−ρ and s_N(S)→s_N>0, the factor on the left is bounded below by a positive constant. Therefore P_S^0(Bad(0))→0.

This is the key Palm strong law. It holds uniformly over every fixed bounded scaled time window and, by tightness plus choosing the window sufficiently large, over random endpoints lying in a fixed finite number of cycles. In particular every such interval admits the uniform additive count/work approximation
A_i(a,b]/S=λ_i(b−a)/S+o_P(1),
R_i(a,b]/S=ρ_i(b−a)/S+o_P(1).
The maximum single job requirement divided by S among arrivals in a bounded scaled window also tends to zero, either by the work functional law and continuity of its limit or by the integrability tail bound. Translation at a poll boundary and the inclusion/exclusion of a point changes only o_P(1) scaled work and count.

It is worth noting the direction of this argument: the arbitrary-time input law is known and stable; the law at a moving dependent poll is controlled by its adjacent deterministic interval of positive macroscopic length. It avoids the circular reasoning of applying a renewal law to random polling intervals without justification.

## 4. Tightness of stationary polling workloads

Let the Palm origin be the visit to queue 1 and let the preceding queue-1 poll be at −C_S^-.

For a gated queue i, every customer present at its preceding poll was served before that visit ended, and any customer still present at time zero must therefore have arrived after that preceding poll. For an exhaustive queue the same statement holds, even with the previous end-of-visit as the sharper reference time. These preceding individual poll times all lie in [−C_S^-,0). Hence the workload and count at the present anchor are bounded by the arrivals during that interval, plus at most a negligible endpoint contribution under a simultaneous-event convention. For queue 1, the preceding poll is exactly −C_S^-.

By Section 2, C_S^-/S is tight. By Section 3, on any event C_S^-/S≤M the marked input in that interval divided by S is at most ρ_i M+o_P(1), and the count at most λ_i M+o_P(1). Thus both the initial scaled workload vector and count vector are tight.

Next-cycle lengths and every individual visit within them are similarly tight by the exact mean cycle bound, without needing a separate stationary drift inequality.

## 5. Deterministic fluid map and stationary interchange

Write x∈R_+^N for the scaled workload at arrival at queue i. Define the visit factor h_i=1 for a gated queue and h_i=1/(1−ρ_i) for an exhaustive queue, and denote by e_i the ith standard basis vector and by r=(ρ_1,…,ρ_N)^T the vector of input work rates.

For a gated visit started at actual work w_i, the actual total service duration is exactly w_i (all current jobs are served, no new arrival served during the visit), up to harmless tie convention at the instant of the gate. For an exhaustive visit of duration v, work conservation of that queue gives
0=w_i+R_i(t,t+v]−v
at the empty end, with a single possible boundary arrival term that is o_P(S). Because the cycle lengths are tight on scale S and the Palm work sum law holds uniformly on bounded windows, the scaled visit duration in either case equals h_i x_i+o_P(1).

The scaled workload vector at the next poll, after the switch, is therefore
F_i(x)+o_P(1),     F_i(x)=x+(r−e_i)h_i x_i+r s_i.
The error holds uniformly for the finitely many steps in any prescribed finite number of cycles under the Palm law: choose a large bounded window using cycle tightness and the preceding cycle bound, apply the uniform input law, and use the exact workload balances. The small error from s_i(S)−s_i is deterministic. The map is positive and affine: its ith column in the linear part is e_i+(r−e_i)h_i, nonnegative (the ith coordinate is ρ_i for gated and zero for exhaustive), with every other column the corresponding identity column. Its ith column sum is 1−(1−ρ)h_i and all other column sums are one.

The full-cycle map F=F_N∘⋯∘F_1 has nonnegative linear part M. It is a strict contraction for the ℓ1 norm. To verify this, apply the product of the linear parts to a basis vector e_j. All intermediate vectors remain nonnegative and their total mass is nonincreasing. Prior to its own visit j, coordinate j retains at least its initial unit: the visit at another coordinate leaves its existing j component unchanged and can add nonnegative new mass. At visit j, total mass drops by (1−ρ)h_j times the current j component, at least 1−ρ because h_j≥1. Subsequent steps cannot increase total mass. Hence every column sum of M is at most ρ<1. For signed vectors z, positivity gives ||Mz||_1≤ρ||z||_1 as well. Thus F has one fixed point x*, and for every x≥0 its iterates converge to x*, by the contraction theorem.

Let X_S=W_S(0)/S be the Palm anchor state, and X_S' the state at the next queue-1 poll divided by S. Palm point-shift invariance gives X_S' and X_S the same law. The uniform fluid balances give
X_S'=F(X_S)+o_P(1).
The sequence X_S is tight by Section 4. Any weak subsequential limit X thus satisfies X equal in distribution to F(X), by the continuous mapping theorem and the error convergence. Iterating this distributional identity yields X equal in distribution to F^k(X), and F^k(X)→x* almost surely for every finite X. Therefore X is deterministic x*. Every subsequential limit is the same, whence X_S→x* in probability. This is the full stationary interchange argument, not merely convergence of trajectories started at a selected deterministic scaled state.

Each subsequent workload and visit duration, by the same balances, converges in probability to the trajectory obtained by applying the F_i to x*. Their switch durations are s_i. Input and service rates during visits and switches yield the full piecewise linear periodic work profile. Its cycle duration c* satisfies the total-work balance over one cycle, 0=ρ c*−Σ_i v_i, with c*=1+Σ_i v_i, so c*=1/(1−ρ)=c. Each coordinate i is served only at its own visit, and its work balance gives v_i=ρ_i c. This also identifies the individual visit-start workload as v_i/h_i. The exact Palm mean E(C_S/S)=c and its convergence in probability to c imply L1 convergence, by the elementary fact that nonnegative variables converging to a constant with converging means converge in L1.

More explicitly, during each visit the workload evolves from its initial values with slope r−e_i until the end; during each switch slope r. The actual counterparts track these uniformly on scaled time windows by the input functional law and the convergence of event times, and hence converge to the deterministic piecewise linear profile, which is continuous. The argument may be repeated for any fixed finite number of preceding or succeeding cycles by point-shift invariance, cycle tightness and the same input law. The cyclic profile does not depend on the detailed arrival or service distributions beyond their rates and means.

## 6. Counts and arbitrary-time observation

By FCFS, at every time the customers currently in queue i form a contiguous final segment of its arrival history up to the present time. Since all customers present at the preceding gate or preceding exhaustive visit were served, the oldest still present during the current cycle is no earlier than a poll within the preceding cycle (for a time anchor at a queue-1 visit). The sum of the original service requirements of the present customers therefore differs from the actual residual workload by at most the original service requirement of the single customer in service, if any.

Given a fixed bounded scaled window covering those arrivals, the cumulative count and cumulative work functional laws imply uniformly for every contiguous block within the window:
(sum of original requirements − b_i × number of arrivals)/S=o_P(1).
This follows by writing the two quantities as differences at their arrival-time endpoints and observing that ρ_i=λ_i b_i. Endpoint marks contribute at most the maximal job size in the window, which is o_P(S). Using the window tightness from Sections 2–3, it follows that the scaled count profile differs uniformly from the workload profile divided by b_i by o_P(1). Thus the convergence includes the scaled polling-epoch queue lengths whose asymptotic determinism the source simulations investigate.

For arbitrary-time sampling in stationarity, Palm inversion expresses the expectation of a bounded continuous function of phase and scaled workload as r_S E_S^0∫_0^{C_S} f(t/S,W_S(t)/S)dt. The factor r_S S=1/c, the L1 convergence of cycle duration, and the profile convergence identify its limit as (1/c)∫_0^c f(u,w*(u))du. The same holds for queue lengths and finitely many relative trajectory times where appropriate. This establishes deterministic periodic fluid behavior with uniform random phase, without PASTA.

## 7. Tagged-arrival waiting law

Rotate the cycle anchor to visits to queue i. The conclusions about cycle durations, profile and uniform input errors at this anchor follow either by a relabeling with an appropriate positive switch reference and then shifting within its cycle, or directly by shifting from queue 1 Palm to queue i Palm, since there is exactly one such poll in each index cycle and those shifts preserve the corresponding point Palm distribution. The shift is O_P(S), so the functional input law transfers by its uniform-on-compact property. Work under this Palm law and let u∈[0,c] be the scaled phase measured from the queue-i poll. In its deterministic fluid cycle visit length is v_i=ρ_i c.

For an exhaustive queue:
* For an arrival strictly within the visit phase 0<u<v_i, waiting equals the workload ahead at the arrival, and its scaled limit is w_i(0)−(1−ρ_i)u, with w_i(0)=(1−ρ_i)ρ_i c. This equality holds by FCFS because all such arrivals will be served before the visit ends and future arrivals cannot move ahead.
* For an arrival in the intervisit phase v_i<u<c, it waits the remainder of the cycle and then the work ahead from arrivals since departure at time v_i. Its scaled limit is c−u+ρ_i(u−v_i).

The actual waiting expressions differ uniformly from those limits away from arbitrarily small neighborhoods of the two phase boundaries, by the profile and input laws and the simultaneous negligible mark bound, including the next visit start. Both deterministic branches have slope −(1−ρ_i). The first covers values 0 through ρ_i(1−ρ_i)c and the second covers ρ_i(1−ρ_i)c through (1−ρ_i)c. These intervals meet only at one endpoint and tile the displayed range.

For a gated queue, except a convention-dependent arrival exactly at the gate, every arrival during phase 0<u<c is served during the next visit. All earlier arrivals since the current gate are ahead in FCFS order. The scaled waiting is thus c−u+ρ_i u=c−(1−ρ_i)u. This covers the range [ρ_i c,c] with constant negative slope.

To justify uniform phase at a *tagged arrival* for non-Poisson input, fix bounded continuous f. Under the queue-i cycle Palm law, let A_S denote the count of arrivals of class i in its cycle, allocated consistently by half-open interval. The uniform count law and C_S/S→c imply A_S/S→λ_i c in probability; the exact count reward expectation of Section 2 yields convergence also in L1. On bounded scaled windows the empirical arrival measure (1/S)Σ δ_{arrival phase} converges weakly in probability to λ_i Lebesgue measure by the uniform count law. The arrival count in small neighborhoods of phase boundaries is consequently negligible relative to S as the neighborhood widths tend to zero. The actual FCFS waiting formulas and uniform approximation on the complementary phase intervals give

(1/S) Σ_{arrivals in cycle} f(T_i/S)
 → λ_i∫_0^c f(g_i(u))du  in probability,

where g_i is the corresponding deterministic piecewise affine function above. To see the bounded-continuous test convergence explicitly, restrict the cycle and possible next cycle to a fixed large scaled window, apply the uniform work/count profile approximations there, and then use tightness to remove that restriction. On the good event all scaled arguments lie in a bounded range and f is uniformly continuous. The omitted boundary arrivals contribute at most ||f||∞ times their count. Uniform integrability follows from the bound by ||f||∞ A_S/S and the L1 convergence of this count.

The stationary arrival-Palm reward formula identifies
λ_i E^{arr_i}_S f(T_i/S)=r_S E_S^{cycle_i} Σ_{arrivals in cycle} f(T_i/S).
Substituting r_S S=1/c and the preceding convergence proves E^{arr_i}_S f(T_i/S)→(1/c)∫_0^c f(g_i(u))du. Thus a uniform phase is rigorously obtained for tagged renewal arrivals despite dependent cycle boundaries. The affine branches computed above yield the exact two uniform distributions in Section 1.

## 8. What is proved and not proved

The argument resolves the source's deterministic large-switch conjecture for general stationary finite-mean renewal input, at every fixed stable load, in arbitrary cyclic mixtures of the two principal branching-type disciplines, including all exhaustive systems in its numerical illustrations. It also establishes stationary fluid interchange, not solely waiting-time marginal convergence, and recovers the exact Poisson-case formula (source Winands prior) without requiring a Poisson renewal law, second moments or queue-length moments.

The proof does not cover arbitrary non-FCFS internal orders for waiting times, arbitrary branching laws without a specified renewal-compatible service mechanism, 1-limited service (which can become unstable at fixed loads as setup times grow), dynamic visit orders, or heavy-traffic limits as ρ→1. The general stationary existence issue is assumed as in the source. No claim of variance convergence or exact asymptotic second moments is made. No physical manufacturing deployment or external research priority is asserted.
