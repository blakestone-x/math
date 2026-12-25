# Exact finite-ground-set rank-one contention resolution against activation-visible adversaries

Mathematical manuscript, 25 December 2026. Two independent internal mathematical reviews passed the exact preceding version (source SHA-256 638ae66cd194dbe5fd9e6e0ddf71d9aa3077ebc28bcdf3613878ae49ec7416a8). Priority remains provisional; no external expert acceptance or machine-verified proof is asserted. Review receipts accompany this manuscript: `Livanos-Ma-ORDOS65-Rank-One-OCRS-Director-Independent-Cold-Audit-20261225.md` and `Livanos-Ma-ORDOS65-Rank-One-OCRS-Independent-Recovery4-Cold-Audit-20261225.md`.  The finite-ground-set worst-instance selectability of arbitrary rank-one online contention resolution schemes (OCRSs) is determined exactly in two adversary models: the adversary observes the active set and either does or does not know the algorithm's random seed. In both models the optimum constant for N≥2 labels is (1−1/N)^(N−1), tending to 1/e. A simple greedy randomized omission of one label achieves the sharp finite-N bound. In the seed-visible model, an arbitrary history-dependent scheme is in fact pointwise dominated for robust selection by a greedy scheme; this last result holds for arbitrary, not necessarily independent, active-set laws. The upper-bound mechanisms below explicitly credit Livanos, Dinev–Weinberg and Gupta–Hu–Kehne–Levin.

## 1. Source, scope, and setup

Vasilis Livanos, *Simple and Optimal Greedy Online Contention Resolution Schemes*, NeurIPS 2022, [arXiv:2111.13253](https://arxiv.org/abs/2111.13253), Theorem 1.1 constructs a 1/e-selectable greedy rank-one OCRS; Theorem 1.3 rules out higher constants for greedy OCRSs; Section 4 and Lemma 4.1 give an exact finite-N upper bound on the uniform activation instance. His thesis *Optimal Stopping Problems and Combinatorial Optimization under Uncertainty* ([primary PDF](https://vaslivanos.github.io/theses/PhD_Thesis.pdf)), Chapter 4 (PDF p.70) describes an almighty adversary knowing all realizations and potential algorithm coins. Section 6.4 (PDF p.106, printed p.99), Question 6.7 asks whether 1/2-selectability is achievable for matroids against almighty adversaries or whether their power exceeds that of online adversaries. Question 6.8 asks whether greedy schemes are optimal in the almighty model for general feasibility constraints. The present answer is negative to Question 6.7 already for rank one; it addresses Question 6.8 only in rank one. The separate [ORdős record 65](https://ordos-problems.github.io/problems/ocrs-rank1-almighty-adversary.html), attributed to Will Ma, explicitly distinguishes the established greedy bound from arbitrary online rules, and asks that seed visibility be specified. The latter catalogue is a public secondary problem formulation, not a new primary theorem or an assertion that the original unpublished notes have been inspected.

The exact upper-bound method for adversaries that observe activations was developed in a related setting by Atanas Dinev and S. Matthew Weinberg, *Simple and Optimal Online Contention Resolution Schemes for k-Uniform Matroids*, ITCS 2024, [arXiv:2309.10078v2](https://arxiv.org/abs/2309.10078). Their §5 (Lemmas 5.10–5.13) uses symmetry of an active-first revelation prefix, worst-position placement of the target, and the budget on all-active acceptance marginals, for the instance N=2k. Their asymptotic upper bound is 1−Ω(√(log k/k)). Our rank-one seed-hidden upper bound is a finite specialization/generalization of this mechanism to x_i=1/N, reducing to the maximum mass of a shifted binomial distribution; it is not a claim to introduce active-first prefix averaging. Anupam Gupta, Jinqiao Hu, Gregory Kehne and Roie Levin, *Pairwise-independent contention resolution*, Math. Program. 216 (2026), 295–338 ([DOI](https://doi.org/10.1007/s10107-025-02253-w), online 2025), Appendix 1.5, Lemma A.14 and following argument, fix the seed and use conflicting pairwise dominance requirements to obtain a 1/4 upper bound for general rank-one OCRSs in the pairwise-independent model. Our arbitrary-law greedy domination uses the same basic indistinguishability of first active revelations, in the form of a pointwise conversion independent of the activation law. Their PI result does not use product-law binomial counts, and no claim to improve their 1/4 worst-case PI constant is made.

Let N be a positive integer, ground set E={1,…,N}, and x∈[0,1]^N with Σ_i x_i≤1. Unless otherwise specified, the active set R⊆E is obtained by independent Bernoulli draws with activation probabilities x_i. The scheme knows E and x. At each of N steps an unrevealed label is presented, together with its active/inactive indicator. The scheme may use arbitrary observation history and randomness independent of R; it must irrevocably accept/reject the presented element, accepting only active elements and accepting at most one. It receives no future activations, no total active count and no announcement of the remaining active order. These restrictions are the standard rank-one OCRS information model, in contrast with offline contention resolution. A scheme is c-selectable against a specified class of adversaries if for EVERY admissible adversary and EVERY i with x_i>0, its probability of selecting i conditional on i∈R is at least c. The adversary may be chosen to minimize that particular marginal; no one adversary must simultaneously minimize all marginals. Randomized policies may be represented as deterministic decision trees conditional on an independent random seed, with the seed specifying all coins even for histories not realized.

We distinguish:
- (V) A seed-visible activation-visible adversary, which observes R and the seed and may choose the whole label permutation using both. Even adaptive choices are included because conditional on the seed and R a complete adaptive run determines a permutation.
- (H) A seed-hidden activation-visible adversary, which observes R, not the seed, and may commit to a permutation based on R before any observations. The upper bound already holds against this weaker adversary; the lower bound holds even for (V). Thus a stronger seed-hidden adversary that also adapts to past algorithm decisions has the same worst-instance constant.

For either model a guarantee is required on every feasible x, but the scheme may depend on x. Write C_N^V,C_N^H for the largest such guarantees at the fixed ground-set size N.

## 2. Pointwise rank-one reduction to greedy schemes

**Theorem 1.** In model (V), for ANY distribution of R independent of the policy seed and any rank-one policy A, there exists a randomized greedy policy B such that, for each seed, active set and label i, if A necessarily selects i against every revelation order then B necessarily selects i against every revelation order. Consequently B dominates all worst-order conditional selection probabilities simultaneously. In particular the sets of achievable downward-closed achievable robust guarantee vectors for greedy and arbitrary policies coincide, without independence assumptions.

**Proof.** Fix one value ω of the seed. Define an eligibility set S(ω) consisting of those labels i that A would accept if the very first revealed label were i and it were active. That first decision is independent of other active states by the information restriction. If an activation is impossible under the given law, the corresponding first decision can be defined as rejection and never matters. Now fix an actual active set R.

Suppose i∈R is necessarily selected by A for all revelation orders. In particular, in the order starting with i it must accept i straightaway; hence i∈S(ω). If there is a distinct j∈S(ω)∩R, reveal j first instead. The policy accepts j, after which it cannot accept i under the rank-one constraint. This contradicts necessity of selecting i. Therefore R∩S(ω)={i}.

Define B to sample ω from the same seed distribution, precompute S(ω), and accept the first active element belonging to S(ω), if any. It is greedy for the downward-closed family {∅}∪{{i}:i∈S(ω)} and selects i for all orders exactly when R∩S(ω)={i}. The claimed implication is proved pointwise.

To identify worst-adversary probabilities, for a fixed i first minimize the indicator of acceptance of i over the finitely many label permutations at each realization (R,ω). A measurable minimizer exists by choosing the first one in a fixed enumeration. Thus the infimum over visible-seed adversaries is exactly the probability of necessary selection, conditional on i∈R. Taking conditional probabilities proves simultaneous domination. □

**Comments.** This is a structural theorem rather than only a numerical bound. It does not assert such a domination for model (H), where the order cannot be chosen separately for every seed. Even with correlated R, it gives an exact linear program for maximizing common robust selectability: choose weights w_S≥0, Σ_{S⊆E}w_S=1, maximizing c subject to Σ_S w_S P(R∩S={i}|i∈R)≥c for each positive activation probability. The proof is meaningful for arbitrary activation law and known probabilities; the new finite-N constant below uses product activation. For independent activations the conditional probability is 1_{i∈S}∏_{j∈S\{i}}(1−x_j). This recovers the greedy LP already described in Livanos §4 for the symmetric case.

## 3. Exact finite-N lower bound with one omitted label

**Theorem 2.** For N≥2, C_N^V≥c_N:=(1−1/N)^(N−1). The same policy satisfies model (H) and every intermediate model; it is greedy, with at most one label excluded from its eligibility set in the nondegenerate full-load case. For N=1 the exact guarantee is one.

**Proof.** First suppose Σ_i x_i=1 and no x_i=1. Let D=1−Σ_i x_i²=Σ_i x_i(1−x_i)>0. Choose independently of R one omitted label J with

    P(J=j)=x_j(1−x_j)/D.

Accept the first active element in E\{J}, if one exists. In particular the choice of J may be revealed to the adversary. Conditional on i active, it must be selected whenever i≠J and all other eligible labels are inactive. This is also exactly the event of selection for all possible orders. By independence,

    P(i necessarily selected | i active)
      = Σ_{j≠i} [x_j(1−x_j)/D] ∏_{ℓ≠i,j}(1−x_ℓ)
      = [∏_{ℓ≠i}(1−x_ℓ)/D] Σ_{j≠i}x_j
      = ∏_{ℓ=1}^N(1−x_ℓ)/D
      =: c(x).                                                     (1)

Thus the common guarantee is explicit for every feasible nondegenerate full-load vector. Zero coordinates simply give zero chance of omission and need no guarantee of their own.

We show c(x)≥c_N by repeated pair averaging. Fix two coordinates a and b of sum s and product t. Write P_0=∏_{rest}(1−x_j)>0 and Q_0=Σ_{rest}x_j². Holding all other coordinates fixed, the right side of (1) is

    P_0(1−s+t)/(1−Q_0−s²+2t).

Where defined, its derivative in t has numerator

    P_0 [1−Q_0−s²−2(1−s)]
      = −P_0[(1−s)²+Q_0] ≤ 0.

The denominator is positive because the vector remains nondegenerate under balancing. Replacing a,b by s/2,s/2 increases t, so does not increase the ratio. For rigor, iteratively average the largest and smallest coordinates. The sum of squares decreases at each step by half the squared gap, so the gap tends to zero (the sum of squares is bounded below) and the sequence converges to the all-equal vector. Continuity of the ratio at that vector proves

    c(x) ≥ c(1/N,…,1/N)
         = (1−1/N)^N/(1−1/N)
         = c_N.                                                     (2)

For N=2 the derivative vanishes because s=1 and there are no remaining coordinates, giving the same conclusion. If some x_i=1 the others have zero probabilities, so accepting that sole possible active element is sufficient.

If Σ_i x_i<1, choose a vector y≥x in [0,1]^N with Σ_i y_i=1 and no coordinate equal to one. Such y exists for N≥2: use y_i=x_i+t(1−x_i), where t=(1−Σ_i x_i)/(N−Σ_i x_i)∈(0,1) and every x_i<1. Choose the omitted label according to y and use exactly the same greedy policy on the actual x-activations. For each i with x_i>0 and each j≠i, the conditional probability that all other eligible elements are inactive under x is a product of factors (1−x_ℓ), at least the corresponding product for y. Thus (1) for the actual x event is bounded below by c(y)≥c_N. If all x_i=0 the constraints are vacuous. This proves the lower bound. A singleton ground set is handled by accepting its active element. □

## 4. Exact upper bound even without seed visibility

**Theorem 3.** For every N≥2 one has C_N^H≤c_N, for arbitrary randomized history-dependent policies. Hence C_N^V=C_N^H=c_N, and their infimum over finite N is 1/e.

**Proof.** Consider the single instance x_i=1/N for every i. Let A be any scheme, with independent seed. As a test experiment, present all N labels in a uniformly random order, with every label active. Write a_m for the probability (over the random permutation and the seed) of accepting the element at position m. The test input is a possible realization of the actual independent activation law (its probability is positive). On every complete test path the policy accepts at most one element, so a_m≥0 and Σ_{m=1}^N a_m≤1.

For each fixed target i, use the following seed-hidden randomized adversary. On the event i is active, first reveal all other active labels in a uniformly random order, then reveal i, then the inactive labels in arbitrary order. On the complementary event choose any order. This adversary chooses independently of the seed, using only R and additional independent randomization. Conditional on i active, the number M of active labels has shifted-binomial law

    P(M=m)=p_m=binom(N−1,m−1)(1/N)^(m−1)(1−1/N)^(N−m),
    1≤m≤N.

Average the target-i conditional probability of selection over i uniform in E (this averaging is a proof device, not a target supplied to the scheme). Conditional on M=m, the active set consists of i and a uniformly random (m−1)-subset of E\{i}. Because i is uniform and the other active labels are uniformly ordered, the first m revealed labels, all active, are a uniformly random ordered m-tuple of distinct labels, with the target i last. This is exactly the prefix distribution in the all-active test experiment at position m. The seed has the same independent distribution in both experiments. By the nonanticipation restriction, the probability of selecting i at that position is the acceptance marginal a_m in the test experiment: the scheme does not see which later labels are inactive, the count M, or the fact that this prefix was selected by the adversary.

Therefore the average, over targets, of conditional adversarial selection probabilities is Σ_{m=1}^N p_m a_m. The ratio of successive shifted-binomial probabilities is

    p_{m+1}/p_m=(N−m)/(m(N−1)),      1≤m<N,

equal to one at m=1 and at most one thereafter. Thus p_m≤p_1=c_N for every m, giving

    (1/N) Σ_i P(A selects i | i active, adversary for i)
      = Σ_m p_m a_m
      ≤ p_1 Σ_m a_m
      ≤ c_N.

At least one fixed target i has conditional selectability at most c_N against its adversary. If only deterministic adversaries are allowed, for each R containing this fixed i choose the permissible order minimizing the probability over the seed of accepting i. The set of orders is finite, so this can only reduce the target probability relative to the randomized order above. On R not containing i any order suffices. The adversary is deterministic and uses no seed information. This proves the upper bound even in (H).

Theorem 2 gives the lower bound even in (V); comparing the nested adversary classes proves equality. Finally (1−1/N)^(N−1) tends to e^(−1) and is greater than e^(−1) for N≥2, since log(1+u)<u for u>0 applied to u=1/(N−1). □

## 5. Consequences and priority

The universal seed-visible constant is 1/e as suggested by the already-known greedy result, and allowing arbitrary additional online histories and randomization cannot raise it. Even hiding the seed does not help against an adversary informed of all activations when comparing worst instances. For example N=3 gives 4/9<1/2, already ruling out 1/2-selectability for general matroids under either activation-visible convention by taking a rank-one uniform matroid. This is not a claim about an adversary whose order is fixed before all activation draws, or an online adversary that sees only past observations, for which the known rank-one 1/2 guarantees concern different information. Nor is it a claim about prophet approximation in the almighty model: per-label OCRS selection guarantees and total expected reward guarantees are different; the Dinev–Weinberg paper expressly distinguishes them.

The finite symmetric upper bound for greedy schemes is prior in Livanos Lemma 4.1; the active-first symmetrization and all-active marginal upper constraint are prior in Dinev–Weinberg §5, which here yields the exact arbitrary-policy rank-one obstruction in a different parameter regime. The fixed-seed indistinguishability argument for pairs is prior in Gupta–Hu–Kehne–Levin Appendix 1.5. Relative to these, the theorem package places the arbitrary-policy greedy equivalence for arbitrary rank-one activation laws, exact finite-N worst-instance equality in both seed visibility models, and the common-guarantee one-omission rule in one precise statement. No first proof of the rank-one greedy 1/e limit or new general-k asymptotic obstruction is claimed. The stronger arbitrary-matroid greedy optimality question in Livanos's Question 6.8 remains outside this result.

Priority searches on the exact terms Livanos rank-one/general almighty OCRS, the source question and rank-one finite ground-set formula, related OCRS/prophet papers, and indexed alternate repositories (Zenodo, HexagonMath, EvidencePress, certXiv) found the cited prior works, the public ORdős record, and no exact full finite-N package. An independent direct World Research State catalogue screen found no matching record for ORdős65, Livanos Question 6.7, and rank-one almighty OCRS. Internal exact author search in the existing research repository gave no hit. These are provisional screens; incomplete indexing and alternate terminology can miss earlier results. No absolute novelty, machine verification, external expert review, or publisher correction is asserted. 
