# Interval roll-call importance for Choquet and Sugeno aggregation: exact law characterizations and Kurz's Conjecture 7.1
Independent internal mathematical audits passed, 26 December 2026. Priority provisional; no external peer review.

## Abstract
The weighted-median conjecture of Sascha Kurz (2018, Conjecture 7.1) follows from a threshold decomposition and the established binary roll-call theorem of Kurz and Napel. In fact, for a general joint distribution of interval-valued inputs, we characterize exactly when the interval roll-call importance agrees with the Shapley value of every normalized capacity, for both Choquet and Sugeno integrals. The Choquet condition is exchangeability of the threshold coalition after averaging over a uniform threshold; the Sugeno condition is exchangeability at almost every threshold separately. These conditions are strictly different. In particular every exchangeable joint input, even with arbitrary dependence or atoms, gives exact Shapley importance for both integration rules. The binary roll-call theorem is prior and is explicitly credited; the source conjecture is resolved here as its direct corollary via a layer-cake argument rather than a claim of independent priority.

## 1. Exact source and setup
Sascha Kurz, "Importance in systems with interval decisions", arXiv:1803.04138v2, published Advances in Complex Systems (2018), https://arxiv.org/pdf/1803.04138. On PDF p8 Definition5.1, Eq5, the interval importance phi_i(f) is the uniform permutation and uniform input average of decrease in the length of the possible output interval on learning coordinate i. On PDF p16 Conjecture7.1 asks whether for weighted median aggregation with odd integer total weight, phi agrees with Shapley–Shubik index of the binary weighted majority game; source has checked all weighted constant-sum games through n=9. On p11 the source credits Grabisch et al for the separate importance measure psi(Choquet(v)) equaling Shapley index; that is not the phi result. We do not claim novelty for psi or for generic Shapley importance of a fuzzy measure.

Use finite player set N={1,...,n}, n>=1. A normalized capacity μ is a monotone set function μ:2^N→[0,1] with μ(empty)=0 and μ(N)=1. A simple game is a capacity valued in {0,1}. Let Sh_i(μ) be its classical Shapley value:
  Sh_i(μ)=Σ_{A⊆N\{i}} |A|!(n−|A|−1)!/n! [μ(A∪{i})−μ(A)].
For simple games this is the Shapley–Shubik index.

Let X=(X_1,...,X_n) be any random vector in [0,1]^n with Borel law, arbitrary atoms/dependence. Let permutation π independent uniform, with predecessors R_i(π). For R⊆N and b∈{0,1}, define x^{R,b} by keeping coordinates of x on R and setting all others to b. For any continuous coordinatewise nondecreasing normalized aggregator f:[0,1]^n→[0,1], define
  Phi_i^X(f)=E_{X,π}[ f(X^{R,1})−f(X^{R,0})−f(X^{R∪{i},1})+f(X^{R∪{i},0}) ], R=R_i(π).
Continuity ensures attainable output interval is between the two extremal endpoints (domain for unspecified coordinates connected). This is source φ_i when X is independent uniform. It is nonnegative and efficient by monotonicity and telescoping.

For 0<t<1 set
  S_t(x)={j:x_j≥t}, p_t(A)=P(S_t(X)=A), q(A)=∫_0^1 p_t(A)dt.
The finite probability law q is that of S_T(X) for independent uniform threshold T. A law on subsets is exchangeable when equal-sized subsets have the same probability. Each p_t is measurable in t and q is a probability law. Full vector exchangeability implies every p_t exchangeable, but we will show the two threshold conditions need not agree.

## 2. The prior binary roll-call theorem, precisely credited
For a subset A indicating yes votes, let R be the prior revealed players in permutation π. Before i is revealed, the lower and upper possible yes sets are R∩A and (R∩A)∪(N\R). After revealing i, replace R by R'=R∪{i}. Write
  D_i(μ;π,A)= μ((R∩A)∪(N\R))−μ(R∩A)
              −μ((R'∩A)∪(N\R'))+μ(R'∩A).
This is exactly decrease in range of possible coalition outcomes. For simple games it is the indicator of being the decisive revealed ballot; for real coalitional games it is the corresponding generalized roll-call marginal (for a yes ballot lower outcome increases; for a no ballot upper outcome decreases). Let B_i(μ,p)=Σ_A p(A)E_π D_i(μ;π,A).

We invoke the established theorem of Sascha Kurz and Stefan Napel, "The roll call interpretation of the Shapley value", Economics Letters 173 (2018), 108–112, DOI 10.1016/j.econlet.2018.09.025, arXiv:1808.02696, https://arxiv.org/pdf/1808.02696. Theorem1 PDF p6 states B(μ,p)=Sh(μ) for all coalitional games iff p is exchangeable, and immediately notes that the class of simple games suffices because it contains the unanimity basis. Their introduction credits Mann–Shapley (1960,1964), Felsenthal–Machover (1996) for fixed common Bernoulli probability, and Hu (2006 Prop4) for exchangeable sufficiency. Thus neither binary exchangeability theorem nor mere fixed-threshold pivot equivalence is our novelty.

For clarity, B is linear both in μ and the law p; its sum over players is μ(N)−μ(empty). Under a dictator simple game d_j(A)=1{j∈A}, the uncertainty is eliminated exactly upon learning j, so B(d_j,p)=Sh(d_j)=e_j for every p, including nonexchangeable laws.

## 3. Exact classifications for arbitrary interval input laws
Define Choquet and Sugeno aggregators for each normalized capacity:
  C_μ(x)=∫_0^1 μ(S_t(x))dt,
  U_μ(x)=max_{A⊆N,A≠empty} min(μ(A), min_{j∈A}x_j).
Both are monotone normalized and continuous: Sugeno is finite max/min; for Choquet if sup norm difference ≤δ, moving every coordinate by δ can change the integrand only through shifted thresholds, yielding absolute difference ≤δ (extend t<0 to all set and t>1 to empty, or use monotonicity and displaced integral endpoints).

Theorem. For the arbitrary joint distribution X above:
(i) Phi^X(C_μ)=Sh(μ) for every normalized capacity μ if and only if q is exchangeable.
(ii) Phi^X(U_μ)=Sh(μ) for every normalized capacity μ if and only if p_t is exchangeable for Lebesgue-almost every t∈(0,1).

Proof of (i). For fixed π,x,t, if t∈(0,1), threshold of x^{R,b} has precisely R∩S_t(x) plus all of N\R for b=1 and none for b=0. Hence direct substitution of C_μ into the four-term definition, integration and Fubini (all bounded) gives
  Phi_i^X(C_μ)=∫_0^1 B_i(μ,p_t) dt=B_i(μ,q).
If q exchangeable, prior binary theorem implies equality for all μ. Conversely if equality holds for every normalized capacity, it holds in particular for every simple game, so the prior theorem implies exchangeability of q.

Proof of (ii). For every t∈(0,1), define simple game v_t^μ(A)=1{μ(A)≥t}. Then
  U_μ(x)≥t iff μ(S_t(x))≥t,
because the left means a nonempty A⊆S_t(x) has μ(A)≥t, equivalent to right by monotonicity. Thus
  U_μ(x)=∫_0^1 v_t^μ(S_t(x))dt.
Substitute into four-term definition as before:
  Phi_i^X(U_μ)=∫_0^1 B_i(v_t^μ,p_t)dt.
The Shapley value is linear in μ and μ(A)=∫v_t^μ(A)dt, so
  Sh_i(μ)=∫_0^1 Sh_i(v_t^μ)dt.
Consequently levelwise exchangeability a.e. implies equality for all capacities by prior theorem.

For necessity suppose equality for every capacity. Fix any simple game v and any 0<a<b<1. Define a normalized capacity μ_{a,b,v} by μ(empty)=0, μ(N)=1 and
  μ(A)=a+(b−a)v(A) for every nonempty proper A.
Its threshold games below a are the OR game (every nonempty subset winning); above b they are the AND game (only N winning); strictly between a and b they are exactly v. Endpoint thresholds have measure zero. For a fixed dictator game d, compare the equality assumed for μ_{a,b,v} to that for μ_{a,b,d}. Outside (a,b) the threshold games coincide; inside, dictator has B_i(d,p_t)=Sh_i(d) for every p_t. Subtracting the two identities gives, for every i,
  ∫_a^b (B_i(v,p_t)−Sh_i(v))dt=0.
Since a,b arbitrary (rational endpoints suffice), each bounded measurable integrand vanishes almost everywhere, by the fundamental theorem of calculus for Lebesgue integrals. There are finitely many simple games and finitely many players for fixed n, so one common conull set of thresholds suffices for simultaneous equalities. The prior binary theorem then forces p_t exchangeable on that set. This proves (ii), including n=1 where exchangeability automatic.

The statement does not require independent coordinates, continuous marginal distributions, or equality of distributions at every exceptional t. It compares the correct interval roll-call index, not the source's different psi index.

## 4. Strict distinction and concrete counterexample to substituting Choquet condition
Take n=2, X=(0,1/2) or (1,1/2) with equal probabilities. For 0<t<1/2, possible threshold coalitions are {2} and N, with equal probability; for 1/2<t<1, possible ones are empty and {1}, with equal probability. Thus q gives 1/4 to each subset, exchangeable, while p_t is nonexchangeable at every t except possible endpoints. Theorem (i) guarantees all Choquet Shapley identities.

By contrast let μ({1})=1/2, μ({2})=0, μ(empty)=0, μ(N)=1. Sh_1(μ)=(1/2)(1/2+1)=3/4. The Sugeno rule is
  U_μ(x)=max(min(1/2,x_1), min(x_1,x_2)).
When X=(0,1/2), coordinate1 reduction equals 1 if revealed first, and 1/2 if revealed second, hence conditional average3/4. When X=(1,1/2), it equals1/2 in either order, hence average1/2. Consequently Phi_1^X(U_μ)=5/8≠3/4. This is an exact finite example, not simulation. It also shows same averaged threshold distribution does not generally suffice for Sugeno fairness.

## 5. Resolution of the weighted-median conjecture and extensions
For the original odd-total integer weighted majority game v=[q;w] with quota q=(Σw_i+1)/2, the unique weighted median m_w(x) is a component value for which both the weight at or below it and the weight at or above it exceed half total. Equivalently for any t∈(0,1),
  m_w(x)≥t iff Σ_{i:x_i≥t}w_i≥q.
To see this, sort x in nondecreasing order and let the weighted median be the first component at which cumulative weight reaches q. The weight of strictly below t is at most q−1 exactly when that median is at least t, equivalent to the displayed above-threshold condition because total weight=2q−1. Ties at equal values are harmless. Hence m_w=C_v=U_v. More generally the equality C_v=U_v holds for every simple game v since their layer-cake threshold games v_t equal v throughout (0,1); lattice polynomial expression gives continuity.

The original source Xi independent uniform makes every p_t exchangeable, so by either theorem
  φ_i(m_w)=Sh_i(v)=SSI_i(v).
Thus Conj7.1 holds for every n and every source weight vector, not only the enumerated instances. In fact no odd-integer weight restriction is needed for an aggregator expressed by a simple-game threshold rule. For all normalized capacities, both Choquet and Sugeno have exact Shapley importance under any exchangeable joint interval input.

This also provides a rigorous interpretive distinction for dependent input models: the Choquet identity only depends on the pooled threshold coalition law, whereas all Sugeno identities impose exchangeability threshold-by-threshold almost everywhere. Application claims are theoretical for these aggregation models only, no empirical voting or engineering validation.

## 6. Priority and status
Primary source Definition5.1/Eq5 and Conjecture7.1 verified directly from arXiv1803.04138 PDF pp8,16. Primary prior theorem Theorem1 and simple-game sufficiency remark on arXiv1808.02696 p6 verified directly. Original paper p11 explicitly credits the analogous psi(Choquet(v)) identity, not phi. Related 2019 axiomatization arXiv:1907.01323 by Kurz–Moyouwou–Touyem, direct source p.12 before Proposition 9, explicitly gives the result for any linear embedding preserving null and symmetric players. Choquet integration is such an embedding, so the original uniform-input weighted-median result is also an immediate consequence of their prior general remark. Kurz's 2014 Measuring Voting Power in Convex Policy Spaces, Lemma 14 (https://www.mdpi.com/2227-7099/2/1/45), already states the weighted-median identity. Neither these prior results nor the original conjecture's uniform-input identity is claimed as original. The distinct question is the two arbitrary-law iff classifications. Conventional searches December26 for weighted median roll-call conjecture, Choquet/Sugeno roll-call index, and threshold exchangeability found original source, binary prior and fuzzy-measure importance literature, but no exact statement of the two universal input-law criteria located. Repo exact searches for 1803.04138, 1808.02696 and Kurz weighted median returned zero. Specialist archive completeness not established; no first-priority claim. The weighted-median result is explicitly a direct prior-derived consequence, with general law classification the stronger contribution; no independent external acceptance or formal verification yet.

References:
- S. Kurz, Measuring Voting Power in Convex Policy Spaces, Economies 2 (2014), Lemma 14, https://www.mdpi.com/2227-7099/2/1/45.
- S. Kurz, Importance in systems with interval decisions, Advances in Complex Systems (2018), arXiv:1803.04138, Definition5.1 and Conjecture7.1.
- S. Kurz and S. Napel, The roll call interpretation of the Shapley value, Economics Letters 173 (2018), 108–112, DOI10.1016/j.econlet.2018.09.025, arXiv:1808.02696, Theorem1.
- S. Kurz, I. Moyouwou, H. Touyem, An axiomatization of the Shapley-Shubik index for interval decisions, arXiv:1907.01323, Proposition9 and interval index axioms.
- D. Felsenthal and M. Machover (1996) and X. Hu (2006), binary roll-call prior as cited by Kurz–Napel; exact generalized theorem used here is their Theorem1.
No external communication or repository edits performed.
