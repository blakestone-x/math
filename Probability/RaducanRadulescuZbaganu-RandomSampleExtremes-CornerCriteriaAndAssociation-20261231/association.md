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
