# Functional Gaussian rectangle-count limit and all-pattern fluctuation theorem for finite-critical q-Demazure permutons

Release note: this copy updates audit/provenance status of the exact original SHA-256 7a9585c670046f264e65a35fc7d375cb21f6b8bbd63c3084c3f4d1969a6f5f6c. The mathematical argument is unchanged. Independent review receipts accompany the manuscript.

Reviewed mathematical extension, 25 December 2026. Two independent internal mathematical audits passed. This note is a further consequence of the exact kinetic permuton [3], the finite reflecting-height transform [4], and the joint finite-dimensional Gaussian height fluctuation manuscript [5]. It proves process tightness in a uniform topology, then a joint Gaussian limit for every finite family of permutation pattern densities (in particular inversions). It does not assume tightness from finite-dimensional convergence alone. The stochastic six-vertex telegraph framework and quadrant limit are due to Borodin–Gorin [2]; fixed p,q permuton limit due to Tikhonov [1]. Our scope remains the simultaneous finite critical parameters, not those prior results. The finite-dimensional theorem [5] and this extension each passed two independent internal mathematical audits.

## 1. Precise statement and dependencies

Use the exact colored staircase representation of [1, §2], with independent pair seeds and reflecting diagonal. For n let

    a_n=1−p_n, d_n=p_n(1−q_n), b_n=a_n+d_n,
    A_n=n a_n→a≥0, E_n=n d_n→η≥0, b=a+η<∞.                              (1)

Here A_n,E_n are deterministic scaled parameters, not random events. The q-Demazure permutation σ_n is represented in coordinates with reflected color first and output column second by

    ν_n=(1/n)Σ_(j=1)^n δ_((n+1−σ_n(j))/n, j/n).

This uses an immaterial translation by 1/n compared with exactly reflecting the second coordinate of the original permuton; pattern orders are unchanged. Both marginal measures are exactly uniform on {1/n,2/n,…,1}. Its lower-left rectangle cdf

    G_n(x,y)=ν_n([0,x]×[0,y])

is exactly the high-color output prefix mass of [3] and [5]. Let ν_(a,η) be the reflection/swap of the parent deterministic permuton in these coordinates; its cdf is

    G_(a,η)(x,y)=x−U_x(1,y),

with U_x defined by [3]. Define the moving deterministic permuton ν_n^*=ν_(A_n,E_n), cdf G_n^*=G_(A_n,E_n). Both its marginals are continuous uniform. It follows from [3] that ν_n and ν_n^* converge weakly to ν=ν_(a,η), the first almost surely under arbitrary across-n couplings. The finite-dimensional CLT [5] gives the covariance matrix for centered high-color rectangle fluctuations with exact reflected kernel and local multithreshold covariance there, and moving deterministic centering is valid with uniform error O(1/n) in the means. We use that theorem as a dependency rather than reassert its martingale CLT here.

**Theorem A (functional CLT).** The processes

    X_n(x,y) = √n [G_n(x,y)−G_n^*(x,y)],   (x,y)∈[0,1]²                  (2)

converge in the uniform metric in distribution to a centered continuous Gaussian field X on the square. More precisely, their continuous bilinear interpolants on the n-grid converge in C([0,1]²) with sup norm, and their sup distance from X_n tends to zero deterministically. The covariance is exactly [5, Eq.6] at observation points (s_i,y_i)=(1,y_i) for each selected threshold x_i. The field has a version Hölder continuous with every exponent less than 1/2 in the two-dimensional parameter domain. All mixed finite-dimensional moments converge, and sup-norm absolute moments of every fixed order are bounded uniformly in n. If a=0, the limiting Gaussian field is the zero field.

**Theorem B (all fixed pattern CLTs).** For any finite list of fixed permutation patterns τ, let t_τ(ν_n) be their sampling densities, with independent sampling of k=|τ| points and tie configurations counted as zero. The corresponding pattern frequencies of the finite permutation sampled without replacement differ by O_k(1/n). Then

    √n [t_τ(ν_n)−t_τ(ν_n^*)] → L_τ(X)                                   (3)

jointly, with every mixed integer moment, where L_τ is the explicitly described continuous linear functional of the Gaussian field in Section 5. Thus the vector limit is centered Gaussian, with covariance E[L_τ(X)L_π(X)] obtainable by integrating the rectangle-field covariance of [5]. One may instead center by E t_τ(ν_n), or the actual finite-permutation expected pattern frequency without replacement, with the same limit, because the deterministic moving-center error in these expectations is o(n^−1/2). This includes the normalized inversion count, and indeed all original-coordinate patterns because reflection and swapping the two coordinates merely relabel the patterns. No assertion that every nontrivial pattern has nonzero variance; linear constraints or symmetries may cause degeneracy.

## 2. Martingale representation and moment bound

At high-color threshold x=i/n, let integer-index normalized height H_n^x(s,y) and transformed height Z_n^x(s,y)=Φ_n(H_n^x(s,y)) be as in [5], where for λ_n=n log(1/q_n),

    Φ_n(u)=(e^(λ_n u)−1)/λ_n if λ_n>0, and Φ_n(u)=u if λ_n=0.

Eventually p_n,q_n>0 and λ_n remains bounded, tending to η. Φ_n and its first two derivatives are uniformly bounded on [0,1], and Φ_n'≥1. At each vertex let the predictable swap/comparator jump amplitudes in transformed height relative to an identity seed be A_x^n(i,j), B_x^n(i,j), as in [5, Eq.11]. Do not confuse the first of these random local amplitudes with the deterministic scaled a parameter A_n in (1). If S=1{seed≤a_n} and D=1{a_n<seed≤b_n}, the exact innovation is

    ξ_x(i,j)=A_x^n(i,j)(S−a_n)+B_x^n(i,j)(D−d_n).                         (4)

All amplitudes have modulus ≤C/n, since integer height changes by at most one and Φ_n is uniformly Lipschitz. S,D are disjoint indicators with probabilities a_n,d_n, independently fresh conditionally on earlier layers, and the same indicators apply across all thresholds. The normalized exact centered representation [5, Eq.8] at a top-row point y=j/n is

    Y_n(x,y):=√n (Z_n^x(n,j)−E Z_n^x(n,j))
             =√n Σ_(1≤v<u≤n) K_n(n,j;u,v) ξ_x(u,v),                       (5)

where the sum is in increasing layer order, and the coefficients K_n are those of [5]. They are deterministic and uniformly bounded for all observation/source coordinates and all large n. For clarity, with κ_n=(1−p_n)(1−p_n q_n)/(p_n² q_n),

    R_n(s,y;u,v)=1{u≤s,v≤y} Σ_(k≥0) κ_n^k binom(s−u,k)binom(y−v,k),
    K_n(s,y;u,v)=p_n^(s−u)(p_n q_n)^(y−v)
                            [R_n(s,y;u,v)−R_n(s,y;v,u)].

The support convention sets R_n to zero if either upper argument of its binomial factors would be negative. Uniform boundedness follows from n² κ_n=O(1) and the summable majorant C^k/(k!)². Exponential factors bounded uniformly also for negative coordinate differences. Formula (5) is valid with q_n=1 by exact ordinary-height limit. 

We will repeatedly use the following elementary consequence of the martingale bounded-jump inequality. Suppose a scalar martingale sum has increments bounded in modulus by B, with predictable sum of conditional variances ≤Q deterministically. Its tail is bounded by 2 exp(−u²/(2(Q+Bu/3))). Integrating this tail, using u²/(Q+Bu)≥(1/2)min(u²/Q,u/B) when the denominators are positive, gives for any fixed r≥1

    E|sum|^r ≤ C_r (Q^(r/2)+B^r),                                         (6)

with the evident zero-variance case. For increments of Y_n at distinct grid coordinates, we will have Q≤C δ and B≤C/√n, where δ≥1/n is the grid separation in one coordinate. Equation (6) will give a uniform rth moment bound C_r δ^(r/2). The important part is a pathwise *increment* bracket bound; bounding only each individual variance by a constant would not prove tightness.

## 3. Deterministic predictable bracket bounds for both coordinate increments

### Threshold increments

Fix output grid point y and two threshold grid points x≤x', δ=x'−x. It suffices first to consider δ>0, so δ≥1/n. Compare (5) using the same independent seeds and same deterministic kernel. At a vertex, if neither incoming wire color lies in the interval of additional high colors (initial wire labels nx<i≤nx'), then the two threshold incoming pairs coincide. The corresponding identity, swap and comparator integer-height values for both thresholds differ by at most nδ, since each height is the count of high colors outside the vertical prefix among the processed rows. In particular the difference of normalized heights at the identity case is ≤δ, and the integer jump caused by a swap/comparator is the same for the two thresholds. The bounded second derivative of Φ_n now implies

    |A_x^n(i,j)−A_(x')^n(i,j)| + |B_x^n(i,j)−B_(x')^n(i,j)|
            ≤ C δ/n

at any such vertex: write each jump as an integral of Φ_n' over the same signed interval of length ≤1/n, shifted by at most δ. At the other vertices, where at least one incoming color is intermediate, use the always valid bound C/n. These predicates are determined by incoming colors before the fresh vertex seed.

The total number of vertices of the second kind in the entire triangle is at most 2n·(nδ), deterministically for every realization. Indeed the full wire vector always carries each original color exactly once: binary or original colored pair updates simply exchange or preserve colors, including inactive wire labels. Exactly nδ of its wire indices carry intermediate colors at any time. In a fixed layer each wire participates in at most one vertex, so at most nδ vertices have at least one intermediate incoming color. There are at most 2n layers. This counting argument does not require stochastic independence or mean-field replacement of local bit distributions.

The conditional variance of a linear combination of centered disjoint indicators S,D from (4), with coefficients c,d, is at most C b_n(c²+d²). For instance use Var(...)≤E[(cS+dD)²]=a_n c²+d_n d². Therefore for the √n-scaled martingale increments representing Y_n(x',y)−Y_n(x,y), the predictable quadratic variation is bounded by

    C n b_n Σ_(j<i) n^−2 [δ²+1{intermediate incoming color}]
        ≤ C' (δ²+δ) ≤ C'' δ,                                          (7)

because n b_n is bounded and the deterministic count just proved. The maximal increments have modulus O(1/√n), owing to (4) and bounded K_n. This gives by (6)

    E|Y_n(x',y)−Y_n(x,y)|^r ≤ C_r δ^(r/2),  at all distinct grid thresholds. (8)

### Output-prefix increments

Now hold threshold x fixed and vary the observation length y between grid points j_1/n,j_2/n with δ=|j_2−j_1|/n>0. In (5) the same innovations are used, but coefficients K_n(n,j;u,v) differ. We claim

    Σ_(v<u) |K_n(n,j_2;u,v)−K_n(n,j_1;u,v)|² ≤ C n² δ.                 (9)

To see this, exclude all vertices with u or v strictly between the two grid observation indices, including the upper endpoint and excluding the lower endpoint. There are O(n² δ) such vertices. Even on those, both K_n are bounded, contributing at most C n² δ. On the remaining vertices the support indicators in both R_n terms stay fixed throughout this change in output coordinate. A unit increment of j away from a support change alters the series R_n by O(1/n): use

    binom(m+1,k)−binom(m,k)=binom(m,k−1),

then bound the first factor by n^k/k!, the difference by n^(k−1)/(k−1)! for k≥1, and κ_n^k≤C^k n^−2k. The resulting convergent series is (1/n)Σ_(k≥1) C^k/[k!(k−1)!]. The k=0 term does not change away from support thresholds. The reflected term admits the same bound. The multiplicative exponential p_n^(n−u)(p_n q_n)^(j−v) also changes by at most O(1/n) for a unit step, since log(p_n q_n)=O(1/n) and its full range is bounded. Thus the K_n difference on all remaining vertices is O(δ), by telescoping the |j_2−j_1| steps. Their contribution is O(n² δ²) and establishes (9). This proof includes boundary prefix j=0 or j=n; no unsigned kernel assumption needed.

Each unscaled innovation ξ has conditional variance ≤C b_n/n²=O(n^−3), uniformly in its past. For √n times the weighted sum with K_n coefficient difference, (9) therefore bounds the total predictable variance by

    C n n^−3 · n² δ = C δ.

Its maximal increment is again O(1/√n). Equation (6) yields

    E|Y_n(x,y')−Y_n(x,y)|^r ≤ C_r |y'−y|^(r/2)                           (10)

at distinct output grid points. Combining (8) and (10) by the triangle and moment inequalities gives the analogous two-coordinate grid increment bound with δ replaced by |x'−x|+|y'−y|. These bracket bounds are deterministic; in particular no covariance replacement from the finite-dimensional CLT is needed for the tightness step.

## 4. Tightness and uniform delta transformation

Interpolate the values of Y_n on the n-grid bilinearly to a continuous function `Yhat_n` on [0,1]². The same moment increment estimate extends to arbitrary real coordinates,

    E|Yhat_n(z')−Yhat_n(z)|^r ≤ C_r ||z'−z||_1^(r/2).                      (11)

Here z,z' are coordinate pairs, not vertex labels. To verify (11) explicitly, first vary only x at a grid y. For |x'−x|≥1/n, compare the convex combinations of neighboring grid values using the triangle inequality in L^r; their endpoints differ by at most |x'−x|+2/n≤3|x'−x|, and (8) bounds the differences (equal endpoints give zero). When the distance is less than 1/n, at most one grid line is crossed. Split into at most two linear interpolation pieces of lengths l_1,l_2 summing to δ; each interpolant difference is n l_i times a neighboring increment with L^r norm ≤C n^−1/2. Thus the sum of L^r norms is ≤C δ√n≤C√δ. At non-grid y the x difference is a convex combination of the corresponding increments at the two surrounding grid y values, so the same bound holds; interchange x,y and use (10). Finally vary the two coordinates in sequence. This proves (11).

At (0,0) the centered transform is identically zero. Taking r>4 in (11), the standard two-dimensional Kolmogorov tightness criterion gives tightness of Yhat_n in C([0,1]²) with sup norm. In detail, on a dyadic grid of mesh 2^−m there are O(4^m) nearest-neighbor edges. The L^r norm of their maximum increment is bounded by C 2^(−m/2+2m/r) using (11) and the rth-power sum. Connecting any grid point to a neighboring coarser-grid point at each scale requires at most a fixed number of such edges. Summing over m beyond any fixed m_0 gives a geometric tail tending to zero for r>4, uniformly in n; by continuity each interpolant is approximated by its dyadic-grid values. This is the usual chaining proof of tightness, and also yields uniform L^r sup bounds for every r>4. Taking larger r gives uniform sup moments of every fixed order. The same argument (or Kolmogorov continuity applied to the limit) yields a limit version with Hölder exponent less than 1/2−2/r; all exponents less than 1/2 follow using arbitrarily large r. This moment estimate proves a stronger modulus assertion for the limiting version than just finite-dimensional convergence.

The step version of Y_n differs in sup norm from its interpolant by O(1/√n) deterministically. In fact changing one threshold or prefix grid index changes the normalized height by at most 1/n, since every color/output rank occurs once. The transform Φ_n is uniformly Lipschitz, so the centered normalized values changes between neighbors are at most C/√n; a bilinear interpolant is a convex combination of its four neighboring grid values. Step-boundary conventions are immaterial. 

We now transfer to the actual centered height process uniformly, not merely pointwise. From [5, §3] (or [3, concentration), uniformly across the entire output grid and all thresholds,

    sup |H_n−E H_n| →0 in probability;      sup Var(H_n)≤C/n.

The first follows by the uniform exponential bounded-difference bound and a union over (n+1)² threshold-prefix pairs. From the uniform deterministic scheme approximation in [5, final §6], at the output row sup|E G_n−G_n^*|≤C/n. All constants uniform on bounded scaled parameter pairs (1); an initial fractional threshold grid remainder is at most 1/n. Therefore sup |E H_n−U_x(1,y)|→0, using weak and uniform rectangle continuity of the family [3], and H_n=A^x_n/n−G_n with floor/n differing from x by ≤1/n. This also shows uniform concentration about U_x on the top row. 

Uniform Taylor error gives sup|E Z_n−Φ_n(E H_n)|≤C/n. Since Φ_n' is bounded away from zero and converges uniformly to u↦e^(ηu), the mean value theorem, uniform convergence of H_n and E H_n to U_x(1,y), and tightness of Yhat_n imply

    sup_{x,y in grid}
       |√n(H_n−E H_n) − e^(−η U_x(1,y)) Y_n(x,y)| →0 in probability.       (12)

For rigor the mean-value factor differs uniformly in probability from e^(ηU_x(1,y)), and the scaled transform is bounded in sup norm in probability. Thus multiplication incurs vanishing sup error; subtracting the uniform Jensen error of O(n^−1/2) is harmless. The deterministic multiplier e^(−ηU_x(1,y)) is continuous on the square by [3]. Therefore (12), tightness and the finite-dimensional theorem [5] identify a unique continuous Gaussian field with the prescribed reflected covariance. The negative sign from G_n=A_n^x/n−H_n changes no covariance, and the moving deterministic centering adds only sup O(n^−1/2) since the uniform mean error is O(1/n). This proves the limiting law in Theorem A and the Hölder-continuous version (alternatively apply (11) and the Lipschitz-continuous multiplier; U_x(1,y) is Lipschitz in x,y by uniform marginals of its rectangle function). 

For all sup moments of the actual centered height and rectangle process, one need not use a random delta multiplier. The inverse of Φ_n is 1-Lipschitz, hence

    √n |H_n−E H_n| ≤ √n |Z_n−Φ_n(E H_n)| ≤ |Y_n|+C/√n,

uniformly. The sup-moment bound for Yhat_n and the deterministic interpolation discrepancy prove the desired uniform moment bounds for X_n. For bilinear interpolation of X_n itself, a single grid increment of G_n is at most 1/n, and the deterministic moving G_n^* likewise by its uniform marginals; hence the actual step-versus-interpolant discrepancy (with continuous G_n^* subtractand if not step discretized) is O(1/√n). This completes the precise uniform-topology interpretation of (2). Finite-dimensional moment convergence also follows from these uniform moment bounds and convergence in distribution.

## 5. Pattern functional and expansion

We give the explicit linear functional and justify all remainder terms without assuming that the limiting permuton has a density or disjoint support. For a pattern τ of length k, let

    f_τ(z_1,…,z_k) = 1{the k points, ordered by their first coordinates,
                     have second-coordinate order τ, with no coordinate ties}.

The function is symmetric in point labels and bounded by one. For k=1 all conclusions are trivial; consider k≥2. Given k−1 points z=(z_1,…,z_(k−1)) with distinct first and distinct second coordinates, the allowed location of the last point to make τ is a finite union of at most k axis-parallel rectangles with disjoint interiors. Explicitly for each possible first-coordinate insertion rank i=1,…,k, require the existing pattern on k−1 points to agree with τ with its entry at i deleted and remaining values standardized. If it does, the new point's first coordinate must lie between the neighboring first-coordinate order statistics with insertion rank i, and its second coordinate between neighboring second-coordinate order statistics with insertion rank τ(i). Missing extreme neighbors are the boundaries 0 and 1. These are rectangles open at interior ties, with harmless choices at 0 and 1. If the existing points themselves have a tie, define no rectangle. Distinct admissible insertion ranks have disjoint first-coordinate interiors, so the union represents f_τ exactly up to its boundary convention.

For a continuous function F on the square, let Ψ_(τ,F)(z) be the sum over these admissible rectangles R=(l,r)×(d,u) of the four-corner values

    F(r,u)−F(l,u)−F(r,d)+F(l,d).                                          (13)

If the given points tie, let Ψ=0. Whether rectangle sides are open or closed does not affect the definition of this four-corner expression. Ψ is linear in F, uniformly bounded by 4k∥F∥∞, and continuous as a function of z off coordinate ties: in a neighborhood where all orders of the given points stay the same, admissible ranks and coordinate-order indexing are unchanged, all endpoints continuous, then F continuous. This includes configurations approaching external boundaries (0,1), except internal coordinate ties.

Define the deterministic continuous linear functional on C([0,1]²)

    L_τ(F) = k ∫ Ψ_(τ,F)(z_1,…,z_(k−1)) ∏_(i=1)^(k−1) ν(dz_i).          (14)

Norm at most 4 k², so applying L_τ to the limit Gaussian field gives a centered Gaussian random variable, with any finite collection jointly Gaussian. Formula (14) with the explicit rectangle endpoints describes the covariance by applying this linear functional in each variable to the known rectangle-field covariance (finite sums of double integrals). It is valid also for limiting measures with a singular anti-diagonal component.

Write Δ_n=ν_n−ν_n^*, a finite signed measure of total mass zero. Its coordinate marginal atoms have absolute mass at most 1/n, since the first measure has discrete uniform grid marginals and the second continuous uniform marginals. More precisely the dominating measure |Δ_n|≤ν_n+ν_n^* gives this same bound on every coordinate hyperplane. The signed Δ_n mass of any rectangle therefore differs from its four-corner lower-left CDF expression by at most 4/n, regardless of endpoint inclusion/exclusion. For a union of at most k such admissible rectangles, the error is O_k(1/n), uniformly for all arguments. Overlap endpoints, if any, obey the same bound; admissible interiors disjoint. Consequently integrating the distinguished point against Δ_n gives, uniformly over all other point locations,

    √n ∫ f_τ(z_1,…,z_(k−1),z) Δ_n(dz)
         = Ψ_(τ,X_n)(z_1,…,z_(k−1)) + O_k(1/√n).                       (15)

At ties of remaining points both sides defined as zero up to no error. Here X_n=√n(G_n−G_n^*) in (2). Although X_n is a step-plus-continuous function, (13) makes sense pointwise; replacing it by the continuous interpolants Xhat_n of Theorem A costs another uniform O_k(1/√n). This is the key rectangle-mass reduction, avoiding any differentiability assumption for the underlying measure.

Expand t_τ(ν_n)=∫ f_τ d(ν_n^*+Δ_n)^{⊗ k}. The term with no Δ_n is t_τ(ν_n^*). Because f_τ symmetric, the k terms with exactly one Δ_n are identical. Using (15) on them, their sum after multiplication by √n equals

    k ∫ Ψ_(τ,Xhat_n)(z) (ν_n^*)^{⊗(k−1)}(dz)+o_P(1).                   (16)

In fact the accumulated error is deterministic O_k(1/√n). This approaches L_τ(Xhat_n) in probability. For a fixed continuous F, the integrand Ψ_(τ,F) is bounded and continuous except coordinate ties, which have ν^{⊗(k−1)} measure zero by uniform marginals. Since ν_n^*→ν weakly, the fixed integrals in (16) converge to (14). For random Xhat_n, tightness of their C-square laws gives with arbitrarily high probability a compact set of functions containing Xhat_n. A finite sup-norm net of that compact set and the Lipschitz bound ∥Ψ_F−Ψ_H∥∞≤4k∥F−H∥∞ make this convergence uniform over that set. This proves the desired replacement in (16) without requiring independence of the random field and measure.

Every remaining expansion term has at least two factors Δ_n. Select one and use (15), with all other factors equal either ν_n^* or Δ_n; multiplying by √n leaves an integral of Ψ_(τ,Xhat_n) against a product signed measure Λ_n on k−1 points that contains at least one remaining Δ_n, plus O_k(1/√n), since its total variation is bounded by 2^(k−1). We claim these integrals tend to zero in probability. For a fixed F, the signed measures Λ_n converge weakly to zero almost surely: each ν_n^*→ν and Δ_n→0 weakly, the latter by [3], and on the compact product space tensor products of continuous one-point functions span a uniformly dense subalgebra of continuous functions. Vanishing of each tensor-product integral and the uniform total variation bound therefore give weak convergence to zero. Meanwhile their total variations are dominated by (ν_n+ν_n^*)^{⊗(k−1)}, which converges weakly to (2ν)^{⊗(k−1)}. The union of coordinate-tie hyperplanes is closed with zero limiting dominating measure because ν has uniform marginals. To integrate Ψ_(τ,F), multiply it by a continuous cutoff vanishing near this tie set and equal to one outside a slightly larger neighborhood. The product is bounded continuous (Ψ is continuous off the tie set), so integration against Λ_n tends to zero. The remaining small-neighborhood integral is uniformly bounded by 4k∥F∥∞ times a dominating measure of that neighborhood, which tends arbitrarily small by the closed-set bound for weak convergence and then shrinking neighborhoods. Thus the fixed-F integral tends to zero. The same tight-compact-set finite-net argument and uniform total variation bound makes this valid for random F=Xhat_n in probability. There are only finitely many expansion terms for fixed k, so all higher-order terms vanish after the √n scaling.

Combining (15)–(16) and the negligible remainders yields the exact first-order expansion in probability

    √n [t_τ(ν_n)−t_τ(ν_n^*)] − L_τ(Xhat_n) → 0.

Theorem A and continuous mapping prove the joint Gaussian limit (3) for any finite collection. For the moment assertion, one may directly telescope the product measures (without grouping higher orders) into k terms each with exactly one Δ_n and all other factors probability measures (either ν_n or ν_n^*). Applying the rectangle estimate (15) to each gives deterministically

    √n |t_τ(ν_n)−t_τ(ν_n^*)| ≤ C_k(∥X_n∥∞+1).

The sup-moment bounds of Theorem A imply uniform integrability of every fixed mixed monomial using higher moments and Hölder, so convergence in joint moments holds. In particular the limiting means are zero and centering by the finite expectations incurs o(1) on √n scale. Finally replacing independent point sampling by sampling k distinct indices changes a pattern density by at most the repeated-index probability ≤k(k−1)/(2n), as all other grid coordinate ties are absent for distinct permutation entries. This proves the same distribution/moment limits for the conventional finite-permutation pattern frequencies and normalized inversion statistic. Reflection and swapping the coordinates give a fixed relabeling of each pattern, so the theorem also applies to the original permutation convention of [1]. 

## 6. Sources and status

[1] M. Tikhonov, *Random permutations from q-Demazure products*, arXiv:2604.06532v1, https://arxiv.org/html/2604.06532v1 . Exact reflecting triangle and fixed-parameter limit already established.

[2] A. Borodin and V. Gorin, *A stochastic telegraph equation from the six-vertex model*, Annals of Probability 47 (2019), 4137–4194, DOI 10.1214/19-AOP1356, arXiv:1803.09137v3. Exact four-point relation, discrete telegraph response and quadrant Gaussian stochastic telegraph limit are prior. The present functional and pattern limits concern the different reflecting staircase and simultaneous high-color threshold family, using the reviewed kinetic solution and separate reflected CLT predecessor.

[3] *Joint rare-elbow and rare-reduction crossover for q-Demazure pipe dreams: exact kinetic permuton and linear integral solution*, reviewed prior-corrected v3, SHA-256 85ba51f589ea24ea21043bcaffb72a5bcc2dd4106e4a130f3f262141a3ab8c82. Proves deterministic finite joint-critical regime.

[4] *Exact finite reflecting-triangle height transform for q-Demazure permutations*, candidate SHA-256 a643ed4358dc53cf19585252504cecd3a47c83fbbc95fb4ca74e6ac49fc5b5b0. Supplies exact finite linearization and reflecting discrete solution.

[5] *Joint Gaussian height fluctuations of finite-critical q-Demazure staircase permutations*, candidate SHA-256 d730cce5494026ee1067ae42cb93ffaf037302f525629e38e12f99aa64b138e6. Supplies exact centered reflected Green representation, finite-dimensional Gaussian limit with joint multithreshold covariance and deterministic top-row moving-parameter mean approximation. This is a necessary predecessor; functional tightness and pattern CLTs are not simply inferred from its finite-dimensional convergence.

The prior gate on the parent model and finite-dimensional reflected fluctuation theorem included direct WRS exact Tikhonov source and targeted reflecting telegraph, q-Demazure Gaussian height and reflecting q-moment searches (all zero), plus conventional adjacent source comparison. This extension's precise pattern-CLT claim should receive a supplemental direct priority check. No first general telegraph theorem, fixed-parameter KPZ statement, human-expert acceptance or machine verification claimed. Two fresh internal mathematical audits passed. Baringhaus–Grübel arXiv:2605.13710v1 §3 treats all-pattern CLT for iid copula sampling via U-statistics; the dependent q-Demazure result is distinct. Priority provisional.
