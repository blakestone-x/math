# Exact non-asymptotic harmonic descent probabilities and the correction of the critical beta-splitting summation Ansatz

**Priority correction, 28 December 2026:** [Zixuan He, WRS-P006607-v1, 10 December 2026, Theorem 1 and Appendix A](https://worldresearchstate.com/research/papers/WRS-P006607/v/1/) already disproves both unrestricted summation Ansatz clauses, using dyadic sparse weights √m and m, including when the starting state is excluded. He also gives the earlier finite upper bound min{H_m⁻¹−a(m), 4m/log₂(n−m)} and treats the immediately adjacent pair. This packet independently derives the exact positive residue equality for all finite pairs, complete monotonicity, quantitative all-scale and sharp near-diagonal kernel, bounded sparse counterexample and every smooth positive power's explicit limiting ratio, and exact necessary/sufficient criteria. Neither bare negative clause resolution nor the earlier bound is claimed here as first. The proof itself is unchanged.

Research manuscript, 26 December 2026. The proof passed two independent internal cold mathematical audits and director review. No external peer-review or Lean-verification claim is made; priority remains provisional.

## Abstract

The critical beta-splitting tree has a decreasing harmonic descent chain governing its uniformly sampled leaf's ancestral clade sizes. Aldous and Janson asked for explicit error bounds on the chain's occupation probabilities and proposed a general summation Ansatz. We give an exact positive spectral series for every finite pair n≥k≥2, converting the recently known asymptotic residue expansion into an equality, with an explicit relative remainder. The associated potential density has an absolutely convergent exponential expansion and a sharp singularity at the origin. This yields asymptotics in all three size regimes: sublinear k, macroscopic k/n and near-diagonal n−k, including fixed positive distance from the diagonal. We strengthen the earlier negative answer of He to both clauses of the general summation Ansatz: its convergent clause fails for bounded sparse weights, while its divergent clause fails even for every weight k^p, p>0, with an explicit limiting ratio. A two-regime kernel gives necessary and sufficient corrected criteria for arbitrary nonnegative weights. We credit the previously established strict monotonicity and sublinear asymptotics.

## 1. Source, notation and priority

David J. Aldous and Svante Janson, The critical beta-splitting random tree II: overview and open problems, arXiv:2303.02529v3, https://arxiv.org/pdf/2303.02529v3, §4.7 Open Problem 8 / Ansatz 20, and Appendix E. The precise problem requests explicit bounds for |a(n,k)−a(k)| and asks, for a nonnegative sequence f(k)=O(k^p) with some finite p,
(i) if Σ_{k≥2}a(k)f(k)<∞ then Σ_{k≤n}a(n,k)f(k) converges to that series,
(ii) if Σ_{k≥2}a(k)f(k)=∞ then Σ_{k≤n}a(n,k)f(k)∼Σ_{k≤n}a(k)f(k).
The source also mentions the earlier conjecture of decreasing a(n,k) in n for fixed k.

The author-posted December 2026 status sheet compiled by Jakub Charkiewicz (https://www.stat.berkeley.edu/~aldous/beta_bibliography.pdf, p1) records this bounds problem as partly solved, using Open Problem 5 and giving alternative numbering 8; explicitly non-asymptotic bounds appear open. It records Brandenberger, Chin and Mossel (arXiv:2505.24821, https://arxiv.org/pdf/2505.24821) and Svihla (arXiv:2611.00347v2, https://arxiv.org/pdf/2611.00347). Brandenberger–Chin–Mossel Theorem 1.1 and Proposition 1.2 establish strict monotonicity and sublinear asymptotic bounds. Their work also gives an explicit finite estimate a(n,k)−a(k)≤2k/[log(2)(n−k)] for n>k, and the convergent summation conclusion for f(k)=O(k^−ε), ε>0. We credit these as prior: ordinary monotonicity, the existence of finite bounds, and this restricted positive instance of Ansatz 20(i) are not new claims. Svihla Theorem 2.1 gives precise sublinear asymptotics with the same digamma roots and coefficients that occur in our exact series, including the fixed-k leading term. These are explicitly credited. Our distinct contribution is the all-finite-pair positive equality, explicit ratio bounds, macroscopic/near-diagonal asymptotics, and full corrected Ansatz criteria.

Aldous and Janson, Critical beta-splitting random tree III: the exchangeable partition representation and the fringe tree, arXiv:2412.09655, https://arxiv.org/pdf/2412.09655, Theorem 3.1 and §6.1, equations (6.1),(6.2),(6.6),(6.7),(6.10), give the paintbox and Mellin potential formulas used below. Their Lemma 6.1 gives asymptotics of the density near zero in the mass variable, and explicitly states they do not know how to invert the Mellin transform for an explicit formula. Our positive series supplies that inversion. The limit a(k) and its probabilistic derivation are already known from Aldous–Janson–Li, arXiv:2405.05102, and the above works.

The conventional literature search on 26 December 2026 directly checked these primary sources, the author's current open-status sheet, and keywords concerning harmonic descent monotonicity, occupation non-asymptotic bounds, potential density complete monotonicity, and Ansatz 20. No exact combined result was found. Broader specialist archives were not exhaustively checked. No first-priority claim is made.

Write H_m=Σ_{j=1}^m 1/j, and start the harmonic descent chain from n≥1 with transitions
    P(j→i)=1/[(j−i)H_{j−1}], 1≤i<j.
State 1 is absorbing. For 2≤k≤n, a(n,k) is the probability of visiting k, with a(k,k)=1. The known limit is
    a(k)=H_{k−1}/[(k−1)ζ(2)], k≥2.
Define the positive error d(n,k)=a(n,k)−a(k) (positivity will also follow from our formula). Set φ(s)=ψ(1+s)−ψ(1)=Σ_{m≥1}s/[m(m+s)] for s>0, where ψ is the digamma. Write c0=1/ζ(2). For each j≥1 let s_j∈(−j,−j+1) be the unique solution ψ(s_j)=ψ(1), and set
    λ_j=1−s_j∈(j,j+1), c_j=1/ψ'(s_j)>0.
In particular λ_1=1.567353... as established analytically in Svihla's work.

## 2. Statements

**Theorem A (exact positive inversion, finite-pair series).** For t>0 the subordinator potential density in logarithmic mass coordinates is
    u(t)=c0+Σ_{j≥1}c_j exp(−λ_j t).                        (1)
The series converges absolutely and locally uniformly. In the original mass variable x∈(0,1) the potential measure is dΥ(x)=u(−log x)dx/x. In particular for every n≥k≥2, with p=k−1 and B~Beta(p,n−k+1),
    a(n,k)=H_p/p E[u(−log B)],
    d(n,k)=H_p/p Σ_{j≥1}c_j E[B^(λ_j)]
           =H_p Σ_{j≥1} c_j Γ(k−1+λ_j)/Γ(k)
                              ·Γ(n)/Γ(n+λ_j).            (2)
All terms are positive and the series is exact, not merely asymptotic. Strict monotonicity in n and convergence to a(k) are known prior and also immediate here. More strongly d(n,k)/(1−a(k)) is the moment of x^(n−k) under a finite positive probability measure on (0,1), specified below, so its forward differences strictly alternate.

Let λ=λ_1, c_1=1/ψ'(s_1), and
    M(n,k)=Γ(k−1+λ)Γ(n)/[Γ(k−1)Γ(n+λ)].
For all n>k≥2,
    (H_p/p)c_1 M(n,k) ≤ d(n,k)
      ≤ (H_p/p) M(n,k)[c_1+(p+λ)/(8(n−k))].               (3)
Also for all n≥k,
    d(n,k)≤(1−a(k)) Π_{m=k}^{n−1} m/(m+λ).               (4)
These bounds are explicit and require no unspecified asymptotic constants. Equation (3) gives the uniform relative leading-term error O(k/(n−k)), recovering and strengthening the previously known sublinear asymptotic through a direct positive bound.

**Theorem B (all size regimes).** Besides the exact sublinear error asymptotic from (3), we have:
- If k/n→x∈(0,1), then a(n,k)∼(log n)/(nx) u(−log x), so a(n,k)/a(k)→ζ(2)u(−log x)>1.
- Uniformly along every integer sequence 1≤s=n−k=o(n), 
    d(n,n−s) ∼ log n/[s log²(n/s)].                       (5)
Here a(n,n−s) has the same asymptotic, since a(n−s)∼c0 log n/n and (n/s)/log²(n/s)→∞. The diagonal s=0 is exactly a(n,n)=1, not part of (5).
- There are absolute constants 0<C_-≤C_+<∞ such that for all n≥k≥2, d(n,k) is between C_-w(n,k) and C_+w(n,k), where
    w(n,k)=a(k)(k/n)^λ,                     k≤n/2,
           log n/[(n−k) log²(e n/(n−k))],  n/2<k<n,
           1,                              k=n.           (6)
The comparison is global; (3)–(4) are sharper explicit bounds in the sublinear regime.

**Theorem C (corrected summation Ansatz).** For any nonnegative f on integers k≥2 put S_n=Σ_{k=2}^n a(k)f(k), T_n=Σ_{k=2}^n a(n,k)f(k), and define
    A_n=Σ_{2≤k≤n/2} a(k)f(k)(k/n)^λ,
    B_n=f(n)+Σ_{1≤s<n/2, n−s≥2} f(n−s) log n/[s log²(e n/s)].
Then for universal positive constants, 
    T_n−S_n ≍ A_n+B_n.                                    (7)
Consequently, if S_∞<∞, T_n→S_∞ if and only if B_n→0. If S_n→∞, T_n∼S_n if and only if (A_n+B_n)/S_n→0. Both original clauses are false under merely polynomial growth. For example f(k)=1 on k=2^(2^j), j≥1, and zero otherwise disproves (i). For every p>0 and f(k)=k^p, we have the explicit limit
    T_n/S_n → p ζ(2)/[ψ(p+1)−ψ(1)] >1,                    (8)
disproving (ii) even for smooth increasing weights; specifically T_n∼n^p log n/φ(p). The criterion (7) is exact under only nonnegativity, not a heuristic sufficient condition.

## 3. Positive exact partial fraction expansion

We provide a real-variable limit argument avoiding the contour remainder in asymptotic residue expansions. For N≥2 let
    φ_N(s)=Σ_{m=1}^N s/[m(m+s)] = H_N−Σ_{m=1}^N 1/(m+s).
This rational function has real simple poles at −1,...,−N, positive derivative Σ_{m≤N}(m+s)^−2 off the poles on the real axis, a zero at 0, and precisely one zero −λ_{j,N} in each interval (−j−1,−j), 1≤j<N: the function increases there from −∞ to +∞. These N distinct roots exhaust the numerator degree N (the leading coefficient H_N is nonzero). Thus reciprocal partial fractions give identically for real s>0,
    1/φ_N(s)=1/H_N+c_{0,N}/s+Σ_{j=1}^{N−1} c_{j,N}/(s+λ_{j,N}), (9)
where
    c_{0,N}=(Σ_{m=1}^N m^−2)^−1,
    c_{j,N}=1/φ_N'(−λ_{j,N})>0.
Indeed residues at simple roots and the constant at infinity determine the rational function uniquely. At the poles of φ_N, the reciprocal is regular and zero.

For fixed j, φ_N→φ uniformly on compact real subintervals of (−j−1,−j), since summands O(m^−2) there, as are their derivatives. φ(s)=ψ(1+s)−ψ(1) on such intervals by the meromorphic digamma series. The unique zero there is −λ_j and is simple with positive derivative. Bracket it by two interior points of opposite signs to conclude λ_{j,N}→λ_j and c_{j,N}→c_j. In particular λ_j∈(j,j+1). At s=0 c_{0,N}→c0, and 1/H_N→0. For each finite j collection, positivity in (9) and pointwise φ_N(s)→φ(s) on s>0 imply
    c0/s+Σ_{j≥1}c_j/(s+λ_j)≤1/φ(s).                       (10)
The sum is thus finite at s=1. To show equality, subtract (9) at s=1 from (9) at fixed s>0. The contribution of indices j≥J to the differences has absolute value ≤
    |1−s|/(s+J) Σ_{j≥J}^{N−1} c_{j,N}/(1+λ_{j,N})
      ≤ C_s/J,
because the positive full sum at s=1 is uniformly bounded by 1/φ_N(1), and λ_{j,N}>j. Hence the difference limit can be exchanged with the sum by fixed finite truncation and uniform tail. This gives
    1/φ(s)=A+c0/s+Σ_{j≥1}c_j/(s+λ_j)
with the residual constant A≥0 by (10) at s=1. As s→∞, φ(s)→∞ (the positive series increases to Σ1/m=∞). The terms in the series decrease to zero and are dominated for s≥1 by the summable series at one. Therefore A=0 and equality holds. This proves the exact expansion without possible mass lost at infinity.

For any j≥1, the two nearest adjacent poles in the digamma derivative are at m=j−1 and m=j in ψ'(s_j)=Σ_{m≥0}(s_j+m)^−2. With δ_j=s_j+j∈(0,1) this implies ψ'(s_j)≥δ_j^−2+(1−δ_j)^−2≥8; hence 0<c_j≤1/8. Since λ_j>j, the series defining u(t) in (1) converges absolutely and uniformly for t≥ε>0. Nonnegative termwise integration gives its Laplace transform
    ∫_0^∞e^(−s t)u(t)dt=c0/s+Σ c_j/(s+λ_j)=1/φ(s), s>0.
The source Υ has Mellin transform ∫_0^1 x^s dΥ(x)=1/φ(s) for s>0 (source III equation (6.2) with its variable shifted by 1). Changing variables in our candidate measure gives the same transform. To avoid any uniqueness ambiguity for infinite measures, multiply both measures by x; the resulting finite measures on [0,1] have identical nonnegative integer moments, and Weierstrass approximation implies equality. Then divide by x>0. This establishes the exact original potential measure. 

## 4. Jacobi beta transform, finite-pair identity and explicit relative error

From source III (6.6),(6.7),(6.10), after multiplying by k/n,
    a(n,k)=H_p binom(n−1,k−1) ∫_0^1 x^(k−1)(1−x)^(n−k)dΥ(x).
Insert dΥ=u(−log x)dx/x, then normalize Beta(p,n−k+1). Its beta normalizer times binom(n−1,k−1) equals 1/(k−1), giving the expectation identity (2). Nonnegative termwise sums and the beta moments E[B^z]=Γ(p+z)Γ(n)/[Γ(p)Γ(n+z)] give the series in (2). Its c0 term equals a(k), the known limit, and the remaining sum is exact for every finite pair including n=k. Finite convergence also follows from the finite source integral, or from the finite Mellin transform at s=p≥1 for n=k.

Write M(n,k)=E[B^λ]. To bound the remainder, we use the spacing λ_{j+1}−λ_j>1, previously obtained in Svihla Lemma 3.1. For clarity it follows from the digamma reflection identity ψ(1−s)−ψ(s)=π cot(πs): at s_j=−j+δ_j,
    ψ(1+j−δ_j)−ψ(1)=π cot(πδ_j).
Since ψ strictly increases on positive reals and 1+j+1−δ_{j+1}>1+j−δ_j, the right side increases with j, forcing δ_{j+1}<δ_j, hence λ_{j+1}−λ_j=1+δ_j−δ_{j+1}>1. Consequently for b∈(0,1),
    0≤Σ_{j≥2}c_j b^(λ_j)≤(1/8)b^(λ+1)/(1−b).
When n>k, Beta shape b_0=n−k+1≥2, so expectation finite and the exact beta ratio yields
    E[B^(λ+1)/(1−B)]/E[B^λ]=(p+λ)/(n−k).
Together with the first positive residue this proves (3). It is especially useful for k=o(n), where relative error tends zero and the leading contribution is precisely Svihla's prior asymptotic term.

For (4) compare each term in (2) at n and at k:
    Γ(n)Γ(k+λ_j)/[Γ(k)Γ(n+λ_j)]
       =Π_{m=k}^{n−1}m/(m+λ_j)
       ≤Π_{m=k}^{n−1}m/(m+λ),
and sum the weights at k, whose total is 1−a(k). This also proves strict positivity and decreasing d for fixed k as already known. For complete monotonicity of the difference sequence, note the beta integral
    Γ(n)Γ(k+λ_j)/[Γ(k)Γ(n+λ_j)]
      =E[X_j^(n−k)], X_j~Beta(k,λ_j).
The weights d(k,k)'s normalized individual positive summands sum to one. Thus d(n,k)/(1−a(k)) is the moment of x^(n−k) under a probability mixture of these beta laws. For every integer difference order ℓ≥0, (−1)^ℓ Δ^ℓ of the moment is E[X^(n−k)(1−X)^ℓ]>0. This strengthens ordinary monotonicity with an exact positive representation and no convergence interchange issue.

## 5. Singular potential density near time zero

The same reflection identity gives δ_j→0 and δ_j log j→1. Indeed ψ(1+j−δ_j)=log j+o(1) by the usual large positive argument digamma asymptotic, so π cot(πδ_j)∼log j; then δ_j→0 and its small-angle expansion gives the assertion. Differentiating the reflection identity yields
    ψ'(s_j)+ψ'(1−s_j)=π² csc²(πs_j).
The second term is O(1/j) (the positive series for trigamma bounded by a reciprocal integral); the right side is asymptotic δ_j^−2. Hence
    c_j∼δ_j²∼1/log² j,  λ_j=j+1−δ_j=j+O(1).             (11)
We prove the corresponding Abelian asymptotic
    u(t)∼1/[t log²(1/t)] as t↓0.                           (12)
Fix ε∈(0,1/2). The contribution of j<t^(−1+ε) is O(t^(−1+ε)) by c_j≤1/8, negligible against t^−1/log²(1/t). The contribution of j>t^(−1−ε) is O(t^−1 exp(−t^−ε/2)) by λ_j>j, also negligible. On the remaining range, (11) uniformly makes c_j comparable to log^−2 j with multiplicative factor 1+o(1), and log j lies between (1−ε)log(1/t) and (1+ε)log(1/t). Also exp(−λ_j t)/exp(−jt)→1 uniformly because λ_j−j bounded. The full geometric sum Σ_{j≥1}e^−jt∼1/t, and omitted sums are negligible. Multiply by t log²(1/t), bound upper/lower by (1∓ε)^−2, then let ε↓0. The constant c0 is negligible. This proves (12).

Moreover the globally positive continuous function
    g(y)=y[u(−log(1−y))−c0], 0<y<1,
is bounded on (0,1) and satisfies
    g(y)∼1/log²(1/y) as y↓0.                              (13)
Indeed −log(1−y)∼y near zero and (12); away from zero the series is locally bounded. As y→1, u(−log(1−y))−c0≤(1/8)(1−y)^λ/y by spacing, hence g→0. This boundedness will control the beta averages.

## 6. Asymptotics in all size regimes

For k=o(n), (3) gives uniform d(n,k)∼(H_{k−1}/(k−1))c1 M(n,k), where k may be fixed or growing. For 2≤k≤n/2, the beta moment M(n,k) is between two fixed positive multiples of (k/n)^λ by the gamma ratio asymptotic Γ(z+λ)/Γ(z)∼z^λ and uniform finite bounds for integers z≥1. The upper bracket in (3) is bounded in this entire regime. Thus (6) holds for its first case.

If k/n→x∈(0,1), Beta(p,n−k+1) tends in probability to x by its mean/variance. The continuous function u(−log b) is bounded near zero and at worst c0+C/(1−b) by the positive spacing estimate. For Beta in this macroscopic regime E[(1−B)^−2] is bounded uniformly for large n (the exact ratio (n−1)(n−2)/[(n−k)(n−k−1)]). Thus the expectations of u(−log B) converge to u(−log x) by uniform integrability. H_{k−1}/(k−1)∼log n/(nx), proving the macroscopic statement and positive error asymptotic with u−c0.

Let 1≤s=n−k=o(n), p=k−1, Y=1−B~Beta(s+1,p). Then, exactly by beta density tilting,
    d(n,k)= (H_p/p) E[g(Y)/Y]
            = (H_p/p)(n−1)/s E[g(Y')],
    Y'~Beta(s,p).                                       (14)
Set Q=n/s→∞. For fixed ε∈(0,1/2), Markov's inequality using E[Y']=s/(n−1) gives P(Y'>Q^(−1+ε))≤2 Q^−ε. The inverse half-moment
    E[(Y')^−1/2]=Γ(s−1/2)Γ(n−1)/[Γ(s)Γ(n−3/2)]
                    ≤C Q^(1/2)
holds uniformly for integers s≥1, n≥3, by the gamma ratio estimates (including finitely small arguments). Thus P(Y'<Q^(−1−ε))≤C Q^−ε/2. On the event between these two thresholds, (13) yields g(Y') comparable to log^−2 Q, with limiting factors bounded by (1±ε)^−2: the asymptotic in (13) is uniform as its deterministic argument upper bound tends zero. On the complement, boundedness of g and polynomially small probability make contribution o(log^−2 Q). Let ε↓0 to get E[g(Y')]∼1/log² Q, uniformly along every sequence in this regime. Since H_p/p∼log n/n, formula (14) proves (5), including s fixed positive and s→∞. 

To complete the global comparison (6), for s=n−k∈[1,n/2] the near-diagonal estimate gives d(n,k) comparable to log n/[s log²(e n/s)] along every sequence s/n→0. For a sequence with s/n→c∈(0,1/2], the macroscopic estimate instead gives d(n,k)∼(log n)/[n(1−c)] [u(−log(1−c))−c0], a positive finite constant times log n/n. The proposed comparison weight is also a positive finite constant times log n/n. These sequence statements imply uniform positive lower and upper constants over all n/2<k<n by contradiction and compactness of s/n∈[0,1/2]: a failed uniform bound would have an offending sequence with n→∞, and either limit zero or a positive subsequential limit treated above. Finitely small n,k cause no problem since all errors positive. On k=n, d=1−a(n)∈[1−c0,1) because H_{n−1}/(n−1)≤1; this gives the final case. The global constants need not be optimal; explicit (3) and (4) supply finite uniform inequalities without the compactness argument.

## 7. Correction of the source's two summation clauses

For arbitrary nonnegative f, sum (6) weighted by f(k). The separate diagonal weight is f(n), the near-diagonal weights with s=n−k<n/2 give the second part of B_n, and the far weights give A_n. This proves (7), with constants independent of f. When S_∞<∞, A_n→0 by dominated convergence on the counting measure: each summand for fixed k tends zero and is bounded by a(k)f(k), summable. Then T_n→S_∞ iff T_n−S_n→0 iff B_n→0. For divergence, T_n/S_n→1 iff (A_n+B_n)/S_n→0 directly, as all errors are nonnegative. These criteria are necessary as well as sufficient.

In clause (i), take f(k)=1 for k=2^(2^j), j≥1, else zero. Since a(k)≤C log k/k, the infinite series converges. But at n equal to a selected index, T_n−S_n≥(1−a(n))f(n)→1, contrary to the proposed convergence. This f is bounded, hence certainly satisfies the source growth condition.

For clause (ii) we give a stronger disproof than a sparse counterexample. Let f(k)=k^p with fixed p>0 (here p is the weight exponent, independent of the former beta shape notation). By the known a(k)∼c0 log k/k and an elementary Riemann-sum or integral estimate,
    S_n∼ c0 n^p log n/p.                                 (15)
Use the original paintbox formula preceding (2). If K=1+Bin(n−1,x), then 
    T_n=∫_0^1 E[H_{K−1} K^p 1{K≥2}] dΥ(x).
Indeed the binomial mass at K=k is binom(n−1,k−1)x^(k−1)(1−x)^(n−k), as in the exact a(n,k) formula. At each x∈(0,1), K/n→x in probability, H_{K−1}/log n→1 in probability, and both normalized factors are bounded uniformly for n≥2 (with H_0=0). Hence normalized expectation tends x^p. For 0<p≤1 and K≥2, K≤2(K−1), and Jensen applied to the binomial gives E[(K/n)^p 1{K≥2}]≤2^p x^p. For p≥1, (K/n)^p≤K/n≤2(K−1)/n on K≥2, giving an upper bound 2x. Also H_{K−1}/log n bounded by a universal constant. Thus the normalized integrand is bounded by C_p x^min(p,1). This is Υ-integrable by its exact Mellin transform at this positive exponent. Dominated convergence yields
    T_n/(n^p log n)→∫_0^1x^p dΥ(x)=1/φ(p).
Combining with (15) proves (8). Finally φ(p)=Σ_{m≥1}p/[m(m+p)]<p Σ m^−2=pζ(2) for every p>0, so the limiting ratio strictly exceeds one. This directly refutes the original divergent clause for generic smooth polynomially growing weights, not just an isolated exception.

## 8. Verification scope and limitations

This work answers the explicit bounds request and corrects both proposed universal summation implications, with exact finite representations, nonasymptotic inequalities and a complete three-regime asymptotic picture. The already known ordinary monotonicity and sublinear exponent are credited rather than counted as independent new problems. We do not claim an explicit elementary closed form for the digamma roots, an exact best constant in every all-pair upper inequality, or any of the separate ordered-leaf, height, variance, or empirical-tree problems. All derivations are exact analytic arguments, no numerical fit or solver dependence. Two independent internal cold audits and director mathematical review passed the finite rational root/limit proof and no residual mass, Mellin uniqueness with infinite measure, all beta exponents and constants, uniform residue-spacing near-diagonal Tauberian argument, compactness of the global bound, and source Ansatz interpretation. External expert review, formal verification and definitive priority remain outstanding.
