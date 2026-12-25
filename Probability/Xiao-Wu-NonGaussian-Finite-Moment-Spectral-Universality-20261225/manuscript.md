# Finite-moment non-Gaussian universality of the sharp sample-autocovariance spectral norm

25 December 2026, research manuscript following two internal mathematical reviews, both PASS. Companion to the internally audited Gaussian theorem for the 2012 Xiao–Wu first-order conjecture; no Gumbel assertion, no external acceptance or priority certification.

## 1. Exact result

Let \((\xi_t)_{t\in\mathbb Z}\) be iid real random variables with mean zero, variance one, and \(\mathbb E|\xi_0|^p<\infty\) for some fixed \(p>2\). Let \(X_t=\sum_{r\in\mathbb Z}a_r\xi_{t-r}\), where \(a_r\) are real, \(\sum_r|a_r|<\infty\), and not all zero. The series is absolutely convergent almost surely simultaneously for all \(t\), since its absolute expectation is finite. Its continuous spectral density is \(f(\theta)=|H(\theta)|^2/(2\pi)\) with \(H(\theta)=\sum_r a_re^{ir\theta}\). Write \(M=\max_\theta|H(\theta)|^2>0\).

From a single trajectory \(X_1,\dots,X_n\), define \(\widehat\gamma_n(k)=n^{-1}\sum_{t=1}^{n-|k|}X_tX_{t+|k|}\) for \(|k|<n\), and zero otherwise, and \(A_{m,n}=(\widehat\gamma_n(i-j))_{0\le i,j<m}\). This is exactly the known-zero-mean biased autocovariance convention in Xiao–Wu (2012), DOI 10.1214/11-AOS967, arXiv:1105.4563v2, Eq. (3). Their explicit first-order conjecture after Eq. (9) predicts coefficient one in the ratio \(\lambda_{\max}(A_{n,n})/(2\pi\max f\log n)\).

Define
\[
 C(\alpha)=\sup_{\substack{\|g\|_2=\|h\|_2=1\\ {\rm supp}\,g\subset[0,1],\ {\rm supp}\,h\subset[0,\alpha]}}\|g*h\|_2^2 .
\]
**Theorem.** On a single probability-one event, for every sequence \(m=m_n\) with \(m_n/n\to\alpha\in(0,\infty)\),
\[
 \frac{\lambda_{\max}(A_{m,n})}{M\log n}\longrightarrow C(\alpha).
 \tag{1}
\]
The convergence also holds in \(L^q\) for every deterministic such sequence and \(0<q\le p/2\), in the sense of the \(q\)-th absolute error moment. Thus the first-order coefficient differs from the conjectured one for this entire class, including Bernoulli signs, discrete or continuous innovations, and heavy-tailed innovations with any finite moment above two. Precisely \(2/3\le C(1)<1\); the proof of strictness is recalled below. No claim is made here for innovations of only finite second moment, general nonlinear processes, or second-order fluctuations.

The Gaussian companion established (1) for every real stationary Gaussian process with continuous spectral density. Here we use the deterministic Fourier block argument of that exact reviewed manuscript (39,505 bytes, SHA-256 45e3986844812f7ac93229e972946c0409e3a2f370ff3599a7b25f885622b9ee), but supply new rare-profile probability estimates and a finite-moment infinite-filter argument. The details needed for the deterministic argument are included, so no mathematical step in this note depends on assuming an unproved universal Gaussian comparison.

## 2. Uniform moderate-deviation lemmas for bounded triangular summands

Fix a truncation exponent \(v\) satisfying \(1/p<v<1/2\), and set
\[
 Y_{n,t}=\frac{\xi_t\mathbf1_{|\xi_t|\le n^v}-b_n}{\sigma_n},\quad
 b_n=\mathbb E(\xi_0\mathbf1_{|\xi_0|\le n^v}),\quad
 \sigma_n^2={\rm Var}(\xi_0\mathbf1_{|\xi_0|\le n^v}).
\]
Then \(\sigma_n\to1\), \(|b_n|=O(n^{-v(p-1)})\), and for large \(n\), the \(Y_{n,t}\) are independent, centered, variance one, bounded by \(K n^v\). The event of any truncation in the first \(n\) observations has probability at most \(K n^{1-vp}\), a negative power of \(n\).

We use real coordinates for complex Fourier vectors. Consider any fixed dimension \(k\), and deterministic vectors \(b_{n,t}^{\rm vec}\in\mathbb R^k\) satisfying \(\|b_{n,t}^{\rm vec}\|\le K n^{-1/2}\), with \(1\le t\le n\). Define
\[
 W=\sum_t b_{n,t}^{\rm vec}Y_{n,t},\qquad \Sigma=\sum_t b_{n,t}^{\rm vec}(b_{n,t}^{\rm vec})^\top .
\]
Note that the coefficient bound implies \(\|\Sigma\|\le K^2\). Put \(\epsilon_0=1/2-v>0\). The following estimates are uniform over all such coefficient arrays.

**Lemma 1 (Chernoff and tilt).** For the log moment generating function \(L(s)=\log\mathbb E e^{s^\top W}\), uniformly on \(\|s\|\le K_1\sqrt{\log n}\),
\[
 \begin{split}
 L(s)&=\tfrac12s^\top\Sigma s+O(n^{-\epsilon_0}\|s\|^3),\\
 \nabla L(s)&=\Sigma s+O(n^{-\epsilon_0}\|s\|^2),\\
 \nabla^2L(s)&=\Sigma+O(n^{-\epsilon_0}\|s\|).
 \end{split}\tag{2}
\]
Indeed the summands \(V_t=b_{n,t}^{\rm vec}Y_{n,t}\) are bounded by \(K n^{-\epsilon_0}\), and \(\sum_t\mathbb E\|V_t\|^2={\rm tr}\Sigma=O(1)\). Under the exponential tilt with parameter \(s\), independence persists; each individual summand's Radon–Nikodym ratio differs from one by at most \(O(n^{-\epsilon_0}\sqrt{\log n})\), uniformly, because \(|s^\top V_t|=o(1)\). The sum of centered third absolute moments under any such tilt is \(O(n^{-\epsilon_0})\): the centered tilted summands still have norm at most twice the original bound and the sum of their variances is bounded. Third derivatives of \(L\) are sums of third centered moments (joint cumulants), uniformly bounded by this estimate. Integrating from \(s=0\) proves (2).

In particular if \(\|\Sigma\|\le B\), where \(B>0\) is uniformly bounded above and below, fixed-dimensional sphere nets and Chernoff yield for fixed \(u>0\) and any fixed \(h\in(0,1)\)
\[
 \Pr\{\|W\|^2>u\log n\}\le K_h n^{-(1-h)^2u/(2B)+o(1)}.
 \tag{3}
\]
Choose a finite net guaranteeing \(\max_e e^\top W\ge(1-h)\|W\|\); for each direction use parameter \((1-h)\sqrt{u\log n}/B\), which is covered by (2). This requires no invertibility of \(\Sigma\).

**Lemma 2 (relative local comparison).** Suppose also \(\lambda_{\min}(\Sigma)\ge b>0\), \(\|x_n\|\le K_2\sqrt{\log n}\), and \(B_n(x)=x_n+[-n^{-\eta},n^{-\eta}]^k\) with \(0<k\eta<\epsilon_0/2\). Then for some \(\epsilon_1>0\),
\[
 \Pr\{W\in B_n(x)\}=(1+O(n^{-\epsilon_1}))\Pr\{G_\Sigma\in B_n(x)\},
 \tag{4}
\]
uniformly in all the arrays and centers, with \(G_\Sigma\) centered real Gaussian of covariance \(\Sigma\). This is a local moderate-deviation comparison, valid even for purely atomic summands.

Proof: tilt \(W\) with parameter \(s=\Sigma^{-1}x_n\), of norm \(O(\sqrt{\log n})\). Its mean is \(x_n+O(n^{-\epsilon_0}\log n)\) and covariance \(\Sigma+O(n^{-\epsilon_0}\sqrt{\log n})\), still bounded and uniformly positive definite. The centered summands have sum third moment \(O(n^{-\epsilon_0})\) as above. Bentkus's multivariate Berry–Esseen theorem for independent not necessarily identically distributed summands (convex sets, after whitening) gives an absolute error \(O(n^{-\epsilon_0})\) for the box probability under the tilt, compared to a Gaussian of this mean and covariance. That Gaussian has density at points of the box \((2\pi)^{-k/2}(\det\Sigma)^{-1/2}(1+O(n^{-\epsilon_2}))\), for some \(\epsilon_2>0\), by the uniform covariance bounds, the mean error, and the box width tending to zero polynomially. The tilted probability therefore equals that central density times \((2n^{-\eta})^k\), with a relative error bounded by a negative power since \(k\eta<\epsilon_0/2\). Exactly the same central Gaussian density approximation holds for \(G_\Sigma\) tilted by \(s\), which has mean \(x_n\) and covariance \(\Sigma\). Removing each tilt multiplies the box expectation by \(e^{L(s)-s^\top x_n}\) or \(e^{s^\top\Sigma s/2-s^\top x_n}\), respectively, times a factor uniformly \(1+O(n^{-\eta}\sqrt{\log n})\) on the box. The ratio of the exponential factors is \(1+O(n^{-\epsilon_0}(\log n)^{3/2})\) by (2). These yield (4). In particular the approximation is relative, not merely an absolute normal approximation at an event of polynomially small un-tilted probability.

## 3. Deterministic compression and constant

We first treat \(X_t=\xi_t\). Put \(N=n+m\); let \(U_s\) be the first \(s\) columns of the unitary Fourier matrix \(F_N=(N^{-1/2}e^{2\pi i jr/N})\), and \(P_s=U_sU_s^*\). With \(Z_j=n^{-1/2}\sum_{r=0}^{n-1}X_{r+1}e^{2\pi i jr/N}\), \(D={\rm diag}(|Z_j|^2)\), exact Parseval/no aliasing gives
\[
 A_{m,n}=U_m^*DU_m,\qquad
 \lambda_{\max}=\|D^{1/2}P_mD^{1/2}\|=\|T(x,m)\|^2/n, \tag{5}
\]
where \(T(x,m)v=x*v\) is full linear convolution. Here and below \(x=(X_1,\dots,X_n)\). For any \(x\) and \(m\) the convolution norm is bounded by the supremum of the modulus of the sample trigonometric polynomial over the circle.

Fix a deterministic aspect sequence and put \(c_n=n/N\to c=1/(1+\alpha)\), \(d_n=m/N\to d=1-c\). Kernels have off-diagonal bound \(|P_s(j,k)|\le1/[2{\rm dist}_N(j,k)]\), and at fixed signed offsets converge to \(P_a^\infty(j,k)=\int_0^a e^{2\pi i(j-k)t}dt\) when \(s/N\to a\in(0,1)\). This is the orthogonal Fourier projection on \(\ell^2(\mathbb Z)\) to the interval \([0,a]\).

Every restriction of \(P_n\) or \(P_m\) to at most a fixed \(k\) distinct sites has least eigenvalue uniformly bounded away from zero for sufficiently large \(n\). Otherwise take a subsequence of fixed cardinality and split indices into groups by bounded circular pair distance. Bounded offsets eventually fixed on another subsequence; intergroup distances diverge. The restricted matrices converge to a direct sum of finite restrictions of the corresponding \(P_a^\infty\). Each is positive definite because the integral of the squared modulus of a nonzero finite exponential polynomial over an interval of positive length is positive. Contradiction.

For finite positive semidefinite \(A,B\), set
\[
 {\cal M}(A,B)=\sup_{\|u\|,\|v\|\le1}\sum_j |(A^{1/2}u)_j|^2|(B^{1/2}v)_j|^2.
\]
The same subsequence argument and continuity give
\[
 \limsup_n\max_{|J|\le k}{\cal M}((P_n)_{JJ},(P_m)_{JJ})
 \le {\cal C}(c,d)
\]
where \({\cal C}(c,d)=\sup_{\|u\|,\|v\|\le1}\sum_{j\in\mathbb Z}|(P_c^\infty u)_j|^2|(P_d^\infty v)_j|^2\).
A single finite block's variational value is bounded by this infinite one, because the image of the unit ball under restriction of a projection equals the image of the finite unit ball under the square root of its compressed projection (polar decomposition). The value on a direct sum is at most the largest block's value: use the sum of the products of squared component norms \(\le1\). Conversely, approximating the infinite sum by a finite set of coordinates shows that finite-block values approximate the infinite supremum from below. Plancherel on the torus and \(c+d=1\) (no positive-measure aliasing of convolution) show \({\cal C}(c,d)=cC(\alpha)\) by rescaling both arguments by \(c\).

For completeness Young's inequality gives \(C(1)\le1\); constant unit functions on \([0,1]\) give \(C(1)\ge2/3\). If the upper equality were approached, then each argument would have \(L^1\) norm approaching one; hence its absolute value approaches \(1_{[0,1]}\) in \(L^2\), by the exact squared distance \(2(1-\|g\|_1)\). Their nonnegative convolution tends in \(L^2\) to the triangular indicator convolution of squared norm \(2/3\), contradicting the triangle bound for the original complex convolution. Thus \(C(1)<1\). Monotonicity of \(C(\alpha)\) is immediate. For \(\alpha<\beta\), split the second function into its pieces on \([0,\alpha]\) and \((\alpha,\beta]\); Young on the latter and Cauchy–Schwarz give \(C(\beta)\le C(\alpha)+\beta-\alpha\). This proves continuity.

## 4. Upper spectral bound under finite moments

For the moment replace the input by \(Y_{n,t}\). Covariance and pseudo-covariance are exactly those from variance-one real iid inputs:
\[
 \mathbb EZ_j\bar Z_k=c_n^{-1}(P_n)_{jk},\qquad
 \mathbb EZ_jZ_k=n^{-1}\sum_{r=0}^{n-1}e^{2\pi i(j+k)r/N}. \tag{6}
\]
The full real covariance norm is at most \(1/c_n\), individual site at most one. The second expression is \(O(1/{\rm dist}_N(j,-k))\) when the distance is nonzero. Each real coefficient in a restriction to fixed cardinality is \(O(n^{-1/2})\).

For small fixed \(\varepsilon>0\), define high sites by \(|Z_j|^2>\varepsilon\log n\), join at circular distance at most \(L=(\log n)^3\). For fixed \(k_0\), the number of connected subsets of \(k_0\) sites is at most \(N(2k_0\lceil L\rceil)^{k_0-1}\). The event all are high entails the norm of their real vector squared \(>k_0\varepsilon\log n\). Apply (3), e.g. with \(h=1/4\) and uniform real covariance bound, then choose fixed \(k_0\) large enough for exponent \(>3\). A union bound makes all clusters smaller than \(k_0\) except with polynomially small probability. Similarly (3) gives \(\max_j|Z_j|^2\le B_0\log n\) with polynomial failure for sufficiently large fixed \(B_0\), and excludes high sites within \(2n^\tau\) of \(0,N/2\) for sufficiently small \(\tau>0\) (take \(\tau<\varepsilon/16\) and \(\tau<1/4\), using site covariance bound one).

Drop low diagonal entries of \(D\) at operator cost \(\varepsilon\log n\) in (5). On remaining high sites drop entries of \(D^{1/2}P_mD^{1/2}\) connecting distinct clusters. Their maximum row sum is at most \(K B_0 k_0\log n\log N/L=o(\log n)\): in intervals of length \(\lfloor L\rfloor\) there are at most \(k_0\) high sites, and other clusters are farther than \(L\). Thus the largest norm is determined up to these errors by the largest local block.

A cluster lies in an interval length \(2k_0L=o(n^\tau)\) outside the excluded exceptional sites. For every deterministic such set \(J\), whiten the complex vector by \(C_J^{-1/2}\) where \(C_J=c_n^{-1}(P_n)_{JJ}\). By the uniform least-eigenvalue bound, its real coefficients remain \(O(n^{-1/2})\); (6) shows covariance \(I\) and pseudo-covariance \(O(n^{-\tau})\) in complex coordinates. Hence real covariance norm is at most \(1/2+O(n^{-\tau})\). For each fixed \(\zeta>0\), take the net slack \(h>0\) so small that \((1-h)^2(1+\zeta)>1\). Formula (3) and union over \(O(N(4k_0L+1)^{k_0})\) possible sets give simultaneously
\[
 Z_J^*C_J^{-1}Z_J\le(1+\zeta)\log n
\]
with polynomially small failure. This does not condition on random cluster selection. Each local block norm divided by \(\log n\) is then at most \((1+\zeta)c_n^{-1}{\cal M}((P_n)_{JJ},(P_m)_{JJ})\). Section 3, combined with the two deterministic errors, gives an upper bound \(\varepsilon+(1+\zeta)C(\alpha)+o(1)\). Choose \(\varepsilon,\zeta\) for any fixed tolerance. Every failure bound is polynomial.

## 5. Lower bound: rigorous relative joint rare profiles

Again use the centered standardized truncated inputs \(Y_{n,t}\). Given an arbitrarily small tolerance \(\delta>0\), choose a fixed finite offset set \(S\) of cardinality \(k\), and vectors \(u=((P_c^\infty)_{SS})^{1/2}a\), \(w=((P_d^\infty)_{SS})^{1/2}b\), \(\|a\|,\|b\|\le1\), with
\[
 c^{-1}\sum_{j\in S}|u_j|^2|w_j|^2>C(\alpha)-\delta/4.
\]
Let \(z_0=\sqrt{(1-\omega)/c}\,u\) for small fixed \(\omega>0\). Let \(J=t+S\) with centers in any fixed interior positive-frequency arc separated from 0 and \(\pi\); the other signed half is equally usable. In real coordinates the Gaussian covariance \(\Sigma_J\) from (6) is uniformly positive definite and converges uniformly to that of a proper complex Gaussian with covariance \(c^{-1}(P_c^\infty)_{SS}\). For the target \(x_n=\sqrt{\log n}\,(\Re z_0,\Im z_0)\),
\[
 \tfrac12 x_n^\top\Sigma_J^{-1}x_n\le (1-\omega/2)\log n
\]
for large \(n\); the proper complex Gaussian exponent at the limit equals \(z_0^* (c^{-1}(P_c^\infty)_{SS})^{-1}z_0\log n\le(1-\omega)\log n\). No rate of convergence of \(c_n\) is needed.

Choose centers separated by at least \(n^\chi\), \(0<\chi<\omega/8\); there are \(\Theta(n^{1-\chi})\) centers in the chosen arc. If the arc is not wholly in one signed half, restrict to a subarc in that half. Then cross-covariances between two distinct local real vectors are \(O(n^{-\chi})\) by (6), with pseudo-covariances \(O(n^{-1})\). Choose \(\eta>0\) so small that \(4k\eta<\epsilon_0/2\) and \(2k\eta<\omega/8\). Let the rare event \(E_J\) be the box \(x_n+[-n^{-\eta},n^{-\eta}]^{2k}\). Formula (4) for dimension \(2k\) compares its probability with the corresponding Gaussian box to polynomial relative error. Gaussian density at the target is \(\ge C n^{-(1-\omega/2)}\) by the displayed bound and determinant upper bound; variation across the box is \(1+o(1)\) uniformly. Thus the expected number of rare events is \(\ge C n^{\omega/2-\chi-2k\eta}\), a positive power.

For a pair of distinct centers, the actual joint real covariance is a block diagonal covariance \({\rm diag}(\Sigma_J,\Sigma_{J'})\) plus \(O(n^{-\chi})\), so is uniformly positive definite. Its Gaussian joint density is \(1+O(n^{-\chi}\log n)\) times the product Gaussian densities throughout the product of the boxes: compare determinants and inverse quadratic forms by the covariance lower bounds and the fact that both profile norms are \(O(\sqrt{\log n})\). Formula (4) applies to dimension \(4k\), including these pair arrays, and to each individual array. Consequently
\[
 \Pr(E_J\cap E_{J'})=(1+O(n^{-\kappa}))\Pr(E_J)\Pr(E_{J'})
\]
for some fixed \(\kappa>0\), uniformly over all distinct centers. Chebyshev applied to the count of events now bounds the probability that none occurs by \(1/\mathbb E{\rm count}+O(n^{-\kappa})\), a negative power. This proves the lower rare-profile existence with polynomial failure for any fixed interior arc. Importantly, the shrinking-box volume has reduced the exponent only by \(2k\eta\), and comparison for both boxes uses absolute Berry–Esseen error only under the tilt, not at the original extremely small probabilities.

On an occurrence \(Z_J/\sqrt{\log n}=z_0+o(1)\). The compressed block evaluation with \(w_n=((P_m)_{JJ})^{1/2}b\to w\) gives a lower bound for the whole spectral norm by the variational identity in Section 3; divided by \(\log n\) this is at least \((1-\omega)c^{-1}\sum |u_j|^2|w_j|^2-o(1)>C(\alpha)-\delta\) for sufficiently small \(\omega\). Thus the upper and lower probability bounds are established.

Return to the original inputs. On the event no truncation occurred (complement polynomially small), \(X_t=\sigma_nY_{n,t}+b_n\) for \(1\le t\le n\). In the scaled sample trigonometric polynomial \(n^{-1/2}\sum X_t e^{it\theta}\), the deterministic centering error is at most \(\sqrt n |b_n|=O(n^{1/2-v(p-1)})=o(1)\) by \(v>1/p\) and \(p>2\). The rescaling \(\sigma_n\to1\) and the convolution norm bound in (5) transfer both probability estimates to the original inputs. For a local lower-bound profile in a fixed interior arc the same deterministic correction is \(o(1)\), since it is bounded globally. All these bounds apply at every deterministic aspect sequence approaching a fixed positive limit.

## 6. Almost sure passage and moment domination

Here we prove two elementary finite-moment Fourier control statements, with constants depending only on the innovation law. For any deterministic interval of indices of length \(\le N\), the random trigonometric polynomial on a segment of length \(\ell\) is, up to a phase, a polynomial in \(z=e^{i\theta}\) of degree at most \(\ell\). Its maximum is at most twice the maximum on a deterministic equally spaced grid of \(O(N^2)\) points: for example Cauchy–Schwarz applied to its derivative and Parseval gives \(\|P'\|_\infty\le N\sqrt{N+1}\|P\|_\infty\), and a mesh at most \(1/(4N^2)\) suffices.

For fixed \(\rho\in(0,1)\), a geometric sequence \(N_j=\lceil (1+\rho)^j\rceil\) bounds all segment lengths \(\le 2\rho N_j\) within first \(2N_j\), with polynomially small failure, by a common Fourier maximum \(K\sqrt{\rho N_j\log N_j}\). In detail, truncate all innovations in this interval at \(N_j^v\), with exceptional probability \(O(N_j^{1-vp})\), and center; use Bernstein at each grid point, separately for real and imaginary parts, with variance \(\le2\rho N_j\) and bounded summands \(O(N_j^v)\). At the indicated threshold the second variance term of Bernstein, proportional to \(N_j^v\sqrt{\rho N_j\log N_j}\), is \(o(\rho N_j)\) for fixed \(\rho\). The absolute constant \(K\) can therefore be chosen to make each tail \(\le O(N_j^{-8})\). There are at most \(O(N_j^2)\) segments and \(O(N_j^2)\) grid points, leaving polynomial failure. The centering contribution is at most \(2N_j|b_{N_j}|=o(\sqrt{N_j})\). Both failure bounds are summable on geometric sequences.

Apply the upper and lower spectral bounds just proved on \(n_j=\lceil(1+\rho)^j\rceil\), with matrix sizes \(\lfloor(\alpha-\rho)n_j\rfloor\) and \(\lceil(\alpha+\rho)n_{j+1}\rceil\) (take \(\rho<\alpha\)). The difference of full convolution operators of two prefix samples \(n\in[n_j,n_{j+1}]\) and \(n_j\) is at most the Fourier supremum of their intervening segment, by embedding the shorter convolution's output by appending zeros. Operator norms are nondecreasing in input length \(m\); use this at the two bounding sizes to sandwich the intermediate normalized square-root norm \(\|T(x,m)\|/\sqrt{n\log n}\). Segment norm error divided by this denominator is \(O(\sqrt\rho)\) eventually almost surely, and scaling \(\sqrt{n_j\log n_j/(n\log n)}\) is between \(1+o(1)\) and \((1+\rho)^{-1/2}+o(1)\) (in the appropriate order). The upper comparison size at \(n_j\) has limiting aspect \((\alpha+\rho)(1+\rho)\). Let rational \(\rho\downarrow0\), using continuity of \(C\); this proves the almost sure result at each positive rational aspect. Intersect countably many events, then monotonicity in \(m\) and continuity extend it to every real limiting aspect and every such sequence pathwise, including random choices. No independence across grid indices is needed.

For moment domination we prove that for each integer shift \(s\),
\[
 K_s=\sup_{n\ge2}\frac{\sup_\theta|\sum_{t=1}^n \xi_{t-s}e^{it\theta}|}{\sqrt{n\log n}}
 \quad\text{satisfies}\quad \mathbb E K_s^p<\infty,
 \tag{7}
\]
with the same bound for every shift. By stationarity it suffices to treat zero. On dyadic block \(N/2<n\le N\), \(N=2^j\), truncate all first \(N\) innovations at \(N^v\), center, and bound the maximum over prefixes and over a grid of \(O(N^2)\) points by Bernstein. At level \(u\sqrt{N\log N}\), \(u\ge1\), the individual tail is bounded by
\[
 K\exp[-k\min(u^2\log N,u N^{1/2-v}\sqrt{\log N})]\le K e^{-k' u\log N},
\]
since \(\inf_{N\ge2}N^{1/2-v}/\sqrt{\log N}>0\). After union over \(O(N^3)\) prefixes and grid points, then dyadic blocks, the normalized maximum of these truncated centered polynomials has an exponentially decreasing tail in \(u\) for all sufficiently large \(u\), hence every moment finite. The denominator \(\sqrt{n\log n}\) is comparable with \(\sqrt{N\log N}\) except at the harmless first block, absorbed in constants.

To bound the truncation residuals at all levels, put \(U_N=|\xi_0|\mathbf1_{|\xi_0|>N^v}\). Its first moment is \(O(N^{-v(p-1)})\), its second moment is \(O(N^{-v(p-2)})\), and its \(p\)-moment is bounded. For each block the normalized residual in (7), including the centering error of the truncated variables, is bounded by
\[
 K\frac{\sum_{t=1}^N U_{N,t}+N\mathbb EU_N}{\sqrt{N\log N}}.
\]
By Rosenthal's moment inequality on the centered nonnegative variables, its \(L^p\) norm is bounded by
\[
 K_p\left(N^{1/2-v(p-1)}+N^{-v(p-2)/2}+N^{1/p-1/2}\right).
\]
All exponents are strictly negative: the first is at most \(1/2-(p-1)/p<0\), using \(v>1/p\). Thus the sum of these bounds over dyadic blocks converges. The triangle inequality in \(L^p\) bounds even the sum of the block residual upper bounds, proving (7), rather than merely a uniform-in-\(n\) probability bound. By convolution domination (5) and (7), the normalized top eigenvalue and its error in the iid case have an integrable \(p/2\)-power dominating random variable, so all claimed moments follow by dominated convergence.

## 7. All absolutely summable linear filters

For a real finite filter \(a_{-R},\ldots,a_R\), the sample polynomial satisfies
\[
 \sum_{t=1}^n X_te^{it\theta}
 = H_R(\theta)\sum_{t=1}^n\xi_te^{it\theta}+\mathcal R_{n,R}(\theta).
\]
The remainder has only a bounded number of innovation terms at the two ends of the observed block and fixed coefficients, by changing variables in the finite sum. Its uniform modulus is \(O(n^v)\) eventually almost surely by the summability of \(\sum_n\Pr\{|\xi_n|>n^v\}\) (and finitely shifted versions); at any fixed \(n\) the event this fails has probability \(O(n^{-vp})\) bounded by a negative power. This is \(o(\sqrt{n\log n})\). The upper spectral bound thus transfers with factor \(M_R=\max|H_R|^2\), by the uniform square-diagonal difference in (5). With probability \(1-O(n^{-\kappa})\), the original white-noise Fourier polynomial is bounded by \(K\sqrt{n\log n}\) by the preceding truncation and Bernstein argument. The finite-filter remainder is then negligible after division by \(n\log n\) in the squared norm.

For the lower bound choose a fixed non-exceptional arc where \(|H_R|^2>M_R-\zeta\). Continuity gives such a positive-length subarc even if maximizers themselves are exceptional. Use the lower profile argument of Section 5 on this arc (applicable to actual untruncated innovations as established there). On a fixed local site set the ideal diagonal multiplier satisfies \(D^H_J\ge (M_R-2\zeta)D_J\) for large \(n\), and the positive block norm is monotone under this diagonal comparison using the congruent form \(B_J^{1/2}D^H_J B_J^{1/2}\), \(B_J=(P_m)_{JJ}\). Thus the normalized lower bound is \((M_R-2\zeta)(C(\alpha)-\delta)\) up to a vanishing error, with polynomial failure; send both tolerances to zero. Almost sure interpolation as before is valid for any fixed finite filter: each short sample segment's Fourier norm is bounded by \(\sum_{|r|\le R}|a_r|\) times the maximum Fourier norm over shifted short innovation segments. The same geometric union argument bounds all these finitely shifted segments. This yields a common event for all aspects at every finite filter in the following approximation.

For the full filter, use the same iid realization. Absolute convergence and finite summation give
\[
 \sup_{n\ge2}\sup_{m\ge1}
 \frac{\|T((X_1-X^{(R)}_1,\ldots,X_n-X^{(R)}_n),m)\|}{\sqrt{n\log n}}
 \le \sum_{|r|>R}|a_r|K_r
\]
where \(X^{(R)}\) is the finite filter. By (7) and Minkowski, \(\sum_r|a_r|K_r\) has finite \(p\)-moment: its finite partial sums have \(L^p\) norm \(\le \|K_0\|_p\sum_r|a_r|\), and monotone convergence applies. Thus its tails go to zero almost surely and in \(L^p\). The normalized square-root convolution norms for all aspects differ by at most this vanishing random tail. Also \(H_R\to H\) uniformly from absolute summability, so \(M_R\to M\). Intersect the countable finite-filter common events and let \(R\to\infty\) to conclude (1) pathwise for all aspect sequences. Finally \(\sum_r|a_r|K_r\) also uniformly dominates the normalized square-root norm of the full process; its \(p\)-moment proves the claimed \(q\)-moment convergence for \(q\le p/2\) after squaring. This completes the theorem.

## 8. Prior and scope

The deterministic block localization and sine-kernel comparison are from our Gaussian companion, and build on the important prior methods of Sen–Virág, Ann. Probab. 41(6) (2013), 4050–4079, DOI 10.1214/13-AOP863, arXiv:1109.5494, and Onatski, arXiv:2509.04349v1 (2025), Theorem 1, for ordinary independent-diagonal symmetric and rectangular Toeplitz ensembles, respectively. They are not the zero-padded signal-convolution ensemble (5).

Davis and Mikosch, *The maximum of the periodogram of a non-Gaussian sequence*, Ann. Probab. 27(1) (1999), 522–536, DOI 10.1214/aop/1022677270, is especially important adjacent prior: it establishes iid maximum-periodogram universality and a Gumbel limit at the ordinary Fourier frequencies, under its stated moment conditions. We neither claim that result nor transfer its scalar fluctuation law to the autocovariance matrix. Our rare events concern whole correlated oversampled frequency profiles and simultaneous pairs. Basak, Bose and Sen, *Limiting spectral distribution of sample autocovariance matrices*, Bernoulli 20(3) (2014), 1234–1259, DOI 10.3150/13-BEJ520, arXiv:1108.3147, use exactly the biased autocovariance matrix in Eq. (1.4) and establish limiting empirical spectral distributions of absolutely summable linear processes (not this first-order diverging top eigenvalue coefficient). The local tilted comparison above uses Bentkus, *A Lyapunov-type bound in R^d*, Theory Probab. Appl. 49(2) (2005), 311–323, DOI 10.4213/tvp230 (Russian original, 2004), the independent nonidentically distributed convex-set multivariate Berry–Esseen bound.

The original Xiao–Wu direct WRS catalog exact source 1105.4563 and title/summary terms yielded zero, as did repository exact-source search before the Gaussian companion. EvidencePress direct release catalog found no matching sample-autocovariance theorem. Targeted conventional follow-up on the non-Gaussian theorem returned adjacent periodogram maxima and empirical-spectral-distribution work just credited, not this exact coefficient for non-Gaussian autocovariance matrices. Direct supplemental WRS title/summary catalog screening at 12,447 works searched sample autocovariance non Gaussian spectral norm, exact Basak–Bose–Sen 1108.3147, and sample autocovariance linear process largest eigenvalue, all zero. Direct EvidencePress screening found no matching autocovariance result. Broader priority remains provisional. This is simply the finite-moment linear-process theorem; it does not establish the separate Xiao–Wu Gumbel conjecture, nor the general stationary non-Gaussian problem.

Two independent internal mathematical reviews passed on the exact 28,987-byte predecessor SHA-256 `b092e71111da9d429a367f2d23849dcdc9e9254f74d86bf2ac8d11f8f73fcc41`: the director's cold audit (3,303 bytes, `Xiao-Wu-NonGaussian-Finite-Moment-Director-Independent-Cold-Audit-20261225.md`) and Taranenko-3 independent reconstruction audit (8,967 bytes, `Xiao-Wu-NonGaussian-Finite-Moment-Sine-Constant-Taranenko3-Independent-Reconstruction-Audit-20261225.md`). The latter independently reconstructed the same core approach, so we explicitly disclose convergent overlap and do not portray it as a wholly uninfluenced blind audit. This version changes review and priority-screening records only. The mathematical arguments and theorem statements are unchanged. No formal verification or human peer acceptance is claimed.
