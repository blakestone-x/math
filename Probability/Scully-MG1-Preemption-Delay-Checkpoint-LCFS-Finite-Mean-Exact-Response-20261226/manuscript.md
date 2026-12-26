# Constant, and random, preemption delays: a nonclairvoyant checkpoint-LCFS policy with exact finite mean response

Independently internally audited research manuscript, 26 December 2026. Source: Ziv Scully, *Open Problem—M/G/1 Scheduling with Preemption Delays*, Stochastic Systems 9(3) (2019), 311–312, DOI [10.1287/stsy.2019.0047](https://doi.org/10.1287/stsy.2019.0047), author's [PDF](https://ziv.codes/scully_open_2019/scully_open_2019.pdf), p.312, Ensuring Finite Mean Response Time. There the author asks whether some policy ensures finite mean response for arbitrary size distributions when the original job load is below 1 and preemptions cost time. An adaptive LCFS variant is conjectured; our alternative policy answers the existential question for bounded deterministic preemption time (and iid finite-second-moment random preemption delays), does not prove that separate conjectured policy, and does not solve the stronger optimal-scheduling question.

## 1. Model, construction, theorem

Arrivals form a Poisson process of intensity λ>0, with iid positive job requirements X of finite mean m. Individual requirements are not known until completion; attained service and completion are observable. Service is at unit rate, interrupted work may resume without loss, and a forced interruption takes deterministic time v≥0. No charge attaches merely to completion and selection of another job (preemption means interruption of an unfinished job). This is the unfinished-job interruption interpretation of the source's load formula (its switching wording is broader or ambiguous in places); an unavoidable charge at every arrival or completion would change the admissible load condition. The load ρ=λm is strictly below one. Zero-service jobs, if present, may be removed instantly before applying the theorem to the positive-job thinning; λ=0 is trivial.

Choose a deterministic q>0 such that

    ρ(1+v/q)<1.

The policy checks the newest unfinished arrival at the beginning of every service visit. Serve that job uninterrupted until either it finishes or it receives q additional units of service. If it completes, move to the next newest unfinished job immediately. If it does not, perform its preemption operation when switching is needed; otherwise wait v time as deliberate padding. In either case, after these v time units, select the newest unfinished arrival (possibly the same previous job), rather than fixing the choice before the delay. Thus every incomplete quantum is followed by exactly v units of overhead, no matter whether interruption was needed. Padding is permissible time consumption and is useful only for exact analysability. A genuine switch can be effected at the beginning of that overhead and its eventual replacement selected at the end; if another arrival becomes newer during overhead, there is no currently served job to interrupt again. If no switch is needed, deliberate padding ensures a deterministic law. Arrivals never preempt a visit or its overhead in midstream.

Define the integer N=ceil(X/q)−1 and L=X−qN, so N≥0 and 0<L≤q, including L=q at exact multiples of q. Total inflated service time is

    S=(q+v)N+L=X+vN,

and the final (completing) quantum has length L. Since N<X/q and X integrable, E S≤(1+v/q)m and ρ*=λ E S<1. All formulas below also hold for any q for which the exact inflated load is below one, even if the sufficient inequality above fails.

**Theorem.** The policy admits a stationary regenerative version, and a stationary arriving job has finite mean sojourn time

    E T = [E S + (λ/2) E{N(q+v)^2 + L²} − ρ* E L]/(1−ρ*).       (1)

In particular, uniformly over all service laws of mean m,

    E T ≤ [E S+q+v]/(1−ρ*) < ∞.                                   (2)

No second moment of X is required. The policy needs the load margin and delay bound to select q, not individual job sizes nor their full distribution. Formula (1) depends on the distribution through truncated/rounded first-order quantities; it is a precise stationary mean for this padded policy, not a claim of optimality.

## 2. Inflated workload and regeneration

Preassign to each job its N incomplete visits of duration q+v and its final visit of duration L, without revealing these marks to the policy. In the enlarged mathematical information filtration these marks are known at arrival, independent of future arrivals. The actual policy learns whether it reached completion at the end of a service chunk, so no clairvoyance is used.

The total remaining inflated work decreases at unit rate whenever it is positive, including charged or padded overhead; it jumps by S at each arrival. At the end of any incomplete visit that job still has positive service remaining. Consequently there is no phantom positive workload after all real jobs have completed. This workload process is exactly the standard work-conserving M/G/1 workload with service marks S. Its empty epochs regenerate the whole queue. The busy period initiated by deterministic workload b has mean b/(1−ρ*), by the standard branching argument: service during b generates expected λb arrivals, whose total expected work is ρ*b, and generations of newly generated arrivals contribute geometric series ρ*^j b. The argument remains valid for a random integrable initial workload independent of future arrivals, by conditioning. The busy period initiated by a first arriving job has finite mean E S/(1−ρ*); an empty period has mean 1/λ. Hence the regenerative stationary distribution exists with finite cycles and every job eventually completes (each cycle ends empty). Initial-state stability is not merely a high-probability bound.

## 3. Residual visit and finiteness without a second service moment

A visit is either an incomplete quantum plus its overhead, duration q+v, or the final service quantum, duration L. A job arriving at an arbitrary time is initially obstructed by at most the remainder R of the single current visit, defined as zero when idle. In the deterministic-delay model 0≤R≤q+v. Once that visit ends, until the tagged job departs, the server executes only visits of the tag or later arrivals, since every earlier job has lower priority. A future arrival cannot cause a second interruption during overhead or within a visit.

Conditional on initial R and tag S (independent of future Poisson marked arrivals), dominate its sojourn by the time to clear workload initialized with R+S and all later marks S. Indeed prior to tag completion the server does not spend time on older jobs except the initial residual; it remains continuously busy on this subsystem, so its first empty epoch must be at or after the tag's departure. This standard sub-busy period has conditional mean (R+S)/(1−ρ*). Thus (2) holds and justifies all stopped-work expectations before we derive the sharper equality.

For the stationary mean of R, consider the nonoverlapping visits in a full empty-to-empty regeneration cycle. Time integral of residual visit length within each interval of length b equals b²/2. Sum over all customers of the cycle: their visit squared-length rewards equal N(q+v)^2+L². The expectation per completed customer is exactly E of this quantity, not size-biased: all arrivals in a complete cycle also finish, and marked-Poisson compensation up to the cycle endpoint gives expected total rewards λ E[cycle length] E[reward]. These rewards depend only on iid marks fixed at arrival and are integrable, since N≤X/q and L≤q. Divide by cycle length expectation via regenerative reward; by PASTA the arrival sees the same residual expectation. Therefore

    E R = (λ/2) E[N(q+v)^2+L²].                                   (3)

The same argument also proves E R<∞ independently of the deterministic bound.

## 4. Exact tagged identity

Place a tagged arrival at time 0 in stationary state; use Palm/PASTA for its initial state and independent mark. Write T for its completion time and τ for the start of its final completing visit. Its initial obstruction R is fully consumed (if idle R=0). During (R,T), only tag/later work is served. All later arrivals occurring before τ have finished by τ: otherwise the tag could not have been selected as newest unfinished at that visit boundary. Those arriving during the final visit of length L receive no service before T. Thus the exactly unserved inflated work of later arrivals at time T is

    V_T = Σ_{τ<a_j≤τ+L} S_j.

Endpoint equalities have probability zero by Poisson simplicity and independence at visit boundaries. Work conservation gives pathwise

    T = R + S + Σ_{0<a_j≤T} S_j − V_T.                             (4)

Time T is a stopping time in the filtration revealing each arrival's workload mark (and the preassigned current marks). We already proved E T<∞, so nonnegative marked-Poisson compensation gives E Σ_{0<a_j≤T}S_j=ρ* E T. At the final visit start τ, its completing length L is measurable in the enlarged filtration; conditional on pre-τ history and tag mark, future marked arrivals are independent Poisson, giving E[V_T|F_τ]=ρ* L. Consequently expectation of (4) yields E T=E R+E S+ρ* E T−ρ* E L, proving (1) via (3). All terms finite. This derivation does not invoke an unproved stationary queue-length moment or interchange infinite means.

As a check v=0 and q→0: E S=m; ER≤q and E L≤q, so mean converges to m/(1−ρ), classical free-preemption LCFS. If X is bounded by q, N=0 and S=L=X, (1) becomes E X + λ E X²/[2(1−ρ)], the usual nonpreemptive mean (regardless of completion order). These limits confirm both the residual and final-arrival subtraction.

## 5. Random preemption delays and the moment boundary

Suppose every interruption of an unfinished job instead requires an iid nonnegative delay D independent of job requirements, arrivals, and all earlier choices, with finite mean d and finite second moment. At each incomplete quantum generate an independent D and use the same padding convention when no genuine interruption is needed. Preassign an independent sequence D_i per arriving job, but do not reveal it to scheduling before the overhead. Then

    S=X+Σ_{i=1}^N D_i,      E S=m+d E N,
    ρ*=λ(m+d E N)<1

for sufficiently large q, e.g. ρ(1+d/q)<1. The expected total squares of visit lengths per job are

    E N · E[(q+D)^2] + E[L²],

finite because X has finite mean and D has finite second moment. Regeneration, marked compensation, and visit residual calculation apply with these preassigned marks; (3) now holds with this square reward and gives finite ER. Since R determined by the prearrival state/marks, it is independent of future arrivals. Thus the same sub-busy period bound proves ET≤(ER+ES)/(1−ρ*)<∞ before using exact tagged identity. Formula (1) holds with its residual term replaced by λ/2 [E N E(q+D)^2+E L²], and ρ* as above.

The second moment of D is a meaningful assumption for arbitrary size laws. If interruptions entail noninterruptible independent overhead D with E D²=∞, then any stationary policy having positive interruption intensity r>0 has infinite arriving residual-overhead mean. Indeed each overhead interval contributes D²/2 to the time integral of residual overhead. Using truncated D² rewards and the stationary event-intensity identity, this mean is at least r E[min(D²,M)]/2 for every M, and tends to infinity. By PASTA all arrivals during overhead must wait at least that residual. If the interruption intensity is zero in a stationary locally finite policy, there are a.s. no interruptions at all. For X of infinite second moment and arrival rate positive, any stable policy with finite mean response must complete jobs at rate λ; uninterrupted service intervals for these jobs have iid arrival-mark distribution in the intensity-weighted reward sense. The same residual-service reward argument gives infinite mean waiting (or response), contradiction. Therefore when overhead has infinite second moment and sizes are allowed infinite second moment, no stationary policy can guarantee finite mean response in this model. This is not a claim about overhead that itself can be interrupted/aborted, overlapping overhead hardware, or delays known to the scheduler before choosing whether to interrupt. If an unavoidable setup cost is paid per completed job, loads must include that additional charge; the all-ρ<1 premise would otherwise be false.

## 5.1 Work-conserving version without deliberate padding

If unnecessary padding is not allowed, omit the overhead at an incomplete checkpoint when no newer unfinished job is waiting and immediately continue service. Reserve the same virtual work S for each job, with each planned overhead preassigned as in the padded model. The virtual remaining-work process decreases at rate one during processing or actual overhead and jumps downward whenever a reserved charge is skipped. With the same input S marks, it is pathwise bounded by the ordinary inflated M/G/1 workload from an empty state, so its busy cycles have finite mean and regenerate at empty epochs. A tagged arrival is initially obstructed by at most the current planned visit's residual. Thereafter only tagged or later jobs receive service, and skipped charges are further downward jumps in their virtual workload. Thus the same sub-busy-period argument establishes finite mean response, with deterministic residual bounded by q+v. For random D with finite second moment, the stationary residual of the actual visit has integrated squared-length reward bounded by the sum of all planned visit squares per customer. Regenerative marked compensation and PASTA give the same finite upper bound for expected residual as in §5. This yields the existential guarantee without deliberate padding; the exact mean formula (1) is claimed only for the padded policy. The independent audit establishes this extension separately.

## 6. Prior and status

Source p.312 explicitly separates the finite-mean existential question from the stronger optimum and conjectured queue-length-dependent LCFS. The present simple checkpoint LCFS gives an alternative affirmative answer to existence for deterministic preemption time, plus exact mean and finite-second-moment iid extension. Classical M/G/1 busy-period identity, PASTA, renewal reward, Poisson compensation and free-preemption LCFS are prior. Fixed-quantum scheduling with overhead is also classical; e.g. Gupta et al., *Finding the optimal quantum size: Sensitivity analysis of the M/G/1 round-robin queue*, author [PDF](https://www.varungupta.info/papers/MG1_RR_MAMA.pdf), analyzes round robin with switching overhead and random quantum, not this last-arrival priority tag argument. Fixed-quantum round robin alone is not asserted new. Conventional exact searches on 26 December 2026 for Scully preemption delay solution, checkpoint/quantum LCFS and finite mean, source DOI and Evidence Press/TrueTuring indexed site queries found the source and historical round-robin/LCFS disciplines but not this exact theorem. Current GitHub math code search "Scully preemption" returned zero; internal note exact phrase search returned zero. Specialized fulltext priority screening remains provisional, no external claim or first-ever guarantee. No numerical experiments are needed for this pathwise identity. Author's conjectured n-dependent rule and optimal SRPT/Gittins-with-delay policy remain unresolved here.