# General-renewal simultaneously critical k-limited polling with positive switchover: residual-adjusted stationary diffusion theorem

Two independent internal mathematical/source audits passed; priority provisional. No external acceptance. Extends exact Poisson candidate `frozen manuscript` (22138B SHA080a341030cf89924f659d5fe157aad356dc25f5ffc70a5eb41be3fc23807867). Source Boon–Winands DOI10.1007/s11134-022-09770-x, actual version of record https://pure.tue.nl/ws/files/207022797/Boon_Winands2022_Article_OpenProblemsForCriticallyLoade_1_.pdf, Problem2 printed p283 asks for simultaneous heavy traffic under general finite-variance interarrival, service and switch. This companion proves the exact positive-switch stationary limit for arbitrary strictly positive renewal interarrivals, **for any stationary cycle-start laws**, and establishes their existence under a bounded-density final switchover. We do not assert existence/uniqueness of the prelimit invariant measure for completely arithmetic or deterministic schedules, nor the singular zero-overhead case. Prelimit different invariant laws (if present) have the same scaled limit. Classical SRBM, renewal FCLT, and reflected map prior credited. General stability prior Fricker–Jaibi DOI10.1007/BF01189238 is explicitly Poisson, and token-ring gated limited stability results address distinct variants. No exact recent result located in conventional searches for k-limited simultaneous heavy traffic SRBM or renewal residuals; specialist archives possibly incompletely indexed.

## 1. Theorem and definitions
Use simultaneous parent's standard k_i-limited service, cyclic polling, fixed d,k,b_i>0 and independent primitive arrays, s>0, all service/switch durations nonnegative finite second moments. Instead of Poisson, arrival streams independent renewal processes. For each class fix iid strictly positive interarrival shape A_i with EA_i=1, EA_i²<∞; in e system interarrival is A_i/lambda_i^e. Write c_i²=Var(A_i), the squared interarrival coefficient of variation. Let c=s+b^T k, lambda*=k/c, R*=I-lambda*b^T, v_C=sum switch variance+sum k_i service variance. Take lambda^e=(k-e a)/c with R*^{-1}a>0 and e→0. The utilization equal case is a=k, u_i=1-e. Exact reflection and drift as before, but covariance is

   Σ*=diag(k_i c_i²)+v_C lambda* lambda*^T.                 (1)

Covariance may be singular, even zero. Define continuous reflected Brownian-type diffusion by the contractive Skorokhod map with input x−a t+W(t), W Gaussian Brownian of covariance Σ*. For every stationary augmented embedded law at each e, scaled counts at cycle starts, process eQ_floor(t/e²), stationary arbitrary time counts and calendar-time process on c t/e² converge to the unique invariant law/path of this reflected diffusion. All scaled first moments converge; weighted mean formula E[(P*a)^T Z]=tr(P*Σ*)/2, P*=diag(b_i/lambda_i*)R*^{-1}. If covariance zero, invariant law δ_0. If no invariant law exists some e, the assertion about that e is conditional; existence for every sufficiently small e is guaranteed if the final switchover distribution has a bounded Lebesgue density, regardless of other primitive distributions. No independence of prelimit phase or uniqueness assumed.

## 2. Renewal residual compensation and uniform conditional estimates
At each cycle start, state is (Q,r), r_i>0 residual until next arrival after all arrivals at that instant processed. All strictly positive interarrivals ensure no infinite simultaneous batch within a class. At exact ties, process arrivals at that physical time before any service eligibility decision, using fixed deterministic convention among queues; zero duration services/switches ordered by specified cyclic order. End-of-cycle arrivals counted once, processed before next cycle state. For time t after cycle start, write H_i(t)=#new arrivals through t, r_i(t) residual. At each arrival reveal its independent next interarrival A_{i,j}/lambda_i. Exact identity (including if end coincides with arrival),

   H_i(t)-lambda_i t = lambda_i(r_i(t)-r_i(0)) + M_i(t),
   M_i(t)=Σ_{j<=H_i(t)}(1-A_{i,j}).                       (2)

A mark is revealed at arrival, after deciding whether that arrival lies in the current cycle. Hence M_i is a martingale in revealed-mark filtration; its stopped conditional variance is c_i² E H_i. Calendar residual deterministic first waiting time is already in r_i(0), not an iid new draw. The derivation is pathwise r(t)=r(0)-t+Σ A_{i,j}/lambda_i. At tie with service completion, inclusion of a present arrival does not depend on its next mark. If cycle ends exactly there it is counted, otherwise included anyway. Wald identities thus valid.

Uniform conditional moment bounds needed: with full potential C independent initial state and future arrival marks, actual cycle M<=C. Renewal number in span C, even with arbitrary residual r>=0, is bounded by 1+ordinary renewal started at zero over C using same future marks. Uniform over e near0, its conditional second moment at deterministic horizon h is O((1+h)^2): counts in a unit interval dominated by 1+ordinary count from zero, whose tails are uniformly geometric by exponential Markov on sum of positive interarrivals (E exp(-theta A_i/lambda_i) ≤q<1); use conditioning at each unit boundary and Minkowski. Integrate against full independent C of finite second mean. This proves uniform conditional E H_i(M)^2<=C_0 and UI of squared counts by a common dominating renewal with largest lambda_i in range and same fixed C law. Equation (2), martingale isometry and M<=C give uniform second moment of residual change, not necessarily residual itself. Also E[|ΔQ|²|Q,r]<=C_1. All these hold with deterministic/skewed initial r.

Wald for omitted marks and residual-compensated counts now gives exact drift for adjusted z=Q-diag(lambda)r:

   E[Δz|Q,r]=lambda c-k+R E[U|Q,r]=-e a+R E[U|Q,r],
   E[|Δz|²|Q,r] <= C_2.                                   (3)

Here U_i>0 implies Q_i<k_i as before; estimate z_i U_i <= k_i² holds even if z_i negative.

## 3. Residual Lyapunov and stationary tightness
Residuals decrease at unit rate and jump from zero at each arrival. Thus

   E[Δ r_i²|Q,r]
     = -2 E∫_0^M r_i(t)dt + E[(A_i/lambda_i)^2] E H_i(M)
     <= -c_3 r_i+C_3.                                   (4)

Indeed choose h>0 with P(total switch duration >=h)>p>0, uniform independent of start. On this event M>=h and r_i(t)>=(r_i(0)-t)_+, so integral >=h(r_i-h)_+. Conditional E H_i bounded in §2. No lower bound on service/switch durations individual required.

Let D=diag(b_i/lambda_i), P=D R^-1=D+bb^T/(1-rho) symmetric PD. Pa strictly positive uniformly near critical. Take Lyapunov V=z^TPz+KΣr_i², K fixed large. By (3), (4), PR=D and upper bound z_i U_i <=k_i²,

   E[ΔV|Q,r] <= -c_4 e|Q|_1-c_5 |r|_1+C_5.             (5)

This controls augmented residuals and counts, correcting the false Poisson-style conditional mean for renewal arrivals.

For any invariant law, drift integrability follows without initial moment assumption: for V∧H, its conditional drift <=1_{V<=H} EΔV (when V>H drift nonpositive). Integrate stationary difference zero; (5) implies E[(c_4 e|Q|+c_5|r|)1_{V<=H}]<=C_5. Monotone convergence yields uniform eE|Q|+E|r|<=C. Thus z integrable, stationary average (3) gives E U=e R^-1 a=O(e).

In addition residual first powers uniformly integrable. Choose a nondecreasing smooth unbounded positive function ψ sufficiently slowly growing so E[A_i² ψ(C' A_i)] finite for all i, where C' bounds 1/lambda_i, and ψ positive. Such ψ follows by choosing increasing cutoffs making second-moment tail between cutoffs summable with integer weights, smooth interpolation; no third moment required. Apply residual drift to F_i(r)=r² ψ(r). Its downward derivative >=2r ψ(r). Jump cost expectation E F_i(A_i/lambda_i) bounded, multiplied by uniform expected number arrivals. As above total expected negative drift >=c (r-h)_+ ψ((r-h)_+), hence for stationary law by truncation

   E[(r_i-h)_+ ψ((r_i-h)_+)]<=C

uniform e. This proves residual UI even under arbitrary stationary phase laws.

## 4. Existence under bounded-density final switchover
For each fixed e start finite deterministic augmented state and use (5) telescoping V over cycles. Empirical state laws tight in counts and residual upper tails (average first moments bounded for fixed e). Residuals strictly >0 at processed boundary by convention. To ensure tightness away from zero and pass invariance despite scheduling ties, suppose last switch S_d has density bounded by M_0. At its start, conditional on all previous history including arrival residuals there, S_d is independent of future renewal paths. For any fixed large H, any interval I of residual values of length δ, and any class i, the set of t∈[0,H] at which r_i(t) lies in I has Lebesgue measure <=δ(1+H_i(H)), because residual decreases at unit rate between arrivals. Thus

   P(r_i at next cycle ∈ I | history before S_d)
      <= M_0 δ E[1+H_i(H)|history]+P(S_d>H)
      <= C_H δ+P(S_d>H).                                 (6)

Uniform in initial residual, by §2 deterministic horizon bound. In particular at all cycle starts after the first, residual families have vanishing concentration on shrinking intervals uniformly (take δ→0, then H→∞); any weak limit has each residual marginal atomless and no zero. Hence empirical limits π on N^d×(0,∞)^d with standard separate count/discrete topology exist.

For any bounded continuous test f of next augmented state, transition Pf is continuous at π-a.e. initial state. To prove: couple varying initial r→r0 using same future renewal marks, full-slot service/switch arrays. The finitely many possible service/switch decision boundary times in a cycle are sums of subsets or chronological prefixes of these potential durations (finite number indexed by possible quotas). These are independent of the initial state and future renewal marks. At π-random r0, probability that some future arrival time r_{0,i}+Σ previous marks equals one of these finite potential decision times is zero: r_{0,i} has atomless marginal, independent of fresh arrays and marks. Restrict to finite horizon full duration plus1, only finitely many actual arrivals almost surely; for states without such ties, sufficiently small residual perturbation preserves all arrival-versus-decision comparisons, so all used counts and actual duration stay unchanged, and ending residuals change continuously. Simultaneous arrival within different classes away from decision times does not affect counts; arrivals at zero service-duration decision times handled by same finite set. For π-a.e. starting state, continuity holds for almost all fresh primitives, and dominated convergence gives Pf continuity there. (This argument does not assert Feller on all deterministic tie states.)

Cesàro occupations ν_n satisfy ν_nP−ν_n→0 on bounded tests. Since Pf bounded and π-a.e. continuous, weak convergence of chosen ν_n to π passes ∫Pf (standard portmanteau extension for a.e.-continuous bounded functions). π invariant. This establishes existence sufficient for the entire theorem under bounded-density final switch, not uniqueness of the unscaled law. For arbitrary other switches we **only** assume invariant laws provided by model; arithmetic phases may prevent this proof of existence or uniqueness. All remaining conclusions apply to every invariant law and do not require this density assumption.

## 5. Stationary process diffusion
As in simultaneous parent, T_n actual cycle clock and C_m iid full potential duration. Since expected omitted length per cycle =b^T E U=O(e), e² T_floor(t/e²)→ct uniformly in probability on compacts. Residual maximal bound over these cycles: r_i(t)≤max(r_i(0), max next interarrival marks up to t). Initial e r_i(0)→0 by uniform E r_i; expected number of marks through O(e^-2) cycles O(e^-2) uniformly by §2 and stationarity; inclusion of a mark at an arrival predictable. For any δ>0, union bound using predictable mark inclusion gives O(e^-2) P(A_i/lambda_i>δ/e)=o(1) by finite second moment. Consequently

   e sup_{0<=u<=T_floor(H/e²)} r_i(u) →0 in probability.   (7)

No unjustified stationarity of calendar residual used. Martingale LLN in (2) (expected bracket O(e^-2)) gives e² H_i(T_floor(t/e²))→lambda_i* c t=k_i t uniformly. Independent primitive FCLT for Σ(1-A_{i,j}), independent of full C_m and initial state, and substitution of these deterministic limiting counts yields e M_i(T_floor(t/e²))⇒Brownian of covariance rate k_i c_i², independent across classes and from full-duration centered sum noise in the limit. Even though clocks depend on primitive sequences, deterministic-limit time change suffices. For deterministic interarrival shape c_i²=0, component is identically zero.

The exact queue relation from simultaneous parent now includes extra input e diag(lambda)(r(T_n)-r(0)), uniformly negligible by (7). Centered omitted-duration sums vanish after e scaling by martingale bracket O(e^-1) (E U=O(e)), as before. Thus driving x_e⇒Z_0−a t+W with covariance (1), along any tight initial count subsequence. Regulator l_e increments in coordinate i only when actual Q_i<k_i and bounded step; actual counts nonnegative. The exact same contractive approximate Skorokhod proof applies to actual q_e (not negative adjusted z). Hence stationary marginal and path convergence to reflected diffusion. Any weak initial subsequential limit invariant.

## 6. Unique limiting diffusion law even for singular covariance
For completeness do not invoke irreducibility of degenerate Brownian. For positive definite covariance ordinary SRBM theory applies as in parent. For any covariance including zero, existence of invariant law follows from preceding subsequential stationary convergence whenever invariant prelimit laws exist. In fact uniqueness follows by pathwise asymptotic coupling, as directly proved here.

For common Brownian drift input g(t)=W(t)-a t, let L^x regulator of input x+g starting x>=0, and L^0 regulator starting zero. With M=lambda* b^T nonnegative spectral radius rho*<1, monotone fixed-point iteration for H gives L^0>=L^x. Uniform Lipschitz bound gives bounded differences Δ=L^0−L^x. Further, q^x>=0 and R*^{-1} nonnegative imply

   L^x(t)=R*^{-1}(q^x(t)-x-g(t))>=-R*^{-1}x-R*^{-1}W(t)+t R*^{-1}a,

so every L_i^x(t)→∞ by Brownian SLLN, same for zero. Their running supremum formulas have maximizing times escaping every bounded horizon. At a maximizing time of L_i^x the corresponding zero-input running-sup integrand equals its value plus x_i+(MΔ)_i, giving lower bound on Δ_i(t) by x_i+(MΔ)_i at that time. At a maximizing time of L_i^0 get the reverse upper bound. All maxima positive eventually, continuous paths on compacts. Let lower/upper componentwise limiting bounds d_-,d_+; nonnegative M yields

   d_- >= x+M d_-,     d_+ <=x+M d_+.

Multiplying by (I-M)^-1 nonnegative implies d_->=R*^-1 x>=d_+. Therefore Δ→R*^-1 x and q^x−q^0=x−R*Δ→0 pathwise. Apply to two random finite starts x,y on the same Brownian path (each independent W, no need x and y independent each other); invariant initial laws must coincide by bounded Lipschitz convergence. This also establishes convergence from zero to unique invariant, taking one start from invariant law. Thus all stationary subsequences converge even if diffusion covariance singular, no irreducibility needed. If W=0 constant zero input path has q=0 for all t since L=tR*^-1a; invariant δ_0.

## 7. Exact weighted mean, UI and calendar law
Use z=Q-diag(lambda)r and stationary identity for z^TPz by clipped functions. Integrable increments from E(|Q|+|r|) finite and uniform conditional second moment. Hence

   2 e E[(Pa)^T z] = 2 E[z^T D U]+E[(Δz)^T P Δz].        (8)

First term RHS→0: Q_i U_i<=k_i U_i and E U=O(e), while E[r_i U_i]→0 by uniform residual UI and bounded U rare. Replacing e z by eQ incurs O(e) via E residual bound. Exact recursion for Δz has mean part -e a+R U (vanishing L²) plus centered arrival martingale M and centered full-duration service/switch terms λ times actual duration noise. For its covariance use actual service-order arrays revealed at service start and switch marks at switch start; arrival next-interarrival marks revealed at arrival. Each is independent of the past, and inclusion before cycle end predictable (at start/completion ties process reveals sequentially without peeking at next mark). Thus all centered martingale components are orthogonal, even when timings interact. Wald square gives arrival diagonal diag(c_i² E H_i), service/switch scalar variance v_S+Σ Var(B_i) E D_i with actual served counts. Stationarity and E U=O(e) imply E D_i=E H_i=k_i-O(e). Hence E[(Δz)^T P Δz]→tr(P*Σ*). Uniform conditional second estimates already justify integrability and discard mean part by Cauchy-Schwarz. It follows that weighted prelimit mean converges to tr(P*Σ*)/2.

For limiting invariant diffusion, finite first moment by Fatou. Apply Ito to bounded smooth truncations of q^T P*q as in Poisson parent: boundary derivative zero since P*R*=D*, drift -2q^TP*a+tr(P*Σ*), truncation chain-rule error uniformly bounded and supported at diverging V. Obtain exact same weighted invariant mean; singular covariance poses no issue. Since P*a strictly positive, weak convergence plus weighted mean yields UI all scaled coordinates and first moment convergence.

Actual calendar stationary law via cycle occupation exactly as Poisson parent: size bias by M_0/EM_0 and uniform origin in cycle. EM→c due EU=O(e). Conditional second envelope for within-cycle count change established §2, and full C independent of initial augmented state. Bounded Lipschitz occupation comparison O(e) and full vs actual length difference O(e). For first moments, tails bounded by E[C_full e|Q| 1_{e|Q|>K}]=c E[e|Q|1_{e|Q|>K}] uniformly small; integrated within-cycle changes O(e) by Cauchy-Schwarz. This gives stationary calendar marginal and mean. Full calendar process transfer uses clock LLN inverse and max within-cycle changes o_P(e^-1): conditional dominating renewal count over full C has finite second moment with uniform tail, so union over O(e^-2) cycles works. Initial cycle size bias bounded L², so all ordinary stationary o_P(1) estimates transfer. After next poll, conditional residual retained, further renewal marks and service arrays fresh independent of state; diffusion-scale residual negligibility and clocks/errors transfer from stationary probability using L² bias. Shift time origin by e² M_0/c=o_P(1), path limit continuous. This gives claimed stationary process convergence under every invariant law, no need mixing of prelimit residual phases.

## Conclusion and limitations
General finite-variance renewal shape streams, all d, positive mean overhead, conditional on stationary embedded laws, have exact invariant reflected scaling law and first moments. Existence proved under bounded-density final switch, with no independence or uniqueness claim for arithmetic phase distributions. This is substantially beyond phase-type perturbation, and includes degenerate limiting covariance with exact uniqueness by asymptotic coupling. No claim for zero-switch singular reflection, for all possible unscaled stationary existence or uniqueness without regularity, or for general-renewal single-bottleneck vacation-law independence (which requires separate fast renewal-phase mixing). Same source program, no additional named count.
