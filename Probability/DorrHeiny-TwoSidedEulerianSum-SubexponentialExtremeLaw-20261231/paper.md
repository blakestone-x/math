# Sharp moving deviations and the full subexponential extreme law for the two-sided Eulerian sum

## Abstract and source scope

For descents D_n and inverse descents D'_n of a uniform permutation on n letters, we establish a sharp moving tail estimate for D_n+D'_n throughout deviations larger than sqrt(n) but smaller than n. Maxima of m_n independent copies have a Gumbel limit throughout m_n→∞, log(m_n)=o(n), with deterministic centering from the quantile of the sum of 2n independent uniforms and scaling by its Cramér tilt. Ordinary Gaussian extreme centering has an explicit shifted limit at log(m_n)~c sqrt(n) and degenerates above this scale. An exact classical Eulerian generating identity yields a uniform tilted lattice local limit theorem.

Dörr–Heiny, arXiv:2309.17314v2, §5 (discussion, p.18), asks the two-sided Eulerian extreme-value question. We address only the SUM in type A, not separate coordinate maxima or other Coxeter families. Bercu–Bonnefont–Fredes–Richou (BBFR), arXiv:2405.13439, published Annals of Applied Probability (2025), Thm4.2 establishes sharp joint rectangular deviations at fixed x,y in (1/2,1); Cor4.2 only gives the LDP for the sum. Their Eq6.3 is precisely the classical generating identity used below. We do not claim either prior result. Recent He WRS-P012103 v1 (Dec22, 2026) already establishes independent Gumbel limits for separate coordinate maxima throughout log(m)=o(n), and a Gaussian-normalized maximum of the SUM in the smaller regime log(m)=o(n^(1/4)), including signed/Coxeter settings. Our contribution is exclusively the larger-range sum maximum in type A, with moving center and exact Gaussian-centering transition. Direct body: https://worldresearchstate.com/research/papers/WRS-P012103/v/1/text.txt .

## 1. Statements

Set T_n=D_n+D'_n+2. Let K(t)=log((exp(t)−1)/t), K(0)=0, the log moment generating function of a U[0,1] variable. For x in (0,1), I(x)=θx−K(θ), where K'(θ)=x uniquely.

**Theorem 1 (sharp moving tail).** Suppose integers k_n satisfy (k_n−n)/sqrt(n)→+∞ and (k_n−n)/n→0. Define θ_n>0 by K'(θ_n)=k_n/(2n). Then

    Pr(T_n≥k_n) ~ exp[−2n I(k_n/(2n))] / [θ_n sqrt(4πnK''(θ_n))].   (1)

This holds for every sequence satisfying the two limits.

**Theorem 2 (full subexponential Gumbel law).** Let m_n→∞ and log(m_n)=o(n); H_n is the maximum of m_n independent copies of D_n+D'_n. Let B_n be the unique upper quantile with Pr(S_{2n}>B_n)=1/m_n, where S_{2n} is the sum of 2n independent U[0,1] variables. Define θ_n>0 eventually by K'(θ_n)=B_n/(2n). Then for each real x,

    Pr{θ_n(H_n−B_n+2)≤x} → exp(−exp(−x)).       (2)

Write L_n=log(m_n), σ_n=sqrt(n/6), and

    a_n=sqrt(2L_n)−[log L_n+log(4π)]/[2 sqrt(2L_n)].

Define Z_n=a_n[H_n−(n−1)−σ_n a_n]/σ_n. If L_n/sqrt(n)→c in [0,∞), then

    Pr(Z_n≤x) → exp[−exp(−x−c²/10)].             (3)

If L_n/sqrt(n)→∞ while L_n=o(n), then Z_n→−∞ in probability. Thus (2) gives a nondegenerate law in a regime where Gaussian centering fails, with an explicit onset of the centering error.

## 2. Exact Eulerian reduction

Let X_n=D_n+1, Y_n=D'_n+1, M_j(z)=E z^(X_j), P_n(s,t)=E[s^(X_n)t^(Y_n)]. The classical two-sided Eulerian identity (Petersen 2013, Thm2; also BBFR Eq6.3) is

    n! P_n(s,t)/[(1−s)^(n+1)(1−t)^(n+1)]
      = Σ_{u,v≥0} binom(uv+n−1,n) s^u t^v.

Initially |s|,|t|<1. With unsigned Stirling numbers [n j], expand the rising factorial, and use the ordinary Eulerian identity Σ_{u≥0}u^j s^u=j! M_j(s)/(1−s)^(j+1). This gives the exact polynomial identity

    P_n(s,t)=Σ_{r=0}^{n−1} c_{n,r}(1−s)^r(1−t)^r
                             M_{n−r}(s)M_{n−r}(t),             (4)
    c_{n,r}=[n n−r] ((n−r)!/n!)².

It extends to all complex s,t. We have c_{n,0}=1 and

    0≤c_{n,r}≤(e²/2)^r/r!.                                    (5)

Indeed [n n−r] is the rth elementary symmetric polynomial in 1,...,n−1, at most (n²/2)^r/r!. The product of the largest r integers from 1,...,n is at least (n!)^(r/n)≥(n/e)^r, by the average logarithm and the integral lower bound for log(n!).

Insertion of the largest letter in a uniform permutation gives a uniform larger permutation and increases the descent count by zero or one, including insertion at either end. Iteration couples X_j≤X_n, so M_j(e^θ)≤M_n(e^θ) for j≤n, θ≥0. On the real diagonal all terms in (4) are nonnegative. With C=e²/2,

    1≤P_n(e^θ,e^θ)/M_n(e^θ)²≤exp[C(1−e^θ)²].                 (6)

For z=e^(θ+iu), since |M_j(z)|≤M_j(e^θ), (4) also gives

    |P_n(z,z)−M_n(z)²|
      ≤ M_n(e^θ)² [exp(C|1−z|²)−1].                           (7)

Both estimates are uniform in n.

## 3. Two univariate estimates

The law of X_n equals that of ceil(U_1+...+U_n) for iid U[0,1] variables. Indeed V_j=(U_1+...+U_j) mod 1 are independent uniforms: conditional on all prior variables, translation modulo one preserves the uniform law. Carries count the floor of the full sum, and exactly the adjacent descents V_j<V_{j−1} for j≥2. Ranks of the V_j give a uniform permutation. Integer equality events have probability zero. Consequently, for θ≥0,

    1≤M_n(e^θ) exp(−nK(θ))≤e^θ.                              (8)

We also need a characteristic-function bound under tilt, uniform in 0≤θ≤1. Write A_j(z)=j! M_j(z)/z, the usual Eulerian polynomial. It has degree j−1 with positive leading coefficient and all roots simple real negative. For completeness, A_1=1, A_2=1+z and

    A_{j+1}(z)=(1+jz)A_j(z)+z(1−z)A'_j(z).

At the successive negative simple roots of A_j, the signs of A_{j+1} alternate. The signs at zero and at minus infinity are opposite to those at the nearest roots, respectively, giving a root in each outside interval and all interior intervals. This accounts for all j roots of A_{j+1}, proving the induction. Factoring the normalized Eulerian generating polynomial into linear factors shows X_j is one plus a sum of independent Bernoulli variables.

At zero tilt Var(X_j)=(j+1)/12 for j≥2: compare adjacent independent continuous uniforms, with individual comparison variance 1/4, covariance 1/6−1/4=−1/12 for neighbors, and independence for non-neighbors. A Bernoulli parameter p changes under tilt to p_θ=e^θ p/(1−p+pe^θ), whose variance is at least e^(−2)p(1−p) for 0≤θ≤1. Also

    |1−p_θ+p_θ exp(iu)|²=1−4p_θ(1−p_θ) sin²(u/2).

Multiplying factors gives an absolute c>0 such that

    |M_j(e^(θ+iu))|/M_j(e^θ)
        ≤ exp[−cj sin²(u/2)]    (j≥2, 0≤θ≤1).                 (9)

## 4. Uniform local limit under vanishing tilt

Let Pr_θ denote the law of T_n=X_n+Y_n tilted by e^(θT_n)/P_n(e^θ,e^θ). Its characteristic function is P_n(e^(θ+iu),e^(θ+iu))/P_n(e^θ,e^θ). For r≤n/2 in (4), apply (9) to each M_{n−r}, M_{n−r}(e^θ)≤M_n(e^θ), and the lower bound (6). The sum of the remaining coefficient factors is bounded by exp[C(1+e)²], from (5). For r>n/2, drop the characteristic suppression and bound the sum by the factorial tail in (5). Thus absolute constants C_1,c_1,c_2>0 give, uniformly in 0≤θ≤1, |u|≤π, for sufficiently large n,

    |E_θ exp(iu T_n)|
     ≤ C_1 exp[−c_1 n sin²(u/2)] + exp[−c_2 n log n].         (10)

Suppose θ=θ_n≥0 tends to zero, and set μ_n=2nK'(θ), s_n=sqrt(2nK''(θ)). The centered characteristic function E_θ exp(iv(T_n−μ_n)/s_n) tends to exp(−v²/2) for each fixed real v. First prove this for two independent copies of tilted X_n: tilt the underlying continuous uniform sum by exp(θ Σ U_i), preserving independence and giving individual density exp(θu−K(θ)). Tilting its ceiling instead changes the underlying law by total variation at most e^θ−1=o(1), since the extra factor exp[θ(ceil(S)−S)] and its mean both lie in [1,e^θ]. Bounded independent triangular arrays of the tilted uniform variables obey the CLT centered by their exact means and scaled by their variances; the two rounding errors are bounded by two. Thus two independent tilted copies have the claimed characteristic-function limit. For the dependent sum (7) with u=v/s_n, (6), and s_n asymptotic in order to sqrt(n), show the difference of their normalized characteristic functions tends to zero.

Fourier inversion now gives the uniform lattice local limit

    sup_{j integer}|s_n Pr_{θ_n}(T_n=j)−φ((j−μ_n)/s_n)|→0,    (11)

where φ is the standard normal density. To detail the uniformity, substitute u=v/s_n in lattice inversion; compare to continuous normal inversion. Their difference, uniformly over j, is bounded by the integrated centered characteristic-function difference on |v|≤πs_n plus the normal tail beyond πs_n, up to a factor 1/(2π). On this interval the first term in (10) is at most C_1 exp(−c_3v²), since sin(|u|/2)≥|u|/π and s_n² is of order n; the second term integrates to zero asymptotically. Pointwise convergence, bounded-interval dominated convergence and Gaussian tail domination give (11). There is no need to identify μ_n as the exact tilted lattice mean.

## 5. Sharp moving deviations

Under Theorem 1, strict convexity of K, K'(0)=1/2 and K''(0)=1/12 imply θ_n→0 and θ_n sqrt(n)→∞. For this tilt μ_n=k_n. Exact tilting gives

    Pr(T_n≥k_n)
      =P_n(e^θ,e^θ)e^(−θk_n)
         Σ_{ℓ≥0}exp(−θℓ) Pr_θ(T_n=k_n+ℓ).

The uniform error in (11) contributes o(1)/[s_n(1−e^(−θ))] to the sum. Under normalized geometric weights (1−e^(−θ))e^(−θℓ), the ratio ℓ/s_n tends to zero in probability, since θs_n→∞. Bounded continuity of φ shows that the sum is asymptotic to 1/(θs_n sqrt(2π)). By (6) and (8), P_n(e^θ,e^θ)=exp(2nK(θ))(1+o(1)). Substitution yields (1).

The corresponding continuous sum S_{2n}=Σ_{i=1}^{2n}U_i has the identical moving tail formula at real thresholds b_n satisfying (b_n−n)/sqrt(n)→∞ and (b_n−n)/n→0, where K'(θ)=b_n/(2n). This follows directly by exponential tilting and Berry–Esseen: centered standardized tilted sums have CDF uniformly within O(n^(−1/2)) of the standard normal, because the uniform tilted variables have uniformly bounded third absolute centered moments and variances bounded away from zero. Integration against v↦e^(−θ s_n v) 1_{v≥0}, which has total variation at most two as a function of v, gives absolute error O(n^(−1/2)). The normal integral is asymptotic to 1/(θs_n sqrt(2π)), by rescaling and dominated convergence. Relative error O(θ) tends to zero. Continuous distributions have no mass at the test's discontinuity.

## 6. Extreme law

The quantile B_n exists uniquely because the continuous sum has positive density on (0,2n). Since m_n→∞, the ordinary CLT implies (B_n−n)/sqrt(n)→∞; a subsequence bounded above would give a positive lower bound on its tail probability. Since log(m_n)=o(n), Chernoff's inequality at each fixed fraction above the mean implies (B_n−n)/n→0.

Thus its tilt θ_n tends to zero and θ_n sqrt(n)→∞. For fixed x put k_n=floor(B_n+x/θ_n)+1. These thresholds satisfy the hypotheses of (1). Their new tilt differs from θ_n by O(1/(nθ_n)), so the ratio of the tilts tends to one, by the mean value theorem and nθ_n²→∞. The differentiable rate exponent b↦2n I(b/(2n)) has derivative equal to its tilt, and second derivative 1/(2nK''(θ))=O(1/n) near these thresholds. Taylor's theorem gives exponent difference x+o(1) between k_n and B_n; integer rounding contributes O(θ_n)=o(1). Comparing (1) to its continuous counterpart at B_n proves m_n Pr(T_n≥k_n)→e^(−x). Independence and (1−u_n)^(m_n)→e^(−a) when m_n u_n→a yield (2), since T_n=D_n+D'_n+2.

## 7. Exact Gaussian-centering transition

The analytic cumulant expansion at zero and Legendre transform give

    K(θ)=θ/2+θ²/24−θ⁴/2880+O(θ⁶),
    I(1/2+y)=6y²+(36/5)y⁴+O(y⁶).

For the second expansion, differentiate K, invert y=θ/12−θ³/720+O(θ⁵) to obtain θ=12y+(144/5)y³+O(y⁵), and integrate θ=I'(1/2+y) from y=0.

For a fixed x in (3), the threshold for a one-copy exceedance of T_n differs by O(1) from n+σ_n(a_n+x/a_n), because the original sum has mean n−1 and the two added units and lattice rounding are bounded. The bounded error changes the rate exponent by o(1). Set z_n=a_n+x/a_n; the fractional threshold shift is y_n=z_n/sqrt(24n). Inserting the expansion gives

    2n I(1/2+y_n)
      =z_n²/2+z_n⁴/(40n)+O(z_n⁶/n²).

The saddlepoint denominator in (1) is asymptotic to z_n sqrt(2π), since θ∼12y_n and K''(θ)→1/12. Direct Gaussian-centering algebra gives m_n exp(−z_n²/2)/(z_n sqrt(2π))→e^(−x). Also z_n⁴/(40n)∼L_n²/(10n). If L_n/sqrt(n)→c<∞, the sixth-order remainder tends to zero and the exceedance probability multiplied by m_n tends to exp(−x−c²/10). Independence yields (3). If L_n/sqrt(n)→∞, L_n=o(n), the quartic correction tends to infinity, while the remainder divided by the quartic correction is O(L_n/n)=o(1); the exceedance probability multiplied by m_n tends to zero for each fixed x. The union bound gives Z_n→−∞ in probability.

## References

* J. Dörr and L. Heiny, arXiv:2309.17314v2, https://arxiv.org/abs/2309.17314, source discussion §5.
* B. Bercu, M. Bonnefont, L. Fredes and A. Richou, *Sharp analysis on the joint distribution of the number of descents and inverse descents in a random permutation*, arXiv:2405.13439, https://arxiv.org/abs/2405.13439, AAP (2025), Thm4.2, Cor4.2 and Eq6.3.
* T. K. Petersen, *Two-sided Eulerian numbers via balls in boxes*, Mathematics Magazine 86 (2013), 159–176, https://arxiv.org/abs/1209.6273, Thm2.
* He, WRS-P012103, https://worldresearchstate.com/research/papers/WRS-P012103/v/1/text.txt, §§1–2. Existing separate-coordinate extreme laws and smaller Gaussian sum range.

All results here are type A and require independent samples of uniform permutations. No claims are made for exponential sample sizes, signed permutations, arbitrary Coxeter families or first separate-coordinate Gumbel limits.
