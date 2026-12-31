# Full nonlinear activation comparison for shared Haar frames: locally Lipschitz moments and all-L2 resolvents

## Abstract

For the shared rectangular real Haar-frame model, we extend the ordered joint Gram and cross-Gram Gaussian comparison from Gaussian-centered polynomials to general Gaussian-centered locally Lipschitz real activation functions with polynomially bounded derivative. This includes centered ReLU, centered absolute value, tanh, GELU, and their linear or polynomial-growth combinations, without a polynomial truncation of the activation or a parity restriction. We show that the exact conditional trace-norm covariance estimate, quadratic-form concentration and clipping bounds of the polynomial companion survive for this class via the infinite L2 Hermite correlation identity. Thus all fixed ordered normalized trace moments with bounded deterministic interposed weights compare to the same Gaussian surrogate. For any family of nonzero mutually Gaussian-orthogonal activations also orthogonal to the linear coordinate, we obtain the corresponding independent Gaussian Gram and free projection limits, with the classical independent-subspace empirical angle law even when exact finite-n ranks are not known. We further remove all regularity and growth assumptions at the bounded normalized resolvent and projection level: arbitrary Gaussian-L2 measurable functions, including discontinuous thresholds and uncentered activations, have the same exact comparison after rank-one mean removal. No unbounded moment comparison is asserted for this L2-only class, and no directional or operator-norm universality is asserted.

## 1. Scope and theorem

E. Young, G. Montúfar and R. Sonthalia, *Asymptotic Equivalence of Resolvent Statistics with Data-Dependent Probes*, arXiv:2612.49118v1 (30 December 2026), §4 Theorem 4.1 and Corollaries 4.2–4.3, study fixed odd real polynomials applied entrywise to a common n×m Haar Stiefel frame in the regime m/n→c∈(0,1). Our companion, *Gaussian comparison for nonlinear Haar frames without a parity restriction*, extends their complete ordered Gram and cross-Gram trace comparison to all fixed Gaussian-centered polynomials via a normalized nuclear covariance criterion, conditional products-of-resolvents replacement, and clipping. Here we extend the same precise theorem to full (nonpolynomial) functions satisfying the following assumptions.

Let f₁,…,f_k:R→R be a fixed finite family of locally Lipschitz functions, independent of n, such that

    E f_a(g)=0,        |f_a'(x)| ≤ C(1+|x|^D) a.e.,           (1)

where g is standard real Gaussian and C,D are fixed finite constants taken common by enlarging them. The derivative bound implies polynomial growth of f_a itself of order at most D+1, by local absolute continuity. Put f₀(x)=x. Let O be the same real Haar Stiefel matrix, V=√n O, and define

    A_a = f_a(V)/sqrt(n),     α_a=E[g f_a(g)],
    K_ab=E[f_a(g)f_b(g)]−α_a α_b.

The functions act entrywise. Independently of O let the vectors (G_a)_{ij}, a=0,…,k, be independent across positions (i,j) and jointly centered Gaussian with this positive semidefinite covariance K. Define Ã_a=α_a O+G_a/sqrt(n). As before, A₀=Ã₀=O. For a normalized trace τ_n=Tr/n, any fixed ordered labels a_i,b_i and deterministic n×n complex matrices D_i of uniformly bounded operator norm, we prove

    E |τ_n[∏ D_i A_ai A_bi^T] − τ_n[∏ D_i Ã_ai Ã_bi^T]| →0.    (2)

No ordinary polynomial approximation/truncation of f is part of this ordered moment statement. Section 5 separately proves bounded normalized resolvent and projection comparison for arbitrary Gaussian-L2 measurable functions, including noncentered and discontinuous functions. The clipping in the proof is solely an auxiliary norm estimate and introduces an error on a superpolynomially small event. All f_a satisfy (1) with fixed constants; no dimension-growing activation, discontinuous activation, data-dependent activation, anisotropic probe or local spectral law is claimed.

Theorem 2 (nonpolynomial orthogonal families). If each f_a, a≥1, has strictly positive Gaussian variance, α_a=0 and E[f_a(g)f_b(g)]=0 for a≠b, then their Gram matrices have the independent-scale free Marchenko–Pastur joint normalized trace law, jointly with OO^T. The corresponding column-space projections have the joint normalized trace limit of independent uniform subspace projections of aspect c. Each rank divided by m converges in probability to one. For every distinct pair of the spaces, including ran(O), their empirical squared principal cosines (averaging over the smaller of the two actual ranks) converge weakly in probability to

    ν_c(dx)=sqrt[x(4c(1−c)−x)]/[2π c x(1−x)]
                  ·1_(0,4c(1−c))(x)dx
                +max(2c−1,0)/c · δ₁(dx).                      (3)

At c=1/2 the angle law itself is uniform on [0,π/2]. This is the classical independent-subspace angle law also used in the source, not a new formula for independent Haar subspaces.

For example take f₁(x)=|x|−E|g|, a nonzero centered even globally Lipschitz function, and f₂(x)=tanh x−αx with α=E[g tanh g], an odd globally Lipschitz nonlinear residual. Both have α_a=0, and they are orthogonal by parity, so the two nonlinear spaces and the original Haar space obey Theorem 2. Centered ReLU itself has nonzero linear component, so (2) gives its Gaussian reference with shared linear part rather than implying independence; subtracting that linear component produces an example proportional to f₁. An arbitrary set of different activations is not necessarily mutually orthogonal in Gaussian L2, and the theorem does not claim free independence in that case.

## 2. Conditional sphere covariance: replacement of the polynomial restriction

The conditional Haar frame description is the source's Appendix B.5. Conditional on all retained Haar columns except j, the current X=V_:j is a sphere of radius sqrt(n) in a rank-q real subspace, q=n−m+1≥c_*n with c_*>0. Write Π for the subspace projection, Σ=(n/q)Π, v_i=Σ_ii, and

    η=max_i |v_i−1| + max_{i≠j}|Σ_ij|.

As in the polynomial companion, Σ has bounded operator norm and every coordinate X_i has uniform sub-Gaussian tails (sphere marginal bound at radius sqrt(n) in dimension q, scaled by ||Πe_i||≤1). A Gaussian Z of covariance Σ has the same uniform moment bounds. Since (1) implies polynomial growth, for every fixed p≥1,

    E(||f_a(X)||/sqrt(n))^p + E(||f_a(Z)||/sqrt(n))^p ≤ C_p.   (4)

We prove the same normalized nuclear estimate as the polynomial companion, uniformly for every such projection:

    n^(-1)||E f_a(X)f_b(X)^T − α_aα_b Σ−K_ab I||_*
               ≤ C(q^(-1/2)+η).                              (5)

The expectation is the full second moment; conditional means are explicitly included. We do not seek the stronger operator-norm conditional moment matching, which can fail even at H₂.

### 2.1 Radial coupling at full nonlinear scale

Let g_q be standard Gaussian on ran(Π), set R=||g_q||/sqrt(q) independent of X=sqrt(n)g_q/||g_q|| and define Z=RX. Then Z has covariance Σ. By local absolute continuity and (1), for all real x and all R≥0,

    |f_a(Rx)−f_a(x)|
         ≤ C |R−1| |x| [1+(1+R)^D |x|^D].                    (6)

Indeed integrate the derivative over the line segment, where all intermediate absolute values are bounded by (1+R)|x|. Independence of R and X, the uniform scalar moments, and the bound E[(R−1)²(1+R)^(2D)]≤C/q give

    E||f_a(Z)−f_a(X)||² ≤ C n/q.                              (7)

For the stated R bound, write Y=||g_q||², use |R−1|≤|Y/q−1|, apply Cauchy–Schwarz to the square times the fixed growth factor, and use the chi-square fourth centered moment E|Y/q−1|⁴=O(q^-2) and bounded fixed normalized moments. This also covers noninteger growth exponents by domination with a larger integer power.

Subtract the two second moment matrices and insert one mixed term. Since rank-one nuclear norms satisfy ||uv^T||_*=||u||·||v||, (4), (7) and Cauchy–Schwarz give

    ||E f_a(X)f_b(X)^T−E f_a(Z)f_b(Z)^T||_* ≤ C n/sqrt(q).

Thus it remains to analyze the Gaussian Z at its exact covariance, without expanding f into only finitely many monomials.

### 2.2 Variance continuity and infinite Hermite correlation

First consider η<1/2, so every v_i∈[1/2,3/2] (or in a fixed larger compact interval, which makes no difference). For v in this interval write

    μ_a(v)=E f_a(sqrt(v)g),
    λ_a(v)=E[g f_a(sqrt(v)g)]/sqrt(v).

By (6)'s mean-value argument with compared square roots, for every fixed p≥1,

    ||f_a(sqrt(v)g)−f_a(sqrt(w)g)||_(L^p)
         ≤ C_p |v−w|.

Indeed |sqrt(v)−sqrt(w)|≤C|v−w| there and the other factor is bounded in L^p by fixed Gaussian moments. Hence μ_a, λ_a are uniformly Lipschitz in v on that interval. So is

    R_ab(v)=E[f_a(sqrt(v)g)f_b(sqrt(v)g)]
                  −μ_a(v) μ_b(v)−λ_a(v) λ_b(v) v.

Here μ_a(1)=0, λ_a(1)=α_a, R_ab(1)=K_ab. All these functions are uniformly bounded.

Let e_ℓ be the orthonormal probabilists' Hermite basis H_ℓ/sqrt(ℓ!) of Gaussian L2. For each i expand f_a(sqrt(v_i)g)=∑_ℓ c_(a,ℓ)(v_i)e_ℓ(g) in L2. The l=0 coefficient is μ_a(v_i), l=1 is sqrt(v_i)λ_a(v_i), and the coefficient vector has uniformly bounded ℓ² norm by (4). For coordinates i,j with correlation ρ_ij=Σ_ij/sqrt(v_i v_j), standard Gaussian Hermite orthogonality gives

    E[e_ℓ(Z_i/sqrt(v_i)) e_s(Z_j/sqrt(v_j))]
        = δ_(ℓ,s) ρ_ij^ℓ.

This follows first from the Gaussian power-generating-function identity for finite polynomials, then for L2 expansions by their marginal L2 convergence and Cauchy–Schwarz in the joint law. The coefficient series is absolutely summable after taking pairwise products by Cauchy–Schwarz, even when |ρ|=1.

Consequently,

    E[f_a(Z_i) f_b(Z_j)]
      = μ_a(v_i)μ_b(v_j)+λ_a(v_i)λ_b(v_j)Σ_ij + R_ab,ij,

where for i≠j

    |R_ab,ij| = |∑_(ℓ≥2) c_(a,ℓ)(v_i)c_(b,ℓ)(v_j)ρ_ij^ℓ|
              ≤ C |ρ_ij|² ≤ C |Σ_ij|²,                       (8)

by the uniform lower variance bound and Parseval/Cauchy–Schwarz. For i=j the remainder is exactly R_ab(v_i).

The mean outer product has nuclear norm ≤C n η² because μ_a(1)=0 and μ_a Lipschitz. The linear term is Λ_a Σ Λ_b, with diagonal matrices Λ_a=diag(λ_a(v_i)); its difference from α_aα_bΣ has operator norm O(η) by ||Σ||≤C and the diagonal Lipschitz estimates. The diagonal of the remainder differs from K_ab I by O(η) in operator norm. Its off-diagonal Frobenius norm, by (8), is bounded by

    C [∑_(i≠j)|Σ_ij|⁴]^(1/2)
         ≤ C η ||Σ||_F ≤ C sqrt(n) η.

Since nuclear norm ≤sqrt(n) times Frobenius norm, its normalized nuclear norm is O(η). This proves (5) in the regime η<1/2.

If η≥1/2, no distribution normalized by a possibly tiny v_i is needed. From (4) and the outer-product trace norm bound, the entire full second moment has nuclear norm O(n), and the reference α_aα_bΣ+K_ab I also has nuclear norm O(n). Their normalized difference is bounded by a constant, hence by Cη since η≥1/2. This completes (5) uniformly, including singular projections and coordinates of variance zero.

The random Haar complement obeys Eη=O(sqrt(log n/n)) by the same direct Haar concentration argument in the polynomial companion §2.3 (Meckes 2019 Theorem 5.17). The reference current column h̃_a=α_a X+g_a with independent joint Gaussian residual has exact full conditional second moment α_aα_bΣ+K_ab I. Estimate (5) therefore gives the same O(q^-1/2+η) conditional normalized bilinear mean matching for all complex linear combinations of labels and arbitrary conditionally fixed bounded matrices as in the polynomial companion Eq. (5). This includes f₀=x and cross-covariances involving it.

## 3. Conditional fluctuation and clipping estimates without finite-degree expansion

We verify the two remaining ingredients in the polynomial companion's proof in the full nonlinear class.

### 3.1 Sphere Poincaré for complete activation functions

Fix any deterministic bounded complex matrix B, and two fixed complex linear combinations h_a, h_b of the actual current columns (or of the Gaussian surrogate columns). The normalized form h_a^* B h_b/n has uniformly bounded conditional moments of every fixed order by (4) and Cauchy–Schwarz. For the original model the spherical Poincaré inequality at radius sqrt(n) in dimension q has constant n/(q−1)≤C. For smooth f the ambient gradient of a normalized form between individual f_a(X), f_b(X) has norm controlled by

    C/n [(max_i |f_a'(X_i)|) ||f_b(X)||
         +(max_i |f_b'(X_i)|) ||f_a(X)||],

with a constant depending on ||B|| and with real and imaginary parts handled separately. The same bound with a finite sum holds for fixed complex linear combinations. By (1), the derivative maximum is bounded by C(1+max_i |X_i|^D). Uniform sub-Gaussian coordinate bounds and a union bound give fixed moments of the maximum at most a polylog(n) factor. Cauchy–Schwarz and (4) thus bound the mean squared gradient by C(log n)^C/n. The tangential sphere gradient only decreases the norm.

For locally Lipschitz f, this reasoning is justified either by the Sobolev version of sphere Poincaré and the almost everywhere chain rule, or by smooth convolution approximation: restrict f to a neighborhood of the sphere-coordinate range [−sqrt(n),sqrt(n)] and mollify at scales δ∈(0,1). The smooth derivatives have the same polynomial growth majorant with a constant independent of δ and n, because the mollifier is supported within distance 1; their pointwise convergence and the fixed-coordinate polynomial growth bound give convergence in every finite moment of the forms by dominated convergence for each n. Apply the smooth inequality with the uniform constants and let δ↓0. This also avoids difficulty if some coordinate has zero variance. Hence the conditional variance is at most C(log n)^C/n uniformly over all projections and labels.

For the surrogate family the functions of X and the independent Gaussian residuals are bounded linear maps. The product sphere/Gaussian Poincaré argument in the polynomial companion §3 applies directly, giving O(1/n) normalized conditional variance. We have therefore recovered its complete concentration statement (6), uniformly for deleted resolvents and cross forms.

### 3.2 Full activation operator-norm growth

The global feature matrices must have sufficiently controlled operator-norm moments for the passage from resolvent products to ordinary ordered Gram moments. We repeat the Haar clipping/net argument for the current class.

For any fixed p≥1, choose M_n=C₀ sqrt(log n) with C₀ sufficiently large depending on p and the growth exponents. Let f_clip(x)=f(clip(x,−M_n,M_n)). By (1) and absolute continuity, its global Lipschitz constant L_n is at most C(1+M_n^D). Each V_ij=√n O_ij has uniformly sub-Gaussian marginal, so by a union bound the chance of any clipping event is O(n^-A) for arbitrarily large prescribed A (choose C₀ accordingly). Globally |V_ij|≤sqrt(n) and polynomial growth implies ||A||_F bounded by a deterministic power of n, so the p-th moment on the clipping event is negligible for this choice.

We only need the unconditional mean of each clipped entry before dividing by sqrt(n) to be O(n^-1/2), not the polynomial-specific O(n^-1) rate. Unconditionally V_ij is a coordinate of a radius-sqrt(n) sphere in n dimensions. Applying the one-coordinate radial coupling of (7) with q=n and unit covariance shows ||f(V_ij)−f(g)||_2=O(n^-1/2). Since E f(g)=0, |E f(V_ij)|=O(n^-1/2). Removing the polynomially bounded tail by clipping adds O(n^-A) to this expectation, by sub-Gaussian moments. The expected matrix of clipped A has constant entry μ_n/sqrt(n), with μ_n=O(n^-1/2); hence its rank-one mean has operator norm |μ_n|sqrt(m)=O(1). We retain this bounded mean in the bound, rather than claim it vanishes.

For real unit u,v, u^T[f_clip(√n O)/sqrt(n)]v is L_n-Lipschitz in Hilbert–Schmidt norm as a function of the Stiefel frame and hence of the full Haar SO(n) matrix. The same concentration (Meckes Theorem 5.17), 1/4 nets of sizes ≤9^n and ≤9^m, and tail integration as in the polynomial companion §5.2 yield E||A_clip−E A_clip||^p=O(L_n^p) with constants depending on p. Adding the bounded expectation matrix and controlling the rare clipping event by the deterministic polynomial Frobenius bound proves

    E||A||^p ≤ C_p (1+log n)^C_p.                             (9)

For the Gaussian reference this is immediate from ||O||=1 and the standard Gaussian operator-norm moment bound. The same bounds hold for any fixed complex linear combination of labels and its PSD Gram matrix. In particular the clipping device does not assert a polynomial approximation to the functions themselves, and full activations are compared in the final conclusion.

## 4. Transfer of the ordered comparison proof and subspace limits

We can now apply the exact replacement proof in §§4–6 of the polynomial companion without any remaining use of polynomial form. For clarity we detail why those steps depend only on the verified ingredients.

1. At a replacement of one column in all labels, condition on the other Haar and Gaussian columns. The current column is the residual sphere and the current Gaussian residual is independent, so (5) compares its conditional bilinear means for every bounded deleted matrix and §3.1 controls all normalized bilinear fluctuations. The conditional high moments needed to expand products follow from (4). The rank-one Woodbury expansion of a normalized product of r PSD Gram resolvents has, for each nonempty subset of l insertions, a factor 1/n times a product of l normalized bilinear forms divided by l denominators 1+q_i≥1 (polynomial companion Eq. (8)). Replacing these factors by their conditional means, using (5) and §3.1, gives expectation error O((log n)^C/(n sqrt(n))) after averaging over η; the deleted trace cancels. Summing m=O(n) insertions yields O((log n)^C/sqrt(n)) expectation comparison, uniform for ridge parameters ≥1. The analogous comparison of second moments uses a common deleted product D, expands |D+δ|², and has the additional O(1/n²) deterministic term because |δ|=O(1/n) by rank and bounded resolvent norms. These identities depend only on the column second moments and concentration, not on the function being polynomial.

2. The reference depends on O and fixed joint Gaussian residuals linearly, so its reference concentration from polynomial companion §5.1 is identical (gradient O(n^-1/2) in the reference feature matrices, Haar concentration and Gaussian concentration yield variance O(n^-2)). Matching first/second moments therefore gives L1 comparison of each ordered resolvent product with error O((log n)^C n^(-1/4)), uniform for ridge parameters ≥1. The same conclusion for each fixed positive ridge parameter follows with constants depending on the positive lower bound, using ||R||≤1/λ instead of one.

3. From (9), fixed PSD Gram words are recovered by λ_n(I−λ_n R) with λ_n a sufficiently high fixed power of log n: spectral norm error ≤||S||²/λ_n, trace product approximation error in L1 ≤(log n)^C/λ_n by Hölder, and the expansion into products of resolvents amplifies their comparison by at most λ_n^(2r), still negligible. Complex polarization recovers each cross Gram from the four PSD Grams with labels e_a±e_b,e_a±i e_b, exactly as in the polynomial companion. Thus (2) follows, including its arbitrary fixed deterministic interleaving.

This proves the entire ordered trace assertion for the full functions satisfying (1), rather than a sequence of truncations in a different model.

For Theorem 2 the assumptions make α_a=0 and K diagonal positive for a≥1, so the Gaussian reference matrices are independent real iid Gaussian Gram variables of the specified scales, independent of O. Equation (2) transfers their standard joint free normalized polynomial trace limit, as in the polynomial companion §7. For these labels the Gram empirical distributions are consequently weakly convergent in probability to the compactly supported Marchenko–Pastur law with exactly mass c on a strictly positive interval and mass 1−c at zero. This follows, for example, by the method of moments plus moment tightness (all normalized moments converge to the compactly supported reference law); no exact rank assumption is needed to establish the law.

For nonpolynomial functions we do not use an analytic full-rank minor argument: activation plateaus or zeros may obstruct exact full rank on events of positive probability. Instead note that rank(A_a)≤m always. For any δ strictly between 0 and the positive lower edge of the limiting MP support, with no limiting atom at δ, the fraction of eigenvalues of S_a strictly above δ converges to c in probability. Thus rank(A_a)/n≥c−o_P(1), and the upper bound m/n→c gives rank(A_a)/m→1. Denote the actual orthogonal projection onto ran(A_a) by P_a. With P_a(λ)=S_a(S_a+λI)^(-1), spectral calculus gives 0≤P_a(λ)≤P_a and

    τ_n(P_a−P_a(λ))=rank(A_a)/n−1+λ τ_n(S_a+λI)^(-1).

The rank limit just proved and the MP law make this converge for fixed λ>0 to the corresponding reference trace difference, which tends to zero as λ↓0. For the label A₀=O, the projection is already OO^T and the regularized projection is (1+λ)^(-1)OO^T. Thus replacing projections by their regularizations in any fixed bounded projection word costs arbitrarily little normalized trace norm error in probability, taking n→∞ then λ↓0. Joint traces of the regularizations compare to the reference by the bounded-resolvent argument in step 2, so the actual projections have the same normalized word limits as the independent Gaussian column-space projections (the latter are independent uniform rank-m subspaces), jointly with ran(O). This is the usual free projection limit.

For actual ranks d_a,d_b, the squared principal cosines for the two subspaces form a list of length min(d_a,d_b). On the event min(d_a,d_b)=0 define the empirical measure arbitrarily (for example δ₀); its probability tends to zero. For each ℓ≥1 their normalized empirical moment is

    [n/min(d_a,d_b)] τ_n[(P_aP_bP_a)^ℓ],

since any excess rank of the first space merely adds zero eigenvalues in that expression and does not affect positive moments. We have min(d_a,d_b)/n→c in probability, so the coefficient converges to 1/c. The preceding projection comparison gives the same moment limits as the independent uniform rank-m reference, whose principal-angle law is (3), as established in Collins (2005 §3.1) and Aubrun (2021 Corollary 3.2), already credited by the source. All squared cosines lie in [0,1]; polynomial approximation gives weak convergence in probability including the remaining zeroth moment (empirical measures have total mass one). At c=1/2 push forward the squared-cosine arcsine density by arccos sqrt to obtain the uniform angle law. This completes Theorem 2.

## 5. Arbitrary measurable Gaussian-L2 activations: bounded-resolvent and column-space comparison

The derivative-growth hypothesis supports the control of unbounded Gram moments in (2), but is unnecessary for an extensive bounded-observable theorem. We now establish the widest class in this manuscript. Let f₁,…,f_k be any fixed real Gaussian-L2 measurable functions, with no Lipschitz, parity, growth, continuity or centering assumptions. The values of f at Gaussian-null sets do not affect the finite-n random matrices for n≥3 because the Haar entry marginals have densities. Define μ_a=E f_a(g), f̄_a=f_a−μ_a, f₀=f̄₀=x, α_a=E[g f̄_a(g)] and K_ab=E[f̄_a(g)f̄_b(g)]−α_aα_b. Let A_a=f_a(V)/sqrt(n) be the raw nonlinear frames. As before the centered Gaussian reference is Ã_a=α_a O+G_a/sqrt(n), jointly Gaussian residual covariance K independent of O. One may optionally add its raw rank-one mean μ_a J_(n,m)/sqrt(n), with the same bounded normalized conclusions.

Theorem 3 (all-L2 bounded comparison). For each fixed finite collection of complex coefficient vectors w, let A_w=∑_a w_a A_a and Ã_w=∑_a w_a Ã_a, S_w=A_w A_w^*, S̃_w=Ã_w Ã_w^*. For any fixed r and deterministic uniformly bounded D_i, and positive λ_i bounded below by a fixed λ₀>0, possibly depending on n,

    E | τ_n[∏_i D_i (S_(w_i)+λ_i I)^(-1)]
       − τ_n[∏_i D_i (S̃_(w_i)+λ_i I)^(-1)] | →0.           (11)

Here comparison is of bounded resolvents and their ordered products. Under α_a=0, K_ab=0 for a≠b and K_aa>0 for the centered functions a≥1, their raw column-space projections jointly with OO^T have the empirical independent Haar projection word limit and the angle law (3), with rank/m→1 in probability. In particular this includes discontinuous thresholded activations and centered sign-like features after removing any linear component if necessary. If the functions have unbounded growth, no claim of arbitrary unbounded ordered Gram moments follows from Gaussian L2 alone.

### 5.1 Uniform Gaussian density domination of a Haar entry

Let X_n denote any entry of V=√n O. For n≥4 its density on (−√n,√n), from the uniform sphere coordinate density, is

    d_n(x)=C_n (1−x²/n)^((n−3)/2) 1_(|x|<√n),
    C_n=Γ(n/2)/[sqrt(πn) Γ((n−1)/2)].

The constants C_n are uniformly bounded and converge to (2π)^(-1/2) by the elementary fixed-shift gamma ratio asymptotic. Write φ(x)=(2π)^(-1/2)exp(−x²/2), z=x²/n∈[0,1), and compare d_n/φ. Apart from the uniformly bounded normalization ratio, the logarithm of the ratio is

    L(z)=nz/2 + (n−3)log(1−z)/2.

Its derivative is (3−nz)/(2(1−z)); for n≥4 the maximum is at z=3/n, where L(z)≤3/2 because the log term is nonpositive. Beyond the support the ratio is zero. Thus

    d_n(x) ≤ C φ(x)     for every n≥4 and every x.            (12)

In particular for any Gaussian-L2 h, E|h(X_n)|²≤C||h||²_{L2(γ)}. The density ratio also converges to one at each fixed x, but the domination alone is enough for the comparison below.

If f,g are two Gaussian-L2 activation functions, denote by A_f=f(V)/sqrt(n), A_g=g(V)/sqrt(n) their transforms of the common frame. Summing the entrywise squared error (no independence needed) gives

    n^(-1) E||A_f−A_g||_F²
          =(m/n) E|f(X_n)−g(X_n)|²
          ≤ C ||f−g||²_{L2(γ)}.                              (13)

This is the key approximation estimate. It is valid even for discontinuous or unbounded f and g and cannot be replaced by a pointwise approximation on the expanding support of Haar entries.

### 5.2 Global normalized trace Lipschitz control

For any rectangular complex feature matrices A,B, and λ≥λ₀, the map A↦R(A)=(A A^*+λ I)^(-1) has uniformly bounded resolvent norm ≤1/λ₀. As in the polynomial companion §5.1, differentiate a fixed normalized trace word in such resolvents and bounded deterministic matrices with respect to one rectangular matrix. A term is of the form

    −τ_n[M R(dA A^*+A dA^*)R]

after cyclic placement of the remaining bounded factors M, where ||M||≤C. Singular value calculus gives ||RA||≤1/(2sqrt(λ₀)), so ||A^* R M R||_F≤C sqrt(n) and likewise the other coefficient. Cauchy–Schwarz for the trace bounds the differential by C||dA||_F/sqrt(n), uniformly over A, including rank deficiency, arbitrary size of its singular values, and λ≥λ₀. Integrating along line segments of the matrices, treating real/imaginary entries or absolute value by the complex trace inequality, proves the global Lipschitz estimate

    |Φ(A_1,…,A_r)−Φ(B_1,…,B_r)|
           ≤ C n^(-1/2) ∑_i ||A_i−B_i||_F,                   (14)

where Φ denotes the normalized trace word in (11) and the constant depends only on r, λ₀ and the deterministic operator-norm bounds. It does not require bounds on the operator norms of the input matrices themselves. For fixed linear-combination labels w the same estimate applies with the corresponding finite sums of feature errors.

### 5.3 Approximation to bounded locally Lipschitz activations

First assume each f_a is centered. Choose centered bounded globally Lipschitz g_a with ||f_a−g_a||_{L2(γ)}≤ε for each a; e.g. approximate by compactly supported smooth functions in Gaussian L2 and subtract their Gaussian means (centering changes the error by at most another L2 error, absorbed in the approximation tolerance). This standard density follows by truncation and smooth approximation on compact intervals using the Gaussian density. Set g₀=f₀=x unchanged; it satisfies (1). For each fixed ε the full activation theorem of §§1–4 applies to this family (the bounded Lipschitz functions have a.e bounded derivative), giving (11) between its actual frame and Gaussian surrogate as n→∞, uniformly for λ_i≥λ₀. By (13), (14) and Cauchy–Schwarz, replacing the actual f-family by its g-family changes the expected absolute trace word by at most C ε, uniformly in n≥4.

It remains to verify that their Gaussian references can be coupled with vanishing normalized Frobenius error as ε↓0, with no positive definiteness assumption. Their α vectors differ entrywise by at most ε using Cauchy–Schwarz against the standardized linear coordinate. Their residual covariance matrices K_f,K_g converge in the finite-dimensional matrix norm as ε↓0: the difference in residual L2 functions is O(ε), and each of their L2 norms is bounded, so the corresponding inner products change by O(ε). The positive semidefinite square-root map is continuous on finite matrices, including at singular matrices (e.g. uniformly approximate sqrt on a compact eigenvalue interval by polynomials and use functional calculus). Couple the Gaussian residuals by the same independent vector of standard normals at every position (i,j), multiplying by the respective K_f^(1/2) and K_g^(1/2). Then

    n^(-1) E||Ã_(f,a)−Ã_(g,a)||_F²
       ≤ C (m/n)[|α_(f,a)−α_(g,a)|²
                    + ||K_f^(1/2)−K_g^(1/2)||_F²] →0

uniformly in n, using ||O||_F²=m and the independent-entry Gaussian covariance of the difference. Formula (14) therefore gives an o_ε(1) bound on the reference trace-word L1 difference. The triangle inequality, taking n→∞ at fixed approximants and then ε↓0, proves (11) for every centered L2 family. Equality of the interpolating references is not required; the explicit Gaussian coupling can be imposed on the same probability space as the source reference, as the Gaussian arrays are independent of O and determined by a finite covariance matrix. The triangle estimate remains valid for any prescribed coupling of the actual f-frame and its reference with the common Haar O: an auxiliary g-family reference can be realized jointly through Gaussian conditional disintegration with a standard-normal vector representation of the f-family (including a nullspace independent Gaussian when K_f is singular).

For noncentered functions, subtract their Gaussian means. The raw feature A_f differs from A_f̄ by μ J_(n,m)/sqrt(n), a matrix of rank at most one. The same is true for any fixed complex combination of labels. If A=B+u v^*, then A A^*−B B^*=Bv u^*+u v^*B^*+||v||²u u^* has range contained in span{u,Bv}, so rank at most two. Resolvent differences have rank at most two by the resolvent identity and operator norm at most 2/λ₀ by positivity. Hence each normalized trace word changes by O(1/n) by telescoping (even if raw Gram operator norm diverges). Applying the centered result and the same rank argument to optionally uncentered references establishes (11) as stated. Thus centering is not needed for the bounded trace-resolvent comparison, although it was essential to the unbounded moment comparison. For example f≡1 has A A^* with sole nonzero eigenvalue m, so its second normalized Gram moment is m²/n→∞, while the centered reference is zero; no stronger moment conclusion is possible without attention to the means.

### 5.4 L2 rank and principal-angle consequences

When α_a=0 and K has positive diagonal and vanishing off-diagonal entries for a≥1, the centered reference features are mutually independent Gaussian matrices, independent of O. From (11), each S_a in the actual centered family has empirical eigenvalue measure converging weakly in probability to the appropriate Marchenko–Pastur law, including mass 1−c at zero and positive mass c strictly away from zero. One direct justification is to take the normalized traces of powers of (S_a+I)^(-1), which are bounded-resolvent words and converge to the corresponding reference moments. This is moment convergence of the pushforward eigenvalue empirical measure under x↦(1+x)^(-1) on the compact interval [0,1]. Polynomial approximation gives its weak convergence in probability. The limiting pushforward has no atom at zero (infinite eigenvalues); hence for every bounded continuous test on [0,∞), truncating at large x and using this tightness gives the original weak convergence in probability. In particular, for fixed δ between zero and the positive lower edge of the MP support, the fraction of eigenvalues above δ tends to c. Raw matrices differ by a rank-at-most-two Gram perturbation and have the same bounded-resolvent weak law, so this is also true of them. Because rank(A_a)≤m, we again have rank(A_a)/m→1 in probability for both centered and raw transforms.

The ordered projection trace comparison follows as in §4. For each P_a onto ran(A_a) and P_a(λ)=S_a(S_a+λI)^(-1), 0≤P_a(λ)≤P_a and τ_n(P_a−P_a(λ))=rank(A_a)/n−1+λ τ_n(S_a+λI)^(-1). Use the rank and MP weak limits and then λ↓0 to show this normalized trace-norm error vanishes in probability in the iterated limit. The word in regularized projections is a finite linear combination of bounded resolvent products and hence compares by (11), followed by the same estimates for reference orthogonal projections. In the raw case, one can also see directly that subtracting the mean changes the column projections by only a bounded-rank matrix. If A=B+uv^*, then U=ran A⊂ran B+span{u} and W=ran B⊂ran A+span{u}; thus dim(U+W)≤min(dim U,dim W)+1. On U∩W both projections agree, and on (U+W)^⊥ both vanish. Therefore rank(P_U−P_W)≤dim(U+W)−dim(U∩W)≤2, giving O(1/n) bounded word errors. This confirms the conclusion irrespective of the raw mean.

Finally the normalized rank limit and the trace moments of joint projections give the same squared principal-angle moment comparison, with empirical averaging over the smaller actual rank, as in §4; if that rank is zero define the empirical measure as δ₀, since the event has probability tending to zero. The classical independent Haar law (3) and the convergence on compact [0,1] follow exactly as there, including the untransformed O among the spaces. This proves Theorem 3's column-space consequences even for disconnected or discontinuous activation level sets. No exact finite-n rank or unbounded Gram moment statement is needed.

## 6. Priority, scope and limitations

The target-specific new result is extending the source's fixed odd-polynomial Haar-frame theorem first to all centered polynomials (companion), then to the entire Gaussian-centered locally Lipschitz, derivative-polynomial-growth class in (1), and at bounded-resolvent/projection scale to arbitrary Gaussian-L2 measurable functions. Explicit conditional nuclear covariance estimates, full nonlinear sphere concentration and the shared projection-angle consequences are the precise mathematical conclusions. Standard Hermite correlation identities, radial coupling, Poincaré and Haar concentration, Woodbury, Gram comparison techniques and free projection laws are antecedents, not new claims.

Direct sources and nearby antecedents: Young–Montúfar–Sonthalia arXiv:2612.49118v1 actual Theorem 4.1, Corollaries 4.2–4.3, B.5/B.8/B.11–B.13; their earlier arXiv:2612.15423v1 trained features for Gaussian inputs, not the nonlinear Haar-frame problem. Speicher–Wendel arXiv:2412.06943v1 studies nonlinear functions of symmetric orthogonally invariant random matrices (including ReLU examples) with GOE equivalence, a different model; Dabo–Male arXiv:2409.13433v1 deals with odd polynomial profiled Pennington–Worah products of independent-entry matrices. These are direct primary antecedents, and no claim of generic activation Gaussian equivalence independent of the model is made. The source arXiv latest submission remains v1. Meckes, *The Random Matrix Theory of the Classical Compact Groups*, 2019, Theorems 5.16–5.17, and the classical sphere/Gaussian Poincaré and free projection results are explicitly used.

The live own source-ID screen returned no preexisting source result before the polynomial companion, raw WRS no matching source, and targeted current and historical searches for full nonlinear Lipschitz rectangular shared Haar-frame ordered joint Gram comparison, and arbitrary L2/discontinuous/sign/threshold shared Haar-frame comparison, found no exact matching setting. The companion polynomial theorem is credited as the direct dependency, not reclaimed. No first general nonlinear Haar-matrix or ReLU Gaussian-equivalence claim is asserted.

Gaussian centering is required for the ordered unbounded-moment theorem (2) with its centered reference, but not for the bounded-resolvent/projection theorem in §5; fixed functions/family size and aspect ratio strictly in (0,1) apply throughout. Noncentered activations add a potentially macroscopic rank-one mean that affects unbounded normalized moments, despite its vanishing effect on bounded normalized resolvents and projection words. Directional bilinear/anisotropic and operator-norm universality are explicitly out of scope: the H₂ column sums are exactly zero, while its independent isotropic Gaussian reference has nonzero variance in that deterministic left direction (polynomial companion §8). No learning-dynamics, training-error or hardware claim is inferred from the feature spectral comparison alone.
