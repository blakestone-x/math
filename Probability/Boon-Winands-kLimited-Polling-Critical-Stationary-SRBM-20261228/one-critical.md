# One critically loaded k-limited polling queue: Poisson arbitrary finite-variance service/switchover completion of the conjectured law, independence and diffusion limit

Two independent internal mathematical/source audits passed; priority provisional. No entire general-renewal conjecture or external acceptance claim.

## Source and exact scope
Boon and Winands, *Open problems for critically loaded k-limited polling systems*, Queueing Systems 100 (2022) 281–283 DOI10.1007/s11134-022-09770-x, actual published PDF https://pure.tue.nl/ws/files/207022797/Boon_Winands2022_Article_OpenProblemsForCriticallyLoade_1_.pdf pp.281–282. Conjecture 1 / Problem 1 explicitly gives exponential law, independent stable vacation-system marginal and exact mean for general finite-variance interarrival, service and switchover times. The previous Boon–Winands 2016 *Critically loaded k-limited polling systems* DOI10.4108/eai.14-12-2015.2262578, direct full PDF https://pure.uva.nl/ws/files/2733734/175237_Winands_Boon_Valuetools15Proc_conf_ACM_2016.pdf §5.1 Conjecture 1 Eq16 already gives this exact proposed mean for general distributions; its preceding rigorous singular perturbation proof is exponential primitives, with phase-type generalizations mentioned in the 2022 source. Boon–Winands 2014 arXiv:1408.0149 handles exponential and zero switch. We explicitly credit prior conjectured scalar formula and all known exponential/phase-type results. Distinct proof below handles arbitrary nonnegative iid service/switchover distributions of finite second moment, arrival Poisson, positive total mean switch, and includes stationary bottleneck process diffusion convergence. General renewal arrival and zero switch cases not included. Conventional exact-source searches turned up these sources and related branches, no direct full arbitrary service/switch Poisson proof. Priority provisional. This is companion to exact candidate `frozen manuscript` 22138B SHA080a341030cf89924f659d5fe157aad356dc25f5ffc70a5eb41be3fc23807867, using its rigorous cycle-count drift and graphical construction, not claiming independent named count.

## Theorem
Two queues, standard k_i-limited service with arrivals during visit eligible, independent Poisson rates lambda_1 fixed and lambda_2 varying, all primitive sequences independent, service means b_i>0 and finite variances sigma_i², total switch mean s>0 and variance v_S (sum of independent switch durations). Let

   rho_1=lambda_1 b_1,  b'_2=b_2+s/k_2,
   lambda_2*= (1-rho_1)/b'_2,
   lambda_1/k_1 < lambda_2*/k_2,
   e=1-u_2 =1-rho_1-lambda_2 b'_2 ↓0.

Here lambda_1>0, rho_1<1 and k_i>=1 fixed. Let (N_1^e,N_2^e) arbitrary-calendar-time stationary queue counts, including service. Then

   (N_1^e, e N_2^e) ⇒ (N_vac, E),

independent coordinates; N_vac is the stationary number in a k_1-limited vacation queue with Poisson rate lambda_1, original service law B_1 and iid vacation length S_1+Σ_{j=1}^{k_2} B_{2,j}+S_2, and E exponential with mean

   m=[lambda_1(sigma_1²+b_1²)+lambda_2*(sigma_2²+v_S/k_2+(b'_2)²)]/(2b'_2).

This is exactly 2022 Conjecture 1's two-variable law restricted to Poisson arrivals (cv_Ai²=1), with arbitrary finite-variance service/switch. At cycle starts the same independence holds with N_vac sampled at vacation return. The scaled stationary bottleneck count process on cycle index floor(t/e²), and calendar time c_eff t/e², converges in D[0,T], J1, to stationary one-dimensional reflected Brownian motion of drift -d_0 and variance rate v_0, where

   c_eff=(s+k_2 b_2)/(1-rho_1)=k_2/lambda_2*,
   d_0=k_2/(1-rho_1),
   w*=b_1/b'_2, l*=1/b'_2,
   v_0=c_eff((w*)² lambda_1+lambda_2*)+(l*)²[v_S+k_2 sigma_2²+lambda_1 c_eff sigma_1²].

In particular m=v_0/(2d_0). First moments of eN_2^e and N_1^e converge to their respective limiting means. Proof below includes only first moment; no finite limiting higher moments under finite second primitive moments alone.

## 1. Exact cycle balance and stationary bounds

Use same independent full-slot arrays and cycle counts Q=(Q_1,Q_2) as simultaneous parent §§3–4. Full potential length c=s+k_1b_1+k_2b_2. Actual duration M<=C_full. Unused slots U_i∈[0,k_i], U_i>0 implies Q_i<k_i, Wald actual duration conditional EQ. Put lambda=(lambda_1,lambda_2), R=I-lambda b^T, D=diag(b_i/lambda_i), P=D R^-1=D+bb^T/(1-rho), rho=lambda^T b. Uniform second-moment bound E[|ΔQ|²|Q] <=C by full potential duration. Conditional drift

   E[ΔQ|Q=q]=lambda c-k+R E[U|q].

Compute

   R^-1(k-lambda c)= k-lambda s/(1-rho)
                  = ( k_i (1-u_i)/(1-rho) )_i.           (1)

Thus P(k-lambda c) has coordinate 1 bounded strictly above zero, coordinate 2 comparable to e. Indeed u_1=rho+lambda_1 s/k_1 converges to <1 by strict ratio gap and s>0, and rho remains bounded below 1 (at critical 1-rho=lambda_2* s/k_2>0). Quadratic drift for Q^TPQ cancels reflected off-diagonal terms via PR=D and q_i U_i<=k_i², giving

   E[ΔV|q]<=-c_1 q_1-c_2 e q_2+C.

As in simultaneous parent (accessible zero state by finite no-arrival cycles + bounded total potential time, empirical tightness/Foster drift), unique stationary embedded law exists with

   E Q_1+ e E Q_2 <=C.                                   (2)

Joint zero mean increment follows integrability. Therefore

   E U=R^-1(k-lambda c),    E U_2=k_2 e/(1-rho)=O(e).    (3)

Stable coordinate unused slots not assumed rare.

## 2. Uniform control and collapse of Q_1

In this one-bottleneck two-queue case lambda_1 c<k_1 strictly: equivalently lambda_1/k_1<(1-rho_1)/(s+k_2 b_2)=lambda_2*/k_2. To exploit full cycles rigorously, use an alternative independent-per-cycle simulation of actual model: at each cycle start generate independent fresh Poisson paths of each class on the positive time axis and full potential duration arrays. Run the actual cycle using paths cropped at its actual duration, then discard unused future. By Poisson strong Markov property this has exactly the law of the chronological model. In this simulation full potential arrival count A^full_{m,1}=A_{m,1}(C_m) iid across cycles, independent of cycle-start Q_m. Distribution fixed in e because lambda_1 and full duration law fixed. Mean lambda_1 c<k_1, finite variance.

Every cycle necessarily serves at least min(Q_1,k_1), regardless of new arrivals. Hence

   Q_{m+1,1} <= (Q_{m,1}-k_1)_+ + A^full_{m,1}.
   H_{m+1} <= (H_m + A^full_{m,1}-k_1)_+,
   H_m=(Q_{m,1}-k_1)_+.                                 (4)

This is comparison with a subcritical Lindley recursion. The increment W=A^full-k_1 has negative mean and finite second moment. Its stationary nonnegative reflected workload L has law sup_{j>=0} Σ_{l=1}^j W_l, finite a.s. by SLLN, finite mean by quadratic drift (for large L, ΔL²<=2 L EW+EW²). To justify domination of stationary H uniformly in e, iterate (4) back m cycles in a stationary path: H_0 bounded by maximum of recent reversed partial sums and H_-m + Σ_{l=-m}^{-1} W_l. For each fixed e the last term becomes negative in probability because H_-m tight and sums have negative drift, with no independence needed. The first term has law increasing to L, so stochastic domination H_0<=st L. In particular the stationary Q_1 family has uniformly integrable first powers, not just bounded means.

On O(e^-2) cycles, e sup Q_1→0 in probability. From (4) the scaled maximum of H is bounded by e H_0 plus the supremum of positive increments of centered scaled partial sums minus the negative deterministic drift |EW| e times the index difference. The centered partial sum process over e^-2 has Brownian FCLT, tight with continuous limits. For index intervals of scaled length at least δ>0, the negative drift is >=|EW|δ/e, dominating the bounded-in-probability centered sup. For shorter intervals, positive increment is bounded by modulus of continuity of centered scaled process at δ, which vanishes as δ↓0 uniformly asymptotically; initial eH_0→0 by uniform mean. Thus the asserted collapse. This argument avoids false union bound from one-time stationary residual tails. It is valid for the actual cycle process by equality in law of the simulation. It does not require O(e^-2) iid *chronological* full arrival counts on overlapping prospective intervals.

## 3. Bottleneck projection and actual calendar clock

Define w=lambda_2 b_1/(1-rho_1)>0 and l=lambda_2/(1-rho_1). Then v=(w,1)^T satisfies v^T R e_1=0, and v^T R e_2=r_2=1-l b_2>0 bounded away from zero (positive s). Also

   v^T(lambda c-k)= l(s+k_2 b_2)-k_2=-e d_0,
   d_0=k_2/(1-rho_1).                                   (5)

Let D_i(n)=k_i n-Σ_{m<n} U_{m,i} be cumulative actual services by cycle n. In chronological Poisson representation, prepare iid service arrays by service order for each class, not by full potential slots; this equally gives the actual model. Prepare iid switch totals by cycle. These arrays and calendar Poisson processes mutually independent, and independent of initial state. Full-slot representation still available for estimates in law. At completed cycle n,

   Q_i(n)-Q_i(0)=A_i(T_n)-D_i(n),
   T_n=s n +b_1 D_1(n)+b_2 D_2(n)+M_S(n)+M_1(D_1(n))+M_2(D_2(n)),       (6)

with centered independent primitive partial sums M. On n=floor(t/e²), (3) and Markov inequality imply e² D_2(n)→k_2 t uniformly on compacts. T_n<=sum full potential durations in corresponding full-slot law gives e² T_n tight uniformly; conditional LLN for Poisson or deterministic-time uniform LLN on large finite horizon gives e²[A_i(T_n)-lambda_i T_n]→0 uniformly. By §2, e²[Q_1(n)-Q_1(0)]→0. Hence e² D_1(n)−lambda_1 e² T_n→0 uniformly. Centered service/switch sums divided by e^-2 vanish uniformly by iid LLN over at most k_i floor(T/e²) indices. Thus rearranging (6),

   e² T_floor(t/e²)→c_eff t,
   e² D_1(floor(t/e²))→lambda_1 c_eff t,
   e² D_2(floor(t/e²))→k_2 t,                           (7)

with c_eff=(s+k_2 b_2)/(1-rho_1). Importantly actual length does not tend to full c in this regime.

Project count sum q_e(t)=e (Q_2(n)+w Q_1(n)). Substituting (6) into projected count identity, the U_1 terms cancel algebraically and

   q_e(t) = x_e(t) + L_e(t),   L_e(t)= e r_2 Σ_{m<n} U_{m,2},
   x_e(t) = q_e(0)-e² d_0 n
       +e v^T[A(T_n)-lambda T_n]
       +e l [M_S(n)+M_1(D_1(n))+M_2(D_2(n))].           (8)

This uses actual service marks throughout; no replacing the substantial class-1 unused noise by full slots.

Initial q_e(0) tight by (2). Along any weak initial subsequence, the independent primitive CLTs for Poisson, service and switch sums are jointly independent of initial counts. Substituting (7) deterministic clock limits gives x_e⇒ Z_0-d_0 t+sqrt(v_0)B_t, with v_0 stated above. The random time changes may depend on primitive sequences, but limiting clocks are deterministic. No independence of stopped primitive sums at finite e required. The arrival part variance rate c_eff(w*² lambda_1+lambda_2*); actual service and switch part l*²[v_S+lambda_1 c_eff sigma_1²+k_2 sigma_2²].

The nonnegative regulator L_e jumps only when Q_2(n-)<k_2 and its jump <=e r_2 k_2. At such pre-jump times q_e<=e k_2+ w e sup Q_1=o_P(1), by §2. Scalar reflection l_x(t)=sup_{s<=t}[-x(s)]_+ is the exact Skorokhod regulator. Nonnegativity and monotonicity give l_{x_e}<=L_e. Taking last preceding L_e jump gives L_e<=l_{x_e}+e k_2+w e sup Q_1+e r_2 k_2. Thus uniform error o_P(1). Continuous mapping yields q_e⇒reflected Brownian with stated parameters; by SSC same for e Q_2. Stationarity at every cycle index makes any subsequential Z_0 invariant for this RBM. Standard one-dimensional reflected Brownian with negative drift and positive variance has the unique invariant Exp(mean v_0/(2d_0)). Hence full convergence and stationary path law. Elementary substitution yields v_0/(2d_0)=m in theorem: c_eff(1-rho_1)/k_2=b'_2 and lambda_2* b'_2=1-rho_1.

## 4. Stable vacation distribution and independence

Let K be the Markov kernel of class-1 count at its polling start when class 2 served exactly k_2 jobs each time independently of its count. This is precisely the k_1-limited vacation system embedded after successive vacations with length S_1+ΣB_{2,j}+S_2. It obeys (4), so unique invariant pi_vac and finite mean: drift of Lindley envelope outside bounded set negative, all-zero count accessible by no arrivals over finitely many cycles, aperiodic. From each finite initial count K^m converges in TV to pi_vac by countable positive recurrence and aperiodicity, uniformly on any finite initial set.

For fixed m, couple the actual and saturated class-1 processes from same class-1 initial count using independent per-cycle primitive Poisson/marks simulation. They agree through m cycles whenever actual U_2=0 throughout, because the second visit then has exactly its saturated length and first visit dynamics identical. Under stationary law, P(some U_2>0 among m cycles)<=m E U_2=O(m e) by (3). Saturated class-1 transitions depend on initial Q_1 only, not on Q_2, because class-2 arrivals not involved in fixed vacation and future innovations independent of initial counts. Moreover e|Q_2(m)-Q_2(0)|→0 in L1 at fixed m by uniform conditional increment moment bound. By stationarity, for any bounded g on N and bounded Lipschitz f on R_+,

   E[g(Q_1(0)) f(eQ_2(0))]
     = E[(K^m g)(Q_1(0)) f(eQ_2(0))]+o(1)

as e→0 for fixed m. Initial Q_1 uniformly tight by §2. Taking m→∞ after e→0, TV mixing on bounded initial sets makes difference from pi_vac(g) E f(eQ_2(0)) vanish; thus joint product law at cycle starts. This does not use unjustified instantaneous fast-chain independence or exchange simultaneous limits.

## 5. Calendar stationary law and process

Cycle occupation formula of simultaneous parent §7 applies. Within a cycle absolute count change bounded by k_1+k_2 plus Poisson future arrivals over independent full duration C_m, whose conditional second moments uniformly bounded. Hence for bounded Lipschitz f on scaled Q_2, replacing f(eN_2(t)) in the time occupation integral by f(eQ_2(0)) costs O(e) in expectation by Cauchy-Schwarz times C_full. Replacing actual cycle class-1 trajectory by saturated one costs at most C E[C_full 1_{U_2>0}]=O(sqrt e), using finite C_full second moment and (3). Conditional on initial state, saturated expected occupation integral of bounded g(N_1(t)) is a fixed function H_g(Q_1(0)), bounded by c||g||, independent of Q_2. By §4, numerator of stationary joint expectation tends to pi_vac(H_g) E f(E). Denominator tends to c_eff by (6) expectation, or explicitly EM=c-b^TEU=s+k_2 b_2+b_1lambda_1 EM-b_2 E U_2. Thus limit arbitrary-time class 1 law is exactly stationary vacation occupation normalized by c_eff, independent of exponential class 2. Source vacation description correct even when class 1 has arrivals during visit.

Process in actual time c_eff/e² follows deterministic clock (7), inverse cycle map and negligible maximum within-cycle scaled change as in simultaneous parent. Conditional square-integrable fixed envelope ensures union bound over O(e^-2) cycles produces o_P(1) for maximal e-scaled increment. For arbitrary-time stationary origin, size-bias first cycle by M_0/EM_0, bounded in L² via full duration; ordinary stationary o_P(1) errors remain o_P(1). At next cycle start fresh primitive sequences independent of scaled biased initial state, which converges to same exponential by marginal result and negligible initial cycle changes. Shift physical time origin by e² M_0/c_eff=o_P(1) under biased law. Thus stated calendar stationary bottleneck FCLT; no path tightness of unscaled class-1 fast process is claimed.

## 6. First moment convergence

For class 1 at cycle starts, UI proved by domination with one fixed integrable Lindley law; distribution convergence gives convergence of first moments. For arbitrary calendar sample, need UI under time-bias. C_full independent Q_1(0) and finite second moment, and actual within-cycle total count change bounded by full potential arrival counts plus constants. The product C_full times this envelope has finite mean uniformly, with a fixed stochastic dominating law (lambda_2 bounded, mark law fixed). Thus time-weighted UI follows by splitting count into Q_1(0) and within-cycle change; for the former, E[M_0 Q_1(0) 1_{Q_1(0)>K}]<=c E[Q_1(0)1_{Q_1(0)>K}], uniformly small, for the latter dominated integrability. Then convergence in law gives mean.

For projected bottleneck y=Q_2+w Q_1, stationary quadratic increment identity, justified by clipping y² and integrable |Δy²| from (2) and uniform conditional square moments,

   0=-2e d_0 E y +2 r_2 E[y U_2]+E[(Δy)^2].            (9)

On U_2>0, Q_2<k_2; hence E[y U_2]<=k_2 EU_2+w k_2 E[Q_1 1_{U_2>0}]→0 because §2 UI and rare U_2. Need identify second increment as limit variance v_0. Within a single cycle use projected (8): Δy=-e d_0+r_2 U_2+ centered martingale noise. The noise is sum of stopped compensated Poisson counts and actual centered service and switch marks with constants v,l. Its second moment equals

   E[M_0](w² lambda_1+lambda_2) + l²[v_S+sigma_1² E D_{1,cycle}+sigma_2² E D_{2,cycle}]. (10)

To verify cross terms, reveal switch and service marks when each relevant period starts and use chronological Poisson martingale stopped at cycle end. Each centered mark is a martingale difference conditional on prior arrival and mark information, and is orthogonal to future stopped arrival martingale increments by optional stopping given the revealed mark; it is also orthogonal to prior arrival martingale increments since the mark independent of the past. Predictable start indicators ensure service sums' bracket equals expected actual service counts times variance. Switch totals can be revealed one at a time, likewise independent prior; cross brackets zero. Poisson different class martingales orthogonal and optional isometry applies with integrable cycle end dominated by full potential duration. This directly proves (10); one must not condition on final cycle duration as if it were independent of Poisson paths. Its limit is v_0 since EM_0→c_eff, E D_{i,cycle}=lambda_i EM_0 by stationarity, at critical lambda_2*c_eff=k_2. Other terms in Δy have vanishing L² (U_2 bounded and EU_2=O(e)), so E[(Δy)^2]→v_0. Equation (9) yields e E y→v_0/(2d_0)=m. Since e E Q_1→0, e E Q_2→m. Weak convergence plus this finite matching mean implies UI of eQ_2. Transfer to calendar via replacing within-cycle counts cost O(e) as above; for length-bias contribution need more than multiplying by probability of U_2>0 because normal duration depends on Q_1. Use joint independence and uniform integrability: cap eQ_2 by H; then the proven calendar occupation convergence applies to bounded test. Tail contribution <=E[M_0 eQ_2 1_{eQ_2>H}]<=c E[eQ_2 1_{eQ_2>H}] since C_full independent initial state, uniformly small. Within-cycle changes have integrable time-weighted envelope. Thus calendar scaled first mean converges.

## Conclusion

For exactly the two-queue positive-switchover Poisson subclass, arbitrary finite second primitive moments, the full conjectured joint steady-state law and explicit mean (already predicted in 2016 and 2022) now follow along with bottleneck process FCLT and first moment convergence, without phase-type approximations. The simultaneously critical separate theorem uses multidimensional reflection, whereas a single bottleneck uses a projection to eliminate stable-queue unused slots and a negative-drift comparison for fast collapse. No general renewal, zero-switch, or all-N single-bottleneck extension claimed.
