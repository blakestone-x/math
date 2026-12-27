# Binary–binary alignment with a growing small number of one-sided gaps: quenched Tracy–Widom and independent Gaussian composition fluctuations

Independent internal mathematical and source audits passed; external priority provisional.

## 1. Source and exact scope

Jun Tao Duan, Heinrich Matzinger, Ionel Popescu, Non-normal Limiting Distribution for Optimal Alignment Scores of Strings in Binary Alphabets, J. Stat. Phys. 168 (2017), 1056–1084, DOI10.1007/s10955-017-1835-6, primary abstract https://link.springer.com/article/10.1007/s10955-017-1835-6 (publisher full text subscription-limited). Latest unversioned preprint arXiv1703.05788v1 (16 Mar 2017) direct https://arxiv.org/pdf/1703.05788, §3 physical p7 defines X length n−k, Y length n, exactly k gaps in X only, all X letters matched; §4 physical p17 Theorem4.1 treats independent binary X and Gaussian Y, with polynomial gap growth exponent α<1/9. Immediately following Theorem4.1 the authors explicitly conjecture the same behavior for binary Y and sufficiently small positive α, identifying growing-dimensional Brownian coupling as the difficulty. Our theorem proves this qualitative small-positive-power conjecture for actual independent equiprobable binary letters, and gives a quantitative certified interval 0<α<3/34. It is not a solution of the source's separate last-page open problem on order-n gaps, or the unrestricted ordinary two-sided alignment problem.

The preprint's displayed Eq4.12, as directly indexed, has an inconsistent deterministic exponent 1/2+α/12; its proof Eq4.13 and Eq4.15 (and Eq3.15) explicitly have center 2 sqrt(nk), hence 1/2+α/2. We use the correct 2 sqrt(nk) normalization, give the exact row count k+1 and number of matched letters n−k, and do not assert a published journal typo because its full text was not accessible. The preprint theorem also includes α=0 although k=1 then cannot yield the large-dimension TW limit; we separately give the correct finite-k GUE law for the binary model. The Gaussian-Y theorem and its coupling are prior, explicitly credited.

Prior Brownian last passage = largest GUE eigenvalue: Yuliy Baryshnikov, GUEs and queues, PTRF 119 (2001), DOI10.1007/s004400000101, direct https://link.springer.com/content/pdf/10.1007/PL00008760.pdf; also Gravner–Tracy–Widom 2001. GUE TW edge: Tracy–Widom, Level-Spacing Distributions and the Airy Kernel, Commun. Math. Phys.159 (1994),151–174, arXiv hep-th/9211141, https://arxiv.org/abs/hep-th/9211141. Standard bounded-differences, Gaussian maximal and Lindeberg replacement arguments are prior methods. New contribution is the explicit fourth-order smoothing block coupling resolving the binary–binary increasing-dimension obstruction in this exact alignment model, with stronger quenched and joint law. No claim of a new random matrix identity.

Conventional exact title, author, binary alignment gap Tracy–Widom, later followup and indexed specialist registry terms (LTS, WRS, Hexagon, AIProofWatch, aiXiv) did not locate a direct binary-binary result; some registries not comprehensively accessible. Publisher version metadata confirmed, proof-conjecture pinpoint verified in latest arXiv only. Live math repo exact arXiv1703.05788 query zero at scout. Priority provisional and independent review required.

## 2. Statement and exact last-passage representation

Let (X_i) and (Y_j) be independent iid Rademacher sequences, taking ±1 with equal probabilities. For integers 0≤k<n, put N=n−k and d=k+1. Define the product-score one-sided alignment

    L_{n,k} = max_{1≤j_1<...<j_N≤n} Σ_{i=1}^N X_i Y_{j_i}.

This means no X deleted, exactly k Y deleted, zero gap penalty. For any fixed γ<3/34 and any deterministic integer sequence k=k(n) with k→∞ and k≤C n^γ,

    (L_{n,k}−2√(N d))/(√N d^(−1/6)) ⇒ TW_2.              (2.1)

Moreover the conditional law given the entire infinite Y sequence converges to the same TW_2 almost surely in Y. The unconditional law follows. Equivalently the numerator can center at 2√(nk) and denominator use √n k^(−1/6): we show their relative errors vanish. In particular k=floor(n^α), 0<α<3/34 answers the preprint's binary-binary small α remark.

Exact representation avoiding boundary ambiguities: set r_i=j_i−i. The j_i are strictly increasing iff the r_i are nondecreasing integers in {0,...,k}. Conversely any such r_i produces an admissible j_i=i+r_i, since i+r_i≤N+k=n. Define, for row r=0,...,k and integer t in [0,N],

    S_r(t)=Σ_{i=1}^t X_i Y_{i+r}.

Then the score is exactly

    L_{n,k} = max_{0=t_0≤t_1≤...≤t_d=N; t_r integers}
                  Σ_{r=0}^{k} [S_r(t_(r+1))−S_r(t_r)].  (2.2)

Nondecreasing times allow empty rows, corresponding exactly to consecutive skipped Y letters and gaps before/after matched letters. Nothing is approximated or lost at the ends. We condition on Y (rather than X as in the source); then vector increments X_i a_i are independent across i, with deterministic sign-vector a_i=(Y_i,...,Y_(i+k)) conditional on Y. Their conditional covariance is a_i a_i^T, not identity individually.

We additionally append a constant coordinate 1 to a_i, so the auxiliary walk S_aux(t)=Σ_{i≤t}X_i is coupled at the same time. Denote total vector dimension D=d+1; omitting this coordinate would be enough for (2.1). This makes the later joint composition theorem automatic.

## 3. Uniform smoothed block central limit lemma

Let deterministic a_1,...,a_ℓ∈R^D satisfy ||a_i||²=D. Let ε_i be iid Rademacher and g_i iid N(0,1), independent of independent Gaussian smoothing noises Z,Z'∼N(0,I_D). Define

    A=ℓ^(−1/2) Σ ε_i a_i,
    G=ℓ^(−1/2) Σ g_i a_i,   C=ℓ^(−1) Σ a_i a_i^T.

Thus G is centered Gaussian with covariance C, possibly singular. For any η>0,

    d_TV( Law(A+ηZ), Law(G+ηZ') ) ≤ C_0 D²/(ℓ η⁴).      (3.1)

Proof: replace scalar signs by standard normals one at a time. At one step, condition on the remaining partial sum; convolution with independent smoothing density φ_η makes each intermediate law absolutely continuous. For a fixed shift h=a_i/√ℓ, Taylor-expand the translated density φ_η(x−t h) through order3 about t=0, with integral fourth remainder. The first three scalar moments of ε and g agree (means zero, second moment1, third moment zero), so all terms of degree≤3 cancel. The L1 norm of the remainder is bounded by a universal multiple of ||h||⁴ η^(−4) E(|ε|⁴+|g|⁴). This derivative bound is dimension-free apart from ||h||: rotate h to first coordinate, then the L1 norm of its fourth directional Gaussian derivative is ||h||⁴ η^(−4) times the absolute fourth Hermite-polynomial Gaussian expectation; all other coordinates integrate to1. Translation does not affect L1 norm. Convolution by the other independent variables contracts L1. Sum the ℓ bounds, use ||h||⁴=D²/ℓ². Dividing L1 by2 gives (3.1), uniformly in deterministic a_i and dimension.

By maximal coupling one can jointly sample (A,ηZ,G,ηZ') so that A+ηZ=G+ηZ' except with probability at most (3.1), while preserving the original independent-noise marginal on each side. More formally first maximally couple the two smoothed vectors, then sample the latent variables and original individual sign sequence in each block according to their regular conditional law given that smoothed vector. All spaces are standard Borel, so this disintegration is valid. The first side then has the exact law of the iid sign block and independent N(0,I_D) noise, the second the exact Gaussian block vector G and independent Gaussian noise. No assertion of independence between the two sides is needed.

## 4. Conditional covariance uniformity

Choose block scale m=floor(n^b) for an exponent b specified below. Partition [1,N] into consecutive blocks I_h of integer lengths ℓ_h between m and 2m, by taking length m blocks and merging a possible shorter final remainder into its predecessor. For large n, N≫m; number J≤N/m. For conditioned Y, block covariance

    C_h=ℓ_h^(−1) Σ_{i∈I_h} a_i a_i^T

has diagonal exactly1. Each offdiagonal entry between two different sign rows is ℓ_h^(−1) times a sum Σ Y_(i+r) Y_(i+s), r≠s, with unconditional mean zero. A single independent Y variable affects at most two summands, changing the sum by at most4. All needed Y indices lie in an interval of length ℓ_h+k, at most2ℓ_h for large n (b>γ). Between a sign row and constant auxiliary coordinate, the sum is Σ Y_(i+r), same bound or better. Bounded differences yields for every offdiagonal sum T

    P(|T|>u)≤2 exp(−u²/(C_1 ℓ_h)).

There are at most J D²≤C n³ entries overall. Take u=A√(ℓ_h log n) with sufficiently large fixed universal A to make total exceptional probability O(n^(−3)). Hence a Y-measurable event E_n of probability 1−O(n^(−3)) ensures simultaneously for all blocks

    ||C_h−I_D||_op ≤ C_2 D √(log n/m) =: θ_n.           (4.1)

Here the operator norm bound follows from maximum absolute row sum of the symmetric deviation. In our exponent range θ_n→0, so all C_h positive definite there. Also ||C_h^(1/2)−I_D||_op≤θ_n, by spectral calculus for positive eigenvalues and |sqrt(x)−1|≤|x−1|. By Borel–Cantelli, E_n eventually holds almost surely for the single infinite Y environment, with no independence across n needed.

## 5. Brownian coupling with uniform full-path error

Fix a Y environment in E_n. Conditional on Y the sign blocks X_i are independent. For each block use (3.1) maximal coupling of its normalized vector sum A_h, centered Gaussian G_h of covariance C_h, and two smoothing noises Z_h,Z'_h. Make these joint block couplings independent over h conditional on Y. Their failure probability in total is bounded by

    ε_n = C_0 Σ_h D²/(ℓ_h η⁴) ≤ C n D²/(m² η⁴).        (5.1)

We will choose η=n^(−c) and exponents with ε_n→0.

On E_n let W_h=C_h^(−1/2)G_h. Conditionally on this Y, the W_h are independent standard D-dimensional Gaussians. Build D-dimensional Brownian motion B(t), t∈[0,N], with prescribed independent Gaussian block increments √ℓ_h W_h, filling each block with a standard independent Brownian bridge in each coordinate added to the linear interpolation. The prescribed covariance and increment law imply that this is exactly standard independent-coordinate Brownian motion (conditional on Y). Construction on bad E_n may instead take independent Brownian motion; only good E_n estimates matter. The Brownian vector therefore has the same law for every environment, and is independent of Y in the joint construction.

Let t_j=Σ_{h≤j}ℓ_h be block endpoints. On the event all maximal couplings succeed, the Rademacher walk S (with auxiliary coordinate) and this Brownian motion have at endpoints the identity

    S(t_j)−B(t_j)
       = η Σ_{h≤j} √ℓ_h (Z'_h−Z_h)
          + Σ_{h≤j} √ℓ_h (C_h^(1/2)−I_D) W_h.            (5.2)

All three sums on the right can be bounded by their marginal distributions, without conditioning on coupling success. Given Y, each of the Z_h and Z'_h families separately is iid standard normal over blocks; they need not be jointly independent of each other or W_h. For any endpoint and coordinate its weighted cumulative sum has variance≤N. Conditional Gaussian tail and union bound over j and coordinates then bound the maximum absolute value by O_P(√(n log n)), uniformly in all good environments. The W_h-family term is similarly centered Gaussian with coordinate variance≤N θ_n² and maximum O_P(√(n log n) θ_n). More explicitly a sufficiently large absolute multiplier in these bounds gives failure probability O(n^(−2)) under the conditional law, by J D≤Cn² and Gaussian tails.

Within a block, each coordinate of S(t)−S(t_(h−1)) is a partial sum of independent bounded symmetric signs after conditioning on Y, including the auxiliary row. Exponential maximal inequality gives for a block length≤2m probability of max exceeding A√(m log n) bounded by C n^(−p) with p as large as desired by enlarging A. Brownian increment supremum has the same Gaussian maximum estimate by reflection principle. Taking a union over blocks and D coordinates again gives conditional failure O(n^(−2)). The bound for discrete S is at integer times; continuous Brownian sup is over the whole block. Nothing requires the coupled Brownian bridges to be independent of the sign path, only their marginal Brownian law.

It follows uniformly on E_n that, outside conditional probability ε_n+O(n^(−2)),

    max_{0≤r<D} max_{t∈{0,...,N}} |S_r(t)−B_r(t)|
       ≤ C [η√(n log n) + √n D log n/√m + √(m log n)].   (5.3)

The middle term comes from θ_n√(n log n). This is the growing-dimension strong approximation in probability needed here. It is not invoked as a black-box fixed-dimensional invariance principle. Each block law, conditional covariance, exact marginal, and path error has been controlled explicitly.

## 6. Transfer to last passage and exponent calculation

For the d actual score rows define Brownian last passage over continuous nondecreasing times in [0,N],

    M_{N,d}=max_{0=t_0≤...≤t_d=N} Σ_{r=0}^{k}
                         [B_r(t_(r+1))−B_r(t_r)].

The maximum exists by compactness and continuity. First compare the discrete score to the same functional of B over integer times. Their absolute difference is at most 2d times the right side of (5.3), since each candidate path uses exactly d row differences and maxima cannot enlarge a uniform pointwise error. Next round each interior continuous partition time down to the nearest integer. Order is preserved, endpoints fixed, and each coordinate Brownian modulus over intervals of length≤1 is O_P(√log n) uniformly in d and t∈[0,N]. For example cover by consecutive windows of length2 and use reflection-principle Gaussian tail plus union bound. Thus grid vs continuous functional differs by at most O_P(d√log n), with the same type of conditional high-probability estimate. This is absorbed by √(m log n) term in (5.3).

Consequently the normalized error tends to zero conditionally on every eventually good environment if

    d^(7/6) η√log n→0,
    d^(7/6) D log n/√m→0,
    d^(7/6) √(m log n/n)→0,
    n D²/(m² η⁴)→0.                                    (6.1)

These are precisely error divided by √n d^(−1/6) and total coupling failure. Put D=O(n^γ), η=n^(−c), m~n^b. Sufficient strict inequalities are

    c>7γ/6,
    b>13γ/3,
    b<1−7γ/3,
    2b>1+2γ+4c.                                       (6.2)

Choose c slightly above 7γ/6; choose b slightly below 1−7γ/3. Then the last inequality can be met because with the limiting choices the difference of its left and right sides is

    2(1−7γ/3) − [1+2γ+4(7γ/6)] = 1−34γ/3>0.

The second inequality also holds for sufficiently close choices because 1−7γ/3>13γ/3 iff γ<3/20, and our stated γ<3/34 is smaller. The same inequalities imply b>γ, b>2γ, and 0<b<1 as used earlier. Thus there is a fixed strict-margin choice for every γ<3/34. Floors of m and endpoint remainder merging do not affect estimates.

By Baryshnikov's Brownian last-passage identity, M_{N,d}/√N has law λ_max(GUE_d), with density convention proportional to exp(−tr H²/2), eigenvalue edge 2√d. This is the exact GUE normalization for independent standard variance-time Brownian motions. The classical Tracy–Widom theorem gives

    d^(1/6)[M_{N,d}/√N−2√d] ⇒ TW_2

for d→∞, and this law is true conditionally on every Y since B's conditional law is the same. Combining with (6.1), on every Y with E_n eventually holding, yields conditional (hence unconditional) convergence (2.1). This is quenched given Y, not simultaneous conditioning on both full strings.

For pure power k=floor(n^α), the alternative center 2√(nk) differs from 2√(N(k+1)) by at most C(√(n/k)+ k^(3/2)/√n). Divide by √n k^(−1/6) to obtain O(k^(−1/3)+k^(5/3)/n)=o(1) in our range. The same estimate holds for any k→∞ up to n^γ. Replacing scale √N d^(−1/6) by √n k^(−1/6) has ratio tending to one. At k=floor(n^α), replacing √k by n^(α/2) incurs another O(k^(−1/3)) standardized discrepancy. Thus the correct deterministic power is 1/2+α/2, in agreement with the preprint proof Eq4.15, not the literal Eq4.12 exponent 1/2+α/12.

## 7. Fixed gap endpoint and joint normal independence

At any fixed k≥0, choose any b∈(1/2,1), c>0 sufficiently small with 2b>1+4c in the same coupling. Then the error is o_P(√n), uniformly for good Y and conditionally almost surely eventually. The row count d=k+1 remains finite: L_{n,k}/√N ⇒ λ_max(GUE_d), not Tracy–Widom. In particular k=1 (source α=0 endpoint) yields GUE_2 top eigenvalue, expressible as (Z+χ_3)/√2 for independent standard normal Z and chi variable χ_3. The expression is immediate from the 2×2 Hermitian Gaussian eigenvalue formula, and finite-dimensional, not TW. This section proves the binary model's correct fixed-k endpoint; the published Gaussian-Y paper's precise endpoint text is not claimed verified.

The appended constant coordinate S_aux(t)=Σ X_i in our coupling gives, conditionally on each eventually good Y,

    ( (Σ_{i≤N}X_i)/√N,
      [L_{n,k}−2√(Nd)]/[√N d^(−1/6)] )
        ⇒ (Z_X,TW_2)

with independent coordinates. Indeed (5.3) makes the first difference from B_aux(N)/√N vanish in probability, and the latter auxiliary Brownian coordinate is independent of all d actual score Brownian coordinate paths, exactly conditionally on Y. The claimed limiting vector law for each n's Brownian counterpart is a product of standard Gaussian and a converging GUE spectral statistic. Slutsky gives conditional joint product convergence.

Consequently also

    ( Σ_{i≤N}X_i/√N, Σ_{j≤n}Y_j/√n,
        [L_{n,k}−2√(Nd)]/[√N d^(−1/6)] )
        ⇒ (Z_X,Z_Y,TW_2),

all independent. To justify joint independence rigorously, condition on Y and evaluate the characteristic functions of the X sum and normalized score; these converge almost surely to fixed product characteristic function and are bounded by1, hence in L1. Multiplying by the bounded characteristic exponential of ΣY/√n only introduces an error controlled by that L1 difference; the independent-letter CLT supplies the remaining Gaussian factor. More generally the conditional product law holds stably against bounded Y-measurable tests; no coupling across all n or almost-sure score convergence is claimed.

## 8. Arbitrary fixed symmetric binary score and fixed gap penalties

For completeness let the match-score be any fixed symmetric function on {±1}², necessarily of form a+b(x+y)+cxy with real coefficients. Let fixed bounded gap score on Y be g(y)=g_0+g_1 y. (The number of gaps stays k and only Y letters are deleted.) For every valid alignment its exact total equals

    aN+g_0 k+b(Σ_{i≤N}X_i+Σ_{j≤n}Y_j)
       + c Σ_{i≤N} X_i Y_(j_i)
       + (g_1−b) Σ_{j unmatched}Y_j.                     (8.1)

The final term is bounded in absolute value by |g_1−b|k uniformly over alignments, hence its effect on the optimized value is bounded by the same quantity. This is valid even when composition marks change which alignment is actually optimal. In our growth range k/(√N d^(−1/6))=O(n^(7γ/6−1/2))→0. Thus if c≠0 the properly centered and normalized residual beyond the first four terms,

    [L_{n,k}^{score}−aN−g_0k−b(ΣX+ΣY)−2|c|√(Nd)]
                         /[|c|√N d^(−1/6)]

has conditional and unconditional TW_2 limit and jointly independent Gaussian composition coordinates as above. For c<0, replace the X sequence in the product-score optimization by −X; this preserves iid Rademacher law and switches sign of its Gaussian composition variable, preserving independence. If c=0, the remaining optimized term is only O(k), so no TW contribution claimed. This provides a rigorous two-scale decomposition for genuinely binary strings, rather than assuming an exactly alignment-invariant linear score component for arbitrary gap penalties.

## 9. Scope and limitations

The core theorem addresses actual equiprobable independent binary strings and one-sided exact k-gap restriction, including every diverging k≤C n^γ for fixed γ<3/34. The interval is a sufficient constructive coupling range, not a claimed phase threshold. No two-sided/growing-linear gap theorem, no biased-letter TW universality, no convergence of all moments, and no sequence alignment application accuracy claim. The Brownian last-passage and GUE theory are established prior ingredients, and the source's Gaussian-letter theorem remains separately credited. Independent proof and priority audits required before release.
