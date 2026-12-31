# Exact criteria and asymptotic laws for random-sample extremes

Blake Stone — collected mathematical research notes, 31 December 2026

# Exact corner-tail criteria for leaders and anti-leaders in iid vector samples

Blake Stone — 31 December 2026

## Scope and source

Răducan, C. Z. Rădulescu, M. Rădulescu and Zbăganu, *On the Probability of Finding Extremes in a Random Set*, Mathematics 10 (2022), 1623, DOI 10.3390/math10101623, https://www.mdpi.com/2227-7390/10/10/1623, Definition 2 and §6, ask for a criterion for the leader property and three explicit questions: whether the leader and anti-leader properties together imply the extremes property; whether independent coordinates with infinite ranges cannot have the leader property; and whether independent coordinates with all but one range finite have the leader property. The following resolves these questions in arbitrary finite dimension with arbitrary Borel probability laws. The earlier sufficient conditions, notably Proposition 9(2–4), are direct antecedents.

## 1. General joint-corner criterion

Let Z_i be iid copies of a random vector with law μ on R^d. A leader is a sample member dominating every sample member coordinatewise; an anti-leader is one dominated by every sample member. Write a_n,b_n,c_n for the respective probabilities of a leader, an anti-leader, and both. Following the source, each property means that the corresponding liminf is strictly positive.

For 0<t<1/2 define u_j(t) as the left quantile at 1−t of marginal j and l_j(t) as its left quantile at t. Thus
P(Z_j>u_j)≤t, P(Z_j<u_j)≤1−t,
P(Z_j<l_j)≤t, P(Z_j>l_j)≤1−t.
These follow from the standard left-quantile inequalities F(q−)≤p≤F(q), and hold for atoms as well as continuous marginals. All thresholds are finite and l_j≤u_j. Put
A(t)={x: x_j≥u_j(t) for all j},
B(t)={x: x_j≤l_j(t) for all j},
C(t)={x: l_j(t)≤x_j≤u_j(t) for all j}.
A,B increase as t increases; C has probability at least 1−2dt.

**Theorem 1.** The leader property holds iff liminf_{t↓0} μ(A(t))/t>0, and the anti-leader property holds iff liminf_{t↓0} μ(B(t))/t>0.

Proof. With probability at least 1−d(1−t)^n, all coordinate sample maxima are at least their u_j(t). On this event, any leader belongs to A(t). Thus
a_n≤d(1−t)^n+n μ(A(t)).
If liminf a_n>0, choose a fixed C_0>0 so d exp(−C_0) is less than half a fixed positive eventual lower bound for a_n. With t=C_0/n, we have μ(A(t))≥c/n for all large n and some c>0. Since A is increasing and t_{n+1}/t_n→1, sandwich any t between consecutive C_0/n values to get the asserted positive liminf. Identical reasoning uses coordinate minima at most l_j and B.

Conversely, if this liminf is positive, choose c>0 with μ(A(1/n))≥c/n for all large n. Enlarge each iid draw by an independent uniform mark, used solely to thin A(1/n) to a tagged event of probability exactly c/n; for example tag conditional on membership with probability c/[n μ(A(1/n))]. Let D be the event that a draw is untagged and lies coordinatewise below or equal to u_j(1/n). Then P(D)≥1−(d+c)/n. The disjoint events in which precisely one specified sample draw is tagged and all others satisfy D have total probability
c P(D)^{n−1} ≥ c(1−(d+c)/n)^{n−1}.
The tagged draw dominates the others. Taking liminf gives at least c exp(−d−c)>0. The lower-corner argument is identical with all coordinate inequalities reversed, using the stated l_j quantile directly. ∎

This criterion is a condition purely on univariate quantiles and a multivariate corner probability. It does not purport to decide membership algorithmically for arbitrary noncomputably represented probability laws.

## 2. Both extremes

**Theorem 2.** The extremes property is equivalent to the conjunction of the leader and anti-leader properties.

Necessity follows from c_n≤min(a_n,b_n). Suppose both properties hold. If every coordinate is almost surely constant, the vector law is a point mass and c_n=1. Otherwise one nonconstant marginal has l_j(t)<u_j(t) for all sufficiently small t: choose two separated real points with strictly positive probabilities of fall below the first and above the second, and take t smaller than both probabilities. Consequently A(1/n) and B(1/n) are disjoint for large n. By Theorem 1 choose c_+,c_->0 such that μ(A(1/n))≥c_+/n and μ(B(1/n))≥c_-/n. Use independently marked draws as above, tagging upper points with probability c_+/[n μ(A)] and lower points with probability c_-/[n μ(B)]. The two tags are mutually exclusive. An untagged draw in C(1/n) has probability at least 1−(2d+c_++c_-)/n. The events selecting precisely one specified upper tag i and a distinct lower tag j, all other draws untagged and central, are mutually disjoint. Each gives both extremes: coordinatewise the lower tagged point is below the central points and the upper point, and the upper tagged point is above the central points and the lower one. Thus
c_n≥n(n−1)(c_+/n)(c_-/n)[1−(2d+c_++c_-)/n]^{n−2}.
The liminf is at least c_+c_- exp(−2d−c_+−c_-)>0. ∎

## 3. Independent coordinates

Call a marginal top-atomic if its essential supremum is a finite number carrying positive probability. This includes every finite-range marginal and every constant marginal.

**Theorem 3.** For independent coordinates the leader property holds exactly when at most one marginal is not top-atomic.

If all coordinates are top-atomic, their endpoint atoms have positive product probability, so with probability tending to one an observed point is the coordinatewise endpoint vector. If exactly one marginal is not top-atomic, choose a sample index maximizing that coordinate (break ties by first index). Its choice is independent of the other coordinate samples. The probability that this index has all the other coordinate values at their essential suprema is their positive product mass, giving a uniform lower bound on a_n.

Conversely suppose two independent marginal variables X,Y are not top-atomic. Their upper strict tails have arbitrarily small positive probabilities, since neither has an attained finite essential supremum of positive mass. Choose thresholds x_k with r_k=P(X>x_k)>0 decreasing to zero, fix C>0, and set n_k=ceil(C/r_k), which tends to infinity. Fix y with q=P(Y>y)>0 arbitrarily small. A sample possessing a leader either has no observation exceeding x_k in X, has no observation exceeding y in Y, or contains a point exceeding both thresholds. Independence of the two coordinates gives
a_{n_k}≤(1−r_k)^{n_k}+(1−q)^{n_k}+n_k r_k q.
Thus liminf_n a_n≤exp(−C)+Cq. First take q↓0, then C↑∞, proving zero liminf. ∎

In particular the source's finite-range-all-but-one question is affirmative. The assertion about infinite ranges alone is false as literally formulated: take every marginal supported on 0,−1,−2,…, with probability 2^{−k−1} at −k. They are all infinite-range and top-atomic, and independent coordinates give strong leader property. If infinite range is intended to mean no attained upper-endpoint atom (e.g. unbounded above), the answer is affirmative for at least two coordinates by Theorem 3. This distinction avoids imposing an unstated unboundedness condition.

Reflect each coordinate to obtain the exact analogous bottom-atom criterion for anti-leaders. Combined with Theorem 2, this classifies the extremes property for product laws: at most one marginal lacks a top atom and at most one (possibly different) lacks a bottom atom.

If exactly one marginal is not top-atomic, denote its sample maximum tie count by M_n, and let P be the product of the other top-atom masses. Conditional on its coordinate sample, its maximizing indices independently have all other coordinates at their endpoints with probability P. The event that all other coordinate sample maxima equal their endpoints fails with exponentially small probability (or is certain if those coordinates are constant). Hence
a_n=E[1−(1−P)^{M_n}]+O(∑_{j≠exception}(1−p_j)^n).
This identity up to a uniform exponentially small error also describes possible finite-size oscillations; no universal convergence of M_n is asserted.

## Attribution and status

The arguments above use quantile inequalities, iid auxiliary thinning and union bounds. The source's positive-result cases in Proposition 9 are credited, not claimed new. The distinctive conclusion is a necessary and sufficient arbitrary-law quantile criterion and the complete resolution of the three explicit §6 questions, including atoms and independent infinite ranges. The result uses weak coordinate order (ties permitted); it would not describe strict coordinatewise inequalities between distinct sample indices. No claim about algorithmic computability for arbitrary real distributions is made.

Prior update: The adjacent follow-up Răducan and Zbăganu, *The Leader Property in Quasi Unidimensional Cases*, Mathematics 10 (2022), 4199, DOI 10.3390/math10224199, §6, reports no example of nonfactorizing joint limits and continues the search for criteria in mapped one-dimensional models. It is explicitly credited for those cases. Current/historical targeted searches and direct adjacent-source check found no earlier exact arbitrary-law corner criterion or complete product-law classification. Independent mathematical review completed; the scoped priority gate is clear.


# Asymptotic positive association of sample-leader and anti-leader events

Blake Stone — 31 December 2026

This strengthens the arbitrary-law quantile-corner companion to Răducan et al. (2022), Mathematics 10, 1623, DOI 10.3390/math10101623, and the observed joint-limit factorization in Răducan–Zbăganu (2022), Mathematics 10, 4199, DOI 10.3390/math10224199, §6, and Zbăganu–Răducan–Rădulescu (2025), Mathematics 13, 3074, DOI 10.3390/math13193074, §6.

**Theorem.** For every Borel probability law μ on R^d, let a_n, b_n, c_n denote the probabilities that n iid observations possess respectively a coordinatewise greatest observation, a coordinatewise least observation, or both. Then
c_n ≥ a_n b_n − C_d n^{-1/2} − C_d exp(−κ n)
for some κ>0 depending on μ and C_d finite depending only on d (indeed one may combine the exponential error into O_d,μ(n^{-1/2})). In particular liminf(c_n−a_n b_n)≥0. This is stronger than the implication from both marginal properties to the joint property. Equality asymptotically need not hold, as shown by the explicit three-label example in the companion on endpoint ranks.

## 1. Poissonized sample events

Discard all coordinates constant almost surely, as they do not constrain weak coordinate comparisons. If no coordinate remains, the fixed-n claim is trivial. Otherwise each remaining marginal is nonconstant. Choose finite thresholds l_j<u_j for every remaining coordinate such that μ{x:x_j≤l_j}>0 and μ{x:x_j≥u_j}>0. Such thresholds exist by taking separated points between positive-mass lower and upper portions of each nonconstant law. Define
A={x:x_j≥u_j all j}, B={x:x_j≤l_j all j},
U=A ∪ {x: x_j>u_j for some j},
L=B ∪ {x: x_j<l_j for some j}.
Then A∩L=B∩U=∅: every coordinate of an A-point is strictly above l_j, and every coordinate of a B-point is strictly below u_j. The shared region D=U∩L contains no candidate in A or B. This remains exact for arbitrary atoms, because the defining strict inequalities in the threat sets treat equality at the thresholds as harmless.

Let Π be a Poisson random finite point configuration with intensity n μ, allowing multiplicities when μ has atoms. It is the law of N iid draws for independent N∼Pois(n). A leader and anti-leader are defined only for nonempty samples.

Let E_A be the event that there is a point in A dominating every point of Π. E_A is determined by the restricted configuration Π|U: points outside U have all coordinates ≤u_j and therefore cannot threaten any possible A candidate, and no A candidate is omitted. Likewise E_B, existence of a point in B dominated by every point, is determined by Π|L. These events are subsets of the true leader and anti-leader events, respectively. If in each coordinate some sample point has value ≥u_j, then any leader belongs to A; hence the discrepancy in the upper event is bounded by
∑_j exp(−n μ{x:x_j≥u_j})≤d exp(−κ n)
for a fixed κ>0. The same estimate for the lower event follows from existence of some observation ≤l_j in each coordinate. Use the minimum of the finitely many positive lower/upper masses as κ. This estimate includes the empty sample.

Conditional on the shared point configuration Ξ=Π|D, the configurations on U\L and L\U are independent point processes, independent also of Ξ. Therefore
P(E_A∩E_B | Ξ)=f(Ξ)g(Ξ),
where f=P(E_A | Ξ) and g=P(E_B | Ξ). Each is a decreasing function under addition of points to Ξ, because no shared point belongs to A or B and adding noncandidates can only eliminate an existing dominating or dominated candidate, for each fixed configuration in the corresponding separate region. Poisson association for decreasing functions gives
P(E_A∩E_B)=E[f(Ξ)g(Ξ)]≥E[f(Ξ)]E[g(Ξ)]=P(E_A)P(E_B).

For completeness the needed Poisson association fact follows from independent count association. Refine a sequence of finite measurable partitions of D whose union generates its Borel σ-field (for example use dyadic coordinate boxes inside successively larger cubes and a complement, taking common refinements). Conditional on the counts in one finite partition, point locations within any positive-mass cell are iid with normalized restricted intensity, independently across cells; zero-mass cells have count zero almost surely. Thus the conditional mean of any bounded decreasing functional of the point configuration is decreasing in the individual cell counts, by coupling higher counts through adding more iid points in that cell. The counts are independent Poisson variables, and bounded decreasing functions of independent variables are positively associated (one-variable covariance identity with an independent duplicate, followed by induction). Apply this to the two conditional means. The generated count σ-fields increase to the full point-configuration σ-field, since counts on a generating algebra determine finite measures and all Borel counts by monotone-class approximation. Bounded martingale convergence in L² passes their covariance inequality to the original functionals. No assumption of diffuse intensity or spatial geometry is used.

Write ā_n, b̄_n, c̄_n for the true leader, anti-leader, joint probabilities in the Poissonized sample. The preceding inequality and discrepancy bounds show
c̄_n ≥ P(E_A∩E_B) ≥ P(E_A)P(E_B) ≥ ā_n b̄_n−2d exp(−κ n).
Indeed the individual differences of P(E_A),P(E_B) from ā_n,b̄_n are between 0 and d exp(−κ n), and the product of probabilities changes by at most their sum.

## 2. De-Poissonization without regularity assumptions

Use a single infinite iid sequence for all sample sizes, and let L_k denote the fixed-sample leader indicator (zero for k=0). For 1≤r≤s, if L_r=1 and L_s=0, some added observation must strictly exceed an old coordinate maximum. Otherwise every added coordinate value would lie at most at the old coordinate maximum, and the old leader would still dominate the entire sample. In that case all maximizers of that coordinate among the s draws belong to the added set. Choose an index uniformly among the coordinate maximizers, using independent random tie-breaking; exchangeability gives its uniform distribution over the s indices. Taking a union bound over coordinates, P(L_r=1,L_s=0)≤d(s−r)/s.

If L_r=0 and L_s=1, no old observation can be a final leader: any such old observation would have been a leader among the first r. Choose uniformly among final leaders when any exist. The probability that a leader exists and this chosen index belongs to the last s−r draws is at most (s−r)/s, again by exchangeability, since conditional on existence its distribution is uniform over all s indices. Thus P(L_r≠L_s)≤(d+1)(s−r)/s. For r=0 this bound is still true since its right side≥1. The same argument with reversed order bounds the anti-leader indicator difference. For the event of both, the difference indicator is at most the sum of these two differences.

Take N∼Pois(n) independent of the iid sequence and compare r=min(N,n) and s=max(N,n). The expected |N−n| is ≤√n by Cauchy–Schwarz and Poisson variance. Conditional on N the preceding estimates apply and s≥n. Therefore
|ā_n−a_n|, |b̄_n−b_n| ≤(d+1)n^{-1/2},
|c̄_n−c_n|≤2(d+1)n^{-1/2}.
Combining with the Poissonized product inequality and using product Lipschitzness on [0,1]^2 gives explicitly
c_n ≥ a_n b_n−4(d+1)n^{-1/2}−2d exp(−κ n).
This proves the theorem.

## 3. Scope and relation to the source

The theorem predicts a one-sided universal asymptotic dependence relation, not asymptotic independence. In the three-label example of the endpoint-rank companion, a_n,b_n→1/2 and c_n→1/3, so the difference tends to 1/12. In general if both a_n and b_n have positive liminf, the theorem directly gives liminf c_n ≥ (liminf a_n)(liminf b_n)>0, strengthening the explicit lower-bound construction of the main companion. For independent coordinates the product-law characterization there remains unchanged. All comparisons are weak, with ties allowed as in the 2022 source; the proof handles atoms transparently.

The Harris association inequality for independent variables and Poisson random measures is classical (e.g. Last and Penrose, *Lectures on the Poisson Process*, Cambridge University Press, 2017, Ch.20), explicitly reproduced here for the finite setting. The distinctive mechanism is separation of upper and lower candidate sets with the intersection region containing only common threats, plus de-Poissonization by sample exchangeability. Classical extremal concurrence and multivariate extreme-value literature is related, but no general max-domain-of-attraction or tail law assumption is required here.

Related prior: C. Dombry, M. Ribatet and S. A. Stoev, *Probabilities of concurrent extremes*, J. Amer. Statist. Assoc. (2018), arXiv:1503.05748, https://arxiv.org/abs/1503.05748, study upper concurrence in the maximum-domain-of-attraction regime. Their theorem does not give the joint opposite-extremes association claimed here. Direct current/historical scope search and independent mathematical reviews completed; the scoped priority gate is clear.


# Strong leader property for continuous marginal distributions

Blake Stone — 31 December 2026

Complement to the arbitrary-law corner criterion in the main manuscript on Răducan et al. (2022), DOI 10.3390/math10101623. This statement uses continuous (atomless) marginal laws, not necessarily a joint density. For the source's definition, the strong leader property is a_n→1.

**Theorem.** Suppose a finite-dimensional vector law μ has continuous marginal distribution functions. For u_j(t)=F_j^{-1}(1−t) and A(t)={x_j≥u_j(t) for every j}, the strong leader property holds iff μ(A(t))/t→1 as t↓0. The strong anti-leader property is obtained by reflection, and the strong joint-extremes property by requiring both corresponding ratios to converge to one.

Proof. The marginal probability-integral transforms V_j=F_j(Z_j) are uniform on [0,1]. They preserve sample coordinate comparisons almost surely: F_j is nondecreasing and the independent sample ranks have no ties, so for each finite sample their order agrees with that of the original draws. The upper quantile sets likewise agree almost surely with {V_j≥1−t}, and their probabilities are t. Put S_j(t)={V_j≥1−t}. Hence μ(A(t))≤t always.

Necessity: assume there are ε>0 and t_k↓0 with μ(A(t_k))≤(1−ε)t_k. For d=1 this cannot occur; for d≥2,
μ(S_1\A)≤Σ_{j=2}^d μ(S_1\S_j).
Consequently some j=j(k) has μ(S_1\S_j)≥ε t_k/(d−1), and μ(S_j\S_1) is the same because the tail masses equal t_k. Let n_k=ceil(1/t_k). In that sample require exactly one observation in S_1\S_j, exactly one in S_j\S_1 and all others outside S_1∪S_j. The probability is
n_k(n_k−1) μ(S_1\S_j) μ(S_j\S_1) [1−μ(S_1∪S_j)]^{n_k−2}.
It has strictly positive liminf, at least [ε/(d−1)]² e^{-2}. The two designated observations uniquely maximize coordinates 1 and j respectively, and they differ. Therefore the sample has no leader. This contradicts a_n→1.

Sufficiency: suppose μ(A(t))/t→1. For uniform coordinate ranks, each S_j(t) differs from S_1(t) by symmetric-difference probability at most 2(t−μ(A(t)))=o(t). Choose any fixed positive real T, δ, and let H=ceil(T/δ). For each n sufficiently large, consider the H thresholds t_h=h δ/n, h=1,...,H, and the upper bins of width δ/n in rank space corresponding to those thresholds. A union bound over the n draws, all d−1 other coordinates and all fixed H thresholds shows that with probability 1−o(1), every individual observation has the same membership in every coordinate tail S_j(t_h) as in S_1(t_h). Thus each bin occupancy index set agrees across coordinates. By the uniform first marginal, probability that the top H bins are empty is (1−Hδ/n)^n≤e^{-T}; probability some such bin contains at least two observations is at most H binom(n,2)(δ/n)^2≤H δ²/2. On the complement of these two events and the discrepancy event, the highest occupied bin contains exactly one sample index (the same in every coordinate) and no higher bins are occupied. This point uniquely maximizes every coordinate, so is the leader. Hence liminf a_n≥1−e^{-T}−(T+δ)δ/2. First δ↓0 at fixed T, then T↑∞ yields a_n→1.

Reflection handles the anti-leader property; the joint statement follows from a_n+b_n−1≤c_n≤min(a_n,b_n). ∎

This is a sharp criterion for the source's strong property in the atomless-marginal setting; the previous theorem for the ordinary property allows atoms. No ratio-one assertion is made for arbitrary atoms, where a coordinate tail can carry mass far larger than t.

Classical related work: for continuous marginals the upper-corner ratio is the multivariate upper-tail dependence coefficient if that limit exists. Standard maximum-domain-of-attraction/extremal-concurrence literature studies related concurrence limits; the argument above needs no max-domain-of-attraction or limit of a tail copula. Direct antecedents are C. Dombry, M. Ribatet and S. A. Stoev, *Probabilities of concurrent extremes*, JASA (2018), arXiv:1503.05748, Theorem 1 and Corollary 1: the tail-ratio-one hypothesis itself forces the complete-dependence Fréchet maximum-domain-of-attraction condition (all equal-threshold tail symmetric differences are o(t), so union tails at unequal thresholds are asymptotically determined by the largest); hence their concurrence limit also supplies sufficiency. Hashorva and Hüsler, DOI 10.1016/j.spl.2005.05.014, study multiple maxima and their decay, mentioning Gnedin's criterion for vanishing concurrence under asymptotic independence. The direct proof here is self-contained, in particular proving necessity from the two exclusive-tail events without separately assuming a domain of attraction. Independent mathematical review completed; no first claim is made for sufficiency or general extremal concurrence.


# Endpoint-density criterion and complete log-periodic nonconvergence for extreme ranks

Blake Stone — 31 December 2026

## Source and scope

Zbăganu, Răducan and Rădulescu, *Computing Probabilities of Finding Extremes in a Random Set*, Mathematics 13 (2025), 3074, DOI 10.3390/math13193074, https://www.mdpi.com/2227-7390/13/19/3074, study a_n(A)=P(max(U_1,...,U_n)∈A) for iid uniform U_i on [0,1], and in §6 ask when the series of differences of endpoint powers converges. Their §5 Proposition 4 proves nonconstancy for a particular parameter regime of a log-periodic series and Remark A1 leaves the remaining regimes conjectural. We give the precise endpoint-density criterion for every Borel set and settle the complete stated log-periodic range. The Tauberian mechanism is classical (Karamata's Laplace–Stieltjes theorem); the application answers the source questions.

## 1. Exact criterion

**Theorem.** For any Borel A⊂[0,1] and p∈[0,1],
P(max_i U_i∈A)→p iff lim_{t↓0} λ(A∩[1−t,1])/t=p.
The analogous lower-endpoint statement holds for the minimum. In particular for any disjoint interval union A=⋃(α_k,β_k) from §6, the series Σ(β_k^n−α_k^n) converges iff the indicated Lebesgue density exists; its limit equals that density.

Proof. Make the change x=e^{-y}, y≥0. With b(y)=1_A(e^{-y}) and M(t)=∫_0^t b(y)dy, the exact formula becomes
a_n=n∫_0^∞ e^{-ny} b(y)dy.
Here M is nonnegative and 1-Lipschitz, M(0)=0. For each real s>0 set a(s)=s∫e^{-sy}b(y)dy. If a_n→p, then a(s)→p as real s→∞: for n=⌊s⌋≥1 the difference is bounded by ∫|s e^{-sy}−n e^{-ny}|dy, which tends to zero by substitution z=ny and dominated convergence (s/n∈[1,2]). Conversely convergence along real s implies convergence along integers.

Integration by parts gives a(s)=∫_0^∞ e^{-v} s M(v/s)dv. If M(t)/t→p, dominated convergence (sM(v/s)≤v) gives a(s)→p since ∫ v e^{-v}dv=1. For necessity let s_i→∞ be arbitrary. The functions t↦s_i M(t/s_i) are nonnegative 1-Lipschitz with value 0 at0 and bounded by t. By Arzelà–Ascoli and diagonal extraction they have a locally uniformly converging subsequence, say with limit m(t). For every z>0, apply integration by parts at z s_i and substitute to obtain
a(zs_i)=z² ∫_0^∞ e^{-zt} s_i M(t/s_i)dt→z²∫_0^∞ e^{-zt}m(t)dt.
Thus ∫ e^{-zt}[m(t)−pt]dt=0 for all z>0. For completeness, uniqueness here needs only polynomial approximation: taking z=k+1 for every nonnegative integer k and substituting x=e^{-t} shows the finite signed measure with density m(−log x)+p log x on (0,1) integrates every polynomial to zero. This density is absolutely integrable, bounded by a constant times |log x|. Weierstrass approximation implies the measure vanishes, and continuity gives m(t)=pt everywhere. Therefore every subsequence of s M(1/s) admits a further subsequence converging to p, so M(t)/t→p as t↓0.

Finally λ(A∩[e^{-t},1])=∫_0^t e^{-y} b(y)dy, differing from M(t) by at most t²/2. Since 1−e^{-t}~t, the claimed ordinary Lebesgue density is equivalent. Reflection proves the minimum version. The interval identity follows from the density n x^{n−1} of the maximum and countable additivity. ∎

## 2. Complete log-periodic result

For 0<q<1 and 0<ρ<q^{-1}−1, the source's Proposition 4 / Remark A1 considers
A=⋃_{k∈Z} (e^{−(1+ρ)q^k},e^{−q^k})
and a(s)=Σ_{k∈Z}(e^{-s q^k}−e^{−(1+ρ)s q^k}).
The intervals are disjoint because c=1+ρ<q^{-1}. We show nonconvergence of a_n for every such pair, not merely the sufficient inequality (24).

Set α=−log q and c=1+ρ∈(1,e^α). In the y variable the indicator b is multiplicatively periodic: b(y)=1 when y∈⋃(q^k,c q^k). If M(t)/t had a limit as t↓0, then by multiplicative periodicity M(qt)/(qt)=M(t)/t, the ratio would be constant for every t>0 (iterate q^k). This is impossible: M is absolutely continuous with derivative b, which takes value 1 and value 0 on nonempty open intervals. Theorem 1 proves a_n fails to converge for the entire parameter range.

One can also identify the continuous log-periodic function exactly by its Fourier coefficients. Let t∈R and S(t)=a(e^{αt})=Σ_{k∈Z}g(t−k) where g(v)=e^{-e^{αv}}−e^{-c e^{αv}}. The series converges uniformly on compact intervals: for v→−∞ use g(v)≤(c−1)e^{αv}, and for v→∞ use g(v)≤e^{-e^{αv}}. Thus S is continuous and 1-periodic. Its Fourier coefficient at integer m is
Ŝ(m)=∫_R g(v)e^{-2πimv}dv
=(1/α)∫_0^∞(e^{-y}−e^{-cy})y^{−1−2πim/α}dy.
For m=0 this equals log(c)/α by writing (e^{-y}−e^{-cy})/y=∫_1^c e^{-uy}du. For m≠0 put z=−2πim/α. The integral converges absolutely and integration by parts gives Γ(1+z)(1−c^{-z})/z = Γ(z)(1−c^{-z}). The gamma function has no zeros and 0<log(c)/α<1, so Ŝ(1)≠0. This is another direct nonconstancy proof and specifies the full log-periodic Fourier spectrum. Its cluster set along integer sample sizes is exactly [min S,max S]: for any θ∈[0,1], n_k=nearest integer to e^{α(k+θ)} satisfies (log n_k)/α−k→θ. Conversely compactness of the phase circle puts every subsequential limit in S([0,1]). The range is the closed interval by continuity.

No novelty is claimed for the classical Laplace–Stieltjes Tauberian theorem, polynomial uniqueness, or Mellin transform separately. These elementary formulations answer the literal 2025 endpoint-series and all-parameter periodic questions.

## 3. Nonfactorization of general joint extreme probabilities

The same paper's §6 notes that all studied examples with convergent limits satisfy c=ab, where a,b,c denote leader, anti-leader and joint probabilities. This is not valid for general distributions of f(U), although the source's indicator-graph examples do not contradict any claim here.

For an explicit example with continuous marginals, fix three labels L,A,B equally likely and independent T uniform on (0,1/4). Set Z=(1−T,1−T) for L, Z=(T,T) for A, and Z=(1−T,T) for B. This is the distribution of a Borel map of a single uniform variable, by splitting the unit interval into three intervals of length 1/3 and rescaling each. On the event that all three labels occur (failure probability at most 3(2/3)^n), maximum second coordinate is attained at the L observation of smallest T, and minimum first coordinate at the A observation of smallest T. Maximum first coordinate is attained at the smallest T of L and B; minimum second coordinate at the smallest T of A and B. Hence the leader event is T_L<T_B, the anti-leader event T_A<T_B, and the joint event both, where T_J denotes the smallest T for label J. By permutation symmetry among the three iid labels conditional on all occurring, these distinct times have all six strict orders equally likely. Therefore
a_n→1/2, b_n→1/2, c_n→1/3≠1/4.
This refutes only a potential generalization of the observed product formula, not the specific graph-indicator theorem.

The example can also be checked without limiting Poisson processes or any regularity assumption on marginal quantiles. It is consistent with the positive joint-extremes theorem of the companion manuscript.

## Related work

- Zbăganu, Răducan and Rădulescu (2025), DOI 10.3390/math13193074, especially §5 Proposition 4, Remark A1, §6. Their construction and sufficient nonconvergence regime are antecedents, and their open all-parameter claim is the precise extension.
- Bingham, Goldie and Teugels, *Regular Variation* (1987), §1.7, classical Karamata Tauberian theory. The proof in §1 is elementary in this special bounded-density setting and explicitly reproduces the needed implication.
- Răducan et al. (2022), DOI 10.3390/math10101623, and companion exact joint-corner criterion, for leader/anti-leader definitions.

No claim about arbitrary weakly converging sequences of probability measures is made: the criterion concerns this specific maximum-law family and the associated endpoint-power series.

Prior update and additional direct reference: Răducan and Zbăganu, *The Leader Property in Quasi Unidimensional Cases*, Mathematics 10 (2022), 4199, DOI 10.3390/math10224199, §6, explicitly reports not finding an example with c different from ab. Section 3 above supplies such an example in the general mapped-uniform setting, without contradicting that paper's specific positive formula cases. Current/historical scoped checks found no matching source-specific endpoint criterion, full log-periodic regime, or this explicit counterexample; classical Tauberian theory remains credited. Independent mathematical review and scoped priority gate completed.
