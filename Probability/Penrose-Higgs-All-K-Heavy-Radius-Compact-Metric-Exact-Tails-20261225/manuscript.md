# Sharp tails and all-multiplicity extensions of infinite-moment restricted coverage in compact metric spaces

Mathematical manuscript, 25 December 2026. Two independent internal mathematical reviews passed the exact preceding version (source SHA-256 baa7b8d697790ed20e23b412e693e35aba826a26fd0e61f49af931a820d070d2). Priority remains provisional; no external expert acceptance or formal verification is claimed. Review receipts accompany this manuscript: `Penrose-Higgs-All-K-Heavy-Radius-Coverage-Tails-Director-Independent-Cold-Audit-20261225.md` and `Penrose-Higgs-Heavy-Radius-All-K-Compact-Metric-Exact-Tails-Independent-Taranenko3-Cold-Audit-20261225.md`. Mathew D. Penrose and Frankie Higgs, *Random coverage from within with variable radii, and Johnson–Mehl cover times*, [arXiv:2405.17687](https://arxiv.org/abs/2405.17687), [Extremes 29 (2026), 445–494](https://doi.org/10.1007/s10687-026-00529-8), Remark 2.14 (arXiv PDF p.11), explicitly asks about the restricted spherical Poisson Boolean model when the dth radius moment is infinite. Their Theorems 2.9–2.10 require a finite d+ε moment. Remark 2.14 notes that in the unrestricted, whole-space model infinite dth moment gives full coverage at every intensity and every positive scale, suggests finding a nontrivial restricted-model limit, and conjectural small-number-of-balls behavior. The original one-fold Euclidean α<d limit, independent-witness cutoff argument, quantiles and finite-subcover conclusions were already proved by Zixuan He, *Restricted Poisson coverage with an infinite radius moment: exact quantiles and minimum subcovers*, [WRS-P004428-v1](https://worldresearchstate.com/research/papers/WRS-P004428/v/1/), 8 December 2026. We credit that prior explicitly, and reproduce the relevant mechanism to extend it to arbitrary compact metric domains satisfying a uniform upper small-ball mass bound, all fixed coverage multiplicities, deterministic sample counts and quantitative exact-Pareto rates, and to determine the two tail coefficients/rates of the resulting law, subject to the exact prior gate below. No original one-fold Euclidean resolution, cutoff mechanism, quantile or minimum-subcover priority is claimed. No claim is made for the critical index α=d, for all infinite-moment laws without tail regularity, or for obtaining the finite-moment Gumbel laws already proved by Penrose–Higgs.

## 1. Model and exact limit

Let (A,d_A) be a nonempty compact metric space, μ a finite positive Borel measure on A, and suppose there are δ>0, C_0<∞, η_0>0 with

    μ({y∈A:d_A(x,y)≤r})≤C_0 r^δ       for all x∈A, 0<r≤η_0.                                  (1)

For a Euclidean compact set A of positive Lebesgue measure with restricted Lebesgue measure, one can take δ=d and C_0=volume of the unit d-ball, without boundary regularity. In particular μ is nonatomic, and A has positive finite diameter D. No lower mass bound or full support is needed.

Let Y≥0 be a finite almost-sure random radius mark with regularly varying upper tail

    bar F(t)=P(Y>t)=t^−α L_0(t),          0<α<δ,

where L_0 is slowly varying at infinity. Choose a_n→∞ such that n bar F(a_n)→1 (e.g. an asymptotic high quantile). Standard regular-variation inversion ensures existence; the precise choice with this property does not affect the limit. Form a Poisson point process of centers on A of intensity n μ, each with independent mark Y of this law. The kth coverage event at scale s/a_n, s>0, means that every x∈A lies in at least k of the closed metric balls with center and radius from this cloud. Here k≥1 is an arbitrary fixed integer. For the fixed-sample variant take n iid centers of law μ, assumed a probability measure in that variant, and n iid independent Y-marks. More generally fixed sample size ≈nμ(A) and normalized center measure can be treated similarly; we state only the probability-normalized version.

For λ>0 define the limiting cloud Π_λ on A×(0,∞) with intensity measure

    λ μ(dy) α q^(−α−1)dq.

A point (y,q) gives the closed metric ball B_A(y,q). The cloud has infinitely many tiny radii but finitely many radii exceeding any positive threshold. Let P_k(λ) be the probability of full k-coverage of A by this cloud. We prove that the event is well-defined in the completed probability space, and almost surely, on success, a finite subfamily already k-covers.

**Theorem 1 (exact scaling and full law).** Under the above hypotheses, in either stated finite-input model,

    P(A is k-covered by marks scaled by s/a_n) → P_k(s^α)       for every s>0.              (2)

The function s↦P_k(s^α) is a continuous cdf on (0,∞), strictly between zero and one there, with limits 0 and 1 at the two endpoints. Consequently the minimal coverage dilation R_{n,k} (infimum r≥0 needed for full k-coverage by balls rY, infinity if impossible) obeys

    a_n R_{n,k} ⇒ R_k,      P(R_k≤s)=P_k(s^α).

Equivalently one may take n bar F(1/r_n)→λ∈(0,∞); then the probability of coverage at r_n tends to P_k(λ). In the Euclidean case α<d guarantees E[Y^d]=∞, a heavy-tail regime of the source remark already resolved for one-fold Euclidean Poisson coverage by He. The present theorem is included to prove its stated extensions, not as a first proof of that case.

Define Π_λ^{>ε} to be the subcloud with q>ε, and P_{k,ε}(λ) to be its full k-coverage probability.

**Theorem 2 (finite truncation and exact integral series).** For 0<ε≤η_0,

    0≤P_k(λ)−P_{k,ε}(λ)≤ min(1, λ C_0 α ε^(δ−α)/(δ−α)).                                  (3)

Let N_ε=λ μ(A) ε^−α. If ν_ε denotes the probability law with density α ε^α q^−α−1 on (ε,∞), and μ_0=μ/μ(A), then P_{k,ε}(λ) is exactly the convergent series

    exp(−N_ε) Σ_{j=k}^∞ N_ε^j/j! ∫ 1{A is k-covered by B_A(y_i,q_i),1≤i≤j}
                                   ∏_{i≤j} μ_0(dy_i) ν_ε(dq_i).                           (4)

The truncation of the sum at M≥k incurs the additional error at most P(Pois(N_ε)>M). Thus the limiting cdf is represented by finite-dimensional exact geometric integrals with explicit controlled errors. Conditional on full coverage, the minimum number of balls needed to cover is tight in the finite-n sequence: given any probability tolerance, select a sufficiently small fixed ε and then a sufficiently large fixed M; with probability at least one minus this tolerance conditional on coverage, the >ε scaled subcloud already covers and has at most M balls. The same statement holds for the limit. This extends to the stated metric and k-coverage or fixed-count settings the finite-macroscopic-ball interpretation of Remark 2.14 already established for one-fold Euclidean Poisson coverage by He.

For the exact Pareto law with P(Y>y)=y^−α for y≥1, a_n=n^(1/α), the Poisson-model cdf error relative to (2) is nonnegative (limit minus finite probability) and O_s(n^−(δ−α)/α), with a constant uniform on bounded closed s-intervals in (0,∞). In the fixed n model with μ probability, the absolute error is O_s(n^−(δ−α)/(δ+α)), by the same truncation and a binomial-to-Poisson bound. These are rigorous rate upper bounds, not claims of sharp rates for all shapes.

## 2. Small-ball omission lemma, measurability, and finite-subcover property

For any finite closed-ball cloud, its k-covered subset of A is closed: it is the union, over all k-element subcollections, of the corresponding finite intersections of closed balls. Fix once and for all a countable dense sequence in A, which exists by compact metrizability. Whenever a finite cloud fails to fully k-cover, its complement is a nonempty relative open set, so the first point of the dense sequence in that complement is a measurable choice of an uncovered-in-the-k-sense point. Membership and count are explicit from the finite list of centers/radii. The choice avoids any measurable-selection theorem and does not depend on omitted small balls.

In Π_λ, separate the finite cloud q>ε and the independent small cloud q≤ε. Conditional on the large cloud failing k-coverage, choose the witness x just described. If adding all small balls repairs full k-coverage, at least one small ball must cover x. The conditional expected number of such balls, uniformly in the witness, is

    λ∫_0^ε μ(B_A(x,q)) α q^−α−1 dq
      ≤ λ C_0 α ε^(δ−α)/(δ−α).                                                              (5)

The probability of at least one is bounded by the same expression. This argument works even for k>1 because any point with fewer than k retained balls requires at least one omitted ball; no need to select multiple witnesses or consider the geometry of the uncovered component. It proves (3).

For completeness, full coverage by an infinite union of closed balls need not ordinarily imply finite subcoverage of a compact set. Here it does almost surely. Let E_j be the finite k-coverage event with cutoff ε_j=2^−j tending to zero; these events increase. If actual full coverage holds but no E_j holds, then for every sufficiently large j the large-cloud witness at cutoff ε_j must have a small covering ball. Each latter event is measurable and has probability bounded by the right side of (5), tending to zero. Their eventual intersection has probability zero (indeed the bounds are even summable). Thus the event of full coverage differs from the measurable union of E_j only by a subset of a measurable null event. It is therefore unambiguously defined in the completed probability space, and has a finite covering subfamily almost surely on success. This also justifies (3) if one initially defines P_k through the union of finite cutoff events, with no assumption about the descriptive complexity of the raw infinite union.

The series (4) follows immediately by conditioning on the Poisson number of >ε marks and their independent centers and radii. Its explicit probability tail bounds the neglected terms because the integrand is an indicator. No smoothness, convexity, or boundary analysis enters the omission lemma beyond (1).

## 3. Convergence of finite truncated clouds

Write q=Y/a_n and fix ε>0. Regular variation gives nP(Y/a_n>ε)→ε^−α. Conditional on q>ε, the distribution of q converges weakly to ν_ε by the tail ratios. This holds even if Y has atoms. The truncated finite Poisson cloud has number of balls distributed as Poisson(n μ(A) P(q>ε)), which tends to Poisson(μ(A) ε^−α); conditionally its centers are iid μ_0 and its independent radii converge to ν_ε. For fixed-sample input with μ probability, the number instead is Bin(n,P(q>ε)), converging to the same Poisson law (with μ(A)=1). Conditional center/radius distributions are identical to the Poisson construction. Thus finite cutoff clouds converge in law as random finite lists (first order uniformly randomly, or condition on the count and assign arbitrary iid order).

For a fixed finite j≥k and centers y_1,…,y_j, define h_k(y,q;s) as the minimum, over x∈A, of the kth largest of s q_i−d_A(x,y_i), i≤j. It is continuous jointly in all centers, radii and s: kth order statistics are 1-Lipschitz in supremum norm, and the minimum over x preserves the same uniform continuity bound. Full k-coverage by scaled radii s q_i is equivalent to h_k≥0. The threshold h_k=0 has probability zero in the limiting finite cloud for any fixed s>0. Indeed, at fixed centers the joint mark law has a Lebesgue density, and shifting all q_i by a common real u shifts h_k by s u. In linear coordinates consisting of q_1 and differences q_i−q_1 the zero level meets every common-shift line in at most one point; Fubini gives Lebesgue measure zero, also after restricting to q_i>ε. When j<k coverage is deterministically false. Therefore weak list convergence gives convergence of the probability of every finite-cutoff k-coverage event, first conditional on each j and then by summing and controlling the uniformly tight counts.

To remove the cutoff in the finite-n Poisson cloud at fixed s, apply exactly the independent witness argument of Section 2. The omitted point-cover expectation, for sε≤η_0, is bounded by

    C_0 s^δ n E[(Y/a_n)^δ 1{Y/a_n≤ε}].                                                     (6)

Regular variation and Karamata's integration theorem for the truncated moment yield

    n E[(Y/a_n)^δ 1{Y/a_n≤ε}] → α ε^(δ−α)/(δ−α).

To verify the constants, for x large use E[Y^δ 1{Y≤x}]=δ∫_0^x t^(δ−1)bar F(t)dt−x^δ bar F(x) (valid also with atoms at x), then Karamata gives integral asymptotic x^δ bar F(x)/(δ−α) and n bar F(a_n)→1. This proves the displayed limit. Exact Pareto marks also satisfy this by direct integration.

For the fixed-sample cloud, condition on the set of indices of retained >ε radii and their complete marks/locations. The omitted radii are independent with law q conditioned on q≤ε, their centers iid μ and independent of this conditional information. Thus the omitted point-cover expectation is at most (6) divided by P(q≤ε), which tends to one for fixed ε (if that probability is zero the omitted set is empty). The same limiting upper bound follows. Combining this with finite-cutoff convergence and the limiting-cloud omission bound (5) applied to q≤ε with scale s (and λ=1), and then letting ε↓0, proves convergence of full coverage at every fixed s. Scaling all limiting radii by s sends the intensity α q^−α−1dq to s^α times that density, yielding (2).

For the finite Poisson cloud with exact Pareto marks and a_n=n^(1/α), its radius intensity is exactly α q^−α−1dq restricted to q≥1/a_n, so it can be realized literally by a truncation of Π_1. Bound (3) or (5) at scale s gives the stated one-sided power rate. For the fixed n Pareto model choose ε=n^−1/(δ+α)>1/a_n. The >ε counts for the finite sample and Π_1 have laws Bin(n,p) and Pois(np) with p=ε^−α/n, and the conditional center/mark laws coincide exactly. The elementary binomial Poisson total variation bound C n p² follows by independently coupling each Bernoulli(p) to a Poisson(p) with error O(p²) and summing mismatch probabilities. Thus finite-cutoff error is O(n^−1 ε^−2α); omitted errors are O_s(ε^(δ−α)) using direct Pareto integration and P(q≤ε)≥1/2 for large n. Both terms equal O_s(n^−(δ−α)/(δ+α)). The inequalities are uniform for s in bounded compact subsets of (0,∞), since only a power s^δ occurs in the omitted-mass bounds.

The conditional finite-subcover claim of Theorem 2 now follows quantitatively: by (2) the full coverage probability tends to a strictly positive p (proved next), the omission error is O(ε^(δ−α)) in limsup, and truncated counts have a finite Poisson limit. Choose ε to make the first error small relative to p, then M to make the count-tail error small relative to p. This controls the minimum sufficient number of balls conditional on full coverage, uniformly asymptotically in n.

## 4. Proper continuous threshold cdf and geometric constants

For x,y∈A set

    K(x)=∫_A d_A(x,y)^−α μ(dy),
    J=∫_A e(y)^−α μ(dy),      e(y)=max_{x∈A} d_A(x,y).

Values at distance zero in K may be defined as +∞ because μ has no atoms. Condition (1) and α<δ give a finite uniform bound on K: the contribution from distances r≤η is O(η^(δ−α)) by annular summation or integration of the upper small-ball bound, and distances above η give at most η^−α μ(A). The same small-distance estimate, uniform in x, shows K is continuous, by approximation with the continuous bounded kernels (d_A(x,y)+η)^−α as η↓0. In detail split distances ≤√η, whose both contributions are O(η^((δ−α)/2)), from distances ≥√η, on which bounded relative shift η/d_A≤√η gives uniformly vanishing relative error against uniformly bounded K. Compactness yields K_*=min_{x∈A}K(x)>0 (each distance≤D and μ(A)>0). Also e(y)≥D/2>0 by triangle inequality from a pair attaining diameter; hence J finite positive.

For p(s)=P_k(s^α), the count of limiting balls covering any fixed x has Poisson law of mean s^α K(x), by integrating the intensity from q≥d_A(x,y). Thus p(s)≤P(Pois(s^α K(x))≥k)<1 and p(s)→0 as s↓0. Conversely every one of at least k balls with radius at least D covers the whole A; their count is Poisson of mean s^α μ(A)D^−α. This event has positive probability for all s>0 and tends to one as s↑∞. In particular p(s)∈(0,1) and has the desired endpoints.

For each fixed finite cutoff of Π_1 with q>ε, its scaled coverage probability is continuous in s>0: for any converging deterministic scale sequence the continuous h_k test of Section 3 yields indicator convergence except on the null boundary at the limiting s, hence dominated convergence. The small-ball omission bound is uniform over s in every compact positive interval, so p is the uniform limit of these continuous functions and is continuous. It is nondecreasing by the monotone scale coupling. A concrete limiting R_k can be defined as the infimum over positive rational s such that a finite subset of Π_1 k-covers at scale s. This is measurable; continuity and monotonicity of p give P(R_k≤s)=p(s) by squeezing between rational scales below and above s. In the finite models the minimum coverage parameter if finite is attained (closed finite union and continuous radii with respect to scale), so their cdfs are the probabilities in (2). Even if too few positive-radius marks cause R_{n,k}=∞ on some exceptional finite-n event, those masses vanish in the limit by the endpoint p(s)→1. Thus the stated weak convergence holds. We do not claim finite-n moment convergence when marks can be zero.

## 5. Sharp tails of the heavy-radius limit

**Theorem 3.** For λ↓0 and λ→∞ respectively,

    P_k(λ) ∼ (λ J)^k/k!,                                                                      (7)
    lim_{λ→∞} λ^−1 log(1−P_k(λ)) = −K_*.                                                    (8)

Consequently P(R_k≤s)∼J^k s^(αk)/k! as s↓0 and log P(R_k>s)∼−K_* s^α as s↑∞. All positive moments of R_k are finite and its negative moment of order t>0 is finite precisely when t<αk. No polynomial prefactor is asserted in (8).

**Proof of (7).** The intensity of balls covering all of A individually is λJ by integrating q≥e(y). Thus the event of at least k individually full-cover balls supplies the lower bound P(Pois(λJ)≥k)∼(λJ)^k/k!.

For the upper bound fix ε<min(η_0,D/2). Let N be the total count of big balls q>ε, with mean N_ε=λ μ(A) ε^−α. If exactly k big balls k-cover A, all k must individually cover A. Their event is contained in the giant-ball event just counted (and all giant balls exceed ε). If N≥k+1, its probability is O_ε(λ^(k+1)) as λ↓0. If N=k but the big balls fail k-coverage, choose the witness point and use independence: the probability of repair by small balls conditioned on this big cloud is at most C λ ε^(δ−α), and P(N=k)=O_ε(λ^k). Thus this case contributes O_ε(λ^(k+1)).

It remains to handle N<k without wasting powers of λ. Fix a deterministic reference point x_0∈A. Full coverage when N<k requires that the total number of balls covering x_0 is at least k, including at least one small ball. The counts of big and small balls touching x_0 are independent Poisson variables with means at most λK(x_0) and C λ ε^(δ−α), respectively, by (5). If B,S are these counts then

    P(B+S≥k, S≥1) ≤ Σ_{j=1}^k P(S≥j) P(B≥k−j).

For any nonnegative integer Poisson variable of mean m, P(Pois(m)≥r)≤m^r/r! for integers r≥1 (factorial moment), and for r=0 the bound is one. Thus for ε≤1 the last sum is O(λ^k ε^(δ−α)), with constant independent of ε,λ as λ↓0. Combining cases and dividing by λ^k, then taking limsup as λ↓0 followed by ε↓0, proves the matching coefficient in (7). In particular the leading rare full-coverage event is k individual giant covering balls, not many small grains.

**Proof of (8).** If x_* minimizes K, then failure probability is at least P(Pois(λK_*)<k)≥exp(−λK_*), since a fixed point must be k-covered. This gives the liminf. Fix η>0 and choose a finite η-net x_1,…,x_M in A. If for each x_i at least k balls have radius q≥d_A(x_i,y)+η, then every point of A within η of a net point is k-covered by the same k balls, by triangle inequality. The count of these margin-η balls at x_i is Poisson of mean λ K_η(x_i), where K_η(x)=∫(d_A(x,y)+η)^−α μ(dy). Independence between net counts is unnecessary. Failure probability is bounded by the sum over the finite net of P(Pois(λK_η(x_i))<k). For fixed η, logarithmic rate of each Poisson lower tail is minus its mean divided by λ; the maximum in the finite sum gives limsup ≤−min_i K_η(x_i)≤−inf_x K_η(x). The uniform convergence K_η→K above implies the limsup ≤−K_* as η↓0. This proves (8). The moment statements now follow from integrating the cdf near zero and tail near infinity. □

## 6. Source and scope of priority

The exact primary Penrose–Higgs statement was inspected in arXiv PDF Section 2.2, Theorems 2.9–2.10 (finite d+ε moment) and Remark 2.14 (infinite dth moment and nontrivial restricted-covering scaling question). The source's unrestricted infinite-moment full-coverage statement is a different model; all our centers lie in A. Standard Poisson mark convergence for regularly varying tails and Karamata's theorem are established tools, not claimed new. The independent-witness compact-coverage omission lemma and one-fold Euclidean Poisson law, quantiles and finite-subcover property are credited to He; they are not newly claimed here. The distinct scope is arbitrary compact metric upper-ball exponent and all fixed k, deterministic sample-count transfer and explicit finite-n rates, and the exact two tails including the rare k-giant coefficient. Conventional searches of the source identifier, Remark 2.14, infinite moment/Pareto restricted coverage, and alternative catalog sites found the cited source and standard whole-space Boolean theory, but no matching sub-dimensional restricted coverage theorem. Internal repository exact source-ID search returned none. Independent direct World Research State screening identified the exact He WRS-P004428-v1 prior and inspected its full text. The prior's Theorem 2 contains the one-fold Euclidean α<d limit, missed-point cutoff and finite subcover/quantile conclusions, and the small/large intensity endpoint limits and basic spanning-ball/fixed-point bounds. Its Theorems 1 and 3 address more general infinite-moment quantiles and slow-variation issues. The direct comparison found no all-k result, upper-small-ball general metric scope, binomial/Pareto quantitative rates, or the exact coefficients/exponential failure rate (7)–(8). These specific extensions passed the two internal mathematical audits described above; priority screening remains provisional. We state the scope only for α<δ (in Euclidean domains α<d), not all E[Y^d]=∞ laws.
