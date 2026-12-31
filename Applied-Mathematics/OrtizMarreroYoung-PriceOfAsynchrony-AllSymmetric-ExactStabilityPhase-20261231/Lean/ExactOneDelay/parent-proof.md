# Sharp fixed-delay spectral stability on the whole real symmetric spectral interval

Companion to the positive semidefinite result in /tmp/geometry-async-spd/freeze.md (15864B, SHA7a64e75e21df1214a19ff0774f471a71888a94bc42eb0569943ee675be3a0628). Source Ortiz Marrero–Young Open Problem 6.1 in Aksoy et al. Seven open problems in applied combinatorics, arXiv:2303.11464v1 §6 pp31–32, https://arxiv.org/pdf/2303.11464. The unrestricted negative answer is already explicitly achieved by TrureTuring, https://www.trureturing.org/research/aksoy-et-al-2023-asynchronous-iteration-spectral-radius-refutation/ ; no first unrestricted claim. The prior companion proves the exact k=1 and k≥2 bounds for 0≤a<b<1, including fixed-condition-number positive definite examples. This note extends both conclusions to every real symmetric stable spectral interval −1<a<b<1, with exact one-delay stability phase including the new indefinitely signed sector.

## Theorem

Let M be real symmetric with a I≤M≤b I, where −1<a<b<1, partitioned into ℓ≥1 arbitrary nonempty coordinate blocks. The source delay convention is δ_ii=0 and δ_ij∈{1,...,k} for i≠j, fixed in time, and all blocks update every step. Let M(δ) denote its history companion.

(i) For k=1 and ℓ≥2, set d_ℓ=a+(b−a)/ℓ. Then the exact maximum over such M for every fixed block partition is
    Q_ℓ(a,b)=(|d_ℓ|+sqrt(d_ℓ²+4(b−d_ℓ)))/2.
It is attained by the rank-one example M=aI+(b−a)u u^T with real unit vector u having equal squared block masses 1/ℓ. In particular every such M has delayed spectral radius strictly below one if and only if
    d_ℓ>(b−1)/2.
At equality the worst radius is exactly one, and below it the rank-one example is unstable. For ℓ=1 the exact maximum is max(|a|,|b|) with no remote delays.
 
(ii) In the source's norm parametrization for symmetric matrices, 0<λ<1, taking a=−λ, b=λ gives exact worst radius at k=1 among matrices of synchronous spectral radius λ. For ℓ≥2, define d_ℓ=−λ+2λ/ℓ. The formula in (i) applies. The exact robust-stability criterion for fixed ℓ≥2 is
    λ<ℓ/(3ℓ−4).
In particular ℓ=2 is stable for every λ<1, and for every fixed λ>1/3 there are arbitrarily large scalar-block examples whose synchronous norm remains λ but whose delayed radius exceeds one. For λ≤1/3 every finite block partition is stable, while a strict dimension-independent bound below one exists exactly when λ<1/3. At λ=1/3 the worst finite-block radii tend to one. Thus the exact single-positive-delay symmetric threshold is 1/3 when the block count is unrestricted, in this precise sense. No claim about nonnormal matrices.

(iii) For every fixed k≥2 the maximum R_n(a,b,k) over all n-dimensional symmetric matrices with this spectral interval, all block partitions and indicated delays satisfies
    lim_(n→∞) R_n(a,b,k)/n^(1/4)=sqrt(b−a)/2.
As in the positive semidefinite companion, the same limit holds when both spectral endpoints are attained, and even under scalar blocks and reciprocal delays taking only one or two. Thus in the norm parametrization a=−λ,b=λ the coefficient is sqrt(λ/2). This is the same sharp dimension law, now for the whole symmetric class and not just positive contractions. The positive semidefinite result was already in the companion.

## Exact proof of the single-delay classification

The history eigenvector calculation is unchanged: for z≠0 and eigenvector v≠0 in the current-time coordinates the remaining histories are z^−j v. In particular, for k=1, after normalizing ||v||=1 and taking a Hermitian inner product, any eigenvalue z satisfies
    z²=d z+(m−d),                  (1)
where m=v* M v and d=v* D v are real in [a,b] and D is the diagonal-block part of M. The positive semidefinite Gram estimates of the companion apply *without* a≥0, because M−aI and bI−M are both PSD. They give
    m−a≤ℓ(d−a),    b−m≤ℓ(b−d),     (2)
by splitting v into block-supported vectors and estimating the squared norm of the sum of their images under the appropriate positive square root.

Assume ℓ≥2. Since b>d_ℓ, the scalar polynomial z²−d_ℓ z−(b−d_ℓ) has one strictly positive and one strictly negative real root, denoted q_+ and −q_- respectively. Both q_+,q_->0 and Q_ℓ=max(q_+,q_-). Each has product q_+ q_-=b−d_ℓ>0.

If z is nonreal, the two roots of the real polynomial in (1) are conjugates. The second inequality of (2) gives
    |z|²=d−m≤(1−1/ℓ)(b−m)≤(1−1/ℓ)(b−a)=b−d_ℓ,
so |z|≤sqrt(q_+q_-)≤Q_ℓ.

If z>0, show first z<1: for z≥1, z²=m+d(z−1)≤b z, impossible because b<1. Hence by the first estimate of (2),
    z²=m−d(1−z)≤m−[a+(m−a)/ℓ](1−z)≤b−d_ℓ(1−z).
The last inequality follows because the coefficient of m on its left expression is 1−(1−z)/ℓ>0. Thus z≤q_+.

If z<0, put r=−z>0 in (1) and use (2):
    r²=m−d(1+r)≤m−[a+(m−a)/ℓ](1+r).            (3)
If r>ℓ−1, the coefficient of m in (3) is negative, so substituting its smallest value m=a yields r²≤−a r, hence r≤−a<1. This contradicts r>ℓ−1≥1. Consequently r≤ℓ−1. The coefficient of m in (3) is now nonnegative and substitution of m=b gives
    r²≤b−d_ℓ(1+r).
Equivalently r²+d_ℓ r−(b−d_ℓ)≤0, implying r≤q_-. This completes the upper bound for every eigenvalue, including z=0 trivially. The argument remains valid when the whole spectrum is negative (b≤0).

For a matching example let u have equal squared masses 1/ℓ across the nonempty blocks and put M=aI+(b−a)uu^T. The companion's rank-one calculation gives Mu=b u and Du=d_ℓ u, so both z=q_+ and z=−q_- are actual nonzero companion eigenvalues on histories generated by u. The upper bound therefore is attained. Since n≥ℓ≥2, the two extreme eigenvalues a and b of M are both attained; its synchronous radius equals max(|a|,|b|).

The positive root q_+ is less than 1 because its defining polynomial at one equals 1−b>0 (with negative value at zero and exactly one positive root). The analogous polynomial for q_- has value 1−b+2d_ℓ at one and negative value at zero. Hence q_-<1, =1, or >1 precisely when this displayed expression is >0, =0, or <0. This proves the exact stability trichotomy. For ℓ=1 no nonzero remote block occurs and the exact maximum is just max(|a|,|b|), including degenerate scalar matrices at the two endpoints.

For a=−λ,b=λ, d_ℓ=−λ+2λ/ℓ; the inequality 1−λ+2d_ℓ>0 becomes 1−3λ+4λ/ℓ>0, hence the stated λ<ℓ/(3ℓ−4). The rank-one examples for ℓ≥2 have synchronous radius exactly λ. For ℓ=1 take M=λI. When λ>1/3 the robust inequality fails for all sufficiently large ℓ; for λ=1/3 it is strict for every finite ℓ but tends to equality. For λ<1/3 there is strict uniform stability: Q_ℓ is bounded away from one because d_ℓ ranges in the compact interval [−λ,0] when ℓ≥2, and for all d in that interval the continuous root formula is strictly below one (since 1−λ+2d≥1−3λ>0). This proves the norm-parametrized claims.

## Multiple-delay theorem for the enlarged spectral interval

The sharp dimension law from the positive semidefinite companion extends with no change in the coefficient. We spell the modifications to avoid any implied PSD premise. Put c=(a+b)/2, h=(b−a)/2>0 and β=max(|a|,|b|)<1. For any M with this interval, the norm of the centered matrix M−cI is ≤h; dropping the diagonal blocks leaves O=M−D with Frobenius norm ≤h sqrt(n) and operator norm ≤2h. Also ||D||≤β, not necessarily ≤b. Let M_1 be the first-delay mask and M_j the other delay matrices, as in the companion. The mask estimate ||M_1||≤h+(h/2)sqrt(n) and disjoint-layer estimate ||Σ_(j≥2)z^−j M_j||≤h sqrt(n)/r² for r=|z|≥1 depend only on O, not on the sign of M's spectrum.

Taking norms in the exact history eigenvalue identity zv=Σ_j z^−j M_j v now gives
    r²≤β r+h+(h/2)sqrt(n)+h sqrt(n)/r.
This is identical to the companion's upper estimate with b replaced by fixed β. It first gives r=O(n^(1/4)), and dividing by sqrt(n) along nontrivial normalized subsequences yields limsup r/n^(1/4)≤sqrt(h/2).

For the matching lower bound, use exactly the companion's symmetric Hadamard construction. Symmetric H_N exist at orders 2^p12^q, p,q≥0, using the explicit order-two matrix and order-twelve conference construction proved there. Irrational log rotation ensures a choice N≥n with N/n→1. The principal n×n compression H' obeys ||H'||≤sqrt(N) and for large n attains both eigenvalues ±sqrt(N) by dimension intersection with the eigenspaces of H_N. Take M=cI+(h/sqrt(N))H', which now lies in the enlarged interval [a,b] and exactly attains its spectral endpoints. Scalar blocks, symmetric delay one on positive off-diagonal entries and two on negative ones again lead to A(r)=−D+M_+/r−M_-/r² and the exact history eigenvalue equation at z=−r. The diagonal D still satisfies D≤bI, even if b<0. So the companion's largest-eigenvalue lower estimate from the all-ones Rayleigh quotient is unchanged:
    λ_max(A(r))≥−b+((h/2+o(1))sqrt(n))/r .
It forces a root λ_max(A(t))=t with t≥(1−ε)sqrt(h/2)n^(1/4) for every fixed ε>0 and all sufficiently large n by the same continuity argument (as r→∞ the matrix tends to finite −D and λ_max(A(r))−r→−∞; no sign of D is needed). Hence −t is a genuine delayed eigenvalue, proving the same coefficient. This explicitly covers negative a and negative b.

## Priority

Source exact §6.1 general matrix problem, the Trure unrestricted negative, prior positive semidefinite companion all credited. Targeted classical/current searches for symmetric linear asynchronous iterations yield Chazan–Miranker varying-schedule modulus criteria and subsequent delayed/asynchronous models, but not this exact *fixed*, all-block-update, positive-remote, same-delay-one stability threshold for a symmetric matrix nor the sharp multi-delay dimension law. Independent prior review requested for this extension. The source's symmetric Gaussian experiments motivate this extremal symmetric analysis; no claim of typical-instance or random matrix asymptotic. No outreach/upload.
