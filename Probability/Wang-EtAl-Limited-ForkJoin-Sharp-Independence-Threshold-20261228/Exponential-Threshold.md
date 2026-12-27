# Limited fork–join queues with exponential task sizes: exact square-root TV independence threshold and critical idle-count Gaussian law

Research candidate, requiring independent mathematical and priority audits. Same source and model as the parent lattice result; this is a distinct sharp nonlattice regime, not a second named-problem count.

## 1. Source and result

Wang–Harchol-Balter–Jiang–Scheller-Wolf–Srikant, *Delay asymptotics and bounds for multitask parallel jobs*, Queueing Systems 91 (2019), 207–239, DOI https://doi.org/10.1007/s11134-018-09597-5 ; actual journal full text https://www.cs.cmu.edu/~harchol/Papers/QUESTA19.pdf#page=19 . Section 5.4 asks for the critical number of tasks for asymptotic independence and gives exponential-service sufficient scaling below cube-root with logarithmic loss, substantially below the result here. The source's Appendix C proves non-independence in the macroscopic k=Θ(n) regime using queue lengths. We credit these results. Harchol-Balter's 2021 survey DOI10.1007/s11134-020-09684-6 and Schol–Vlasiou–Zwart 2025 DOI10.1007/s11134-025-09937-2 give related context as in the parent lattice manuscript. Direct live repository title, exact DOI and model searches returned no matching theorem, and conventional literature/specialist searches returned the source and the subsequent, distinct common-arrival maximum-wait results. Priority remains provisional; absence of a hit is not definitive.

There are n queues, each serving work at rate one, with jobs arriving as a Poisson process of rate nλ/k and selecting uniform k-subsets of queues. Service requirements of all tasks iid Exp(μ), λ>0, μ>λ, ρ=λ/μ∈(0,1). Let P_(n,k) be the joint stationary workload law of any k queues, Q the usual stationary M/M/1 workload law. Define D_(n,k)=d_TV(P_(n,k),Q^⊗k), with distance in [0,1]. The analogous count-vector law has marginal geometric π_l=(1−ρ)ρ^l, l≥0.

Theorem:
* If k=o(√n), then D_(n,k)→0.
* If k/√n→c∈(0,∞), the idle-count fluctuation, centered by k(1−ρ) and divided by √k, tends in distribution to the centered normal of variance
  ρ(1−ρ)+c² σ²,
  where, for the ordinary M/M/1 count generator L and semigroup P_t,
  σ²=λ∫_0^∞ [π Δ P_t g]^2 dt ∈(0,∞),
  g(l)=1_{l=0}−(1−ρ), (Δf)(l)=f(l+1)−f(l).
  Under product workload law the variance instead is ρ(1−ρ). In particular liminf D_(n,k)>0. A numerical lower bound is the TV distance between the two centered scalar normal laws, by interval tests (their density ratio crosses at two symmetric points). No exact critical TV value is claimed.
* If k/√n→∞, then D_(n,k)→1.

Consequently D_(n,k)→0 if and only if k=o(√n), also for nonconvergent sequences. Each conclusion concerning TV also holds for the count vector (the upper proof is for counts; the idle discriminator is simultaneously available for workloads and counts). The source-problem threshold is therefore genuinely service-law dependent: the parent lattice result is cube-root with exact TV crossover, whereas exponential service gives square-root. This is not a statement about the job-delay maximum above threshold or general nonlattice service.

Write p=k/n (different from the parent lattice note's exact pair inclusion parameter (k−1)/(n−1)). We shall also use m≤k observed queues and project down as needed.

## 2. Count process, stationary construction, and exact workload kernel

Each queue count is the standard M/M/1 process, with birth rate λ and death rate μ when positive. It may be constructed by its marked arrival point process and independent rate-μ potential death clock, decrementing only at positive count. For any finite n the joint count process, allowing simultaneous births at selected sets, has the stationary version obtained by starting from zero at time −T and taking the increasing pathwise limit T→∞ using the same input and death clocks. Each marginal is dominated in law by the stationary M/M/1 and is finite almost surely; every stationary marginal empties in finite time, so the finite joint stationary law is unique by coordinatewise monotone coalescence. The same construction applies to the independent-Bernoulli common-clock model below.

Conditional on the entire arrival and service-completion histories to the observation time, current count l at a queue determines its remaining workload law: zero for l=0, otherwise the sum of l independent Exp(μ) variables. The currently served task's remaining service is exponential by memorylessness, and waiting task services have not been used in determining completed-service history; all these residuals are conditionally independent between queues. This also follows by realizing the future potential death clocks, so the time to serve all l present tasks if no further arrivals occur is the sum of l future exponential gaps. FIFO ensures later arrivals do not change the workload of the l existing tasks. Thus the workload joint distribution is obtained by the tensor product of the count-to-Erlang Markov kernel applied to the count joint law. Conditioning only on the count vector preserves that kernel. This is exact for batch arrivals as the tasks' service sizes are independent even within jobs. Total variation cannot increase under this kernel, while the indicator of zero workload equals the idle count indicator almost surely. It therefore suffices to prove upper bounds with counts and lower bounds using idle indicators.

## 3. Actual uniform fixed-size routing versus a common Bernoulli clock

The approximate model has the same common job clock of rate λ/p, but at each event each observed queue independently receives a task with probability p, independently over events. Its individual arrival rate is exactly λ. We compare stationary count vectors for m observed queues, not the unobserved parts of the network.

For one actual job the selection indicators among the m queues form m draws without replacement from n entries with k ones. Let A_(i−1) count the first i−1 ones. The conditional success probability at draw i is u_i=(k−A_(i−1))/(n−i+1), whereas the independent target is p. If 0<p<1, the conditional Bernoulli KL divergence satisfies
KL(Ber(u_i)||Ber(p)) ≤ (u_i−p)^2/[p(1−p)]
by KL≤chi-square. Also E A_(i−1)=(i−1)p and
Var A_(i−1)=(i−1)p(1−p)(n−i+1)/(n−1)
by exact hypergeometric covariance. The chain rule therefore bounds the routing-vector KL divergence by
Σ_{i=1}^{m} (i−1)/[(n−1)(n−i+1)]
≤ m(m−1)/[2(n−1)(n−m+1)].                       (1)
At p=1 both selection models deterministic and divergence zero. For fixed horizon H, conditional on the common Poisson job times, the routing vectors are independent over events under either model. Integrating the chain rule over their common clock gives joint input KL at most the right side of (1) multiplied by λH/p. Independent death clocks are identical in law and add no divergence. With both models initially empty at −H, applying the count dynamics and Pinsker bounds their terminal TV by the square root of half this KL.

We make the finite-history comparison stationary with an exponential tail uniform in n,k,m,p. For a marginal stationary count N∼π and the corresponding queue started empty at −H, couple with the same arrival and potential-death clocks. They have coalesced once the larger process empties. The time τ_0 for an M/M/1 count to hit zero from l has
P_l(τ_0>H) ≤ a0^l exp(−d0 H)
for any fixed 1<a0<1/ρ with d0=−[λ(a0−1)+μ(a0^(−1)−1)]>0. To see this, the killed count generator applied to a0^l for l≥1 has value at most −d0 a0^l (at l=1 killing at zero only decreases the value). Its killed semigroup satisfies E_l[a0^{N_H};τ_0>H]≤a0^l e^(−d0 H), by the stopped exponential supermartingale or uniformization. Since π(a0^l)<∞, stationary-to-empty comparison costs at most C m e^(−d0 H) by union bound, separately for either model. No independence of starting counts is assumed.

Take H=C0 log n with C0 chosen to make m e^(−d0 H)→0 even for m≤n. When m=o(n), the stationary count-vector distance between actual and Bernoulli models is then bounded by o(1)+O(sqrt(H m²/(nk))) using (1). In particular this distance tends to zero for all three usages below: (i) m=k=O(√n); (ii) k≫√n, p→0 and m=floor(A/p) for fixed A>0, since H m²/(nk)=O(H n/k³)→0; (iii) p bounded below and m=floor(n^(1/3)), since H m²/(nk)=O(H/n^(4/3))→0. For k bounded in (i) the same bound applies, and k=1 is already exactly independent for a single observed queue.

## 4. Conditional common-clock stationary law and weighted two-copy estimate

In the Bernoulli model, conditional on the two-sided common Poisson clock N of rate λ/p, all queue acceptance and potential-death marks are independent across queues. The stationary construction from −∞ makes the queue counts conditionally iid with conditional probability vector q_t=(q_t(l))_{l≥0}, depending only on the clock up to time t. It is not assumed that this random vector is a deterministic equilibrium. The unconditional marginal is π.

Two replicas driven by the common clock but independent acceptance marks have joint generator
L_p^(2)=L_0^(2)+λ p Δ_1 Δ_2,
where L_0^(2)=L acting in each coordinate and summed. Indeed single-coordinate births occur at rate λ(1−p) each, common double births at rate λp, and deaths independently at rate μ when the respective coordinates are positive. This formula holds on the whole state space, including zero counts, as Δ is upward difference. Let Π_p be its stationary law. The replica identity is
E[q_t(i)q_t(j)]=Π_p(i,j).                         (2)

We prove, for all sufficiently small p≥0, a uniform estimate
||Π_p−π⊗π||_V≤C p,                               (3)
for a weight V sufficiently large to control a diagonal sum. Choose a∈(ρ^(−1/2),ρ^(−1)) and put
u(i)=a^i+C1, V(i,j)=u(i)u(j).
Let d=−[λ(a−1)+μ(a^(−1)−1)]>0 and e=λ(a−1). Then L u(i)=−d a^i if i≥1 and L u(0)=e. Choose C1 large so e/(1+C1)≤d/8. For i above a fixed threshold with a^i≥C1, Lu(i)/u(i)≤−d/2, while the ratio everywhere is at most d/8. Consequently L_0^(2)V/V is at most −3d/8 outside a finite square K. Moreover
0≤Δ_1Δ_2 V=(a−1)^2 a^(i+j)≤(a−1)^2 V.
It follows that L_p^(2)V≤−d' V+B 1_K for all sufficiently small p, with d'>0 and B finite independent of p. The generators have uniformly bounded total rates and bounded jump ratios of V. Uniformization, or Dynkin's formula from a finite state and Gronwall, thus gives E_x V(X_t)≤e^(−d't)V(x)+B/d'. One way to justify Dynkin for this unbounded weight is to use bounded-rate jump domination and the uniformly bounded one-jump multiplicative increase: over finite time the needed expectations and integrated generator are finite. Starting at (0,0) and coupling monotonically to the stationary pair by individual empty times, the two-coordinate distribution converges to Π_p; Fatou applied to truncated V yields sup_{p small}Π_p V<∞. No independence between replicas assumed here.

Define the weighted sup norm ||f||_V=sup_{i,j}|f(i,j)|/V(i,j) and dual measure norm ||ν||_V=sup_{||f||_V≤1}|ν f|. The independent two-copy semigroup P_t^(2) has V-uniform exponential ergodicity:
||P_t^(2)f−(π⊗π)f||_V≤C e^(−c t)||f||_V.         (4)
For clarity this uses the classical geometric drift theorem for an irreducible aperiodic countable Markov chain: if QV≤s V+b 1_K for s<1 and finite K, then ||Q^j−1π||_V≤C θ^j for θ<1. See Meyn–Tweedie, *Markov Chains and Stochastic Stability*, 2nd ed., 2009, Ch.16 (V-uniform ergodicity), DOI https://doi.org/10.1017/CBO9780511626630.019 . Here uniformize L_0^(2) at any rate strictly larger than 2(λ+μ) and d'. Its transition matrix is irreducible on Z_≥0² and has a self-loop everywhere; finite K is small, by finite common-length paths with positive probability and self-loops. The displayed drift for p=0 gives the exact hypothesis. Averaging the discrete geometric estimate over a rate-uniformizing Poisson count gives (4). The statement does not assume any uniform mixing over p; only the fixed base p=0 requires (4).

The operator A=λΔ_1Δ_2 is bounded on the V weighted sup space because V(i+1,j)≤a V(i,j), V(i,j+1)≤a V(i,j). The generators L_p^(2) are also bounded operators there, by bounded jump ratios and finite rates. For any f of finite V norm define the centered base resolvent
R f=∫_0^∞[P_t^(2)f−(π⊗π)f]dt
as a norm integral (exponential bound (4)); then ||Rf||_V≤C||f||_V and L_0^(2) Rf=−[f−(π⊗π)f], by integration of the bounded generator derivative and its decaying centered semigroup. Stationarity Π_p L_p^(2)Rf=0 is legitimate, since Π_p V finite and the generator and semigroup bounded on that space (differentiate Π_p P_t^p Rf under the bounded norm derivative). Therefore
(Π_p−π⊗π)f = p Π_p A Rf,
which together with the uniform V moment proves (3).

From (2), and the fact E q_t(l)=π_l, the expected chi-square of the random conditional distribution is
E χ²(q_t,π) = Σ_{l≥0} [Π_p(l,l)−π_l²]/π_l .
Each summand is nonnegative; Tonelli applies. This diagonal series is controlled by (3): the function F(i,j)=1_{i=j}/π_i satisfies F(i,j)≤(1−ρ)^(−1)V(i,j), because ρ^(−l)≤a^(2l). Hence its Π_p and π⊗π integrals are finite, and the identity above equals (Π_p−π⊗π)F. We have proved
E χ²(q_t,π)≤C p.                                 (5)
In particular this is an actual expected chi-square bound, including all count indices, not a pair covariance estimate on finitely many states.

## 5. Subcritical square-root upper bound

Conditional on the common clock, the m count vector law is q_0^⊗m. For any q≪π, KL(q^⊗m||π^⊗m)=m KL(q||π)≤m χ²(q,π). Pinsker followed by Jensen, or convexity plus these two inequalities, gives
d_TV(E q_0^⊗m,π^⊗m)≤√(m Eχ²(q_0,π)/2)≤ C √(m p).
Take m=k, k=o(√n), so m p=k²/n→0. Section 3 transfers this to actual stationary count vectors, and section 2 transfers to actual workload vectors. This improves the exact source exponential-service range from below cube-root to the sharp square-root scale established below.

## 6. A common-clock conditional idle-probability CLT

We prove a stronger scalar statement as p↓0:
(q_0(0)−π_0)/√p ⇒ N(0,σ²),
σ²=λ∫_0^∞ [πΔ P_t g]^2dt,
where π_0=1−ρ, g(l)=1_{l=0}−π_0. Here P_t is the one-coordinate full M/M/1 semigroup.

Given only the common-clock history, between successive clock events q_t evolves by the pure-death generator at rate μ, and at each clock event the conditional law is updated by q_t→q_(t−)(I+pΔ) on functions, since each queue accepts independently with probability p and the acceptance mark has not been observed. Thus on bounded count functions the predictable-compensator form of its evolution is
dq_t f=q_t Lf dt + p q_(t−)Δ f d\widetilde N_t ,
where \widetilde N is the compensated Poisson clock of rate λ/p. This is an identity for the conditional law, not an assumption of equilibrium conditional on job times. It follows by integrating the death-only evolution and actual jump updates; L is the sum of death and λΔ. The common clock has independent future increments relative to its past filtration, and q_(t−) is predictable in it.

For T>0 apply the identity to the time-dependent bounded test P_(−s)g for s∈[−T,0]. The derivative in s cancels the L drift; M/M/1 has a bounded generator on bounded functions. We obtain
q_0 g/√p = q_(−T)P_Tg/√p
 + √p ∫_(−T)^0 q_(s−) ΔP_(−s)g d\widetilde N_s.   (6)

The first term is small in L² uniformly as T→∞. The weighted Cauchy–Schwarz inequality
|(q−π)f|²≤χ²(q,π) π(f²)
and (5) imply E|q_(−T)P_Tg/√p|²≤C π[(P_Tg)^2], since πP_Tg=0. This tends to zero as T→∞: for each count l, P_Tg(l)→0 by the usual finite-empty-time coupling to π (or irreducible M/M/1 convergence), and g bounded gives dominated convergence.

In the stochastic integral, for fixed T replace q_(s−) by π. The L² error is, by predictable compensated Poisson isometry and (5),
λ∫_(−T)^0 E| (q_(s−)−π) ΔP_(−s)g |² ds
≤ C p λ∫_0^T π[(ΔP_tg)^2]dt = O_T(p),
since the test is bounded. The left limits have the same marginal law for deterministic s because the clock has no point at a fixed s almost surely. Thus the random integral's limit is that of the deterministic-integrand Poisson martingale
√p∫_(−T)^0 h(−s) d\widetilde N_s,  h(t)=πΔP_tg.
Its characteristic function is the exponential of
(λ/p)∫_0^T [exp(i z√p h(t))−1−i z√p h(t)]dt,
which tends to −(λ z²/2)∫_0^T h(t)^2 dt by Taylor expansion and bounded h. Hence it converges to the corresponding centered Gaussian.

The variance integral is finite over infinite T. Choose the one-coordinate equilibrium π and couple its count to a queue from l using the same arrivals/deaths as in section 3. The larger initial of l and π counts has exponential empty tail, yielding
|P_tg(l)|≤C e^(−d0 t)(a0^l+π(a0^l))
for 1<a0<1/ρ. Consequently |πΔP_tg|≤C' e^(−d0 t) after summing against π, with a0^(l+1) still summable. (Even a weaker mixing rate with square-integrable h would suffice.) It is positive in squared integral: h(0)=−π_0≠0, since Δg(l)=−1_{l=0}, and h(t) is continuous at zero by the bounded count generator. Thus σ²∈(0,∞). Taking p↓0 in the fixed-T approximation in (6), then T→∞ using the uniform initial L² bound and finiteness of the variance integral, proves the claimed CLT.

The two-sided construction is essential: q_(−T) is the actual stationary conditional probability vector given the earlier common-clock past, and is not replaced by an initially deterministic π. No cumulative Taylor expansion of the random conditional distribution over infinite time is assumed.

## 7. Critical idle-count law and lower bound

Let C_m be the number of idle queues in the Bernoulli conditional-iid model. Given q=q_0(0), C_m is Bin(m,q). By (5), q→π_0 in probability as p→0. When m→∞ and m p→b∈[0,∞),
(C_m−mπ_0)/√m = (C_m−m q)/√m +√(mp) (q−π_0)/√p.
The first term converges to N(0,π_0(1−π_0)), independent asymptotically of the second clock fluctuation: conditional characteristic functions of the centered binomial term converge in probability and in L1 to the deterministic Gaussian characteristic function, by the elementary bounded-variable binomial expansion uniformly for q near π_0. Multiplying them by any bounded characteristic factor of the clock and taking expectations proves joint convergence. By section 6 the second term converges to N(0,b σ²), independently in the limit. Therefore
(C_m−mπ_0)/√m ⇒ N(0,π_0(1−π_0)+bσ²).             (7)
For m=k and k/√n→c∈(0,∞), p=k/n→0 and m p→c². Section 3 transfers this distributional statement to actual counts and therefore actual workloads. In the comparison product law, idle indicators iid Ber(π_0), so the variance limit is simply π_0(1−π_0). The two variances are distinct; for any fixed positive interval radius R their centered Gaussian probabilities of [−R,R] differ strictly. The interval endpoints are continuity sets, hence TV liminf is positive. Maximizing such interval probability difference yields the TV distance between the two scalar centered Gaussians as a lower bound. This argument uses distinct weak limits of a concrete measurable statistic, not inference from covariance alone.

## 8. TV tending to one above the square-root threshold

First let k≫√n with p=k/n→0. Fix A>0 and project onto m=floor(A/p) coordinates; m≤k eventually because k²/n→∞, and m→∞, m p→A. Section 3 gives o(1) actual/Bernoulli discrepancy for these m. Thus (7) holds with b=A. Under independent product, the standardized idle count has variance limit v0=π_0(1−π_0). Under actual it has variance limit v0+Aσ². For any ε>0 choose R such that the first normal assigns probability at least 1−ε to [−R,R]; then choose A large enough so the second assigns probability less than ε. The TV distance of the original k-vector is at least that of the projected idle statistic; taking n→∞ gives liminf at least 1−2ε, and ε arbitrary proves TV→1.

It remains to handle p not small, including p=1. By subsequences suppose p_n→p_*∈(0,1], and take m=floor(n^(1/3))≤k eventually. Section 3 again gives o(1) stationary actual/Bernoulli distance. We claim that q_0^{(p_n)}(0) converges in distribution to an atom-free random variable q_0^{(p_*)}(0). First, continuity in p away from zero follows by approximation with finite-horizon empty initial conditional law. For fixed T couple common Poisson clocks of rates λ/p_n and λ/p_* over [−T,0] by thinning a common rate upper-bound clock so the chance of any discrepancy tends to zero. For each common retained time the Bernoulli acceptances of one queue can be coupled by a shared uniform, and the expected number of disagreed acceptances tends to zero since the expected clock count bounded and p_n→p_*. Couple independent death marks identically. On this common-clock coupling, differences of the finite-horizon conditional idle probabilities in L¹ are at most the expected probability of the coupled one-queue outcomes differing, tending to zero. (Conditional on both coupled clocks, each replica's acceptance/death marks have the correct marginal independent distributions; integrating gives the conditional-law comparison.) The stationary-versus-empty approximation in section 3 bounds the expected difference of the respective idle probabilities by C e^(−d0 T), uniformly in p; choose T→∞. Thus the claimed continuity follows.

For atom-freeness at any fixed p_*∈(0,1], the age A of the last common clock point before zero is Exp(λ/p_*), independent of the shifted earlier common-clock history up to that point (Poisson backward gaps iid). Let r be the conditional count distribution immediately after that last event, determined by that earlier history and the update I+p_*Δ, before the subsequent pure-death period. It is independent of A by the same Poisson backward-gap representation and the shift-covariant stationary construction. The law r has total mass on positive counts at least p_*>0 because the event's Bernoulli addition is independent of the preceding count. Between that event and now no arrivals occur. For every such probability vector r on finite counts, its idle probability at age t>0 is
F_r(t)= Σ_{l≥0}r(l) P(Poisson(μ t)≥l).
For l≥1 the displayed Poisson tail is continuous and strictly increasing on (0,∞); there is positive mass on some finite l≥1. The mixture is continuous by bounded convergence and strictly increasing. Conditional on r, F_r(A) is atom-free since A continuous and independent. Thus q_0^{(p_*)}(0)=F_r(A) is atom-free. This even covers p_*=1, since each common job is accepted with certainty and independent death processes remain.

In the conditional-iid Bernoulli model, C_m/m−q_0^{(p_n)}(0)→0 in probability by binomial variance ≤1/(4m). Hence the actual empirical idle fraction converges weakly to the atom-free law above. Under product it converges in probability to π_0. For ε>0 choose a sufficiently small fixed interval around π_0 having limiting actual probability <ε (atom-freeness and continuity of probability from above), with endpoints continuity points. The product probability tends to one. Thus liminf TV≥1−ε, and TV→1. Combining the p→0 and p bounded-below subsequences proves the above-threshold claim for general k≫√n. Critical positive subsequences similarly show the necessary part of the theorem for arbitrary oscillating k.

## 9. Scope and dependencies

The independent workload comparison may still approximate the job maximum in some regimes where the *whole vector* TV does not; we make no contrary inference. The observation at a job arrival has the same prearrival stationary workload law by PASTA and independent uniform k-subset selection, so the upper result also transfers to job-delay maximum laws after adding new independent task services. Not claimed: exact critical TV value, general positive-density nonexponential square-root threshold, extension to correlated service requirements, time-dependent rates, or non-Poisson job clocks.

Classical ingredients used and credited are M/M/1 memorylessness and geometric stationarity, Poisson thinning and independent death-clock construction, hypergeometric covariance and information chain rule, Meyn–Tweedie V-uniform geometric drift theorem, bounded-generator resolvent, compensated Poisson martingale isometry and characteristic exponent, binomial CLT. The proposed source-specific contribution is the combination of the exact hypergeometric/Bernoulli information approximation, the weighted two-replica diagonal estimate, the conditional common-clock idle-probability CLT, and projected tests yielding the complete sharp exponential-service threshold. Independent source and mathematical audits are required before any public claim.