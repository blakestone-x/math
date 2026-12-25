# Exact spectral-tail counting and the limiting-law exponential tail for sample autocovariance matrices

Reviewed manuscript, 25 December 2026. The main counting and two-limit tail proofs passed two separate internal mathematical audits of the exact v1; the present v2 clarifies the causal scope of the limiting-law citation and supplies the elementary approximation bridge independently reconstructed by both reviewers. This is a companion to the Gaussian and finite-moment Xiao–Wu first-order theorems, not a second solution of that conjecture. It addresses the distribution of the many eigenvalues below the logarithmic edge and the separate large-value tail of the limiting empirical spectral distribution. No Gumbel or fine local spectral spacing claim.

## 1. Statements

Let \(A_{m,n}\) denote the biased known-zero-mean sample autocovariance matrix as in Xiao–Wu, Ann. Statist. 40 (2012), DOI 10.1214/11-AOS967, arXiv:1105.4563v2, Eq. (3). Thus
\[
 A_{m,n}(i,j)=\widehat\gamma_n(i-j),\quad
 \widehat\gamma_n(k)=n^{-1}\sum_{a=1}^{n-|k|}X_aX_{a+|k|}
\]
for \(|k|<n\), extended by zero elsewhere, \(0\le i,j<m\). It is positive semidefinite. The following two process classes are considered:

(G) Real centered stationary Gaussian processes with nonzero continuous spectral density \(f\), covariance convention \(\mathbb E X_0X_j=\int_{-\pi}^{\pi}e^{ij\theta}f(\theta)d\theta\). Set \(M=2\pi\max f>0\).

(L) Real linear processes \(X_t=\sum_{r\in\mathbb Z}a_r\xi_{t-r}\), nonzero absolutely summable real coefficients, iid real centered variance-one innovations with finite \(p\)-moment for some \(p>2\). Set \(H(\theta)=\sum_r a_re^{ir\theta}\), \(M=\max |H|^2>0\). The spectral density is \(|H|^2/(2\pi)\).

For \(\alpha>0\), define
\[
 C(\alpha)=\sup_{\substack{\|g\|_2=\|h\|_2=1\\{\rm supp}(g)\subset[0,1],\ {\rm supp}(h)\subset[0,\alpha]}}\|g*h\|_2^2.
\]
It is positive, nondecreasing and continuous. Our earlier spectral-edge result identifies \(C(\alpha)\) as the exact limit of \(\lambda_{\max}(A_{m,n})/(M\log n)\). We prove two stronger counting statements.

**Theorem 1 (polynomial spectral counts).** On one probability-one event for each fixed process, for every sequence \(m=m_n\) with \(m/n\to\alpha\in(0,\infty)\), and simultaneously for all \(0<t<C(\alpha)\),
\[
 \lim_{n\to\infty}\frac{\log \#\{i:\lambda_i(A_{m,n})>M t\log n\}}{\log n}
 =1-\frac{t}{C(\alpha)}. \tag{1}
\]
In this range the count is positive eventually. For \(t>C(\alpha)\) the count is zero eventually. At \(t=C(\alpha)\) only the upper bound on the exponent of \(1+\)count, namely zero, is claimed. The same statement holds for \(\ge\) in the count. As one consequence, for any deterministic ranks \(k_n\) with \(\log k_n/\log n\to\beta\in[0,1)\),
\[
 \lambda_{k_n}^{\downarrow}(A_{m,n})/(M\log n)\longrightarrow (1-\beta)C(\alpha).
 \tag{2}
\]
This applies pathwise simultaneously to aspect and rank sequences. It includes all fixed top ranks but describes many more.

**Theorem 2 (far tail of the empirical spectrum).** For any deterministic aspect sequence \(m/n\to\alpha>0\), put
\[
 L_n(u)=\frac1m\#\{i:\lambda_i(A_{m,n})>Mu\}.
\]
Then
\[
 \lim_{u\to\infty}u^{-1}\log \big(\liminf_{n\to\infty}\mathbb E L_n(u)\big)
 =\lim_{u\to\infty}u^{-1}\log \big(\limsup_{n\to\infty}\mathbb E L_n(u)\big)
 =-\frac1{C(\alpha)}. \tag{3}
\]
In particular if the empirical spectral distribution converges weakly in probability to a deterministic law \(\mu\), its far tail satisfies
\[
 \lim_{x\to\infty}\frac{\log\mu((x,\infty))}{x}=-\frac1{MC(\alpha)}.
 \tag{4}
\]
For the square sample autocovariance matrix in the causal subclass of (L), such limiting empirical laws are supplied by Basak–Bose–Sen, Bernoulli 20(3) (2014), 1234–1259, DOI10.3150/13-BEJ520, arXiv:1108.3147, Theorem 2.1 and Eq. (1.4), which are explicitly credited. Their Eq. (2.1) is written for one-sided coefficients, with a note that two-sided moving averages entail no difference. The elementary approximation bridge in Section 8.1 makes the square limiting law explicit for all two-sided (L) and also all (G); thus (4) holds unconditionally for those square classes. Their Theorem 2.3 also studies principal-submatrix band limits. The new statement determines the logarithmic far-tail rate and extends the expected spectral counting rate to every rectangular aspect without presupposing a limiting law. We do not infer (3) from (1) by exchanging limits.

## 2. Deterministic Fourier setup and exact uniform separation estimate

We use and recall the deterministic setup from the preceding proofs. For \(N=n+m\), \(U_s\) the first \(s\) columns of the \(N\)-point unitary Fourier matrix, \(P_s=U_sU_s^*\), and normalized sample Fourier vector \(Z=\sqrt{N/n}U_nx\) where \(x=(X_1,\dots,X_n)\), let \(D={\rm diag}(|Z_j|^2)\). Parseval with no wraparound aliasing gives
\[
 A_{m,n}=U_m^*DU_m,\qquad
 D^{1/2}P_mD^{1/2}\text{ has the same positive eigenvalues},\qquad
 A_{m,n}=n^{-1}T(x,m)^*T(x,m), \tag{5}
\]
where \(T(x,m)v=x*v\) is full linear convolution. All singular values of \(T(x,m)\) change by at most \(\|T(x-x',m)\|\le\sup_\theta|\sum(x_j-x'_j)e^{ij\theta}|\) under a replacement of the sample, with zero-extension of outputs for different sample lengths. Increasing \(m\) increases each existing ordered eigenvalue by principal-submatrix interlacing.

Put \(c_n=n/N\to c=1/(1+\alpha)\) and \(d_n=m/N\to d=1-c\). The geometric-sum kernels satisfy off-diagonal
\[
 |P_s(j,k)|\le1/(2{\rm dist}_N(j,k)).
\]
At fixed integer differences they converge to \(P_a^\infty(j,k)=\int_0^a e^{2\pi i(j-k)v}dv\) when \(s/N\to a\in(0,1)\). For fixed \(k_0\), restrictions of \(P_n,P_m\) to at most \(k_0\) distinct sites have least eigenvalue uniformly bounded away from zero for large \(n\). Indeed partition any subsequence of site sets by bounded circular differences, pass to constant offsets within groups and diverging distances across them. The limiting matrices split into finite restrictions of \(P_c^\infty,P_d^\infty\); each is positive definite because a finite nonzero exponential polynomial cannot vanish on a positive-length interval.

For positive semidefinite finite matrices define
\[
 {\cal M}(A,B)=\sup_{\|u\|,\|v\|\le1}\sum_j |(A^{1/2}u)_j|^2|(B^{1/2}v)_j|^2 .
\]
The same subsequence argument, the polar decomposition description of a projected unit ball on a finite site set, and continuity in finite matrix entries yield
\[
 \limsup_n\max_{|J|\le k_0}c_n^{-1}{\cal M}((P_n)_{JJ},(P_m)_{JJ})\le C(\alpha). \tag{6}
\]
In detail, the corresponding full projection supremum is \(\sup_{\|u\|,\|v\|\le1}\sum_{j\in\mathbb Z}|(P_c^\infty u)_j|^2|(P_d^\infty v)_j|^2=cC(\alpha)\), by torus Plancherel and the fact \(c+d=1\) makes convolution agree almost everywhere with ordinary convolution; rescale by \(c\). A finite block is bounded by this value and a direct sum by its largest block, since the sum of products of squared component norms is at most one. Conversely for any \(\delta>0\) there is a fixed finite offset set \(S\) and unit-ball vectors \(u=A^{1/2}a,w=B^{1/2}b\) with \(A=(P_c^\infty)_{SS}, B=(P_d^\infty)_{SS}\) and \(c^{-1}\sum|u_jw_j|^2>C(\alpha)-\delta\), by approximating the full sum by finitely many coordinates. These identities are the same deterministic ingredients as in the first-order theorem, with explicit Sen–Virág and Onatski credit.

We now strengthen the earlier off-cluster row-sum estimate (which lost a factor \(\log N\)) to a uniform bound.

**Lemma (uniform separated-cluster compression).** Let \(J\subset\mathbb Z/N\mathbb Z\) be partitioned into clusters, each of size at most \(k_0\), such that sites in different clusters have circular distance at least \(L\), where \(8\le L\le N/4\). Then the off-cluster part \(P_s^{\rm off}\) of \((P_s)_{JJ}\) satisfies
\[
 \|P_s^{\rm off}\|\le K k_0^2/L \quad (1\le s<N) \tag{7}
\]
for an absolute constant \(K\), independent of \(N\) and all cluster sizes and layouts.

Proof. For integer difference \(r\ne0\pmod N\) put \(Q_N(r)=1/[N(1-e^{2\pi ir/N})]\), and \(Q_N(0)=0\). Its circulant matrix has norm at most \(1/2\). Indeed the eigenvalues in the Fourier basis are real; the zeroth eigenvalue is \((N-1)/(2N)\) by pairing \(r,-r\), and the consecutive eigenvalue difference (using negative-sign Fourier exponent) is \(-1/N\) for \(k=0,\ldots,N-2\), because
\[
 \frac{e^{-2\pi ir/N}-1}{1-e^{2\pi ir/N}}=e^{-2\pi ir/N},\qquad
 \sum_{r=1}^{N-1}e^{-2\pi i(k+1)r/N}=-1.
\]
Hence all eigenvalues lie in \([-1/2,1/2]\). The derivative of the continuous expression away from multiples of \(N\) has absolute value at most \(K/{\rm dist}_N(r,0)^2\): differentiate explicitly, using \(|1-e^{2\pi ir/N}|\ge4{\rm dist}_N(r,0)/N\).

Assign different slot numbers \(1,\ldots,k_0\) to sites within each cluster. For a fixed slot pair \(a,b\), row sites of slot \(a\) in different clusters are separated by \(L\); likewise column sites of slot \(b\). Let \(\ell=\lfloor L/8\rfloor\ge1\), and replace each site by a vector of \(\ell\) consecutive circular lattice positions starting there, each coordinate \(\ell^{-1/2}\). For a fixed slot these unit vectors have disjoint supports, hence are orthonormal. Compress the circulant \(Q_N\) between these two slot families. The resulting rectangular matrix has norm at most \(1/2\). Delete its entries corresponding to the same cluster; there is at most one such entry in each row and column, so the deleted partial matching has norm at most \(1/2\), and the remaining matrix has norm at most one. Divide it by \(\ell\). At every off-cluster pair \(j,k\) the entry is now an ordinary arithmetic average of \(Q_N(j-k+u-v)\), \(0\le u,v<\ell\). Since circular distance between the original points is \(r\ge L\), the derivative bound gives difference from \(Q_N(j-k)\) at most \(K L/r^2\). For each row site, in any circular distance band of width \(L\) in either direction there are at most a bounded number (e.g. two) of sites of the given column slot, by their mutual separation. The same holds in columns. Thus the absolute row and column sums of this difference matrix are \(O(L\sum_{q\ge1}(qL)^{-2})=O(1/L)\). The rectangular Schur bound proves norm \(O(1/L)\) for the error. Since \(1/\ell=O(1/L)\), the desired off-cluster \(Q_N\) compression between each slot pair has norm \(O(1/L)\). Sum their zero-extended matrices over \(k_0^2\) slot pairs. Finally for off-diagonal entries,
\[
 P_s(j,k)=Q_N(j-k)\left(1-e^{2\pi is(j-k)/N}\right).
\]
The second term is unitary diagonal modulation of \(Q_N\), and off-cluster restriction commutes with modulation. Triangle inequality proves (7). This proof covers clusters of unequal sizes and arbitrary internal geometry; a minimum internal separation within clusters is not assumed.

If high-site weights satisfy \(\max |Z_j|^2\le B u\), it follows that off-cluster part of \(D_J^{1/2}P_mD_J^{1/2}\) has norm at most \(K k_0^2 B u/L\). This uniform-in-\(N\) estimate is what allows the distinct order of limits in (3).

## 3. Logarithmic scale for white noise: upper multiplicity

We use the iid finite-moment probability estimates established in the companion manuscript, and state their exact needed form. For Gaussian or finite \(p>2\) iid real variance-one inputs, let \(Z\) denote the sample Fourier vector and \(J\) a fixed deterministic set of bounded cardinality. The covariance identities for variance-one independent inputs are
\[
 {\mathbb E}Z_j\bar Z_k=c_n^{-1}P_n(j,k),\qquad
 {\mathbb E}Z_jZ_k=n^{-1}\sum_{r=0}^{n-1}e^{2\pi i(j+k)r/N}. \tag{8}
\]
The real covariance norm of the whole vector is at most \(1/c_n\), and that of one site at most one. For non-Gaussian inputs apply the prior truncation \(Y_{n,t}\) at \(n^v\), standardized to variance one, with \(1/p<v<1/2\); the probability of any truncation is polynomially small. Each fixed-dimensional real coefficient array has coefficients \(\le K n^{-1/2}\), and its log-MGF satisfies \(L(s)=s^\top\Sigma s/2+O(n^{v-1/2}\|s\|^3)\) uniformly for \(\|s\|\le K_1\sqrt{\log n}\). Consequently, if \(\|\Sigma\|\le B_0\), the finite-net Chernoff estimate for squared norm \(>a\log n\) is \(K_h n^{-(1-h)^2 a/(2B_0)+o(1)}\), any fixed \(h>0\). Gaussian inputs satisfy the same estimate directly. We also use the companion relative Gaussian box estimate: uniformly over uniformly positive definite covariance arrays, for real dimension \(l\), centered targets \(O(\sqrt{\log n})\), and box width \(n^{-\eta}\) with \(l\eta<(1/2-v)/2\), the actual probability is \(1+O(n^{-\kappa})\) times the corresponding Gaussian probability; the same applies to joint boxes for two fixed finite blocks. It is proved by exponential tilting, the derivatives of the log-MGF, and multivariate Berry–Esseen for convex sets under the tilt. In the Gaussian case it holds trivially. The exact non-Gaussian predecessor audited proof is 28,987 bytes SHA-256 b092e71111da9d429a367f2d23849dcdc9e9254f74d86bf2ac8d11f8f73fcc41; its reviewed version is 30,070 bytes SHA-256 0674ccfdeec925e2cd83e768de5909c6be173e14cbd672a9d6bd81757d89a019, identical mathematical content. We rely explicitly on that result rather than reprove the entire moderate-deviation lemma here.

Fix \(\alpha>0\), \(0<t<C(\alpha)\); write \(u=\log n\). For small \(\varepsilon>0\) let high sites be those with \(|Z_j|^2>\varepsilon u\). Use cluster distance threshold \(L=\lceil(\log n)^3\rceil\), so sites in different clusters are farther than \(L\). As in the first-order proof, with polynomially small failure all clusters have size \(<k_0\) for a sufficiently large fixed \(k_0\): a connected set of \(k_0\) high sites requires squared norm \(>k_0\varepsilon u\) and there are at most \(N(2k_0L)^{k_0-1}\) such sets. The real covariance bound and Chernoff estimate with \(h=1/4\) give exponent arbitrarily large by increasing \(k_0\). Also \(\max |Z_j|^2\le Bu\) with polynomial failure for sufficiently large fixed \(B\), and no high sites within \(2n^\tau\) of \(0,N/2\) with polynomial failure for sufficiently small \(\tau>0\) (use the individual covariance bound). Here all arguments are initially on the standardized truncated inputs for the non-Gaussian case; return to original inputs below.

Drop low sites at cost \(\varepsilon u\) in operator norm on \(U_m^*DU_m\). Use (7) on the high-site compression to remove interactions between different clusters at additional cost \(Kk_0^2Bu/L=o(u)\). The resulting block diagonal positive matrix has at most \(k_0\) eigenvalues per cluster. Its eigenvalues above \((t-\varepsilon-o(1))u\) can come only from clusters whose local block has largest value above that threshold, by Weyl and the agreement of positive eigenvalues in (5).

For each possible deterministic cluster \(J\) of size \(\le k_0\) and contained in a circular interval of length \(2k_0L\), outside the excluded exceptional sites, write \(C_J=c_n^{-1}(P_n)_{JJ}\). With \(q_J=Z_J^*C_J^{-1}Z_J\), the deterministic quadratic-form bound is
\[
 \|D_J^{1/2}(P_m)_{JJ}D_J^{1/2}\|
 \le q_J c_n^{-1}{\cal M}((P_n)_{JJ},(P_m)_{JJ}).
 \tag{9}
\]
This follows because \(Z_J=\sqrt{q_J/c_n}(P_n)_{JJ}^{1/2}a\), \(\|a\|\le1\); use (6) for the uniform asymptotic comparison. Thus contributing clusters require \(q_J\ge (t-\varepsilon-o(1))u/[C(\alpha)+o(1)]\). The real covariance of the complex-whitened vector is \(I/2+O(n^{-\tau})\) by (8): pseudo-covariances within the local set vanish at that rate, and the inverse square root is uniformly bounded. Its coefficient bounds are still \(O(n^{-1/2})\). Chernoff with a net slack chosen arbitrarily small makes the probability of that whitened energy event at most \(n^{-t/C(\alpha)+\delta}\), for any fixed \(\delta>0\) after choosing \(\varepsilon\) small enough and then large \(n\). There are \(O(N(4k_0L+1)^{k_0})=n^{1+o(1)}\) possible sets: enumerate a containing interval and the at most \(k_0\) positions. No conditioning on selected high clusters is needed. Markov bounds the count of contributing deterministic sets by \(n^{1-t/C(\alpha)+2\delta}\) with polynomially small failure (shrink the inner \(\delta\) if needed); multiplying by fixed \(k_0\) is absorbed in any final arbitrarily small exponent slack. This proves the upper half of (1) with polynomial failure for each fixed slack and aspect. If \(t>C(\alpha)\), the same deterministic bound and union bound yield no contributing blocks with polynomial failure. At equality the same upper argument yields count \(\le n^\delta\) with polynomial failure.

For the original non-Gaussian inputs, outside a polynomially improbable truncation event the sample Fourier vector differs from the standardized truncated one by multiplication by \(\sigma_n\to1\) and a deterministic uniform error \(o(1)\): the latter is bounded by \(\sqrt n\, |\mathbb E\xi\mathbf1_{|\xi|\le n^v}|=O(n^{1/2-v(p-1)})=o(1)\). On the high-probability maximum bound \(\max |Z_j|=O(\sqrt{\log n})\), the normalized diagonal squared multipliers differ by \(o(1)\) at scale \(\log n\). Applying Weyl in (5) and a fixed arbitrarily small threshold slack transfers the polynomial failure estimates. Equivalently one can use singular-value perturbation (5).

## 4. White-noise lower multiplicity at scale \(\log n\)

We give a separate argument for many eigenvalues, not simply many sites contributing to the same eigenvalue. Fix \(0<t<C(\alpha)\) and a desired small exponent slack \(\delta>0\). Let \(q_0\in(t/C(\alpha),1)\) satisfy \(q_0<t/C(\alpha)+\delta/8\), reducing \(\delta\) if needed. Choose the fixed finite offset set \(S\), cardinality \(k\), and corresponding \(u,w\) from Section 2 approximating the variational constant sufficiently well that
\[
 q_0 c^{-1}\sum_{j\in S}|u_jw_j|^2>t+\epsilon
\]
for some fixed \(\epsilon>0\). Define the target profile \(z_0=\sqrt{q_0/c}\,u\). Expected Gaussian energy at this profile is at most \(q_0\) in the complex covariance metric \(c^{-1}(P_c^\infty)_{SS}\). For each translate \(J=s+S\) with center \(s\) in any prescribed fixed interior frequency arc wholly in one signed half, the actual joint real covariance converges uniformly to that of the proper complex Gaussian with this covariance and is uniformly positive definite. A target box in real coordinates at \(\sqrt{\log n}z_0\), with side length \(2n^{-\eta}\), has probability at least \(n^{-q_0-\delta/8-2k\eta}\) for sufficiently large \(n\). This follows from the Gaussian density exponent and the relative local comparison in Section 3. The \(+\delta/8\) absorbs any slow convergence of \(c_n\). Take \(\eta>0\) with \(4k\eta<(1/2-v)/2\) for the non-Gaussian relative estimate, and \(2k\eta<\delta/8\). For Gaussian inputs only the latter is required.

Choose centers in the arc at spacing at least \(n^\chi\) for \(0<\chi<\delta/8\). There are \(\Theta(n^{1-\chi})\) centers. For two distinct centers their ordered local real blocks have cross-covariance \(O(n^{-\chi})\), since the covariance off-diagonal Fourier kernel decays with circular distance and the pseudo-covariance vanishes on the common signed arc. The analogous pair of Gaussian box probabilities is \(1+O(n^{-\chi}\log n)\) times the product, by comparing determinants and inverse quadratic forms on the product boxes. The relative tilted estimate for dimension \(4k\) in the non-Gaussian case then makes the actual pair probability \(1+O(n^{-\kappa})\) times the product of individual probabilities, uniformly in the center pair, for a fixed \(\kappa>0\). Therefore the number of occurrences \(V_n\) has mean \(\ge n^{1-t/C(\alpha)-\delta/2}\) for sufficiently large \(n\), and variance at most \(\mathbb E V_n+O(n^{-\kappa})(\mathbb E V_n)^2\). Choosing the intermediate \(\delta\) small ensures this mean grows polynomially. By Chebyshev, with polynomial failure \(V_n\ge(\mathbb E V_n)/2\), hence at least \(n^{1-t/C(\alpha)-\delta}\) for large \(n\).

Every successful block has local largest eigenvalue above \((t+\epsilon/2)\log n\) for large \(n\), by evaluation at \(w_n=((P_m)_{JJ})^{1/2}b\to w\); also every successful site's \(|Z_j|^2\le B\log n\) for a fixed \(B\) determined by the fixed profile. All successful blocks are disjoint and separated by at least \(n^\chi/2\) (fixed diameter of \(S\)). Compress the full \(D^{1/2}P_mD^{1/2}\) to their union and split into one block per successful center. By (7) the remaining cross-block operator has norm \(O(k^2 B\log n/n^\chi)=o(\log n)\), even when the number of successful blocks grows as a positive power. The block diagonal matrix has at least \(V_n\) eigenvalues above \((t+\epsilon/2)\log n\), one from each distinct block. Weyl within the compression and interlacing with the full matrix (5) prove multiplicity at least \(V_n\) above \(t\log n\). The same centering/truncation comparison transfers to actual non-Gaussian inputs with polynomial failure. This proof does not count multiple local maxima within one cluster; it uses mutually separated compressions and a genuine spectral perturbation estimate.

## 5. Filters, moments of counts, and interpolation for Theorem 1

For a finite real filter, the sample Fourier polynomial satisfies
\[
 \sum_{r=1}^n X_r e^{ir\theta}
 =H(\theta)\sum_{r=1}^n \xi_re^{ir\theta}+R_n(\theta)
\]
where the finite-boundary innovation remainder has supremum \(o(\sqrt{n\log n})\) with polynomially small failure (Gaussian maximum bound, or fixed finite \(p\)-moment and \(n^v\) threshold with \(v<1/2\)). The ideal squared diagonal \(D^H=\operatorname{diag}(|H(\theta_j)|^2|Z_j|^2)\) is dominated by \(MD\), while the actual squared diagonal differs from the ideal by \(o(\log n)\) in operator norm with polynomial failure. Thus the upper count bound transfers by positive semidefinite order and Weyl. For the lower bound choose a fixed interior frequency subarc with \(|H|^2>M-\zeta\), for arbitrarily small \(\zeta>0\); continuity makes one available even if the maximum is at an exceptional endpoint. On that subarc the lower profile block construction gives many blocks of ideal squared diagonal entries at least \((M-\zeta)|Z_j|^2\). Each has the corresponding local eigenvalue lower bound scaled by \(M-\zeta\), and off-block suppression (7) applies to the bounded ideal site weights. Alternatively use positive order on the whole compressed union. Let \(\zeta\downarrow0\) by choosing tolerances first. This transfers both count estimates with polynomial failure to any fixed finite filter (in either process class).

For almost sure interpolation consider a deterministic geometric sample grid \(n_j=\lceil(1+\rho)^j\rceil\), \(\rho>0\) small and fixed. The polynomial-failure results are summable on the grid. On one countable event for all rational aspect, threshold and slack choices and both bounding matrix sizes below, the finite-filter bound holds for every sufficiently large grid index. The boundary interpolation estimate from the predecessor proofs shows that for \(n_j\le n\le n_{j+1}\), the difference of full convolution operators of the prefix sample and the \(n_j\) sample has norm at most \(K\sqrt{\rho n_j\log n_j}\) for all input sizes \(m\), eventually almost surely, by controlling the Fourier supremum of all intervening segments. For iid Gaussian use Gaussian grid union bounds; for iid finite \(p\)-moment use the cited standardized truncation, Bernstein and summability on geometric scales (the bound also holds for any fixed finite filter by triangle inequality over its finitely shifted segments). The constant \(K\) is independent of \(\rho\) for each fixed filter, since Bernstein's variance term \(\le 2\rho n_j\) dominates its bounded-increment term eventually for each fixed \(\rho\).

Order the singular values of full convolutions decreasingly. Their change is bounded by this same difference norm uniformly in rank, not just at the top singular value. For \(m/n\to\alpha>0\) and rational choices \(a<\alpha<b\), for large \(j\) the matrix input sizes for intermediate \(n\) are bounded between \(\lfloor a n_j\rfloor\) and \(\lceil b n_{j+1}\rceil\). Compare singular values at these two sizes of \(n_j\)-sample convolutions by principal-submatrix interlacing, then compare to those for the actual sample by the norm difference. Normalizing by \(\sqrt{M n\log n}\), the conversion factors for the grid singular values satisfy
\[
 (1+\rho)^{-1/2}+o(1)\le\sqrt{n_j\log n_j/(n\log n)}\le1+o(1),
\]
and the additive error is \(O(\sqrt\rho)\). Thus the actual count at \(t\log n\) normalized as in (1) is squeezed between the grid counts with squared thresholds tending to \(t\) as \(\rho\downarrow0\), at limiting aspects \(a\) and \(b(1+\rho)\), respectively. More explicitly, comparing square-root threshold \(\sqrt t\) with these inequalities gives bounding thresholds \((\sqrt t\pm O(\sqrt\rho))^2(1+O(\rho))\); enlarge to nearby rational values to use the countable event. Logarithms of \(n\) and \(n_j\) have ratio tending to one. After taking \(\rho\downarrow0,a\uparrow\alpha,b\downarrow\alpha\) along rational choices and then threshold and exponent slacks to zero, continuity of \(C\) proves (1), including all real aspect and threshold choices by monotonic squeezing. This argument does not require the chosen aspect sequence itself to be deterministic; on the event the comparisons hold whenever the sizes lie between the rational envelopes eventually. For \(t>C(\alpha)\) the same upper threshold comparison implies eventual zero; at equality use the established upper exponent at any \(t'<t\). A count with \(\ge\) is squeezed between the strict counts at \(t\) and \(t-\varepsilon\). Formula (2) follows by comparing rank \(k_n=n^{\beta+o(1)}\) against the positive polynomial counts at thresholds just below and above \((1-\beta)C(\alpha)\) (for \(\beta=0\) use upper edge zero above \(C(\alpha)\)). No assertion about eigenvalue counts exactly at a boundary threshold without slack is needed.

Extend from finite filters to class (L) using the uniform Fourier norm domination of the finite-moment companion: for each shift \(r\),
\[
 K_r=\sup_{n\ge2}\sup_\theta \left|\sum_{j=1}^n\xi_{j-r}e^{ij\theta}\right|/\sqrt{n\log n},\quad
 {\mathbb E}K_r^p={\mathbb E}K_0^p<\infty.
\]
The proof used dyadic truncation and Bernstein for bounded terms, and Rosenthal for large discarded terms; no independence over shifts is required. Thus \(\sum |a_r|K_r\) is finite almost surely and the tail tends to zero, even in \(L^p\) by Minkowski. For truncations \(X^{(R)}\), the square-root eigenvalues normalized by \(\sqrt{\log n}\) differ uniformly in all input dimensions and ranks by at most \(\sum_{|r|>R}|a_r|K_r\), using (5). Also \(M_R\to M\). On the intersection of all finite-filter full-measure events, squeeze the counts at square-root threshold \(\sqrt{Mt}\) using that uniform perturbation before taking \(R\to\infty\); this yields (1) and its zero/edge statements for class (L).

For class (G), realize the Gaussian process as a two-sided \(\ell^2\) real filter of iid Gaussian innovations with transfer \(H=\sqrt{2\pi f}\). Approximate \(H\) uniformly by real even trigonometric polynomials \(H_R\) via Fejér means. The residual Gaussian process has covariance norm bounded by \(\|H-H_R\|_\infty^2\) on every finite sample. By the Gaussian Fourier supremum bound (grid size \(O(n^2)\), Gaussian tails and Borel–Cantelli), its normalized supremum at scale \(\sqrt{n\log n}\) is eventually at most \(K\|H-H_R\|_\infty\), with absolute \(K\). Thus the normalized square-root eigenvalues differ uniformly in ranks and dimensions by a vanishing amount on one countable full-measure event. Apply the same count squeeze and \(M_R\to M\). Distribution of the Gaussian path is determined by its covariance, so the probability-one result transfers to every realization of the specified stationary process.

## 6. Fixed-level local laws needed for Theorem 2

We now take normalization parameter \(u>0\) fixed while \(n\to\infty\), then send \(u\to\infty\). Let \(\widetilde Z_j=Z_j/\sqrt M\) and \(\widetilde D=\operatorname{diag}(|\widetilde Z_j|^2)\). The matrix with eigenvalues scaled by \(M\) is \(U_m^*\widetilde D U_m\). For a fixed finite offset set \(S\) and centers \(s_n\) with circular distance at least \(\sqrt n\) from \(0,N/2\), pass to a subsequence on which their frequency angles tend to \(\theta\) (possibly endpoints). Then \((\widetilde Z_{s_n+j})_{j\in S}\) converges in distribution to a proper centered complex Gaussian vector with covariance
\[
 h(\theta)^2 c^{-1}(P_c^\infty)_{SS},\quad h(\theta)=\sqrt{2\pi f(\theta)/M}\in[0,1].
 \tag{10}
\]
In class (L) interpret \(h=|H|/\sqrt M\). We allow the zero vector as a degenerate limit when \(h=0\).

For the innovation vector, (8) gives the covariance convergence and suppression of pseudo-covariance because the distance of centers from exceptional frequencies tends to infinity. Multivariate Lindeberg for independent summands applies: a fixed-dimensional coefficient array has entries bounded by \(K/\sqrt n\), and the Lindeberg quadratic tail is bounded by \(K\mathbb E[\xi^2\mathbf1_{|\xi|>c_0\sqrt n}]\to0\); Gaussian case immediate. For finite filters the normalized boundary remainder tends to zero in \(L^2\) uniformly in frequency (bounded number of innovation terms). For class (L), the tail filter contributes to each Fourier coordinate an \(L^2\) norm bounded by \(\sum_{|r|>R}|a_r|\), because each shifted innovation Fourier coordinate has second moment one. For class (G) use uniform transfer approximation and the covariance operator bound on the residual. Taking \(R\to\infty\) proves (10) by convergence of characteristic functions (or bounded Lipschitz tests). Complex scalar multiplication of a proper Gaussian translates into its covariance multiplier alone. For a fixed bound on offset diameters and cardinality there are finitely many shapes, so bounds deduced for all limits in (10) are uniform over the allowed centers and shapes by the subsequence argument. This holds even if frequencies approach exceptional limiting angles, provided their number-of-sites distance tends to infinity as required. If \(h=0\), events of strictly positive fixed squared norm have zero probability in the limit; thresholds away from zero otherwise are continuity sets of the finite Gaussian law. Joint lower box events near nonzero \(h\) have these same continuity properties.

We shall use three direct consequences. First any fixed-site squared norm has limiting upper tail \(\le \exp(-B u)\) at level \(B u>0\), uniformly over allowed centers. Second any bounded-cardinality connected cluster \(J\) (fixed maximum allowed diameter depending on \(u\), not on \(n\)) has real Gaussian limiting covariance norm at most \(K_0\) for a constant depending only on the fixed aspect, indeed \(\|c^{-1}(P_c^\infty)_{SS}\|\le1/c\). Thus for any specified \(k\) all sites being high at level \(\varepsilon u\) has limiting probability at most
\[
 \Pr(K_0\chi^2_{2k}>k\varepsilon u)
 \le K_k(1+u^k)e^{-k\varepsilon u/(2K_0)};
 \tag{11}
\]
one may take \(K_0=2/c\). Third, with \(C_J=c_n^{-1}(P_n)_{JJ}\), the limit of \(\widetilde Z_J^*C_J^{-1}\widetilde Z_J\) is \(h(\theta)^2\chi^2_{2|J|}/2\), so its tail at level \(a u\), \(a>0\), is uniformly bounded in the limit by \(K_{k_0,a}(1+u^{k_0})e^{-a u}\) for sets with \(|J|\le k_0\). We can take limsup over all shapes and centers for each fixed \(u,L,k_0\); the displayed inequalities are therefore valid without requiring any finite-\(n\) rates. Each statement follows from (10), finite covariance convergence, and the uniform lower eigenvalue bound. The exceptional centers within \(O(\sqrt n)\) sites are a vanishing fraction of all \(N\).

## 7. Upper tail at fixed threshold and large \(u\)

Fix arbitrarily small \(\varepsilon>0\), sufficiently large fixed \(B>0\), and \(L=\lceil u^2\rceil+8\) for \(u\) sufficiently large. Start with the spectrum of \(U_m^*\widetilde D U_m\). First set to zero every diagonal \(\widetilde D_j\) greater than \(Bu\), and every site within \(2\sqrt n\) of exceptional frequencies. This changes the compressed matrix by rank at most the number removed: a single diagonal change contributes a rank-one matrix. For Hermitian matrices the difference of their counts above any real level is bounded by rank of the difference, by the min-max principle. By (10) and uniformity over centers after discarding exceptional sites, the \(\limsup_{n\to\infty}\) of expected removed count divided by \(m\) is at most \((1/c')e^{-Bu}\) for some finite aspect-dependent constant (since \(N/m\to1/d\), any \(c'<d\) suffices). Exceptional removals themselves contribute \(o(1)\).

Now call surviving sites high when \(\widetilde D_j>\varepsilon u\) and join high sites at distance at most \(L\). For every site in a cluster of size at least \(k_0\), there is a connected \(k_0\)-site subset containing that site. This is obtained by growing the subset one edge at a time in the connected cluster. Given the site's index there are at most \((2k_0L)^{k_0-1}\) such subsets: order them by such a growing process, and choose each new index within \(L\) of one of the at most \(k_0\) previous ones. Their diameters are at most \(2k_0L\), fixed as \(n\to\infty\) for each \(u\), and all nonexceptional. By (11), union bound, and summing over root sites, the \(\limsup_n\) expected fraction (relative to \(m\)) of sites in oversize clusters is at most
\[
 K (2k_0L)^{k_0-1}(1+u^{k_0})e^{-k_0\varepsilon u/(2K_0)} .
\]
Remove all these sites by diagonal zeroing, again paying at most this rank fraction. Choose fixed \(B\) and then fixed \(k_0\) large enough that both rare-site exponents exceed \(2/C(\alpha)\). These choices are independent of \(n,u\).

Drop all remaining low entries at norm cost \(\varepsilon u\). The surviving high clusters have size \(<k_0\) and diagonal weights at most \(Bu\), so replacing their compression by block diagonal costs \(K k_0^2 B u/L=o(u)\) by (7). Therefore on every outcome the count above \(u\) is bounded by the number of rank-removed sites plus the number of eigenvalues in these blocks above \((1-\varepsilon-o(1))u\); the \(o(1)\) here depends on \(u\to\infty\), not on \(n\to\infty\). Each such block contributes at most \(k_0\). By (9) now for \(\widetilde Z\) and (6), any contributing block requires whitened energy at least \((1-2\varepsilon)u/[C(\alpha)+\varepsilon]\) for all sufficiently large \(u\), then sufficiently large \(n\). There are at most \(K N(4k_0L+1)^{k_0}\) deterministic possible cluster sets as before. The third consequence of (10) bounds their limiting energy tail probability by a fixed polynomial in \(u\) times \(\exp[-u(1-2\varepsilon)/(C(\alpha)+\varepsilon)]\). Summing this over possible sets, multiplying by \(k_0/m\), and taking \(\limsup_n\), gives an upper bound for the leading count fraction by this exponential times a fixed power of \(u\), since \(L=O(u^2)\) and \(N/m\) is bounded. All other removal terms have strictly stronger exponential rates. Thus
\[
 \limsup_{u\to\infty}u^{-1}\log\limsup_{n\to\infty}\mathbb E L_n(u)
 \le-\frac{1-2\varepsilon}{C(\alpha)+\varepsilon}.
\]
Send \(\varepsilon\downarrow0\). This is the needed upper tail without any illicit limit interchange.

## 8. Matching lower tail at fixed threshold

Fix a small \(\varepsilon>0\). Choose \(q_0>1/C(\alpha)\), as close to it as desired, and finite offsets \(S\) with \(u_0=((P_c^\infty)_{SS})^{1/2}a,\ w_0=((P_d^\infty)_{SS})^{1/2}b\), \(\|a\|,\|b\|\le1\), satisfying
\[
 q_0c^{-1}\sum_{j\in S}|(u_0)_j(w_0)_j|^2>1+\epsilon
\]
for a fixed \(\epsilon>0\) (not required equal to \(\varepsilon\)). Put \(z_0=\sqrt{q_0/c}\,u_0\). Fix a nonexceptional interior frequency arc on which \(h(\theta)^2>1-\varepsilon\); such an arc exists by continuity and attainment of the positive maximum. At each center \(s\) in the arc define a success event that the normalized vector \(\widetilde Z_J\), \(J=s+S\), lies in the real box of fixed side length 2 centered at \(\sqrt u z_0\). For sufficiently large \(u\) and then large \(n\), each successful block's largest eigenvalue for the squared diagonal \(\widetilde D_J\) exceeds \((1+\epsilon/2)u\), by the local vector \(w_n=((P_m)_{JJ})^{1/2}b\) and continuity of the kernels; the box width gives \(O(1/\sqrt u)\) relative profile error and all its squared weights are at most \(Bu\) for a fixed \(B\). 

For each fixed \(u\), choose centers on a deterministic grid of spacing at least \(2L+2\,{\rm diam}(S)+2\), \(L=\lceil u^2\rceil+8\), in the chosen arc; their number is at least \(b_0 N/L\) for \(\liminf_{n\to\infty}\), with \(b_0>0\) depending on the arc and \(S\). The successful blocks are then mutually separated by at least \(L\). Apply (7) to the compression onto the union of just those blocks: cross-block norm is \(O(k^2Bu/L)=o(u)\) as \(u\to\infty\), regardless of how many blocks are successful. As before at least one distinct eigenvalue above \(u\) per successful block follows from Weyl and interlacing. For the expectation lower bound no independence or relative joint event approximation is needed.

The limiting Gaussian in (10) for a center in the arc has inverse-covariance quadratic exponent at the box center at most \(q_0 u/(1-\varepsilon)\) by the definition of \(z_0\). Its covariance ranges over a compact set of positive definite matrices, with least eigenvalue uniformly bounded away from zero by the finite offset geometry and the lower bound \(h^2\ge1-\varepsilon\). Throughout the fixed box the exponent differs from its value at the center by at most \(K\sqrt u+K\), and the Gaussian density prefactor is bounded below uniformly. The mass of the box is therefore at least
\[
 b_1\exp[-q_0 u/(1-\varepsilon)-K\sqrt u-K].
\]
By (10) this is also the limiting lower probability uniformly over chosen centers (taking \(\liminf_n\) for each fixed \(u\)). Consequently for large \(u\)
\[
 \liminf_n\mathbb E L_n(u)\ge
 b_2 L^{-1}\exp[-q_0 u/(1-\varepsilon)-K\sqrt u-K].
\]
Taking logarithms divided by \(u\), then \(q_0\downarrow1/C(\alpha)\) and \(\varepsilon\downarrow0\), gives the lower rate \(-1/C(\alpha)\). Together with Section 7, proves (3) (both log-limit expressions exist and coincide). If a deterministic limiting empirical law exists, weak convergence in probability and bounded fractions give expectation convergence at continuity levels. For all sufficiently large \(x\), squeeze its tail between nearby continuity thresholds in \([(1-\delta)x,(1+\delta)x]\), which exist because a probability measure has at most countably many atoms; send \(\delta\downarrow0\). This proves (4) even without proving continuity of the limiting law. In particular its support is unbounded, and (4) quantifies its exact logarithmic tail, rather than merely identifying unbounded support.


### 8.1. Elementary approximation bridge for the square limiting law

The following bridge makes precise the extension of the BBS square limiting empirical distribution to the two-sided and continuous Gaussian cases. It is standard singular-value approximation, not a new limiting-law method or a new BBS priority claim. Their Theorem 2.1(a) already proves a deterministic weak limit for every finite causal filter with iid centered variance-one inputs. A finite two-sided filter has exactly the same law as such a filter by shifting the two-sided innovation indexing; if any leading zero coefficient occurs, shift past it. A zero filter has the trivial point-mass limit. In particular every finite approximant used here has a deterministic square limiting law by that theorem.

For sample vectors \(x,y\in\mathbb R^n\), let \(\nu_{n,m}(x)\) be the empirical probability law of the \(m\) nonnegative numbers \(\sqrt{\lambda_i(A_{m,n}(x))}\), which are the singular values of \(T(x,m)/\sqrt n\) including zeros. Mirsky's singular-value inequality yields the exact bound
\[
 W_2(\nu_{n,m}(x),\nu_{n,m}(y))^2
 \ \le\ {1\over m n}\|T(x-y,m)\|_{\rm F}^2
 \ =\ {1\over n}\sum_{j=1}^n|x_j-y_j|^2. \tag{11a}
\]
Indeed matching sorted singular values is an admissible coupling, and each of the \(m\) columns contains exactly the shifted, zero-padded residual sample. In particular the bounded-Lipschitz distance \(d_{\rm BL}\) between the two square-root spectral laws is bounded by the right side of (11a) to the power \(1/2\). For jointly stationary sample processes, taking expectations and using Jensen bounds that distance by the one-coordinate residual standard deviation (or root second moment without centering), uniformly in \(n,m\).

For (L), let \(X^{(R)}\) be truncation to coefficients with \(|r|\le R\) on the same innovation sequence. Then
\[
 \sup_n{\mathbb E}d_{\rm BL}(\nu_{n,n}(X),\nu_{n,n}(X^{(R)}))
 \ \le\ (\mathbb E|X_0-X_0^{(R)}|^2)^{1/2}
 =\Big(\sum_{|r|> R} a_r^2\Big)^{1/2}\ \longrightarrow 0. \tag{12}
\]
For (G), realize the process in law by the real two-sided Gaussian filter with transfer \(H=\sqrt{2\pi f}\), whose coefficients are square summable. Approximate \(H\) by the real even finite Fejér polynomials \(H_R\) as in the spectral-edge proof, on the same iid Gaussian innovations. Parseval gives residual second moment \((2\pi)^{-1}\int |H-H_R|^2\), tending to zero. Hence the same uniform estimate (12) holds with this residual standard deviation. This realization is sufficient since convergence in probability to a deterministic law is a property of the sample laws.

Write \(\nu_R\) for the deterministic weak limit of \(\nu_{n,n}(X^{(R)})\), obtained by taking the continuous square root of the BBS limiting eigenvalue law. The uniform estimate between two finite approximants (11a), their convergence in probability and boundedness of \(d_{\rm BL}\) imply, by passing to the \(n\)-limit in the expected distance,
\[
 d_{\rm BL}(\nu_R,\nu_S)\le
 (\mathbb E|X_0^{(R)}-X_0^{(S)}|^2)^{1/2}\longrightarrow0
 \qquad(R,S\to\infty).
\]
These deterministic laws are tight: the empirical second moment of \(\nu_{n,n}(X^{(R)})\) is exactly \(n^{-1}\sum_{j=1}^n|X_j^{(R)}|^2\), so bounded continuous truncation of the squared variable and convergence in probability give \(\int z^2\,d\nu_R(z)\le\mathbb E|X_0^{(R)}|^2\); the latter is uniformly bounded. Consequently the Cauchy family in bounded-Lipschitz distance has a unique weak limit \(\nu\), by tightness and subsequence uniqueness. Triangle comparison with a fixed sufficiently large \(R\), (12), and the finite-approximant limit gives \(d_{\rm BL}(\nu_{n,n}(X),\nu)\to0\) in probability. Pushing forward by the continuous square function yields the deterministic square eigenvalue law \(\mu\) for the full process. This proves the asserted square application of (4) for both classes. It requires only the BBS finite-filter theorem and the displayed uniform residual estimate; no unproved rectangular limiting law is used. Formula (3) remains valid at every positive aspect, whether or not a limiting law is otherwise available.


## 9. Prior and verification scope

The main first-order Xiao–Wu conjecture concerns only the largest eigenvalue; (1)–(4) are follow-on spectral multiplicity and bulk-tail theorems. The reviewed continuous-spectrum Gaussian and finite-moment iid-filter manuscripts supply deterministic spectral localization and probability estimates, explicitly credited as dependencies; both passed two internal mathematical audits. The uniform separated-cluster estimate (7), multiplicity argument and two-limit expected spectral tail bounds are the additional proofs.

Essential antecedents: Arnab Sen and Bálint Virág, *The top eigenvalue of the random Toeplitz matrix and the sine kernel*, Ann. Probab. 41(6) (2013), 4050–4079, DOI10.1214/13-AOP863, arXiv:1109.5494; Alexei Onatski, *Precise asymptotics for the norm of large random rectangular Toeplitz matrices*, arXiv:2509.04349v1; Basak, Bose and Sen, *Limiting spectral distribution of sample autocovariance matrices*, Bernoulli 20(3) (2014), 1234–1259, DOI10.3150/13-BEJ520, arXiv:1108.3147; Davis and Mikosch, *The maximum of the periodogram of a non-Gaussian sequence*, Ann. Probab. 27(1) (1999), 522–536, DOI10.1214/aop/1022677270. The scalar orthogonal-frequency maximum and the ordinary full-diagonal Toeplitz edge are different from the correlated zero-padded convolution spectrum here. The exact kernel comparison in (7) uses a classical discrete Hilbert-transform bound, proved directly in this manuscript; neither Hilbert-transform norm bounds nor Fourier localization per se are asserted to be novel.

Direct WRS title/source screening at 12,447 works found no match for sample autocovariance eigenvalue counts logarithmic spectral tail, random Toeplitz polynomial eigenvalue count spectral tail, sample autocovariance limiting spectral distribution exponential tail, or exact Basak–Bose–Sen arXiv1108.3147. Indexed conventional search found the adjacent ordinary Toeplitz norm, sample autocovariance limiting law and periodogram literature cited above, not these exact count or tail formulas. Direct EvidencePress catalog previously found no autocovariance spectral result. Priority remains provisional; no external peer review or Lean certification. No exact Gumbel limit, slope of subleading terms, or microscopic eigenvalue-process limit is claimed.

### Review provenance and exact revision

The immutable original candidate v1 had 40,238 UTF-8 bytes, SHA-256 a5f413fdb4e49c60c65acf863df82b0f02cd406513959364f28efe581afbf1ea. The independent mathematical review records are “Independent cold mathematical audit — Xiao–Wu spectral counts and far-tail empirical spectrum” (Geometry2; 10,243 bytes) and “Independent Xiao–Wu spectral count/LSD exponential-tail cold audit — PASS, BBS causal scope bridge required” (Recovery4; 11,513 bytes). Both passed the polynomial count, uniform separation, multiplicity, and two-limit results, with the explicit BBS citation-scope requirement. Geometry2 previously authored a related first-order extension, not this count or separation theorem; Recovery4 separately reviewed the exact finite-moment dependency. Both independently reconstructed the elementary residual argument in Section 8.1. Changes in v2 are review status, precise source/dependency credit, the stated causal-scope adjustment and the newly written Section 8.1 bridge. Sections 2–8 mathematical arguments for (1)–(4) are unchanged except the predecessor version metadata. No external expert review or Lean proof is claimed. The explicit bridge is separately checked against the original BBS theorem; the audit record for its final text is kept with the release.

The review-complete v3 differs from v2 only by changing the new Mirsky equation label (11) to (11a) and its two local references to avoid a duplicate equation label. The v2 bridge was separately checked by Recovery4 against the exact original proof and primary BBS source, mathematical PASS.
