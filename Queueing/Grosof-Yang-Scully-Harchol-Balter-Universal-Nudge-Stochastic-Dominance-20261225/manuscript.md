# Universal strict stochastic improvement over FCFS by short-gap adjacent swaps in every nondegenerate stable M/G/1 queue

Independently internally reviewed mathematical manuscript, 25 December 2026. The exact v2 draft (22,661 bytes, SHA256 ac376ce5a2560b5c6b02a0a8867202df17f70f8a8f003a6169a310475ea54064) passed two independent internal mathematical audits. This revision changes review status and adds a finite checker reference only; mathematical proof is unchanged. The existence of stochastic improvement beyond FCFS for light-tailed job sizes was established by Grosof–Yang–Scully–Harchol-Balter's Nudge theorem and subsequent work. We address the broader exact distribution question: among all stable known-size M/G/1 models, when does there exist a nonpreemptive work-conserving policy whose stationary response-time distribution strictly improves upon FCFS at every nontrivial threshold? The answer is precisely when the service size law is nondegenerate. No exponential moment, density, regular variation, or zero lower endpoint is required. Our policy is a short-interarrival-gap variant with disjoint adjacent arrival pairs, and its proof uses a distribution-free workload level-crossing inequality. We credit He (December 2026) for the earlier strict class-I, zero-lower-endpoint theorem and adjacent short-gap methods. This extends the earlier existence theorems, rather than claiming the original Nudge theorem was open or that its unmodified policy always has this property. Independent internal mathematics review has passed; the direct priority screening below remains provisional, and no external or formal review is claimed.

## 1. Main theorem and conventions

Let arrivals constitute a homogeneous Poisson process of rate λ>0 into a unit-rate single-server queue. Their service requirements S are iid, independent of arrival times, nonnegative, finite almost surely, and satisfy λ E S < 1. The service requirement of a job is available on arrival; the server is nonpreemptive and work-conserving. The stationary response time T includes all waiting and service until completion. For zero-size jobs, service occupies zero time but they obey the selected queue order (the policy can serve any finite sequence of such jobs instantaneously when the server is available). Let a=ess inf S.

**Theorem.** If S is not almost surely constant, there exists a stationary nonanticipating nonpreemptive work-conserving scheduling policy Π such that, for every t>a,

    P(T_Π > t) < P(T_FCFS > t).

For every t≤a the weak stochastic inequality holds; in fact both laws agree there. For each job, the policy makes at most one adjacent arrival-order swap, and if it does swap, the younger job is no larger than the older. It never changes the total workload process. If S is constant, no stationary nonpreemptive work-conserving policy can strictly stochastically improve its response-time law over FCFS (even strict improvement at just one threshold under weak dominance elsewhere is impossible).

One fixed pair of size cutoffs and one short-gap cap suffice, with the additional condition that the interarrival gap does not exceed half the actual younger service requirement. No randomization is needed except the stationary alternating phase, and the zero-size case has an even simpler rule. All statements refer to the unconditional stationary response law of a typical arrival, not uniform improvement conditional on the size of every job; a swapped older positive-size job is delayed. The theorem does not address the numerically optimal gain, or the optimal asymptotic constant among all policies.

## 2. A distribution-free stationary workload density inequality

Let W(t) be the stationary total unfinished work. It follows the same reflected compound Poisson path for every work-conserving policy: positive jumps at arrivals of S_i, deterministic decrease with slope −1 whenever positive, and reflection at zero. Existence and regenerative recurrence follow from λ E S<1. In particular, busy periods started from any finite backlog end almost surely; this follows also from the strong law for the net-input compound Poisson process of strictly negative drift. There is a stationary idle mass 1−λ E S at zero. We use no other formula for the workload law.

For x>0, let N_x(0,T] count downward crossings of level x within the indicated interval by W(t). Count a crossing when the path is decreasing through level x, with the harmless convention at segment endpoints chosen consistently. For each fixed x, simultaneous arrival/downward-hit has probability zero by independence and the continuous exponential arrival times. There are finitely many crossings on bounded intervals: at most the number of input arrivals plus one. Define η(x) to be the stationary expected downward crossing count per unit time. This is finite, nonnegative and measurable in x; the stationary expected counting measure of crossing times is translation-invariant and locally finite, hence E N_x(0,T]=Tη(x).

The workload law on (0,∞) has the density η. Indeed for every interval J contained in (0,∞),

    ∫_0^T 1{ W(t)∈J } dt = ∫_J N_x(0,T] dx

up to irrelevant endpoint conventions. Each decreasing segment has unit speed, spends exactly the Lebesgue length of its intersection with J, and contributes one crossing at each interior traversed level. Zero is excluded, jumps consume no time, and the initial and terminal segments are included in the equality. Tonelli and stationarity yield T P(W(0)∈J)=T∫_J η(x)dx. This elementary occupation identity is the usual level-crossing formula.

We prove the following uniform one-sided comparison. For any l>0 with P(S≥l)>0 and any 0<τ<l, put

    p = (1−exp(−λτ)) P(S≥l)>0.

Then for all x>0 and 0<h<l−τ,

    η(x+h) ≥ p η(x).                                      (1)

At every downward crossing of x, consider the first subsequent input arrival. By the strong Markov property of the marked Poisson input, its delay D is independent Exp(λ), and its size is independent with the original law. With conditional probability p we have D≤τ and S≥l. On this event the backlog just before the arrival is max(x−D,0), since there have been no intervening jumps. Just after it, the backlog is at least x−τ+l>x+h. By negative drift and recurrence, there is a later downward crossing of x+h, and the first such crossing after that arrival is necessarily before the next downward crossing of x. There has been no previous crossing of x since the original downward crossing: the path simply drifted to the next arrival. Thus each successful x-crossing is assigned a distinct subsequent (x+h)-crossing, within its own interval before the next x-crossing. Calling an x-crossing successful according to this future arrival event is legitimate for expected counting: ordered x-crossings are stopping times, and the event that a crossing lies in (0,T] is known at that time, so the conditional expectation of its success indicator is p. Summing by Tonelli gives expected number of successful crossings in (0,T] equal to pTη(x). For at most one of these, the assigned target crossing can lie beyond T, because the assignment occurs before the next x-crossing. Hence pathwise

    N_(x+h)(0,T] ≥ (# successful x-crossings in (0,T])−1.

Taking expectations and T→∞ proves (1). There is no need to bound the time until the target crossing or to assume a finite second moment.

If P(S>0)>0, then η(x)>0 for every x>0. For example choose a finite band [l,b] with l>0 and positive probability. With positive stationary probability the initial workload is bounded by some K. A finite cluster of sufficiently many arrivals in a fixed short interval, each size in [l,b], raises workload above x regardless of the initial value. With positive probability no further arrival occurs throughout a sufficiently long deterministic interval after the cluster, taking the workload to zero: the bound K plus the sum of at most finitely many b-sized services gives a deterministic sufficient length. This event forces a downward crossing of x, so its stationary expected count in that deterministic interval is positive. This also proves that the density has positive integral on every nonempty interval in (0,∞).

## 3. Nonanticipating disjoint-pair policy

Mark the bi-infinite arrival sequence with alternating independent-of-input phase bits 0,1, choosing its initial phase uniformly. The pairs are consecutive arrivals with bits 0 and then 1. This matching is stationary under shifts, since relabeling arrival indices by an integer either preserves or flips the uniform phase. It is implementable online by one alternating bit initialized in the stationary phase. Also attach independent pair-choice marks if needed; their distribution is the same for each pair. The size bands and permissible interarrival gaps are fixed beforehand and are not functions of future workload. In a pair, call its older job L and younger job s (also denoting their service requirements), and denote their arrival times by A and A+d, with d>0. At the younger arrival all three quantities and whether the older job has begun service are known.

For the preliminary comparison fix compact bands

    0<s1≤s2<l1≤l2<∞,

with P(S∈[s1,s2])>0 and P(S∈[l1,l2])>0. We swap the pair exactly when:
1. older size L∈[l1,l2] and younger size s∈[s1,s2];
2. their arrival gap d≤δ, where δ>0 will be chosen;
3. the older job has not started service by the second arrival.

Otherwise use the FCFS order. Never reorder between different pairs. Serve any available first job immediately, so no job is left waiting for its potential partner to arrive. Actual swaps therefore only occur when both jobs are waiting. Two paired jobs need not be served consecutively if they never overlap in the queue, but whenever swapping is triggered both are available before the first service of the pair and are served in the opposite order without inserting any external job.

To see the exact coupled effects, let W denote the total unfinished work just before the older arrival A. All earlier pairs have arrived and their remaining work is served before the current pair. Swaps elsewhere leave the total service of earlier jobs unchanged. Thus the older job's first possible service start is A+W, and the trigger in condition 3 is precisely W>d (a tie at W=d has probability zero). If swap occurs, both jobs are available at A+W and their combined pair completion time is A+W+L+s under either policy. No subsequent pair is affected. This holds simultaneously for all pairs on a common input path: in each busy period, proceed through consecutive eligible pairs and note that swapping only changes the intermediate completion within the pair, not the aggregate work passed to later pairs. If a pair spans an empty boundary it is not swapped. Since busy periods end almost surely and a stationary past empty epoch exists almost surely under subcritical load, this constructs a stationary nonanticipating queue and couples its responses with FCFS. Work conservation also gives the identical stationary total workload process directly.

For a typical older arrival under the stationary phase marking, the prearrival workload W has the stationary workload distribution, by PASTA and independent phase. Its independent marks (L,s) are iid service requirements and its subsequent gap d is independent Exp(λ), independent of W,L,s. In particular this independence concerns arrival-time workload, not workload conditional on the actual swap; the restriction W>d will be explicitly included below. A typical arrival has phase 0 or 1 with probability half. Equivalently under the stationary Palm arrival law, pair totals divided by two give the mean of any bounded response function of a typical arrival. The younger member's response can be evaluated under the same pair-first Palm law by shift of arrival index. This is the ordinary shift invariance of the stationary marked arrival sequence.

## 4. Exact tail comparison for one fixed pair class

If the pair swaps, its two FCFS response times, measured from their respective arrivals, are

    older: W+L,
    younger: W+L+s−d.

The two swapped response times are

    older: W+L+s,
    younger: W+s−d.

Take δ<s1, so s>d. More generally the identical proof below works for any 0<s≤s2 provided the swap includes the condition d≤s/2 and δ is chosen solely by the requirement δ<pg/2 below; the lower band endpoint is used only to guarantee s>d. Since L>s, the exact difference of the sums of the two strict tail indicators at arbitrary threshold t is

    (sum FCFS tails) − (sum swapped tails)
      = 1{ W+s−d ≤ t < W+L }
        − 1{ W+L+s−d ≤ t < W+L+s }.                     (2)

Indeed the younger's gain is over [W+s−d,W+L+s−d), the older's loss over [W+L,W+L+s), and the overlapping middle interval cancels because s>d. All endpoints in (2) match the strict event response>t. If no swap it is zero.

Condition on any L,s,d in the trigger size bands and allowed interarrival gap, but not on W>d. Formula (2) on W>d implies that the expected gain and loss are respectively workload probabilities in

    I_G = (t−L, t−s+d] ∩ (d,∞),
    I_B = (t−L−s, t−L−s+d] ∩ (d,∞).

They can be integrated against η because W>0. Set

    g=(l1−s2)/2>0,   τ=g/2, 
    p=(1−exp(−λτ)) P(S≥l1)>0.

Choose

    0<δ<min(s1, p g/2).

If I_B is empty, there is no loss. Otherwise every considered w∈I_B satisfies w>d and w≤t−L−s+d; hence t−L≥w+s−d>d. The whole interval J=(t−L,t−L+g] is contained in I_G, because g<L−s+d. Moreover for each w∈I_B and y∈J,

    0 < s−d ≤ y−w ≤ s+g ≤ s2+g = l1−g < l1−τ.

The strict positivity uses δ<s1; boundary equality conventions do not affect integrals. Applying (1) gives η(y)≥pη(w) for every such w,y. Therefore

    ∫_J η(y)dy ≥ p g η(w),   for every w∈I_B,
    P(W∈I_B) ≤ [δ/(p g)] ∫_J η(y)dy
              ≤ (1/2) P(W∈I_G).                          (3)

The first inequality is integration over the length-g common gain subinterval; the second uses length(I_B)≤d≤δ. Thus the expected pair-tail difference is always nonnegative and at least half the gain whenever the loss interval is nonempty. If the loss interval is empty, it equals the gain. Importantly this uses a single fixed δ for all t and all L,s within the bands, no Cramér approximation.

For every t>s (in particular every t>s2), the gain interval I_G is nonempty of positive length: its upper endpoint t−s+d exceeds d, and its original length L−s+d>0. The workload has positive mass there by §2. Thus for every t>s2 the conditional expected pair improvement is strictly positive, uniformly in the sense of pointwise positivity throughout the size/gap trigger event. That event has positive probability by the band assumptions and Poisson gap law. Other pairs contribute zero. Taking all expectations and dividing by two proves unconditional strict improvement for t>s2 and weak improvement for every t. Notice no assertion of uniform positive lower bound for the gain as t→∞ is needed.

## 5. Obtaining every threshold above the essential infimum

Suppose first P(S=0)=0. Since S is nondegenerate, there is a compact large band [l1,l2] with l1>a and positive mass. Choose a single small cutoff s* with a<s*<l1. Use the pair rule of §3 with small-size criterion 0<s≤s*, and with arrival gap criterion

    0<d≤min(s/2,δ),

where g=(l1−s*)/2, τ=g/2, p=(1−exp(−λτ))P(S≥l1), and any 0<δ<pg/2. The exact comparison in §4 still applies verbatim conditional on the chosen sizes and gap: it only requires s>d, s≤s*, and d≤δ. It does not require a uniform positive lower endpoint for s when the rule itself enforces d≤s/2. Thus every eligible pair contributes nonnegative expected tail improvement at every threshold. For each t>a, the event 0<s<min(t,s*) has positive probability by the support-minimum assumption and absence of an atom at zero (the upper bound can be replaced by any number strictly between a and min(t,s*) if desired). Conditional on any such s, the independent exponential gap has positive probability of lying in (0,min(s/2,δ)]. The older service band has positive mass independently. On this event the gain interval has positive length as t>s; the workload density has positive mass on it, so the conditional pair improvement is strictly positive. Integration gives strict improvement for every fixed t>a using the very same single fixed-cutoff policy. This even handles arbitrarily small positive service sizes without a mixture of classes. No aspect of choosing the deadline t is part of the online policy.

If P(S=0)>0 and P(S>0)>0, choose a compact positive large band as before, and swap whenever the older belongs to it, the younger has exactly zero size, and W>d. A finite positive gap limit could be imposed for implementation but is unnecessary. The old job completion time is unchanged; the zero-size younger completes at A+W instead of A+W+L, hence its response is reduced by L. For every t>0 its gain event W−d≤t<W+L−d with W>d contains a positive-length interval of W>0 for each permitted L,d, namely

    W∈(max(d,t+d−L), t+d].

The workload density is positive there. Thus this one rule yields strict all t>0 with no losses, as required for a=0.

For t<a, both tails equal one since T≥S≥a. At t=a if P(S=a)=0, both still equal one. If P(S=a)>0, the swapped jobs in either role always have response strictly exceeding their own service size: W>d and older start waits W or W+s; younger waits positive W−d with or without the old job. Hence no swapped response equals the common minimum a, so equality of both tail probabilities at t=a follows pathwise. All remaining jobs have unchanged response. This includes a=0. Thus the result matches the strict-above-minimum stochastic improvement definition used in subsequent Nudge literature.

## 6. Deterministic service converse

If S is identically c>0, each busy period has the same service completion times under every work-conserving nonpreemptive rule, regardless of ordering: start immediately after the idle gap, process at unit speed for duration c, repeat whenever there is an available unfinished job, and otherwise idle. The number-in-system process is therefore pathwise identical under these rules. In the stationary queue the FCFS mean number is finite (the standard M/D/1 mean waiting formula, since E S²=c²). Little's law gives the same finite mean response for any stationary work-conserving nonpreemptive rule, which necessarily completes each finite busy period. Weak stochastic dominance with strict inequality at any threshold would force strict mean inequality, because the nonnegative difference of two right-continuous tail functions that is positive at a point is positive over some right neighborhood. This contradicts equal means. If c=0, FCFS response is identically zero and improvement is impossible. This proves the converse under the stated rule class.

## 7. Source, relations to earlier work, and limitations

- I. Grosof, K. Yang, Z. Scully and M. Harchol-Balter, *Nudge: Stochastically Improving upon FCFS*, Proc. ACM Meas. Anal. Comput. Syst. 5(2), Article 21 (2021), DOI10.1145/3460088, arXiv:2106.01492, full paper https://isaacg1.github.io/assets/nudge.pdf. Section 4 Theorem 4.2 explicitly assumes continuous class-I service with minimum size zero. It proves existence of parameters for the original Nudge policy and settles the earlier FCFS asymptotic strong-optimality conjecture in its scope. We credit its constrained adjacent-swap analysis and do not claim that theorem as new; our rule differs by disjoint designated pairs and explicit short arrival-time-gap condition.
- Z. He, *Strict stochastic improvements and the limits of single-swap Nudge*, WRS-P011546-v1, 20 December 2026, https://worldresearchstate.com/research/papers/WRS-P011546/v/1/. Prior strict existence for continuous class-I, zero lower endpoint and exact-size individual improvement/impossibility limitations under the same scope. Its use of workload exponential-density bounds and short-gap adjacent-pair methods is expressly credited. The present comparison (1) replaces the exponential-density approach by a one-sided shift inequality for every stable finite-mean M/G/1 workload, including atoms, positive minimum and heavy tails. Our result concerns aggregate response law, not exact-size individual dominance.
- B. Van Houdt, *On the stochastic and asymptotic improvement of First-Come First-Served and Nudge scheduling*, arXiv:2206.10428, Proc. ACM Meas. Anal. Comput. Syst. 6(3) (2022), and *Tail Optimality and Performance Analysis of the Nudge-M Scheduling Algorithm*, arXiv:2403.06588 (later Nudge*(M) version). These study broader local swap schemes, type information, tail constants and phase-type numerical formulas. They give the strict stochastic improvement definition above the support infimum, which we satisfy.
- The 2024 strongly tail-optimal γ-Boost and subsequent γ-CounterBoost research (DOI10.1145/3673660.3655084 and the latter 2026 journal article) explicitly account for arrival gaps or context and seek optimal light-tailed asymptotic prefactors. We do not claim novelty for using arrival times, pairwise swapping, or asymptotic-optimality theory. Our full-distribution strict existence argument does not seek optimality of the prefactor.
- Stationary workload level crossing/occupation, negative-drift regenerative construction and PASTA are standard queueing/probability facts. The explicit injection establishing (1) and its use in the general service-law swap inequality are the mechanism of this note.

Primary Nudge source and relevant subsequent articles were directly checked. Conventional targeted prior queries for arbitrary finite-mean service laws, heavy tails, positive lower endpoint, short gap pair swaps, and stochastic dominance returned the Nudge literature, asymptotic results and adjacent queueing work but no matching all-law theorem. Internal GitHub search for exact source arXiv:2106.01492 returned no match. Direct WRS exact source identified the important He prior above; the supplementary direct WRS query 'Nudge heavy tailed service stochastic improvement' returned zero. WRS-P009758 concerns exact fixed-deadline optimization under positive exponential moments, not simultaneous improvement at every deadline; its deterministic impossibility of a universal optimizer is credited. WRS-P009793 concerns M/G/2 non-dominance obstructions, not this single-server theorem. Exact P011546 scope remains continuous class I with minimum zero. These direct searches are provisional. Priority remains provisional. No external review, no Lean formalization, no actual empirical speed-up claim, no stochastic improvement conditional on every service size, and no multiserver or non-Poisson input extension are asserted.

A finite exact regression (`checker.js`, run with `node checker.js`) passed 2,407,965 strict tail-indicator identities and 2,154,245 integer-grid gain-subinterval/shift inequalities. This checks only the finite interval algebra; the workload and stationary probabilistic arguments are reviewed prose, not Lean-formalized.

**End of independently internally reviewed manuscript.**
