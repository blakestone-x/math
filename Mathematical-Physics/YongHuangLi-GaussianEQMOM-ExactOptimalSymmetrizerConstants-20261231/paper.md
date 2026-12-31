# Exact leading conditioning constants for the Gaussian EQMOM singular limit

## Abstract

This note sharpens the inverse-width order laws for Gaussian extended quadrature method of moments (EQMOM) established in our companion. A cluster limit for arbitrary real companion matrices reduces the best positive symmetrizer's leading Euclidean condition number to an exact finite-dimensional positive-weight optimization. For one dominant cluster the answer is explicit in the limiting monomial and Lagrange coefficient vectors. It yields the full leading coefficient of the EQMOM cubic crossover, the subsequent intermediate-scale coefficient, and the exact worst-case constant over bounded quadrature nodes. For multiple separated double clusters the leading constant is given by a small semidefinite program. The standard heat representation of Huang–Li–Yong (2020), and the antecedent gap-order principle of Tsai (2016) and Mangoubi–Vishnoi (2023), are used via the companion. We do not claim first general Vandermonde conditioning or optimal diagonal scaling, only the explicit fixed-size singular-cluster and EQMOM constants.

## 1. General scaled cluster theorem

For d≥2 let A_ε be a real d×d companion matrix with superdiagonal ones, d distinct real eigenvalues λ_i(ε), and eigenvectors v_i=(1,λ_i,...,λ_i^{d−1})^T. Let V have these eigenvectors as columns and ℓ_i^T be the rows of V^{-1}, i.e. the coefficient vectors of the Lagrange polynomials in increasing powers. Write K(A)=inf κ_2(S), the infimum over real symmetric S>0 satisfying SA=A^T S, as in the companion. This is a raw-coordinate condition number.

Let γ=γ(ε)>0 tend to zero. Assume all eigenvalues remain bounded, and a nonempty active subset I is partitioned into finitely many nonempty groups I_j, j=1,...,J, with

    v_i → v_j,  γ ℓ_i → α_i b_j   for i∈I_j,

where each v_j,b_j is nonzero and α_i is a nonzero real number. For i outside I assume γℓ_i→0. Define a_j=∑_{i∈I_j}|α_i|>0. Then

    lim_{ε→0} γ² K(A_ε)
      = min_{s_j>0} λ_max(∑_j s_j v_j v_j^T)
                    λ_max(∑_j (a_j²/s_j) b_j b_j^T).              (1)

The minimum exists modulo common multiplication of all s_j by the same positive scalar. It is positive and finite. It equals the value of the explicit semidefinite optimization

    minimize t
    subject to  ∑ s_j v_j v_j^T ≼ I_d,
                ∑ r_j b_j b_j^T ≼ t I_d,
                [s_j  a_j; a_j  r_j] ≽ 0  for each j.             (2)

In particular, for a single active group (1) is the exact scalar

    ||v_1||² ||b_1||² a_1².                                      (3)

For a polynomial family having centers a_j^0 and multiplicities m_j, suppose its eigenvalues in each cluster have expansions λ_{jk}=a_j^0+ε z_{jk}+o(ε), where z_{jk} are distinct within that cluster, and different centers are distinct. Let m=max_j m_j≥2, P_0(z)=∏_j(z−a_j^0)^{m_j}, R_j(z)=P_0(z)/(z−a_j^0)^{m_j}. Then (1) applies with γ=ε^{m−1}, active exactly the clusters of multiplicity m, and

    v_j=(1,a_j^0,...,(a_j^0)^{d−1})^T,
    b_j=coeff[P_0(z)/(z−a_j^0)],
    α_{jk}=1/[R_j(a_j^0) ∏_{l≠k}(z_{jk}−z_{jl})].                (4)

Here and below coeff always means the Euclidean coefficient vector in increasing powers. Formula (2) thus gives the leading optimal symmetrizer constant even when several maximal clusters coexist, without assuming their subspaces are orthogonal.

### Proof

The identity A V=V diag(λ_i) gives V^T S V commuting with a real diagonal matrix with distinct diagonal entries, so every positive symmetrizer has form V^{−T} D V^{-1} with D positive diagonal. Put w_i=D_{ii}^{−1}>0. Then

    K(A)= inf_{w_i>0} λ_max(∑_i w_i v_i v_i^T)
                        λ_max(∑_i w_i^{−1} ℓ_i ℓ_i^T).          (5)

Indeed the right side equals the square of the Euclidean condition number of V diag(√w_i), and S=(V diag(√w_i))^{−T}(V diag(√w_i))^{−1}. Thus (5) optimizes over all possible symmetrizers, not merely a chosen eigenvector normalization.

For a collection of finitely many nonzero vectors u_i^0 with u_i(ε)→u_i^0, uniformly for all positive weights t_i one has

    λ_max(∑ t_i u_i(ε)u_i(ε)^T)
      = (1+o(1)) λ_max(∑ t_i u_i^0 (u_i^0)^T).                  (6)

To see uniformity, the operator difference is bounded by o(1)∑t_i, whereas the limiting positive operator has largest eigenvalue at least its trace divided by d, which is at least c∑t_i for a fixed c>0. The usual variational bound on largest eigenvalues then proves (6).

For any choice of positive w_i restrict both sums in (5) to active indices, giving lower bounds. Apply (6) with v_i and with γℓ_i, respectively. The resulting asymptotic lower bound for γ² times (5) is, uniformly over all w_i,

    (1−o(1)) λ_max(∑_j s_j v_j v_j^T)
                λ_max(∑_j q_j b_j b_j^T),
    s_j=∑_{i∈I_j} w_i,  q_j=∑_{i∈I_j} α_i²/w_i.

Cauchy–Schwarz gives s_j q_j≥a_j², with equality at weights w_i=s_j |α_i|/a_j. Thus the right side is at least (1−o(1)) times the infimum in (1). For the upper bound, choose any fixed positive s_j, use these equality weights in the active groups, and for any remaining index choose w_i=γ||ℓ_i||. The latter is positive because V is invertible, and tends to zero by assumption. Since v_i remain bounded, its contribution to the numerator vanishes; its contribution to the denominator after multiplying by γ² equals a positive rank-one matrix of operator norm γ²||ℓ_i||²/w_i=γ||ℓ_i||→0. This proves the matching upper bound for each s_j and hence (1).

By homogeneity restrict the infimum to ∑s_j=1. The first largest eigenvalue is at least c_1>0 uniformly, by the trace lower bound and min_j||v_j||>0. If any s_j→0 the second eigenvalue is at least a_j²||b_j||²/s_j→∞. Thus the continuous objective attains its finite positive minimum in the simplex interior. Equation (2) follows since all 2×2 constraints are precisely s_j>0 and r_j≥a_j²/s_j (a_j>0); for each feasible s_j take minimal r_j. Scale all s_j by a common positive factor to make the first largest eigenvalue exactly one, and scale all r_j reciprocally. The product in (1) is homogeneous of degree zero and this normalization converts it to the objective t in (2). Conversely any feasible choice has product at most t after taking minimal r_j, so the minimum values coincide.

Finally ℓ_{jk}=coeff[P_ε(z)/(z−λ_{jk})]/P_ε'(λ_{jk}). The numerator tends to b_j, while the derivative at the eigenvalue has asymptotic

    P_ε'(λ_{jk}) ∼ ε^{m_j−1} R_j(a_j^0)
                    ∏_{l≠k}(z_{jk}−z_{jl}).

This follows by multiplying intra- and inter-cluster root distances with their signs. Multiplying ℓ by γ gives exactly (4) for maximal clusters, and zero for all others. This proves the general theorem.

## 2. Fixed-node cubic coefficient and separated double-cluster constant

Return to the EQMOM polynomial of Huang–Li–Yong:

    C_σ=H_{σ²}[(z−c) Q(z)^2],
    Q(z)=∏_{i=1}^N(z−u_i),
    c=(∑ w_i Q'(u_i)^2 u_i)/(∑ w_i Q'(u_i)^2),

with fixed distinct nodes and positive (possibly varying) weights. Define v(u)=(1,u,...,u^{d−1})^T and, for a node u=u_j,

    R_u(z)=∏_{i≠j}(z−u_i)^2,
    B_u=||v(u)||² ||coeff[(z−u)^2 R_u(z)]||² / R_u(u)².         (7)

This constant is finite and strictly positive.

**Theorem 2.** If c=u+σ ξ_σ with ξ_σ→ξ∈R, then

    lim_{σ→0} σ⁴ K(A) = B_u [2(1−z_2(ξ)^2)/(3+z_2(ξ)^4)]²,    (8)

where z_2(ξ) is the middle root of z³−ξ z²−3z+ξ. Equivalently z_2 is the unique root in (−1,1), determined by

    ξ=(3z_2−z_2³)/(1−z_2²).

The corresponding difference between c and the node is allowed to change sign. The asymptotic (8), with ξ replaced by ξ_σ, holds uniformly for bounded ξ_σ when the node is fixed. In particular at exact coincidence σ⁴ K(A)→4 B_u/9.

If Δ=|c−u|→0 but Δ/σ→∞, then

    lim_{σ→0} σ² Δ² K(A)=B_u.                                    (9)

If c is fixed and distinct from all nodes, the leading σ² K(A) constant is given exactly by (1)–(2) with J=N and, for each node u_j,

    v_j=v(u_j), b_j=coeff[(z−c)Q(z)^2/(z−u_j)],
    a_j=1/(|u_j−c| Q'(u_j)^2).

The formulas remain valid for c varying to a fixed limit distinct from all nodes, using that limit in the displayed coefficients.

### Proof

The companion establishes that in the first regime the three local eigenvalues are u+σ z_k(ξ_σ)+O(σ²) uniformly for bounded ξ_σ, and the other clusters are separated doubles. At a fixed ξ, the only active group in (4) has size 3, b_j=coeff[(z−u)^2 R_u(z)], and α_k=1/[R_u(u) P_ξ'(z_k)], where P_ξ is the displayed cubic. Thus (3) gives B_u(∑_k 1/|P_ξ'(z_k)|)^2. For a monic cubic with three distinct real roots, the signs of the derivatives are +,−,+; the sum of their reciprocals is zero by the leading coefficient of the sum of the three Lagrange interpolation polynomials of the constant one. It follows that the sum of the absolute reciprocals is 2/|P_ξ'(z_2)|. The values at −1 and +1 are +2 and −2 respectively, and the roots are distinct real by the heat-gap lemma. There is a root in each interval (−∞,−1), (−1,1), (1,∞), hence the middle root is uniquely in (−1,1). Solving for ξ and substituting gives

    P_ξ'(z_2)=−(3+z_2^4)/(1−z_2²)<0.

This proves (8), including the ξ=0 value. Uniformity over bounded ξ_σ follows by subsequences: if the error in (8) failed to go to zero uniformly there would be a sequence with ξ_σ bounded and error bounded away from zero, with a subsequence converging to ξ, contradicting the just-proved limit and continuity of the middle simple root.

In the second regime the companion proves two eigenvalues u±σ(1+o(1)) and one extra root c+o(Δ), with the other double clusters near the other fixed nodes. The derivative magnitudes at the first two roots are ∼2 R_u(u) σΔ; the derivative magnitude at the extra root is ∼R_u(u) Δ². The others have order σ. Choose γ=σΔ. Since Δ/σ→∞ and Δ→0, only the first two rows γℓ_i have nonzero limiting scale. Their numerators both tend to coeff[(z−u)^2 R_u(z)], and the absolute reciprocals of scaled derivative limits are each 1/[2 R_u(u)]. The signs may vary with c−u; after selecting a subsequence with fixed sign, (3) proves (9). The coefficient is the same for both signs and therefore the full limit follows. This matches (8) at |ξ|→∞: from ξ=(3z_2−z_2³)/(1−z_2²) and |z_2|→1, the factor 2(1−z_2²)/(3+z_2^4) has asymptotic 1/|ξ|.

In the separated case the active clusters are exactly the double roots with z_{jk}=−1,1. Here R_j(u_j)=(u_j−c)Q'(u_j)^2, and each derivative product contributes a factor of magnitude 2; hence their absolute sum is the claimed a_j. Formula (4) now proves the remaining assertion.

## 3. Exact worst-case constant over bounded nodes

Let N≥1, d=2N+1, and R>0. For the degree d probabilists' Hermite roots h_1<...<h_d put

    A_d=∑_{i=1}^d 1/|He_d'(h_i)|,
    D_d(R)=(∑_{k=0}^{d−1} R^{2k})
            (∑_{k=0}^{d−1} binom(d−1,k)^2 R^{2k}) A_d².

**Theorem 3.** The optimal worst-case raw-coordinate symmetrizer constant over all distinct nodes in [−R,R] and all positive weights is exactly

    lim_{σ→0} σ^(4N) sup_{|u_i|≤R, u_i distinct, w_i>0} K(A)
         = D_d(R).                                               (10)

It is realized asymptotically by u_i=R−σ² a_i with fixed distinct nonnegative a_i and any fixed positive weights. Moreover, any sequence asymptotically attaining the right-hand side must have its initial node diameter divided by σ tending to zero and its common limiting location approaching one of the endpoints ±R, in the sense that the distance of every node from the set {−R,R} tends to zero. Different subsequences may choose different endpoints.

### Proof

The companion already proves uniform upper bounds and indexed Hermite gap bounds; we refine the leading coefficient. Consider any sequence σ→0 with bounded nodes and positive weights. Let W=max_i λ_i−min_i λ_i be the heat-evolved root diameter. If along a subsequence W/σ→∞, for each root one of the two extremes is at distance at least W/2. Every remaining factor in the derivative product has magnitude at least σ δ_d by the indexed gap lower bound. Thus

    σ^(d−1) max_i 1/|C_σ'(λ_i)| ≤ C_d σ/W →0.

The two-sided estimate in the companion then gives σ^(2(d−1)) K(A)→0 along that subsequence.

Otherwise we may restrict to a subsequence where W/σ stays bounded. The heat-flow root mean equals the initial mean, which lies in [−R,R]; take a further subsequence with mean µ_σ→a∈[−R,R]. Then write λ_i=µ_σ+σ y_i(σ). The centered y_i remain bounded, so take another subsequence with y_i→y_i^0. The limits are distinct, and all their indexed consecutive gaps are at least the corresponding Hermite gaps. Set γ=σ^(d−1). The inverse Vandermonde numerator for each row tends to coeff[(z−a)^{d−1}]; its scaled denominator is ∏_{j≠i}(y_i^0−y_j^0). Every row is active in a single group whose common column direction is v(a). Formula (3) gives

    lim σ^(2(d−1)) K(A)
       = ||v(a)||² ||coeff[(z−a)^{d−1}]||²
         [∑_i 1/∏_{j≠i}|y_i^0−y_j^0|]².

Because corresponding consecutive gaps are ordered, every pairwise distance is at least the corresponding Hermite pairwise distance; each reciprocal product is therefore bounded above by 1/|He_d'(h_i)|. Moreover the squared column norm and squared binomial coefficient-vector norm are each strictly increasing in |a|≥0 (d≥2), so their product is bounded above by the same product at R, exactly the first two factors of D_d(R). Both possible diameter regimes prove the upper bound on every sequence, hence the upper bound on the supremum limsup (select approximate maximizers at each σ if necessary).

For the lower bound, choose the stated positive weights and inward coalescing nodes. The barycenter c has form R−σ² a_c by homogeneity. Translating the entire initial polynomial by R and scaling by σ, then applying H_1, yields a polynomial tending coefficientwise to He_d: the normalized initial roots are all −σ a_i (repeated twice) and −σ a_c. The heat-evolved scaled roots tend to the corresponding Hermite roots, with mean tending to R in the original coordinate. Applying the same single-group formula gives equality in the limit. This establishes (10).

For the necessity assertion, any subsequence asymptotically attaining D_d(R)>0 must have W/σ bounded: otherwise a subsequence diverging contradicts the zero bound. Any further limit of the heat-scaled vectors and means as above must attain both factors of the sharp upper bound. Strict increase in |a| forces |a|=R. Equality in the reciprocal-product sum requires every indexed gap of the y_i^0 to equal its Hermite gap. Indeed if any indexed interval has strictly larger gap, for any i there is a j across that interval, so its derivative product is strictly larger than the Hermite product, making its reciprocal strictly smaller. Because the scaled y_i are centered, the limiting vector is therefore exactly the centered Hermite vector. The standard second-moment heat identity on centered roots gives

    ∑_i (λ_i−µ_σ)² / σ²
      = ∑_i (initial root_i−µ_σ)² / σ² + d(d−1).

The Hermite roots have sum of squares d(d−1), using this identity starting from the all-zero polynomial at time 1. It follows that the scaled initial variance tends to zero on every maximizing subsequence. Since every quadrature node occurs twice among the initial roots and c once, the node diameter divided by σ tends to zero. Also the node mean stays within o(σ) of a center arbitrarily near ±R. The necessity statement follows without requiring a fixed sign of the endpoint.

## 4. Prior and assumptions

The primary sources are Wen-An Yong (arXiv:2612.48420v1, §5.3), Huang–Li–Yong (arXiv:1812.08320, Eqs.4.4–4.5 and Lemma4.5, SIAM J. Appl. Math. 80 (2020), DOI10.1137/18M1231845), and our companion *Sharp raw-moment conditioning crossover for Gaussian EQMOM via ordered polynomial heat gaps*. The known ordered-gap dynamics of Tsai (2016), arXiv:1405.6692, Lemma3.7, and Mangoubi–Vishnoi (PMLR195, 2023), Lemma3, are credited in the companion. General matrix equilibration, optimal eigenvector scaling and conditioning of Vandermonde matrices have extensive precedents, including Gautschi, *Optimally conditioned Vandermonde matrices* (Numer. Math. 24 (1975) 1–12), and Batenkov, Diederichs, Goldman and Yomdin, *The spectral properties of Vandermonde matrices with clustered nodes* (Linear Algebra Appl. 609 (2021), 37–72), concerning clustered unit-circle nodes and singular values. Our scope is the exact optimal positive symmetrizer leading coefficient in fixed-dimensional raw monomial coordinates as the eigenvalue nodes coalesce, and the explicit Gaussian EQMOM constants (8)–(10), not first Vandermonde ill-conditioning, a uniform variable-dimension result or first optimal diagonal scaling. No claim is made about relaxation source damping or singular coordinate renormalization.
