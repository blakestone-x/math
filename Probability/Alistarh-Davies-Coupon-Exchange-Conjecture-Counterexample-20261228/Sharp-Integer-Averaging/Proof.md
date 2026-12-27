# Sharp interaction order for Alistarh–Davies coupon exchange under unrestricted duplicate transfers: online integer averaging attains Θ(m log m)

Status: stronger companion to the full negative Conjecture1 manuscript, not a separate named conjecture count. Main novelty: in the regime m→∞, m log m=o(log n), the optimal order of interaction rounds for near-optimal samples is Θ(m log m), not the conjectured Θ(m log(mn)). This holds with a fully local monotone physical exchange rule and success tending to one, with no hub or designated leader, no synchronized phases, no full-set aggregation, and no metadata required.

Dependency and priority: Alistarh-Davies-Collecting-Coupons-WithFriends-Conjecture1-Full-Negative-GrowingCollectors-NearOptimalSampling-Online-CoalescentGather-BalancedPacketSplit-QuadraticExchange-Editorial-20261228.md, 17792B SHAacae3cf0d07ab1ea7deb3862e1b570c49dd658734bc9ef93b6395e7b2f280949, gives a general O(m²) online pooling theorem, sharp leading sample constant for all m=o(log n), and direct current priority gate. Same primary source Alistarh–Davies SIROCCO2021/arXiv2112.05830v1 https://arxiv.org/abs/2112.05830, full author-pdf https://research-explorer.ista.ac.at/download/9620/9621, §1.1 p3 freely chosen physical transfers between independently uniformly random pairs; Conj1 §4 p9 asserts Ω(m log(mn)) lower under asymptotically optimal sampling and constant success. Source Lemma7 already gives Ω(m log m) lower when per-collector rc=n log n−ω(n); that order is prior and credited.

The use of continuous randomized gossip pair averaging and its complete-graph spectral contraction is classical; integer balancing and rounding discrepancies in load balancing are classical topics as well. Our concise proof applies these to all n coupon types simultaneously under a single schedule, with a uniform rounding bound via maximum temporal depth. Exact source and repo searches as in dependency plus “coupon collecting with friends pairwise averaging” found no matching sharp interaction theorem. No first-invention of gossip or load balancing.

Throughout log=natural logarithm. Let fixed ε>0 and integer m=m(n)→∞ satisfy m log m=o(log n). Choose

rc=ceil[(1+ε)n log n/m].

Then at re=ceil(6m log m) deterministic pair interactions, a fully local integer-averaging rule yields all m full sets with probability 1−o(1). Conversely if re=o(m log m) all protocols have success probability o(1), in fact the same holds for re≤(1/2−δ)m log m for any fixed δ>0, in this sample regime. Thus optimum order for fixed positive confidence or success→1 is Θ(m log m). Since m log m=o(log n) implies log m=o(log n), this strengthens the counterexample to Conj1: re=o(m log(mn)). The leading sample constant is sharp for m=o(log n) by the dependency; we also show sufficiently abundant total stock here. No optimal leading interaction constant claimed.

**Additional prior credit:** source arXiv Lemma 9 is the analog of conference Lemma 7. Castro–Marinho arXiv:2610.33199 already establishes classical multiple-coupon Gumbel cutoff/window for growing m; no novelty claimed for pooled cutoff. Our exchange-order theorem is distinct.

## 1. Abundant pooled totals with near-optimal sampling

Total samples M=m rc, each coupon type count X has Bin(M,1/n) distribution, with μ=M/n=(1+ε)log n+o(1). Choose a fixed c>0 sufficiently small (depending only on ε) that

1+ε−c−c log((1+ε)/c)>1+ε/2.

Such c exists because c+c log((1+ε)/c)→0 as c↓0. Chernoff exponential Markov inequality for r=c log n<μ gives

P(X<r)≤exp(−μ+r+r log(μ/r))≤n^(−1−ε/2+o(1)).

The derivation is exactly the pooled lower-tail estimate in the dependency and applies to real threshold r, with integer rounding harmless. Union over all n types proves, with probability 1−o(1), every coupon type has total stock at least c log n. In particular each type average copies per collector is at least

c log n/m ≫ log m

under the assumed regime. The actual count vectors of different types can be arbitrarily dependent; we only need the pooled event. Independently, the future random interaction schedule has the properties established below, simultaneously valid for ALL nonnegative initial count vectors. This is the key to avoiding any union bound in n over exchange failures.

## 2. Fully local monotone integer averaging of each type

Each collector holds its integer vector of coupon counts. At a meeting of collectors i,j, for each coupon type independently of other types' exchange choices, compare their two integer counts a,b and redistribute the a+b physical copies so that their new counts are floor((a+b)/2), ceil((a+b)/2) in either order. Assign the larger half to the collector who already had more copies; ties are immaterial (then a+b even). This deterministic local rule is possible by transferring the required physical number from one collector to the other, and applies simultaneously to all types.

It never removes a collector's last copy of a type: if both hold positive then sum≥2, both new counts positive; if just one holds one and other holds zero, assigning ceil half to original holder preserves that one; if sum≥2 from one, both halves positive. Thus complete-set possession is monotone throughout the process. No duplication, capacity restriction (as in source), labels, hub, batching clock, or future information. The only comparison required is local counts at that meeting. The same pair schedule acts on every type.

For analysis compare to real averaging, in which the two new real counts are both (a+b)/2 (now a,b refer to corresponding real evolution). Its update on R^m is the linear doubly stochastic orthogonal projection

P_ij=I−(1/2)(e_i−e_j)(e_i−e_j)^T.

Denote the real product after T steps by P_T…P_1 = P, and J the matrix of all 1/m entries. Write c^0∈Z_+^m for any initial count vector of a coupon type; the real path begins with the same counts and ends at Pc^0. We show simultaneously for all initial c^0 that the real end load is nearly pooled average and that integer error is at most O(log m), solely from the random schedule.

## 3. Universal schedule mixing via Frobenius contraction

For any fixed centered vector v (sum zero), uniform random pair (i,j) gives

E||P_ij v||² = ||v||² − (1/(2 binom(m,2))) Σ_{i<j}(v_i−v_j)²
= (1−1/(m−1))||v||².

Here Σ_{i<j}(v_i−v_j)²=m||v||² by centering. Conditional on the past, each next pair independent uniform, so iterating gives the same contraction factor per step. Apply to each centered basis vector e_k−1/m·1; since every pair projection fixes 1 and J, the resulting vectors are the columns of P−J. Summing their initial squared norms m−1 yields

E||P−J||_F² = (m−1)(1−1/(m−1))^T ≤ m exp(−T/(m−1)).

For T=ceil(6m log m), this is ≤m^−5 (for m≥2; at m=2 exact one-step collapse). By Markov

P(||P−J||_F>1/(2m)) ≤ 4m²·m^−5 = 4m^−3.

On the complementary event every entry of P is at least 1/(2m), because the absolute entry deviations are bounded by Frobenius norm. Therefore any nonnegative initial vector c^0, of arbitrary size and any number of different types, satisfies

(Pc^0)_i ≥ (Σ_j c^0_j)/(2m) for every i.

No union over coupon types; only one randomized matrix schedule.

## 4. Deterministic rounding comparison and random temporal-depth bound

At each pair update write integer error e_i = (integer load)_i−(real load)_i. Initially e=0. On meeting (i,j), each new endpoint error equals (e_i+e_j)/2 plus a rounding term of absolute value ≤1/2, and other errors unchanged. Compare to a schedule-only depth process d_i=0 initially, updated at each meeting by

d_i' = d_j' = 1+max(d_i,d_j),

with other d's unchanged. Induction proves |e_i|≤d_i/2 at every step: the new error bound is (|e_i|+|e_j|)/2+1/2 ≤ max(d_i,d_j)/2+1/2. Thus the rounding estimate is uniform in the initial vector and in all possible tie orientations. This applies simultaneously to every coupon type, even though their integer evolutions may diverge substantially.

Let D_T=max_i d_i after T steps. Equivalently it is the longest time-ordered sequence of meeting edges that can be followed by a token starting at some collector, waiting between its chosen meetings and at each selected meeting either staying at its current endpoint or moving to the other. Proof of equivalence: before meeting (i,j) the maximal attainable length ending at either i or j is max of their previous depths; after meeting a token at either can choose either endpoint, increasing length by one; other endpoints unchanged. This is exactly the depth recurrence.

For any fixed choice of starting collector (m possibilities), k strictly increasing selected times among T, and token choice at each meeting (at most 2^k deterministic stay-or-switch binary strings), conditional on all previous selected meetings the current token endpoint is determined if the path exists. The next selected random pair contains it with probability 2/m, independently of earlier interactions. Hence probability that the selected contacts form the prescribed valid temporal path is (2/m)^k. Union bound gives

P(D_T≥k) ≤ m binom(T,k) (4/m)^k ≤ m (4eT/(mk))^k.

If k>T the probability is zero. Take k=ceil(128 log m) and T=ceil(6m log m). For m≥3, T≤7m log m, so 4eT/(mk) ≤28e/128<0.6. Thus P(D_T≥k)≤m·0.6^(128 log m) = o(1), indeed much smaller than m^-3. This is an elementary random schedule bound, not an independence assertion about individual loads.

With probability 1−o(1), the same schedule gives simultaneously the Frobenius mixing event and D_T≤128 log m+1. For ALL initial nonnegative integer count vectors the final integer load at every collector is then at least

(Σ initial counts)/(2m) − 64 log m − 1/2.

This deterministic-on-schedule uniform comparison also makes clear why large initial averages suffice despite possible correlations across coupon types.

## 5. Sharp success theorem

On compact pooled event from Section1, Σ initial counts≥c log n for each of n coupon types. On the good schedule event from Sections3–4, after T interactions every type count at every collector is at least

c log n/(2m) −64 log m−1/2 → +∞,

because m log m=o(log n). In particular each integer count is at least one for all sufficiently large n. Both events have probability 1−o(1) without any requirement that their type-level data be independent (schedule independent of collection as source anyway). Thus all collections are complete with probability tending to one at T=ceil6m log m. Since possession monotone, no ambiguity about hitting versus final time.

For the lower bound, the source Lemma7 already supplies Ω(m log m) at rc=n log n−ω(n). Our sample choice satisfies rc=o(n log n), so this prior directly applies. To verify the order independently and get the usual first-order lower constant1/2, consider untouched collectors after T meetings. For one collector the probability of being untouched is (1−2/m)^T. For two distinct collectors that joint probability is [ (m−2)(m−3)/(m(m−1)) ]^T, which is no greater than (1−2/m)^(2T), so untouched-indicator covariances nonpositive. If T≤(1/2−δ)m log m for fixed δ>0 and m large, the expected number U of untouched collectors satisfies

EU=m(1−2/m)^T≥m^(2δ+o(1))→∞.

Var(U)≤EU, so with probability 1−o(1) some collector remains untouched. Simultaneously every collector is initially incomplete with probability 1−o(1): for a fixed collector, expected number of missing types is n(1−1/n)^rc = n^(1−o(1)) because rc/n=(1+ε)log n/m+o(1), m→∞. The same covariance calculation for missing types gives probability of initial completion at most n^(−1+o(1)); union over m=o(log n) collectors tends to zero. Thus a collector untouched during exchange necessarily stays incomplete, independent of any strategy. This proves failure with probability tending to one below the stated lower exchange scale.

Therefore order Θ(m log m) is optimal in the claimed regime. The conjecture's Ω(m log(mn)) is off by an unbounded factor there, even with fixed ε arbitrarily small, and even if one imposes a monotone duplicate-only exchange rule. The original source Theorem3's 1−1/n confidence lower bound is not contradicted, since our schedule failure bound O(m^−3) and pooled events only give 1−o(1), not that stronger n-dependent confidence.

## 6. Scope

The companion's earlier O(m²) gather/split theorem continues to cover the broader regime m=o(log n) without needing average loads≫log m. This sharper O(m log m) theorem is established for m log m=o(log n), as well as sufficiently small constant multiples of log n/loglog n after explicit constants, but we retain the clean stated condition. No claim yet of the optimum frontier when m log m comparable to or exceeds log n, no finite-capacity per-contact theorem, and no exact leading constant for optimal T. The order lower is prior source Lemma7; the new matching upper uses simultaneous schedule mixing and pathwise integer discrepancy rather than one-type independent meeting analysis. This is a substantial sharpening of the same named negative answer, not a separate count.
