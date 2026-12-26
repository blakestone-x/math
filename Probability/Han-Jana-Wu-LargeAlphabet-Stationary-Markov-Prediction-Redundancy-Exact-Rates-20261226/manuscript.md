# Large-alphabet minimax Markov prediction and redundancy, with uniformly mixing lower bounds and all fixed memory orders

**Post-audit status (December 26, 2026):** Completed two independent cold mathematical and primary-source checks: [prior-audit.md](prior-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 9efb71f15123cd49d64c743d13aa1d407e01925548b5caff1fad788b45c666e5. Historical candidate wording below describes pre-audit state; internal audit complete. Novelty and external review remain provisional. See [priority review](priority-screen.md).

Candidate, 26 December 2026. Primary source Yanjun Han, Soham Jana and Yihong Wu, *Optimal prediction of Markov chains with and without spectral gap*, IEEE Trans. Inf. Theory 69 (2023), arXiv:2106.13947v2 https://arxiv.org/pdf/2106.13947v2, Eq(1), (10), (11), Theorems 1 and 5, §6 “Very large state space” (printed p51 / PDF p51). That section explicitly conjectures minimax redundancy Θ(n log(k²/n)) and one-step KL prediction risk Θ(log(k²/n)) for k≫√n, beyond its small-alphabet theorem. We prove that conjecture (both symmetric and unrestricted redundancy), directly give prediction lower bounds even for strictly positive symmetric chains with constant absolute spectral gap, and extend the large-alphabet argument to every fixed memory order through uniform de Bruijn-context dynamics. Combining with their Theorems 1 and 5 gives a single rate over all alphabet/sample regimes. The small-alphabet rates, redundancy-to-prediction Cesàro reduction, original add-one row-count combinatorial bound, and capacity/redundancy chain rule are prior, not re-claimed.

Direct current literature/source and indexed specialist searches found the original and later Han–Jiang–Wu *Prediction from compression for models with infinite memory* (COLT 2024) https://proceedings.mlr.press/v247/han24a/han24a.pdf, their later HMM/renewal model extension; its principal HMM theorem assumes n≥C k(k+ℓ), not an exact large-alphabet answer to the 2021/2023 Markov question. No exact solution found by searched source/title/prior gates, no settled first priority. Current public repository code search for 2106.13947 and source-topic at selection and freeze found no own duplicate. This is a candidate mathematical proof, not peer-reviewed. No claim about arbitrary nonstationary initial laws, arbitrary memory order growing with n, or computational minimax exact constants.

## 1. Models and main statements

For first order, let X_1,...,X_n be a trajectory of an unknown stationary Markov chain on [k]={1,...,k}, with unknown stationary distribution π and transition kernel P. A predictor Q(·|X_1^n) is any distribution on [k]. Its loss is D(P(·|X_n)||Q(·|X_1^n)), natural-log KL; minimax expected loss is R_{k,n} as in source Eq(1). Let Red_{k,N} be minimax average KL redundancy of the length-N trajectory distributions, source Eq(10). Red_sym restricts to symmetric stochastic kernels with stationary uniform initial law (our lower family strictly positive so that initial law is unique).

More generally, fix memory order m≥1. For n≥m the next-state law depends only on current context C_n=(X_{n−m+1},...,X_n)∈[k]^m. Assume the symbol process is stationary, equivalently the shift-context chain is stationary. Write R^{(m)}_{k,n}, Red^{(m)}_{k,N} for the analogous prediction and redundancy. The class includes chains of order at most m; this is the usual source convention.

**Theorem A (large-alphabet prediction and redundancy).** For every fixed m≥1, constants A_m,c_m,C_m>0 exist such that when n≥m and k^{m+1}/n≥A_m,
 c_m log(1+k^{m+1}/n)≤R^{(m)}_{k,n}≤C_m log(1+k^{m+1}/n).
For every N≥m+1 with k^{m+1}/N≥A_m,
 c_m N log(1+k^{m+1}/N)≤Red^{(m)}_{k,N}≤C_m N log(1+k^{m+1}/N).
For m=1 both lower bounds remain valid within strictly positive symmetric kernels having absolute spectral gap at least 1/2. In particular they prove the source's §6 redundancy and prediction conjecture in its large ratio regime, and a constant-gap strengthening.

**Theorem B (all-regime prediction).** For m=1,k≥3, and every fixed m≥2,k≥2, as n→∞ (uniformly in k),
 R^{(m)}_{k,n} ≍_m F(k^{m+1}/n),
 F(x)=x log(1+1/x)+log(1+x).                                  (1)
For m=1 this follows directly by combining Theorem A in the missing regime with source Theorem 1 and a simple intermediate-alphabet comparison. For larger fixed m, use source Theorem 5 analogously. In particular F(x)≈x log(1/x) as x↓0, and F(x)≈log x as x→∞. The special binary first-order small-alphabet law is not included; it is prior Θ(log log n/n) and remains untouched.

For k≥c√N (any fixed c>0), both first-order symmetric and unrestricted redundancies are Θ_c(N log(1+k²/N)) for large N; the finite constant-ratio bridge follows by redundancy monotonicity, §6. More generally the same bridge holds for fixed order m with k≥c N^{1/(m+1)}. Thus no undefined log-zero or negative rate at k near √n.

## 2. Universal upper bound: retain both row-type entropy terms

This section sharpens only the algebra of the prior add-one probability assignment (source Lemma 7 and proof Eq(33)), not the underlying method.

Let N_i be the number of observed outgoing transitions from context i∈[k]^m in a trajectory length N, and N_{ij} their counts by next letter j. There are b=k^m rows and u=N−m observations of transitions. Encode the first m symbols uniformly, then use add-one per row. The assigned trajectory probability is exactly
 Q_N(x_1^N)=k^{-m} ∏_{i=1}^b [(k−1)! ∏_j N_{ij}!/(N_i+k−1)!].
For any actual Markov kernel, the row conditional likelihood ≤∏_j (N_{ij}/N_i)^{N_{ij}}, with empty rows factor1. By the multinomial probability of its mean-type counts being at most one,
 ∏_j (N_{ij}/N_i)^{N_{ij}} ≤ ∏_j N_{ij}!/N_i!.
The initial true context probability ≤1. Hence likelihood ratio is at most
 k^m ∏_i binom(N_i+k−1,k−1).

For a=k−1 and y≥0,
 log binom(y+a,a)≤a log(1+y/a)+y log(1+a/y),
the last term interpreted as0 at y=0. This follows by bounding the binomial probability of the count y under success probability y/(y+a) by one. The right side is concave in y≥0 (derivative log(1+a/y), decreasing). Jensen and ΣN_i=u then give the pointwise bound
 log(P_N(x)/Q_N(x)) ≤ m log k + D log(1+u/D)+u log(1+D/u),     (2)
 where D=k^m(k−1).
For u=0 the two terms are zero. This retains the two entropy terms from the source proof instead of simplifying the second by D, which is too loose in the large-alphabet regime. It bounds even pointwise redundancy, hence KL average redundancy.

For prediction, for each j=m,...,n take the add-one predictor using the most recent j symbols and average these distributions. Under stationarity the expected KL for a given suffix length j is the same as the expected loss at time j+1 using the first j prefix symbols. Convexity of KL in the prediction argument and the KL chain rule give expected loss of averaged predictor at most
 [D(P_{n+1}||Q_{n+1})−D(P_m||Q_m)]/(n−m+1)
 ≤pointwise bound (2) at N=n+1 divided by n−m+1.
Thus uniformly for fixed m and large n, R^{(m)}≤C_m F(k^{m+1}/n). To verify the harmless initial term: when D≤n it is O_m(D) and F≥constant·D/n; when D>n and k≤n it is O_m(n) dominated by n log(1+D/n); if k>n then D/n≥c k^m and log k=O_m(log(1+D/n)). Also D comparable to k^{m+1} for k≥2, and u comparable n for n large with m fixed. For n≥m, n−m+1≥n/m if m≥1, so the same large-ratio bound holds with fixed-order constants even at small n. For N≥m+1, N−m≥N/(m+1). The large-alphabet redundancy upper follows similarly. The first-order upper particularly uses only prior assignment with sharpened elementary entropy bound, not a new estimator.

## 3. Lower bound mechanism: unrevealed random neighbors

We use finite random permutation/matching priors with uniform independent exploration tags. The following elementary entropy inequality is useful.

If P=ωR+(1−ω)S for distributions on [k], any Q satisfies
 D(P||Q)≥ω D(R||Q)−h(ω),                                    (3)
where h binary entropy ≤log2. In fact weighted average divergence minus D(P||Q) is mutual information between a binary mixture-component label and generated symbol, between0 and h(ω); drop (1−ω)D(S||Q)≥0. Extended infinite-loss cases follow directly or by smoothing Q and taking limits.

Suppose conditional on an observed exploration transcript, g≥1 distinct as-yet-unknown layers contribute equally to Rθ, the true random component conditional hidden θ. Each layer's destination is marginally uniform on some known subset of size at least k/3, though those subsets may differ and realized destinations may coincide. Then for every transcript-measurable Q,
 E_θ[D(Rθ||Q)|transcript]≥log(k/3)−log g.                      (4)
Indeed Rθ supported on at most g points so H(Rθ)≤log g, while its posterior expected cross entropy is the average of cross entropies of uniform laws on those subsets, each ≥log(k/3) by nonnegative KL. This is valid without independence of different destinations (although the constructions below give independent layer completions). Combining (3),(4) with a uniformly positive expected ω gives a logarithmic lower bound even if a fixed fraction of the layer destinations have already been revealed. This avoids subtracting the entire known-transition entropy from the useful unseen probability.

## 4. First-order strictly positive symmetric chains: random involution layers

Fix k≥6, final horizon n≥1. Put d=ceil(32(1+n/k)). Hidden θ consists of d independent uniformly random perfect matchings on [k] for even k, or uniformly random matchings with exactly one unmatched vertex for odd k. Each defines an involution M_ℓ with unmatched vertex fixed. Let Pθ be the kernel
 Pθ(x,y)=1/(2k)+(1/(2d)) Σ_{ℓ=1}^d 1{M_ℓ(x)=y}.             (5)
It is symmetric, strictly positive, stationary uniform, and has absolute spectral gap ≥1/2: each matching permutation matrix is orthogonal symmetric, their average operator norm≤1, and uniform-resampling matrix annihilates the mean-zero subspace. Thus on that subspace ||Pθ||≤1/2 for every θ, no need to condition prior on expansion or use random graph spectral estimates.

Generate X_1 uniform; at each transition independently teleport with probability1/2 to a uniform letter, otherwise choose a uniform layer ℓ and follow M_ℓ. For lower bounding risk, grant the estimator an oracle revealing all past teleport flags and nonteleport chosen layer indices, in addition to observed trajectory X^s. Tags can equivalently include an unused independent uniform layer on teleport steps. Conditional on this transcript, each matching is independent uniform among completions of its revealed pairs/fixed point: likelihood of a transcript is a constant independent of θ if all revealed constraints satisfied, zero otherwise, because each primitive choice is uniform independent of θ. No future matching information is revealed. In an unresolved layer, an unmatched current vertex has partner uniform among the other remaining unmatched vertices if even residual cardinality (fixed point already determined in odd case). If odd residual cardinality and fixed point not yet revealed, uniform completion with one fixed point gives partner uniform among all remaining vertices, including itself: symmetry gives fixed point chance 1/h and each distinct partner chance ((h−1)/h)/(h−1)=1/h. This is exact posterior, not an approximation.

For any prefix length 1≤s≤n, call a layer good/unknown if its chosen neighbor at X_s has not yet been revealed and that layer was used for at most k/4 preceding transitions. Let g_s count such layers. If good, at least k−2(k/4)=k/2 vertices remain unpaired, so its unknown partner marginal uniform on ≥k/2−1≥k/3 vertices. Formula (5) gives mixture weight ω_s=g_s/(2d) to the good-layer uniform choice. Conditional on transcript, apply (3),(4); when g_s=0 use weight zero. For any oracle predictor,
 E D(Pθ(·|X_s)||Q) ≥ Eω_s log(k/(3d))−log2,                 (6)
provided log(k/(3d))≥0 (otherwise the inequality itself remains true but unhelpful).

We prove E(g_s/d)≥3/4 uniformly. Take J independent uniform in [d], corresponding to a random current layer. A previous nonteleport step j (1≤j<s) can reveal a neighbor at X_s only if X_j=X_s or X_{j+1}=X_s. The number of revealed layers at current vertex is therefore at most Σ_{j<s}(1{X_j=X_s}+1{X_{j+1}=X_s}). For each fixed θ, stationarity uniform and spectral contraction imply
 P(X_i=X_s|θ)=tr(Pθ^{s−i})/k≤1/k+2^{-(s−i)}
for i≤s; at lag0 bound also valid. Summing over j yields expectation ≤2n/k+3. Since J uniform independent of transcript, probability it is already revealed ≤(2n/k+3)/d≤3/32. The expected number of prior uses of J is ≤n/d (each step at most targeted uniform layer); Markov gives probability of exceeding k/4 at most4n/(dk)≤1/8. By union bound P(J good)≥1−3/32−1/8>3/4, exactly E(g_s/d). Hence Eω_s≥3/8.

For k²/n large, d≤33+32 n/k≤33(1+n/k). Therefore
 k/(3d)≥k²/[99(n+k)]≥ (1/198) min(k,k²/n).
Since n≥1 implies k²/n≤k², log min(k,k²/n)≥(1/2)log(k²/n) in ratio≥1. Consequently for r=k²/n≥A sufficiently large universal, (6) yields
 R_{k,n} ≥ c log(1+r).
The same bound is true for the Bayes risk within the symmetric strictly positive family (5), and indeed for every prefix s≤n under this single prior with d chosen from n, even if granted oracle information. This proves the claimed strong lower. Any fixed prescribed gap γ<1 can also be accommodated by replacing teleport 1/2 with a fixed probability >γ, adjusting constants through the returned-state geometric bound and unseen weight; no uniformity as γ→1 claimed.

For redundancy use the same prior chosen with horizon N. For every length-N coding distribution Q,
 E_θ D(P_{θ,N}||Q)≥I(θ;X^N)
 =Σ_{s=1}^{N−1} I(θ;X_{s+1}|X^s),
since X_1 uniform independent of θ. The conditional mutual information equals Bayes prediction risk without oracle (posterior mean is optimal for KL). Each summand is ≥c log(1+k²/N) from the uniform prefix result, since allowing oracle cannot increase minimum loss. For N≥2 the sum≥c' N log(1+k²/N). This lower applies to symmetric and general redundancy. The nontrivial length-one claim is omitted because all uniform stationary symmetric kernels have identical length-one distribution.

## 5. All fixed memory orders through suffix-indexed random permutations

Fix m≥2 and n≥m. A context is (a,u) with first letter a∈[k] and suffix u∈[k]^{m−1}. Let d=ceil(C_m(1+n/k^m)), constant C_m large specified below. For every suffix u independently choose d independent uniform random permutations σ_{u,ℓ} of [k]. Hidden parameter θ their collection. Define the next-symbol conditional law
 Pθ(b|a,u)=1/(2k)+(1/(2d)) Σ_{ℓ=1}^d 1{σ_{u,ℓ}(a)=b}.       (7)
Then shift context (a,u) to (u,b). For each suffix u, the k×k map from a to b is doubly stochastic, so whole k^m-context transition matrix is doubly stochastic: each target (u,b) has predecessors (a,u), and incoming probabilities sum1. With uniform initial context, the resulting symbol process is stationary, and because each transition next letter has positive probability the de Bruijn context chain is irreducible (and aperiodic, as constant context has a positive loop).

Generate transitions with independent teleport probability1/2 to uniform new letter, else independent uniform layer ℓ in current suffix. In every group of m consecutive transitions, the event all are teleports has probability δ_m=2^{-m}, and the final context then consists of m independent uniform letters, independent of the starting context. Thus the m-step kernel for each θ has form δ_m U+(1−δ_m)Kθ, with U uniform-resampling on context space and Kθ stochastic doubly stochastic. Iteration and stationarity give for lag h≥0 and any initial context c,
 ||Law(C_{i+h}|C_i=c,θ)−Uniform||TV≤(1−δ_m)^{floor(h/m)}.
In particular
 P(C_i=C_s|θ)≤ k^{-m}+r_m(s−i),
 P(suffix(C_i)=suffix(C_s)|θ)≤k^{-(m−1)}+r_m(s−i),
 r_m(h)=(1−2^{-m})^{floor(h/m)}.
Indeed conditional on C_i, uniform destination coincidence with it's own context or suffix has exactly the indicated base probability; TV bound accounts for difference. Sum over h≥0 of r_m(h)=m 2^m=:B_m, finite as m fixed.

An oracle again reveals past teleport flags and nonteleport layer indices. Given initial context (uniform independent of θ), trajectory and these tags, each hidden permutation posterior independently uniform among completions of its revealed input-output pairs: same likelihood factorization as before. At time s≥m, current suffix u and first letter a determine which d layers matter. A chosen random layer J is already revealed for input a iff some prior nonteleport transition used same suffix, same first letter and same layer. The number of such revealed layers is at most the number of prior visits to current full context. Using return bound above and uniform choice J independent of past and current suffix, its probability ≤(n/k^m+B_m)/d.

Call a layer exhausted if it was used more than k/2 times previously in the current suffix (not globally). Conditional transcript, the average number of previous uses over uniform J equals all prior nonteleport transition visits to current suffix divided by d. Its expectation ≤(n/k^{m−1}+B_m)/d by suffix return bound. Hence probability of exhaustion ≤2(n/k^{m−1}+B_m)/(kd). Choose C_m≥32(1+B_m). Then first bad probability is ≤1/32, second ≤1/16 for k≥2, uniformly over s≤n; in particular fraction of good unknown layers in expectation ≥3/4.

In a good layer the current input has not been queried, and at most k/2 distinct earlier pairs fixed, so its unknown output uniform among at least k/2 remaining outputs. The same mixture argument (3),(4),(6) applies with ω_s=g_s/(2d). Since
 k/(3d) ≥ c_m min(k,k^{m+1}/n),
and r=k^{m+1}/n≤k^{m+1}, one has log min(k,r)≥(1/(m+1))log r for r≥1. Taking r≥A_m large absorbs fixed logarithmic constants and −log2, giving c_m log(1+r) lower against any oracle predictor, uniformly over prefixes m≤s≤n. This proves the large-order prediction lower. The redundancy lower follows from chain rule with initial m-context uniform independent θ and N−m summands under a single prior chosen for horizon N. For N≥m+1 this number is ≥N/(m+1), so c'_m N log(1+k^{m+1}/N). No growing-m uniform constants, no symmetry of this higher-order context transition (shift makes that impossible in general), only stationary symbol and uniformly mixing context lower family.

## 6. Fill intermediate regime and combine with prior small-alphabet results

For first-order source Theorem 1 gives R_{k,n}≍(k²/n)log(n/k²) uniformly for 3≤k≤√n/C with universal C chosen large. Theorem 5 similarly gives R^{(m)}_{k,n}≍_m(k^{m+1}/n)log(n/k^{m+1}) for fixed m≥2 and 2≤k≤n^{1/(m+1)}/C_m. Both are comparable to F(k^{m+1}/n) in their stated range. In the intervening bounded-ratio regime from that small threshold to our large A_m, F is bounded above and below by positive constants depending only on m. Prediction minimax risk without support restrictions is nondecreasing in alphabet size: embed a smaller stationary chain with initial stationary distribution placing zero mass on new states; any full predictor Q can be normalized on smaller support, increasing its assigned probabilities there, hence never increasing KL (zero assigned mass gives infinite loss anyway). Thus choose k' integer of order n^{1/(m+1)}/(2C_m), small enough for the known theorem and ≤k. Its risk is bounded below by a fixed positive constant as n grows, and this lower transfers to full alphabet. Together with (2), Theorem A, and source small-regime theorem this proves (1) uniformly for n→∞. The intermediate comparison uses the full stationary class (not necessarily uniform symmetric or irreducible); no unproved claim of symmetric lower throughout small/transition regimes.

For symmetric first-order redundancy (or fixed-order general redundancy), the large-ratio regime lower above extends to k≥c N^{1/(m+1)} for any fixed c>0 by monotonicity in coded length N: projecting a length-N law to the first N'≤N and data processing shows Red_{k,N}≥Red_{k,N'} (also for symmetric stationary family). If c^{m+1}≤k^{m+1}/N<A_m, choose N'=floor(k^{m+1}/(2A_m)), which for large N is at least m+1, ≤N, and N'/N bounded below by a positive constant depending on c,m. Apply our large-ratio lower at length N' to get ≥constant·N, matching N log(1+k^{m+1}/N) in this bounded interval. This extends symmetry-specific redundancy near the transition without assuming the prediction small-regime symmetric problem.

The original source asks rates for k≫√n and redundancy (both symmetric and general) Θ(n log(k²/n)), prediction Θ(log(k²/n)). Our theorem gives both directly, even uniformly reversible constant-gap chains for large k. The fixed-order extension and exact all-alphabet rate are genuine supplements, not a claim of novelty of the known small-alphabet results. The matching/permutation oracle is only a lower-bound information device; actual upper estimator uses raw trajectory no oracle. No external acceptance or algorithm beyond elementary add-one averaging. Priority remains provisional.
