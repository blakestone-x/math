# Exact nonradial spectral laws from adaptive Gaussian kernel-direction selection

Blake Stone — January 1, 2027

## Abstract

In the Gaussian linear-score bandit model of Manikantan and Bhattacharjee, selecting in the current Gram matrix kernel produces an exact independent triangular-factor law up to \(d\) rounds. For exponential pools with \(\log K_d/d\to\kappa\), we couple this triangular factor, in operator norm, to the Bartlett factor of an ordinary Gaussian matrix with approximately \(d+2\log K_d\) rows. Thus every nonzero eigenvalue, including both spectral edges, follows the effective increased-dimension Wishart spectrum. The resulting limiting spectrum is impossible under every radial-only policy when \(\kappa>0\). Independent rotationally invariant kernel blocks give explicit free-additive-convolution spectra at arbitrary proportional horizons, each likewise outside the radial attainable set. This is a construction of exact nonradial spectra, not a classification of all directional policies.

## 1. Model and exact triangular law

Use [1] Definitions 4.1 and 4.4. At round \(t\), independently of the pre-pool information \(\mathcal H_t\), the \(K\) candidates are independent \(N(0,I_d/d)\) vectors. A linear-score policy chooses an \(\mathcal H_t\)-measurable unit vector \(u_t\), then selects the candidate maximizing its projection onto \(u_t\). Set \(y_t=\sqrt d\,x_t\) for the unscaled selected vector. The exact conditional representation from [1] Proposition 5.4 is
\[
  y_t \stackrel{\rm law}{=} M_K u_t+(I-u_tu_t^{\mathsf T})g,
  \quad M_K=\max_{j\leq K}Z_j,
 \tag{1}
\]
where all the \(Z_j\)'s and the standard Gaussian vector \(g\) are independent conditional-law auxiliaries. Thus \(M_K\) is independent of the Gaussian component perpendicular to \(u_t\).

We call a linear-score policy a kernel policy during its first \(n\leq d\) rounds if
\[
 u_t\in\ker G_{t-1},\qquad
 G_{t-1}=d^{-1}\sum_{j<t}y_jy_j^{\mathsf T}.
\]
Such policies are permissible even with arbitrary feedback, because the previous span is known. For example choose the first nonzero normalized kernel projection of a coordinate vector, or use a fresh Gaussian seed projected onto the kernel. This policy was the sharp lower-bound witness in the posterior-trace rate theorem of [2]. We now determine its entire empirical spectrum, and much more.

**Theorem 1 (exact triangular law).** For any kernel policy during \(n\leq d\) rounds, put \(Y=[y_1,\ldots,y_n]\). It has almost surely full column rank. Its thin QR factorization \(Y=QR\), with the orthonormal \(d\times n\) matrix \(Q\) and upper triangular \(n\times n\) matrix \(R\) with positive diagonal, has the following exact distribution:
\[
 \{R_{it}:i<t\}\ \text{are independent }N(0,1),\qquad
 R_{tt}^2\stackrel{\rm law}{=} M_{K,t}^2+\chi^2_{d-t}.
 \tag{2}
\]
Here the \(M_{K,t}\)'s are independent copies of \(M_K\); all the chi-square variables, maxima, and indicated off-diagonals can be taken mutually independent, with \(\chi^2_0=0\). The entire triangular law is the same for every kernel policy, including those using feedback and fresh randomized directions.

**Proof.** Induct on \(t\). Let \(q_1,\ldots,q_{t-1}\) be the previous orthonormal columns of QR. They are measurable with respect to the information before the current pool; \(u_t\) is orthogonal to them. Under (1), the coordinates \(q_i^{\mathsf T}y_t=q_i^{\mathsf T}g\), \(i<t\), are independent standard normals. Decompose the Gaussian part \(Pg\), \(P=I-u_tu_t^{\mathsf T}\), into the previous span and the orthogonal complement of the previous span together with \(u_t\). The two parts are independent Gaussian vectors under the conditional law, the latter with dimension \(d-t\). The QR residual is the sum of this latter part and \(M_K u_t\), orthogonal to one another. Its squared norm is \(M_K^2+\chi^2_{d-t}\), independent of the new off-diagonals. It is strictly positive almost surely, including at \(t=d\), because \(M_K\) has a continuous distribution and has zero probability of being zero. The entire new set of triangular entries has a conditional distribution not depending on the prior information or \(u_t\). The tower property gives independence over columns. This proves (2). \(\square\)

In particular the selected Gram matrix has nonzero eigenvalues exactly those of \(R^{\mathsf T}R/d\). All ordinary singular values and determinant statistics within the positive subspace are thereby determined by a finite independent-coordinate law. The classical Bartlett decomposition of iid Gaussian QR has diagonal \(\chi^2_{d-t+1}\) rather than (2), and is therefore recovered for \(K=1\) or \(2\): in either case \(M_K^2\) has the \(\chi^2_1\) law (the \(K=2\) identity is also exactly the source's Corollary 5.5). No new claim is made for ordinary Bartlett decomposition.

## 2. Strong spectral coupling to a taller Gaussian matrix

Let \(d\to\infty\), \(n=n_d\leq d\), \(n/d\to\gamma\in(0,1]\), and suppose
\[
 \frac{\log K_d}{d}\to\kappa\in[0,\infty).
\]
Write \(m_d=\lfloor2\log K_d\rfloor\), \(D_d=d+m_d\), \(a=1+2\kappa\). The comparison Gaussian matrix \(Z_d\) has dimensions \(D_d\times n\) and independent \(N(0,1)\) entries. Both designs are normalized by \(\sqrt d\), not by \(\sqrt{D_d}\).

**Theorem 2 (prefix-uniform spectral coupling).** On a coupling of the triangular factors, with probability tending to one in the following sense,
\[
 \max_{1\leq t\leq n}\
 \max_{1\leq i\leq t}
 \left|\lambda_i\!\left(d^{-1}Y_{[t]}^{\mathsf T}Y_{[t]}\right)
      -\lambda_i\!\left(d^{-1}Z_{[t]}^{\mathsf T}Z_{[t]}\right)\right|
 \xrightarrow{P}0,
 \tag{3}
\]
where \([t]\) denotes the first \(t\) columns and eigenvalues in each pair are ordered in the same decreasing order. In particular this conclusion is uniform over all permissible kernel policies, whose triangular law is identical.

**Proof.** Bartlett's iid Gaussian decomposition (see [3], Theorem 1) gives the same independent off-diagonal normal entries and diagonal \(\chi^2_{D_d-t+1}\). Couple the two upper triangular matrices \(R,S\) from their exact distributions by taking all off-diagonals equal and writing their independent diagonal squares as
\[
 R_{tt}^2=C_t+M_{K_d,t}^2,\qquad
 S_{tt}^2=C_t+U_t,\qquad
 C_t\sim\chi^2_{d-t},\quad U_t\sim\chi^2_{m_d+1}.
 \tag{4}
\]
All the variables are independent except the shared entries explicitly used. This comparison is valid in dimension \(t=d\) even though the common \(C_d\) is then zero.

We verify the uniform bounds
\[
 \max_{t\leq n}|M_{K_d,t}^2/d-2\kappa|\to0,\qquad
 \max_{t\leq n}|U_t/d-2\kappa|\to0
 \tag{5}
\]
in probability. If \(\kappa=0\), use the normal absolute-tail bound and union over \(nK_d\) variables for the first convergence; \(n=O(d)\), \(\log K_d=o(d)\). For the second, the chi-square Chernoff bound at any fixed positive argument less than \(1/2\) gives \(P(U_t>\epsilon d)\leq e^{-c_\epsilon d+o(d)}\). If \(\kappa>0\), for each fixed \(\epsilon>0\) the normal upper-tail union over \(nK_d\) bounds the probability of any \(M_{K_d,t}^2>(2\kappa+\epsilon)d\) by an exponentially small term. If \(0<\epsilon<2\kappa\), the Gaussian lower tail bound
\[
 1-\Phi(z)\geq c z^{-1}e^{-z^2/2}\quad (z\geq1)
\]
implies \(K_d P(Z>\sqrt{(2\kappa-\epsilon)d})\geq e^{c_\epsilon d}\) for large \(d\), and independence in each maximum bounds the probability of \(M_{K_d,t}<\sqrt{(2\kappa-\epsilon)d}\) by \(\exp(-e^{c_\epsilon d})\). Union over \(n\) rounds gives the lower part of the first convergence. If the lower threshold is nonpositive it is automatic. The chi-square upper and lower fixed-relative-deviation Chernoff bounds with \(m_d/d\to2\kappa>0\) prove the second convergence, uniformly over \(O(d)\) indices. This proves (5).

By \(|\sqrt x-\sqrt y|\leq\sqrt{|x-y|}\) for nonnegative \(x,y\), the coupling (4) gives
\[
 \left\|\frac{R-S}{\sqrt d}\right\|_{\rm op}
  =\max_{t\leq n}\frac{|R_{tt}-S_{tt}|}{\sqrt d}
 \leq \left(\max_{t\leq n}
            \frac{|M_{K_d,t}^2-U_t|}{d}\right)^{1/2}
 \xrightarrow{P}0.
 \tag{6}
\]
The leading principal triangular submatrices for the first \(t\) columns inherit the same bound; these are exactly the QR factors of the prefixes. Also \(\|S/\sqrt d\|=\|Z_d/\sqrt d\|=O_P(1)\) by the ordinary Gaussian spectral norm bound, and the same holds for \(R\) by (6). Every singular value differs from its counterpart by at most the norm in (6), uniformly for all prefixes; squaring gives (3), because all the singular values are bounded in probability. \(\square\)

## 3. Complete spectral law and both edges

Let \(\mu_\theta\) denote the MP measure in the convention of [1] Eq. (4.1): mean \(\theta\), atom \((1-\theta)_+\) at zero, continuous support between \((1-\sqrt\theta)^2\) and \((1+\sqrt\theta)^2\). For a measure \(\nu\), write \(D_a\nu\) for its pushforward under \(x\mapsto ax\).

**Corollary 3.** The empirical eigenvalue law of the \(d\times d\) kernel-policy Gram matrix \(G_n=d^{-1}YY^{\mathsf T}\) tends in probability to
\[
 \nu_{a,\gamma}=aD_a\mu_{\gamma/a}-(a-1)\delta_0.
 \tag{7}
\]
This is an ordinary probability measure: its zero atom has mass \(1-\gamma\) and the rest is a positive continuous measure of mass \(\gamma\), with density
\[
  \frac{\sqrt{(b_+-x)(x-b_-)}}{2\pi x}\,
     1_{[b_-,b_+]}(x),\qquad
 b_\pm=(\sqrt a\pm\sqrt\gamma)^2.
 \tag{8}
\]
Both edges are attained by the extreme nonzero eigenvalues:
\[
 \lambda_{\max}(G_n)\xrightarrow{P}b_+,\qquad
 \lambda_{\min}^{+}(G_n)\xrightarrow{P}b_- .
 \tag{9}
\]
In particular at \(\gamma=1\), \(\kappa>0\), the lower edge is strictly positive, even though the ordinary square iid Gaussian matrix has lower edge zero. This is not an outlier statement; the whole spectral support changes.

**Proof.** The \(D_d\times D_d\) iid Gaussian Gram \(Z_dZ_d^{\mathsf T}/d\) has ordinary MP limit \(D_a\mu_{\gamma/a}\), as follows by multiplying its usual \(1/D_d\)-normalized matrix by \(D_d/d\to a\). Its nonzero eigenvalues agree with those of \(Z_d^{\mathsf T}Z_d/d\). Its empirical measure with normalization \(1/d\) is \(D_d/d\) times the \(1/D_d\)-normalized measure. Removing precisely the extra \(D_d-d\) zeros and using (3) gives (7), including the exact atom at zero. The change of scale in the MP density gives (8) directly: both factors of \(a\) cancel the positive-density denominator after the pushforward and mass multiplier.

The classical iid unscaled smallest/largest positive sample covariance eigenvalue limits of Bai and Yin [4], applied to \(Z_d^{\mathsf T}Z_d/D_d\) with \(n/D_d\to\gamma/a\in(0,1]\), give the two values in (9) after multiplying by \(D_d/d\). Equation (3) transfers both to the selected matrix. No fluctuation scale is claimed: an \(o_P(1)\) operator-norm coupling need not be small on the edge fluctuation scale. \(\square\)

The Stieltjes transform for \(\lambda>0\) is especially transparent. If \(F=a\int (x+\lambda)^{-1}\,dD_a\mu_{\gamma/a}(x)\), then \(F\) is the positive root of
\[
 \lambda F^2+(\lambda+\gamma-a)F-a=0.
\]
The normalized posterior resolvent limit is
\[
  h_{\rm ker}(\gamma,\lambda)=F-(a-1)/\lambda.
 \tag{10}
\]
For example, \(\gamma=1\) gives a well-conditioned limiting spectrum with a positive lower edge whenever the pool is exponentially large with \(\kappa>0\). This remains an idealized exponential-pool model, not a computational cost or observed hardware claim.

## 4. Strict separation from all radial-only empirical limits

The two moments of (7) are
\[
 \int x\,d\nu_{a,\gamma}=\gamma a,\qquad
 \int x^2\,d\nu_{a,\gamma}=\gamma a^2+\gamma^2 a.
 \tag{11}
\]
Indeed ordinary MP in this convention has moments \(\theta,\theta+\theta^2\); the atom at zero does not affect these. In the independent radial-only exponential-pool model, the exact empirical limit family previously proved in [5] consists of compound MP laws \({\rm MP}_\gamma(H)\) for weight measures \(H\) supported on the rate-admissible interval. Their first two moments, obtained from the Stieltjes equation in [5] expanded at infinity, are
\[
 \gamma\int w\,dH(w),\qquad
 \gamma\int w^2\,dH(w)+\gamma^2\left(\int w\,dH(w)\right)^2.
 \tag{12}
\]
If such a radial law equaled (7), its first moment would force \(\int w\,dH=a\). Then its second moment is at least \(\gamma a^2+\gamma^2 a^2\) by Jensen. For \(a>1\) this is strictly greater than (11). Thus the adaptive kernel empirical spectrum is impossible for **any** positive compact radial weight law, even before imposing the candidate-pool rate restriction. This justifies the importance of the radial-only qualification in [5], while leaving an all-direction empirical classification open.

Moreover choose \(u_t\) by projecting an independent standard Gaussian policy seed onto the current kernel and normalizing. Conditional on a nonzero kernel this is well-defined almost surely and is covariant under a simultaneous orthogonal rotation of all data and seeds. The whole selected design is consequently orthogonally invariant, so each population second moment is scalar. By (1),
\[
 E[y_ty_t^{\mathsf T}]
 =\left(1+\frac{E M_{K_d}^2-1}{d}\right)I.
\]
The scalar tends to \(a\), using (5) and uniform integrability of \(M_{K_d}^2/d\) from the Gaussian max-tail bound (5) of [2]. The same limiting population covariance \(aI\) can be achieved by iid Gaussian-target synthesis with independent pools in [5], since the central Gaussian entropy cost per dimension is \((a-1-\log a)/2=\kappa-\log(a)/2<\kappa\) if \(a>1\). But iid \(N(0,aI/d)\) selected columns have empirical law \(D_a\mu_\gamma\), whose second moment is \(\gamma a^2+\gamma^2a^2\). Thus even an isotropic deterministic limiting population second moment does not determine the adaptive empirical eigenvalue law. Neither distinction needs a nonzero population mean.

## 5. Explicit nonradial spectra at arbitrary proportional horizons

For any fixed finite collection \(\gamma_1,\ldots,\gamma_b\in(0,1]\) with sum \(\gamma>0\), partition the time into deterministic blocks of lengths \(n_j(d)\leq d\) with \(n_j/d\to\gamma_j\). Independently perform the rotated kernel policy just described within each block, ignoring prior blocks. The entire design remains an admissible linear-score policy: the kernel used in the rule is that of the current block only. The block Gram matrices \(G^{(j)}\) are independent and orthogonally invariant, and the full Gram is their sum. Each block has empirical law converging to \(\nu_{a,\gamma_j}\) with bounded spectral norm in probability, by Corollary 3. Classical asymptotic freeness of independent orthogonally invariant matrices then yields
\[
 \mu_{\sum_jG^{(j)}}\xrightarrow{P}
 \nu_{a,\gamma_1}\boxplus\cdots\boxplus\nu_{a,\gamma_b}.
 \tag{13}
\]
Here \(\boxplus\) is free additive convolution, the law of a sum of freely independent selfadjoint variables. To check this application precisely, for two blocks one can insert an independent Haar orthogonal conjugation on the second block without changing the joint law, and use Collins–Hayase [6], Proposition 2.9 with uniformly bounded operator norms. Convergence in probability of the individual spectra suffices by passing from each subsequence to a further almost surely convergent subsequence, with almost surely eventually bounded norms (obtain this by choosing summable exceptional probabilities). The same argument applied inductively to the sum of prior blocks and the next independent invariant block proves (13). No strong free-convolution edge claim is used.

The separation from radial policies persists for every such horizon. The free variance of a sum is the sum of the individual variances, since the centered mixed second moments vanish. From (11), the full law has first and second moments
\[
 \gamma a,\qquad \gamma a^2+\gamma^2a^2
                   -a(a-1)\sum_{j=1}^b\gamma_j^2 .
 \tag{14}
\]
The second is strictly smaller than the lower bound (12) for a radial law of the same mean if \(a>1\). These are new explicit realizable spectral examples beyond the radial class, not a proof that they exhaust all realizable spectra.

## References and scope

[1] S. Manikantan and A. Bhattacharjee, *Adaptive Random Matrices in Gaussian Bandits: Spectral Universality and Selection-Induced Outliers*, arXiv:2609.30321v2, https://arxiv.org/html/2609.30321v2 . Actual Definition 4.4, Proposition 5.4 Eq. (5.5), Corollary 5.5, Theorem 7.2 exponential-pool max-norm example, and Proposition 7.3 fixed-pool radial max-norm sharpness. The source gives exact Wishart for two-arm linear scores, fixed-direction outliers, and a radial exponential-pool witness; it does not give the kernel triangular law (2) or effective taller-dimension coupling.

[2] B. Stone, *The sharp time-uniform posterior-trace rate for adaptive Gaussian linear-score bandits*, companion manuscript, January 1, 2027, Theorem 2 kernel-direction witness. The present paper derives its exact full spectrum and edge laws rather than only its trace-order lower bound. Immutable parent proof: https://github.com/blakestone-x/math/blob/eb2936d706a41754bd4ebf7ecf13292a39cafae3/Random-Matrix-Theory/ManikantanBhattacharjee-OpenPosteriorTraceRate-ExactUniformLinearScoreOptimalPoolScaling-20270101/paper.md .

[3] P. Barone, *A generalization of Bartlett's decomposition*, Statistics & Probability Letters 81(3), 371–381 (2011), DOI 10.1016/j.spl.2010.11.015, actual Theorem 1 states the ordinary independent Gaussian upper-triangular Cholesky law; it explicitly credits Bartlett (1933) and Muirhead (1982), Theorem 3.2.14. https://www.sciencedirect.com/science/article/pii/S0167715210003342 . We prove the adapted triangular factor and use the classical independent one as the comparison.

[4] Z. D. Bai and Y. Q. Yin, *Limit of the smallest eigenvalue of a large dimensional sample covariance matrix*, Annals of Probability 21(3), 1275–1294 (1993); their theorem gives both limiting nonzero extreme eigenvalues under iid finite fourth moments and credits the earlier largest-eigenvalue theorem of Yin, Bai and Krishnaiah. Only iid standard Gaussian matrices are used here.

[5] B. Stone, *Exact attainable radial spectral laws and covariance entropy in exponential Gaussian bandits*, companion manuscript, January 1, 2027. Its weighted MP equation and exact radial scope are used in (12), and its Gaussian covariance-target synthesis is used in the second-moment comparison. Immutable proof: https://github.com/blakestone-x/math/blob/bdc97715983889143b91e87fce1e445b71f7a0e3/Random-Matrix-Theory/ManikantanBhattacharjee-ExponentialGaussianBandits-ExactAttainableRadialSpectralLaws-CovarianceEntropy-20270101/paper.md .

[6] B. Collins and T. Hayase, *Asymptotic Freeness of Layerwise Jacobians Caused by Invariance of Multilayer Perceptron: The Haar Orthogonal Case*, Communications in Mathematical Physics (2022), DOI 10.1007/s00220-022-04441-7; arXiv:2103.13466, actual Proposition 2.9 on independent Haar conjugation of symmetric matrices with compact limiting spectra, following Proposition 2.8 (which credits the general asymptotic freeness theorem). https://arxiv.org/html/2103.13466 . The free convolution application in Section 5 is explicitly classical; the input block spectral law here is (7).

Current targeted searches for Gaussian adaptive kernel/orthogonal linear-score selection with Bartlett factors and exponential-pool increased-dimension Wishart comparison found the source [1], classical noncentral/generalized Bartlett decompositions and Gaussian randomized range-finding literature, not the exact policy law and spectral separation stated here. The empirical law construction is limited to the specified kernel or independent kernel-block policies. We make no assertion of minimization or maximization over all directional policies, no claim of an optimal regret policy and no extreme eigenvalue fluctuation theorem.
