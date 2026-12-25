# Arbitrary rectangular Ginibre-product dimension profiles

## Complete normalized bulk counting statistics and exact Poisson-versus-Gaussian fluctuation criterion

Reviewed companion, second version, December 25, 2026. The original exact mathematical source (30861 UTF-8 bytes; SHA-256 b5abb569c3529ed2c0bd1511b2b5ba72eeb6220980ef58928981bc9781bacb70) passed two independent internal cold mathematical audits: All-Rectangular-Ginibre-Dimension-Profile-Director-Independent-Cold-Audit-20261225.md and Akemann-Byun-Forrester-Ipsen-All-Rectangular-Ginibre-Profile-Independent-Taranenko2-Cold-Audit-20261225.md. This version changes status and prior prose only. It is an additive synthesis of the independently reviewed subproportional and rare-defect arbitrary-array results and the proportional square-product result. The new mathematics is the entire intermediate reciprocal-width dimension-profile regime, its realizability and sharp range, and the resulting unified bulk/CLT classification. We do not claim a duplicate source resolution or all-real threshold theorem (the latter is an explicit dependency). No external expert acceptance or machine verification claimed.

## 1. Model, notation and results

Let independent matrices X_r of iid standard real Gaussian entries have sizes (N+ν_(r−1))×(N+ν_r), r=1,...,m=m_N, with ν_0=ν_m=0 and arbitrary nonnegative integer ν_r. Let R_N be the number of real eigenvalues of their product, C_N=(N−R_N)/2 the number of nonreal conjugate pairs, and M_N=floor(R_N/2)=K−C_N, K=floor(N/2). All statements allow either size parity and arbitrary changing dimensions and factor count. Positive scalar rescalings do not change counts.

Set

    a_N=Σ_r 1/(N+ν_r),     q_N(t)=Σ_r 1/(Nt+ν_r),     0<t≤1.    (1)

For t>0 define β_N(t)=√q_N(t) and Gaussian binned integer masses and their Fourier symbol

    b_(N,l)(t)=Φ((l+1/2)β_N(t))−Φ((l−1/2)β_N(t)),    l∈Z,
    b_N(t,θ)=Σ_l b_(N,l)(t) e^(ilθ),    −π≤θ≤π.               (2)

Φ is standard normal CDF. At t=0 take the limiting masses (in these arrays q_N(t)→∞ as t↓0 because ν_m=0); single-point values are immaterial to integrals. Write ⟨h⟩=∫_0^1∫_(−π)^π h(t,θ)dθ/(2π)dt, and

    c_N=∫_0^1 erf(√(q_N(t)/8)) dt,
    v_N=⟨b_N(1−b_N)⟩.                                      (3)

These are explicit deterministic functions of the list of dimensions. For every N and t>0, b_N is real and strictly positive, b_N≤1, by the rounded-Gaussian Fourier positivity argument given below.

**Theorem 1 (global bulk statistics).** For every sequence of arrays, with no restrictions on a_N,

    R_N/N − c_N →0 in probability and in every positive moment
                        of the absolute difference;            (4)

    K^−1 log E z^{M_N} − ⟨log(1+(z−1)b_N)⟩ →0              (5)

locally uniformly for complex |z−1|<1, with analytic logarithms centered at 1. Thus every fixed-order cumulant of M_N/K in the extensive normalization has the explicit approximation

    K^−1 κ_l(M_N)−⟨κ_l(Bernoulli(b_N))⟩→0,   l≥1.           (6)

In particular ER_N/N−c_N→0 and K^−1 Var M_N−v_N→0. Because C_N=K−M_N, the equivalent bulk log-PGF of C_N is

    K^−1 log E z^{C_N}−⟨log(z+(1−z)b_N)⟩→0                 (7)

locally uniformly on the complex half-plane Re z>1/2, with branches fixed by z=1. This follows by z^K E z^(−M_N) and |z^−1−1|<1 exactly on that half-plane. In particular (5) covers every real 0<z<2 for M_N and (7) every real z>1/2 for C_N. No general all-tilt or z=0 claim follows from these formulas.

**Theorem 2 (entire intermediate profile regime).** Suppose 0<inf_N a_N≤sup_N a_N<∞ (eventually is enough). Then v_N bounded above and below by positive constants depending only on these two bounds, and

    Var M_N ~ K v_N,
    (M_N−EM_N)/√(K v_N) ⇒ standard normal,                    (8)

with convergence of every fixed nonnegative integer moment.

The possible limits are described by the finite measures on [0,1]

    Ξ_N=Σ_r (N+ν_r)^−1 δ_(ν_r/(N+ν_r)).                       (9)

Their total mass is a_N. They are relatively weakly compact. Along any subsequence Ξ_N⇒Ξ, a finite nonzero positive measure, put

    q_Ξ(t)=∫_[0,1] [t+(1−t)s]^−1 Ξ(ds),      0<t≤1,         (10)

and b_Ξ by (2) with β=√q_Ξ. Then the mean fraction, scaled variance, local normalized log-PGF, and scaled cumulants converge to the (3),(5),(6) integrals with q_Ξ,b_Ξ. This gives every subsequential limit and hence necessary/sufficient conditions for convergence of these statistics: their corresponding explicit profile integrals must agree on all weak cluster measures Ξ. For the entire local log-PGF, equivalently the probability law of b_Ξ(U,Θ), where U uniform on (0,1) and Θ uniform on [−π,π] independent, must be the same for all cluster measures. We do not claim injectivity of Ξ↦that law.

Every finite nonzero positive measure Ξ on [0,1] is realizable as a weak limit (9) of deterministic allowable dimension lists. In particular when a_N→a∈(0,∞), the possible limiting expected/probabilistic real eigenvalue fractions fill exactly the interval

    [ erf(√(a/8)),
      ∫_0^1 erf(√(a/(8t))) dt ].                             (11)

The lower endpoint is realized by arbitrarily wide intermediate factors (Ξ=aδ_1), upper endpoint by square factors (Ξ=aδ_0); both are exact. A single effective reciprocal-width limit a does not determine the bulk statistics without its shape profile.

**Theorem 3 (full Gaussian criterion).** Define the exact rare-defect proxy from the independently reviewed rectangular determinant theorem (see dependencies below). For j=1,...,N−1 and r=1,...,m, put x_(j,r)=(j+ν_r+1/2)/2 and

    R_j=Σ_r [logΓ(x_(j,r)−1/4)+logΓ(x_(j,r)+1/4)
                                      −2logΓ(x_(j,r))],
    V_j=2Σ_r ψ_1(x_(j,r)),      W_N=V_(N−1),
    Λ_N=Σ_(j=1)^(N−1) 4 exp(−R_j)/√(2π V_j).                (12)

The centered count normalized by its actual standard deviation is asymptotically standard normal if and only if

    Λ_N→∞.                                                   (13)

Equivalently Var C_N→∞ (or Var M_N→∞). Under (13) all fixed nonnegative integer moments of the normalized count converge to those of the standard normal. The same holds for R_N normalized by its actual mean and standard deviation. This includes all arbitrary arrays, even if a_N oscillates between vanishing, finite and infinite regimes. The finite-Λ Poisson limits C_N⇒Poisson(λ) with all moments when Λ_N→λ<∞ remain the previously established rectangular rare-defect theorem, not a new claim. If Λ_N fails to have an extended limit, the earlier theorem and (13) classify its finite-defect and Gaussian subsequences as applicable; we do not assert a single weak count limit for an oscillating proxy.

The dependencies and scope are explicit: Theorem 2 and (5) in its intermediate regime are proved here. Theorem 1 in the boundary regimes is shown by simple trace estimates. Theorem 3 uses the two separately reviewed full boundary-regime fluctuation theorems. Thus this manuscript synthesizes genuinely arbitrary arrays, rather than extrapolating a fixed-shape sequential limit.

## 2. Exact finite determinant and uniform elementary bounds

Use the existing Forrester–Ipsen generating determinants, arXiv:1608.04097 §3 and §5, both parity, with the gamma normalization used in all three precursor papers. For a>0 let L(a)=Σ_r log G_(a+ν_r/2), independent gamma variables of rate one. In each comparison two such sums are independent. Set

    A_jk=Pr(L(k)>L(j−1/2)),       j,k≥1,
    D̃_jk=A_jk−A_(j+1),k,        1≤j,k≤K.                    (14)

At even N put D=D̃+e_K w^T with w_k=A_(K+1),k; at odd N put D=D̃ (the compulsory odd real eigenvalue is not counted in M_N). Then

    E z^{M_N}=det(I+(z−1)D).                                (15)

We recall the normalization for independence of notation: the real skew monomial block after summing signs is the gamma comparison |y|>|x|, with row/column scales Π_r 2^(j−1/2)Γ(j−1/2+ν_r/2) and Π_r 2^kΓ(k+ν_r/2). Their product at k=j equals skew norm (5.11) by duplication. The odd lower-monomial coefficient is the ratio of consecutive column scales, from the established skew polynomial (5.10). Thus normalized skew real block has column differences A_jk−A_j,k−1; the full block is identity. Cumulative ordinary columns yield A and upper triangular ones T, then multiply by T^−1 to obtain row differences and the stated parity boundary. In odd size the appended real moment normalizes to ones, hence contributes only the compulsory real eigenvalue and not a pair. This normalization is prior; use the left-hand Meijer weight in Eq(5.6) and exact skew polynomial/norm rather than apparent typographical discrepancies in printed right-hand convolution and Eqs(5.3),(5.14), as documented in the audited rectangular theorem.

Gamma addition implies A decreases with j. Consequently D̃,D are nonnegative and column-substochastic (column sums telescope to A_1,k−A_(K+1),k or A_1,k). In particular ||D||_1,||D̃||_1≤1, and 0≤(D^q)_jj≤1, 0≤tr D^q≤K for every q≥1. For even N the rank-one difference gives

    0≤tr D^q−tr D̃^q≤q,                                   (16)

by telescoping powers and cyclic trace, since each term is w^T D̃^h D^l e_K≤1 from w coordinates in [0,1] and column-substochasticity. At odd N difference zero. Log differentiation gives

    EM_N=tr D,   Var M_N=tr D−tr D²≤K.

The equality of actual variance of M_N and C_N is exact (they sum to K). These finite statements are prior determinant consequences.

For any pair of shape lists differing in common shape parameter by δ>0, the wrong-order probability is bounded by

    exp[−(δ²/4) Σ_r 1/x_r],                               (17)

where x_r is the larger shape of factor r. Indeed the midpoint Chernoff tilt gives log normalizer triangle integral of ψ_1, and ψ_1(x)≥1/x implies the lower rate δ²/(4x_r) per factor. This works for arbitrary nonidentical excesses. For ordinary comparisons in (14) including extra row, x_r≤K+1/2+ν_r/2, so Σ_r1/x_r≥c a_N. Thus as long as a_N≥a_0>0, we have the uniform Gaussian diagonal envelope

    0≤D̃_jk≤C exp(−c|j−k|²),    1≤j,k≤K,                 (18)

by writing E_jk=A_jk−1{k≥j}, bounding |E_jk| and |E_(j+1),k| with (17) and adding δ_jk. Constants depend on a_0. This is an envelope for both row and column sums, even if a_N has no upper bound.

## 3. Intermediate dimension-profile local law

Assume throughout this section a_N bounded in [a_0,a_1]⊂(0,∞). The identity q_N(t)=∫[t+(1−t)s]^−1 Ξ_N(ds) follows directly from s=ν/(N+ν), and shows for t≥ε>0 that

    a_0≤q_N(t)≤a_1/ε,

and uniform derivative bound |q_N'(t)|≤a_1/ε² by differentiating the finite sum. Thus q_N, and β_N=√q_N, vary uniformly slowly there.

We prove for fixed integer offset l and fixed ε>0,

    sup_(j≥εN, 1≤j,j+l≤K)
        |D̃_j,j+l−b_(N,l)(2j/N)| →0.                       (19)

Let μ(a)=Σ_r ψ(a+ν_r/2) and B(a)=Σ_r ψ_1(a+ν_r/2), digamma/trigamma. For a=j+O(1) and j≥εN,

    B(a)=2 q_N(2j/N)+O_ε(1/N)                             (20)

uniformly: ψ_1(x)=1/x+O(x^−2), Σ x_r^−1=O_ε(a_1), every x_r≥εN/2, and |a−j|=O(1). In particular B(a) bounded above and away from zero. Furthermore |B'(a)|≤C Σ x_r^−2=O_ε(1/N). For fixed l, the signed difference L(j+l)−L(j−1/2) has mean μ(j+l)−μ(j−1/2)=(l+1/2)2q_N(2j/N)+o(1), using μ'=B and the bounded shape shift, and variance B(j+l)+B(j−1/2)=4q_N(2j/N)+o(1).

Its centered standardized distribution tends uniformly to standard normal over these rows and all arrays. To justify this triangular-array statement without a factor-count condition, for each log-gamma sum use logΓ Taylor at imaginary standardized frequency: with x_r≥εN/2 and |u| fixed, the second-order centered log characteristic is exactly −u²/2, while remainder ≤C_(u,ε) Σ x_r^−2 / B(a)^(3/2)=O_(u,ε)(1/N), since B(a) bounded above/below. The complex derivative bound |ψ_2(x+iv)|≤2Σ_(k≥0)(x+k)^−3 gives this Taylor remainder on the positive-real-part segment. For two independent sums the same argument using total variance applies to their signed difference. Along every sequence of permitted j,N the standardized characteristic converges to the same normal, hence the CDF convergence is uniform (weak convergence to a continuous CDF implies uniform CDF convergence; use subsequence contradiction for uniformity over rows). The varying finite normal threshold is bounded by (20).

Consequently

    A_j,j+l=Φ((l+1/2)√q_N(2j/N))+o(1)

uniformly on the row range, and A_(j+1),j+l similarly with l−1/2. Subtracting proves (19). No assumption of identically distributed factors beyond Gaussian entry laws and prescribed shapes, and no aspect-ratio convergence, was used. We do not claim a uniform threshold kernel approximation on a bounded number of low j rows, which will be unnecessary.

## 4. Symbol positivity and trace asymptotics with irregular profiles

For any β>0 the probability masses b_l(β)=Φ((l+1/2)β)−Φ((l−1/2)β) are even in l. Their Fourier series b(β,θ) is real ≤1 and <1 if θ≠0 modulo 2π. It is strictly positive: Poisson summation for Gaussian variance β^−2 convolved with uniform [-1/2,1/2] gives

    b(β,θ)=Σ_(k∈Z) exp[−(θ+2πk)^2/(2β²)]
                                  sinc((θ+2πk)/2).         (21)

For 0<θ≤π, the k≥0 terms alternate beginning positive with strictly decreasing magnitude; likewise the sequence k=−1,−2,... alternates beginning positive, since sinc numerator alternates and denominator sign changes as appropriate. In both cases magnitudes decrease strictly by growth of |θ+2πk|. Group adjacent pairs to get a positive sum. At θ=0 the mass sum is one, and evenness handles negative θ. For β≥√a_0 and |l|≥1 the Gaussian bound b_l(β)≤exp[−a_0(|l|−1/2)^2/2] is uniform. As β→∞, b(β,θ)→1 uniformly (b_0→1, remaining mass→0); thus continuity on the compactified half-line β∈[√a_0,∞] yields a positive uniform lower bound. This is the same elementary symbol argument developed in the proportional companion, explicitly credited there.

For each fixed q≥1 we now prove

    K^−1 tr D^q − ⟨b_N^q⟩ →0.                             (22)

By (16) use D̃. Truncate D̃ to band |k−j|≤M; (18) gives operator norm error O(Σ_(|l|>M)e^−c l²) by row and column sum bounds. Operator norms of D̃ and its truncation are uniformly bounded; telescoping fixed powers and |tr X|≤K||X||_2 shows normalized trace truncation error vanishes as M→∞, uniformly N. For any fixed band, a trace term corresponds to a q-step loop of offsets |l_h|≤M, Σ_h l_h=0. Discard starting rows j<εN+qM and j>K−qM. Their contribution to normalized original trace is at most O(ε)+O(qM/K) because every original diagonal entry of D̃^q≤1; the same bound holds for bandwidth truncation since entries nonnegative and no larger. On remaining rows all vertices are in the bulk region j≥εN, and all shifted t parameters differ from t_j by O(qM/N). By uniform derivative bounds of q_N on t≥ε and (19), for each fixed offset loop the product of kernel entries differs by o(1) uniformly from Π_h b_(N,l_h)(t_j). Average j over these rows. Uniform continuity of the t-dependent masses on t≥2ε, from the derivative bounds on q_N and bounded β_N, validates the Riemann sum uniformly in the profile N. The finite number of loop offset choices depends only on M,q. Their sums are exactly the frequency-zero coefficient of the q-th power of the truncated symbol in (2). Its discarded Fourier tail is uniformly small as M→∞ by the Gaussian envelope. The omitted t range contributes O(ε) to the untruncated integral because 0<b_N≤1. Sending N→∞, then M→∞ and ε↓0 proves (22). More formally one can first fix ε, send N→∞ and M→∞; the Gaussian matrix tails do not depend on ε. No uniformly positive symmetric approximation of the entire finite matrix was needed: low-index rows are discarded only at the normalized trace level, so no hidden boundary invertibility assertion is made.

## 5. All-array global extensive trace and log-PGF formulas

We extend (22) to arbitrary sequences, not just intermediate a_N, by the subsequence principle. We give direct boundary-regime estimates.

If a_N→0, common-shape differentiation as in the independently reviewed subproportional paper yields, for j≤K,

    D̃_jk ≤ C √B_j,   B_j=Σ_r ψ_1(j+ν_r/2)≤C (N/j)a_N.

For completeness the derivative identity is −∂_u Pr(L(k)>L(u))=E[(L(u)−μ(u))1{L(u)≥L(k)}], from its one-parameter exponential family; Cauchy–Schwarz and integration u∈[j−1/2,j+1/2] bound by C√B_j. Trigamma comparison proves the displayed B_j inequality uniformly since j≤N/2 and j≥1. Every (D̃^q)_jj≤max_i D̃_ji≤C√B_j by column-substochasticity of powers. Thus 0≤K^−1 tr D^q≤C√a_N+q/K→0 for fixed q, via (16) and summing √(N/j)≤CN. On the other side q_N(t)≤a_N/t→0 for every fixed t>0. Since 0<b_N≤1 and ∫ b_N(t,θ) dθ/(2π)=b_(N,0)(t)=erf(√(q_N(t)/8))→0, every ⟨b_N^q⟩→0 by dominated convergence. Hence (22) holds in this boundary regime.

If a_N→∞, each adjacent wrong-order probability at gap 1/2 is ≤exp(−c a_N) by (17). Trace identity of the prior count matrix (or sum of alternating diagonal differences in (14)) gives EC_N=K−tr D equal to the sum of these N−1 adjacent probabilities: the ordinary diagonal is 1−A_jj+A_(j+1),j in the defect matrix, with last-even diagonal 1−A_KK. Thus EC_N≤N exp(−c a_N)=o(K). Because D≥0 has D_jj∈[0,1],

    K≥tr D^q ≥ Σ_j D_jj^q ≥ K−q Σ_j(1−D_jj)=K−q EC_N

for every fixed q, by selecting the stationary length-q loops and elementary inequality x^q≥1−q(1−x) for x∈[0,1]. Thus K^−1 tr D^q→1. And q_N(t)≥a_N→∞ uniformly, hence b_N→1 uniformly from Gaussian mass concentration; ⟨b_N^q⟩→1. This proves (22) in the other boundary regime.

Every subsequence has a further subsequence with a_N converging in the compact extended half-line [0,∞]; a finite positive limit admits the intermediate proof, endpoints the boundary arguments. Therefore (22) holds universally for each fixed q.

By (15) and ||D||_1≤1, for |z−1|<1 the analytic logarithm is

    log E z^{M_N}=Σ_(q≥1) (−1)^(q+1)(z−1)^q tr D^q/q.

The terms after division by K have uniform absolute bound |z−1|^q/q; the same bound holds for the integral series of log[1+(z−1)b_N] because 0<b_N≤1. On compact subdisks dominated summation and (22) prove (5). Substitute z=e^s on a fixed neighborhood of s=0; locally uniform holomorphic approximation and Cauchy derivative formula at zero give all cumulant approximations (6). The first yields EM_N/K−∫ b_(N,0)(t)dt→0, and R_N=2M_N+(N mod2) gives ER_N/N−c_N→0. Since Var R_N=4 Var M_N≤4K, Chebyshev and boundedness of R_N/N,c_N∈[0,1] prove (4) and all positive moments of the difference. The second cumulant yields the variance approximation. The identity C_N=K−M_N gives (7) on the stated half-plane, where z^-1 lies in the analytic disk and log z has the branch fixed at 1. This proves Theorem 1.

## 6. Critical-profile CLT, cluster laws, and exact realizability

Suppose 0<a_0≤a_N≤a_1<∞. On 1/2≤t≤1 the β_N(t) lie in [√a_0,√(2a_1)]. For every such β, b(β,θ)(1−b(β,θ)) is positive for θ≠0 modulo 2π. It is continuous in β,θ by the uniform Gaussian envelope; on a compact angular interval away from zero it has a positive lower bound for all such β. Consequently v_N≥c(a_0,a_1)>0. Trivially v_N≤1/4. From (6), Var M_N=Kv_N+o(K)~Kv_N. All fixed-order cumulants are O_l(K) by the uniformly dominated analytic logarithm series. For the CLT expand the log moment generating function near s=0 where it is O(K) on a fixed complex disk. Cauchy estimates bound the total cubic and higher terms by O(K|s|³) on a smaller disk. Evaluate s=iu/√(Kv_N), subtract the linear centering, use the variance asymptotic and positive lower bound v_N. The centered characteristic function tends to e^−u²/2. All centered normalized cumulants of order≥3 vanish and second tends to one; the moment-cumulant formula proves convergence of each fixed integer moment. This proves (8) even when the dimension profiles do not converge.

Weak compactness of finite measures on compact [0,1] with masses in [a_0,a_1] gives subsequential Ξ. For its weak limits, (10) follows pointwise at each fixed t>0 because the integrand in s is bounded continuous. Hence b_N(t,θ)→b_Ξ(t,θ), since masses continuous in β and the same uniform Fourier tail bounds apply. All normalized trace moments and mean/variance profile integrals converge by dominated convergence. Local uniform convergence of the profile log-PGF follows by its uniformly dominated power series. These arguments give every subsequential limit: any N-subsequence has a further weak cluster measure, and each cluster measure comes from some N-subsequence. In particular a fixed statistic converges iff its integral has the same value on every cluster measure. The full local log-PGF near one converges iff its power coefficients, which are signed multiples of all moments of b_Ξ(U,Θ), agree. Necessity for local uniform convergence uses Cauchy derivatives; sufficiency uses uniform power series domination. The moment problem on [0,1] is determinate by polynomial approximation, so this is equivalent to equality of the pushforward laws. If only pointwise convergence for a real open subinterval near 1 is specified, boundedness and analytic normal-family subsequences also show the same criterion by the identity theorem. No identification of Ξ from that pushforward law is asserted.

To realize arbitrary finite positive nonzero Ξ, approximate it by finitely supported positive measures on the mesh {0,1/h,...,1} with h=h_N=floor(N^(1/4)); move each mass to a nearest mesh point. For each mesh point s<1 choose excess ν_s,N equal a nearest nonnegative integer to Ns/(1−s), and for s=1 choose ν=N². The coordinate ν/(N+ν) differs from s by at most 1/N for s<1, since derivative of x/(N+x) is ≤1/N and rounding error≤1; for s=1 difference 1/(N+1). Let each width appear as many interior factors as the nearest nonnegative integer to its target mass times (N+ν). Each occurrence contributes exactly 1/(N+ν) to its mass in (9), so total rounding discrepancy across h+1 mesh atoms ≤(h+1)/N→0. These integer multiplicities are allowed without upper bound; concatenate them in any order as the excess list ν_1,...,ν_(m−1) and append ν_m=0 plus the required initial ν_0=0. The appended last index adds vanishing mass 1/N. Thus the measures converge weakly to Ξ, with total masses tending to Ξ([0,1]) and no extra dimension constraints. This proves complete realizability.

For fixed mass a, since 1≤[t+(1−t)s]^−1≤1/t, we have a≤q_Ξ(t)≤a/t. Monotonicity of erf gives (11). For Ξ=aδ_1, q_Ξ(t)=a; for Ξ=aδ_0, q_Ξ(t)=a/t. These attain the endpoints by realizability. Each intermediate value attained by Ξ=a[(1−λ)δ_1+λδ_0], 0≤λ≤1, since q_Ξ(t)=a[(1−λ)+λ/t] and the integral is continuous and strictly increasing in λ (strict for t<1). Thus even a fixed effective reciprocal-width parameter a allows a nontrivial continuum of real fractions, and alternating arrays realizing endpoints need not have any single limiting fraction. Theorem 2 is proved.

## 7. A sharp full-array Gaussian iff

We use two existing independently internally audited theorems, with exact scope and source identification:

[A] *The subproportional real-eigenvalue regime for arbitrary rectangular Gaussian products: exact leading mean and variance, all cumulants, and Gaussian fluctuations*, reviewed v2 source SHA256 cd1dc00cc967590cfc7d2fc09e46fc8af28fea2d10a68d49ec964a6e9b9d6de2. This is the separately proved all-array a_N→0 theorem. With B_j and L_N=Σ√B_j as above, Var M_N~(1−1/√2)L_N/√(4π), L_N comparable N√a_N≥c√N→∞, and standard normal centered and variance-normalized limit with all fixed moments.

[B] *Last nonreal eigenvalues of arbitrary rectangular Gaussian products: an exact arbitrary-shape threshold, Poisson-to-Gaussian phase, and aspect-ratio crossover in the logarithmic center*, reviewed v2 source SHA256 b33af1976c1bb07c4e2e5b88d148f72d348e3aab2d72f9f3e634444923e00ddf. Independent author, separate exact reviews (including the present author's prior cold audit). In precisely this array model its proxy (12) satisfies: bounded Λ_N implies W_N→∞; if W_N→∞ then μ_N=EC_N~Λ_N, Var C_N~μ_N; if additionally μ_N→∞ then CLT holds. It proves Poisson with all moments when Λ_N→λ<∞, and divergence of count when Λ_N→∞. On subsequences where W_N bounded it explicitly proves Λ_N→∞ (indeed at least order N). The rare-regime estimate in that proof is ||H||_∞=o(1) and Σ|H_jk|=O(μ_N) for H=I−D (after harmless odd compulsory-column reduction), so |tr H^q|≤O(μ_N ||H||_∞^(q−1)) for q≥2. This additionally implies every fixed rare-regime cumulant of C_N is O_q(μ_N) by log-PGF expansion; hence when μ_N→∞ its normalized moments converge to standard Gaussian moments by the cumulant argument. This moment observation directly follows from their estimates, does not assume finite Bernoulli independence.

Note that W_N~4 a_N uniformly over arbitrary shape lists: x_(N−1,r)=(N+ν_r−1/2)/2 and ψ_1(x)=1/x+O(x^−2), with min x≥(N−1/2)/2. Thus W_N=4Σ_r 1/(N+ν_r)(1+O(1/N)) with uniform relative error after summing. In particular W_N→∞ iff a_N→∞, and bounded W_N iff a_N bounded up to uniform constants as N increases.

Assume Λ_N→∞. Every subsequence admits a further subsequence with a_N→a∈[0,∞]. If a=0, dependency [A] gives diverging variance and centered normal/all moments. If 0<a<∞, Theorem 2 of this manuscript proves exactly that. If a=∞, W_N→∞, hence dependency [B] gives μ_N~Λ_N→∞, Var C_N~μ_N→∞ and centered normal; the just-noted cumulant bound supplies all fixed moments. Sign reflection and exact C_N+M_N=K, R_N=N−2C_N transfer conclusions to all counts. Replacing any equivalent asymptotic variance normalization by actual standard deviation preserves limit and every fixed moment by deterministic ratio→1. The subsequence principle therefore establishes diverging variance, standard normal limit and all fixed moments on the full sequence.

Conversely, if Λ_N does not tend to infinity then there is a bounded subsequence. By dependency [B] on that subsequence W_N→∞ and Var C_N~Λ_N, so variance stays bounded. Thus variance cannot diverge along the full sequence. Nor can standardized C_N converge to continuous Gaussian. For a rigorous lattice obstruction, each finite variance σ_N²=Var C_N is positive (both an all-real product and a product with a simple nonreal pair occur on nonempty open Gaussian-entry neighborhoods: take first factor restricted to its N×N corner a diagonal distinct real matrix or real simple block with one nonreal conjugate pair and other eigenvalues distinct real, all other effective corners identity, dimensions padded with zero; these are stable under perturbation, with positive Gaussian probabilities). If σ_N bounded by M on the selected subsequence, let u_N be the smallest positive integer multiple of 2πσ_N that is ≥1. Then 1≤u_N≤1+2πM, and for Z_N=(C_N−EC_N)/σ_N, |E exp(iu_N Z_N)|=1 because C_N integer. Extract u_N→u≥1 further. Uniform equicontinuity of these characteristic functions follows E|Z_N|≤1, hence |φ_N(u_N)−φ_N(u)|≤|u_N−u|. Gaussian convergence would imply modulus exp(−u²/2)<1 at fixed u, contradiction. This handles σ_N→0 as well as positive bounded limits. Therefore normal convergence forces Λ_N→∞, and variance divergence is equivalent. Theorem 3 follows.

## 8. Primary sources and prior scope

[1] G. Akemann and S.-S. Byun, *The product of m real N×N Ginibre matrices: real eigenvalues in the critical regime m=O(N)*, arXiv:2201.07668v1, https://arxiv.org/pdf/2201.07668, physical pp.2–5. Their square proportional first/second moments and law of large numbers are prior. The specific fixed-m and proportional-square cases of our bulk law either coincide with their results or the separately audited proportional all-tilt companion, not new counts of a source resolution. The profile theorem concerns arbitrary shape arrays with finite positive total reciprocal width, much broader than m=αN square.

[2] P. J. Forrester and J. R. Ipsen, *Real eigenvalue statistics for products of asymmetric real Gaussian matrices*, Linear Algebra Appl. 510 (2016), DOI10.1016/j.laa.2016.08.015, arXiv:1608.04097, https://arxiv.org/pdf/1608.04097, §3 and §5. Exact both-parity rectangular determinant/skew orthogonal polynomial prior, explicitly relied on. J. R. Ipsen, arXiv:1412.3003, many-factor fixed-size Lyapunov limits, distinct.

[3] The internally dual-reviewed proportional companion *Full counting statistics of real eigenvalues in proportional-length real Ginibre products*, reviewed v2 SHA256 adb42663f9cf6f42ef98989105beec3420ac76fc43fbaa12384370e098c1a4de, includes all-tilt full large-deviation rate and even-boundary factor for square m/N→α. It develops the rounded-Gaussian symbol positivity and normalized trace approach used here. Those square results and the exact prior first/second moments are credited. Our profile argument intentionally does not extrapolate its boundary determinant analysis to arbitrary arrays; (5)–(7) are limited to the displayed complex domains, and (13) depends on already proved boundary fluctuation results rather than new all-real endpoint analysis.

[4] The two separately reviewed boundary-regime papers [A] and [B] in §7 are explicit dependencies. The single-factor polylogarithmic free energy/all cumulants are earlier Byun–Jalowy–Lee–Schehr arXiv:2511.09191v2 Prop2.3(i) Eqs(33)–(34) at τ=0, and Kanzieper et al arXiv:1503.07926 trace-power asymptotics/endpoint; fixed-factor Gaussian fluctuations by FitzGerald–Simm arXiv:2109.00322. Those prior facts are not novel here.

Conventional direct searches for arbitrary rectangular Ginibre products real-eigenvalue critical dimension profiles and CLT returned the original square proportional/finite rectangular papers, adjacent elliptic and truncation ensembles, not matching arbitrary-profile classification. Exact prior WRS and internal repository checks for 2201.07668, growing-subcritical product counts, and proportional count cumulants were provisionally clear before related manuscripts. Supplemental direct WRS catalogue (12,447 works) on “Ginibre rectangular dimension profile” returned zero, and “rectangular Gaussian matrix product Poisson Gaussian” returned one off-target Haar fermionic record WRS-P005815. Thus no matching arbitrary-array critical classification was found in the queried sources; priority remains provisional, not definitive. Both exact mathematical cold audits passed, including replay of the exact reviewed boundary-regime dependency hashes. No practical physical-device, non-Gaussian entry universality, or independent finite Bernoulli model assertion.
