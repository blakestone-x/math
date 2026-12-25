# Strict stochastic improvement over FCFS for stationary non-Poisson arrivals with bounded conditional intensities

Internally reviewed companion manuscript, 25 December 2026. The exact v1 source (17,217 bytes, SHA256 ba13656e998ed334a8386399234919e99eeb0187ed1a583ed7ee2f6f14c97afe) passed two independent internal mathematical audits. The present version changes review status only. This extends the separately frozen universal finite-mean M/G/1 theorem, exact source v2 22,661 bytes SHA256 ac376ce5a2560b5c6b02a0a8867202df17f70f8a8f003a6169a310475ea54064 [1]. We retain the disjoint short-gap adjacent swap policy, but remove the Poisson arrival assumption, replacing it by a uniformly positive and finite predictable conditional arrival intensity. This includes stationary renewal streams with two-sided bounded hazard and stationary Markov-modulated Poisson streams with strictly positive bounded rates. The earlier M/G/1 paper is unchanged. No assertion of novelty for the original light-tailed Nudge theorem; no external review or formal verification.

## 1. Exact statement

Let N be a stationary ergodic simple point process on the real line of finite intensity Λ>0. In its natural past filtration (or another stationary nonanticipating filtration for exogenous arrivals), suppose N has an absolutely continuous predictable compensator ∫λ_t dt with deterministic bounds

    0<m≤λ_t≤M<∞

almost everywhere almost surely. Independently attach iid known nonnegative service requirements S with finite mean, not almost surely constant. The marks are independent of the entire arrival process and of any exogenous filtration variables used in the intensity, so enlargement by revealed service marks preserves the intensity bounds. Assume Λ E S <1. The single server works at unit speed, nonpreemptively and without unnecessary idle time; zero services are allowed with the same convention as [1].

There exists a stationary nonanticipating pair-swap policy Π with the same fixed-cutoff structure as [1], such that the stationary Palm response-time distribution of a typical arrival satisfies

    P^0(T_Π>t) < P^0(T_FCFS>t),  every t>ess inf S,
    P^0(T_Π>t) = P^0(T_FCFS>t),  every t≤ess inf S.

All inequalities hold for one fixed policy, independent of which deadline is subsequently requested. The service law need not have a density or any finite exponential moment. No independence between interarrival gaps is assumed. The policy swaps each job at most once, always in adjacent designated arrival pairs, and only while both jobs are waiting. This is a sufficient condition in the broader arrival setting, not a characterization of all stationary arrival processes. If services are deterministic and the stationary FCFS mean response is finite, the same pathwise completion/Little's law argument as [1] rules out strict stochastic dominance by any stationary nonpreemptive work-conserving policy. We do not assert that converse at infinite mean under general stationary dependent arrivals.

## 2. Compensator gap bounds at arbitrary stopping times

For any almost surely finite stopping time τ in the arrival-and-revealed-marks filtration, let D be the delay from τ to the first subsequent arrival strictly after τ. For u≥0 the conditional distribution of D given the history F_τ has a density h_τ with

    m e^(−Mu) ≤ h_τ(u) ≤ M e^(−mu)                         (1)
    
for almost every u>0 (using a conditional density version). In particular

    e^(−Mu) ≤ P(D>u | F_τ) ≤ e^(−mu).                      (2)

Here τ can itself be an arrival time or a downward crossing of a workload level. To justify rather than impose renewal independence, fix τ and stop the counting-process compensator at its next arrival. For u≥0,

    1{D≤u} − ∫_0^u 1{D≥v} λ_(τ+v) dv

has conditional mean zero given F_τ, by optional sampling and bounded intensity on finite intervals. The integrand is predictable up to harmless endpoint conventions; the identity follows from the stopped compensated counting martingale shifted by τ. Conditional expectation and Fubini show that the conditional distribution function has derivative
h_τ(u)=E[1{D≥u} λ_(τ+u)|F_τ] for almost every u. In particular it is absolutely continuous. Its survival s_τ satisfies m s_τ≤−s'_τ≤M s_τ with s_τ(0)=1, giving (2) by integration, then (1). For an unbounded finite τ apply localization of the shifted stopping times; compensator increments over duration u are bounded by M u, and the stopped count at most one, so the conditional identity follows without an integrability assumption on τ. Uniform bounds can be made simultaneous over rational u and then for the regular conditional gap density via absolute continuity. The same reasoning on {τ<∞} applies to crossing times that may be infinite. Revealed service marks do not affect λ because arrivals are exogenous and independently marked. The size of the next job is independent of the prior history and the next arrival delay.

## 3. Stationary workload and its downward crossing comparison

The standard reflected-input stationary workload W exists and is finite: by the stationary ergodic theorem for N and the strong law for the independent marks, the input work per time tends in both directions to Λ E S<1. The past supremum of input minus service time is therefore finite and gives the stationary reflected process. Given any finite present workload, future negative average drift ensures an eventual visit to zero almost surely on this full-measure input event. The stationary process also has past empty epochs arbitrarily far in the past; for example the finite past supremum is attained over a finite interval, so the beginning of a nonempty period lies at finite time, and stationarity/negative drift give arbitrarily many such periods. This does not require independent busy cycles.

As in [1, §2], define the time-stationary downward crossing intensity η(x) for each x>0. The workload decreases at unit speed between upward jumps and is reflected at zero. Counting crossings and integrating over levels gives

    P(W(0)∈dw) = η(w) dw on w>0.                           (3)

This density statement is purely pathwise occupation plus stationarity, not PASTA. The crossing process is locally finite, bounded by arrivals plus one on bounded intervals. Simultaneous arrival and a given predictable downward hit has probability zero because the compensator is absolutely continuous; alternatively enumerate decreasing segments and use half-open endpoints in the occupation identity, which suffices for the a.e. density assertion.

Use the same injection as [1] but with (2). Fix l>0 with P(S≥l)>0 and 0<τ_0<l (a deterministic duration). At each downward crossing x, with conditional probability at least

    p=(1−e^(−m τ_0)) P(S≥l)>0,

the next arrival comes within τ_0 and its size is at least l. The workload then exceeds x+h for any 0<h<l−τ_0. The assigned next downward crossing x+h occurs before the next downward crossing x, because the path only drifts down between jumps and eventually empties. Assignments from distinct successful downcrosses are distinct; at most one lies beyond a finite observation horizon. Taking expectations using the conditional success lower bound at the ordered crossing stopping times and stationarity yields

    η(x+h) ≥ p η(x),  x>0, 0<h<l−τ_0.                     (4)

For any x>0, η(x)>0: choose a positive size band [l,b] of positive probability, restrict initial finite workload to a bound K with positive probability, and require a finite fixed number of rapid consecutive size-band arrivals sufficient to raise workload beyond x. The lower intensity bound gives positive conditional probability for each finite short gap and independent size event, uniformly over the preceding history. Following the cluster, require no arrival for a sufficiently long fixed interval to empty; (2)'s lower survival bound provides positive conditional probability. Upper service bound b and initial K make this interval deterministic. Thus the process crosses x downwards with positive probability in a bounded deterministic time interval, proving η(x)>0.

## 4. Palm workload-gap comparison without PASTA

At a typical arrival let W be its prearrival workload and D the time to the next arrival. Let ν be their joint Palm distribution. For any fixed δ_0>0, the restriction to positive workloads and 0<d≤δ_0 satisfies measure inequalities

    (m²/Λ) e^(−Mδ_0) η(w) dw dd
     ≤ ν(dw,dd)
     ≤ (M²/Λ) η(w) dw dd.                                (5)

Proof: use any nonnegative measurable test F(w,d) supported on w>0, 0<d≤δ_0. For each arrival time A in (0,T], conditional on its history through A, the existing W(A−) is known and the next gap distribution satisfies (1). Therefore the expected sum over arrivals of F(W(A−),D_A) is bounded below by

    m e^(−Mδ_0) E Σ_(A∈(0,T]) ∫ F(W(A−),d) dd

and above by the same sum multiplied by M. This step follows by conditional expectation at arrival stopping times, since the event A≤T is known at A; it does not require the future gap to be independent of the arrival-time workload. Campbell's formula converts the original expected sum into Λ T E^0 F(W,D). To evaluate the comparison sum, apply the ordinary predictable-compensator formula to G(W(A−)) with G(w)=∫F(w,d)dd. This yields E∫_0^T λ_t G(W(t−))dt, bounded by mT E G(W(0)) and MT E G(W(0)), respectively. Stationarity and (3) now prove (5). The formula holds for bounded test functions by compensation and extends to nonnegative tests by monotone convergence. In particular ν is absolutely continuous on the restricted rectangle. This is the exact substitute for the independent PASTA factors in the Poisson proof.

The two service marks at a typical arrival and its successor are iid with law S, independent jointly of (W,D), because W depends only on previous service marks and the arrival history and the entire arrival process is independent of the mark sequence. The uniform alternating phase is also independently sampled and independent of all these quantities. Arrival-index shift invariance of the stationary Palm law holds for this simple stationary point process; equivalently each phase has half the intensity and pair totals give the typical arrival expectation divided by two. No Poisson-specific pairing property is used.

## 5. Constructing the fixed-gap policy and comparing tails

Retain the precise pathwise adjacent-pair rule of [1, §3]. Workload W just before the older arrival controls the pair start, because all previous pairs retain their aggregate completion times. Both waiting is equivalent to W>d, and if swapped the pair occupies the same combined service interval under either policy. The stationary past-empty construction from §3 justifies this coupling on the full line even if successive busy periods are dependent.

First suppose S has no zero atom, and let a=ess inf S. Choose s* and positive large band [l1,l2] of positive probability with a<s*<l1. With g=(l1−s*)/2 and τ_0=g/2, use p from (4) with l=l1. Choose a deterministic δ_0>0, for example δ_0=1 in the chosen time units, and take

    0<δ< min(δ_0, (m²/M²) e^(−Mδ_0) p g /2).

Swap older size L∈[l1,l2] and younger 0<s≤s* only if W>d and 0<d≤min(s/2,δ). Formula [1, Eq.2] is pathwise unchanged: the pair-tail gain minus loss at threshold t is the indicator of W in I_G minus that of W in I_B, where

    I_G=(t−L,t−s+d]∩(d,∞),
    I_B=(t−L−s,t−L−s+d]∩(d,∞).

For each fixed L,s,d in these bands/gap conditions, if I_B is nonempty the interval J=(t−L,t−L+g] lies in I_G and y−w∈(0,l1−τ_0) for each y∈J,w∈I_B. Hence by (4),

    ∫_(I_B) η(w)dw ≤ d/(pg) ∫_(I_G) η(w)dw
                    ≤ δ/(pg) ∫_(I_G) η(w)dw.             (6)

The inequality also holds for empty I_B. Importantly (6) concerns the time-stationary density, not an unjustified conditional Palm density at fixed gap.

Now integrate in d over (0,min(s/2,δ)] for fixed L,s. By (5), the joint Palm probability of loss (the integral of the loss indicators) is at most

    (M²/Λ) [δ/(pg)] ∫∫_(I_G) η(w)dw dd,

whereas the gain is at least

    (m²/Λ) e^(−Mδ_0) ∫∫_(I_G) η(w)dw dd.

Our choice of δ makes the loss at most half the gain. The service marks are independent of (W,D), so integrate this nonnegative difference with respect to the iid size laws. Noneligible pairs have zero difference. The typical arrival expected tail difference is half the expected pair difference. For every t>a the event 0<s<min(t,s*) has positive mass; for each such s the d interval has positive length and I_G has positive length since t>s. By η>0 and the lower bound in (5), the integrated gain is strictly positive. This verifies strict dominance for every t>a under one fixed policy.

If P(S=0)>0 and P(S>0)>0, use the zero-size younger rule of [1, §5], allowing only a fixed positive finite gap cap δ. A swap does not change the older completion and reduces the younger response by L. For each t>0 the gain interval W∈(max(d,t+d−L),t+d] has positive length in (0,∞); choose d∈(0,δ], then (5) and η>0 give strictly positive expected gain and no losses. At t≤a equality follows from the same pathwise reasoning as [1] (any swapped job waits strictly positively before service, so no response at its support minimum is created or removed).

The resulting work-conserving nonpreemptive policy is nonanticipating, uses a fixed pair grouping and fixed size/gap cutoffs, and gives the simultaneous all-deadline statement. It has no requirement of an exponential workload law or renewal input.

## 6. Examples and scope

A stationary irreducible finite-state Markov-modulated Poisson input with all environment rates in [m,M] satisfies the intensity assumption in the filtration revealing the environment; the unobserved-environment predictable intensity is also bounded if using only the natural arrival filtration. Its mean stationary rate Λ is used in the load condition. A stationary renewal process with continuous interarrival law whose hazard is bounded between positive constants almost everywhere likewise satisfies the assumptions with compensator rate its current-age hazard. Neither example needs a finite second service moment. The statement also holds for many other dependent stationary arrivals with these deterministic intensity bounds. It does not cover arbitrary renewal laws bounded away from zero, deterministic arrival times, batch arrivals, or unbounded self-exciting intensities without further argument.

For deterministic services and stationary finite mean FCFS response, every nonpreemptive work-conserving stationary policy has the same completion times and number-in-system process on each busy period. Little's law and a strict tail difference imply a strict mean difference, impossible. Under an independent renewal gap law and deterministic service c, stability E D>c implies the random-walk increments c−D have negative mean and are bounded above, so some positive exponential moment is <1 (differentiate at zero using E D<∞). The supremum has an exponential bound by the corresponding exponential supermartingale at arrival epochs. Thus the finite mean requirement is automatic there. For arbitrary dependent arrivals in the full bounded-intensity class, such an exponential bound is not assumed; no claim of the deterministic converse when mean response is infinite.

## 7. Prior and dependencies

[1] *Universal strict stochastic improvement over FCFS by short-gap adjacent swaps in every nondegenerate stable M/G/1 queue*, exact separate v2 source identified above. The amount of work served, strict indicator identity, deterministic-service argument and short-gap policy mechanism originate there. This companion adds a compensator-based Palm workload/gap comparison and conditional crossing argument, not a second resolution of the original Nudge source question.

[2] I. Grosof, K. Yang, Z. Scully and M. Harchol-Balter, *Nudge: Stochastically Improving upon FCFS*, Proc. ACM Meas. Anal. Comput. Syst. 5(2), Article 21 (2021), DOI10.1145/3460088, arXiv:2106.01492; He WRS-P011546-v1 Dec20 2026 https://worldresearchstate.com/research/papers/WRS-P011546/v/1/ and Van Houdt later Nudge-K/M variants are explicitly credited in [1]. They concern Poisson inputs in the existence theorems considered, with the earlier strict theorem restricted to continuous class-I lower endpoint zero. We claim neither first light-tailed tail dominance nor first use of arrival gaps. Standard Palm/compensator identities and stationary reflection are established probability theory.

Conventional targeted searches on non-Poisson, renewal, GI/GI/1, Markov-modulated arrivals and Nudge stochastic dominance found the Poisson Nudge-family literature and unrelated arrival-process comparison work. Independent direct WRS queries 'Nudge non Poisson stochastic dominance bounded intensity' and 'Nudge renewal arrival process FCFS stochastic improvement' both returned zero. The exact WRS prior on strict M/G/1 Nudge and adjacent fixed-deadline/multiserver references are credited in [1]. Priority remains provisional. Independent Director (2,589 bytes) and skeptical Predual3 (6,822 bytes) mathematical audit records accompany this manuscript in its repository packet; both passed the unchanged v1 proof. No formal verification, external review or empirical performance claim; priority remains provisional.

**End of manuscript.**
