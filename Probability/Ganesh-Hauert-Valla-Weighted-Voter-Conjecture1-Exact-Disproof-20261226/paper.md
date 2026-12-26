# The weighted voter best-of-n error conjecture: exact disproof, fast elimination law, and finite-rate rare-founder phase

Mathematical manuscript; independently cold-audited twice internally on December 26, 2026. The proof and source scope passed those audits; mathematical priority and external peer review remain unconfirmed. Primary source: A. Ganesh, S. Hauert, E. Valla, *Consensus in the weighted voter model with noise-free and noisy observations*, Swarm Intelligence 19 (2025), 173–214, DOI 10.1007/s11721-025-00248-z, https://pmc.ncbi.nlm.nih.gov/articles/PMC12327191/, §2.1 Corollary 1 and Conjecture 1. This source asks an unconditional upper bound for the best-of-n, noise-free weighted voter model on connected regular graphs. We disprove it even on K_3 and derive the corrected law in its intended time-scale-separation regime, together with a distinct fixed-rate multi-resident rare-founder limit. The source's separate noisy Conjecture 2 has a directly matching prior candidate, *Initialisation-dependent fixation in noisy weighted voter models: a resolution of Conjecture 2 of Ganesh, Hauert and Valla*, aiXiv:2610.02977, Zenodo 10.5281/zenodo.23687032 (October 2026), and is not addressed or claimed here. Exact source DOI and author-title live repository searches returned no match at selection and freeze. Conventional specific searches for Conjecture 1, best-of-n Pólya allocation and rare-founder mixed-resident phase returned the original source and related classical Moran/branching-process work, but no direct matching Conjecture 1 result. The priority check is provisional, not a certification. Classical Pólya urn, replicator ODE, branching approximations and two-type gambler's ruin are credited prior mechanisms; the particular source correction and phase limits are the candidate contributions.

## 1. Source model and statements

There are N agents, each carrying one of k opinions. At a vertex of type i, an independent exponential clock of rate λ_i rings; the agent then copies a uniformly chosen graph neighbor, possibly of the same opinion. Rates satisfy 1=λ_1<λ_2<...<λ_k, so type 1 is the best. An update that does not change type has no effect on the Markov state. On the complete graph, for i≠j and current counts n=(n_1,...,n_k), the transition n→n−e_i+e_j has rate
q_{ij}(n)=λ_i n_i n_j/(N−1).
The source first gives the two-opinion error for N−a initially holding second-best, namely
e_N(a)= (λ^{N−a}−1)/(λ^N−1)
= (λ^{-a}−λ^{-N})/(1−λ^{-N}), λ=λ_2.
The formula follows from the constant up/down ratio, and holds on every connected regular graph by symmetric cut counts. Its Corollary 1 extends an upper bound e_N(N_1) to all worse opinions. That valid bound is not disputed.

Conjecture 1 asserts, in the setting of Corollary 1 with initial positive counts N_i,
P(error)≤ (λ_2^{N N_2/(N_1+N_2)}−1)/(λ_2^N−1)
= e_N(N N_1/(N_1+N_2)).
The source motivation freezes original holders of the top two opinions until all inferior opinions disappear, uses their initial ratio to assign an expected final population of each, and substitutes that expectation into the two-opinion error formula. We show this reverses the convexity inequality precisely in the intended fast regime.

**Theorem A (disproof).** At N=k=3, one initial agent each, K_3, rates (1,2,3), the true error is 34/91, strictly greater than the conjectured (2√2−1)/7. More generally fix N, top counts a,b≥1 and m=N−a−b≥1. On K_N suppose all inferior rates λ_i, i≥3, tend to infinity with their minimum R→∞ (relative speeds arbitrary). Then
P(error)→E[e_N(a+K)],
where K has the beta-binomial law
P(K=j)=binom(m,j)(a)_j(b)_{m−j}/(a+b)_m, 0≤j≤m.
Here (c)_j=c(c+1)...(c+j−1), (c)_0=1. The limit is strictly greater than e_N(Na/(a+b)), for every such fixed N,a,b,λ>1.

For δ_N=λ(N−1)H_m/R, where H_m=Σ_{l=1}^m 1/l, writing E_N^*=E e_N(a+K), the finite fast-rate error satisfies
(1−δ_N)E_N^*≤P(error)≤E_N^*+δ_N
(the lower bound need only be useful when δ_N<1). In particular the absolute difference is ≤δ_N. For fixed positive integer a,b and fixed λ>1, as N→∞,
E_N^*∼ Γ(a+b)/[Γ(b)(λ−1)^a] N^{-a}.
Thus the conjecture's exponential-small error is replaced by a polynomial error in its own idealized fast limit. The polynomial equivalent holds in the simultaneous finite-process regime R/(N^{a+1}log N)→∞, and its polynomial lower bound holds already when R/(Nlog N)→∞. No claim is made that either sufficient rate scale is optimal.

**Theorem B (fixed rates and mixed residents).** Fix finitely many distinct rates 0<λ_1<...<λ_k (normalization λ_1=1 is immaterial). For some 1≤r<k let the top r types have fixed founder counts a_i≥1, whereas each of the remaining types j>r has initial fraction n_j/N→β_j>0, Σ_{j>r}β_j=1. Define
s_i = [1+λ_i Σ_{j>r} β_j/(λ_j−λ_i)]^{-1}, i≤r.
Then the limiting chance that type i≤r wins is
[∏_{h<i}(1−s_h)^{a_h}][1−(1−s_i)^{a_i}].
The best resident type r+1 wins in the limit with probability ∏_{h≤r}(1−s_h)^{a_h}; all other resident winning probabilities vanish. For one bulk inferior type of rate R with fixed a,b top founders, the actual limiting best fixation probability at fixed R>λ is 1−R^{-a} when λ_1=1. Thus even fixed inferior rates give a nonvanishing failure chance despite the conjectured error tending to zero. The different fast-rate and fixed-rate limits must not be interchanged.

**Theorem C (fixed regular graph fast phase).** On any fixed finite connected d-regular graph, with three types of rates (1,λ,R), fixed nonempty seed sets for types 1,2 and all remaining sites initially of type3, the limiting error as R→∞ equals E[e_N(J_G)], where J_G is the type1 population produced by two-color Richardson infection from both seed sets, with both colors permanently occupying first-infected vertices and infection along every settled-to-unsettled edge at equal rate. Equivalently use independent Exp(1) undirected edge first-passage lengths and assign each vertex to its closest seed set in this random metric (ties almost surely absent outside seeds). This replaces the conjectured allocation by an exact geometry-dependent law.

## 2. Exact finite counterexample

On K_3 at state (1,1,1), use rate parameters (1,2,3). All six distinct-type changes have relative rates λ_i because their common denominator 2 cancels. The total relative rate is 12. Either departure of type1 extinguishes it and leads to zero type1 fixation probability. Each other first jump removes one type and leaves an exact two-type model. If type2 copies type1, relative rate 2, the state is two type1 against one type3 and type1 fixation is (1−3^{-2})/(1−3^{-3})=12/13. If type2 copies type3, relative rate 2, one type1 against two type3 yields 9/13. If type3 copies type1, relative rate 3, two type1 against one type2 yields 6/7. If type3 copies type2, relative rate 3, one type1 against two type2 yields 4/7. Therefore
P(type1 wins)=[2(12/13)+2(9/13)+3(6/7)+3(4/7)]/12=57/91.
The exact error 34/91 exceeds (2√2−1)/7 because the comparison is equivalent to 47/13>2√2, and 47²>8·13². K_3 is connected and 2-regular, and every count is positive, so this is a literal admissible counterexample without a limiting or degenerate rate.

## 3. Actual fast phase on complete graphs

Call a vertex settled when its opinion is 1 or 2. Consider the auxiliary process in which every settled vertex remains frozen, while all inferior vertices continue their actual update rules. A settled vertex never becomes inferior; when there are h settled vertices (a_h of type1, b_h of type2), conditional on any inferior site updating and copying a settled site, its copied type is 1 with probability a_h/h, 2 otherwise. This holds regardless of inferior type, other inferior updates and the choice of the updating site, since the copying neighbor is uniform on K_N. The site is not itself settled, so every settled site is an admissible neighbor. The total infection rate of new settled sites is
h/(N−1) Σ_{i≥3} λ_i n_i ≥ R h(N−h)/(N−1).
This remains true while other inferior updates occur. Using standard thinning of Poisson clocks or the killed finite-state generator, the conditional tail of the next settlement waiting time is bounded by exp(−R h(N−h)t/(N−1)), uniformly in the current state. Hence all sites settle after m infections almost surely and the expected waiting time at stage h is at most (N−1)/(R h(N−h)).

One can construct this process by first selecting each inferior update's time and updating site, then whether its copied site is settled or inferior, then which site it copies. Conditional on copying settled, its color choice can instead be a fresh independent uniform mark selecting from the h settled positions (by any deterministic enumeration), equivalently a Bernoulli with success a_h/h. The sequence of type1/type2 counts thus evolves exactly as the ordinary two-color Pólya urn, initial counts a,b, with one ball added per infection. The counts and type changes of inferior sites, infection times and which sites settle depend on which sites are settled, but never on the colors assigned to settled sites, since those sites are frozen and only the event of copying a settled site matters to their removal from the inferior population. This yields an equivalent generation in which the color sequence, with independent Pólya marks, is independent of the settlement times and locations. Interleaved inferior changes, even at different diverging rates, do not alter this conclusion.

The probability of any given ordered color sequence with j type1 assignments is (a)_j(b)_{m−j}/(a+b)_m, by multiplying the sequential conditional probabilities. Summing over binom(m,j) sequences yields K's beta-binomial distribution. Its mean is ma/(a+b), either by the usual urn martingale a_h/h or by the beta mixture (verified from the beta integral). Its distribution is nondegenerate when m≥1, since all assignments type1 or all type2 have strictly positive probability.

For coupling with the actual finite-rate walk, independently run potential update clocks of rate λ at each site, to be used only once it is settled, accepting all such ticks for type2 and the fraction 1/λ for type1. These dominate the genuine top-type rates. Before the first such tick at a settled site the actual walk and frozen process coincide when driven by the same inferior clocks and marks. Conditional on the frozen path, probability of at least one dominating tick during the frozen fast phase is
1−exp(−λ∫ h(t)dt)≤λ∫ h(t)dt.
Only the total number settled, not their colors, enters this expression. The expected right side, conditional on the Pólya color sequence (which is independent of settlement times), is bounded by
λ Σ_{h=a+b}^{N−1} h (N−1)/[R h(N−h)]
=λ(N−1)H_m/R=δ_N.
This uses genuine state-changing clock rates for inferior infection and includes even the harmless top same-type ticks in the domination event. Conditional on no dominating tick, at the final settlement time the actual process has exactly the frozen counts and no more inferior types. The future actual law is the two-type law by the strong Markov property. For precision, construct independent top clocks on the frozen and original coupled paths until the settlement or first top tick, and fresh Markov continuation after settlement. The event of no tick is history up to that stopping time, so future error probability on it is e_N(a+K). The ideal frozen-then-two-type process can be given the same continuation on this success event. Conditional color-sequence failure probability ≤δ_N gives
P(actual error)≥E[1_success e_N(a+K)]≥(1−δ_N)E_N^*.
The absolute coupling error is at most δ_N. These are the stated bounds.

At fixed N this establishes the exact fast limit. For real x∈[0,N], e_N(x)=(λ^{-x}−λ^{-N})/(1−λ^{-N}) is strictly convex when λ>1. Since a+K is nonconstant and E(a+K)=a+ma/(a+b)=Na/(a+b), Jensen gives the *strict reverse* of the conjectured inequality in the limiting regime. Since the gap is positive at every fixed N, the finite process also violates it for all sufficiently large R (uniformly over arbitrary relative inferior speeds).

## 4. Correct fast-regime polynomial error

Keep a,b,λ fixed, N→∞, m=N−a−b. For fixed j≥0, the explicit integer beta-binomial formula gives
m^a P(K=j)→Γ(a+b)/Γ(b) · (a)_j/j!.
Indeed
P(K=j)= [(a+b−1)!/((a−1)!(b−1)!)] · [(j+a−1)!/j!] · [(m−j+b−1)!/(m−j)!] · [m!/(m+a+b−1)!].
The factorial ratios also give the uniform bound m^a P(K=j)≤C(a,b)(j+1)^{a−1}, for every 0≤j≤m, m≥1. To see it, the second rising factorial in the display is ≤(m+b)^{b−1}; the decreasing final factor is ≤(m+1)^{−(a+b−1)}. The first rising factorial grows at most C_a(j+1)^{a−1}. Dominated convergence in the geometrically weighted sum yields
m^a E λ^{−(a+K)}→λ^{-a} Γ(a+b)/Γ(b) Σ_{j≥0} (a)_j λ^{-j}/j!
=Γ(a+b)/[Γ(b)(λ−1)^a].
The exponentially small subtraction λ^{-N} and normalization 1−λ^{-N} in e_N do not affect the equivalent, and m/N→1. This proves the sharp polynomial equivalent. Since δ_N=O(Nlog N/R), the stated simultaneous finite-process asymptotic and lower bound follow. Meanwhile the conjectured e_N(Na/(a+b)) is asymptotic to exp(−Na log λ/(a+b)), which is exponentially small. Thus its failure can be arbitrarily large in relative terms, even in the intended very fast regime.

## 5. Mixed resident deterministic trajectory and independent rare lineages

Fix rates as in Theorem B and time horizon T<∞. Put X_j^N(t)=n_j(t)/N. The drift of each coordinate is exactly
d_j^N(x)=N/(N−1) x_j(Σ_l λ_l x_l−λ_j).
This follows by summing the incoming changes from all i≠j and outgoing changes. Each coordinate jump has size 1/N, total transition rate at most λ_k N, hence quadratic variation rate of the coordinate martingale at most λ_k/N. Doob's inequality, the Lipschitz drift on the simplex and Grönwall imply uniform-in-time convergence in probability on [0,T] to the solution of the limiting ODE with initial fractions zero for rare types and β_j for resident types. Explicitly, with
D(t)=Σ_{j>r} β_j e^{−λ_j t},
x_i(t)=0 (i≤r), x_j(t)=β_j e^{−λ_j t}/D(t) (j>r),
and L(t)=Σ_{j>r} λ_j x_j(t)=−D'(t)/D(t).
This solves the ODE by direct differentiation, and uniqueness is standard by Lipschitzness. In particular L(t) lies between λ_{r+1} and λ_k.

For rare type i≤r let Y_i^N=n_i. Births from residents have aggregate rate
Y_i^N Σ_{j>r} λ_j n_j/(N−1),
deaths to residents rate
λ_i Y_i^N Σ_{j>r} n_j/(N−1);
interactions between rare types have total rate at most C(Σ_iY_i^N)^2/N. Thus on any fixed time interval the rare count process converges to independent time-inhomogeneous linear birth–death processes Z_i with per-particle birth rate L(t), death rate λ_i, and initial count a_i.

Here are coupling details to avoid assuming independence of the resident trajectory. Use independent unit-rate Poisson random measures on time×mark for each rare birth-from-residents and rare death-to-residents aggregate; at accepted points choose the affected resident type using an independent mark with probabilities proportional to λ_j n_j or n_j, respectively. Separate Poisson drivers handle resident-resident and rare-rare transitions. Drive the limiting births/deaths using those same aggregate Poisson measures and thresholds Z_i L(t), λ_i Z_i. The limiting rates are deterministic in time and each type uses its own independent measures, so the limiting processes are independent. Until the two rare processes first differ and while both total rare counts are bounded by M, absolute differences in the aggregate rates are bounded by C_M(sup_j|X_j^N−x_j|+1/N); the rare-rare threshold sum is O(M²/N). The probability of any discrepant accepted point before T and these stopping boundaries is bounded by the expectation of the integrated threshold differences, tending to zero since the fraction errors are bounded and converge in probability uniformly. This is the Poisson compensation formula for predictable intensities (use left limits). The total rare count is stochastically bounded by a pure-birth Yule process with constant per-particle rate 2λ_k, using N/(N−1)≤2 and ignoring deaths; the same bound applies to the limit. The probability of reaching M on [0,T] therefore tends to zero uniformly as M→∞. This proves finite-horizon rare-process coupling in probability and hence all the fixed-time event convergence needed below. The resident LLN itself uses the marginal law of the finite chain, not any independence from the rare branching drivers.

## 6. Exact survival of each limiting founder

For a single particle of rare type i with time-dependent per-particle birth rate L(t) and death λ_i, let u(s) be its probability of having at least one descendant alive at T if born at time s≤T. First-step decomposition (bounded continuous rates) gives u'(s)=−(L(s)−λ_i)u(s)+L(s)u(s)^2, terminal u(T)=1. Indeed a birth creates two independent descendants and gives survival probability 2u−u², whereas death gives zero. Replacing u by w=1/u and solving the linear equation with terminal value 1 yields
1/u(0)=exp(−A(T))+∫_0^T L(t)exp(−A(t))dt
=1+λ_i ∫_0^T exp(−A(t))dt,
where A(t)=∫_0^t (L(s)−λ_i)ds. The second equality integrates the derivative of exp(−A). There is no division problem because no-event survival until finite T is positive. Since L(t)=−(log D(t))' and D(0)=1,
exp(−A(t))=e^{λ_i t} D(t)=Σ_{j>r} β_j e^{−(λ_j−λ_i)t}.
Let T→∞ to obtain exact ultimate survival
s_i=[1+λ_i Σ_{j>r}β_j/(λ_j−λ_i)]^{-1}.
This follows from monotone convergence of survival events since zero is absorbing. Distinct founders have independent families, giving extinction probability (1−s_i)^{a_i} for type i.

We also require Z_i(t)→∞ on its survival event. Since rates L(t) are bounded and λ_i>0, from any count in {1,...,M} there is a uniform positive chance of extinction within the next unit of time: for example all current particles die within the unit and no birth happens before their death, using independent Poisson birth clocks dominated by λ_k and exponential death clocks. The chance is at least [e^{-λ_k}(1−e^{-λ_i})]^M. If the process visits {1,...,M} at arbitrarily late times, choose successive hitting times separated by at least one unit; the strong Markov property for this time-inhomogeneous process (or its independent Poisson drivers) and the uniform extinction probability imply extinction a.s. on that event. Taking all positive integer M proves the divergence assertion. Nonexplosion follows from the pure-birth bound.

## 7. From lineage survival to winner identity in the actual finite population

A uniform estimate holds for any state in which types better than i are absent and type i has count y>0. If there are worse types, put ρ=λ_i/λ_{i+1}<1. The aggregate upward rate for y is at least λ_{i+1} y(N−y)/(N−1), its downward rate is exactly λ_i y(N−y)/(N−1). Therefore ρ^y is a supermartingale by direct substitution in the generator:
q_up(ρ−1)+q_down(ρ^{-1}−1)≤0.
The finite Markov chain is absorbed a.s. (from each nonconstant configuration a finite positive-probability path copies any present type to every site, and a uniform positive bound for such paths exists at fixed N). At count absorption into 0 or N, the bounded supermartingale gives P(type i fails)≤ρ^y. If no worse types exist and all better are absent, type i has already fixed. All absent types stay absent.

Fix rare index i and integers M,T. On the finite-time event all better rare types are extinct and Y_i^N(T)≥M, the conditional fixation probability is ≥1−(λ_i/λ_{i+1})^M. Taking N→∞ on the fixed interval by the coupling of Section 5 gives the same lower bound multiplied by P(Z_h(T)=0 for h<i, Z_i(T)≥M). Now T→∞ at fixed M: extinct lineages hit zero at finite time, and surviving lineages diverge as just proved. The limit is the probability all better rare types go extinct while i survives. Independence gives the product stated in the theorem. Let M→∞. For the best resident, on the event all rare types extinct at time T, its count at that time is at least x_{r+1}(T)N/2 with probability tending to one by the resident LLN (x_{r+1}(T)>0). Apply the same uniform fixation estimate for that resident and then T→∞, or simply note it has already won if the sole resident. The resulting lower bounds for all the r rare winner probabilities and the best resident sum to 1, because they partition the independent branching experiment according to its best surviving type, or all extinct. Since the actual finite winner probabilities sum to 1, the lower bounds must be limits and all other winner probabilities vanish.

In particular for r=2, sole resident type3 of rate R>λ_2, s_1=1−λ_1/R and the limiting error is (λ_1/R)^a=R^{-a} when λ_1=1. The conjecture's bound tends to zero exponentially at fixed a,b, so this produces a second asymptotic contradiction, distinct from the fast-polynomial regime. Theorem B makes no claim for rates depending on N, for a resident rate tied with a rare type, or for initial counts of an intermediate scale.

## 8. Fixed regular graphs in the fast regime

For exactly one inferior type3 at rate R, freeze original and subsequently infected type1/type2 sites as above. Until all sites settle, each unsettled vertex has update attempts at rate R and selects each of its d neighbors with probability 1/d. Attempts from an unsettled vertex to a settled neighbor transfer that neighbor's color. All other attempts leave the inferior type unchanged. Thus, after time rescaling R/d, each settled-to-unsettled edge transmits at independent rate one. This is exactly the two-color permanent Richardson growth process, equivalently undirected first-passage percolation from simultaneous seed sets. To see the latter equivalence, reveal independent Exp(1) lengths on each edge when its first endpoint becomes settled and other endpoint is not settled; among currently active edges, residual waiting times conditional on no infection are independent Exp(1) by memorylessness. Edges once inactive can never affect future infection because both endpoints remain settled. The minimum passage-time color assignment produces this same chronological growth. Any distinct source-set path tie to an unsettled vertex has probability zero: finite positive-weight simple paths, and distinct paths from disjoint seed sets to that vertex have unequal edge multisets (if equal, their unordered endpoints agree). Nontrivial differences of sums of independent continuous weights have no atoms. A seed starts already occupied by its own color.

At each stage on a connected graph before full settlement, at least one boundary edge joins a settled and unsettled vertex. The total settlement rate is therefore at least R/d, so expected total fast-phase duration ≤dm/R, with m initially inferior vertices. All top-type update clocks have combined rate at most λN. A dominating independent top-clock coupling as before gives absolute failure probability at most λNdm/R→0 for fixed graph. Thus the actual chain converges in terminal top counts at the end of this initial fast phase to the Richardson allocation. Once all inferior types disappear, the source two-type error on regular graphs is e_N(J_G). Its validity follows directly by noting that for each type-crossing edge, transitions from each endpoint have rates 1/d and λ/d, giving constant ratio λ between increase and decrease of type1 count independent of spatial configuration. Consequently the limiting overall error is E e_N(J_G). No claim of a universal beta-binomial law or initial-ratio expectation is made on noncomplete graphs. This proves C.

## 9. Scope

The finite K_3 case disproves literal Conjecture 1 on its exact regular-graph domain. The strict fast regime failure addresses the source's intended heuristic rather than merely close inferior qualities. The ideal early allocation is random, and its convex fixation cost invalidates a plug-in mean. The full mixed-resident fixed-rate law separately identifies the correct limiting best-survivor competition for rare superior types. All statements concern the asynchronous noise-free model; the source's noisy initialization conjecture is credited to the existing October 2026 candidate and untouched. No priority certification or peer acceptance is asserted.
