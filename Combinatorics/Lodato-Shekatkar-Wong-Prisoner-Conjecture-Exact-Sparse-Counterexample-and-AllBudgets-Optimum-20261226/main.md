# Convergence to the random strategy in the unconstrained prisoner game: exact sparse counterexample and the normalization issue

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `6ac3b943548c0d25ccefa3c5171a014573d5e5dc8c535bc55c113c93f2d54ae2`. No external review or settled priority.

Internally audited proof, 26 December 2026. Primary I. Lodato, S. M. Shekatkar and T. A. Wong, *On partial information retrieval: the unconstrained 100 prisoner problem*, arXiv:2012.13484, direct PDF https://arxiv.org/pdf/2012.13484 (28-page current version), §2.1 Definition 2.1, §3.1 and §4.3–4.4 allow properly bounded search orders with adaptive choices using observed other keys and previous boxes; §§5.1–5.2 Eq(5.16) defines a normalized absolute P-function distance, Conjecture 5.1 gives Eq(5.19) at n=N and Eq(5.20) as n/N→0 for n<N. We prove that Eq(5.19) is automatically true, even for the excluded classical pointer strategy, because of normalization. Eq(5.20) is FALSE in the stated two-variable limit, even for two prisoners and a deterministic, properly bounded non-pointer-following strategy. If instead convergence is interpreted as genuine averaged total variation of the winner count distribution, both dense and sparse versions are false, even along growing prisoner populations with n/N→0. We also record a positive bound for arbitrary predetermined nonadaptive search orders.

Prior check: live repo exact 2012.13484 returned zero results. Direct conventional title/author/conjecture search and primary source found no exact two-prisoner adaptive counterexample. A different result at https://lefttosolve.com/p/arxiv-2012.13484, contributor @marcusbuffett, 29 Nov 2026, https://github.com/lefttosolve2/open-math-agents/pull/60418, is explicitly flagged as a refutation of a mis-stated Lean formulation: it omits the exclusion and uses the excluded classical pointer strategy. This is credited, not used as an original source disproof. Our witness is not pointer following and refutes the original sparse Eq(5.20) with its exact normalization. No first-priority claim; external review pending.

## 1. Setup and exact normalization

For n prisoners with distinct keys 1,...,n hidden uniformly in N≥n boxes, let X_i∈[N] be the box holding key i. Thus (X_1,...,X_n) is a uniform ordered sample without replacement. Every prisoner may prearrange a plan but has no communication with the others during search and observes only the contents of boxes personally opened. A strategy is properly bounded if it necessarily finds all own keys by N attempts. In particular, any rule that never revisits boxes and continues through the remaining boxes until it finds its own key has this property. The source §2.1 footnote1 explicitly permits dependence on earlier observed boxes, and §4.4 example PF-1 counts past empty boxes; our adaptive memory condition is within this general model. The source discusses the three simple strategy classes and their variants, but Conjecture 5.1 quantifies over all properly bounded strategies other than its classical KS0 pointer-following strategy.

For a given strategy S, let W_S(a) be the number of own keys found by attempt a. Write P_S(a,w)=P(W_S(a)=w). The random benchmark RS uses independently sampled uniform box permutations by each prisoner; conditional on the complete assignment of keys, the independent success indicators are Bernoulli(p) with p=a/N. Their probabilities do not depend on this conditioned assignment, so unconditionally W_RS(a) is Bin(n,p).

The exact distance Eq(5.16) is
\[
 \epsilon_{S,RS}^{n,N}=\frac{1}{(n+1)N}
 \sum_{a=1}^N\sum_{w=0}^n|P_S(a,w)-P_{RS}(a,w)|.
\]
Equivalently, define genuine averaged total variation
\[
 D_{S,RS}^{n,N}=\frac1N\sum_{a=1}^N d_{\rm TV}(\mathcal L(W_S(a)),{\rm Bin}(n,a/N)).
\]
Then epsilon=2D/(n+1). This follows directly from the unambiguous Eq(5.16); the printed Eq(5.18) appears to have an upper summation index typo, immaterial here. Consequently epsilon≤2/(n+1) for EVERY S. The dense Eq(5.19) is automatic since n=N→∞; in fact every sequence n→∞, whatever N and S, satisfies epsilon→0. This mathematical identity does not imply convergence in distribution, distinguish efficient strategies or need the classical strategy exclusion. The genuinely nonvacuous sparse Eq(5.20) therefore concerns, in particular, fixed n and N→∞ (the stated ratio limit does not impose n→∞). Below we disprove precisely this regime. If an alternative interpretation imposed n→∞ separately, the literal epsilon convergence would be automatic there too.

## 2. Sparse original-metric counterexample

Take n=2, N=4m. Divide the boxes into disjoint ordered blocks A1,A2,B1,B2, each of size m. Prisoner 1 follows this rule:

* Search A1 in its fixed order, stopping if key1 is found.
* If still searching after m attempts and key2 was seen in A1, next search B1 in its fixed order. Otherwise next search A2.
* If still searching, scan every remaining previously unopened box in increasing label order.

Prisoner 2 uses the symmetric rule: begin B1; after m attempts if still searching, choose A1 if key1 was seen, and B2 otherwise; complete remaining boxes without repetition. Prisoners know the block partition and their own labels; they never exchange observations. This is a single plan for all budgets a, trivially properly bounded at N, and not the classical KS0 rule. It uses an admissible adaptive choice of next block from previously observed contents, no key-to-same-numbered-box convention. One may use four consecutive equal blocks by ordinary numeric labels. For all N not multiples of four, define any proper plan; failure along N=4m is sufficient for the claimed limit.

We first verify individual success marginal p=a/N for every a. Conditional on any personal history of opening j distinct boxes without finding own key, the own key is uniform among the remaining N−j labels (either other key is already observed or its remaining location is exchangeably distributed). The choice of next previously unopened box is then hit with conditional probability 1/(N−j). Multiplying failure probabilities gives P(T_i>a)=(N−a)/N. This standard deferred-decision argument holds for any deterministic properly bounded no-repeat strategy; also for external randomness independent of key assignment by conditioning on it.

For budgets a=m+l with 0≤l≤m, write A_i(l), B_i(l) for the first l boxes of the indicated block. Both prisoners succeed exactly in the disjoint cases below.

(i) The baseline case: X_1∈A1∪A2(l), X_2∈B1∪B2(l). In this case neither sees the other's key in the first block, so both follow the baseline routes (unless already stopped). There are a² ordered distinct pairs because the two baseline search sets are disjoint.

(ii) The switched case: X_1∈B1(l), X_2∈A1(l). Both failed their first-block own-key search while seeing the other's key, both switch, and both then find their own key. There are l² ordered distinct pairs.

To see exhaustion, if both succeed and prisoner 1 truly switches (has not yet found own key), then X_2∈A1 and own X_1∈B1(l); prisoner 2 cannot find X_2 in the baseline B blocks, so must also switch, and success forces X_2∈A1(l). Conversely, if prisoner 2 truly switches, the symmetric argument applies. If neither truly switches, both keys lie in their baseline sets. Earlier stopping introduces no extra case.

Thus with p=a/N,
\[
 P(W_S(a)=2)=\frac{a^2+l^2}{N(N-1)}=p^2+\Delta_{m,l},\qquad
 \Delta_{m,l}=\frac{a^2}{N^2(N-1)}+\frac{l^2}{N(N-1)}>0.
\]
By the exact individual marginals, E W_S(a)=2p. Solving the three probability masses gives
\[
 (P_S(a,0),P_S(a,1),P_S(a,2))
 =((1-p)^2+\Delta,\,2p(1-p)-2\Delta,\,p^2+\Delta).
\]
Therefore the l1 distance from the benchmark Bin(2,p) is exactly 4Δ and TV=2Δ on these budgets. In particular, on the precise source normalization,
\[
 \epsilon_{S,RS}^{2,4m}\ge\frac{4}{3N}\sum_{l=0}^{m}
              \frac{l^2}{N(N-1)}
 \longrightarrow\frac43\int_0^{1/4} t^2\,dt=\frac1{144}>0.
\]
All other budgets contribute nonnegative terms. Hence Eq(5.20) is false. At the fixed relative budget a/N=1/2 (l=m), P(both)→5/16, whereas the random strategy gives 1/4. Each individual's success is nevertheless exactly 1/2. The count dependence is jointly created by lawful observation of other keys, not by communication.

This also directly refutes the source's qualitative convergence-in-distribution interpretation for bounded prisoner population: in this fixed count space, convergence in law would force equality of these masses in the limit.

## 3. Dense average-total-variation obstruction, maximal even among nonadaptive plans

For n=N, let every prisoner use the same fixed complete order of boxes. At budget a, exactly a distinct assigned keys have been encountered, so W_S(a)=a deterministically. This is properly bounded and not KS0 (nor a strategy maximizing classical joint success ahead of N). Its TV from Bin(N,a/N) equals
\[
 1-\Pr\{{\rm Bin}(N,a/N)=a\}.
\]
For every δ∈(0,1/2), uniformly δN≤a≤(1−δ)N, Stirling's bounds give the central binomial mass O_δ(N^{-1/2}). Thus D_{S,RS}^{N,N}≥(1−2δ−o(1))(1−o(1)). Let δ↓0; D→1, its maximum possible limit. This coexists with the automatic epsilon≤2/(N+1), and shows why the normalization cannot establish genuine distributional equivalence. No disproof of the literal dense Eq(5.19) is asserted.

There is even an obstruction when every prisoner has a distinct opening order and the query sets are balanced across columns at half budget. Take even N, divide prisoners into equal groups U,V and boxes into equal blocks A,B. At a=N/2, each U prisoner queries exactly A in its own distinct permutation; each V prisoner exactly B, also in distinct permutations. If K U keys lie in A, exactly K V keys lie in B by counting, so W=2K is always even. Every row and column has a=N/2 query entries, yet TV from Bin(N,1/2) is at least 1/2, since the benchmark has half its mass on odd numbers. Thus balancing individual and aggregate search coverage alone cannot remove arithmetic dependence. This second illustration concerns one relative budget only; the common-order construction already establishes maximal averaged TV.

## 4. Sparse genuine TV nonconvergence even when n→∞

The normalized source epsilon necessarily tends zero if n→∞. Its genuine averaged-TV analogue remains false even with arbitrarily sparse growing populations.

Let n=2k→∞, N=4m→∞ with k²/N→0. Split prisoners into fixed pairs and run the Section2 protocol independently per pair, ignoring all keys except own and its paired partner. Other observed keys are treated as empty (they give no relevant signal). Each prisoner still uses a proper no-repeat plan. The assignment of all n distinct key locations can be coupled to n independent uniform box positions with total variation error at most n(n−1)/(2N)=o(1), because the ordered sample with replacement conditioned on distinctness has exactly the source law and the collision probability has that union bound.

In the independent-location auxiliary model, define the pair outcomes via the prescribed block rule (including a convention for coincident key locations: if both at same box, all labels are observed and any own label takes precedence). Distinct pairs' winner counts are independent and identically distributed. Within each pair, both-win cases as before, so for a=m+l,
P(both)=(a²+l²)/N²=p²+t², t=l/N. This remains exact because both successful cases have distinct positions. Marginals equal p by conditioning on the partner's position: until own key is found, the predetermined search order obtained by following the rule with only partner present is a complete permutation independent of own position. If own position is shared with partner, stopping there agrees with that permutation's rank. Thus mean of pair count=2p, variance
\[
 \sigma^2(p,t)=2p(1-p)+2t^2.
\]
The total count under independent locations has mean np and variance n[p(1-p)+t²]. Compare to Bin(n,p) variance np(1-p). For any sequence a/N→p∈(1/4,1/2), t→p−1/4>0. The independent pair sum scaled by √n about np converges by the bounded triangular-array CLT to centered normal variance p(1-p)+(p−1/4)². The benchmark converges to centered normal variance p(1-p). The variance difference gives distinct probabilities of a fixed central interval (e.g. scaled absolute value ≤1). The original no-replacement count differs in TV by o(1), uniformly over a, so this gives a strictly positive liminf TV at each such relative p.

For averaged TV, define g_N(p) to be the TV at a=ceil(pN), 0<p≤1. Then D=∫_0^1 g_N(p)dp. Fatou's lemma bounds liminf D below by the integral over p∈(1/4,1/2) of the difference of the two central-interval normal probabilities in absolute value, strictly positive since the variances differ continuously throughout that interval. This is a rigorous sparse growing-population separation for actual distribution comparison, while the source epsilon is forced to zero by normalization. No claim for arbitrary n=o(N) with n²/N not tending zero is needed.

## 5. Positive nonadaptive statement

Suppose every prisoner is given a complete search permutation independent of the key assignment (possibly jointly randomized, with arbitrary correlation among the chosen search orders). Conditional on these orders, an auxiliary iid uniform location per prisoner gives independent success indicators, each probability a/N. In that auxiliary model W is exactly Bin(n,p), regardless of the conditioned orders, also unconditionally. Conditioning key locations on being distinct gives the actual source law, and the same collision bound yields, uniformly a,
\[
 d_{\rm TV}(\mathcal L(W_S(a)),{\rm Bin}(n,p))
 \le \min(1,n(n-1)/(2N)).
\]
Consequently D→0 if n²/N→0. Moreover the exact source normalized epsilon satisfies
\[
 \epsilon_{S,RS}^{n,N}
 \le \min(2/(n+1),n(n-1)/(N(n+1)))\le \sqrt{2/N}
\]
for all n≤N: the min is bounded by the geometric mean and n(n−1)/(n+1)²≤1. Thus the literal sparse conjecture is uniformly true across all predetermined nonadaptive proper orders, even when n²/N does not vanish. It is the adaptive strategy class in the source's universally quantified assertion that invalidates Eq(5.20).

## 6. Summary of exact scope

The original Conjecture5.1 consists of one automatically true limit Eq(5.19) and one false limit Eq(5.20). The latter requires neither a large team nor the excluded KS0 strategy; two prisoners suffice. The natural unnormalized average-TV interpretation is false both at full occupancy and with a growing, very sparse team. These are mathematical statements about the uniform key-location model, not claims concerning biology, memory, the optimum of the full unconstrained game, or all possible rescaled probability metrics. If the authors intended only a joint limit n→∞, then their literal normalized conjecture is tautological, but their substantive distributional interpretation remains false. We have not asserted any priority over the existing classical 100-prisoner literature or the mis-formalized Left to Solve result.
