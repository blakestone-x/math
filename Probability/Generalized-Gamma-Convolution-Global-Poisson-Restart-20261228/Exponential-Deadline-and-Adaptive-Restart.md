# All exponential deadlines and reset-count penalties for GGC completion: exact shifted restart optimizer

Independently internally audited, same program as the GGC all-mean/Thorin mass phase theorem `Pal-Prasad-Reuveni-GeneralizedGammaConvolution-Poisson-Restart-Exact-Global-Threshold-Uniqueness-AllThorinMasses-PositiveOverhead-Companion-20261228.md`. Not an extra named conjecture or a new classical renewal transform. General arbitrary-completion renewal Laplace transform is prior Pal–Reuveni, First Passage under Restart, PRL118,030603 (2017), DOI10.1103/PhysRevLett.118.030603; Evans–Majumdar–Schehr, JPA53,193001 (2020), DOI10.1088/1751-8121/ab7cfe, §5. Exact existing queue derivation Bonomo–Pal–Reuveni, Mitigating long queues and waiting times with service resetting, https://pmc.ncbi.nlm.nih.gov/articles/PMC9896945/ Eq52. Pal–Kostinski–Reuveni arXiv2108.07018 Eq17 (not Eq18), Eq21 prior local overhead CV criterion. Targeted risk-sensitive/discount/deadline+reset optimizer searches found no exact all-GGC classification; classical LT itself is explicitly prior. New result is exact global optimization and all-endpoint behavior by the GGC mean-phase mechanism. No arbitrary deterministic-deadline or empirical claim.

## 1. Objective and identity

Let original completion time T>0 a.s. finite, GGC with Laplace φ(s)=e^{-a(s)}, g(s)=1/φ(s), same b, Thorin U and K as parent theorem. Repeat iid completion attempts with independent Poisson cancellation clock rate r (r=0 means no reset). On each failed attempt pay independent nonnegative overhead C before fresh attempt, independent of T/clocks/history; C finite a.s. but need not have finite mean. Let L_r be total completion duration including overheads and J_r number of failed attempts. For q>0 and z∈(0,1], maximize over finite r≥0
 Ψ_{q,z}(r)=E[e^{-q L_r} z^{J_r}].
With z=1 this is probability of completing before an independent exponential deadline of rate q, equivalently exponential discount utility. z<1 adds geometric reset-count penalty. It does not mean optimization at a fixed deterministic deadline or full stochastic-tail order.

Set s=r+q, H(q)=E e^{-q C}∈(0,1], w=z H(q)>0,
 d=(1−w)/(q w)≥0.
Then d=0 iff z=1 and C=0 a.s., since q>0. Even infinite un-tilted overhead mean gives finite d for finite q. Parent function M_d(s)=(1+ds)(g(s)−1)/s is mean duration for a *hypothetical* post-failure overhead of mean d (deterministic d sufficient).

**Exact identity**
 Ψ_{q,z}(r)=1/[1+q w M_d(r+q)].                         (1)
Proof: success on first attempt contributes A=E[e^{-qT}1_{T<Exp(r)}]=φ(s). Discounted failure with count penalty and overhead contributes
 B=w E[e^{-q Exp(r)}1_{Exp(r)<T}]
   =w r∫_0^∞ e^{-st}P(T>t)dt=w(r/s)(1−φ(s)).
For r>0 renewal gives Ψ=A+BΨ with B<1, since each repeated attempt is fresh. At r=0 B=0 so same. Therefore Ψ=φ/[1−w(r/s)(1−φ)], whose reciprocal is
 g−w(r/s)(g−1)=1+(g−1)[1−w+qw/s]=1+qw M_d(s).
All steps classical; nonnegative values ensure no convergence issue. For fixed finite r, success probability φ(r)>0 so number of attempts finite a.s., overhead finite a.s., hence L_r finite a.s. No finite mean needed.

## 2. Complete optimizer, including exceptions

The parent GGC theorem classifies M_d(t) on t≥0: either strictly increasing with minimizing t*=0, strictly decreasing then increasing with one positive finite global minimizer t*, strictly decreasing to unattained infimum at +∞ with t*=∞ (only d=0,b=0,K≤1 nonexponential), or flat (only d=0 and pure exponential T). By (1), optimization restricts t≥q. Consequently:
- If t*=0 or finite positive, unique maximizing Poisson rate is r*=(t*−q)_+.
- If t*=∞, Ψ strictly increases with r and the supremum is at infinite rate in the limiting sense only, with exact sup 1/[1+q w inf_{t>0}M_d(t)]. Here w=1.
- In the flat case, every finite r has same utility, exactly φ(q) (T pure exponential and z=1,C=0).
For all positive d, finite t* classification uses variance v versus m²+2dm (m finite), or always active if m∞. Infinite variance allowed. For d=0 finite/infinite/flat classes exactly parent theorem. Thus every q,z, overhead transform H is covered.

Direct rate-benefit test without computing t*: parent derivative h_d(s)=s(1+ds)g'(s)−g(s)+1 has single sign switch from negative to positive any active finite case, always negative in strictly decreasing case, always positive in inactive case (flat identically zero). At s=q,
 h_d(q)=q g'(q)/w−g(q)+1.
Thus a positive finite r gives strictly higher utility than r=0 iff
 w > q g'(q)/(g(q)−1).
Equality gives uniquely r=0 except pure exponential flat. If strict condition holds but t*=∞, there is no finite maximum, yet every r>0 improves the utility. This exact criterion is at the requested q, not mean-CV.

In particular for C=0,z=1, finite positive mean-optimal rate r_0 yields **r^*(q)=(r_0−q)_+ for every q>0**. For q≥r_0, no restart uniquely maximizes the exponential-deadline success probability. Any rate that strictly improves the finite mean compared to no restart therefore has neither ordinary first-order stochastic dominance over the unreset law nor the reverse: improving mean rules out unreset stochastically smaller; for q≥r_0, strictly smaller LT than unreset rules out restart law stochastically smaller. Infinite mean cases not needed for this comparison. More generally if r_0 finite, d≥0 implies t*≤r_0 (parent overhead monotonicity; inactive cases included); for every q≥r_0 no restart uniquely optimal with arbitrary overhead/count penalty (flat pure exponential exception only for d=0). This is a mathematical reliability tradeoff, not empirical.

## 3. Exact accelerated-limit behavior, zero overhead

When C=0,z=1, (1) simplifies Ψ=1/[1+q M_0(r+q)]. In the b=0,K<1 infinite-rate phase, M_0(∞)=0, so L_r→0 in law and probability. In b=0,K=1 nonexponential phase, M_0(∞)=λ=exp(−∫log s U(ds))∈[0,∞), so L_r⇒Exp(mean λ) if λ>0, and L_r→0 if λ=0, by convergence of Laplace transforms for every q>0. K=1 pure exponential already has same law all r. For b>0 or K>1, M_0→∞, so Ψ→0 every q>0 and L_r→∞ in probability (bound P(L_r≤x)≤e^{qx}Ψ). If P(C>0)>0, H(q)<1 and d>0 even for z=1, M_d(s)→∞ as s→∞; hence L_r→∞ in probability for any nonzero overhead distribution, regardless mean. For z<1 the transform also tends0 at high rate, compatible with many reset failures; no duration inference from penalized transform alone.

## 4. Optional adaptive fresh-attempt controls

Allow choosing a finite constant Poisson rate on each new attempt, as a measurable function of past observed failures, durations and overheads, and independent randomization. This is not full within-attempt adaptive or non-Poisson restart. Future iid T/clock/overhead as stated; rate fixed before each attempt. An infinite sequence without success is assigned payoff0 (including any pathological accumulation of attempts). The supremum over these adaptive policies equals the fixed-rate supremum V*=sup_r Ψ_{q,z}(r). Indeed A(r)≤V*(1−B(r)) for each chosen finite rate, with conditional A success discounted payoff and B failure discounted weight as above. Starting discount weight D_1=1, after failure D_{i+1}=D_i z exp[−q(time elapsed in failed attempt+overhead)], after success weight0. Conditional expectation of success contribution at step i is D_i A(r_i) (on history of still active task), and E[D_{i+1}|history]=D_i B(r_i). Therefore sum expected success payoffs through n ≤ V* Σ_{i≤n} E[D_i−D_{i+1}]≤V*. Monotone convergence gives bound even arbitrary history dependence. Fixed maximizing rate attains where finite; otherwise finite rate sequence approaches sup. In strict infinite-rate case each finite first-attempt rate has strict inequality A<V*(1−B), so no adaptive policy with finite rates can attain V* exactly (positive first-step deficit survives bound). Flat case fixed rates all optimal; no assertion that every potentially explosive adaptive policy attains equality.

This establishes full exponential-deadline utility for the GGC class, and optional after-failure adaptive rate choice, as a short corollary of classical renewal algebra and independently auditable global mean-phase classification. No new claim for arbitrary process classes; this result awaits independent review with parent.