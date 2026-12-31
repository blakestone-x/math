# Gaussian comparison for nonlinear Haar frames without a parity restriction

## Abstract

We extend the ordered joint Gram and cross-Gram comparison of Young–Montúfar–Sonthalia (arXiv:2612.49118v1, Theorem 4.1) from fixed odd polynomials to all fixed Gaussian-centered real polynomials, including every even Hermite polynomial and mixed even/odd families. The Gaussian reference is the same shared Haar linear part plus independent-entry jointly Gaussian residuals. We prove normalized trace L1 comparison for arbitrary ordered products with bounded deterministic weights, and hence the corresponding free Gram and projection limits for every family of distinct higher Hermite degrees (all degrees at least two). Principal angles between the nonlinear images of one Haar frame, including its quadratic Hermite image, have the same limiting empirical law as independent uniform subspaces. The key is conditional trace-norm, rather than operator-norm, covariance matching, since even nonlinearities may retain finite-dimensional deterministic constraints. A direct product-of-resolvents replacement proof with sphere concentration and clipping handles the exact Haar column dependence without a parity assumption.

## 1. Setting, conclusions and relation to earlier results

E. Young, G. Montúfar and R. Sonthalia, *Asymptotic Equivalence of Resolvent Statistics with Data-Dependent Probes*, arXiv:2612.49118v1 (30 December 2026), §4 Theorem 4.1, Eqs. (22)–(26), considers entrywise images of one real Haar Stiefel frame and gives ordered weighted Gram and cross-Gram comparison for fixed **odd** real polynomials. Corollaries 4.2–4.3 give free Gram/projection limits and principal angles for distinct odd Hermite degrees at least three. Their Appendix B.8 proves conditional covariance matching in operator norm by exploiting odd parity; their B.11–B.13 give quadratic-form and operator-norm control for odd transforms. The present theorem uses the same underlying conditional Haar description and Gaussian reference, but an alternate comparison at the normalized trace scale. In particular the exact H₂ column-sum constraint prevents a straightforward unweighted anisotropic extension, as shown in §8.

Fix m=m_n with m/n→c∈(0,1); let O be Haar on real Stiefel frames n×m satisfying O^T O=I_m, and put V=sqrt(n)O. Fix k≥1 and real polynomials f₁,…,f_k, independent of n, with E f_a(g)=0 for a standard real Gaussian g. Set f₀(x)=x and

    A_a = n^(-1/2) f_a(V),        a=0,…,k,

where functions act entrywise. Define

    α_a=E[g f_a(g)],
    K_ab=E[f_a(g)f_b(g)]−α_a α_b.

Thus K is positive semidefinite by covariance of the residuals f_a(g)−α_ag, K₀b=K_b0=0 and α₀=1. Independently of O, let Gaussian matrices G_a of size n×m have independent vectors of entries across positions (i,j), with (G₀,…,G_k) jointly centered real Gaussian at each position and covariance K (possibly singular). Define the reference

    Ã_a=α_a O+n^(-1/2)G_a.

Then Ã₀=A₀=O. Write τ_n=Tr/n, ||·|| for operator norm and ||·||_* for nuclear/trace norm.

Theorem 1 (ordered joint comparison). For any fixed r≥1, indices a_i,b_i∈{0,…,k}, and deterministic n×n matrices D_i (possibly complex) with uniformly bounded operator norms,

    E | τ_n[∏_{i=1}^r D_i A_ai A_bi^T]
        −τ_n[∏_{i=1}^r D_i Ã_ai Ã_bi^T] | →0.               (1)

The products have the indicated order; no commutation or limiting joint law for the deterministic weights is required. This is the source's conclusion with the oddness restriction removed. Gaussian centering is essential for the stated reference without an explicit constant mean component; a general polynomial can be centered first. No anisotropic comparator or operator-norm difference of the original Gram matrix and its independent Gaussian reference is asserted.

Theorem 2 (all higher Hermite degrees). Suppose f₁,…,f_k are probabilists' Hermite polynomials of distinct degrees at least two (arbitrary nonzero rescalings are allowed). Then the Gram matrices A₁A₁^T,…,A_kA_k^T are asymptotically free independent-scale Marchenko–Pastur variables in normalized trace moments, jointly with the Haar projection OO^T. Their column-space projections together with the projection onto ran(O) have the joint normalized trace limit of independent Haar rank-m projections, in probability for each fixed noncommutative word. For any two distinct spaces from this list the empirical squared cosines of the m principal angles converge weakly in probability to

    ν_c(dx) = sqrt[x(4c(1−c)−x)]/[2πc x(1−x)]
                  · 1_(0,4c(1−c))(x) dx
              + max(2c−1,0)/c · δ₁(dx).                      (2)

At c=1/2 the angles themselves converge empirically to the uniform law on [0,π/2]. This is the classical free two-projection principal-angle measure already used by the source, not a new formula for independent Haar subspaces. The novelty scope is its transfer to arbitrary distinct higher even/odd Hermite transforms of a single shared frame, including H₂.

## 2. Conditional covariance matching in normalized trace norm

We use the following standard facts, stated explicitly. Conditional on all columns of O except its j-th column, that column is uniform on the unit sphere of the orthogonal complement of the retained columns. This follows from rotational Haar invariance under the stabilizer of those columns, and is also the source's Lemma B.5. Let

    Π=I−O_(-j) O_(-j)^T,    q=n−m+1,    Σ=(n/q)Π.

Conditional on the retained columns, X=V_:j is uniform on the sphere of radius sqrt(n) in ran(Π), has covariance Σ, and q≥c_* n for all large n with fixed c_*>0. All constants below may depend on c, the finitely many polynomial coefficients/degrees and fixed auxiliary labels, but not on the realized projection Π or on j.

We record quantitative bounds for arbitrary such deterministic rank-q projections. Each coordinate of X is sqrt(n)||Πe_i|| times the first coordinate of a uniform unit sphere in dimension q, hence has uniform sub-Gaussian tails and all fixed moments uniformly bounded because n/q≤1/c_*. The same holds for a Gaussian Z with covariance Σ. These sphere facts follow, for example, from the sphere moment product formula and the usual sub-Gaussian sphere concentration; they also follow by integrating the explicit marginal density proportional to (1−u²)^{(q−3)/2}. In particular, for any fixed polynomial f and any fixed p≥1,

    E(||f(X)||/sqrt(n))^p ≤ C_p,
    E(||f(Z)||/sqrt(n))^p ≤ C_p.                            (3)

For p≥2 use Jensen on n^-1∑|f(X_i)|² and the uniform scalar moments; smaller p follow by monotonicity.

Define the conditional covariance here as the full second moment, not the centered covariance:

    Γ_ab(X)=E[f_a(X)f_b(X)^T].

Set η=max_i|Σ_ii−1|+max_{i≠j}|Σ_ij|. We prove

    (1/n)||Γ_ab(X)−α_a α_b Σ−K_ab I||_*
         ≤ C(q^(-1/2)+η).                                    (4)

This trace-norm estimate is deliberately weaker than the source's odd operator-norm estimate but sufficient for all normalized trace products.

### 2.1 Radial comparison without parity

Let g_q be standard Gaussian on ran(Π) and write X=sqrt(n)g_q/||g_q||, R=||g_q||/sqrt(q), Z=R X. Then R is independent of X and Z is Gaussian covariance Σ. For every fixed nonnegative integer p,

    E|R^p−1|² ≤ C_p/q.

For p=0 it is zero; for p≥1, write Y=||g_q||². Using |(Y/q)^{p/2}−1|≤C_p |Y/q−1|(1+(Y/q)^p) on [0,∞), Cauchy–Schwarz, the chi-square centered fourth moment E|Y/q−1|⁴=O(q^-2), and its uniformly bounded fixed normalized moments, proves the estimate. Expanding a fixed polynomial into monomials and using independence of R,X and the coordinate moment bounds gives

    E||f_a(Z)−f_a(X)||² ≤ C n/q.

For vectors u,v the nuclear norm of uv^T is ||u||·||v||. Subtract the two second moment matrices, inserting a mixed term, and apply the triangle and Cauchy–Schwarz inequalities with (3). We obtain

    ||Γ_ab(X)−Γ_ab(Z)||_* ≤ C n /sqrt(q).

This argument also covers even polynomials and their nonzero conditional means.

### 2.2 Gaussian covariance by variance-matched Hermite expansion

Let v_i=Σ_ii; 0≤v_i≤C and ||Σ||≤C. The variance-matched monic Hermite polynomials H_ℓ^v are defined by the generating function exp(tx−vt²/2)=∑ H_ℓ^v(x)t^ℓ/ℓ!. Expand

    f_a(x)=∑_{ℓ=0}^D c_(a,ℓ)(v) H_ℓ^v(x).

For fixed polynomial f_a the coefficients are polynomials in v, obtained from the triangular monic basis or Gaussian integration by parts; in particular they and their derivatives are uniformly bounded on the possible compact v interval. At v=1:

    c_(a,0)(1)=0,     c_(a,1)(1)=α_a,
    K_ab=∑_{ℓ≥2} ℓ! c_(a,ℓ)(1)c_(b,ℓ)(1).

Using the joint Gaussian generating functions gives, for two coordinates,

    E[H_ℓ^(v_i)(Z_i) H_s^(v_j)(Z_j)]
            = δ_(ℓ,s) ℓ! Σ_ij^ℓ,

including at v=0 by continuity. Therefore, with C_(a,ℓ)=diag(c_(a,ℓ)(v_i)) and M_a=(c_(a,0)(v_i))_i the mean vector,

    Γ_ab(Z) = M_a M_b^T + ∑_{ℓ≥1} ℓ! C_(a,ℓ) Σ^(∘ℓ) C_(b,ℓ),

where ∘ denotes entrywise powers. Since c_(a,0)(1)=0, ||M_a||≤C sqrt(n)η, giving ||M_a M_b^T||_*/n≤Cη². This is the entire conditional mean contribution, and we do not discard it at operator-norm scale. The ℓ=1 term differs from α_a α_b Σ in operator norm by O(η), hence in normalized nuclear norm by O(η).

For ℓ≥2 the diagonal entries of C_(a,ℓ) Σ^(∘ℓ) C_(b,ℓ) differ from c_(a,ℓ)(1)c_(b,ℓ)(1) by O(η), by polynomial continuity and boundedness. Its off-diagonal part has Frobenius norm at most

    C [∑_{i≠j}|Σ_ij|^(2ℓ)]^(1/2)
       ≤ C η^(ℓ−1) ||Σ||_F
       ≤ C sqrt(n) η^(ℓ−1).

Since ||B||_*≤sqrt(n)||B||_F, the normalized nuclear norm of this off-diagonal part is O(η^(ℓ−1)). All Σ entries, hence η, are uniformly bounded; for the fixed degrees this is O(η) and the mean term is O(η). Summation establishes (4).

### 2.3 Averaging over the Haar complement

For the random Π above, Σ is distributed as n/q times a uniformly conjugated rank-q projection. Its expectation is I. We need Eη=O(sqrt(log n/n)). This fact is also in the source's Appendix B.2.1, but follows immediately from concentration of Haar measure on SO(n): the law of the first m<n columns of Haar SO(n) equals Haar Stiefel, since SO(n) acts transitively on these frames (the unused complement allows adjusting orientation). Use E. Meckes, *The Random Matrix Theory of the Classical Compact Groups*, Cambridge, 2019, Theorems 5.16–5.17, p. 159 of the author PDF. They give concentration for an L-Lipschitz scalar function of Haar SO(n) in Hilbert–Schmidt distance about its mean with tail at most 2 exp(−b(n−2)t²/L²), for an absolute b>0. Each entry of Σ is C-Lipschitz: Π is the complement of the projection onto retained columns, and ||O_(-j)O_(-j)^T−O'_(-j)O'_(-j)^T||_F≤2||O−O'||_F; n/q is bounded. Taking a union bound over n² entries and integrating proves the desired expectation rate uniformly in j. The mean is I by invariance, for each j.

In the reference column, h̃_a=α_a X+g_a with a joint Gaussian position-indexed vector (g_a) independent of X and with cross covariance K_ab I; its exact conditional second moment is α_a α_b Σ+K_ab I. Thus (4) controls the difference between actual column h_a=f_a(X) and reference h̃_a at the precise normalized trace level, even when both are jointly coupled through X. The bound applies to ANY cross pair of labels, including label 0 (the untransformed column). By linearity and the fixed dimension of the label family, it also applies to complex linear combinations and their Hermitian cross moments E[h_b h_a^*], with the same type of bound. In particular for every conditionally fixed complex matrix B of operator norm ≤C,

    | E[h_a^* B h_b/n]−E[h̃_a^* B h̃_b/n] |
         ≤ C(q^(-1/2)+η)                                      (5)

where the expectations condition on the retained Haar columns and all retained Gaussian columns. This uses the trace/nuclear duality and does not require B independent of the retained columns.

## 3. Conditional concentration of normalized cross forms

We establish concentration uniform over deterministic rank-q projections as above for any conditionally fixed matrices B with norm ≤C, and any fixed complex linear combinations h_a of the polynomial column family, or the corresponding Gaussian surrogate family. In either model,

    E| h_a^* B h_b/n − E[h_a^* B h_b/n] |²
         ≤ C (log n)^C/n,                                    (6)

and all fixed moments of these normalized forms are uniformly bounded. The moment assertion follows from Cauchy–Schwarz and (3), also for the Gaussian reference and complex families.

For the original polynomial model on the radius-sqrt(n) sphere in q dimensions, the standard spherical Poincaré inequality has constant n/(q−1) for the tangential gradient (the first nonconstant Laplace–Beltrami eigenvalue is (q−1)/n). This constant is bounded uniformly. For a complex-valued function we apply the inequality to real and imaginary parts. If h_a=f_a(X), differentiating a form Q=h_a^* B h_b/n in ambient X gives the norm bound for its real and imaginary gradients

    C/n [ max_i |f'_a(X_i)| ||f_b(X)|| +
          max_i |f'_b(X_i)| ||f_a(X)|| ].

The same holds for fixed linear combinations with adjusted constants. Projection onto the sphere tangent at X can only reduce the gradient norm. Uniform sub-Gaussian coordinate tails and a union bound imply that every fixed moment of max_i |X_i| is O((log n)^(p/2)); the same holds for fixed polynomial derivatives with some power of log n. With (3) and Cauchy–Schwarz, the mean squared ambient gradient above is thus at most C(log n)^C/n. Spherical Poincaré proves (6). There is no parity assumption.

For the surrogate h_a=α_a X+g_a, realize the joint Gaussian family by a fixed covariance square root applied coordinatewise to independent standard real Gaussians. Apply the product Poincaré inequality for the sphere and the independent Gaussian vector (the latter has constant 1 in its standard coordinates). The gradients of each h_a in X and the standard Gaussian vector are bounded linear maps, giving the same bound without the log factor. This proves (6), including singular K and arbitrary complex linear combinations. All estimates hold conditionally on the retained frames and other Gaussian columns, because they are uniform in the deterministic projection and B.

## 4. Ordered products of PSD Gram resolvents: conditional replacement

We give a direct product comparison lemma instead of needing the source's stronger directional moment assumptions for data-dependent probes.

Fix a finite set of vectors w=(w_0,…,w_k)∈C^(k+1) of bounded coefficients independent of n. For these labels define A_w=∑_a w_a A_a and Ã_w=∑ w_a Ã_a, and S_w=A_w A_w^*, S̃_w=Ã_w Ã_w^*. Let R_w(λ)=(S_w+λI)^(-1), R̃_w(λ) similarly, with λ≥1 (may depend on n). Fix r and deterministic matrices D_i with bounded operator norms. Set

    Φ=τ_n[∏_{i=1}^r D_i R_(w_i)(λ_i)],
    Φ̃=τ_n[∏_{i=1}^r D_i R̃_(w_i)(λ_i)].

We prove uniform bounds over these λ_i≥1:

    |EΦ−EΦ̃| + |E|Φ|²−E|Φ̃|²| ≤ C (log n)^C /sqrt(n).        (7)

The proof handles the actual column-by-column hybrid with the same Haar O, not independent columns.

At hybrid stage j, replace the j-th column simultaneously in every labeled feature matrix from h_w/√n to h̃_w/√n, with earlier columns already of reference type and later columns still original. Condition on the sigma-field generated by all Haar columns except j and by all Gaussian columns except j. Once conditioned, all deleted Gram matrices are identical before and after the insertion, all weight matrices are fixed, X is the residual sphere variable as in §2, and the current Gaussian column is independent of it and of the sigma-field. Thus every estimate (5)–(6) holds for the insertion. Denote each deleted resolvent by R_i^0, an operator of norm ≤1 since λ_i≥1. For the insertion of a current column h_i, the rank-one Woodbury identity is

    R_i^new = R_i^0 − (1/n) R_i^0 h_i h_i^* R_i^0 / (1+q_i),
    q_i=h_i^* R_i^0 h_i/n ≥0.

(The same formula holds with h̃_i.) All quantities from deleted resolvents are common to both insertions, even if a label appears more than once. Expand the ordered product of r factors using either the unchanged deleted resolvent or its rank-one correction at each position. The term without any insertion cancels. Every subset with l≥1 corrections contributes to the normalized trace a term of the form

    (±1/n) [ ∏_{u=1}^l (h_(i_u)^* B_u h_(i_(u+1))/n) ]
              /[∏_{u=1}^l(1+q_(i_u))],                     (8)

where i_(l+1)=i_1, the B_u are products of deleted resolvents and deterministic matrices contracted around the trace cycle, and ||B_u||≤C_r. This follows by cyclically tracing the outer products from the l rank-one insertions; in particular there are exactly l normalized bilinear forms and the extra factor 1/n from τ_n. It also covers l=1, when the single bilinear form has the full deterministic/deleted product in its middle.

We spell out the comparison of conditional expectations of each (8). Its numerator and q factors are a fixed finite list of normalized bilinear forms. Each has uniformly bounded conditional moments of every fixed order by (3), and conditional L2 fluctuation bounded by C(log n)^C/sqrt(n) by (6). Each q is real nonnegative, so the reciprocal 1/(1+q) lies in [0,1] and is Lipschitz of constant one in q on its range. Replacing one numerator factor by its conditional mean makes an L1 error at most its conditional L2 fluctuation times the bounded L2 norm of the remaining product, by Cauchy–Schwarz/Hölder; replacing a reciprocal similarly makes the same error, since its change is bounded by the deviation of q. Conditional means of numerator and q are uniformly bounded by (3); means of q remain nonnegative. Telescoping over a fixed number of factors shows that the whole normalized product without 1/n differs in conditional expectation from its evaluation at all conditional means by O((log n)^C/sqrt(n)). For the reference same estimate holds. Those two sets of conditional means differ by O(q^(-1/2)+η) by (5). Telescoping the deterministic factors at the means (bounded and with Lipschitz reciprocal) gives a difference of the same order. Thus conditional expectation of the actual and reference contribution (8) differs by at most

    (C/n)[ (log n)^C/sqrt(n) + q^(-1/2)+η ].

The conditional estimates allow arbitrary dependence of the deleted matrices and Π. Unconditionally Eη=O(sqrt(log n/n)) and q≥c_*n. Summing a fixed 2^r terms and telescoping m=O(n) replacements proves the first part of (7).

For the second moments, write at one hybrid step Φ^new=D+δ, where D is the common normalized trace of the product of deleted resolvents and δ the total insertion increment. The deterministic bounds |D|≤C and |δ|≤C/n hold: each difference between an inserted and a deleted resolvent has rank at most one and norm at most two, and telescoping the r products through these differences bounds the normalized trace by C/n using the trace/nuclear norm inequality. Therefore |D+δ|²=|D|²+2Re(overline(D)δ)+|δ|². The first term cancels between the two insertions. The conditional mean difference for the second has just been bounded, since D is measurable in the conditioning sigma-field. The final term differs by at most C/n² deterministically. Summing the m steps establishes the second bound in (7). This argument does not assume conditional or unconditional concentration of the original whole matrix separately.

## 5. L1 resolvent comparison and endpoint operator-norm estimates

### 5.1 Reference concentration

Uniformly for λ_i≥1, the reference trace Φ̃ has variance O(n^-2). To see this, consider a product of r resolvents as a function of all labeled matrices A_w. For S=A A^*, R=(S+λI)^(-1), a differential dR=−R(dA A^*+A dA^*)R. The operator norms satisfy ||R||≤1 and ||RA||≤1/(2sqrt(λ))≤1/2 by the singular value formula. Differentiate one normalized trace term, cyclically placing the remaining bounded factors into a matrix M with ||M||≤C. The trace inequalities for the differential, e.g. ||A^* R M R||_F≤C sqrt(n), imply that the gradient in the real/imaginary feature matrix entries has Frobenius norm at most C/sqrt(n). This bound is global, independent of A and every λ≥1. Integrating along line segments proves the same global Lipschitz bound for the trace (as real and imaginary parts).

The reference labeled matrices are fixed linear combinations of O and the jointly Gaussian residuals divided by sqrt(n). Realize their singular covariance by a fixed covariance square root. The trace is then C/sqrt(n)-Lipschitz in the underlying Haar matrix (first m columns of Haar SO(n)), and C/n-Lipschitz in the independent standard real Gaussian entry vector. Conditional on Haar O, Gaussian Lipschitz concentration or Gaussian Poincaré gives variance O(n^-2). The Gaussian-averaged function of O still has Lipschitz constant C/sqrt(n), and Meckes's Haar concentration (quoted §2.3; integrate the two-sided tail) gives O(n^-2) variance. The law of total variance, applied to real and imaginary parts, proves the assertion.

Let μ_n=EΦ̃ (which may depend on n and the deterministic weights; no limiting mean is needed). The bounds (7) and |μ_n|≤C imply

    E|Φ−μ_n|² ≤ E|Φ̃−μ_n|²+C(log n)^C/sqrt(n).
    
Indeed expand both squared norms and use (7) for first and second moments. Consequently the triangle inequality and Cauchy–Schwarz, on the actual shared probability space of the Haar and Gaussian reference, yield the uniform L1 comparison

    E|Φ−Φ̃| ≤ C (log n)^C n^(-1/4)                              (9)

for every fixed ordered resolvent product with bounded deterministic factors, even for λ_i≥1 depending on n. This rate is sufficient for extraction of ordered polynomial trace moments. It is not an individual-entry or anisotropic comparison.

### 5.2 Original feature norm by clipping and full Haar concentration

For every fixed p≥1 and every polynomial label f (with E f(g)=0), we prove E||A||^p≤C_p (1+log n)^C_p, with the analogous bound for the reference. The clipping argument uses full Haar group concentration, so it does not require the odd conditional centering in the source's Lemma B.13.

Let d be the maximum polynomial degree; put M_n=C_0 sqrt(log n), with C_0 chosen sufficiently large depending on p,d. Define f_clip(x)=f(clip(x,−M_n,M_n)). It has Lipschitz constant L_n≤C(1+M_n^d), sufficient for our bounds. For actual Haar frame entries V_ij=√n O_ij, each marginal is √n times a coordinate of the uniform unit sphere in R^n and is uniformly sub-Gaussian. Therefore the probability that clipping changes any of the nm entries is at most C n² exp(−b M_n²), which can be made O(n^-A) for any prescribed A by taking C_0 large enough.

The exact centered sphere marginal expectation satisfies |E f(V_ij)|=O(1/n). For odd monomials it is zero; for x^(2r) it follows from

    E V_ij^(2r) = (2r−1)!! ∏_{l=0}^{r−1} n/(n+2l),

whose difference from the Gaussian moment is O(1/n) for fixed r. By the sub-Gaussian marginal tail, clipping changes this expectation by O(n^-A) for arbitrarily large A if C_0 is chosen suitably (polynomial growth of f is absorbed by the Gaussian tail). Thus the deterministic mean matrix E[n^-1/2 f_clip(V)] has every entry O(n^-3/2) and operator norm O(n^-1/2) since m=O(n).

For deterministic real unit u∈R^n,v∈R^m the function
u^T n^-1/2 f_clip(√n O)v is L_n-Lipschitz in the Hilbert–Schmidt norm of O, by the entrywise Lipschitz estimate and contraction of a bilinear form by the Frobenius norm. Use Haar SO(n) concentration around its mean, as in §2.3. For 1/4 nets of both real unit spheres, cardinalities ≤9^n and ≤9^m, the norm of the centered clipped matrix is at most twice the maximum absolute bilinear form on the nets (standard net approximation via two applications of the triangle inequality). A union bound gives tail at most C exp(Cn−bn t²/L_n²) for large t, and hence the operator-norm p-th moment of the centered clipped matrix is O_p(L_n^p) by tail integration. Combined with its vanishing mean, the same bound holds for the clipped matrix.

The unclipped matrix agrees on the no-clipping event. Globally each |V_ij|≤√n deterministically, so its operator norm is at most its Frobenius norm ≤C n^[(d+1)/2] for a crude polynomial bound. Choosing A sufficiently large absorbs its p-th moment on the clipping event. Thus the claimed polylog moment bound follows. Fixed complex linear combinations of labels inherit this bound by triangle inequalities. For the Gaussian reference, ||O||=1 and the jointly Gaussian matrices have marginal independent entries (covariance may vanish); a Gaussian net estimate gives uniform moments of ||G_a/√n||, so the reference norms even have bounded fixed moments. These estimates establish that every fixed moment of ||S_w|| and ||S̃_w|| is at most a fixed power of log n (since ||AA^*||=||A||²).

## 6. Recover the complete ordered joint Gram comparison

We now transfer (9) into the full source-style polynomial statement, including cross Grams with different labels. First consider an ordered product of the Hermitian PSD matrices S_(w_i), with bounded deterministic matrices D_i interposed.

For λ≥1, define the bounded resolvent expression U_w(λ)=λ(I−λ R_w(λ)). Spectral calculus of the PSD S_w gives

    ||U_w||≤||S_w||,       ||S_w−U_w||≤||S_w||²/λ,

because S−λS(S+λI)^(-1)=S²(S+λI)^(-1). Therefore by telescoping the ordered product and using the operator-norm moment estimates of §5.2 and Hölder, the expected absolute normalized trace error on replacing every S by U at a common λ is at most C(log n)^C/λ, for some fixed exponent C depending on the word and the polynomials. The same holds for the reference. Choose λ=λ_n as a fixed sufficiently large power of log n (taking log n≥1). Both approximation errors tend to zero.

Expand the ordered product of U factors into at most 2^r terms. Each is a trace of a product of deterministic factors and resolvents R_i(λ_n) (identity terms merely remove a resolvent and combine adjacent deterministic factors), with scalar coefficient bounded by λ_n^(2r). The resolvent comparison (9) is uniform for λ_i≥1, so summing these terms yields a difference in L1 bounded by C λ_n^(2r)(log n)^C n^(-1/4)→0. Thus every ordered PSD Gram-product trace of the fixed combination labels w has the reference comparison in L1.

Finally use complex polarization to express arbitrary real-feature cross Grams:

    A_a A_b^T =
          [S_(e_a+e_b)−S_(e_a−e_b)
          + i S_(e_a+i e_b)−i S_(e_a−i e_b)]/4.

This identity holds also a=b (the imaginary cross terms vanish and the first difference is 4 A_a A_a^T). It follows by expanding the four Hermitian products, using that the original A_a are real. The same identity holds with tildes. Each fixed product in (1) is now a finite linear combination of PSD Gram words of the type just compared. The triangle inequality proves Theorem 1 with the exact same order and weights as requested. No assumption about simultaneous diagonalization or convergence of the weights is made.

## 7. Consequences for free Gram matrices and principal angles

For distinct nonzero rescaled Hermite degrees ℓ≥2, their Gaussian means and linear Hermite coefficients vanish, and K is diagonal positive by Hermite orthogonality. Hence Ã_a=G_a/√n for a≥1 are mutually independent real Gaussian matrices of the corresponding variances, independent of O. Their Gram matrices have the classical Marchenko–Pastur limits, and their joint normalized trace law is asymptotically free, jointly with the independent Haar rank-m projection OO^T, by the standard orthogonal-invariance/asymptotic-freeness theorem (Collins–Śniady 2006, as used directly in the source's §4.2 and Appendix B.4). Theorem 1 transfers these normalized joint polynomial trace moments, in probability, to the original transformed frames. This includes ℓ=2, whose exact linear constraint is not visible in this normalized moment law.

For projections we need the full ranks and a small-eigenvalue argument. Fix any nonconstant polynomial f. For all large n, f(√n)≠f(0), since f is a fixed nonconstant polynomial. At the particular real Stiefel frame whose columns are the first m coordinate vectors, the unnormalized f(√n O) has columns f(0)1_n+[f(√n)−f(0)]e_j. They are linearly independent: if f(0)≠0, any row outside the first m (which exists since m<n) forces the sum of coefficients to be zero in a linear dependence, and then the diagonal contribution forces every coefficient to vanish. If f(0)=0 the conclusion is immediate from the nonzero diagonal terms. Thus some m×m minor is a nonzero real analytic function on the connected Stiefel manifold (the image of the connected SO(n), since m<n); its zero set has Haar measure zero by the standard local analytic zero-set property. This proves full column rank almost surely, now also for even polynomials.

Let P_a be the orthogonal projection onto ran(A_a), for a=0,…,k. It has rank m almost surely for all large n. For a≥1 let S_a=A_a A_a^T and define its regularized projection P_a(λ)=S_a(S_a+λI)^(-1), 0≤P_a(λ)≤P_a≤I. Then

    τ_n(P_a−P_a(λ))=m/n−1+λ τ_n[(S_a+λI)^(-1)].             (10)

For each fixed λ>0 the bounded-resolvent comparison in §§4–5 applies (constants can depend on λ>0; the proofs with fixed λ≥1 are unchanged with operator bounds 1/λ and derivative constants depending on λ), so the right hand side converges in probability to its reference value. Alternatively (1) and the ordinary weak moment method for the one-matrix Marchenko–Pastur law give the same result since x↦(x+λ)^(-1) is bounded continuous on [0,∞) and the limiting MP law is compactly supported. As λ↓0, the reference value tends to zero: the limit has mass 1−c at zero and continuous part of mass c supported on strictly positive eigenvalues (indeed the aspect ratio c<1 gives a positive nonzero edge). The same trace difference control applies to the reference projection. For the untransformed label 0 the projection is O O^T outright, and its regularization is (1+λ)^(-1) O O^T.

For any fixed ordered word in projections, bounded all by one, replacing an occurrence P_a by P_a(λ) changes its normalized trace by at most τ_n(P_a−P_a(λ)) by positivity of this difference and trace-norm duality. Telescoping each occurrence and then letting λ↓0 after n→∞ controls the approximation in probability. Products of P_a(λ)=I−λR_a(λ) compare with the reference by expansion and the fixed λ>0 resolvent comparison. Hence all fixed mixed normalized projection trace moments agree asymptotically with the independent Haar rank-m projections on the reference side. The latter are independent because each Gaussian matrix has rotationally invariant independent columns and is independent of O and the other Gaussian matrices.

For two distinct spaces, the squared principal cosines are the eigenvalues of P_a P_b P_a on ran(P_a), counting multiplicity. Their ℓ-th empirical moment equals τ_n[(P_aP_bP_a)^ℓ]/(m/n), for ℓ≥1; both projected spaces have dimension m. The reference mixed moment limits are those of two independent uniform subspaces, the law (2) (Collins 2005 §3.1, and Aubrun 2021 Corollary 3.2, explicitly cited in source §4.2–4.3). Since all empirical eigenvalues lie in [0,1], moment convergence implies weak convergence in probability by polynomial approximation of continuous functions on that interval. At c=1/2 the formula becomes the arcsine squared-cosine density 1/[π sqrt(x(1−x))], which transforms to the uniform angle law 2/π on [0,π/2]. This completes Theorem 2.

## 8. Why the parity-free conclusion is specifically at normalized trace scale

The trace-norm condition is substantive and cannot generally be replaced by the odd-polynomial operator-norm comparator. For f(x)=H₂(x)=x²−1 and A=n^(-1/2)H₂(√n O), each column has sum

    ∑_{i=1}^n [(√n O_ij)²−1] = n||O_:j||²−n = 0.

Therefore A^T 1_n=0 identically and A A^T annihilates the constant unit vector u=1_n/√n. Its reference is covariance-matched independent Gaussian with entry variance E H₂(g)²=2 before n^(-1/2) normalization, so u^T Ã Ã^T u→2c in probability, from a chi-square law of m independent scalar products. In fact for any fixed λ>0, u^T (A A^T+λI)^(-1)u=1/λ exactly, while the reference directional resolvent has a different limit. Indeed by independent uniform orientations Gaussian Gram directional resolvent approaches its normalized trace (variance O(1/n) conditionally on its eigenvalues by the uniform sphere second/fourth moments), and its Marchenko–Pastur limiting normalized trace is strictly less than 1/λ because c>0 of its spectral mass is positive.

This provides a direct obstruction to simply removing parity from the source's anisotropic covariance hypotheses. The parity-free result here is deliberately about normalized traces, ordered moments, and empirical principal angles; it allows such exact finite-codimension differences and does not claim every deterministic directional statistic is universal.

## 9. Primary-source and priority scope

Theorem 4.1/Corollaries 4.2–4.3 of Young–Montúfar–Sonthalia arXiv:2612.49118v1 contain the stated odd-polynomial conclusions and define the Gaussian surrogate. Their Lemma B.5 residual-sphere conditioning, B.8 covariance formulas, B.11–B.13 concentration, and Appendix B.3 ordered trace transfer are direct antecedents; their conditional replacement/Schur–Woodbury method is credited. The present proof uses normalized nuclear covariance matching, direct products-of-resolvents and a global Haar clipping estimate to give the precise extension to all Gaussian-centered polynomials. The same authors' *One-step feature learning in two-layer networks: Polynomial features*, arXiv:2612.15423, supplies standard generalized Hermite identities and is cited by the source; no new claim about those identities is made. The Haar norm concentration used here is classical and directly follows from E. Meckes, *The Random Matrix Theory of the Classical Compact Groups*, Cambridge 2019, author PDF Theorems 5.16–5.17 at p. 159 (log-Sobolev constants and concentration for Hilbert–Schmidt Lipschitz functions of SO(n)). Gaussian and spherical Poincaré, Marchenko–Pastur, ordinary orthogonal asymptotic freeness, and the independent-subspace angle law are known antecedents.

The exact live own repository source ID returned zero, and the 14,045-entry WRS register and targeted current (rolling 90 days) and historical searches on nonlinear Haar frames, even Hermite images and ordered joint Gaussian comparison located no matching all-centered-polynomial Stiefel-frame theorem. Other nonlinear random-matrix models are cited and distinguished in the source’s §4.3: R. Speicher and A. Wendel, arXiv:2412.06943v1, Theorem 14, treat correlated symmetric orthogonally invariant matrices with a joint GOE equivalent, not a rectangular Haar frame; I. Dabo and C. Male, arXiv:2409.13433v1, Theorem 3.1, treat odd-polynomial families of profiled Pennington–Worah matrices from products of independent-entry matrices. The direct current arXiv records for both remain v1. The source’s own earlier arXiv:2612.15423v1 concerns one-step trained neural features under Gaussian inputs, not this Haar-frame model. We do not assert first novelty of Gaussian comparison, nonlinear random-matrix laws, entrywise polynomial moments, free projections or of Haar concentration. The claim is this particular extension of the shared rectangular Haar-frame theorem, and the resulting empirical higher-even/odd Hermite projection law, subject to independent audit.
