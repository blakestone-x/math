# A continuous stable Lévy rank-permuton family between the recursive separable and Wiener permutons

## Abstract

We construct a continuous family of random permuton laws indexed by α∈[0,2]. For α>0 the law is the rank-occupation graph of a symmetric α-stable Lévy process. Every member, including both endpoints, has the same two-dimensional arcsine intensity. The endpoint α=2 is the Wiener permuton; α=0 is the unbiased recursive separable permuton. The laws for α>0 arise as limits of atomless IID walks in the corresponding uncentered stable domains of attraction. Their exact finite sampling distribution is that of the ranks of a Linnik random walk with characteristic function (1+|u|^α)^−1 for its increments. As α tends to zero the powered log-magnitudes are uniformly anti-concentrated; this gives an explicit total-variation bound of order α k² log(k+1) for the law of a k-point sample relative to recursive separable sampling. This continuous interpolation contains uncountably many distinct laws with the same intensity.

## 1. Source and statements

Peter E. Francis and Peter Winkler, *Permutations from Random Walk*, arXiv:2312.09368v2, 21 September 2026, https://arxiv.org/abs/2312.09368 , prove the finite-variance Wiener rank-permuton limit (Theorem 8 and §3.2), its finite Laplace-increment sampling representation (Theorem 29), the common finite intensity for symmetric atomless walks (classical Darling theorem and Theorem 16 for its limit), and a family indexed by discrete L∈N_0∪{∞} interpolating the Wiener and recursive separable endpoints through signed recursive block splits (Theorems 31–34). We construct a different interpolation, with a continuous stable index and a quantitative endpoint sampling estimate. We do not claim the first rank-permuton construction, first arcsine intensity result, or first discrete interpolation.

A permuton is a Borel probability on [0,1]² with both marginals uniform. Its pattern sample of size k is obtained from k IID points of the measure, ordering by first coordinate and ranking their second coordinates; both coordinate ties have probability zero. For a pattern τ∈S_k let t(τ,μ) denote the probability of that sample equaling τ conditional on μ. If μ is random, its intensity is its averaged measure I_μ=E μ, defined by integration of bounded continuous test functions. We write W for the Francis–Winkler Wiener permuton and M_sep for the unbiased Féray–Rivera-Lopez random recursive separable permuton, not the different Brownian separable permuton.

For α∈(0,2], use the symmetric strictly α-stable Lévy process L_α on [0,1], L_α(0)=0, with independent stationary increments and characteristic function

    E exp(iu L_α(t)) = exp(−t |u|^α).

Define its occupation probability ν_α as the pushforward of Lebesgue time by L_α. Its cumulative distribution function is H_α(z)=∫_0^1 1{L_α(t)≤z}dt. Define

    M_α = (t ↦ (t,H_α(L_α(t))))_# Leb_[0,1]       (α>0),
    M_0 = M_sep.

**Theorem.** The occupation measure is atomless almost surely for every α>0, so M_α is a well-defined random permuton. The following assertions hold.

1. M_2 has law W. The map α↦Law(M_α) on [0,2] is weakly continuous into probability laws on the compact permuton space. Here continuity is in law, not a pathwise common coupling assertion.
2. For every fixed α>0, let X_1,X_2,… be IID atomless real increments with S_j=Σ_(i=1)^j X_i, S_0=0. If for positive a_n the uncentered random walk S_floor(nt)/a_n converges in law in D([0,1],J1) to L_α(t), then the grid permutons of the relative ranks of S_0,…,S_n converge in law to M_α. This includes symmetric atomless increments in the usual domain of attraction of the centered symmetric α-stable law, by the classical stable functional limit theorem; more generally no finite-n symmetry is needed when the stated uncentered limit holds.
3. For all α∈[0,2], I_(M_α)=ρ, the exact common intensity of Francis–Winkler. Explicitly ρ is the distribution of

       (U, U A + (1−U) A′),

   where U is uniform on [0,1] and A,A′ are independent arcsine variables, with density 1/[π sqrt(a(1−a))] on (0,1), independent of U.
4. For α>0 and each integer k≥1, the averaged k-point pattern distribution from M_α is exactly the law of the ordinal pattern of 0,Z_1,Z_1+Z_2,…,Σ_(j=1)^(k−1) Z_j, where Z_j are IID symmetric Linnik variables with

       E exp(iu Z_j) = 1/(1+|u|^α).                          (1)

   In particular, this determines the entire law of the random permuton. For α=2 this is the earlier Laplace representation.
5. For each k≥1 the total-variation distance between the averaged size-k sample laws of M_α and M_0 is bounded by

       min(1, α (k−1)(k−2) log(k)/e)       for k≥2,          (2)

   and is zero for k=1. The samples are the induced ordinary permutation patterns. The bound is valid for every k and α>0, with no asymptotic hidden constant. In particular it gives convergence even for growing k if α k² log(k+1)→0.
6. For every α>0 the annealed density of a nonseparable pattern, e.g. the order 2413, is positive, whereas for M_0 it is zero. The family contains uncountably many different laws with exactly the same intensity ρ. No injectivity claim for α↦Law(M_α) is made.

## 2. The occupation-rank construction for jump paths

For each α>0 and fixed s<t the increment L_α(t)−L_α(s) has an atomless distribution: its characteristic function exp(−(t−s)|u|^α) is integrable, so Fourier inversion gives a continuous density. By Tonelli's theorem,

    E ∫_0^1∫_0^1 1{L_α(s)=L_α(t)} ds dt = 0.

The nonnegative double integral is therefore almost surely zero. For any probability ν on R the diagonal mass of ν⊗ν is Σ_x ν({x})², the sum over its at most countably many atoms. Applying this pathwise to the occupation probability shows that ν_α is atomless almost surely. Its CDF H_α is continuous, though it need not be strictly increasing everywhere. For uniform T independent of the path, the conditional law of L_α(T) is ν_α, so H_α(L_α(T)) has uniform conditional law on [0,1] by the probability integral transform for continuous CDFs. This gives the vertical marginal of M_α, and the horizontal marginal is uniform by definition. Measurability of the random measure follows, for instance, by expressing the CDF composition as the integral of the joint measurable function (s,t,path)↦1{path(s)≤path(t)} and integrating bounded continuous test functions in t. The paths are cadlag, and the evaluation and integral maps on D are measurable.

For α=2 the process L_2 is √2 times standard Brownian motion. Multiplying all heights by the same positive number changes their rank-CDF graph by nothing. Thus our M_2 is exactly the Wiener permuton of Francis–Winkler.

We also record a deterministic continuity statement adequate for walks with jumps. Suppose x_n→x in the J1 topology of D([0,1],R), and the occupation probability ν_x=(x)_#Leb has no atoms. Then x_n(t)→x(t) at every continuity point of x, in particular for almost every t (the discontinuities of a cadlag path are at most countable). For any bounded continuous f:R→R, dominated convergence gives ∫f(x_n(t))dt→∫f(x(t))dt. Thus the occupation measures converge weakly, and because H_x is continuous, their CDFs H_(x_n) converge uniformly to H_x on R. The latter standard fact follows by choosing a finite grid of continuity points with small CDF increments and using monotonicity and the tails. Consequently for almost every t,

    H_(x_n)(x_n(t)) → H_x(x(t)),

by uniform CDF convergence and continuity of H_x. Integrating a bounded continuous test function of (t,H_(x_n)(x_n(t))) yields weak convergence of the graph probabilities to the corresponding graph of x. The prelimit graphs need not themselves be permutons if their occupations have atoms.

Apply this to w_n(t)=S_floor(nt)/a_n for 0≤t≤1. The values S_0,…,S_n are distinct almost surely because every nonempty finite sum of independent atomless increments is atomless. The occupation CDF of w_n gives equal mass 1/n to each of S_0/a_n,…,S_(n−1)/a_n. On t∈[j/n,(j+1)/n), its value at w_n(t) is (r_j+1)/n, where r_j is the zero-based rank of S_j among these first n values. The full n+1-rank R_j differs from r_j by at most one, since only S_n is added. Thus its graph probability differs weakly by o(1), deterministically, from the grid permuton of the full n+1 ranks: couple the first n grid masses matching indices, with horizontal |t−j/(n+1)|≤2/n and vertical |(r_j+1)/n−R_j/(n+1)|≤3/n, plus the one grid square of mass 1/(n+1) not present in the occupation graph. One may first remove and renormalize the last grid square to match mass 1/n each; its removal changes total variation by 1/(n+1). Grid squares have side 1/(n+1), so use either rank lower corner or any uniform position in their squares without affecting convergence.

Now the deterministic continuity at almost every limit path, combined with Skorokhod's representation theorem (D,J1 is Polish) and dominated convergence on those coupled paths, proves assertion 2. Equivalently one can use the continuous mapping theorem with the above deterministic grid comparison. The assumptions are deliberately about the uncentered rank walk: subtracting a linear time-dependent drift from the partial sums may change their ranks, so a mere centered domain of attraction whose centering does not vanish under normalization is not sufficient for this formulation. For symmetric IID increments the classical stable functional limit theorem applies without centering whenever their partial sums normalized by a_n converge to the given strict stable law (Skorokhod 1957, *Limit Theorems for Stochastic Processes with Independent Increments*, Theory Probab. Appl. 2, 138–171; Whitt, *Stochastic-Process Limits*, 2002, Theorem 4.5.3; for the Gaussian endpoint the ordinary functional CLT). We invoke those invariance principles as known, not new.

## 3. Common intensity

Take IID increments with precisely the law of L_α(1). Scaling their partial sum process by n^(1/α) gives the same finite-grid process law as sampling the single path L_α on j/n, j=0,…,n, by stationarity, independence and strict stability. These sampled rank grid permutons converge in distribution to M_α by the preceding path argument: the step samples x(floor(nt)/n) tend to x(t) at every continuity point of the cadlag path, enough for the same occupation/graph proof. No sample interpolation regularity or Lévy local-time theorem is needed.

The distribution of L_α(1) is symmetric and atomless. The classical Darling one-point rank identity, stated in Francis–Winkler Theorem 4, and their finite intensity Lemma 15 apply for each n. Thus the expected grid permuton of these n+1 ranks is exactly the common finite intensity ρ_n identified in the source. Their Theorem 16 proves ρ_n⇒ρ, with precisely the law stated above in their introduction's Eq. (1). For any bounded continuous h on [0,1]², the function μ↦∫h dμ is bounded continuous in the weak permuton topology. Taking its expectation along the convergence in law just proved yields ∫h dI_(M_α)=∫h dρ. This proves the common intensity for every α>0. For M_0=M_sep this is the earlier source Theorem 31 (and Féray–Rivera-Lopez Corollary 1.10). Hence all intensities are exactly the same. We neither assume the walk in assertion 2 is symmetric at finite n nor need to identify its finite-n intensities; the limiting random permuton already has this intensity.

## 4. Exact Linnik sampling representation

Fix k≥2, and take k independent uniform observation times, sorted as T_1<⋯<T_k. Conditional on the path, these generate an IID sample of the graph permuton before sorting. The H_α values at these times are conditionally iid uniforms before sorting, so there are no ties with probability one. Since H_α is nondecreasing, their ordinal ordering agrees exactly with the ordinal ordering of L_α(T_i).

The k+1 spacings (T_1,T_2−T_1,…,T_k−T_(k−1),1−T_k) have the normalized independent exponential law

    (E_0,E_1,…,E_k)/T,   T=Σ_(j=0)^k E_j,

with E_j IID exponential of mean one. This follows, for example, from the constant uniform-order-statistic joint density on the simplex: changing variables from E_j to total T and normalized spacings has Jacobian T^k and factors out the total. The observation times are independent of L_α. Conditional on their spacings, the k−1 differences L_α(T_(j+1))−L_α(T_j), j=1,…,k−1, are independent. By strict stability their joint law can therefore be represented by

    (E_j/T)^(1/α) Y_j,  j=1,…,k−1,

where Y_j are independent copies of the standard symmetric α-stable L_α(1) and independent of all E_j. Subtract the initial observed value L_α(T_1) from all sampled values, and multiply by the positive common factor T^(1/α); neither operation changes the ordinal pattern. The resulting pattern is that of partial sums with IID increments Z_j=E_j^(1/α)Y_j. Their characteristic function is

    E exp(iu Z_j) = E exp(−E_j |u|^α) = ∫_0^∞ exp(−v(1+|u|^α))dv
                   = 1/(1+|u|^α),

as asserted in (1). No independence of the normalization T from the increments is required after this common-factor cancellation. For k=1 the pattern is trivial. At α=2 this is the centered symmetric Laplace law, exactly the known Francis–Winkler Theorem 29 (up to irrelevant common scale).

## 5. The small-index endpoint and exact sampling comparison

For m=k−1≥2 set A_j=α log|Z_j|=log E_j+α log|Y_j|. The variables are well defined almost surely (the stable law has no atom at zero). The density of log E_j is g(y)=exp(y−exp y), uniformly bounded by 1/e, since r exp(−r)≤1/e for r>0. Conditional on Y_j, the variable A_j is a translation of log E_j, so its unconditional density is also bounded by 1/e, independently of α. The A_j are IID and independent from the signs ε_j of Z_j, which are IID fair signs by symmetry of the atomless Y_j. For any pair i≠j and δ>0, conditioning on A_i gives

    Pr(|A_i−A_j|≤δ) ≤2δ/e.

Take δ=α log(m+1). A union bound over unordered pairs gives the bad-event probability ≤m(m−1)α log(m+1)/e. Off this event all pairwise magnitude ratios between the larger and smaller |Z_j| exceed m+1, because log|Z_j|=A_j/α. In particular every nonempty subset's greatest magnitude exceeds the sum of all its other magnitudes (at most m−1 terms, each smaller than 1/(m+1) times that greatest one). Thus the sign of a sum of any subset of the signed increments is the sign of its greatest-magnitude summand. The relative order of the m+1 partial sums is determined solely by this dominance rule applied to each nonempty consecutive interval of increments.

Define a comparison vector by replacing the magnitudes with 1,2,4,…,2^(m−1) assigned according to their rank order among |Z_1|,…,|Z_m|, retaining the same signs. These powers of two are strictly superincreasing, so the same sign dominance rule holds on every interval. The comparison and original partial-sum patterns agree off the bad event. Because the original magnitudes are IID continuous, their rank order is uniformly random on S_m, and independent of the fair signs. Therefore the comparison increments are exactly a uniformly random signed permutation of these powers of two. The coupling inequality bounds the total variation of the two partial-sum pattern laws by the bad-event probability capped at one. If m=0 or m=1 the patterns already agree exactly under this construction, consistent with (2).

It remains to identify the comparison law with actual samples of M_sep, not merely a finite recursive construction. Francis–Winkler Proposition 30 states that the signed powers-of-two pattern of size m+1 has the law of the corresponding size-(m+1) random recursive separable permutation, generated by repeatedly choosing a uniform entry and replacing it by an increasing or decreasing pair with fair sign. Féray–Rivera-Lopez, *The permuton limit of random recursive separable permutations*, arXiv:2306.04278v2, Confluentes Math. 15 (2023), 45–82, https://cml.centre-mersenne.org/articles/10.5802/cml.92/ , Proposition 3.9 and Proposition 3.10 show this family is consistent under deletion of a uniformly random entry; Theorem 1.2 proves convergence of its grid permutons to M_sep. For any fixed k, sample k points from a size-N grid permuton. The horizontal cell indices are IID uniform among N indices and distinct with probability tending to one as N→∞. Conditional on distinct indices their induced pattern has exactly the k-size recursive law by the deletion consistency. By convergence of the grid permutons, these samples converge to the induced size-k sample of M_sep (the continuity of sample probabilities is detailed in the next section). Thus the size-k comparison law is exactly the actual averaged sample law of M_0, and (2) follows, including the growing-k consequence. The prior recursive consistency and convergence are essential here and are explicitly credited.

## 6. Continuity in law and uncountably many laws of common intensity

We include a standard sampling argument to justify rigorously how annealed finite pattern laws identify the random permuton law.

For fixed k, the function μ↦t(τ,μ) is continuous on the compact permuton space: weak convergence of μ gives weak convergence of its k-fold product, and the discontinuities of the rank-pattern indicator lie in the union of coordinate-tie hyperplanes. Under μ^⊗k this union has zero mass because both marginals are uniform, so the Portmanteau theorem gives convergence of each probability. This also gives convergence of averaged pattern probabilities along any convergence in law of random permutons, by bounded continuity.

Conversely the collection of these averaged sample probabilities for every finite pattern determines the random permuton law. For deterministic μ, take an infinite IID sequence of points from μ, and form their rank grid permutons. Their ordinary empirical joint measures tend almost surely weakly to μ, by the strong law on a countable dense family of continuous test functions on the square. Their horizontal and vertical empirical CDFs each converge uniformly to the uniform CDF by the ordinary Glivenko–Cantelli theorem. Consequently replacing coordinates by their normalized ranks changes every point's coordinates by o(1) uniformly, and smearing each rank into the corresponding grid square changes coordinates by at most O(1/k). Thus the sampled-permutation grid measures tend almost surely to μ. Conditional on a random μ the same conclusion holds, by integrating the conditional probability-one event. The law of each of these grid measures is exactly specified by the averaged size-k sample law, and their limit in distribution is the law of μ. This proves identification. In particular, if the averaged sample probabilities for a sequence of random permutons converge at every fixed k to those of M, compactness gives subsequential limits of their laws, continuity transfers the pattern probabilities, and identification forces every subsequential limit to equal Law(M); hence full convergence.

For each α_0∈(0,2], characteristic functions (1+|u|^α)^−1 converge pointwise to (1+|u|^α_0)^−1 as α→α_0 within (0,2]. The latter is continuous at zero, so the Linnik increment laws converge weakly by Lévy's continuity theorem. Fixed finite product measures of increments also converge. The partial-sum order map is discontinuous only when some nonempty interval sum is zero. Such a sum is atomless because it is a convolution of independent atomless Linnik laws (conditional on E_j>0 the stable variable has an atomless density). Therefore each fixed-k averaged pattern law is continuous in α at α_0. At α=0 the quantitative comparison (2) proves continuity for every fixed pattern. The preceding identification argument now yields the full weak continuity of α↦Law(M_α). This is also an independent proof of α↑2 convergence to W.

Finally every Linnik variable for α>0 has full support on R. One elementary verification uses the classical Gaussian subordination of symmetric stable laws: for α<2, if V is a positive α/2-stable random variable with Laplace transform E exp(−sV)=exp(−s^(α/2)), and G is an independent standard Gaussian, then √(2V)G has characteristic function exp(−|u|^α). V is strictly positive almost surely since its Laplace transform tends to zero as s→∞. Conditional on V and E>0, Z=E^(1/α)√(2V)G is a nondegenerate Gaussian, so every nonempty real open interval has positive probability. The α=2 case follows directly from the Gaussian Y. Thus three independent Linnik increments each in a sufficiently small open neighborhood of (2,−3,2) have positive joint probability. Their four partial sums are then ordered like (0,2,−1,1), i.e. one-based ranks (2,4,1,3), the nonseparable pattern 2413. In M_sep this density is zero almost surely (all finite recursive separable permutations avoid 2413 and 3142, and sample consistency preserves that). Hence

    α ↦ E t(2413,M_α)

is a continuous real function on [0,2], equal to zero at zero and strictly positive at every positive α. In particular its range contains an interval of positive length by the intermediate value theorem. Distinct values of this expectation imply distinct random permuton laws. This proves the existence of uncountably many laws of a single common intensity ρ within our stable family, without assuming or asserting that every pair of indices gives distinct laws.

## 7. Antecedents and scope

Francis–Winkler arXiv:2312.09368v2 Theorems 4, 8, 16, 29, Proposition 30 and Theorems 31–34 give the preceding finite-rank, Wiener, Laplace sampling, recursive-separable and discrete interpolation results. Féray–Rivera-Lopez arXiv:2306.04278v2 Proposition 3.10 provides recursive size-consistency, crucial for identifying the exact finite comparison law. The general characterization of random permuton laws by expected pattern densities is classical; see Bassino–Bouvel–Féray–Gerin–Maazoun–Pierrot, *Universal limits of substitution-closed permutation classes*, JEMS 22 (2020), 3565–3639, Theorem 2.5. Their stable-tree permutons are a different model from the Lévy rank-occupation permutons considered here; we avoid using the ambiguous term “stable permuton” alone. The classical stable functional limit theorem, normalized exponential spacings, stable Gaussian subordination and total-variation coupling inequality are credited antecedents. In particular, no novelty claim applies to the Linnik law or its representation as an independent exponential-scaled stable variable.

Targeted historical and current searches for Lévy rank permutons, Linnik permutation sampling and stable-index interpolation to both source endpoints found the Francis–Winkler source (September 2026 revision) and unrelated substitution-tree stable permutons, not the continuous family or endpoint coupling estimate. Live own source ID search is zero; raw WRS 14,045 and AIRR 5,021 title/query entries have no source or exact phrase match. Targeted aiXiv, Hexagon, WRS and Dualverse queries did not locate a matching result. Independent source/priority and mathematical cold audits requested. The source itself does not state this specific continuum as an open conjecture; we claim a new structural extension of its discrete interpolation, not resolution of a named conjecture. The result is confined to the symmetric strict stable family and uncentered functional attraction. No skew stable family, pairwise index-identification theorem, sharp endpoint rate, pathwise functional common coupling of different α, or result on arbitrary dependent increments is claimed.
