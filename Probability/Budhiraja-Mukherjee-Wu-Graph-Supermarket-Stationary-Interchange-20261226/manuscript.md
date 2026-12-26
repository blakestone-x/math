# Topology-independent large-scale mixing for bounded-choice shortest queues, and stationary graph-supermarket interchange

Research manuscript, 26 December 2026. Independently internally audited. Mathematical priority unresolved; no external acceptance claimed.

## Source question and precise scope

A. Budhiraja, D. Mukherjee and R. Wu, *Supermarket model on graphs*, Ann. Appl. Probab. 29 (2019), 1740–1777, DOI 10.1214/18-AAP1437, arXiv:1712.07607. Section 4 conjectures that the stationary occupancy measures of the more general graph sequences treated in Theorems 2.1–2.4 converge to the point mass at the classical supermarket fixed point, i.e. that large-system and long-time limits can be interchanged. Their process has independent rate-λ Poisson arrivals at every vertex, each job choosing its shortest queue among its own vertex and d−1 distinct uniformly sampled neighbors, and unit-rate independent exponential services. Here 0<λ<1 and d≥2 fixed. Their finite-time results apply to deterministic degree-regularity Condition 1 (minimum degree tending to infinity and maximum imbalance of the sum of inverse neighbor degrees tending to zero), ER graphs with Np_N→∞ annealed, and ER graphs with Np_N/log N→∞ almost surely quenched. The proofs cover directed analogues in Remarks 4 and 7. 

For degrees <d−1, choose a shortest queue among the origin and all its neighbors, or assign directly to the origin. These are particular legitimate choices of the paper's unspecified low-degree fallback. We do not claim arbitrary state-dependent fallback assignments satisfy stationary convergence or even stability. In the two deterministic/quenched high-degree regimes the fallback is eventually irrelevant. The annealed sparse regime is solved for the stated natural fallback, which is compatible with the original finite-time theorem. Ties are uniform independently, implemented by independent random orders on candidate sets.

## Theorem 1 (uniform large-scale coupling)

Let N servers have independent rate-one service clocks, a finite collection of independent Poisson arrival processes with rates a_A≥0 indexed by nonempty candidate sets A⊂{1,…,N} of cardinality at most d. At each type-A arrival, choose a shortest queue in A, using independent uniform tie-breaking. Identical candidate sets can be merged by superposition. Suppose there exist weights p_Ai≥0 on A with Σ_{i∈A}p_Ai=1 and

ρ_i=Σ_{A∋i}a_A p_Ai≤ρ<1  for every i,

for a common ρ independent of N. No bound on maximum candidate arrival incidence is assumed. In particular Σ_A a_A=Σ_i ρ_i≤Nρ. Define r_i=Σ_{A∋i}a_A and Σ_i r_i≤dρN.

The chain has a unique stationary probability π_N on its countable state space. In a coupling with stationary upper chain X^+ and lower chain X^- started empty,
X^-(t)≤X^+(t) coordinatewise for all t≥0, and

sup_{N, admissible arrival systems} E[Σ_i(X_i^+(t)−X_i^-(t))/N] →0  (t→∞).

Consequently the empirical queue-length tail vector q_j(x)=N^{-1}Σ_i 1{x_i≥j}, j≥1, has Wasserstein-1 distance in ℓ1 between its time-t law from empty and its stationary law tending to zero uniformly over all such systems. No total-variation mixing for the full N-coordinate distribution is asserted.

Proof.

### A. Uniform stationary tail moment and stability
Choose θ>0 with ρe^θ<1 and let V(x)=Σ_i exp(θ x_i). A type-A arrival contributes exactly (e^θ−1) exp(θ min_{i∈A}x_i), regardless of ties. By comparison to the fixed fractional routing,
Σ_A a_A exp(θ min_{i∈A}x_i) ≤ Σ_i ρ_i exp(θ x_i) ≤ ρ V(x).
Services contribute −(1−e^{−θ}) Σ_{i:x_i>0} exp(θx_i). Therefore the generator satisfies
L V(x)≤−cV(x)+bN,
b=1−e^{−θ}, c=b−ρ(e^θ−1)=(e^θ−1)(e^{−θ}−ρ)>0.

For finite N the total event rate is bounded by N(ρ+1), so the chain is nonexplosive. For any finite time, the total arrivals are Poisson and V(X(t))≤V(X(0))e^{θ A(t)}; this bound justifies the ordinary integrated generator formula from each deterministic initial state by truncation and dominated convergence (also |LV|≤constant_N V). Gronwall gives E_0 V(X(t))≤N e^{−ct}+(bN/c)(1−e^{−ct})≤BN, where B=max(1,b/c). For each fixed N, all sublevel sets of V are finite, hence the Cesàro occupation laws from empty are tight. A subsequential limit is stationary: for any fixed s and bounded f the difference of the time averages of f and P_s f is bounded by 2s||f||_∞/T, and tight convergence on countable discrete space is total variation, allowing passage for both functions. Fatou gives E_π V≤BN.

From any state, no arrivals and sufficiently many service marks in finite time have positive probability, reaching empty. States reachable from empty form a closed irreducible communicating class; its invariant probability constructed from the empty start gives positive recurrence (standard countable-chain theorem, or uniformize with an extra positive holding probability). States outside the class cannot carry an invariant probability: any stationary probability giving positive mass to such a state would have strictly positive inflow into the closed class in some fixed time, violating stationarity of its total mass. Thus π_N is unique. By holding and the standard irreducible positive recurrent chain limit theorem, the law from every state in the class converges in total variation to π_N. In fact every initial finite state hits that class almost surely: the drift bound yields a uniform-in-time bound on E_xV(X(t)); hence its occupation averages are tight and any subsequential Cesàro limit must be π_N, whence the time-averaged class probabilities converge to one, and these probabilities themselves are nondecreasing because the class is closed. This proves total-variation convergence for every finite initial state by conditioning on the hitting time.

### B. Ordered coupling and discrepancy
Use common arrival times, candidate marks, random tie ranking on every candidate set, and service clocks. If x≤y, an arrival assigned to i in x can only violate order if x_i=y_i and the arrival in y chooses j≠i. This is impossible: x_i=min_A x, all y_k≥x_k≥x_i=y_i, and if a j wins in y at equality then x_j=y_j=x_i and j had higher priority than i in x as well. Thus arrivals preserve order. A simultaneous service mark also preserves order coordinatewise. The upper marginal remains stationary. 

Write D(t)=Σ_i(X_i^+(t)−X_i^-(t)). Every arrival adds one to both total queue lengths, so D unchanged. Services reduce D by one only when a lower queue is empty but its upper counterpart is positive, and otherwise leave D unchanged. Therefore D≥0 is pathwise nonincreasing and decomposes into its initial value minus the count of these discrepancy-removing services.

### C. Clearing window
Fix integer K≥1 and L>0. At each integer time m let i be good if X_i^+(m)≤K and r_i≤L. Conditional on the entire coupled past up to m, the event that no arrival candidate containing i occurs in (m,m+1] and at least K marks of its service clock occur there has probability
p_i=e^{−r_i} P(Poisson(1)≥K)≥p=e^{−L} P(Poisson(1)≥K)>0.
On this event neither queue i gets an arrival, both empty by m+1, and precisely X_i^+(m)−X_i^-(m) discrepancy-removing service marks occur at i. These marked counts at different i are disjoint even though clearing events can be correlated. Hence by linearity of conditional expectation and global nonincrease,
E[D(m+1)|past]≤D(m)−pΣ_{i good}(X_i^+(m)−X_i^-(m)).

Bad vertices with X_i^+(m)>K contribute at most Σ_i X_i^+(m)1{X_i^+(m)>K}. For x≥0, x≤M_θ exp(θx/2), where M_θ=2/(eθ). Hence x1{x>K}≤M_θ e^{−θK/2} e^{θx}. The average expected bad high-queue contribution is at most B M_θ e^{−θK/2}. Bad vertices with X_i^+≤K have r_i>L and each contributes at most K. Their count is at most (Σ_i r_i)/L≤dρN/L. Thus for ε(K,L)=BM_θ e^{−θK/2}+Kdρ/L and u_m=E D(m)/N,
u_{m+1}≤(1−p)u_m+pε(K,L).
The initial u_0≤BM'θ where M'θ=1/(eθ), since x≤M'θ e^{θx}. As a result
u_m≤BM'θ(1−p)^m+ε(K,L).
Given ε>0 select K large then L large so ε(K,L)<ε/2, then m large to make the first term <ε/2. Constants depend only on ρ,d and ε, not N, graph or rates. Real t follows by D nonincrease. This proves the coupling theorem.

For any ordered x≤y the empirical tails are ordered and
||q(y)−q(x)||_{ℓ1}=Σ_{j≥1}(q_j(y)−q_j(x))=(Σ_i(y_i−x_i))/N,
by the integer tail-sum identity. This gives the Wasserstein conclusion.

## Theorem 2 (source graph-supermarket stationary limit)

For the origin-including graph model above, the static routing sending every arrival to its origin has load λ at each server. Thus Theorem 1 applies uniformly to every finite deterministic or realized random graph with ρ=λ. For ER this remains valid conditional on the graph. Write π_N^G for the stationary queue law and q^N(∞) for its occupancy tails; write q^N(t) for the empty-start process. Source Theorems 2.1–2.4 give finite-time weak convergence to the deterministic vector q(t), initially empty, satisfying
q'_j=λ(q_{j−1}^d−q_j^d)−q_j+q_{j+1}, q_0=1, j≥1.
This includes the source theorem's directed analogues. If desired, annealed global occupancy convergence follows directly from source Theorem 2.3(ii): by vertex exchangeability and its one- and two-coordinate propagation of chaos, each q_j^N(t) has expectation→q_j(t) and variance→0.

The equilibrium is q*_0=1 and q*_j=λ^{(d^j−1)/(d−1)}, j≥1. For clarity the empty-start q(t) tends to q* in ℓ1. The ODE field is Lipschitz on [0,1]^N in the sup norm after coordinatewise clamping to [0,1], cooperative (off-diagonal terms nondecreasing), and its solutions preserve coordinatewise order. A direct comparison proof: for two solutions, the positive part of each coordinate difference is bounded by a uniform Lipschitz constant times the integral of the supremum of the positive coordinate differences, after dropping its nonpositive own-coordinate term; apply Gronwall. Since q* is stationary and the zero vector ≤q*, and the source ODE solution is nonnegative, q(t)≤q*. Order plus the semigroup property give q(t+h)≥q(t), because q(h)≥q(0). Coordinatewise monotone limit q̄≤q* exists, and dominated convergence with summable q* gives ℓ1 convergence. Continuity of each coordinate's right-hand side implies q'_j(t) converges to F_j(q̄), necessarily zero because q_j(t) converges. The stationary relation implies q_{j+1}−λq_j^d=q_j−λq_{j−1}^d is constant in j; since q̄_j→0, this constant is zero, yielding q̄=q*.

Upgrade finite-time convergence of q^N(t) to convergence in expected ℓ1. The moment bound from A implies uniformly in N and t
E Σ_{j>J} q_j^N(t)=E[N^{-1}Σ_i (X_i(t)−J)_+]≤BM_θ e^{−θJ/2},
using (x−J)_+≤x1{x>J}. This bound holds for every graph realization, hence conditional and annealed. Finite-dimensional convergence in probability (to deterministic q(t)) of bounded coordinates implies expected finite-dimensional ℓ1 convergence. Truncate the tails using the bound and summability of q(t)≤q*. Therefore E||q^N(t)−q(t)||_1→0 for fixed t in every stated source regime, annealed or almost surely quenched respectively.

Now triangle inequality:
E||q^N(∞)−q*||_1
≤ E||q^N(∞)−q^N(t)||_1+ E||q^N(t)−q(t)||_1+||q(t)−q*||_1.
The first term tends uniformly to zero as t→∞ by Theorem 1. Send N→∞ at fixed t, and then t→∞. This proves expected ℓ1 convergence and hence stationary convergence in probability, stronger than the source's weak limit. Exact source scopes: deterministic Condition 1; annealed ER Np_N→∞ with natural low-degree fallback; a.s. quenched ER Np_N/log N→∞; corresponding directed versions insofar as source finite-time theorem holds. The mixture of finite-N stationary graph laws is also exactly the time limit of the annealed process from empty by bounded convergence over the fixed-N graph law. This proves the stated interchange of limits. The uniform estimate further implies that any deterministic t_N→∞ can replace stationarity in all these convergence assertions.

## Prior-art and originality limits (checked 2026-12-26)

1. Original source and its direct §4 conjecture verified at https://arxiv.org/pdf/1712.07607 (PDF p28–29; Theorems 2.1–2.4 and Remarks 4/7). This paper supplies the entire finite-time mean-field argument; not claimed here.
2. D. Rutten and D. Mukherjee, *Load balancing under strict compatibility constraints*, Mathematics of Operations Research, DOI and model available at https://par.nsf.gov/servlets/purl/10323989, proves stationary mean-field interchange for a different bipartite task-server sampling model under proportional sparsity and subcriticality, with feasible fractional routing (Definition 2, Theorem 1). Its stability ideas are antecedents to our drift. This model chooses d random compatible servers for each dispatcher, without a mandatory origin. Its proportional-sparsity assumption is an additional global-distribution condition not met by arbitrary sequences of disjoint growing cliques, allowed by source Condition 1.
3. D. Rutten and D. Mukherjee, arXiv:2301.03493, https://arxiv.org/pdf/2301.03493, directly builds on BMW 2019 (Remark 3.14) in a bipartite compatibility model and proves N-independent large-scale mixing (Theorem 3.10), stochastic monotonicity coupling (Proposition 3.11), and stationary mean-field under graph parameters φ(G) and γ(G) tending to zero. Its uniform mixing assumption (2.1) bounds the maximum load under uniform random routing by a constant <1; the authors explicitly distinguish the more flexible fractional routing condition (2.2). Its mixing mechanism is a known precedent, and the bare idea of swapping long-time and finite-time limits is not novel. Our claim is the precise direct comparison: bounded candidate cardinality and a feasible fractional routing suffice, *without any maximum candidate incidence bound*. The original mandatory-origin graph model fits this stronger assumption automatically even on sparse ER with arbitrary slowly diverging average degree. The related 2023 theorem may cover important overlapping regular/bipartite cases, which must not be advertised as wholly novel. For unbounded max incidence systems, it is not formally a black-box consequence of its stated hypotheses.
4. M. Bramson, *Stability of join the shortest queue networks*, Ann. Appl. Probab. 21 (2011), DOI 10.1214/10-AAP726, Corollary 1.1 and Theorem 1.3, establishes broad subcritical JSQ stability and uniform marginal-tail estimates under general network/service assumptions. These are antecedents to our stability and tail arguments; our specific topology-independent ordered discrepancy bound and interchange are the distinct scope.
5. Conventional web searches of exact paper titles, author combinations with stationary interchange and sparse ER, and source identifier found source and these related papers, but no exact direct resolution in this model. Specialist prior art has not been exhaustively checked; priority remains provisional.

## A counterexample for arbitrary low-degree fallback

Proposition. Fix d≥3 and 0<λ<1. Take k≥max(d−1,2) with kλ>1. Let G_N=G(N,p_N) with p_N=log(log N)/N (N sufficiently large). Use normal origin-including uniform-neighbor JSQ(d) for vertices of degree at least d−1. At each degree-one vertex route every arrival to its unique neighbor; for other low-degree vertices use origin routing. This fallback respects local compatibility and is one of the arbitrary low-degree assignments allowed by the source. With probability tending to one, the resulting N-server process has no stationary probability.

Proof. Consider isolated components isomorphic to the star K_{1,k}. For k≥2 its center is unique. For each (k+1)-vertex set S and designated center c∈S, let I_{S,c}=1 if precisely the k star edges appear internally, all other internal edges are absent, and all edges from S to its complement are absent. Write h=k+1, p=p_N. Each such event has probability a=p^k(1−p)^{binom(h,2)−k+h(N−h)}. The count Z=Σ I has mean h binom(N,h)a∼(N/k!) (loglog N)^k exp(−h loglog N)→∞. Distinct overlapping events cannot both occur, since they would specify two different isolated connected components with shared vertices or incompatible centers on the same vertex set. Distinct disjoint events have joint probability a²(1−p)^{−h²}, because h² inter-set absent edges appear twice in the product. Thus Var Z≤EZ+(EZ)^2[(1−p)^{−h²}−1], yielding P(Z=0)→0 by Chebyshev.

On each such component every leaf has degree one <d−1, so all leaf arrivals are forced to the center. Their superposition A(t) is Poisson of rate kλ>1, independent of the center's potential service clock S(t) of rate one. Regardless of the center's own JSQ choices, the center queue X_c(t)≥X_c(0)+A(t)−S(t); by Poisson strong laws, liminf X_c(t)/t≥kλ−1>0 almost surely from any finite initial state. This contradicts any stationary probability (its finite-valued coordinate law would be time-invariant despite divergence to infinity).

Consequences. The published §4 conjecture is true for the natural shortest-queue model including its origin at every vertex, as established by the main proof, and deterministic/quenched high-degree theorem scopes have eventually no fallback. The source's literal low-degree assignment flexibility makes a universal all-fallback stationary conjecture false in the annealed slow-ER regime. For d=2 the bad-degree vertices are isolated and this specific obstruction does not apply. No broad novelty claim.


## Boundaries
No growing d, heavy traffic λ→1, arbitrary adversarial low-degree fallback, delayed/nonexponential service, full-vector total-variation uniform mixing, optimal rate, or hardware performance claims. The theorem only requires graph-independent *average* queue discrepancy decay, not exact coupling in N-independent time. 
