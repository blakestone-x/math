# Good–Turing errors beyond Poissonization: the missing dynamic uniform limits and fixed-geometric log-periodic laws

Candidate for independent mathematical and priority review, 27 December 2026. Claims below concern the actual fixed-size multinomial experiment, not independent Poisson sampling.

## Source and scope

J. Chang, M. Grabchak, J. Zhang, Confidence Intervals Using Turing's Estimator: Simulations and Applications, arXiv:2503.14313v2 (10 July 2026), https://arxiv.org/pdf/2503.14313, journal DOI 10.1080/02664763.2026.2705587. The journal landing page corroborates publication but the full journal body was inaccessible; all numbered statements here refer to the exact v2 PDF. Section 4, pp.11–12, explicitly leaves the dynamic uniform cases K=floor(n^γ), γ=1,r≥1, and γ>1,r=0 unresolved. For the setting γ=1.5,r=3, pp.11–12 conjecture Normal CI coverage tends one, based on preliminary simulations reporting 82/100 and 93/100 at n=10^7 and 10^8. Section 4, p.14, also conjectures nonexistence of the fixed-geometric limit of s²_{r,n}. Theorem A below answers the first two gaps, identifies a previously known r=0 normalization not used correctly in the stated Eq.(3), and gives a counterexample to the printed coverage conjecture. Theorem B resolves the geometric conjecture and gives the actual complete family of subsequential error distributions.

Prior: Esty, Ann. Statist. 11 (1983), 905–912, and Zhang–Zhang, Ann. Statist. 37 (2009), 2582–2595, DOI 10.1214/08-AOS658, https://arxiv.org/abs/0908.3440, already establish the corrected r=0 Gaussian law where EN1/n stays bounded away from one. Their variance is EN1(1−EN1/n)+2EN2, not the uncorrected Poisson variance. This is explicitly credited: this r=0 positive-load Gaussian is prior. Z. Zhang, *A multivariate normal law for Turing’s formulae*, Sankhya A 75 (2013), 51–73, DOI 10.1007/s13171-012-0019-3, §2 and §4 Theorems 4.1–4.2 (author preprint https://math.charlotte.edu/wp-content/uploads/sites/909/2024/06/2012_01-1.pdf), already proves fixed-population multivariate normal limits, adjacent-order covariance, matrix whitening, and uses conditional Poisson inversion/heavy-light decomposition. Those methods and fixed-population results are prior. Chang–Grabchak, Bernoulli 29 (2023), 3369–3395, DOI 10.3150/23-BEJ1587, supplies scalar higher-order Gaussian and shifted Poisson limits under its conditions, including source's known polynomial sparse cases r≥1. The present source itself explicitly states existing conditions do not settle the listed dynamic positive-load higher-order and sparse missing-mass gaps. Ordinary finite occupancy conditional CLTs and collision laws are classical techniques, not claimed new. The distinction is the fixed-total projected covariance in the nonvanishing-load triangular regime, sharper sparse r=0 fluctuation scale where prior standardizations fail, exact degenerate-interval coverage and geometric phase law. Zhang 2018, DOI 10.1002/9781118445112.stat08084, Thm3, is cited by the source for oscillation of a related quantity; its precise text not directly accessible. Fixed-geometric failure of relative consistency is known (Ohannessian–Dahleh 2012 and later works), not claimed new. Current conventional exact source/author and indexed specialist searches revealed no exact follow-up resolving these explicitly open July 2026 examples. The live math repository code search for source ID 2503.14313 and Grabchak gave zero immediately before freeze, other Turing-estimator matches unrelated. Specialist archive exact full coverage unavailable and priority provisional.

## 1. Definitions and exact assertions

Let N_j be the number of categories seen exactly j times in n iid observations. For a probability vector (p_i), possibly depending on n, write M_r=∑p_i 1_{Y_i=r}, \hat M_r=(r+1)N_{r+1}/n, and the error S_r=n(\hat M_r−M_r), r a fixed nonnegative integer. These are precisely the source π_{r,n},T_{r,n} and normalized difference. Its variance proxy Eq.(2) is
\[
s_r^2=\sum_i e^{-np_i}(np_i)^{r+1}(r+1+np_i)/r!,
\quad \hat s_r^2=(r+1)^2N_{r+1}+(r+1)(r+2)N_{r+2}.
\]
Normal CI (5) is \hat M_r ± z\hat s_r/n clipped to [0,1], where z>0 is the desired two-sided Gaussian quantile; it is {0} when \hat s_r=0. Poisson CI (8) has strictly positive upper endpoint C_{r,z}/n when N_{r+1}=0; the Heuristic CI switches to this when \hat s_r< a fixed positive threshold.

**Theorem A.** For uniform sampling on K=K_n categories, let λ=n/K.
1. If λ→l∈(0,∞), then for every finite list of distinct nonnegative orders, the vector S/√K converges to a centered multivariate normal with covariance entries
\[
\Sigma_{rr}=l\,b_r(r+1+l-b_r),\qquad b_r=e^{-l}l^r/r!,
\]
\[
\Sigma_{rs}=-l\,b_rb_s-l^2 b_r\,1_{\{s=r+1\}}\quad (s>r).
\]
In particular at γ=1, K=n, source Eq.(3) has limit variance 1−b_r/(r+2), not one. With l possibly any positive finite limit, the correct variance estimator is
\[
\hat v_r=\hat s_r^2-\frac{((r+1)N_{r+1})^2}{n},
\quad S_r/\sqrt{\hat v_r}\Rightarrow N(0,1).
\]
It is nonnegative always and positive with probability tending one. The source Eq.(9) subtracts only N_{r+1}²/n, which agrees with the correct estimator at r=0 but not r≥1. The original Normal CI's limiting coverage is 2Φ(z/\sqrt{1-b_r/(r+1+l)})−1, and corrected Normal coverage is exactly the intended 2Φ(z)−1. These are asymptotic not exact finite-sample coverage statements.
2. If λ→0, put A=n²/K=nλ. For r=0:
   * A→∞: S_0/√(2A)⇒N(0,1), and \hat v_0/(2A)→1 in probability.
   * A→a∈(0,∞): S_0⇒a−2P with P~Pois(a/2).
   * A→0: S_0/A→1 in probability (a rare large negative error remains possible).
   Throughout λ→0 one has S_0/\hat s_0→0 in probability and Normal CI limiting coverage one. Thus for fixed γ>1 the first three cases occur at γ<2, γ=2, γ>2. The uncorrected confidence interval has inappropriate scale even where normal limits hold; source r=0,γ=1.5 has limit one for its coverage, as suggested numerically.
3. If λ→0 and Kλ^{r+1}→0 for r≥1, the Normal CI coverage tends along any subsequence on which Kλ^r→b∈[0,∞] to exp(−b/r!) (exp(−∞)=0), whereas Poisson and Heuristic coverage tend one. In particular for K=floor(n^γ), r≥2 and γ>1+1/r, the Normal coverage is 0 for γ<1+1/(r−1), e^{−1/r!} at equality, 1 above; for r=1 and γ>2 it is 0. The source's γ=1.5,r=3 conjectured limit one is false: it is e^{−1/6}≈0.84648. If 0<γ<1, all these CIs have coverage tending one because all cells are occupied more than r+2 times with probability tending one.

**Theorem B.** For fixed geometric p_i=p q^{i-1}, p∈(0,1), q=1−p, let b=−log q>0 and m_n=floor(log(np)/b), t_n=np q^{m_n}∈[1,1/q). If t_n→t along any subsequence, then jointly for every fixed finite list of orders,
\[
S_r\Rightarrow Z_r(t)=\sum_{j\in\mathbb Z}\big[(r+1)1_{\{P_j=r+1\}}-tq^j1_{\{P_j=r\}}\big],
\quad P_j\text{ independent Pois}(tq^j).
\]
The series converges absolutely a.s. and in L², and the limit vector is centered. Moreover
\[
s_r^2\to H_r(\log t),\quad
H_r(u)=\sum_{j\in\mathbb Z}h_r(e^{u-bj}),\quad
h_r(x)=e^{-x}x^{r+1}(r+1+x)/r!.
\]
The periodic continuous H_r has period b and nonzero Fourier coefficients at every integer frequency, so is nonconstant for every p∈(0,1) and r≥0. Consequently both s_r² and the law of S_r fail to converge along the full sequence of integers n. All the phase limits are attained (the endpoints t=1 and t=1/q represent the same law by shifting j). This gives the stated geometric conjecture plus full subsequential laws, not a universal single normal or Poisson limit.

## 2. Positive finite load: the fixed-total covariance projection

Independent Pois(λ) variables P_1,...,P_K conditioned on ∑P_i=n have exactly the uniform multinomial law. Let f_r(P)=(r+1)1_{P=r+1}−λ1_{P=r}. The balance identity (r+1)b_{r+1}(λ)=λ b_r(λ) yields Ef_r=0. Direct calculations, with Y~Pois(λ), give
\[
\operatorname{Var}(f_r)=λ b_r(λ)(r+1+λ),\quad
\operatorname{Cov}(f_r,Y)=λ b_r(λ).
\]
For s>r, the supports overlap only when s=r+1; there the product is −(r+1)λ1_{\{Y=r+1\}}, so the covariance is −λ² b_r(λ). Subtracting the projection onto the total-count direction (variance λ) gives precisely the announced covariance.

Here is a direct conditional limit proof avoiding any assumption that ordinary joint weak convergence allows conditioning on a vanishing-probability event. For a fixed vector T of Fourier variables, put F=T·f(Y). The conditional characteristic function of S/√K is the ratio
\[
\frac{\int_{-\pi}^{\pi} (\mathbb E e^{iF/\sqrt K+iu(Y-λ)})^K du}
{\int_{-\pi}^{\pi}(\mathbb E e^{iu(Y-λ)})^Kdu}.
\]
The centered exponent is valid despite nonintegral λ since Kλ=n is integral. For u=v/√K, the numerator power converges to exp[−Var(F_l+vY_l)/2], denominator to exp(−lv²/2). The expansions follow from bounded F, uniform Poisson third moments and λ in a compact positive interval; F_l denotes the same fixed linear combination with λ replaced by l. For domination take independent copies Y,Y' and F,F'. Then
\[
1-|\mathbb E e^{iF/\sqrt K+iu(Y-λ)}|^2
=2\mathbb E\sin^2((u(Y−Y')+(F−F')/\sqrt K)/2).
\]
The inequality sin²(A+B)≥(1/2)sin²A−B² follows from sin A=sin(A+B)cos B−cos(A+B)sin B and (x+y)²≤2x²+2y². Hence this deficit is at least half of the Poisson-only deficit minus C/K. The latter deficit is 1−exp(2λ(cos u−1))≥c u² on [−π,π], uniformly λ in the compact interval. Therefore the numerator integrand modulus is bounded by C'e^{-c'Ku²}; the same holds without F. Under v=√K u dominated convergence applies. Gaussian integration gives exactly exp(−(Var F_l−Cov(F_l,Y_l)²/l)/2), completing Cramér–Wold. Each diagonal variance is strictly positive, since residual variance zero would force f_r(Y) affine in Y on all nonnegative integers, impossible for nonzero finite-support f_r.

For empirical consistency, single-cell binomial occupancy tends b_j(l). Two distinct cells' count vector converges to independent Pois(l), as follows directly by multinomial probabilities. Thus Var(N_j/K)→0 and N_j/K→b_j(l). The stated \hat v_r/K→Σ_rr follows from the balance identity and Kλ=n. Nonnegativity of \hat v_r follows from (r+1)N_{r+1}≤n (and more directly N_{r+1}≤n) in the subtraction from (r+1)²N_{r+1}. This gives Slutsky and the original proxy limiting variance ratio. Clipping cannot change coverage because M_r∈[0,1]. The limit laws are continuous at the coverage thresholds. This also explains why the known r=0 prior cannot justify the uncorrected Eq.(3) at λ=1: the prior standardizes by its projected variance. In positive-load regimes the source assertion that Eq.(9) is asymptotically equivalent to (5) is not valid; it requires additional conditions under which the subtracted fraction is negligible.

## 3. Sparse missing mass: a centered collision correction

Let C=∑_{a<b}1_{\{X_a=X_b\}}=∑_j {j\choose2}N_j. Pair indicators for two different unordered pairs are independent, even sharing one ball, by uniform sampling, so
\[
EC={n\choose2}/K,\qquad \operatorname{Var}C={n\choose2}K^{-1}(1-K^{-1})\sim A/2
\]
when λ→0 and A→∞. Conservation of balls and occupied categories gives N1=n−∑_{j≥2}jN_j, N0=K−n+∑_{j≥2}(j−1)N_j. Therefore
\[
S_0=A-2C+R,\quad R=\sum_{i=1}^K h(Y_i),\quad
h(j)=j(j−1)-[j+λ(j−1)]1_{\{j≥2\}}.
\]
A crucial point is to center R, not simply discard all triples: their deterministic mean can exceed the fluctuation scale.

For the variance, replace one independent ball by an independent copy. The change in R is bounded by the absolute increments |h(B+1)−h(B)| at the old and new categories, where B counts those among remaining n−1 balls. We have increments zero at B=0, −λ at B=1 and O(B+λ) for B≥2. Each random chosen category is uniform independent of remaining balls, so B~Bin(n−1,1/K), even if the two chosen categories coincide (in which case actual change zero). From EB(B−1)=O(λ²) and B²1_{\{B≥2\}}≤2B(B−1), the expected squared increment is O(λ²) for λ≤1. Efron–Stein gives Var R=O(nλ²)=o(A). Furthermore the exact bias is
\[
ES_0=n(1-1/K)^{n-1}-n(1-1/K)^n=λ(1-1/K)^{n-1}.
\]
It is o(√A) when A→∞, and hence only a centered collision CLT remains.

Reveal the balls one by one; let D_j be the number of prior balls matching the j-th ball minus (j−1)/K. These are martingale differences summing C−EC. Write C_m for the collision count by time m. Their conditional variance is
\[
E[D_j^2|\mathcal F_{j-1}]=(j−1+2C_{j−1})/K-(j−1)^2/K^2.
\]
The sum of first terms (j−1)/K is ∼A/2, the deterministic subtraction is O(n³/K²)=o(A), and the nonnegative random term has expectation O(n³/K²)=o(A). Thus conditional quadratic variation divided by A/2 converges to 1 in probability. Unconditionally the number of matches of ball j is Bin(j−1,1/K) by conditioning on its color. Its fourth centered moment is O((j−1)/K) uniformly λ≤1, by the binomial fourth-moment formula. The sum of fourth moments is O(A); divided by A² it tends zero, implying the martingale Lindeberg condition. The standard martingale CLT yields (C−EC)/√(A/2)⇒N(0,1); the centered residual and exact bias give the claimed S_0 law.

For the variance estimator note n−N1=2N2+∑_{j≥3}jN_j. Expected ∑_{j≥3}j²N_j=O(nλ²) using j²≤(3/2)j(j−1)(j−2) for j≥3 (any larger absolute fixed constant also works). Hence N2=C+o_P(A) and n−N1=2N2+o_P(A), so N2/A→1/2 if A→∞. Write d=n−N1. Then \hat v_0=N1+2N2−N1²/n=d+2N2−d²/n=4N2+o_P(A), as required.

If A→a∈(0,∞), triples vanish with probability tending one since expected ∑_j {j\choose3}N_j=O(n³/K²)=o(1). To prove C⇒Pois(a/2), expand fixed factorial moments in ordered lists of distinct unordered ball-pairs. Disjoint edges contribute (n)_{2k}/(2^kK^k)→(a/2)^k. For each non-disjoint graph of k distinct edges, v vertices and c nontrivial components, event probability K^{−(v−c)} and O(n^v) possible labelings. Since K∼n²/a and some component has at least three vertices, 2c−v<0, giving o(1). There are finitely many graph types; all factorial moments converge, determining the Poisson law. On no triples, S_0=A−(2+λ)C, proving the shifted Poisson limit. If A→0, no collision with probability tending one by EC→0; then S_0=A exactly, giving relative deterministic limit.

In all λ→0 cases N1/n→1 and N2/n→0 by expected repeated-ball count O(nλ) and Markov. Thus \hat s_0/√n→1. In the diverging-A case S_0=O_P(√A)=o_P(√n), in bounded-A cases S_0=O_P(1); subsequential compactification A∈[0,∞] covers nonconvergent A. This proves original Normal CI coverage→1 for any fixed z>0.

## 4. Exact degenerate-interval coverage

For any fixed j≥1 with λ→0, direct binomial expectation gives EN_j∼Kλ^j/j!. The multinomial factorial moment of order h for distinct categories is
\[
E(N_j)_h = (K)_h \frac{(n)_{hj}}{(j!)^hK^{hj}}
                 (1-h/K)^{n-hj}.
\]
If K→∞, n→∞, λ→0, this is asymptotic to (Kλ^j/j!)^h. Therefore N_j→0 in probability when Kλ^j→0; if Kλ^j→b∈(0,∞), factorial moments give N_j⇒Pois(b/j!); and if Kλ^j→∞ the first two factorial moments give N_j/EN_j→1 in probability. At b=0 the same zero-probability formula applies.

Assume Kλ^{r+1}→0, r≥1. Then N_{r+1},N_{r+2} vanish whp, so Normal CI is exactly {0}. True M_r=N_r/K; hence coverage differs from P(N_r=0) by o(1), giving Theorem A.3. The actual Poisson CI at T=0 has upper endpoint constant positive divided by n; but E(nM_r)=λEN_r∼Kλ^{r+1}/r!→0, so this CI covers whp, and the Heuristic selects it whp. For γ<1, a union bound for count at most r+2 over categories is O(K(1+λ^{r+2})e^{-λ+O((r+2)/K)})→0 using K=floor(n^γ), λ∼n^{1−γ}; all relevant occupancies vanish, so coverage one. This establishes the stated numerical discrepancy exactly: γ=1.5,r=3 gives Kλ³→1, Kλ⁴→0. Thus the exact coverage limit is exp(−1/6), not the conjectured one. The finite simulations can fluctuate around this limit; there is no suggestion of numerical misconduct.

## 5. Geometric phase and full laws

Write x_i=npq^{i-1}, j=i−1−m_n, so x_i=t_nq^j with j≥−m_n. In the Poissonized experiment at mean n the category counts are independent Pois(x_i). A summand f_r(P;x) has mean zero by the same Poisson balance, second moment h_r(x), and expected absolute value 2e^{-x}x^{r+1}/r!. For any finite set of r, these quantities are summable uniformly over t∈[1,1/q], since x_j decays geometrically as j→+∞, and tends to infinity geometrically with exponentially suppressed polynomial factors as j→−∞. Thus the two-sided independent series exists absolutely a.s. and in L², and finite windows converge along t_n→t while the discarded tails vanish uniformly in L². In particular the Poissonized S vector (using coefficient x_i=n p_i fixed at target sample size) converges to the stated phase law.

To return to exactly n samples, couple an independent M~Pois(n) with an infinite iid label sequence and evaluate at M or n, always keeping coefficient x_i=np_i. On |M−n|≤d_n=floor(n^{2/3}), which has probability→1 by Chebyshev, these two vectors agree if none of the d_n lower/upper additions change a count indicator of level r or r+1. An increment can alter it only when the previous count equals r−1,r,r+1 (omit negative levels). For k in [n−d_n,n+d_n], expected probability that the next label changes any monitored indicator is bounded by
\[
\sum_{i}\sum_{a=0}^{R+1}p_i\Pr(\operatorname{Bin}(k,p_i)=a)
\le C_R n^{-1}\sum_i\sum_{a=0}^{R+1} x_i^{a+1} e^{-x_i/2}
=O_R(1/n).
\]
Indeed binomial probability ≤(kp_i)^a/a!·e^{−p_i(k−a)}; k−a≥n/2; k/n bounded. The last sum is uniformly bounded by geometric phase summability. A union bound over at most 2d_n additions shows exact agreement with probability→1. This directly couples the fixed-size law to the Poissonized phase without needing conditional approximation or moment uniformity. In particular S_r has all the announced distributional phase limits.

The source Eq.(2) in geometric case is s_r²=∑_{j≥−m_n}h_r(t_nq^j), whose full bilateral extension has uniformly vanishing omitted left tail. Let H_r(u)=∑_{j∈Z}h_r(e^{u-bj}), periodic positive continuous by uniform convergence on one period. For integer k, frequency ω_k=2πk/b, period unfolding and x=e^u give
\[
\frac1b\int_0^b H_r(u)e^{-iω_ku}du
=\frac{1}{b\,r!}\int_0^\infty e^{-x}x^{r-iω_k}(r+1+x)\,dx
=\frac{(2r+2-iω_k)\Gamma(r+1-iω_k)}{b\,r!}.
\]
Gamma has no zeros (e.g. Euler reciprocal product); the linear factor is never zero. Consequently each coefficient is nonzero, particularly k=1, and H_r is not constant. The phase t can approach any interior point by taking n nearest to t q^{-m}/p as m→∞; then m_n=m for sufficiently large m. Continuity and periodicity include endpoint phase law. The variance of Z_r(t) is exactly H_r(log t) by independent mean-zero summands in L², so two differing phases yield distinct distributions as well as distinct variance proxy limits. This proves nonexistence of the full limiting law, without asserting a moment convergence for the dePoissonized error that was not needed.

## 6. Practical implications and limitations

The missing positive-load joint CLT and sparse r=0 limits are for the dynamic **uniform** model, not arbitrary triangular probability arrays. The corrected studentization is valid for positive finite load and sparse r=0 with diverging collision count; it does not force normality in finite-collision or no-collision regimes. In the over-sparse higher-order regime the Normal interval can be exactly degenerate with asymptotic zero coverage even though its nominal level is 95%; the source's Poisson alternative avoids this by giving a positive upper endpoint. These are exact model-specific asymptotic results, not an empirical authorship-validation claim. For fixed geometric distributions one can compute the subsequential law by truncating independent Poisson counts with quantitative summable tail error; no assertion that practical interval coverage at every phase has a simple closed formula, because exact threshold atoms may matter.
