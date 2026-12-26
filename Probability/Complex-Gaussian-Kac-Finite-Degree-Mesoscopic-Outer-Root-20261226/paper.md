# Complex Gaussian Kac polynomials: exact finite-degree mesoscopic outer-root tail and full radial count laws
26 December 2026. Two independently assigned cold mathematical audits passed on exact frozen source SHA256 42a9e95e45819504186f4471f545ab4eff189729386bf6b8e85aeafcf130d7b5. Primary-source open direction, not an unrestricted solution for all approach rates or all coefficients. No settled priority or external-acceptance claim.

## 1. Source and statement
Lacroix-A-Chez-Toine, Grabsch, Majumdar, Schehr, *Extremes of 2d Coulomb gas: universal intermediate deviation regime*, arXiv:1710.06222, https://arxiv.org/pdf/1710.06222 , p.24 lines2090–2096, explicitly points to the question of an intermediate-deviation regime for the modulus of the largest zero of random Kac polynomials, after explaining the radial Coulomb gas mechanism. This is a related but different model: finite Kac polynomials are not a planar determinantal ensemble with independent radii.

Raphaël Butez, *The largest root of random Kac polynomials is heavy tailed*, arXiv:1704.02761, https://arxiv.org/pdf/1704.02761 , Theorem 1.1 and Corollary 1.2, establishes the fixed-radius limiting distribution and local point process of small roots, and the heavy-tailed limiting largest-root law by reversal. For standard complex Gaussian coefficients, its limiting law is explicit from Peres–Virág, *Zeros of the i.i.d. Gaussian power series: a conformally invariant determinantal process*, Acta Math. 194 (2005), 1–35. We credit this exact infinite-series law, including its independent *radial* zero representation. The result here concerns actual finite-degree polynomials in a shrinking threshold, with relative error and exact prefactor, and a simultaneous mesoscopic count transfer. Neither fixed-radius convergence nor the GAF asymptotic alone justifies this moving-threshold conclusion.

Let \(P_N(z)=\sum_{k=0}^N a_kz^k\), with iid standard complex Gaussian coefficients of density \(\pi^{-1}e^{-|z|^2}\), and let \(M_N=\max\{|z|:P_N(z)=0\}\). Almost surely degree \(N\), no zero at 0. Let \(s_N>0,\ s_N\downarrow0\).

**Theorem A (relative mesoscopic hole and maximal-root law).** If
\[
\liminf_{N\to\infty} N s_N^2>\pi^2/12,
\tag{1}
\]
then
\[
\mathbb P(M_N\le e^{s_N})\sim
\prod_{k\ge1}(1-e^{-2s_N k})
\sim \sqrt{\pi/s_N}\,\exp[-\pi^2/(12s_N)].
\tag{2}
\]
In particular all \(s_N\gg N^{-1/2}\) with \(s_N\to0\) are covered; also \(s_N=c/\sqrt N\) when \(c>\pi/\sqrt{12}\). The sufficient condition (1) is not asserted necessary or optimal. For \(s_N=t N^{-\alpha}\), \(t>0,\ 0<\alpha<1/2\), this gives the actual probability
\[
\mathbb P(M_N\le \exp(tN^{-\alpha}))
\sim \sqrt{\pi/t}\,N^{\alpha/2}
\exp[-(\pi^2/(12t))N^\alpha].
\tag{3}
\]
Thus a continuum of mesoscopic left-tail scalings is identified, not merely the ordered fixed-radius limit. No claim at \(s_N=O(1/N)\), at radius exactly 1, or below the sufficient comparison scale is made.

**Theorem B (actual simultaneous radial-count transfer).** Suppose \(Ns_N^2\to\infty\), and take fixed positive thresholds \(c_1,\dots,c_m\). Let
\[
D_N(c)=\#\{z:P_N(z)=0,\ |z|>e^{cs_N}\}.
\]
Every zero counted with multiplicity. Then the vector of these counts admits a coupling to the vector
\[
D_\infty(c)=\sum_{k\ge1}{\bf1}_{\{U_k<e^{-2cs_N k}\}},
\tag{4}
\]
with common independent variables \(U_k\sim{\rm Unif}(0,1)\), such that the probability of any mismatch is superexponentially small at speed \(1/s_N\):
\[
\limsup_N s_N\log \mathbb P\{\exists j:D_N(c_j)\ne D_\infty(c_j)\}=-\infty.
\tag{5}
\]
Here the companion count vector changes with \(N\); it is not a literal independent-radii representation of the finite roots. In particular,
\[
\left(\sqrt{s_N}\left[D_N(c_j)-\frac1{2c_j s_N}\right]\right)_{j=1}^m
\Rightarrow {\cal N}(0,\Sigma),\quad
\Sigma_{ij}=\frac1{2\max(c_i,c_j)}-\frac1{2(c_i+c_j)}.
\tag{6}
\]
The same CLT holds when centering by actual finite means, and \(s_N\mathbb ED_N(c)\to1/(2c)\), \(s_N\operatorname{Cov}(D_N(c_i),D_N(c_j))\to\Sigma_{ij}\).

The vector \(s_N(D_N(c_j))_{j=1}^m\) satisfies an LDP at speed \(1/s_N\) with good convex rate equal to the Legendre transform of
\[
\Lambda(\theta)=\int_0^\infty
\log\!\left(\int_0^1
\exp\!\left[\sum_{j=1}^m\theta_j{\bf1}_{\{u<e^{-2c_j t}\}}\right]du\right)dt .
\tag{7}
\]
This is the limiting CGF of the infinite-series comparison vector; the LDP transfers by (5). We do **not** assert direct finite-polynomial CGF convergence at arbitrary positive \(\theta\) based merely on this coupling, since counts may be as large as \(N\) on the exceptional event. In the scalar case the expression is \(\Lambda_c(\theta)=-(2c)^{-1}\operatorname{Li}_2(1-e^\theta)\), in particular the zero-count rate is \(\pi^2/(12c)\), agreeing with the stronger relative probability under (1).

## 2. Quantitative truncation coupling for zero counts
The central estimate is elementary quantitative Rouché comparison on a moving circle. Couple
\[
F(z)=\sum_{k\ge0}a_kz^k,\qquad P_N(z)=\sum_{k=0}^N a_kz^k
\]
using the same iid complex Gaussian coefficients. The series is a.s. analytic in the open unit disk. Let \(0<s\le1/2\), \(r=e^{-s}\), and \(d=1-r\). Thus \(c s\le d\le s\) for an absolute \(c>0\). For all \(N\ge1\) define the good coefficient event
\[
E_N=\{|a_k|\le N+k\text{ for every }k\ge0\}.
\]
Since \(\mathbb P(|a_k|>x)=e^{-x^2}\) for standard complex Gaussian,
\[
\mathbb P(E_N^c)\le\sum_{k\ge0}e^{-(N+k)^2}\le C e^{-N^2}.
\tag{8}
\]
On this event, the tail and angular derivative are bounded uniformly on the circle:
\[
\begin{aligned}
\sup_{|z|=r}|F(z)-P_N(z)|
&\le\sum_{k>N}(N+k)r^k\\
&=r^{N+1}\left[\frac{2N+1}{d}+\frac r{d^2}\right]
\le C (N+s^{-1})s^{-1}e^{-Ns}=:T_N(s),\\
\sup_{\vartheta}|\partial_\vartheta F(re^{i\vartheta})|
&\le\sum_{k\ge0}k(N+k)r^k\\
&=\frac{Nr}{d^2}+\frac{r(1+r)}{d^3}
\le C(N+s^{-1})s^{-2}=:B_N(s).
\end{aligned}
\tag{9}
\]
Choose the absolute constants defining \(T_N,B_N\) sufficiently large that both inequalities hold. The derivative estimate follows by termwise differentiation, justified on the strictly interior circle by the absolutely convergent bounds. These are deterministic on \(E_N\).

Choose a deterministic uniform angular grid of mesh at most \(T_N(s)/B_N(s)\), with at most \(C(1+B_N(s)/T_N(s))\) points. If \(\inf_{|z|=r}|F(z)|\le T_N(s)\) and \(E_N\) occurs, one grid point has \(|F(re^{i\vartheta})|\le2T_N(s)\) by the derivative bound. For every deterministic grid point the law of \(F\) there is centered complex Gaussian with variance \(\sum_{k\ge0}r^{2k}=1/(1-r^2)\ge1\), so
\[
\mathbb P\{|F(re^{i\vartheta})|\le2T_N(s)\}\le4T_N(s)^2.
\]
This bound is unconditional; no false conditioned-Gaussian assumption on \(E_N\) is made. By a union bound,
\[
\mathbb P(E_N,\inf_{|z|=r}|F(z)|\le T_N(s))\le C\{T_N(s)^2+B_N(s)T_N(s)\}.
\tag{10}
\]
Since \(T_N(s)/B_N(s)\le C s e^{-Ns}\), the \(T_N^2\) term is absorbed into a constant times \(B_N T_N\).

On the complementary event to (8),(10), \(|F-P_N|\le T_N(s)<|F|\) on \(|z|=r\). Rouché's theorem gives equality of the finite and infinite zero counts inside the disk, with no boundary zeros. Consequently, writing \(K_N(r)=\#\{z:P_N(z)=0,|z|<r\}\), \(K_\infty(r)=\#\{z:F(z)=0,|z|<r\}\),
\[
\boxed{\quad
\mathbb P\{K_N(e^{-s})\ne K_\infty(e^{-s})\}
\le C e^{-N^2}+C(N+s^{-1})^2s^{-3}e^{-Ns}.
\quad}
\tag{11}
\]
The right side may exceed 1 outside the useful regime; inequality remains valid. No independence among discretized evaluations is used. The estimates are simultaneously available for finitely many prescribed radii by the same coupling and a union bound.

To see that exact inversion avoids any issue of outward finite roots, note that the reversed polynomial \(z^NP_N(1/z)=\sum_{k=0}^N a_{N-k}z^k\) has exactly the same law as \(P_N\). Its zeros are reciprocals of the original zeros. Thus for every finite list \(s_j>0\) the vector of actual original counts \(\#\{|z|>e^{s_j}\}\) has exactly the law of \((K_N(e^{-s_j}))_j\). Moreover \(M_N\le e^s\) is equivalent to zero count inside \(e^{-s}\) for the reversed polynomial, including potential equality on the circle. We may couple the reversed law with \(F\) exactly as above. This suffices to prove the asserted joint law comparison; it does not claim that reversing and extending the same polynomial preserves independently supplied tail coordinates on a fixed probability space outside this construction.

## 3. Relative probability and exact prefactor
By Peres–Virág 2005, the zero moduli of \(F\) have the law of independent \(U_k^{1/(2k)}\), \(k\ge1\). Therefore
\[
\mathbb P(K_\infty(e^{-s})=0)=q(s):=\prod_{k\ge1}(1-e^{-2sk}).
\tag{12}
\]
This exact formula is already used in Butez Corollary1.2 for limiting minimum and maximum root moduli. Its small-\(s\) asymptotic, including prefactor, follows from the classical Dedekind eta product and modular transformation (see NIST DLMF §§27.14,23.18):
\[
\eta(\tau)=e^{\pi i\tau/12}\prod_{k\ge1}(1-e^{2\pi i k\tau}),\qquad
\eta(-1/\tau)=\sqrt{-i\tau}\,\eta(\tau).
\]
Set \(\tau=i s/\pi\), so \(q(s)=e^{s/12}\eta(i s/\pi)\) and \(-1/\tau=i\pi/s\). This yields the exact modular rewriting
\[
q(s)=\sqrt{\pi/s}\,e^{-\pi^2/(12s)+s/12}q(\pi^2/s).
\tag{13}
\]
The last product tends to 1, with error \(O(e^{-2\pi^2/s})\), by summing the geometric deficits in the product. Thus \(q(s)\sim\sqrt{\pi/s}\exp[-\pi^2/(12s)]\).

From (11), the absolute error of replacing the finite-degree hole probability by \(q(s_N)\) is at most the bound there. Under (1), choose \(a>\pi^2/12\) with \(Ns_N^2\ge a\) eventually. Then \(s_N^{-1}=O(\sqrt N)\), so its polynomial factors have logarithm \(O(\log N)\). The exponent gap satisfies
\[
Ns_N-\frac{\pi^2}{12s_N}\ge
(1-\pi^2/(12a)) Ns_N\ge c_a\sqrt N.
\]
It tends to infinity faster than \(\log N\). Thus the second term of (11) divided by \(q(s_N)\) tends to zero; the term \(e^{-N^2}\) is smaller still. By inversion and (12),(13) this proves (2) with relative error tending zero. The exact exponential formula (3) follows by substitution, without an interchange of the fixed-radius Butez limit and a shrinking threshold. The argument is valid also for subsequences with oscillating \(Ns_N^2\) satisfying the indicated liminf.

## 4. Superexponentially accurate simultaneous count transfer
For fixed \(c>0\), apply (11) at \(s=c s_N\), eventually at most 1/2. Under \(Ns_N^2\to\infty\), \(s_N^{-1}\le\sqrt N\) eventually, so logarithm of the polynomial factor in (11) is \(O_c(\log N)\). Moreover
\[
\frac{s_N\log N}{Ns_N^2}=\frac{\log N}{Ns_N}\longrightarrow0,
\]
since \(Ns_N\gg\sqrt N\). Multiplying the logarithm of the bound by \(s_N\) gives a quantity tending to \(-\infty\) for the exponential term, and likewise for \(e^{-N^2}\). A finite union over \(c_1,\ldots,c_m\) preserves this conclusion. The common-GAF radial representation in (4) is joint for all these radii. Strictly, (11) couples finite counts to GAF counts whose vector law is (4); this is enough to couple the finite vector to a random vector with that law, or by attaching a regular conditional distribution of its independent \(U\)-representation on a product extension, to realize the exact count formula (4). Only the vector-law coupling is needed. This proves (5). In particular the distributions' total variation distance is exponentially small at rate much faster than \(1/s_N\).

## 5. Central limit, moments and mesoscopic LDP
From (4) for any \(c,c'>0\),
\[
\begin{aligned}
\mathbb E D_\infty(c)&=\sum_{k\ge1}e^{-2cs_Nk}=(e^{2cs_N}-1)^{-1}
=\frac1{2cs_N}+O(1),\\
\operatorname{Cov}(D_\infty(c),D_\infty(c'))
&=\sum_{k\ge1}\{e^{-2\max(c,c')s_Nk}-e^{-2(c+c')s_Nk}\}.
\end{aligned}
\tag{14}
\]
Therefore the scaled covariance tends to the displayed \(\Sigma\). Independent indexed terms in any fixed linear combination of centered counts are uniformly bounded. Their total variance on the \(\sqrt{s_N}\) scale has the finite limit given by (14), and Lindeberg holds, since each scaled summand is bounded by \(C\sqrt{s_N}\). Infinite rows cause no issue: each row has almost surely finitely many nonzero uncentered indicators (summable probabilities), and its independent centered sums converge in \(L^2\); truncate each row at \(K_N\to\infty\) so that its remaining scaled variance tends to zero, for example \(K_N=\lceil s_N^{-2}\rceil\), since tails are geometric. The finite triangular-array CLT and Cramér–Wold give the joint Gaussian limit. When thresholds are distinct, the matrix is positive definite since at each \(t>0\) the ordered Bernoulli indicators in (7) assume all threshold-interval patterns with positive probabilities; any nonzero coefficient vector has nonzero variance. If thresholds repeat, the aliases give corresponding degeneracy. By the coupling (5) the finite polynomial counts satisfy the same CLT with center \(1/(2cs_N)\).

For actual moments, write \(E\) for the exceptional mismatch event in the vector coupling. Then \(\mathbb P(E)\le e^{-C_N/s_N}\) with \(C_N\to\infty\), and in fact (11) gives \(\mathbb P(E)\le{\rm poly}(N)e^{-c_{\min}Ns_N}+Ce^{-N^2}\). Finite counts are bounded by \(N\). Each GAF count has fixed positive integer moments of order \(O(s_N^{-p})\): expand factorial moments by independent Bernoulli products, bound the r-th factorial moment by \((\sum p_k)^r\), then ordinary moments follow. In particular any fixed count product difference of total degree \(p\), comparing finite to GAF vectors, has expectation difference bounded by
\[
N^p C_p\mathbb P(E)+C_{p}s_N^{-p}\mathbb P(E)^{1/2},
\]
by Cauchy–Schwarz on the GAF factors and the deterministic finite bound. Since \(Ns_N\gg\sqrt N\), \(s_N^{-1}\le\sqrt N\), both terms tend to zero faster than any fixed power of \(N^{-1}\). This proves actual mean and covariance conclusions, including negligible differences from the GAF centers and hence CLT with actual finite means. No assumption of uniform integrability from weak convergence alone is used.

For the LDP consider the infinite-series vector \(s_N(D_\infty(c_j))_j\) at speed \(1/s_N\). Its scaled log moment generating function at \(\theta\in\mathbb R^m\) equals
\[
s_N\sum_{k\ge1}\log\mathbb E
\exp\!\left(\sum_j\theta_j{\bf1}_{\{U_k<e^{-2c_j s_N k}\}}\right).
\]
The summand is the continuous function of \(t=s_Nk\) appearing in (7). Indeed for each \(t\) the random variable is obtained by integrating over \(u\in[0,1]\) with nested thresholds; continuity and dominated convergence at threshold equality (null in \(u\)) apply, including \(t=0\). For \(S=\sum_j|\theta_j|\) the expectation is at least \(e^{-S}\); its difference from 1 in absolute value is bounded by \((e^S+1)e^{-2c_{\min}t}\), since all indicators vanish outside a set of that measure. Thus its logarithm is bounded by \(C_S e^{-2c_{\min}t}\). Riemann sums give exactly (7), finite for all real \(\theta\). The derivative in each coordinate has integrand bounded on compact \(\theta\)-sets by the same exponential envelope, so \(\Lambda\) is differentiable everywhere (indeed smooth). Exponential tightness follows by Chernoff for the largest nonnegative count \(s_N D_\infty(c_{\min})\) at fixed positive parameter. The differentiable full-domain Gärtner–Ellis theorem therefore gives a full LDP with good convex rate \(\Lambda^*\). Finite and infinite scaled vectors are exponentially equivalent at speed \(1/s_N\) by (5), so the same LDP holds for the actual finite-polynomial vector. This argument does not require controlling the MGF on the exceptional event and does not claim such finite-MGF convergence.

For one threshold \(c\),
\[
\Lambda_c(\theta)=\int_0^\infty\log(1+(e^\theta-1)e^{-2ct})dt
=\frac1{2c}\int_0^1\frac{\log(1+(e^\theta-1)v)}v\,dv
=-\frac1{2c}\operatorname{Li}_2(1-e^\theta).
\]
The real dilogarithm identity follows by its defining integral for arguments below 1. As \(\theta\to-\infty\), the limit is \(-\pi^2/(12c)\), by integrating \(\log(1-v)/v\) or the known value \(\operatorname{Li}_2(1)=\pi^2/6\). Monotonicity (counts nonnegative) shows \(\Lambda_c^*(0)=\pi^2/(12c)\). The stronger exact relative probability for a no-exceedance event is already proved independently in §3 at its stated wider sufficient condition (1).

## 6. Scope and prior
Original source arXiv:1710.06222 p24 explicitly discusses largest roots of random Kac polynomials as a related open intermediate-deviation direction. We address a genuine mesoscopic moving-threshold range of the finite complex Gaussian Kac model. It is not the same determinantal radial model as that paper, and fixed-GAF limit is prior. Butez arXiv:1704.02761 Corollary1.2 directly provides the exact limiting independent-moduli and hole product from Peres–Virág; its fixed-radius statement alone does not transfer a rare shrinking-threshold probability with relative error. Classical Dedekind modular asymptotic is prior. Related Cook et al. Poisson limits for moduli near the unit circle and Nguyen et al. (SPA 175, 2024, 104386) hole radii around local unit-circle points concern distinct fine local/radial events. Direct current ordinary searches for Kac finite-degree hole probability near boundary, moving cutoff and largest-root intermediate deviations, including Butez references and source, found these predecessors and the conditioned-GAF counting CLT/LDP arXiv:2412.06086 (different infinite process), no exact finite mesoscopic comparison. Live repo search exact 1704.02761 returned none at indexed main 50d0775ae7f61db1073505cc711fe6f0c8591783; no matching Kac largest-root packet. Priority provisional, additional direct archive screening needed.

We make no claim that \(Ns_N^2>\pi^2/12\) is a true physical threshold; it is a sufficient regime for a relative elementary Rouché comparison. In particular the harder closer-to-unit-circle regime and exact finite-degree stability probability at radius 1 remain open here. No real-Gaussian or general iid-coefficient result is implied, since small-ball dimension and infinite power-series hole law differ. We do not assert a universal Gumbel law for the largest Kac root (indeed Butez's heavy-tailed fixed-radius limit rules out that interpretation). The contribution is the explicit exponentially accurate finite/infinite comparison and its mesoscopic consequences.
