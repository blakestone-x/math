# Simultaneously critically loaded k-limited polling: stationary SRBM and exact mean with positive switchover times

Two independent internal mathematical/source audits passed; priority provisional, no external acceptance.

## 1. Source and scope

M. A. A. Boon and E. M. M. Winands, *Open problems for critically loaded k-limited polling systems*, Queueing Systems 100 (2022) 281–283, DOI 10.1007/s11134-022-09770-x. Actual version of record https://pure.tue.nl/ws/files/207022797/Boon_Winands2022_Article_OpenProblemsForCriticallyLoade_1_.pdf, printed pp.281–283. Problem 2 on p.283 asks for queue-length distributions when both queues become critically loaded simultaneously. The paper explicitly distinguishes zero-switchover and positive-switchover numerical examples in this regime and suggests a two-dimensional boundary-value transform approach. It assumes finite interarrival, service and switchover variances, and the exact utilization formula u_i = rho + lambda_i E[S]/k_i. This paper addresses the **Poisson arrival, strictly positive mean total switchover** part of Problem 2, including source System 2, for all finite numbers of queues, arbitrary fixed positive integer quotas and finite second moments of service/switchover times. It does not claim the zero-switchover or general renewal arrival case, nor an elementary density formula for the resulting diffusion in the nonskew case.

Prior: Boon–Winands 2014 arXiv:1408.0149 and their 2016 *Critically loaded k-limited polling systems* DOI10.4108/eai.14-12-2015.2262578 concern one bottleneck; source explicitly credits these. Coffman et al and Jennings's averaging results concern different service policies and/or zero switchover; cf. *Polling: past, present, and perspective*, DOI10.1007/s11750-018-0484-5. Harrison–Reiman reflection, Dupuis–Williams stability, Harrison–Williams skew symmetry, and classical queueing invariance principles are prior. We identify the actual polling reflection and covariance, prove stationary interchange including no higher moments, and calculate a concrete exact source-example mean. Conventional targeted searches for simultaneous k-limited positive-switchover SRBM, exact DOI, current registry-indexed searches and live GitHub Boon-Winands query returned no duplicate. Specialist archives may be incompletely indexed: no definitive priority claim.

## 2. Theorem

Fix d>=2 queues visited cyclically by a single server, in the standard k_i-limited discipline: at queue i it serves up to k_i>=1 customers, stopping when the queue empties or quota is reached. Customers arriving during a visit can be served within remaining quota. Switchover after each visit occurs even if its queue is empty. All classes have independent Poisson arrival streams, independent iid service times B_i and independent iid switchover times S_i, all nonnegative with finite second moments. Assume b_i=E B_i>0 and s=Σ E S_i>0. Zero service-time probability allowed; finitely many service slots per cycle. Let

   k=(k_1,...,k_d)^T, b=(b_1,...,b_d)^T,
   c=s+b^T k, lambda*=k/c, rho*=b^T lambda*<1,
   R*=I-lambda* b^T,
   v_C=Σ Var(S_i)+Σ k_i Var(B_i),
   Σ*=diag(k)+v_C lambda* lambda*^T.

Consider arrival rates lambda^e=(k-e a)/c for e↓0, where vector a∈R^d fixed and R*^{-1}a>0 coordinatewise; for sufficiently small e all rates positive. In particular a=k is exact common-utilization approach u_i=1-e of the source. Then all such sufficiently near-critical polling systems possess a unique recurrent stationary queue-length law. Let Q^e_m be counts at cycle start (poll of first queue), with the embedded chain initialized at stationarity. Let N^e(t) be actual queue-length counts including any in service, and N^e(∞) a stationary arbitrary-calendar-time sample. Then

   e Q^e_floor(t/e²) ⇒ Z(t) (D[0,T], J1 for every finite T),
   e N^e(∞) ⇒ Z(0),

where Z is the stationary semimartingale reflected Brownian motion (SRBM) in the nonnegative orthant with drift -a, covariance Σ*, reflection columns R*e_i, and continuous regulator at coordinate-zero faces. Its invariant law exists and is unique. Equivalently it is the weak limit as t→∞ of the explicit contractive Skorokhod map below applied to a Brownian motion of covariance Σ* and drift -a starting at zero. It is generally a genuinely multidimensional reflected law, not product exponential.

Moreover put D*=diag(b_i/lambda_i*), P*=D* R*^{-1}. This is positive definite symmetric. The following exact weighted mean limit holds at cycle starts:

   lim_{e↓0} e E[(P*a)^T Q^e_0] = (1/2) tr(P*Σ*) = E[(P*a)^T Z(0)].

In fact scaled cycle-start first moments are uniformly integrable coordinatewise, so all linear means converge; consequently first moments also converge for the calendar-time stationary sample.

For the source System 2, k=(1,1), B_i=S_i=1 deterministically, lambda*= (1/4,1/4), a=k. Then c=4, R*=I-J/4, Σ*=I, P*=4I+2J with J all-ones 2x2. Thus E[Z_1+Z_2]=3/4, each mean 3/8. The invariant law is not independent exponentials: normalized R has off-diagonal entries -1/3 in both positions, violating the classical skew-symmetry characterization for identity covariance. This gives an explicit quantitative distinction for exactly the source's positive-switchover example, whose zero-switchover example has classical total-workload mean 1/2 on the common utilization scale; the present proof does not assert the latter's joint law. The calendar-time stationary process also has the same diffusion limit using time scale c/e² (see §7).

## 3. Exact embedded stochastic recursion and stability

For each cycle prepare independently one vector of potential service durations B_{m,i,j}, j=1,...,k_i, and switchover durations S_{m,i}, irrespective of actual number served. Preparation means independent arrays which may be revealed as needed, and independent calendar Poisson processes of rates lambda^e. Full potential cycle duration C_m has mean c and variance v_C and iid across m. Let U_{m,i} be unused service slots and M_m actual cycle duration. Then pathwise

   M_m=C_m-Σ_i Σ_{j unused} B_{m,i,j},
   0<=U_{m,i}<=k_i,
   U_{m,i}>0 implies Q_{m,i}<k_i.                         (1)

Indeed if at least k_i were present at cycle start they remain until served in that queue's unique visit; arrivals can only add, so all slots used. Once a visit ends due to emptiness, the unused suffix is determined before its individual potential durations are revealed. Unused potential marks thus have independent prescribed distributions conditional on their predictable skip decisions; this is true even when arrivals during service change the number served.

The cumulative actual cycle time is T_m=Σ_{l<m} M_l, T_0=0. With independent Poisson processes A_i,

   Q_{m+1}-Q_m=A(T_{m+1})-A(T_m)-k+U_m .                 (2)

Set lambda=lambda^e and R=I-lambda b^T. Conditioning at cycle start (all future arrays and future chronological Poisson processes fresh), Wald's identity for skipped potential durations gives E[M_m|Q_m]=c-b^T E[U_m|Q_m]. Optional stopping of Poisson centered martingales gives E[A(T_{m+1})-A(T_m)|Q_m]=lambda E[M_m|Q_m]. The stopping times are integrable, since M_m<=C_m with independent full potential arrays of finite mean; conditional Poisson counts up to C_m after cycle start have uniformly bounded second moment. Enlarging by that cycle's independent array, T_{m+1} is a stopping time; optional stopping follows by bounded truncation and square-integrability of the stopped martingale at C_m. Hence

   E[ΔQ|Q=q]=-e a+R E[U|q],   E[|ΔQ|²|q] <= C_0,        (3)

uniformly small e, all q.

R is a nonsingular M-matrix, since rho=b^T lambda<1 uniformly. Let D=diag(b_i/lambda_i) and P=D R^{-1}; explicitly

   P=D+ b b^T/(1-rho).                                   (4)

This is symmetric PD and P R=D. As e→0, P→P*, and P a=D R^{-1}a has entries bounded below by a positive constant by assumed R*^{-1}a>0. For V(q)=q^T P q, (1),(3) give

   E[ΔV|q] <= -2e (Pa)^T q + 2Σ_i D_ii k_i² + C_1
            <= -c_0 e |q|_1+C_2,                         (5)

uniform C_2,c_0>0. This is crucial because using an ordinary Euclidean quadratic gives off-diagonal terms which must not be treated as inward.

The count-state chain at cycle starts is countable Markov by Poisson memorylessness. From every finite q, all queues empty simultaneously at some finite cycle start with positive probability: take ceil(max_i q_i/k_i)+1 cycles with no arrivals and bounded potential durations; probability positive by independence and finite duration. At empty state, one can have no arrivals during a cycle with positive probability, giving self-loop. Thus all closed recurrent states lie in the single class communicating with zero. Foster drift (5) gives positive recurrence of this accessible class and finite stationary E|Q|, with e E|Q|_1<=C_2/c_0. For clarity this usual drift-integrability conclusion also follows by stopping outside a finite sublevel and summing drift, then taking empirical occupation measures: for fixed e, telescoping from zero yields uniformly bounded empirical first moment and hence tightness; occupation subsequences invariant on countable states by bounded test functions, yielding same bound by Fatou. Accessibility and aperiodicity plus invariant probability give uniqueness. No assumption of finite stationary second moment needed.

Under stationary cycle-start law, (3) now has zero average increment, so

   E U=e R^{-1}a=O(e).                                   (6)

In particular, omitted duration expectation is O(e) uniformly per cycle. This is the estimate which justifies full-capacity asymptotics in the noise but not removal of boundary effects in the drift.

## 4. Approximate Skorokhod map

Put n_e(t)=floor(t/e²), q_e(t)=e Q_{n_e(t)}, l_e(t)=e Σ_{m<n_e(t)} U_m. By (1),(2),

   q_e(t)=x_e(t)+R l_e(t),                               (7)
   x_e(t)=e Q_0 - e² a n_e(t)
     +e [A(T_n)-lambda T_n]
     +e lambda Σ_{m<n}(C_m-c)
     -e lambda Σ_{m<n} Σ_{i,j unused}(B_{m,i,j}-b_i).

Here n=n_e(t). The last two terms separate centered full potential capacity durations and skipped centered durations; no independence of actual cycle times and arrival counts asserted. The regulator l has nonnegative nondecreasing coordinates and l_i increases only if q_e(t-)_{i}<e k_i, with jump <=e k_i. It begins at zero.

For a vector cadlag input x (x(0)>=0) define map on functions l on [0,T]

   H_{lambda,x}(l)_i(t) = sup_{0<=u<=t} [lambda_i b^T l(u)-x_i(u)]_+.

In weighted sup norm max_i sup_t |l_i(t)|/lambda_i this map is contraction constant rho<1. It therefore has unique fixed point L, nonnegative nondecreasing cadlag, and Y=x+R L>=0. For continuous x, fixed-point iteration from zero yields continuous L; L_i only increases when Y_i=0 because running supremum of continuous function increases only when the current value attains the positive supremum. This is exactly the Skorokhod map, including diagonal entry of lambda b^T (no convention error). Lipschitz dependence on x and uniform continuous dependence on lambda near lambda* follow from contraction and bounded inputs.

For actual l_e, (7) and nonnegativity give H(l_e)<=l_e. Conversely if l_{e,i}(t)>0, take last preceding jump r of that component. Then q_e(r-)_{i}<e k_i, so l_{e,i}(r-)<=lambda_i b^T l_e(r-)-x_{e,i}(r-)+e k_i. The right side before the error is <= H(l_e)_i(t), since supremum includes pre-limit values. Adding last jump <=e k_i gives l_{e,i}(t)<=H(l_e)_i(t)+2e k_i. Thus error to exact fixed point <=C e by contraction uniformly t (and no continuity assumption on x_e needed). Therefore proving x_e⇒continuous Brownian input gives (7) diffusion convergence by continuous mapping in J1, since continuous limits give uniform convergence on Skorokhod realizations.

## 5. Noise limit in stationary scaling

Take any subsequence of e with eQ_0⇒Z_0, possible by (5). Initial state is independent of fresh arrays and future Poisson streams. Uniformly on bounded t, under stationary law,

   e² T_{n_e(t)} → c t in probability,

because e² sums of iid C_m satisfy uniform LLN, and e² expected total omitted durations up to n_e(T) is O(e) by (6); omissions nonnegative. The centered unused service terms in x_e form a discrete martingale when revealed in chronological slot-decision order, revealing skipped marks only after decision. Conditional variance of each is Var(B_i) for skipped slots and zero otherwise. Expected total bracket up to fixed scaled time <=C e n_e(T)=O(1/e). Doob's L² inequality proves the e-scaled error vanishes uniformly in probability. This argument uses only predictability of unused-slot indicator and finite second moment, not independence of total unused-slot count and its marks.

The independent primitive FCLTs are

   e[A(t/e²)-lambda t/e²] ⇒ Brownian with covariance rate diag(lambda*),
   e Σ_{m<n_e(t)}(C_m-c) ⇒ sqrt(v_C) standard Brownian,

joint, independent of each other and initial state, since full arrays were generated independently of calendar Poisson processes. Time change e²T_n→ct deterministic permits substituting t→ct in the first, with no independence from random clock required. Hence x_e⇒Z_0-a t+W(t), with Σ*=c diag(lambda*)+v_C lambda* lambda*^T=diag(k)+v_C lambda* lambda*^T, W independent of Z_0. If v_C=0 the second term vanishes. The total covariance positive definite because all k_i>0. This handles jointly all queues.

By §4, q_e⇒Z=Skorokhod_{R*}(Z_0-a t+W(t)). Every time t marginal of q_e equals its initial scaled stationary law; thus Z_0's law invariant for the SRBM. Since R* is nonsingular M-matrix and R*^{-1}a>0, the classical SRBM stability theorem gives unique invariant law and ergodicity. One may verify the deterministic attraction hypothesis of Dupuis–Williams directly: for absolutely continuous fluid solution Y=X+R*L, derivative of Y^T P*Y is -2 Y^T P*a plus boundary term 2Y^T D*L'=0; since P*a strictly positive, sqrt(Y^TP*Y) decreases at a uniform positive rate whenever nonzero. Thus all fluid paths hit and remain at zero. The remaining prior theorem is the existence/uniqueness of invariant law under fluid stability (Dupuis–Williams), not a new theorem here. Direct primary discussion https://projecteuclid.org/journals/annals-of-applied-probability/volume-6/issue-3/A-sufficient-condition-for-the-positive-recurrence-of-a-semimartingale/10.1214/aoap/1034968226.pdf cites exactly this condition. The Lipschitz map already establishes pathwise existence and uniqueness. Since every initial subsequence gives same invariant law, all e converge, and corresponding stationary path law converges. This establishes the cycle-start theorem and the equivalent computational characterization via long-time stationary diffusion.

## 6. Exact mean and moment convergence

A sharper stationary version of (5) retains the quadratic increment:

   0 = -2 e E[(Pa)^T Q]+2 E[Q^T D U]+E[(ΔQ)^T P ΔQ].   (8)

Justification without finite E V: |ΔV|<=C(|Q||ΔQ|+|ΔQ|²) integrable by conditional moment bound and E|Q| finite. Apply stationarity to bounded V∧M and dominated convergence using |Δ(V∧M)|<=|ΔV|. By (1),(6), Q^T D U<=C Σ U_i, expectation O(e).

For a fresh cycle at stationary start, full-capacity increment ΔQ^full=A(T_m+C_m)-A(T_m)-k in law has mean -e a and covariance c diag(lambda)+v_C lambda lambda^T, since full C_m independent of Poisson future at T_m. When no unused slots actual increment equals this increment. Probability of any unused slots <=Σ E U_i=O(e). Both increments have squared norms uniformly integrable, as they are bounded by constants times 1+sum Poisson counts over full C_m with intensities uniformly bounded; the full durations distribution fixed and finite second moment. Use a common dominating rate Poisson coupling if desired. Thus E[(ΔQ)^T P ΔQ]→tr(P*Σ*), giving weighted mean convergence with P^e rather than P*: replacing P^e by P* costs o(1) since e E|Q| uniformly bounded.

On the limiting stationary diffusion, E|Z| finite by Fatou. Take V_*(z)=z^T P*z and smooth bounded truncations f_M(V_*) with f_M'(v)→1, 0<=f_M'<=1, |f_M''(v)|<=C/M, f_M'=0 for v>=2M. Reflection derivative vanishes at each boundary since P*R*=D*, so even for truncated test no boundary term. Generator of V_* equals -2(P*a)^T z+tr(P*Σ*), integrable. The extra chain-rule term (1/2)f_M''(V_*)∇V_*^T Σ* ∇V_* bounded by C 1_{V_*>=M} if choose f_M'=1 below M. It vanishes in expectation as M→∞. Stationarity and Ito for bounded smooth test therefore give exact same mean formula in limit without assuming square integrable invariant law. Since P*a strictly positive, convergence of E[(P*a)^T eQ] to corresponding limiting expectation plus weak convergence yields UI of this nonnegative sum; each scaled coordinate is dominated by constant times sum, giving joint first-moment convergence. No higher moment statement under merely finite second primitive moments.

## 7. Calendar-time stationary transfer

Positive mean total switch implies T_m→∞ almost surely (iid nonnegative switch totals with positive mean), even when some cycles take zero duration. The usual time-stationary law from stationary cycle chain is the occupation (renewal-reward/Palm suspension) law

   E f(eN(∞)) = E[∫_0^{M_0} f(e N(t))dt]/E M_0.         (9)

This follows by constructing the two-sided stationary cycle chain with independent cycle innovations and taking size-biased time origin, normalizing by finite positive EM_0; time translations preserve law by cycle-index invariance. The unique recurrent class at cycle starts ensures uniqueness of resulting calendar law. Formula applies also to integrable unbounded f.

For bounded Lipschitz f, difference from E[M_0 f(eQ_0)] tends to zero: throughout cycle |N(t)-Q_0|_1 <=Σk_i+Σ A_i(T_0+C_0) (future counts over full cycle; starting time shifted to zero). Envelope has uniformly bounded second moments, and M_0<=C_0, so Cauchy-Schwarz gives O(e) integrated error. Further, E[M_0 f(eQ_0)]=c E f(eQ_0)+O(e) by independent full C_0 and omitted expectation O(e). EM_0=c+O(e). This proves arbitrary-time marginal. For linear f with nonnegative coordinates, within-cycle error remains O(e), now comparing E[M_0 eQ_0] with c E[eQ_0]. Need control E[(C_0-M_0)eQ_0] coordinatewise even though U_i>0 only forces its own coordinate small. Truncate e|Q| at K: bounded part <=K E omitted=O(K e). Tail part <=E[C_0 (e|Q|)1_{e|Q|>K}]=c E[e|Q|1_{e|Q|>K}], using independence of C_0 and Q_0, uniformly small by §6 UI. Then K→∞. Thus calendar scaled means converge too.

For stationary paths in actual time scale c/e², first use the cycle-stationary sample: e²T_n→ct uniformly, inverse cycle count yields e² max{n:T_n<=ct/e²}→t uniformly (zero durations harmless; choose last such n). Maximum within-cycle change over O(e^-2) cycles is o_P(e^-1) because conditional squared envelope uniformly dominated by a single integrable-square law: union bound e^-2 P(envelope>δ/e)→0. Thus calendar path limit from polling epoch same Z. For the time-stationary start, occupation-bias first cycle as in (9). Its total duration is tight under length bias by finite mean, and its within-cycle count difference after scaling vanishes by Cauchy-Schwarz as above. At the following cycle start, future arrays and Poisson increments are fresh; scaled initial counts tend to same invariant limit, since initial cycle and following epoch differ negligibly in distribution. To avoid needing stationarity of the biased embedded process for subsequent error estimates, transfer convergence of cycle-stationary path from following epoch under density M_0/EM_0: the density is bounded in L² by second moment; any event with vanishing probability in ordinary cycle-stationary law remains vanishing. In particular omitted centered martingale, uniform clock and max cycle errors remain negligible, and primitive FCLT after first cycle holds independently of newly biased starting state (bias depends on first-cycle history only). Once time origin is displaced by at most e² M_0/c=o_P(1), continuous limiting process unchanged. Thus actual stationary queue process on scale c/e² also converges to Z.

## 8. Source's deterministic example and limits

For deterministic service and switch durations 1, two queues k_i=1, c=4, lambda*=1/4 each, P*=4I+2J, hence P*a=8(1,1)^T, tr(P*Σ*)=12. Formula gives E(Z_1+Z_2)=12/(16)=.75. Symmetry gives each mean .375. The classical skew-symmetry criterion for exponential product densities with identity covariance requires normalized reflection R'-I skew-symmetric; see R. J. Williams 2022 survey https://mathweb.ucsd.edu/~williams/amsrbmarticle3-2022.pdf p7. Here R' diagonal 1, offdiagonal -1/3, so fails. General SRBM invariant law exactly specified by the contractive map and long-time weak convergence; no explicit scalar CDF or claim that the sum is exponential. Source Fig.2 compares to work-conserving zero-switchover system with deterministic B_i=2, same k_i and Poisson rates approaching 1/4. In that zero-overhead example, all work per job equals 2 except residual active job, so total queue count differs from workload/2 by at most 1. Classical M/D/1 heavy traffic gives total count on (1-rho) scale Exp(mean .5), source's stated rate 2. This is prior scalar result and only a comparison, not solution of zero-switch joint law. Positive overhead creates strictly oblique reflection even in equal-parameter case, explaining distinct limiting mean.

## Conclusion

The positive-switchover Poisson subclass of published Problem 2 admits exact stationary and functional diffusion limit for every d, every fixed quota, arbitrary finite second moments and general simultaneous critical approach direction. Reflected Brownian invariant law is identified, first moments converge, and exact weighted mean plus source numerical-example value follow. Critical positive switch is essential for nonsingular reflection. General renewal-arrival residual conditioning and zero-switch singular reflection are not included; Problem 2 in full generality remains outside this proof. Do not call this a full solution of all source assumptions.
