# Universal one-sided small-gap Tracy–Widom law for all bounded iid-alphabet score kernels after removing composition noise

Independent internal mathematical and source audits passed; external priority provisional. Companion to the corresponding frozen proof (20814B, SHA31125e6e4222f603eddd3db0831c83210fc2b15ed8887a03b895905f2fbf6728). Same research program, not an additional claimed named-source solution.

## 1. Statement and source distinction

Duan–Matzinger–Popescu, arXiv1703.05788v1, §3 one-sided fixed-gap representation, §4 Theorem4.1 and immediately following Remark, direct https://arxiv.org/pdf/1703.05788, treat binary equiprobable X and Gaussian Y with small polynomial gaps and conjecture the binary–binary variant, addressed by the parent proof. Published J Stat Phys 168 (2017) 1056–1084 DOI10.1007/s10955-017-1835-6, primary publisher abstract https://link.springer.com/article/10.1007/s10955-017-1835-6; full journal text not directly accessible. Our broader theorem covers any alphabet laws for which score kernels are bounded, including arbitrary finite alphabets with biased distinct X and Y frequencies, asymmetric scores, and finite multivariate composition marks. This is a rigorous extension beyond the binary source, not a statement about the source's separate linear-gap open problem.

Let X_i iid law μ on a standard Borel alphabet, Y_j iid law ν on another standard Borel alphabet, independent sequences. Let s(x,y) be any bounded measurable real match-score and g(y) any bounded measurable gap-score. Define product-measure Hoeffding decomposition (standard prior)

    m0=E s(X,Y),
    a(x)=E_Y s(x,Y)−m0,       b(y)=E_X s(X,y)−m0,
    h(x,y)=s(x,y)−m0−a(x)−b(y).

Then both one-coordinate conditional means of h vanish, and σ²=E h(X,Y)²≥0. All these functions are bounded and measurable; conditional equalities hold on full-measure sets, sufficient for iid samples. Let N=n−k, d=k+1. Match all X_1,...,X_N in order to N chosen Y letters among n and score g on the remaining k Y letters. Let L_s be the maximum total score.

If σ>0, then for any k→∞ with k≤C n^γ for fixed γ<1/17,

    [ L_s − m0 N − Σ_{i≤N} a(X_i) − Σ_{j≤n} b(Y_j)
          − ̄g k − 2σ√(Nd) ] / [σ√N d^(−1/6)] ⇒ TW_2,    (1.1)

where ̄g=E g(Y) can be replaced by any fixed constant with o(1) standardized effect. This holds almost surely in the conditional law given the entire infinite Y sequence, and jointly with any finite fixed family of bounded centered X-only and Y-only composition statistics on their respective √N and √n scales: the composition vectors converge to their ordinary independent Gaussian limits (within each vector with its actual covariance), independently of TW_2.

If the conditional residual score vector has all mixed third moments zero (e.g. an involution T preserving μ with h(Tx,y)=−h(x,y) for ν-a.e. y, μ-a.e. x), then for the residual and any composition functions with this same joint conditional third-moment property one may replace γ<1/17 by γ<3/34. We only assert this faster range for joint score+X mark vectors satisfying the moment match explicitly; otherwise the slower general range applies. The residual alone can enjoy the faster range without any condition on optional marks. For σ=0 the score is entirely additive up to O(k) and no nondegenerate TW term is claimed.

The standard Baryshnikov Brownian last-passage/GUE identity and Tracy–Widom edge theorem are credited in the parent. Ordinary Hoeffding decomposition and Gaussian comparison are prior general methods. Conventional exact title/author/finite-alphabet one-sided gap TW searches found original binary/normal source and unrelated common increasing subsequence/independent Bernoulli matching models, no exact bounded-score result. Priority remains provisional; source journal text and comprehensive specialist registry access limitations inherited from parent. Live math repo arXiv1703.05788 was zero before parent freeze; this is the same program, with no claim of first broader random-word universality outside stated model.

## 2. Exact residual alignment and reduction

For a choice of matched Y indices j_i, the full score is exactly

    m0 N + Σ_{i≤N} a(X_i) + Σ_{j≤n} b(Y_j) + ̄g k
       + Σ_{i≤N} h(X_i,Y_(j_i))
       + Σ_{j unmatched} [g(Y_j)−̄g−b(Y_j)].

The last sum has absolute value at most C k uniformly in the alignment. Therefore the optimized full score differs from its additive composition part plus the optimum L_h of the residual kernel h by at most Ck. Because k/(√N d^(−1/6))→0 throughout either allowed range, this does not alter the standardized limit. No claim that composition terms are exactly alignment invariant when unmatched penalties vary.

By the parent's exact nondecreasing offsets r_i=j_i−i, L_h is exactly discrete last passage on d rows with coordinate increments h(X_i,Y_(i+r)), r=0,...,k, i=1,...,N. Divide these increments by σ; the ensuing score has unit variance normalization. Conditional on the entire Y sequence, increments across i are independent centered vectors, because X_i independent and E_X h(X,y)=0. Within one i the coordinates need not be independent; no assertion of that is used.

To include fixed X-only bounded mark functions, subtract their means, discard linearly dependent or zero-variance directions, and whiten the finite-rank covariance by fixed linear transformation. The resulting mark vector f(X) has mean zero and covariance identity, is bounded, and can be appended to the score rows. At the end undo whitening, restoring the actual possibly singular covariance. Let D=d+q denote total dimensions with q fixed marks.

## 3. Conditional covariance and general smoothed replacement

For a block I of length ℓ, write V_i for the conditional increment vector of the normalized residual rows plus whitened marks. Given Y, E_X V_i=0, ||V_i||≤C√D, and block covariance C_I=ℓ^(−1) Σ E_X V_i V_i^T.

The unconditional average covariance is exactly identity. For a score diagonal entry this is normalization E h²/σ²=1. For distinct score rows r,s, the expected covariance is

    E_X [ E_Y h(X,Y)/σ · E_Y' h(X,Y')/σ ] = 0

by double centering, using independent Y_(i+r),Y_(i+s). Conditional means are zero as noted. Between a mark f_l(X) and a score row, the same E_Y h(X,Y)=0 gives expected covariance zero. Mark-mark entries are deterministic identity. All entries are bounded by a fixed constant depending only on score and marks. A change to a single independent Y variable affects at most two summands in any entry sum (at most one in diagonal or score-mark). Thus the bounded-differences proof from the parent applies verbatim with fixed constants. For balanced consecutive blocks of size m≤ℓ≤2m, if m≫k, there is a Y event of probability 1−O(n^(−3)) on which simultaneously for every block

    ||C_I−I_D||_op ≤ C D√(log n/m)=θ_n.                 (3.1)

In particular this eventually holds almost surely in a single infinite Y environment, and θ_n→0 in all exponent choices below.

For conditional independent V_i within a block, compare normalized sum A=ℓ^(−1/2)ΣV_i to Gaussian G=ℓ^(−1/2)ΣG_i, where each G_i independent centered Gaussian with covariance E_X V_iV_i^T, possible singular. Smooth both by independent ηN(0,I_D). Third-order (second-degree Taylor) Lindeberg replacement, exactly as in parent with derivative order3 rather than4, gives

    d_TV(A+ηZ,G+ηZ') ≤ C D^(3/2)/(√ℓ η³).              (3.2)

Here conditional means and all pairwise second moments match, so the first- and second-degree multidimensional Taylor terms cancel; the remainder is bounded by the L1 third directional derivative of the isotropic smoothing Gaussian times the third absolute Euclidean moment of the normalized vector. For deterministic displacement v, this directional derivative has L1 norm C||v||³η^(−3) by rotation to one coordinate. Averaging over V_i independent of preceding partial sum is legitimate, and the Gaussian G_i third norm moment is ≤C(tr Cov G_i)^(3/2)≤C D^(3/2), by the standard Gaussian moment bound (e.g. use fourth moment E||G_i||⁴=(tr Cov)^2+2tr(Cov²)≤3(tr Cov)^2, then Hölder). The V_i bound gives same order. Summing ℓ terms yields (3.2). No fixed-dimensional constant occurs in the derivative estimate.

If every conditional mixed third moment E_X(V_i)_a(V_i)_b(V_i)_c vanishes, then match up through degree3 because each centered Gaussian G_i also has all such moments zero. Fourth derivative version of parent gives instead C D²/(ℓ η⁴), using E||G_i||⁴≤3C²D² and bounded V_i. A μ-preserving sign-flipping involution simultaneously negating every appended coordinate and h(X,y) for a.e. y ensures the moment condition. For a fixed n sample, finitely many y coordinates belong almost surely to the required full-measure set. No conditional symmetry is needed for the general third-order bound.

## 4. Brownian path coupling and error balance

Use maximal coupling for each smoothed block sum followed by disintegration, exactly as in parent §3 and §5, preserving original conditional X_i law and independent smoothing noises within each marginal. Take the joint couplings independent over blocks given Y. On good covariance (3.1) define standard Gaussian W_I=C_I^(−1/2)G_I; conditional on Y these are iid standard D-dimensional normals. Use increments √ℓ W_I and independent Brownian bridges to produce exact D-independent-coordinate Brownian motion B conditional on Y. Its conditional law does not depend on Y. The same block-endpoint error identity holds on total coupling success: it is the weighted cumulative smoothing-noise difference plus Σ√ℓ(C_I^(1/2)−I)W_I.

The two noise families separately have exact independent Gaussian marginal over blocks. The covariance correction family is independent centered Gaussian across blocks with cumulative coordinate variance≤nθ_n². Gaussian union bounds give maximal endpoint error O(η√(n log n)+√nD log n/√m), with conditional failure O(n^(−2)). Within a block, each score or mark coordinate is a sum of conditionally independent centered uniformly bounded increments. Hoeffding maximal inequality, not Rademacher symmetry, is enough to bound its maximal absolute deviation by C√(m log n) with conditional failure O(n^(−2)) after union across all coordinates and blocks. Brownian within-block and integer-rounding estimates remain unchanged. Thus the whole error bound of parent (5.3) remains uniform on good environments:

    max_{coordinate and integer t}| S(t)−B(t)|
       ≤ C[η√(n log n)+√n D log n/√m+√(m log n)].      (4.1)

Probability of failure due to block maximal couplings is now at most

    C n D^(3/2)/(m^(3/2) η³)                           (4.2)

by number of blocks O(n/m). In the vanishing mixed-third-moment case it is instead C n D²/(m²η⁴). These bounds hold uniformly conditional on every good Y environment. Other conditional failure probabilities O(n^(−2)) are unchanged.

The exact last-passage representation and continuous Brownian rounding give error at most 2d times (4.1), plus negligible d√log n. Set m=n^b with balanced blocks and η=n^(−c), D=O(n^γ) since q fixed. Require c>7γ/6, b>13γ/3, b<1−7γ/3 and for (4.2)

    (3/2)b > 1+(3/2)γ+3c.

Choosing c just above 7γ/6 and b just below 1−7γ/3 leaves slack iff

    (3/2)(1−7γ/3)−[1+(3/2)γ+3(7γ/6)] = 1/2−(17/2)γ >0,

hence every fixed γ<1/17 is valid. The covariance condition and b≫γ hold automatically. The fourth-order case recovers exactly the parent's γ<3/34. Dividing optimized score error by σ√N d^(−1/6) makes it vanish in conditional probability uniformly on good environments. Their occurrence eventually almost surely follows from summable exceptional probability, yielding quenched convergence as stated.

## 5. Composition vectors and endpoint

Brownian last passage through the d actual score rows has GUE_d largest-eigenvalue law scaled by √N, and is independent of all auxiliary Brownian mark coordinates. Their endpoint vector B_marks(N)/√N is exactly iid standard normal in every Y environment. From (4.1) the actual whitened X mark vector is o_P(1) perturbation of those endpoints on its CLT scale (indeed the stricter TW error scale bound already holds). Thus conditional joint law converges to product of TW_2 and the X composition Gaussian vector; undo whitening. For any fixed family of bounded centered Y-only composition statistics, apply their ordinary multivariate iid CLT and the same bounded conditional characteristic-function argument as parent §7: conditional joint characteristic functions converge almost surely to fixed product limit and hence in L1, so multiplication by the Y characteristic exponential preserves limit and yields independence from all Y Gaussian composition coordinates. For the faster symmetry range no extra moment condition is needed on Y-only marks, since they are external conditioned variables.

For fixed k, d finite, same construction with 2/3< b<1 and sufficiently small c satisfying (3/2)b>1+3c (or b>1/2 in the fourth-order case) gives √N-scale Brownian last passage convergence conditionally a.s., hence finite GUE_d rather than TW. If σ=0, h(X_i,Y_j)=0 almost surely simultaneously for all countably many indices, so (2) gives the deterministic additive approximation O(k). Its remaining Gaussian composition law on √n scale follows in the subpolynomial gap regimes, without a nonnormal residual claim.

This is a bounded-kernel universality theorem for one-sided small-gap alignment. General alphabet laws need not be finite, but standard-Borel measurable kernels and boundedness are required for disintegration and bounded differences. No claim on unbounded scores, linear gaps, two-sided gaps, quantitative optimality of exponent range, or moment convergence.