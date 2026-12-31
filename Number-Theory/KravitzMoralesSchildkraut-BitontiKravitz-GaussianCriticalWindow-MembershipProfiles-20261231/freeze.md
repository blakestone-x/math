# Exact Gaussian membership profiles in the critical window of random numerical semigroups and distinct subset sums

## Abstract

Let A_p be an independent Bernoulli(p) subset of the positive integers. For its numerical semigroup S_p and its set D_p of sums of distinct selected integers, we prove exact pointwise membership probabilities across the random entropy transition at its fluctuation scale p^{-1}log^{3/2}(1/p). The profile is the standard Gaussian distribution function after explicit centering and variance normalization. More strongly, any finitely many deterministic critical-window targets have membership indicators asymptotically given by thresholding the same two-dimensional Gaussian entropy fluctuation: within either model there is one common random threshold, while across the two models their limiting Gaussian thresholds have correlation 3/4. The upper implication follows from the preceding simultaneous entropy-cutoff theorems; the lower implication needs a new conditional exact-site argument, since a sparse count below a random cutoff alone does not rule out membership of a prescribed integer.

## 1. Setting and statements

Let ξ_a=1_{a∈A_p}, a=1,2,..., be independent Bernoulli(p). Write S_p=⟨A_p⟩ for its additive monoid (unrestricted nonnegative integer coefficients) and D_p=FS(A_p) for finite distinct subset sums (binary coefficients), both including zero. Put L=log(1/p), C=ζ(2)=π²/6, and index models by M∈{−,+}, meaning S_p or D_p respectively. Define

    f_-(z)=−log(1−e^{-z}),   f_+(z)=log(1+e^{-z}),
    λ_-=2C,                λ_+=C,
    c_-=1/(4C)=3/(2π²),    c_+=1/(2C)=3/π²,
    W_M=Σ_{a≥1}ξ_a f_M(λ_M pa/L),   T_M=(L−W_M)/λ_M.

The preceding companions *Joint Gaussian fluctuations at the sharp random-numerical-semigroup transition* and *Gaussian fluctuations of distinct-subset-sum gaps and their exact correlation with semigroup fluctuations* (31 December 2026) prove two results invoked here exactly:

(i) For each fixed ε>0, with probability tending to one every integer n with pn/L≥T_M+ε√L belongs to model M, simultaneously in either model.

(ii) Jointly,

    ((T_-−c_-L)/√L, (T_+−c_+L)/√L) ⇒ (Z_-,Z_+),

where the centered Gaussian pair has common variance

    σ²=54ζ(3)/π⁶

and correlation 3/4. These previous results are credited, not re-claimed. They concern random entropy thresholds and simultaneous upper coverage; their lower bound counts all represented integers below the entropy cutoff, not the probability of membership of any specified integer there.

The primary KMS source is Kravitz–Morales–Schildkraut, *Statistics of Erdős–Rényi random numerical semigroups*, arXiv:2509.12862v2, https://arxiv.org/pdf/2509.12862v2 , §4 items (1)–(2), p.9, asking about fluctuation distributions and sharpness of the sparse-to-dense transition. Bitonti–Kravitz, *Gap sets of random generalized numerical semigroups*, arXiv:2604.24891v1, https://arxiv.org/pdf/2604.24891v1 , §5.3 p.18, asks about limiting pointwise membership probabilities in the normalized product regime. Their Thm1.2–1.3 give coarse upper coverage and their Proposition3.6 already supplies the fresh residual technique used in preceding upper arguments. We address here the exact one-dimensional critical-window probabilities, not the higher-dimensional fluctuation or critical-boundary law.

**Theorem.** For each M and any deterministic integer-valued sequence n=n(p)>0 with

    (pn−c_M L²)/L^{3/2} → z∈ℝ,                           (1)

the membership probability tends to

    Pr(n∈M_p) → Φ(z/σ),                                  (2)

where Φ is the usual standard normal CDF. More strongly, if E_n=pn/L, then

    Pr(1{n∈M_p} ≠ 1{T_M≤E_n}) → 0.                       (3)

The convergence in (3) is uniform over all deterministic integer targets with the left side of (1) in an arbitrary fixed compact real interval, whether or not the offset itself converges.

For any fixed finite list of deterministic targets n_j(p) and model assignments M_j∈{−,+}, with normalized offsets converging to finite real numbers z_j, the entire list of membership indicators converges jointly in law to

    (1{Z_{M_j}≤z_j})_j.                                  (4)

In particular within a model the limiting events are nested by z, and for one target in each model with offsets z_-,z_+, the joint membership probability tends to the bivariate Gaussian CDF at (z_-/σ,z_+/σ) with correlation 3/4. At the central offsets z_-=z_+=0, each marginal limit is 1/2. No assertion is made that ALL points below the random threshold are simultaneously absent, or that (3) applies to a target chosen adaptively from A_p.

## 2. A deterministic exact-site conditional lower bound in the fluctuation window

Fix one model M, abbreviate λ=λ_M, f=f_M, c=c_M, W=W_M, T=T_M. Fix a compact normalized-offset bound |(pn−cL²)/L^{3/2}|≤B, with B finite independent of p. In particular n∼c L²/p uniformly over these deterministic targets. We show that for every fixed ε>0,

    sup_n Pr(n∈M_p, T≥E_n+ε√L) → 0,                     (5)

where the supremum runs over this compact critical window. The proof uses deterministic cells and a conditional cost-count bound, not the unconditional lower sparsity of the preceding manuscript.

Let h=floor(p^{-1}/L), a positive integer tending to infinity, and δ=ph/L∼L^{-2}. Partition positive integers into full blocks B_b={bh+1,...,(b+1)h}, indexed b≥0. Include all complete blocks intersecting [1,n], using them in full even if the last block extends beyond n. Let m=floor((n−1)/h), so blocks b=0,...,m are included. For sufficiently small p, m≥1. Each included block contains exactly h actual integer sites. Every possible generator used in a representation of n is among these sites by positivity of the selected generators. Any selected element larger than n in the last block may be counted as a possible candidate; this only enlarges our count and does not invalidate an upper bound.

The probability that the origin block B_0 contains any selection is at most ph≤1/L, so condition on its being empty, an event with probability tending to one. The remaining block selections retain their independent Bernoulli law. For b≥1 assign each labeled selected slot in B_b the rounded lower scaled energy bδ, which is strictly positive and no larger than its actual scaled energy pa/L. If n_b is its selected count, put

    W̃=Σ_{b=1}^m n_b f(λ bδ).

This is measurable in the block counts alone. We prove

    W̃−W=o_P(√L)                                         (6)

uniformly in the compact window, including the origin-block conditioning. On the origin-empty event, the discrepancy within the included nonorigin blocks is nonnegative when compared to their actual partition-weight sum because f is decreasing. Conditional on this event its expectation is at most

    ph Σ_{b=1}^m [f(λ bδ)−f(λ(b+1)δ)]
           ≤ ph f(λδ).

This telescoping bound follows by comparing the actual sites in each block to both scaled endpoints. It is O(log L/L) for f_- (by its logarithmic origin singularity) and O(1/L) for f_+ (bounded at zero), since δ∼L^{-2}. Thus by Markov the rounding discrepancy is o_P(√L). The excluded tail starts at scaled energy (m+1)δ≥E_n∼cL, uniformly. Its expected partition weight is at most p ∑_{a:pa/L≥E_n} f(λ pa/L)=o(1) uniformly; for sufficiently large t the function f(λ t) is bounded by a constant times e^{-λ t}, and the geometric-series or monotone integral estimate gives O(L e^{-λ cL/2}) at the compact-window targets. This remains true after the origin-empty conditioning since the disjoint tail selections are independent. On that event there is no omitted weight from B_0. Combining the rounding and tail comparisons proves (6), and adding the origin exception proves its unconditional high-probability form when restricted to that event. No approximation of W at cells chosen as a function of the selected sites is used.

The total number of selected slots in blocks 1,...,m is O(L²) with probability tending to one uniformly, because the number of sites is ≤n+h=O(p^{-1}L²) and their Bernoulli count has mean O(L²) (one may apply a binomial Chernoff bound with a fixed large multiple of this uniform bound). Condition on all included block counts, also enforcing this total-count event. Uniformly order the selected sites of each block, independently over blocks, by auxiliary labels. The selected positions of a block of count r then form a uniformly random ordered distinct tuple of r actual integers sampled from its h sites. Compare this to a tuple of iid uniform actual integers in that same block. The total conditional coupling failure across blocks is at most

    Σ_b binom(n_b,2)/h ≤ O(L^4/h)=O(pL^5)=o(1),          (7)

uniformly. Thus under the comparison law all labeled actual sites are independent uniform within their fixed assigned blocks. Importantly W̃, the total-count event and the rounded coefficient weights depend only on counts, not the individual actual sites.

For either model, any representation of n by selected slots in the exposed blocks has a coefficient vector ω with nonnegative integer entries (binary for D_p) and rounded energy bounded by E_n=pn/L. Because all rounded weights on these blocks are positive, the family of such rounded-admissible coefficient profiles is finite. By the elementary partition-product tilt, its size is at most

    exp(λ E_n+W̃).                                       (8)

This bound is pathwise for the conditioned counts: the partition product factors over slots with coefficient sum ∑_{r≥0}e^{-λ r bδ} or (1+e^{-λ bδ}), and each profile of rounded cost≤E_n contributes at least exp(−λ E_n) to that product. Hence (8) counts all admissible profiles before knowing the actual locations.

Any nonzero profile in this finite family has some positive coefficient ω_j. Under the iid actual-site comparison law, condition on every other site's value. The exact equation ∑ω_i a_i=n determines that slot a_j uniquely over ℚ (if an allowable integer exists at all). Its independent uniform law on h sites gives conditional probability at most 1/h. This applies without any bound on ω_j, without modular arithmetic, and for both models. The zero profile cannot represent n>0.

Consider now the count-measurable event

    λ E_n+W̃ ≤ L−(λε/2)√L.                              (9)

On this event, (8) and a union bound over all nonzero profiles give conditional probability of target membership under the iid site comparison at most

    exp(L−(λε/2)√L)/h = O(L exp(−(λε/2)√L))=o(1).        (10)

Transfer through the uniform conditional coupling (7), then integrate over all block counts satisfying (9) and the total-count bound. This proves the unconditional probability of n being represented while (9) holds, the origin block is empty, and the total count is good is o(1), uniformly over targets.

Finally T≥E_n+ε√L means W+λ E_n≤L−λε√L exactly, although T is not measurable in the included block counts. On the event of the approximation |W̃−W|≤(λε/2)√L, whose failure probability tends to zero uniformly by (6), this forces (9). This event implication is used only after the count-conditioned estimate, so there is no conditioning on the unknown tail or on a future-dependent cutoff. Adding the origin, count and approximation failures proves (5).

## 3. Exact limiting critical profile and common Gaussian threshold

The previous simultaneous upper-cutoff theorem gives for every fixed ε>0,

    Pr(n∉M_p, T≤E_n−ε√L)=o(1),                           (11)

uniformly for all integer n, since the single assertion covers all n above T+ε√L. Thus for any deterministic target in the compact critical window the mismatch probability in (3) is at most

    Pr(n∈M_p, T≥E_n+ε√L)
      + Pr(n∉M_p, T≤E_n−ε√L)
      + Pr(|T−E_n|≤ε√L).                                (12)

The first two terms vanish uniformly by (5) and (11). For the third write Y_p=(T−cL)/√L and z_n=(E_n−cL)/√L; it equals Pr(|Y_p−z_n|≤ε). By preceding result (ii), Y_p converges in distribution to N(0,σ²). As the limiting CDF is continuous, convergence of the CDFs is uniform in the real argument (partition the line into finitely many intervals with small limiting CDF increments and use monotonicity). In particular the limsup of the supremum of this term over all z_n in the compact interval is at most 2ε/(σ√(2π)), since the limiting normal density is bounded by 1/(σ√(2π)); possible atoms of Y_p do not affect this bound because the uniform CDF approximation controls left limits as well. Let ε decrease to zero. This proves (3) and its uniformity.

If z_n→z, the indicator threshold event {T≤E_n} has probability tending to Φ(z/σ) by the same CDF convergence, proving (2).

For a fixed finite list of targets (n_j,M_j), apply the mismatch bound (3) to each and take their union bound. With probability tending to one ALL their membership indicators equal the corresponding threshold indicators of T_{M_j}. The centered scaled two-dimensional threshold (T_-−c_-L,T_+−c_+L)/√L converges jointly to (Z_-,Z_+) by the preceding covariance theorem; the varying deterministic offsets z_j(p) converge to z_j. The finite map taking thresholds componentwise against those offsets is discontinuous only on the hyperplanes Z_{M_j}=z_j, which have Gaussian probability zero. The continuous mapping theorem with these convergent deterministic offsets (or direct convergence of rectangle probabilities) therefore yields (4). This argument needs no independence of the membership events, the two generator models, or their entropy fluctuations: all are built from the same Bernoulli set. The correlation 3/4 is invoked from the preceding exact joint entropy theorem.

## 4. Scope and attribution

The preceding exact first-order and Gaussian fluctuation manuscripts supply the random entropy cutoff and its covariance, while the current proof uses the anisotropic-cell exact-site idea in the simpler one-dimensional deterministic fine grid needed for fluctuation accuracy. The conditional cost-product upper count and independent-site anti-concentration give the missing lower implication for prescribed targets even when the relevant threshold is random. This is a pointwise critical-window distributional theorem and joint fixed-dimensional indicator law, not a simultaneous lower emptiness statement or a stronger random/adaptive target assertion. The source KMS and BK questions and their earlier upper methods are credited explicitly; no first claim for partition products, the elementary coupling or Gaussian CDF convergence itself is made.
