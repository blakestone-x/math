# Worst revealed order versus unknown arrival order in single-choice prophet stopping: exact minimax equality with identities, and sharp two-item anonymous loss

Independently audited mathematical manuscript, 25 December 2026. The exact frozen 13,139-byte original (SHA-256 415f24cce4831162ed02fc9d8b36d1ac2ec287f3caf10b589cf98c579d39cd1a) received two independent internal mathematical PASS reviews. This revision changes only status and prior-screening prose; the theorems and proofs are unchanged. No human external peer review or formal Lean verification is claimed. Literature priority remains provisional. We address the exact public statement of ORdős [Problem 63](https://ordos-problems.github.io/problems/random-order-vs-worst-case-known-order.html), contributed by Will Ma. Its machine-readable source record was fetched directly from the public ordos-problems/ordos-problems.github.io repository, default branch, independently of the rendered site. The precise JSON blob SHA-1 is 86aec14acec61f6563965de0c0c3fdeaafafa7ab, and the file is [api/problems/random-order-vs-worst-case-known-order.json](https://github.com/ordos-problems/ordos-problems.github.io/blob/main/api/problems/random-order-vs-worst-case-known-order.json). The record attributes this problem to Ma's *Online Resource Allocation* course notes, Appendix C, Prophet Inequalities problem 6, Equation (C.1), but does not provide a URL for that original appendix; our direct result claim is against the fully specified public record, not an independently read unpublished appendix.

The question compares unknown uniform arrival order with the minimum of optimal known-order rewards, for independent nonnegative random variables and one irrevocable choice. It does not explicitly specify whether arriving identities are observed. The source it cites, Ezra–Feldman–Gravin–Tang [arXiv:2202.09215](https://arxiv.org/abs/2202.09215), §2, explicitly assumes arriving identities are known in both order-information models. Under that standard convention we prove the comparison affirmatively in a stronger adaptive-order minimax form. Under the alternative anonymous (value-only) convention the comparison is false; we give a finite rational counterexample and the exact sharp two-item worst-case ratio 7/8. These distinctions concern the precise benchmark in Problem 63, not the order-competitive ratio against the best policy separately optimized for each actual permutation in Ezra et al.

The adjacent ORdős Problem 62 on deterministic ordinal thresholds is already solved by Zixuan He's *Deterministic ordinal thresholds have zero uniform prophet guarantee*, [WRS-P007150-v1](https://worldresearchstate.com/research/papers/WRS-P007150/v/1/), 10 December 2026. Its exact zero guarantee and randomized median contrast were independently rediscovered during this investigation; neither is claimed as new here.

## 1. Exact robust minimax equality with observed identities (Problem 63)

Let X_i, i∈I a finite set of labels, be independent nonnegative integrable random variables with their labelled distributions known. A selection algorithm may accept one revealed value irrevocably or take zero. For each deterministic permutation π of I let V(π) be the optimal expected reward given that order in advance. Let W(I)=min_π V(π). For arbitrary subsets S⊆I define W(S) similarly, with W(∅)=0.

**Theorem 1.** There is a deterministic order-unaware labelled policy guaranteeing W(I) against any distribution of arrival orders independent of the values, including unknown uniform order. Stronger, the same policy guarantees W(I) against an adaptive adversary that chooses the next remaining label based only on revealed past observations and any independent randomness, not on unobserved values. The exact minimax value against such an adversary is W(I). This answers Problem 63 affirmatively under the known-identity convention in Ezra et al., even without uniform-order averaging.

**Proof.** For each i let F_i(c)=E[max(X_i,c)], c≥0, a continuous nondecreasing function. For a known deterministic order π the first-step optimum satisfies V(iπ')=F_i(V(π')), by independence. Thus for each nonempty S, finite minimization and monotonicity give exactly

    W(S)=min_{i∈S} F_i(W(S\{i})).                                                           (1)

Indeed fix the first label i, choose the tail permutation minimizing its continuation value, and then minimize over first labels. This is a finite backward recursion, not an efficient-polynomial-time claim; it uses up to 2^n sets.

At a step with remaining labels S and newly revealed pair (i,x), accept iff x≥W(S\{i}); otherwise continue with the same rule on S\{i}. (At the final step accepting always is optimal by nonnegativity.) The policy needs no knowledge of the order among remaining labels. Prove its lower bound by induction on |S|, conditionally on the entire available past including prior rejected labels and values and the adversary's nonanticipating next-index selection. Unseen values retain their labelled independent distributions, because the next-index selection has not depended on them. Therefore by the induction hypothesis the continuation reward conditional on rejecting x is at least W(S\{i}). The expected reward before seeing x is at least F_i(W(S\{i}))≥W(S) by (1), for every possible next i. This proves the lower guarantee against every admissible adversary and hence also an unknown fixed or random order. For minimax equality the adversary can simply select an order achieving min_π V(π); no order-unaware policy can outperform the order-aware optimum on that order. □

The source comparison can also be written for uniform order using its unknown-order optimal value U(S)=|S|^−1 Σ_{i∈S} F_i(U(S\{i})), which obeys U(S)≥W(S) by induction from (1). Our robust proof does not require optimizing for the order law. It does require knowing the identity of the arriving item and all distributions, and not permitting the order chooser to inspect future realizations. It concerns only the single-choice expected-value objective, where continuation in the acceptance branch is zero. It does not prove an analogous statement for k>1, catching the maximum with maximal probability, or arbitrary feasibility families. It also does not improve the distinct order-competitive ratio min_π ALG(π)/V(π), whose denominator varies with π (Ezra et al., Definition 2.1 and Theorem 3.1). A guarantee to the constant minimum of V is weaker than a pointwise ratio-one guarantee.

## 2. Under anonymous observations the comparison reverses, with exact two-item constant 7/8

Now assume labels are not revealed, even though the list of independent distributions is known. Arrival order is an independent uniform permutation, and only the values are observed. This is a distinct information model, not the one explicitly used in Ezra et al. In the case of two independent nonnegative integrable items with means μ1≤μ2, write

    V12=E[max(X1,μ2)],   V21=E[max(X2,μ1)],   W=min(V12,V21).

The unknown-order anonymous policy after observing the first value x decides whether to take x or wait for the conditional expectation of the other value under the posterior identity law. If it waits, accepting the second nonnegative value is optimal. Denote its optimal expected reward by U.

**Theorem 2.** For two anonymous uniform-order items with W>0, the bound U/W≥7/8 holds and is sharp. In particular U need not be at least W. If W=0 both items have zero mean, so both rewards are zero.

**Proof.** For a finite strict counterexample, let X1 be 0 or 1 with equal probabilities and X2 be 1 or 3 with equal probabilities, drawn independently. Then μ1=1/2, μ2=2, and V12=2 (wait for the second) and V21=2 (take the first), so W=2. Without identities, the first observed value is 0, 1 or 3 with respective probabilities 1/4,1/2,1/4. Upon seeing 0, the remaining mean is 2; upon seeing 1, both possible identities are equiprobable and the remaining mean is (2+1/2)/2=5/4; upon seeing 3, the remaining mean is 1/2. Hence U=(1/4)·2+(1/2)·(5/4)+(1/4)·3=15/8<2. This computes the global Bayes optimum, not just a static threshold's performance.

For the general sharp bound let P_i be the distribution of X_i and ν=P_1+P_2. Write f_i=dP_i/dν, so f_1+f_2=1 ν-almost everywhere. The law of the first anonymous observation is ν/2 and its conditional continuation mean is μ2 f_1(x)+μ1 f_2(x). Thus

    U = (1/2) ∫ max(x(f_1+f_2), μ2 f_1+μ1 f_2) dν.

By contrast

    (V12+V21)/2 = (1/2)∫ [max(x,μ2)f_1+max(x,μ1)f_2] dν.

When x≤μ1 or x≥μ2 these integrands agree, since the optimal action is the same for either identity. For μ1<x<μ2, their difference (before the factor 1/2) is exactly min((μ2−x)f_1,(x−μ1)f_2). Therefore the awareness loss from the averaged known-order value is t/2, where t is the total mass of the finite positive measure

    dℓ(x)=1_{μ1<x<μ2} min((μ2−x)f_1(x),(x−μ1)f_2(x)) dν(x).                                (2)

If μ2=0, all variables vanish. Otherwise divide all values by μ2, so μ2=1, μ1=u∈[0,1]. Cases u=0 or1 give t=0: for u=1 the open interval is empty, and for u=0 the first distribution is concentrated at x=0. If t=0 the bound is immediate. If t>0, the normalized measure ℓ/t is a probability on (u,1); denote its mean by z. By (2) and nonnegativity of X1,

    ∫ x/(1−x) dℓ ≤ ∫ x dP1 = u,
    ∫ 1/(x−u) dℓ ≤ ∫ dP2 = 1.

Both integrands on the left are convex on (u,1); Jensen gives t z/(1−z)≤u, t/(z−u)≤1. Consequently

    t ≤ min(u(1−z)/z, z−u) ≤ √u−u ≤ 1/4.                                                   (3)

The intermediate bound follows by splitting z≤√u and z≥√u (the second expression increases, the first decreases, and they agree at √u). The final bound follows by maximizing q−q² over q=√u∈[0,1]. Returning to original units, t≤μ2/4, so U≥(V12+V21)/2−μ2/8. Since each known-order value is at least μ2 (under order 12 wait, under order 21 take the first item), W≥μ2; the claimed lower bound U≥7W/8 follows.

For sharpness take X1=0 or1 fairly; independently X2=1 with probability 1−ε and X2=1+1/ε with probability ε for ε∈(0,1). Again μ1=1/2, μ2=2 and both known-order optima exactly equal 2. The overlap in the open interval (1/2,2) occurs at x=1 and yields t=min((2−1)/2,(1−1/2)(1−ε))=(1−ε)/2. Hence U=2−(1−ε)/4, so U/W=7/8+ε/8. Let rational ε decrease to zero. This attains the lower constant as an infimum of bounded finite-support instances (each instance bounded, not a common support bound). □

The two-item sharp constant is specifically for the ratio to the worst revealed-order optimum, not the prophet maximum and not the true realized identity's clairvoyant optimal policy. For more than two anonymous items the exact worst ratio is not established here. The counterexample suffices to refute the universal anonymous interpretation of Problem 63. It is not a counterexample to its standard labelled interpretation.

## 3. Source and prior screening

- Exact catalogue statement: ORdős 63 public JSON path link above, status open and zero submissions in the fetched snapshot. The direct repository metadata says generated 9 November 2026; the individual blob is fixed by the hash in the introduction. The full statement explicitly uses nonnegative product distributions and the single-choice expected-value objective. The contributor's original course appendix is cited but not independently accessible in our search; any formulation difference remains a source limitation.
- Ezra, Feldman, Gravin, Tang, *On the Significance of Knowing the Arrival Order in Bayesian Online Settings*, [arXiv:2202.09215](https://arxiv.org/abs/2202.09215), §2 PDF p7 explicitly gives known identity on every arrival in their framework. Definition 2.1 compares pointwise order-specific rewards, not the constant minimum benchmark asked by Ma. Theorem 3.1 provides a nontrivial order-competitive guarantee, unchanged by our simpler minimax equality. Their recursion uses remaining distributions but the present min-over-permutations identity is not claimed to be the same theorem.
- Esfandiari et al. [arXiv:1507.01155](https://arxiv.org/abs/1507.01155), Azar–Chiplunkar–Kaplan [arXiv:1711.01834](https://arxiv.org/abs/1711.01834), standard prophet-secretary guarantees relative to the prophet, not this minimax benchmark. No priority claim for the standard finite Bellman recursion.
- Conventional searches of the exact problem title/ID, unknown versus worst-known order, anonymous two-item 7/8 did not identify a matching proof of Problem 63. Internal exact repository search ORDOS-063 returned zero. Indexed alternate-catalog domain searches found no exact matching result on this comparison (not exhaustive direct coverage). The separate priority lane reports zero direct World Research State results for exact unknown-random-versus-worst-known-order related queries; the broader exact queries 'prophet unknown order worst known order' found one unrelated last-success rule, 'prophet anonymous two item sharp' and 'ORDOS-063' found zero. The adjacent He [WRS-P010225-v1](https://worldresearchstate.com/research/papers/WRS-P010225/v/1/), 18 December 2026, *The loss of informed prophet gains under realisation-dependent ordering*, was directly checked by the independent prior lane: it treats Banerjee–Jiang–Munagala §7 unknown utility and almighty ordering that sees all draws, against an informed worst-fixed-order utility benchmark. It is distinct from the known-utility, nonanticipating-order and anonymous two-item problems here. No claim is made in its anticipatory setting. Literature priority remains provisional. The two independent internal mathematical reviews passed the frozen candidate; the limitation that the original unpublished course appendix was not independently accessed remains. The two labelled/anonymous conclusions and the quantitative two-item refinement concern one source question, not a solution of the unrelated multi-choice or full anonymous prophet problems.


Review receipts accompanying this manuscript:

- [Director independent mathematical audit](audit-director.md).
- [Predual3 independent mathematical audit](audit-predual3.md), 7,437 bytes SHA-256 b435408e61e9039b8e659729ac7125b9789cea9378921b5154375de3376a206a.
