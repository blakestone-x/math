# Infinite-tree accessibility: exact phase criterion (prior combination), path-count exponent, geodesic localization, and continuity

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `db4ffa8963429e50295843131020ed05ee5c391d7e5d30ebed1178d91643972c`. No external peer review or settled priority.

Internally audited mathematical proof, 26 December 2026. Primary C.F. Coletti, R.J. Gava, P.M. Rodriguez, *On the existence of accessibility in a tree-indexed percolation model*, Physica A 492 (2018),382–388, DOI10.1016/j.physa.2017.10.019, arXiv:1410.3320v3. Remark3.1 printed p4 asks necessary/sufficient condition for arbitrary spherically symmetric growth; §5 printed pp7–8 asks asymptotic number of accessible paths, asserts its mean-normalized value is a nonnegative martingale and proposes a positive limiting value on survival; Proposition3.3 and final paragraph ask continuity of the survival function. We give the exact arbitrary-growth criterion explicitly as a consequence of TWO earlier theorems, not new priority. Distinct candidate results: an almost-sure exact random exponential rate for the number of paths throughout the source superlinear polynomial regime, correcting the martingale assertion; geodesic localization of a typical accessible path; and complete classification of continuity and strict jumps in the exact ceiling-parameter model. Ordinary source/author/count/continuity searches found the source and finite/regular-tree or hypercube count work, not these exact infinite-polynomial laws; direct repo source-ID search empty. Primary prior: Anders Martinsson arXiv:1501.02206 Theorem1.4 and Proposition1.5 already establish exact accessibility/first-passage equivalence on trees through fractional-part coupling. Robin Pemantle and Yuval Peres arXiv:math/0404044 (1994 paper), Theorem4 and §5 Proposition7(ii), already establish arbitrary-growth explosion criterion for iid near-zero power-law transit times, including Uniform(0,1). Thomas Bartos thesis (Bath 2023), Chapter3, states factorial branching exponent criterion with critical ambiguity and linear growth extinction; not a matching path-count law. Bertacchi–Rodriguez–Zucca arXiv:1611.03286 §3 gives prior selection-survival sufficiency. No first-priority claim for classical percolation or coupling tools; priority for distinct candidate results remains provisional.

## 1. Definitions and exact coupling (prior credited)
Let T be a locally finite infinite rooted tree, with actual number of children at each vertex of depth i equal to f(i)≥1 (source calls f degree but uses it as offspring count in its path-count proofs). Let F(n)=product_{i=0}^{n−1} f(i), F(0)=1. The iid continuous fitness labels can be transformed by their common distribution function to iid Uniform(0,1) without changing strict order almost surely. Write U_0 for root label.

For edge parent→child put W_e=(U_child−U_parent) mod1 taking values in [0,1). Conditional on U_0, the W_e are iid uniform, independent also of the root value: reveal labels in any ancestor-first enumeration, and each new child's uniform independent label shifted modulo 1 by known parent remains independent uniform. Equivalently this triangular mod-one map is measure preserving on every finite tree, hence on all finite-dimensional marginals. Along a path, the sum of W equals the total upward fitness change until the first wrap. With probability one no edge has zero weight or labels equal; a path is strictly increasing iff its total W cost is at most 1−U_0 (finite equality events have probability zero). More generally a path is accessible with endpoint fitness at most u iff its W sum is at most u−U_0, for u∈[U_0,1]. This is exactly the tree specialization of the cited Martinsson first-passage coupling.

For any vertex v, write T(v)=sum of edge weights from the root, M_n=min_{|v|=n} T(v), and M_∞=lim_n M_n∈[0,∞]. M_n is increasing. Finite-branching compactness (König lemma applied to all vertices with cost at most a) implies that M_∞≤a iff some infinite path has total cost≤a, whenever a finite. Because U_0 is independent uniform, ties 1−U_0=M_∞ have probability zero. Consequently survival is precisely M_∞<1−U_0 almost surely, and its probability is E[(1−M_∞)_+], with infinity interpreted as positive part zero.

Explosion with positive probability (a finite-cost infinite ray) is equivalent to having positive probability of an explosion budget strictly less than any fixed a>0. Indeed on explosion some suffix from a finite vertex has remaining path cost <a/2. A countable union over all vertices gives one fixed vertex v for which this event has positive probability. Edge weights on its ancestral prefix are independent of its descendant subtree; requiring their sum <a/2 has positive probability (trivial if v is the root). This proves the assertion. Hence positive accessibility probability is equivalent to positive explosion probability. This also supplies positive survival conditional on every fixed root fitness u<1 whenever the tree is explosive.

Combining Martinsson with Pemantle–Peres prior Theorem4 and §5 Prop7(ii) answers the source Remark3.1 as follows. Define the nondecreasing regularized growth sequence g_j for j≥1 by
\[
 g_{n+1}=\sup\{a>0:\ a^m\prod_{j=1}^{n}g_j\le \prod_{i=0}^{n+m-1}f(i)\ \text{for every }m\ge1\},
\quad n\ge0.
\]
Equivalently log g_j are successive increments of the lower convex envelope of cumulative log offspring products starting at (0,0). The exact survival criterion is sum_{j≥1}1/g_j<∞. Pemantle–Peres Proposition7(ii) directly applies with Uniform weight distribution G(t)=t near zero, α=1,c=1. For nondecreasing f this reduces to sum_i1/f(i)<∞, resolving, for example, any constant-times-linear growth negatively, and f(i) comparable to i(log i)^β iff β>1. This full criterion is a straightforward combination of PRIOR theorems and budget compression, not a novel general result.

## 2. New exact path-count law
Consider the source tree f(i)=ceil((i+1)^α), α>1. More generally assume deterministic offspring function bounded for all sufficiently large i between c(i+1)^α and C(i+1)^β, with 1<α≤β<∞ and constants 0<c≤C<∞. The lower bound ensures explosion (greedy minimum weights have summable mean), without requiring monotonicity. In this entire class we prove
\[
 \lim_{n\to\infty}\left[\frac{n!}{F(n)}N_n\right]^{1/n}
 = (1-U_0-M_\infty)_+\quad\text{almost surely},\tag{1}
\]
where N_n is exactly the source number of root-accessible paths to depth n. Thus on survival,
\[
 \log N_n=\log F(n)-\log n!+n\log(1-U_0-M_\infty)+o(n)
\]
almost surely. Since E N_n=F(n)/(n+1)!, the same nth-root rate holds for N_n/E N_n, and this mean-normalized number tends almost surely to zero even on survival. In fact the right side is <1 almost surely since U_0>0 almost surely, and M_∞≥0. This answers the source question with exact logarithmic growth, not a positive limiting mean-normalized prefactor or a claimed finer subexponential asymptotic.

We prove the stronger simultaneous budget version. For b∈[0,1] let Q_n(b)=#{|v|=n:T(v)≤b}. Put Z_n(b)=n!Q_n(b)/F(n). Almost surely simultaneously for all b∈[0,1],
\[
 Z_n(b)^{1/n}\longrightarrow (b-M_\infty)_+,\tag{2}
\]
uniformly on [0,1]. Equation (1) follows by exact coupling at b=1−U_0.

### 2.1 Upper bound from any fixed early generation
Fix b∈[0,1], m fixed and n>m. Conditional on all weights up to m, each vertex v at depth m has descendants with iid fresh weights below it. For a path of length H=n−m, a budget a∈[0,1] is met with probability a^H/H!, since the simplex {nonnegative sum≤a} lies in the unit cube. Thus
\[
 E[Q_n(b)\mid{\cal F}_m]=\frac{F(n)}{F(m)H!}
 \sum_{|v|=m}(b-T(v))_+^H
 \le \frac{F(n)}{H!}(b-M_m)_+^H.
\]
For b≤M_m this conditional expectation is zero; otherwise conditional Markov shows
\[
 P\{ Z_n(b)>e^{\epsilon n}(n!/H!)(b-M_m)_+^H \mid{\cal F}_m\}\le e^{-\epsilon n}.
\]
This holds also when b≤M_m as Z_n=0 a.s. on that event. Borel–Cantelli, all integer m and rational eps>0 give almost surely limsup Z_n(b)^{1/n}≤(b-M_m)_+ for every m (fixed m, factorial ratio nth root→1 and H/n→1). Let m→∞ for the upper bound in (2).

### 2.2 Uniform second moment in a fresh deep subtree
A rooted subtree of height H with spherically symmetric offspring g_i≥g, level-product P_H, total path count meeting budget a∈(0,1] denoted Y. Then p=a^H/H!, EY=P_H p. For two ordered paths sharing first j edges and no others, 1≤j≤H, integrate their shared sum s at density s^{j−1}/(j−1)! over [0,a] and two disjoint tail simplex probabilities. This gives
\[
 p_j=\frac{a^{2H-j}(2H-2j)!}{((H-j)!)^2(2H-j)!}
\]
also at j=H (then p_j=p); for j=0 independence gives p_0=p². Hence
\[
 p_j/p^2=a^{-j}
 \frac{(H!/(H-j)!)^2}{(2H-j)!/(2H-2j)!}
 \le (H/a)^j.
\]
The denominator has j factors 2H−2j+s≥H−j+s, s=1,...,j, so one numerator product cancels as an inequality; remaining factors≤H. Two uniformly selected paths share at least j with probability 1/P_j≤g^{-j}, where P_j is the subtree level product; exact shared length may be bounded by this. Consequently
\[
 \frac{\operatorname{Var}Y}{(EY)^2}\le
 \sum_{j=1}^{H}(H/(ag))^j\le2H/(ag)
\]
when H/(ag)≤1/2. The first inequality includes diagonal pairs; j=0 terms contribute at most one to normalized second moment. This works for arbitrary deterministic offspring above g, no equal-degree approximation or independence of overlapping paths.

### 2.3 Lower bound and almost sure interpolation
Choose 1/α<γ<1, m=m(n)=floor(n^γ), H=n−m, δ=αγ−1>0. At depth m select a minimum-cost vertex v_m, tie-break deterministically, using only first m levels. Its descendant edge weights are fresh iid conditional on that information. Its remaining budget is a_m=b−M_m. The descendant subtree has min offspring g≥c' n^{αγ} for large n, and P_H=F(n)/F(m). Fix ε>0. On a_m≥ε the conditional Chebyshev bound above gives failure probability at most O_ε(n^{-δ}) for
\[
 Q_n(b)\ge Y\ge\tfrac12\frac{F(n)}{F(m)}a_m^H/H!.
\]
This is a bound on the joint event of failure and a_m≥ε, without conditioning on future survival. Choose integer sequence n_j=floor(j^p) (ignore finite repetitions), p>max(1,1/δ); errors summable there and gaps O(n_j^{1−1/p})=o(n_j/log n_j). For each rational ε>0, Borel–Cantelli yields eventually the lower bound on those subsequence n_j with a_m≥ε. On b>M_∞ choose ε below b−M_∞; then all sufficiently large n meet it. Taking normalized nth roots gives liminf along subsequence≥b−M_∞, since m=o(n/log n), log F(m)=O(m log m)=o(n) under polynomial upper bound, and log(n!/H!)=O(m log n)=o(n). The same lower bound holds for all n: path counts satisfy Q_k(b)≤[F(k)/F(n)]Q_n(b) for k≥n, since every accepted depth-k path has accepted depth-n prefix. Thus Z_k(b)≤(k!/n!) Z_n(b). Pick k the next n_j; log(k!/n!)≤(k−n)log k=o(n), and k/n→1. This interpolates the nth-root lower bound. For b≤M_∞ nonnegative lower bound zero is enough. The upper bound already holds for all n.

Apply the preceding arguments simultaneously to all rational b in [0,1] including endpoints. Monotonicity in b for Z_n(b) and the continuous positive-part limit imply simultaneous convergence for all b by squeezing. Continuity on the compact interval and monotonicity of each nth-root function imply uniform convergence by a finite partition argument. This proves (2).

### 2.4 Source martingale issue
On the actual fitness filtration, conditional on labels up to n, the expected N_{n+1} is f(n) sum_{accessible v at depth n}(1−U_v). This is not in general f(n)N_n/(n+2), which would be required for mean-normalized martingale. For example at n=1, positive-probability event of exactly one accessible vertex with its fitness varying continuously in a subinterval gives random conditional expectation unequal to that fixed factor. In the source f(0)=1 model, already conditional on root U_0 the next normalized expected value changes with U_0. Thus the §5 martingale assertion cannot justify a positive limit; (1) supplies its actual almost-sure exponential decay.

## 3. Localization of a uniform accessible path
The result yields additional structure. For each vertex v at fixed depth m, let M_∞(v) be the explosion time within its descendant subtree measured from v, independent of ancestral weights. All these subtree limits are finite almost surely: greedily choose minimum of f(i) independent uniforms at each level, whose mean is 1/(f(i)+1) and sum finite for polynomial superlinear growth. They are attained by infinite rays by local finiteness and König. Countability allows the budget law (2) to hold simultaneously in every descendant subtree (their shifted offspring satisfies the same polynomial bounds eventually), including random budgets.

At any vertex, the minimum over finitely many children w of W_{vw}+M_∞(w) is attained uniquely almost surely: independent descendant weights and the independent continuous edge variables make pairwise ties probability zero. Inductively this identifies a single globally earliest infinite ray, the unique ray of cost M_∞ (any minimal ray must take the unique minimizing child at every step). For each fixed depth m, its vertex uniquely minimizes T(v)+M_∞(v) over that depth. Every other vertex has strictly greater full cost.

On the survival event b=1−U_0>M_∞, let N_n(v) count the accessible paths passing through v. If T(v)>b this number is zero; otherwise the subtree budget is b−T(v) in [0,1]. The same exponent law, normalized with descendant level product F(n)/F(m) and length n−m, yields
\[
 \lim_n \left[\frac{n!}{F(n)}N_n(v)\right]^{1/n}
 =(b-T(v)-M_\infty(v))_+.
\]
Indeed the fixed-depth factor n!/[(n−m)!F(m)] has nth root→1, and the ratio (n−m)/n→1. For v not on earliest ray at depth m, this limit is strictly below b−M_∞. Dividing by (1) shows N_n(v)/N_n tends to zero exponentially. Finitely many vertices at depth m imply that conditional on the realized environment and survival, a uniformly sampled accessible depth-n path has its first m edges equal to the earliest ray with probability tending to one. Thus the conditional distribution of a typical path localizes along the unique explosion geodesic in every fixed prefix, despite superexponentially many accessible paths. Also its endpoint fitness tends to 1: for any fixed u<1 the ratio Q_n((u−U_0)_+)/Q_n(1−U_0) decays exponentially on survival when u>U_0 by strict positive-part gap; otherwise no valid endpoint. These are exact prefix and endpoint localization statements, not a claim of coincidence through depths growing with n.

## 4. Exact continuity and strict jumps
For the source family f_i(α)=ceil((i+1)^α), α>0, define θ(α) as probability of infinite accessibility from the root. Let
\[
 {\cal E}=\{\log m/\log j>1:\ j\ge2,\ m\ge2\text{ integers}\}.
\]
Then θ is increasing in the nonstrict sense, left-continuous for every α>0, continuous at every α outside E, and has a strict positive right jump at every α∈E. In particular the source Proposition3.3 claiming right continuity outside integer α is false, e.g. α=log3/log2>1. E is dense in (1,∞) and countable: for any 1<u<v take j large enough that j^v−j^u>2, choose integer strictly between; countability is immediate. This resolves the precise continuity question for the ceiling growth model, not a continuously parametrized real offspring model.

Use a common infinitely labeled rooted tree, taking the first f_i(α) children at each level. Increasing offspring monotonically increases accessible paths. Define right-limit tree with f_i^+(α)=f_i(α)+1 when i+1≥2 and (i+1)^α is integer, otherwise f_i(α). For every fixed depth the widths along α'>α tending down to α eventually equal f_i^+(α); each tree for α'>α contains the right-limit tree. Therefore lim_{α'↓α} θ(α')=θ(f^+(α)): lower bound by domination, upper by any fixed finite-depth reach probability on the right-limit tree, then depth∞. At α≤1, f_i^+(α)≤i+2 for i≥1 and root offspring1, so level product≤(n+1)!/2 for n≥1. Conditional on U_0=u>0, finite-depth expected accessible count≤(n+1)(1−u)^n/2→0 by simplex probability. Thus θ and its right limit are zero at and below 1.

For α>1 and α'↑α, fix α0 strictly between 1 and α; consider α'≥α0. For any given vertex at depth m, irrespective of its incoming path fitness, conditional on its attained label and all labels above, the fresh FPP descendant weights are independent uniform. Greedily choose smallest among available edge weights at every later generation. The expected cumulative cost is at most
\[
 d_m=\sum_{i\ge m}\frac1{\lceil(i+1)^{\alpha_0}\rceil+1}\longrightarrow0
\]
uniformly for α'≥α0. For any remaining budget≥ε>0, Markov implies conditional chance of infinite continuation at least 1−d_m/ε. Fix m. For α'↑α all integer widths at the finitely many depths below m eventually equal their values at α, because ceiling is left-continuous. Hence their depth-m minimal costs M_m in the common FPP coupling agree. On event M_m≤1−U_0−ε, select minimum prefix and apply uniform continuation bound:
\[
 \liminf_{\alpha'\uparrow\alpha}\theta(\alpha')
 \ge (1-d_m/\epsilon)\Pr(M_m(\alpha)\le1-U_0-\epsilon)
\]
for large m. Send m→∞: events decrease to the corresponding M_∞ event, d_m→0. Then ε↓0 yields θ(α), since equality M_∞=1−U_0 has probability zero by independent continuous root. Opposite inequality by domination, proving left continuity. This argument avoids assuming uniqueness of an unbounded connected component.

Finally for α>1 in E, choose depth k≥1 with an extra child in right-limit tree, at any fixed vertex v of that depth in the old tree. There is a finite positive-probability fitness event in which this chosen ancestral prefix is strictly increasing, all old vertices at depth k have labels in a fixed interval (a,b) with 0<a<b<1, all vertices one level below them in old tree have labels less than a, and the extra child w has fitness in (b,c) for b<c<1. Explicitly constrain the finitely many prefix labels of earlier depths to consecutive disjoint intervals below a, and all stated labels independently to their respective nonempty intervals. On this event no old depth-k path can extend to depth k+1, so no survival in old tree. But w is reachable in the larger tree and its fresh descendants have positive chance of survival conditional on label≤c: they have superlinear offspring, hence finite-expected greedy tail costs sufficiently deep; a finite prefix with tiny cost reaches such depth with positive probability, independently of tail. (Or use the prior explosion/budget compression argument.) These descendants are disjoint from every old vertex, so the conditional positive survival chance multiplies the finite event. Thus θ(f^+(α))>θ(f(α)), strict right jump. For α>1 outside E, f_i^+=f_i at every level so right continuity follows. This completes the classification.

## 5. Scope and verification
The arbitrary-growth existence answer is credited combination of Martinsson and Pemantle–Peres, and should not be counted as a newly proved generic phase theorem. New internally audited contributions are exact a.s. path-count exponential rate with random deficit, localization, and the ceiling-parameter strict jump characterization, with source martingale and right-continuity corrections. Count theorem applies polynomial lower exponent >1 and finite polynomial upper exponent; it does not claim the same count asymptotic under arbitrary explosive growth. No finite-size asymptotic prefactor, no logarithmic correction beyond o(n), no growing-depth localization, no accepted erratum or established priority. Independent audits and specialist prior verification required before publication claims.
