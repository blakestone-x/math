# A degree-profile theorem for Boyer: sublinear independence number and bounded-order obstruction

**Theorem.** Let a≥1 be a positive integer, D=ceil(16 log_2(2a)), and let G be an n-vertex finite simple graph of independence number at most a. Suppose every eligible forcing actor has degree at least three (there may be no suppression or one arbitrary suppressed actor, whose degree is unrestricted). If n≥16 a^(4/3) D, then the number of failed k-seeds is at least binom(n-k,k) for all 0≤k≤n, with the usual zero convention. In particular both ordinary and rooted Boyer comparisons hold. The proof only needs the more general degree-profile assumption that at each integer d≥0 the number of vertices of degree at most d is at most a(d+1), which follows from independence at most a.

**Corollary.** In the hereditary/contraction-closed class of graphs of independence at most a, any smallest simultaneous ordinary/rooted Boyer counterexample has n<16 a^(4/3)ceil(16 log_2(2a)). This is a rigorous finite-order reduction for each fixed a, not an assertion that every bounded-independence class is settled. The direct min-eligible-degree-three theorem applies also to families in which a grows moderately with n (order (n/log n)^(3/4) with a suitable constant).

## 1. Cumulative degree profile and the first-force test

Let N_d be the number of vertices of degree at most d. Their induced graph has maximum degree at most d, so greedy coloring (or repeatedly choosing a vertex and removing its closed neighborhood) gives an independent set of size at least N_d/(d+1). Thus N_d≤a(d+1).

For a uniformly chosen k-subset of a vertex universe U of size N, the probability that a given d-degree eligible actor v can make a first force is at most d(k/N)^d. Indeed if it can act then v is blue and all but one of its d neighbors are blue. For each of the at most d choices of exceptional neighbor, require the specified d distinct vertices (v and d−1 neighbors) to be selected. If any specified vertex is outside U or d>k, this event is empty. Otherwise its probability is (k)_d/(N)_d≤(k/N)^d. Taking a union over actors bounds the probability of any first force; a proper seed with no first force necessarily fails. We use the overcount even when zero white neighbors means a vertex cannot act. Let r=k/N. When r≤0.6 and d≥3, d r^d decreases with d, by consecutive ratios. Hence if all counted eligible actors have degrees at least L≥3, their summed first-force upper bounds are at most
a[(L+1)L r^L+sum_{d=L+1}^infty d r^d].
To see this rigorously, let C_d be their cumulative count through degree d. C_d≤a(d+1), C_(L−1)=0. Summation by parts against the decreasing sequence d r^d shows the weighted sum is maximized by saturating all cumulative bounds; this yields a mass a(L+1) at L and a at each subsequent degree. Infinite tail is convergent.

## 2. Low ranks

The k=0 case is direct, and if 2k>n the target is zero. Hence 1≤k≤n/2. Write t=k/n. Suppose t≤1/(4 a^(1/3)), so t≤1/4. Apply the first-force test to U=V(G), L=3. The union probability is at most
a[12 t^3 + t^4(4−3t)/(1−t)^2]≤16 a t^3≤1/4.
The middle inequality uses t≤1/4: t(4−3t)/(1−t)^2≤(1/4)4/(3/4)^2=16/9<4.

The target fraction satisfies
binom(n−k,k)/binom(n,k)=prod_{i=0}^{k−1}(1−k/(n−i))≤exp(−k²/n).
If h=k²/n≥1, then 1−exp(−h)≥1−e^(−1)>1/4, so the first-force union probability is at most the allowed complement. If h≤1, then 1−exp(−h)≥h/2, from e^(−h)≤1−h+h²/2. Our probability bound 16 a k³/n³≤k²/(2n) follows from 32ak≤n², since k≤n/2 and n≥16a. This proves the benchmark at all low ranks.

## 3. High ranks

Now k>n/(4 a^(1/3)). Remove from the seed universe all vertices of graph degree below D, keeping them white. At most aD=M are removed. Let N≥n−M be the universe size. Because n≥16 a^(4/3)D, M/n≤1/(16a^(1/3))≤1/16, so r=k/N≤8/15. Moreover k>4M and k²/n> n/(16 a^(2/3))≥a^(2/3)D≥16. Every blue eligible actor in this universe has degree at least D, and may have guaranteed white neighbors outside it, which only reduce its first-force event. The cumulative first-force union bound from section 1 is therefore at most
a r^D [D(D+1)+(D+1)r/(1−r)+r²/(1−r)^2]
≤ 2a r^D (D+1)^2.
At r≤8/15, the bracket's second and third terms are at most (D+1)8/7+64/49; their sum together with the first term is ≤2(D+1)^2 for D≥16. Because a≤2^(D/16−1), this probability is at most
(D+1)^2 [(8/15)2^(1/16)]^D < (D+1)^2 (3/5)^D < 1/2.
The first strict bound follows from 2^(1/16)<9/8 (since (9/8)^8>2 by Bernoulli, much stronger than needed). The second holds at D=16 by (3/5)^8<1/50, then 289/2500<1/2, and the expression decreases for integers D≥16 since its consecutive ratio is (3/5)((D+2)/(D+1))²<1.

Thus at least half of the k-seeds drawn from the retained universe fail. Since k>4M and 2k≤n,
binom(n−M,k)/binom(n−k,k)
=prod_{i=0}^{k−1}(1+(k−M)/(n−k−i))
≥exp((k−M)k/n)>exp(3D/4)>2.
Here ln(1+x)≥x/(1+x) for x≥0; each logarithmic summand is at least (k−M)/(n−M−i)≥(k−M)/n. Consequently the half of binom(N,k)≥binom(n−M,k) already exceeds the benchmark. This finishes the proof at all ranks.

## 4. Inductive reduction and limitations

For fixed integer a, the class α≤a is hereditary and closed under edge contraction (an independent set in the quotient lifts to one representative per contracted vertex), so the usual disconnected and leaf/eligible-degree-two reductions and the root-leaf reduction preserve it. See [ordinary 4043](https://github.com/blakestone-x/math/blob/main/Zero-Forcing/degree-two-reduction-fifth-sixth-coefficients-4043/theorem.md) and graph-general suppression-compatible recurrences in Section 2 of [4370](https://github.com/blakestone-x/math/blob/dd025ca99bf15c03b04866d2bf2ce79759549f1e/Zero-Forcing/all-line-graphs-4370/rooted.md). Connected minimal counterexamples thus have every eligible degree≥3 and fall within this theorem if their order reaches the stated cutoff. This proves the bounded-order obstruction result, without performing the resulting finite graph search.

Targeted prior-art review for path-extremal zero forcing and bounded independence number found [Boyer et al., original conjecture](https://arxiv.org/abs/1801.08910), [Curtis et al., random sets](https://doi.org/10.1016/j.disc.2023.113944), and [German's split decomposition](https://arxiv.org/abs/2605.10836v2). The first-force union test is a standard elementary method; the contribution here is coupling it to the entire cumulative degree profile, rank split, and permanent-white low-degree exclusion, yielding a quantitative finite-order reduction in the simultaneous comparison program. Search December 22, 2026 found no matching bound; no exhaustive novelty or external peer-review claim. This is not the unrestricted conjecture, and classes defined by an n-dependent independence cutoff need not be preserved under induction. The direct theorem is explicitly for minimum eligible degree at least three. Independent cold audit passed decreasing degree-profile saturation, low/high rank thresholds, exact probability inequalities, and fixed-class contraction induction.