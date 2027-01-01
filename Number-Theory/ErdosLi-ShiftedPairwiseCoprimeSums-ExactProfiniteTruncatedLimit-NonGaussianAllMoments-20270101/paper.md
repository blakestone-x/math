# The truncated Erdős–Kac question for shifted pairwise-coprime sums: an exact non-Gaussian profinite law

Blake Stone — January 1, 2027

## Abstract

Eric Li's Question 4.19 (arXiv:2606.17955v2) asks for the limiting distribution of the centered truncated self-rough sum in the shifted reciprocal-coprime problem of Erdős. We determine this limit for every diverging cutoff with logarithmic exponent tending to zero. The law is an explicit convergent weighted series of dependent indicators of independent uniform prime residues. Convergence holds in distribution and in every fixed moment, with a quantitative Wasserstein approximation. The law is nondegenerate, non-Gaussian and unbounded in both directions; in particular it is not an ordinary Erdős–Kac law. This does not assert existence of a limiting distribution for the full untruncated sum.

## 1. Setup and theorem

For \(d\ge2\), let \(V(d)=\prod_{q\le d}(1-1/q)\), over prime \(q\); set \(V(1)=1\). For integers \(N\ge3\) and \(Y<N\), let \(n\) be uniform on \(N<n\le2N\), and put
\[
 Z_{N,Y}=\sum_{1\le d\le Y}
   \frac{\mathbf1_{\{P^-(n-d)>d\}}-V(d)}d .                     \tag{1}
\]
Li's Question 4.19 asks for the law of (1) for \(Y=N^{\beta_N}\) in his truncation range. We allow all \(Y=Y_N\to\infty\) with \(\log Y/\log N\to0\).

Independently for each prime \(q\), choose \(X_q\) uniformly from \(\mathbb Z/q\mathbb Z\). Define
\[
 I_d=\prod_{q\le d}\mathbf1_{\{X_q\ne d\bmod q\}},\quad I_1=1,
 \qquad Z_K=\sum_{d\le K}\frac{I_d-V(d)}d.                      \tag{2}
\]
Equivalently \(X\) is Haar uniform in the profinite integers, and only its prime residues are used. No independence between the variables \(I_d\) is claimed.

**Theorem 1.** The series \(Z_K\) converges in \(L^p\) for every finite \(p\ge1\) to a single real random variable \(Z\), of mean zero. For absolute constants \(C,c,c'>0\),
\[
 \|Z\|_p\le C\log(p+1)\quad(p\ge2),\qquad
 \Pr(|Z|>u)\le C\exp(-c e^{c'u})\quad(u\ge0).                   \tag{3}
\]
For every \(Y_N\to\infty\) with \(\log Y_N=o(\log N)\), the random variables (1) converge to \(Z\) in law and in every fixed absolute and ordinary integer moment. More precisely, for each fixed \(p\ge2\), there are constants \(C_p,c_p>0\) such that if \(16\le K\le Y<N^\theta\), where \(\theta>0\) is an absolute sufficiently small constant, then
\[
 W_p(\operatorname{Law}(Z_{N,Y}),\operatorname{Law}(Z))
 \le C_p\left[
 K^{-1/p}+\exp\!\left(-c_p\frac{\log N}{\log Y}\right)
 +(1+\log\log N)N^{-1/(3p)}
 +(1+\log\log K)\min\{1,P(K)/N\}^{1/p}
 \right],                                                     \tag{4}
\]
where \(P(K)=\prod_{q\le K}q\). In particular choosing a cutoff \(K\to\infty\), \(K\le Y\), with \(P(K)\le N^{1/2}\) proves the convergence without any prescribed speed for the sequence \(\beta_N\).

The law is nondegenerate and non-Gaussian, with unbounded support in both directions. It is determined explicitly by finite rational measures: the \(K\)-approximation assigns the mass \(1/P(K)\) to each value in (2) when \(X\) ranges over the integers modulo \(P(K)\), with multiplicities, and \(W_p(\operatorname{Law}(Z_K),\operatorname{Law}(Z))\ll_p K^{-1/p}\). Its variance is the limit of the finite sums of exact local covariance terms below. A coarse triple-exponential lower bound for both tails is given in §5, not asserted sharp.

## 2. Haar covariance and tail convergence

For \(d<e\), \(h=e-d\), independence across primes gives
\[
 \mathbb E I_d=V(d),\qquad \mathbb E I_dI_e
 =V(d)V(e)C_d(h),
\]
where the finite correlation factor is
\[
 C_y(h)=\prod_{\substack{q\le y\\q\nmid h}}\left(1-\frac1{(q-1)^2}\right)
         \prod_{\substack{q\le y\\q\mid h}}\frac q{q-1}.          \tag{5}
\]
For use below recall the exact finite cancellation from Li's Lemma 4.6: expand \(C_y(h)=\sum_{r\mid P(y)}a_r\mathbf1_{r\mid h}\) with \(a_r\ge0\). For every prime the average of its factor over residues is 1, so
\(\sum_r a_r/r=1\) and \(\sum_r a_r=C_y(0)=1/V(y)\).
Consequently
\[
 \sup_{H\ge0}\left|\sum_{h=1}^H(C_y(h)-1)\right|
 \le 1/V(y)\ll\log(2y).                                       \tag{6}
\]
The prime 2 factor vanishes for odd h; the cancellation includes this exact vanishing. It is not an absolute-value estimate of covariance.

For integers \(b>a\ge16\), whether or not \(b\le a^2\), partial summation over \(e>d\) against the decreasing weight \(V(e)/e\) gives
\[
 \left|\sum_{d<e\le b}\frac{V(e)}e(C_d(e-d)-1)\right|\ll1/d .
\]
Here and below \(d>a\), and the constant is independent of b. Multiplying by \(V(d)/d\) and summing all such d bounds the signed off-diagonal contribution to the variance of \(\sum_{a<d\le b}(I_d-V(d))/d\) by \(O(1/a)\). The diagonal is bounded by \(\sum_{d>a}1/d^2\ll1/a\). Thus
\[
 \left\|\sum_{a<d\le b}(I_d-V(d))/d\right\|_2\ll a^{-1/2}.       \tag{7}
\]
In particular \(Z_K\) is Cauchy in \(L^2\), and the limit has mean zero.

The deterministic sieve bound is also valid for every finite pattern of residues \(X_q\) and every interval \(D<d\le2D\): it removes one arbitrary residue modulo each prime \(q\le D\). Applying the same upper-bound (dimension one) sieve as in [B, §1] bounds the surviving count by \(O(D/\log D)\) independently of those residues. This proves the uniform deterministic bound
\[
 \left|\sum_{a<d\le b}(I_d-V(d))/d\right|\ll1
 \quad(16\le a<b\le a^2).                                     \tag{8}
\]
No assertion about all infinite patterns simultaneously is necessary, but the estimate actually holds for each such pattern, since it uses finitely many residues.

Interpolate the bounded random variable in (8) with (7). For real \(p\ge2\), on each band
\[
 \left\|\sum_{a<d\le b}(I_d-V(d))/d\right\|_p\ll a^{-1/p}.       \tag{9}
\]
All implicit constants are uniform in p. For any \(b>K\ge16\), partition \((K,b]\) into \((K,K^2],(K^2,K^4],\ldots\) and the last possibly partial band. Minkowski bounds the tail by
\(C\sum_{j\ge0}K^{-2^j/p}\ll_p K^{-1/p}\) for fixed p. Hence \(Z_K\) is Cauchy in every fixed \(L^p\); uniqueness in probability identifies all these limits with the \(L^2\) limit. Summing the bands from 16 upward also yields \(\|Z\|_p\ll\log(p+1)\), since the terms \(16^{-2^j/p}\) have that sum. Markov with \(p=\exp(u/(2C))\) establishes (3) after adjusting constants for bounded u.

The exact variance is given by
\[
 \operatorname{Var}(Z)=\lim_{K\to\infty}
 \left[\sum_{d\le K}\frac{V(d)(1-V(d))}{d^2}
 +2\sum_{d<e\le K}\frac{V(d)V(e)}{de}(C_d(e-d)-1)\right].         \tag{10}
\]
The limit is in the stated triangular truncation convention, with error bounded as a consequence of (7) and uniform bounded \(L^2\) norms. No termwise absolute convergence of the double covariance sum is assumed.

## 3. Transfer to integers and quantitative Wasserstein approximation

We detail the use of the unconditional variance/moment method of [B] to make explicit why no fixed-power two-point Buchstab asymptotic is needed.

For any band \(B=(a,b]\), \(16\le a<b\le a^2\), \(b<N^\theta\), define the centered integer sum
\[
 S_B(n)=\sum_{d\in B}\frac{\mathbf1_{\{P^-(n-d)>d\}}-V(d)}d.
\]
The same deterministic pointwise bound used in [B] gives \(|S_B(n)|\le C\). The dimension-two beta-sieve fundamental lemma, at level \(N^{1/2}\), gives one- and two-point relative local errors \(O(\exp[-c\log N/\log b])\), plus uniform additive \(N^{-1/2+o(1)}\). This is the standard large-s form stated in Li's Lemma 4.3 and Appendix A, with \(g(q)\le2/q\), dimension bound from Mertens, and CRT level remainder \(O(\sum_{r\le N^{1/2}}2^{\omega(r)})\). Inadmissible odd differences are exactly zero and require no sieve estimate. Take \(\theta\) sufficiently small to ensure the sieve parameter exceeds its fixed threshold.

Summing the signed off-diagonal main terms using (6), and the absolute relative-error terms using the nonnegative local product sum \(O(1)\) on a band, yields [B, equations (11)–(12)]:
\[
 \|S_B\|_{L^p(N<n\le2N)}\ll
 a^{-1/p}+\exp\!\left(-\frac{c\log N}{p\log b}\right)
 +N^{-1/(3p)}\quad(p\ge2).                                    \tag{11}
\]
The bound for the nonnegative local product sum follows by adding the \(O(1/a)\) signed correction to the square of the band one-point mass, which is \(O(1)\) by Mertens. Thus the relative errors do not cost a global \((\log\log Y)^2\) factor. The constant in (11) is independent of a,b,N,p.

To bound the integer tail \((K,Y]\), use logarithmically dyadic bands formed *downward* from \(b_0=Y\), \(b_j=Y^{2^{-j}}\), stopping immediately before the first lower endpoint falls below K. Include the final partial band with lower endpoint K and upper endpoint at most \(K^2\); if a full band lands at K this final band is empty. The number of terms is at most \(O(1+\log\log N)\). The lower endpoints in reverse order at least double on the logarithmic scale, apart from the final partial-band pair which can repeat near K. Therefore
\(\sum a^{-1/p}\ll_p K^{-1/p}\). The successive upper logarithms halve, so
\[
 \sum_j\exp\!\left(-\frac{c\log N}{p\log b_j}\right)
 \ll_p\exp\!\left(-c_p\frac{\log N}{\log Y}\right)
\]
uniformly when \(Y<N^\theta\); the final partial band is included in this list. Summing (11) by Minkowski proves
\[
 \|Z_{N,Y}-Z_{N,K}\|_p\ll_p K^{-1/p}
 +\exp(-c_p\log N/\log Y)+(1+\log\log N)N^{-1/(3p)}.              \tag{12}
\]

For the small part, the distribution of \(n\bmod P(K)\) differs in total variation from the uniform one by at most \(\min(1,P(K)/N)\), since each residue count differs from \(N/P(K)\) by at most one. Couple these finite distributions with disagreement probability equal to their total variation. The centered small sum is a function solely of this residue, and its absolute value is bounded by \(C(1+\log\log K)\) by the deterministic band estimate. Therefore
\[
 W_p(\operatorname{Law}(Z_{N,K}),\operatorname{Law}(Z_K))
 \ll (1+\log\log K)\min(1,P(K)/N)^{1/p}.                        \tag{13}
\]
Together (7)–(9), (12), (13), and the triangle inequality for Wasserstein distance prove (4). No common coupling of all N and K is required. Choosing \(K=\min(\lfloor Y\rfloor,\lfloor\sqrt{\log N}\rfloor)\) (or a slowly diverging integer if needed for small N) works: \(K\to\infty\), \(P(K)\le K^K\le N^{1/2}\) for large N, and the other terms tend to zero for each fixed p. If \(K=Y\) the integer tail is empty. Convergence in \(W_p\) yields convergence of absolute pth moments; ordinary signed integer moments follow by an \(L^p\) coupling and Hölder, or by convergence in law and a higher uniform moment bound. The same result for \(1\le p<2\) follows from \(W_2\).

## 4. Nondegeneracy and failure of Gaussianity

Condition on \(X_2\). For each \(d\ge2\), the conditional probability of \(I_d=1\) equals \(2V(d)\) if \(d\bmod2\ne X_2\) and zero otherwise. Hence
\[
 \mathbb E[Z_K\mid X_2=1]=\sum_{d=2}^K (-1)^d V(d)/d,\quad
 \mathbb E[Z_K\mid X_2=0]=-\sum_{d=2}^K(-1)^d V(d)/d.
\]
The weights \(V(d)/d\) are strictly decreasing positive numbers tending to zero. The alternating sum converges to a number at least \(V(2)/2-V(3)/3>0\). Conditional expectation is a contraction in \(L^2\), so the expressions pass to the \(L^2\) limit Z. Thus \(\operatorname{Var}(Z)>0\), with explicit lower bound \((V(2)/2-V(3)/3)^2\). A nondegenerate Gaussian centered variable has \(\|Z\|_p\asymp\sqrt p\) as \(p\to\infty\), incompatible with (3). This proves non-Gaussianity without relying on a few truncated cumulants.

## 5. Unbounded support in both directions

The law is not only non-Gaussian: it is unbounded above and below. We also obtain a coarse explicit lower bound for both tails. The key is a uniform bound on the mean of the infinite tail conditional on *any* prescribed small-prime residue pattern.

For integer \(K\ge16\), let \(E\) be any event specifying the residues \(X_q=x_q\) for every prime \(q\le K\). It has probability \(1/P(K)>0\). Put \(c(d)=\prod_{q\le K}\mathbf1_{\{d\bmod q\ne x_q\}}\). Independence of the remaining primes gives the exact conditional expectation, for \(d>K\),
\[
 \mathbb E[I_d\mid E]=c(d)V(d)/V(K).
\]
We claim uniformly in K, the chosen pattern, and \(B>K\),
\[
 \left|\sum_{K<d\le B}\frac{V(d)}d
             \left(\frac{c(d)}{V(K)}-1\right)\right|\le C.       \tag{15}
\]

To verify it, split \((K,B]\) into ordinary dyadic bands with lower endpoint \(D=2^jK\), including a partial last one. Fix a sufficiently large absolute constant M. On bands \(K\le D<K^M\), the count of \(c(d)=1\) is \(O(D/\log K)\): sieve only at primes up to \(K^\delta\) for fixed sufficiently small \(\delta>0\) and level \(D^{1/2}\). The dimension-one fundamental lemma applies since \(\log(D^{1/2})/\log(K^\delta)\ge1/(2\delta)\); its upper estimate is \(O(DV(K^\delta)+D^{1/2})=O(D/\log K)\). Bounded thresholds can be absorbed in constants. This upper estimate for the whole band also bounds counts in any initial part of it. Since \(V(d)/d\ll1/(D\log D)\) there, and \(1/V(K)\ll\log K\), the absolute weighted contribution in (15) is \(O(1/\log D)\). The sum over these bands is \(O(1+\log M)\), an absolute constant for fixed M.

For \(D\ge K^M\), take the full small-prime threshold K and sieve level \(D^{1/2}\). In any initial subinterval of \((D,2D]\) of integer length \(H\), the exact CRT remainder has absolute value at most one per squarefree modulus: there is precisely one forbidden residue at each prime and precisely one simultaneous forbidden residue at each squarefree modulus. The dimension-one fundamental lemma with \(s=\log D/(2\log K)\ge M/2\), for large fixed M, gives
\[
 \left|\sum_{D<d\le D+H}(c(d)-V(K))\right|
 \ll H V(K)\exp(-c_0\log D/\log K)+D^{1/2}
 \quad(0\le H\le D).
\]
The estimate is valid with level depending on D even for short partial intervals: the sieve theorem allows any finite sequence, and the additive remainder does not depend on H. Partial summation against the decreasing weight \(V(d)/(dV(K))\) bounds the signed weighted contribution of each such band by
\[
 \ll \frac{\exp(-c_0\log D/\log K)}{\log D}
       +\frac{D^{-1/2}\log K}{\log D}.
\]
Both expressions are summable over dyadic D≥\(K^M\), uniformly in K. The first is bounded by an integral of \(e^{-c_0t}/t\) on \(t\ge M\) with \(t=\log D/\log K\); the second has a geometric tail. This proves (15), including all endpoints and partial final bands.

As \(Z_B\to Z\) in \(L^2\), conditional expectation on the fixed positive-probability event E is continuous. Passing to the limit in (15) shows
\[
 \mathbb E[Z\mid E]=
   \sum_{d\le K}(I_d(E)-V(d))/d+O(1),                           \tag{16}
\]
where \(I_d(E)\) is the deterministic indicator fixed by E, and the O(1) is uniform in K and E.

If \(E=E_K^-\) specifies \(X_q=0\) for every \(q\le K\), then \(I_d(E)=0\) for \(2\le d\le K\) because every such d has a prime divisor at most d. Consequently Mertens gives
\(\mathbb E[Z\mid E_K^-]=-e^{-\gamma}\log\log K+O(1)\).
If \(E=E_K^+\) specifies \(X_q=-1\bmod q\), then for \(2\le d\le K\), \(I_d(E)=1\) precisely when \(d+1\) is prime: all composite \(d+1\) have a prime factor at most d. Thus
\(\sum_{2\le d\le K}I_d(E)/d=\sum_{3\le q\le K+1}1/(q-1)
=\log\log K+O(1)\), and
\(\mathbb E[Z\mid E_K^+]=(1-e^{-\gamma})\log\log K+O(1)\).
Both conditional means diverge in their indicated directions as K grows. It follows that the law cannot have a finite upper or lower endpoint.

For completeness, a coarse quantitative consequence of the same argument is that for some absolute \(A>0\), and all sufficiently large u,
\[
 \min\{\Pr(Z>u),\Pr(Z<-u)\}\ge
             \exp\{-\exp(\exp(Au))\}.                          \tag{17}
\]
Indeed choose \(K=\lceil\exp(\exp(A_0u))\rceil\) with \(A_0\) large enough that the prescribed conditional means of \(Z\) and \(-Z\), respectively, exceed \(2u\). Since \(\log P(K)\ll K\) by Chebyshev, the unconditional bound (3) at \(p=K\), restricted to either event of probability \(1/P(K)\), gives
\(\|Z\|_{L^2(\Pr(\cdot\mid E))}\le \|Z\|_{L^K(\Pr(\cdot\mid E))}\ll\log K\).
For the positive case, \(2u\le\mathbb E[Z\mid E]\le u+\mathbb E[|Z|\mathbf1_{\{Z>u\}}\mid E]\). Cauchy–Schwarz therefore bounds the conditional tail probability below by \(c(u/\log K)^2\); the negative case is the same for \(-Z\). Multiply by \(1/P(K)\ge e^{-CK}\) and increase A to deduce (17). These upper and lower tail rates are not claimed to agree or be sharp; (17) in particular is only a lower bound based on an explicit small-prime event.

## References and scope

[L] Eric Li, *An Average-Order Theorem for a Shifted Pairwise-Coprime Extremal Problem*, arXiv:2606.17955v2, [actual August 15, 2026 version](https://arxiv.org/html/2606.17955v2), §4 Lemmas 4.3–4.6 and Question 4.19. The latter asks for the limiting distribution of the exact centered truncation (1). The finite correlation factor and its exact cancellation are source results; our theorem uses them in a convergent Haar series and transfers the series via the bandwise error control. No first singular-series calculation is claimed.

[B] Blake Stone, *Shifted pairwise-coprime reciprocal sums: unconditional bounded variance and all moments*, January 1, 2027. Companion proof of Li's full variance conjecture (4.3), [immutable manuscript](https://github.com/blakestone-x/math/blob/9b361ebbeab03f0a3d55400b228972aedf997139/Number-Theory/ErdosLi-ShiftedPairwiseCoprimeSums-FullUnconditionalVariance-AllMoments-DoubleExponentialConcentration-20270101/paper.md). Its uniform band moment estimate is recalled and applied in §3.

Standard beta-sieve input: Li Appendix A, Theorem A.1; T. Tao, *254A, Notes 4: Some sieve theory*, 2015, Lemma 17 and Corollary 19. This theorem is about the truncated sum; full untruncated limiting law and Li's finite-u two-point Buchstab asymptotic remain unproved here.

Independent cold adversarial review of the complete proof, including the two-sided unbounded-support section, found no mathematical gap. Current exact queries for shifted pairwise-coprime limiting distribution, truncated Erdős–Kac self-rough laws, self-rough profinite distributions and source 2606.17955 plus profinite located only adjacent ordinary additive Erdős–Kac results and the credited source. The raw WRS (14,045)/AIRR (5,202) and untruncated own Git stage-zero gates for the exact Li source and broader shifted rough/copime mechanism are documented in [B]; no exact matching result was located. The claim is limited to Li's explicit Question 4.19 and the truncated law.
