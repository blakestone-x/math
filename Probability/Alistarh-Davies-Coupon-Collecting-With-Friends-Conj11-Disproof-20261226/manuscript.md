# Coupon collecting with friends: disproof of the exchange-round conjecture and an optimal-order averaging protocol

Research manuscript, December 26, 2026. Independently internally audited; no first-priority or external-review claim.

## 1. Source and theorem

Dan Alistarh and Peter Davies, *Collecting coupons is faster with friends*, SIROCCO 2021, LNCS 12810, pp.3–12, DOI 10.1007/978-3-030-79527-6_1; arXiv:2112.05830 (https://arxiv.org/abs/2112.05830). We use arXiv numbering; Conjecture11 on printed p.8 (conference version Conjecture1, accessible via https://research-explorer.ista.ac.at/download/9620/9621) proposes an Ω(m log(mn)) necessary exchange-round count for constant success probability when the sampling count has the optimal order O(n+n log n/m).

In the exact §1.1 model, m collectors independently each draw r_c coupons uniformly with replacement from n types. After sampling, r_e independent uniformly chosen pairs of distinct collectors interact sequentially; the pair may exchange any coupons however desired. Only final full collections matter. There is no capacity bound on a pair exchange and no stipulation that collectors permanently retain already obtained coupons. We give two causal protocols, one of which even retains every first acquired coupon.

Theorem A (optimal-order exchanges even with a growing group). Suppose m=m(n)→∞ with m log m=o(log n). There is a deterministic choice of sample and exchange round budgets
 r_c=(1+o(1)) n log n/m,     r_e=O(m log m),
and an online pairwise integer-averaging protocol such that every collector finishes with each of the n coupon types, with probability tending to one. Conversely, any protocol with r_c=O(n+n log n/m) must use Ω(m log m) exchanges to achieve positive constant success probability in this regime. In fact r_e≤(1/2−ε)m log m implies success probability tending to zero for any fixed ε>0. All logs in this paper are natural. The sampling leading constant 1 is also necessary for a positive constant success probability.

Theorem A also yields r_c=O(n+n log n/m), r_e=O(m log m) and success probability tending to one whenever m log m=O(log n) with m→∞ (not necessarily little-o). The optimal leading collection constant is asserted only in the little-o case.

As an immediate counterexample to Conjecture11, take m=floor((log n)^{1/3}). Both n and m grow, r_c=o(n log n), and the protocol uses r_e=O(m log m)=o(m log(mn)) with probability tending to one, which is stronger than the requested constant success guarantee.

Theorem B (duplicate-only counterexample in broader group range). Under the authors' sampling budget r_c≥36(n+n log n/m), their own monotone duplicate-transfer protocol succeeds with probability at least
 1− n exp[−r_c m/(9n)] − m 2^m exp[−2r_e/(3m)],
for m≥3. In particular r_e=3m² (rounded up) gives success probability tending to one for m→∞, independently of n. When m=o(log n) this is o(m log(mn)), hence also disproves Conjecture11 without ever giving away a collector's last copy of a coupon. Together with the source Theorem7, one obtains the upper exchange order O(m min(m,log(mn))) at constant success and its stated sampling budget. Neither theorem asserts the authors' stronger failure-probability ≤1/n guarantee with the reduced exchange budget, so their Theorem10 remains untouched. Intermediate growth regimes are not fully characterized.

## 2. Simultaneous integer averaging

Fix m≥3. At each pair interaction {a,b}, for every coupon type independently redistribute the two collectors' total count so the two resulting counts differ by at most one. For definiteness the lower-labelled collector takes the floor and the higher-labelled the ceiling. This is a deterministic causal local protocol using only their current counts; it transfers actual copies, preserves all totals and keeps every count a nonnegative integer. It does not require advance knowledge of the random interactions or centralized information. It may temporarily reduce a singleton count to zero, which is permitted by the exact formal model; Theorem B handles the stricter duplicate-only rule.

For each coupon type let x_t∈Z_+^m be the column vector of counts after t exchanges, and x_0 the sampled counts. If e={a,b} is the tth pair, let A_e be the real symmetric doubly stochastic averaging matrix, replacing coordinates a,b by their arithmetic mean and leaving the others alone. Then
 x_t=A_{e_t}x_{t−1}+η_t,
 where |η_{t,i}|≤(1/2) 1_{i∈e_t}.
The two nonzero rounding errors, if any, are opposite and sum to zero.

Let P_t=A_{e_t}⋯A_{e_1} and J=11^T/m. Independently of any coupon counts, we will establish a pair-sequence event on which, simultaneously for every nonnegative initial integer vector and for all possible rounding choices with these error bounds,
 min_i x_{t,i} ≥ (1/(2m)) Σ_j x_{0,j} − C log m. (1)
Thus the resulting success probability will not deteriorate when the number n of coupon types is huge.

### 2.1. Real averaging matrices mix in Frobenius norm

For any deterministic real y with Σ y_i=0,
 ||A_{ab}y||₂² = ||y||₂²−(y_a−y_b)²/2.
Since Σ_{a<b}(y_a−y_b)²=m||y||₂², a uniformly random unordered pair yields
 E ||A_e y||₂² = (1−1/(m−1)) ||y||₂². (2)
Every column of P_{t−1}−J has coordinate sum zero. Because A_e J=J, conditional application of (2) to each column and iteration give
 E ||P_t−J||_F²=(m−1)(1−1/(m−1))^t,
using ||I−J||_F²=m−1. Let t=ceil(8m log m). Then
 P(||P_t−J||_F≥1/(2m)) ≤ 4m²(m−1) exp[−t/(m−1)] ≤ 4m^{−5}.
On the complementary event every matrix entry of P_t is at least 1/(2m). This is a simultaneous statement for every nonnegative input vector, not an estimate separately union-bounded over coupon types.

### 2.2. A common rounding-error envelope

Define b_0=0 in R_+^m and
 b_s=A_{e_s} b_{s−1}+(1/2)1_{e_s}.
Coordinatewise induction using nonnegativity of A_e gives
 |x_s−P_s x_0|≤b_s
for every input and every sequence of such rounding errors. This envelope is determined solely by the interaction history, not coupon counts.

For any θ>0 and potential Ψ(b)=Σ_i exp(θ b_i), the updated two coordinates are both (b_a+b_b)/2+1/2. By convexity,
 exp(θ b'_a)+exp(θ b'_b)≤ e^{θ/2}[exp(θ b_a)+exp(θ b_b)].
All remaining summands are unchanged. Conditional on the past, uniform pair endpoints imply
 E(Ψ(b_s)|history)≤ [1+(2/m)(e^{θ/2}−1)] Ψ(b_{s−1}).
Consequently
 E Ψ(b_t)≤m exp[(2t/m)(e^{θ/2}−1)].
Choose θ=1. For t=ceil(8m log m), 2t/m≤16log m+2/m. Since e^{1/2}−1<1, this bound is ≤e^{2/m} m^{17}. Markov's inequality gives
 P(max_i b_{t,i}> 24 log m) ≤ e^{2/m}m^{−7}.
Combining with the real mixing event proves (1) with C=24, outside a set of pair sequences of probability at most 4m^{−5}+e^{2/m}m^{−7}. This event works for all types simultaneously and all possible initial allocations.

In particular, if every coupon type is sampled at least
 a_m=ceil[2m(24 log m+1)]
times globally, then all final integer counts are at least one on that event. There is no need for a union bound in n across the exchanging phase.

## 3. Sampling at the sharp leading constant

Set L=log n and a=a_m. Under m log m=o(L), a=o(L). Choose
 λ=L+2a log(eL/a)+2√L,     r_c=ceil(n λ/m).
For sufficiently large n, a<L and λ/L→1, since (a/L)log(eL/a)→0. For any fixed coupon type its total count over all m r_c samples is Bin(m r_c,1/n), of mean λ'≥λ. The Chernoff lower-tail estimate, valid for a<λ, is
 P(total≤a) ≤ exp[−λ+a+a log(λ/a)].
For clarity it follows by Markov applied to e^{−t total} with t=log(λ/a)>0, and the binomial product bounded by exp[λ'(e^{−t}−1)]≤exp[λ(e^{−t}−1)]. For large n, λ≤2L, so the exponent is at most
 −L−2√L−2a log(eL/a)+a log(2eL/a)
 =−L−2√L−a log(eL/a)+a log2
 ≤−L−2√L.
Union over n types shows P(some total<a)≤exp(−2√L). Combined with the common pair-sequence event from §2, this proves success probability tending to one. Since m log m=o(L), the ceil errors in r_c are negligible and r_c=(1+o(1))nL/m.

If instead m log m=O(L), then a=O(L). Choose λ=C L with a constant C sufficiently large (depending only on a bound for a/L), for example so λ≥4 a and λ≥8 L; the standard multiplicative Chernoff estimate yields P(total<a)≤e^{−λ/4}≤n^{−2}. The same protocol works. This proves the order-scale extension.

Necessity of leading constant when m log m=o(L): even allowing unlimited exchanges, at least one copy of every type must occur in the total samples. If m r_c≤(1−ε)nL along a sequence, for fixed ε>0, let I_α indicate a globally missing coupon. Its expectation is (1−1/n)^{m r_c}, hence expected number of missing types tends to infinity. For distinct types their joint missing probability is (1−2/n)^{m r_c}≤(1−1/n)^{2m r_c}, so the indicators are nonpositively correlated. The variance of their sum is at most its mean; Chebyshev then implies the probability that none are missing tends to zero. Thus leading constant at least one is required for success bounded below by a positive constant. No statement about optimal lower-order centering is made.

## 4. Lower bound on exchange rounds

The authors' Lemma9 already gives the order Ω(m log m) when r_c=n log n−ω(n). We include an independent short proof sharpening the constant on the necessary side and verifying its applicability here.

Under r_c=O(n+nL/m) and m→∞, m log m=O(L), we have r_c=o(nL), so the probability a fixed collector has already completed their collection tends to zero by the same missing-type second moment as in §3. Markov's inequality implies that with probability 1−o(1), at least m/2 collectors are incomplete when exchanges begin. Conditional on the samples, select any subset S of floor(m/2) of these (when it exists). The exchange schedule is independent of the samples.

For a given v∈S, probability it participates in no exchange among r_e=t rounds is p=(1−2/m)^t. For distinct v,w, the joint probability neither participates is [(m−2)(m−3)/(m(m−1))]^t, which is at most p² since m(m−3)≤(m−1)(m−2). Thus the number U_S of untouched incomplete collectors satisfies E U_S=|S|p, Var U_S≤E U_S. If t≤(1/2−ε)m log m, then p≥m^{−1+2ε+o(1)} since log(1−2/m)=−2/m+O(1/m²), so E U_S→∞ uniformly in S. Chebyshev gives P(U_S=0 | samples)≤1/E U_S=o(1). Every untouched incomplete collector necessarily remains incomplete under any exchanges elsewhere. Removing sample conditioning proves the stated necessary lower bound. Thus Theorem A attains the optimal order of exchanges in its regime, not merely a counterexample via an intermediate upper bound.

## 5. Duplicate-only protocol

We now prove a different simultaneous pair-sequence event which strengthens the analysis of the original monotone protocol. As in Alistarh–Davies Theorem7, call a collector bad for a fixed coupon type when initially holding fewer than two copies. A collector initially has Bin(r_c,1/n) copies of this type, mean μ=r_c/n≥36. Its bad probability is less than exp(1−μ/2) by multiplicative Chernoff at a count of 1. These bad events are independent across collectors for the fixed coupon type. A union bound over all subsets of ceil(m/3) collectors gives
 P(at least m/3 bad) ≤2^m exp[(1−μ/2)m/3]
                     ≤exp(−μ m/9),
since μ≥36 and log2+1/3<2≤μ/18. Thus with probability at least 1−n exp(−r_c m/(9n)), simultaneously every type has fewer than m/3 bad initial collectors. The estimate is the same quality as the source, and we use this source mechanism, not claim it new.

The source's greedy duplicate rule transfers a copy of any type from a holder with at least two copies to a collector with zero whenever the pair meets. All types can be processed simultaneously because they are different physical copies. A collector never gives away its last copy. For each type separately, its initially good set can lose a good collector only by supplying an initially missing collector, and each such missing collector can receive at most once. No new good holder appears because only a collector having zero is supplied one copy. Therefore the set of good holders is decreasing over time and its final size is greater than m/3: initially there are more than 2m/3 good holders, and fewer than m/3 possible missing recipients. Each member of that final good set was good throughout the entire exchange phase.

Suppose a given type is still missing at v when exchanges end. Then v cannot have met any member of that type's final good set, for such a meeting would have supplied the missing copy permanently. In particular, it missed a set of ceil(m/3) distinct other collectors. This deterministic obstruction is the key: it depends only on the exchange graph's distinct neighbor sets, not the number n of different coupon types or the random dependence between their progress.

For every fixed v and fixed subset S of ceil(m/3) other collectors, the probability no exchange meets v and a member of S in t rounds equals
 [1−|S|/binom(m,2)]^t ≤ exp[−2t/(3m)].
Union over v and all such subsets (at most m2^m) bounds the probability of any such missed set by m2^m exp(−2t/(3m)). Outside this common pair-sequence failure event and the successful-sampling failure event above, no coupon type can remain missing. This proves Theorem B as stated. For t=3m² the second failure bound tends to zero, and the first is ≤n exp[−4(m+L)]→0 at the stated sampling budget. The protocol stays strictly duplicate-only and online.

## 6. What is and is not resolved

The exact source conjecture is universally quantified over the optimal sampling order and seeks an Ω(m log(mn)) lower bound even for positive constant success probability; the growing sequences specified in Theorem A violate it with matching order Ω(m log m), and Theorem B separately violates it without surrendering any last copy. The source's high confidence ≥1−1/n lower bound is not contradicted: our reduced exchange upper bounds have failure probabilities depending primarily on m and do not claim that stronger confidence in the counterexample regime. For very large m, log m and log(mn) may already be comparable and the original order is not improved. For intermediate m the exact optimal exchange order is still unclassified. The proofs do not address a modified model with per-exchange item capacity limits, pairwise equal-size trades, no temporary loss of a singleton in Theorem A, or constraints preventing labelled tie-breaks. Theorem B does not need labels for coupon redistribution and satisfies the monotone rule as stated in the source.

Prior search as of December26: arXiv:2112.05830 Definition §1.1, Theorems7,10, Lemma9 and Conjecture11 directly read; SIROCCO conference PDF pp.8–9 confirms corresponding Conjecture1. Conventional author/title/conjecture/follow-up searches returned primary paper and its summaries, with no matching resolution. Real pairwise averaging is classical randomized gossip; its Frobenius calculation is elementary and proved here, not claimed a first result in gossip. The novel-to-this-investigation mechanism is a single pair-sequence rounding envelope that works for arbitrarily many physical coupon types, plus the source's greedy rule analyzed through one common distinct-neighbor event. Scholarly priority remains provisional, and there is no independent expert acceptance.
