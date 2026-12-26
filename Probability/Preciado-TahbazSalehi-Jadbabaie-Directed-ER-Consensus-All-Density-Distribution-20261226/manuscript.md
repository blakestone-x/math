# Directed Erdős–Rényi consensus: exact finite law and complete large-network fluctuations across all communication densities

**Post-audit status (December 26, 2026):** Mathematical proof passed two independent cold checks, [prior-audit.md](prior-audit.md) and [formal-audit.md](formal-audit.md). Frozen pre-status source SHA-256 5780037b08f1147685ed36a0eaa1a73d2eba63d6a3bb2d31f639b37044274d24. Historical candidate wording below describes pre-audit state, superseded for internal mathematical audit only. Prior status provisional, no external peer review or first-priority claim. See [priority review](priority-screen.md).

Candidate, 26 December 2026. V. M. Preciado, A. Tahbaz-Salehi and A. Jadbabaie, *Variance Analysis of Randomized Consensus in Switching Directed Networks*, ACC 2010, arXiv:0910.3883, https://arxiv.org/pdf/0910.3883, section II p2 directly asks for the complete random consensus distribution; section III p2 Eq (3) defines precisely the independent directed ER adjacency and automatic self-loop row normalization used here. Their related general directed network source arXiv:1004.3527 asks the same broad question, but the theorem below is for the homogeneous complete underlying directed ER class of 0910.3883, not arbitrary directed baseline graphs. Their exact first and second moments are prior, not claimed new. We compute a finite-graph exact atomic law with a certified geometric truncation, the limiting empirical influence weight law and CLT in the entire sparse range (including arbitrarily rare links), and the sharp dense Gaussian/compound-Poisson crossover. Prior conventional searches by exact paper, consensus distribution, Poisson/smoothing transform, sparse and CLT terms located the source and adjacent asynchronous/symmetric/Dirichlet product works, not this combined theorem; specialist completeness and first priority remain unresolved. No external approval.

## 1. Model and statements

For n≥2, p∈(0,1], independent across time matrices W=(I+A) normalized by row sums, where A_{ij}, i≠j are independent Bernoulli(p), A_{ii}=0. Write D_i=Σ_{j≠i}A_{ij}; W_{ij}=(1_{i=j}+A_{ij})/(1+D_i). Starting from deterministic opinions v_i, the column process v(t)=W_t...W_1 v converges in finite random time to C_n 1, since with positive probability p^{n(n−1)} one fresh W=J/n has all links. Let d_n be the column of consensus weights so C_n=d_n·v, Σd_{n,i}=1, and X_{n,i}=n d_{n,i}. Write \bar v_n=n^{-1}Σv_i, x_i=v_i−\bar v_n, σ_n²=n^{-1}Σx_i².

**A. Exact finite graph law.** Let M=n(n−1), h=p^M. For 0<p<1 let \mathcal W^- be the finite set of all link realizations except all-links. Give each W its unconditional graph probability w(W)=p^{\#links}(1−p)^{M−\#links}. Then

Law(d_n^T)= h Σ_{k≥0} Σ_{W_1,...,W_k∈\mathcal W^-} [∏_{j=1}^k w(W_j)] δ_{1^T W_k...W_1/n}.

The empty word is uniform. The law has countably many atoms, all rational probability-weight vectors, and this absolutely convergent positive series gives every event probability with omitted mass (1−h)^{K+1} after retaining k≤K. In particular it gives the full consensus value by pushforward under dot product with initial opinions, not just moments. This characterization is not an efficient algorithm uniformly in n,p. The finite stopping-time argument and formula are elementary. For p=1 the law is uniform point mass.

**B. All sparse scales.** Suppose p_n>0 and n p_n→c∈[0,∞). For every fixed m, (X_{n,1},...,X_{n,m}) converges in distribution to independent copies of a nonnegative mean-one law X_c. Its second moment converges, and the empirical random measure n^{-1}Σδ_{X_{n,i}} converges in probability in W_2 (quadratic Wasserstein metric) to Law(X_c).

For c>0 let P_0,P_1,... and N be independent Poisson(c), and X_0',X_1',... independent copies of X_c independent from them. Then X_c is the unique nonnegative mean-one finite-second-moment solution of
 X_c =_d X_0'/(1+P_0) + Σ_{j=1}^N X_j'/(2+P_j).
Equivalently its Laplace transform φ_c is uniquely specified within that class by
 φ_c(s)=E[φ_c(s/(1+P_0))] exp(c[E φ_c(s/(2+P_0))−1]).
For c=0, X_0 is exactly mean-one exponential. Let
 a(c)=(1−e^{-c})/c for c>0, a(0)=1.
Then Var(X_c)=a(c).

For every triangular deterministic bounded opinion array (uniform absolute bound) with σ_n²→σ²≥0,

 sqrt(n)(C_n−\bar v_n) ⇒ N(0,a(c)σ²).

This includes n p_n→0 at any speed: time to consensus may diverge enormously, but its distribution in the eventual consensus limit is governed by the same exponential influence law. No time-uniform interchange with finite-time consensus process is assumed.

**C. Dense and near-full scales.** Suppose n p_n→∞. Then empirical X_{n,i} laws converge to δ_1 in W_2 in probability, and fixed marginal X_{n,1}→1 in L². Write q_n=1−p_n. If p_n<1 eventually and n² q_n→∞ then
 n sqrt(p_n/q_n)(C_n−\bar v_n) ⇒ N(0,σ²),
for the same bounded opinion arrays. If n²q_n→λ∈[0,∞) and the empirical centered opinion law n^{-1}Σδ_{x_i} converges weakly to ν (automatically bounded support; mean zero), then
 n²(C_n−\bar v_n) ⇒ −Σ_{j=1}^{N_λ} Z_j,
where N_λ~Poisson(λ), Z_j iid ν independent of N_λ. When λ=0 no ν limit is needed, and the limit is zero; indeed C_n=\bar v_n with probability→1. This includes exactly p_n=1 subsequences in that zero regime. These statements cover arbitrary sequences via subsequences on the two compactified scale parameters. No unbounded initial opinion array or non-ER graph claim.

## 2. Finite distribution and exact L² contraction

A full-link graph gives W=J/n and after that consensus is an absorbing scalar. The first such matrix has geometric law and is independent of earlier conditioned nonfull graphs; expanding unconditional probabilities of each preceding word gives A. A product of these rational stochastic matrices gives rational weights (probability masses of those atoms need not themselves be rational).

The law of X=n d is exchangeable by simultaneous permutation of labels, has ΣX_i=n and E X_i=1. Splitting off the first graph gives distributional identity X =_d W^T X' with independent X' of same law. Equivalently this is invariant law of mass process M(t+1)=W_{t+1}^T M(t), where M(0) has total mass n; finite time products in either time order have the same law. We will use coupling from deterministic M(0)=1 to independent invariant starting X' through the same matrices. No claim of pathwise equality with forward opinion iterate.

For n fixed write
 a_n=E(1+D_1)^{-1}=[1−(1−p)^n]/(np),
 b_n=(1−a_n)/(n−1), s_n=a_n²+(n−1)b_n².
Each row mean has diagonal a_n, off-diagonal b_n, squared norm s_n. Row squared norm has expectation a_n since all its positive entries equal 1/(1+D). Different rows independent and their mean dot product is
 β_n=2a_nb_n+(n−2)b_n²=(1−s_n)/(n−1).
(The second formula follows also by row and column sums of the mean matrix.) Set θ_n=a_n−β_n. For every sum-zero deterministic vector z,
 E||W^T z||²=θ_n ||z||².
Indeed diagonal terms contribute a_n Σz_i² and off-diagonal β_n Σ_{i≠j}z_i z_j. In particular θ_n≥0, θ_n≤a_n<1 for p>0.

Let V_n=E(X_1−1)². Exchangeability and norm identity, or the direct squared norm calculation for W^T X', give
 V_n = [a_n−s_n]/(1−θ_n).                            (1)
For clarity the same calculation at total n is E||W^T X'||²/n = θ_n E||X'||²/n+nβ_n, and θ_n+nβ_n=a_n+1−s_n, so rearrangement yields (1). Since a_n−s_n=(1−a_n)[a_n−(1−a_n)/(n−1)] and 1−θ_n≥1−a_n, V_n≤1. Exact finite variance of consensus is σ_n² V_n/(n−1): covariance of distinct X_i is −V_n/(n−1) by fixed mass. This is an elementary reduced expression for the prior source variance, not a novelty claim that variance was unknown.

Coupling invariant and all-one starts in mass process gives
 E||M(t)−X^{stat}(t)||²/n=θ_n^t V_n≤θ_n^t,                (2)
because their difference has zero sum, fresh matrices independent, and X^{stat}(t) has the target stationary law. The joint law of both processes is permutation equivariant. Thus each coordinate difference squared has expectation≤θ_n^t (and any fixed finite tuple is controlled by m times that), a key uniform limit interchange.

From (1), since
 V_n=[a_n−(1−a_n)/(n−1)]/[1+(1+a_n−(1−a_n)/(n−1))/(n−1)],
we have V_n→a(c) when np→c<∞ including c=0. If np→∞, a_n→0 so V_n→0. When np→∞ and q=1−p>0, use
 a_n−s_n = (a_n−1/n)−n/(n−1)(a_n−1/n)^2,
 a_n−1/n=(q−q^n)/(np).
Since q^{n−1}→0 and a_n→0, this yields V_n∼q/(np), uniformly along such sequences.

## 3. Fixed positive sparse density: finite depth trees and smoothing transform

Suppose np→c∈(0,∞). For every fixed depth t, trace the mass M_i(t)=Σ_j W_{t,ji} M_j(t−1) backwards to the all-one prior layer. A vertex has self-ancestor and each incoming source as an additional ancestor. Include all currently needed indices simultaneously when tracing a fixed finite set of distinct target vertices through a layer. Given m active targets at that layer (the time-layer graph is fresh), the probability that an active row links to another target is O(m²p); probability some outside row links to at least two target columns is O(n m²p²), both o(1) for bounded m. Outside-row choices among the m target columns otherwise are no target or exactly one. Their counts converge jointly to independent Poisson(c) by the multinomial generating function, since a designated exactly-one probability p(1−p)^{m−1}~c/n. Conditional on that column choice, each of these distinct incoming rows has ancillary row degree over the other n−m−1 outside columns independently Bin(n−m−1,p); their total outgoing degree is 1 plus this number. The selected row labels can be arbitrary distinct outside indices; they need not be globally new across different layers, whose graphs are independent. The active rows, conditional on no off-diagonal within active targets, have independently Bin(n−m,p) outgoing degrees, independent of outside row data. These converge to independent Poisson(c); hence self weight has law 1/(1+P), incoming weight 1/(2+P). With high probability no source index needed twice in one preceding layer; distinct target genealogies remain disjoint there. Bounds suffice uniformly for bounded m and any specified target labels. At each backward layer expected number of needed labels ≤current count ×(1+(n−1)p), so for finitely many layers this count is tight by Markov's inequality. Truncate at any fixed large m, apply the preceding law recursively with fresh layers, then remove cutoff. This proves convergence of the mass at each fixed number of roots jointly to independent copies of the finite-depth weighted branching tree output from leaf values one.

Let \mathcal T_c be the distribution map on nonnegative mean-one L² laws given by the displayed RDE. It preserves mean one:
 E[1/(1+P)]+c E[1/(2+P)]=1,
because E[P/(1+P)]=c E[1/(2+P)] by Poisson size shift. Similarly the expected sum of squared weights is
 E[(1+P)^{-2}]+c E[(2+P)^{-2}]
 =E[(1+P)^{-2}+P/(1+P)^2]=a(c)<1.
Couple any two input laws of equal mean by independent pairs across children with same weight environment; cross centered difference terms vanish, so W_2( \mathcal T_c μ,\mathcal T_c η)^2 ≤a(c) W_2(μ,η)^2. The space of probability laws on [0,∞) with mean one and finite second moment is closed in the complete W_2 space. Banach contraction yields unique fixed point and convergence of finite-depth laws (starting δ_1) in W_2 as depth→∞. Its variance derived by the conditional variance:
 Var(X_c)=a(c) Var(X_c)+Var(sum weights),
 Var(sum weights)=E[(1+P)^-2]−a(c)^2+c E[(2+P)^-2]=a(c)−a(c)^2.
Thus Var(X_c)=a(c). Conditional compound-Poisson factorization gives the stated Laplace equation. Combining fixed-depth convergence with (2) and θ_n→a(c)<1 proves joint fixed marginal convergence to independent X_c.

## 4. Ultra-sparse regime: exponential limit by continuous backward tree

Suppose c_n=np_n→0, p_n>0. For a fixed T>0 trace t_n=⌊T/c_n⌋ layers backwards from m distinct target indices. The active count at each stage is nondecreasing (self parents retained) and its expected terminal size is ≤m(1+c_n)^{t_n}≤me^T, so we may stop on exceeding a fixed large M at probability ≤me^T/M. Conditional on current distinct ≤M active indices, number of directed off-diagonal edges touching them is Bin(O(M n),p_n). Probability of at least two touching edges is O_M(c_n²) by ordered-pair expectation; probability of an edge entirely within active set is O_M(p_n)=O_M(c_n/n). If exactly one touching edge goes from an outside row to an active column, the outside source is distinct from all active labels. Its other row entries off the active set are independent of the touching pattern and the chance any such entry is nonzero is ≤c_n. Hence probability of an incoming edge with ancillary extra row edge is O_M(c_n²). Together bad patterns total O_M(c_n²+c_n/n) per layer; summing t_n layers gives O_{M,T}(c_n+1/n)→0. This uniform per-layer bound is conditional on the active set and previously exposed later layers, since each new layer is independent.

Ignoring these vanishing events, no touching link leaves all coefficients unchanged. An outgoing edge from a given active row to outside occurs with probability c_n(1+o_M(1)) per layer and simply halves that active branch coefficient (self row weight 1/2, no new ancestor relevant to its target). An incoming edge from outside to a given active column has same probability c_n(1+o_M(1)), keeps the active branch's self coefficient unchanged, and adds a separate predecessor branch with half its coefficient (incoming source row has exactly one outgoing edge). These are the only nontrivial transitions. All directions are symmetric by homogeneous law, probabilities uniform in distinct label identities. Thus, with count stopped at M, for time mesh c_n the finitely many active branches evolve by independent rate-one halving marks and independent rate-one births of a half-weight branch while keeping its parent. One formal coupling: at each state of ≤M branches use the limiting independent exponential clocks for one time step, whose no-event or unique-mark probabilities are respectively 1−2m_active c_n+O_M(c_n²) and c_n+O_M(c_n²) per mark; match actual no/unique-mark choices by maximal coupling with failure O_M(c_n²+c_n/n) using the binomial expansion (or the same bound plus o_M(c_n)), and discard multiple-clock steps O_M(c_n²). Across t_n steps total error→0. As n→∞, c_n t_n→T; continuous stopped clocks have no event at T a.s. Remove M by size expectations for both trees; continuous branch count is a nonexplosive Yule process with rate1 per branch and expectation me^T. Independent roots remain independent. Thus mass M_i(t_n) from all-one leaves converges jointly for fixed roots to the sum of weighted leaves at time T of independent continuous trees.

Let Y_T be that sum starting with one root of weight1. To identify the limit as T grows, attach independent Exp(1) variables to all leaves instead of ones. The resulting total has Exp(1) law for every fixed T. Indeed the root's first mark is Exp(2), equally likely halving (child coefficient1/2) or birth (two independent subtrees with coefficients1 and 1/2), and the Laplace transform φ(s)=1/(1+s) satisfies
 [φ(s/2)+φ(s)φ(s/2)]/2=φ(s).
Condition on first event or absence; the constant-in-time transform solves the corresponding integral first-event recursion. Uniqueness follows by truncating the nonexplosive branching tree at a finite number of events and bounding residual expectation of bounded Laplace test by probability of that cutoff; alternatively bounded renewal recursion iteration. This proves stationarity of the exponential law for the continuous branching map, with no assumption of independence of finite-network masses.

Couple ones and independent exponential leaves on the same tree. Conditional on its weights, the difference has mean0 and variance sum of squared weights. A branch's rate-one halving changes this squared total by −3/4 of its squared weight, and its rate-one birth changes it by +1/4, giving expected total e^{−T/2}. For justification, apply the bounded-time martingale generator identity after stopping at M branches, then remove cutoff by integrability using total branch count up to T and weights≤1; the integral equation has unique solution e^{−T/2}. Therefore W_2(Law(Y_T),Exp(1))²≤e^{−T/2}.

Finally expansion of binomial gives a_n=1−(n−1)p_n/2+O(c_n²), β_n=(1−s_n)/(n−1)=O(c_n/n), so (1−θ_n)/c_n→1/2; θ_n^{t_n}→e^{−T/2}. Using (2), finite-T convergence just proved, and then T→∞ gives joint fixed marginal convergence of X to independent exponential variables even if c_n tends zero faster than any inverse polynomial. Formula (1) confirms second moments tend2. No Poisson approximation on total network edge count was required; only bounded traced ancestry.

## 5. Empirical limit, uniform integrability and sparse consensus CLT

Joint two-marginal convergence to independent copies implies, by exchangeability and direct expectation/variance calculation, convergence in probability of empirical averages of any bounded continuous test to the fixed limiting expectation. A countable convergence-determining class gives weak convergence in probability of the empirical law. Since E X_{n,1}²→E X_c² by (1), and X_{n,1}⇒X_c, the family X_{n,1}² is uniformly integrable (nonnegative convergence in distribution plus convergence of expectations); explicitly truncate squared values at threshold, compare expectations, then tails vanish. The empirical second moment similarly converges in probability by bounded truncations and Markov tail bound using exchangeability. This is precisely convergence in W_2 in probability. When np→∞ the mean-square convergence E (X_1−1)²→0 directly proves the δ1 statement, including empirical by Markov. Sparse UI also yields
 P(max_i |X_{n,i}−1|>ε sqrt n)
 ≤ ε^{-2} E[(X_{n,1}−1)² 1{|X_{n,1}−1|>ε sqrt n}]→0.
The union bound over n indices and second-moment tail justify this inequality.

Because X vector exchangeable, its consensus weighted sum has the same law after an independent uniform random permutation of X. Given X, write z_j=X_j−1 (Σz_j=0) and x_i=v_i−\bar v; both rows and columns of array x_i z_j are centered. Conditional variance of n^{-1/2}Σ_i x_i z_{π(i)} is
 [(Σ x_i²)(Σ z_j²)]/[n(n−1)] = (n/(n−1))σ_n² (n^{-1}Σ z_j²)→σ² a(c)
in probability. If σ²=0 the unconditional variance tends0 by (1), proving degeneracy. Otherwise the conditional variance stays nonzero with probability tending1. Apply the classical combinatorial CLT error bound of Bolthausen, *An estimate of the remainder in a combinatorial central limit theorem*, PTRF66 (1984)379–386, DOI10.1007/BF00533704, to array A_{ij}=n^{-1/2}x_i z_j normalized by conditional standard deviation. Its normal CDF error at variance1 is at most C n^{-1}Σ_{ij}|A_{ij}/sd|³. Uniform |x_i|≤C, empirical z² tight, and max |z|/sqrt n→0 imply the bound is o_P(1): before variance division it is at most C (max |z|/sqrt n)(Σ z²/n). So after integrating over X, Slutsky's theorem gives sparse CLT. This uses only second moment convergence of X, not unproved uniform higher moments.

## 6. Dense fluctuation reduction to first graph

Let C^{(1)}=n^{-1}1^T W v, the mean after one graph. Realize C=d·v via independent stationary future X' with d=W^TX'/n, as after splitting first graph in true forward product. The difference C−C^{(1)} is dot product with exchangeable sum-zero vector W^T(X'−1)/n. Its per-coordinate variance is θ_n V_n by contraction, hence
 E|C−C^{(1)}|²=θ_n σ_n² V_n/(n−1).                      (3)
Its conditional mean given W is zero. Since θ_n≤a_n→0 when np→∞, the eventual consensus differs negligibly in L² from this first-step average relative to its own fluctuation scale (or exactly equals at p=1). First-step mean deviation is sum of independent centered row averages:
 C^{(1)}−\bar v = n^{-1}Σ_i (Y_i−E Y_i),
 Y_i=(x_i+Σ_{j≠i} A_{ij} x_j)/(1+D_i).
Expectations sum0 because EW doubly stochastic. Variance of C^{(1)} is σ_n²(a_n−s_n)/(n−1), by subtraction of (3) from total prior variance or using the row independence covariance identity directly. Thus for q>0 and np→∞ it is ∼σ_n² q/(n²p), with the formula still valid at zero variance. If σ²=0 normalized eventual consensus variance→0 in the Gaussian scale.

For σ²>0, verify Lindeberg by fourth moments in dense Gaussian regime n²q→∞. When p≤3/4 (any fixed upper bound <1 suffices), numerator of Y_i equals (1−p)x_i+Σ(A_{ij}−p)x_j. By bounded x_i and independence of centered terms its fourth moment O(1+np+(np)^2)=O((np)^2) as np→∞, because only diagonal fourth and paired second terms survive. Event 1+D_i≥np/2 gives E|Y_i|^4 on it ≤C/(np)^2. Complement probability exp(−C'np) by binomial Chernoff and |Y_i|≤sup|x|; also O((np)^−2). Centering increases fourth bound by at most constant. Sum of these fourth moments over n divided by squared total row variance is O(1/n), since Σ Var Y_i=n² Var(C^{(1)})∼σ² q/p and q bounded below.

When p>3/4, use numerator −Σ_{j≠i}(1−A_{ij})x_j since Σ x=0. Its centered sum has fourth moment O(nq+(nq)^2), and mean term q x_i adds no larger order. On 1+D_i≥n/2 denominator gives bound C[nq+(nq)^2]/n^4. Complement probability exp(−Cn) uniformly for p>3/4, bounded Y_i; under n²q→∞ this is negligible relative to stated polynomial bound. Centering again harmless. Now sum fourth moments over n divided by squared total row variance O(q²) is O(1/(n²q)+1/n)→0 (σ² positive and p≥3/4). Combining the two regimes establishes Lyapunov for arbitrary oscillating dense p_n. Thus n sqrt(p/q)(C^{(1)}−\bar v) has normal limit variance σ², and (3) transfers it to actual C. All estimates concern complete-matrix row sampling, not any quenched geometric neighborhood.

## 7. Near-complete compound-Poisson phase

When n²q→λ<∞, probability some row has at least two omitted links is ≤n binom(n−1,2)q²=O(n³q²)→0. On the complement, a row with no omission has Y_i=0, and a row missing column j has Y_i=−x_j/(n−1). Hence
 n²(C^{(1)}−\bar v)=−[n/(n−1)] Σ_{i≠j}(1−A_{ij}) x_j
on an event of probability→1. The independent rare Bernoulli sum on the right has compound-Poisson limit with Poisson intensity λ and mark law ν: its characteristic function before overall minus sign equals
 ∏_{j=1}^n [1+q(e^{it x_j}−1)]^{n−1}.
Taking complex log using small q near zero, total remainder O(n²q²)→0, and main term (n−1)q Σ_j(e^{it x_j}−1)→λ(∫ e^{it z}ν(dz)−1). This also proves limit zero if λ=0 without any ν convergence. Factor n/(n−1) tends1. By (3) and (1), n⁴ E|C−C^{(1)}|² = O(n²q θ_n)→0, so actual consensus has same limit. If p_n=1 this is exact deterministic. Finally as λ=0 probability all links present at first step→1, proving claimed actual equality with average with high probability. No assertion of Gaussianity at this finite missing-link intensity.

## Scope and prior

Full distributional answer for source's homogeneous complete directed ER matrix model, exact finite countable law (finite first complete-graph time may be impractical) and all n p_n / n²(1−p_n) scale limits for bounded deterministic arrays. Finite first/second moments are credited to source. Related source arXiv:1004.3527 uses nonhomogeneous directed random network probabilities and those are not covered by this theorem. Classical random stochastic-matrix products, invariant Dirichlet laws in some continuous-matrix models, and Bolthausen permutation CLT are prior. The exponential law in ultra-sparse continuous pair-half-transfer model is consistent with known kinetic exchange mechanisms; the new candidate content is its rigorous embedding into the actual simultaneous directed-ER model at arbitrarily small positive p_n, all sparse influence-weight laws and dense crossover. No claim first finding of an exponential exchange equilibrium per se. Conventional searches returned asynchronous DeGroot (different fixed graph asynchronous system), symmetric products convergence-rate work, prior finite variance, and general Dirichlet random stochastic matrix products (different row laws), not this full result. Comprehensive specialist priority still pending. No external publication, no Lean formal verification.
