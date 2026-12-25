# The sharp Gaussian sample-autocovariance spectral norm: a correction of the 2012 Xiao–Wu conjecture

**Research manuscript, 25 December 2026; two independent internal mathematical reviews passed.** We identify the correct leading constant for the full sample autocovariance matrix of real stationary Gaussian time series with continuous spectral density, and for every fixed positive matrix-to-sample aspect ratio. In particular, already independent standard normal observations disprove the explicit first-order conjecture of Xiao and Wu, *Covariance matrix estimation for stationary time series*, Annals of Statistics 40 (2012), DOI 10.1214/11-AOS967, arXiv:1105.4563v2 §2 immediately after (9). Their conjecture of a Gumbel law after unspecified other centering and scaling is separate and is not settled here.

The proof resolves the finite-frequency localization and dependence issue specific to the autocovariance matrix: Fourier samples are strongly correlated because the signal is zero padded, not the independent Fourier coordinates of an ordinary full-diagonal Toeplitz ensemble. The frequency projection/localization method and the resulting sine-kernel variational constants are related to (and explicitly credit) Sen–Virág (2013) and Onatski (2025), arXiv:2509.04349v1. We use a different Gaussian covariance whitening argument for the zero-padded model; the latter papers' ordinary random Toeplitz matrices do not have the zero-padded repeated data diagonals of a full linear-convolution operator. Priority remains provisional.

## 1. Statements and normalization

Let \((X_t)_{t\in\mathbb Z}\) be a real mean-zero stationary Gaussian process with continuous spectral density \(f\ge0\) under the convention
\[
 {\mathbb E}(X_0X_k)=\int_{-\pi}^{\pi}e^{ik\theta}f(\theta)\,d\theta .
\]
Write \(M_f=2\pi\max_\theta f(\theta)\), assumed positive (the identically zero process needs no normalization). For a sample of length \(n\), use the biased sample autocovariances exactly as in Xiao–Wu (3):
\[
 \widehat\gamma_n(k)=\frac1n\sum_{t=1}^{n-|k|}X_tX_{t+|k|}\quad (|k|<n),\qquad
 \widehat\gamma_n(k)=0\quad (|k|\ge n).
\]
The real symmetric positive semidefinite matrix of order \(m\ge1\) is
\[
 A_{m,n}=(\widehat\gamma_n(i-j))_{0\le i,j<m}.
\]
In particular \(A_{n,n}\) is the full matrix in their conjecture. All logarithms are natural.

For \(\alpha>0\), define the deterministic convolution constant
\[
 C(\alpha)=\sup\bigl\{\|g*h\|_{L^2(\mathbb R)}^2:
 \|g\|_2=\|h\|_2=1,\ 
 \operatorname{supp}g\subseteq[0,1],\
 \operatorname{supp}h\subseteq[0,\alpha]\bigr\}.
 \tag{1}
\]
Complex functions are allowed, although absolute values of the functions never decrease the objective. Intervals may instead be centered, by translation invariance. Norms and supports are understood modulo null sets.

**Theorem.** There is an event of probability one on which for every \(\alpha\in(0,\infty)\) and every sequence of positive integers \(m=m_n\) satisfying \(m_n/n\to\alpha\),
\[
 \frac{\lambda_{\max}(A_{m_n,n})}{M_f\log n}\longrightarrow C(\alpha).
 \tag{2}
\]
For each deterministic such sequence the convergence also holds in \(L^q\) for every finite \(q>0\) (interpreted as convergence of the \(q\)th absolute error moment). The function \(C\) is positive, nondecreasing, Lipschitz with constant one, and \(C(\alpha)=\alpha C(1/\alpha)\), with \(C(\alpha)\le\min(1,\alpha)\). Moreover,
\[
 \frac23\le C(1)<1,\qquad
 C(1)=\|\mathsf{Sin}\|_{2\to4}^{\,4},
 \tag{3}
\]
where \(\mathsf{Sin}\) is the orthogonal projection on functions on \(\mathbb R\) with Fourier support in \([-1/2,1/2]\) under the \(e^{-2\pi i x\xi}\) transform convention, the classical sinc-kernel projection.

Consequently the conjectured ratio in Xiao–Wu §2 converges almost surely to \(C(1)<1\) instead of one throughout the indicated Gaussian class. In fact independent real \(N(0,1)\) observations with \(f=1/(2\pi)\) suffice. The theorem gives the exact first-order coefficient, not merely a strict upper bound. No claim is made about the separate Gumbel fluctuation conjecture.

Elementary deterministic facts. Young's inequality and Cauchy–Schwarz give \(0<C(\alpha)\le\min(1,\alpha)\), with positivity obtained from constant nonnegative functions on the respective supports. Interchange \(g,h\) and rescale the coordinate by \(\alpha\) to obtain \(C(\alpha)=\alpha C(1/\alpha)\). For \(\beta>\alpha\), split a unit \(h\) into its restrictions to \([0,\alpha]\) and \((\alpha,\beta]\). Then
\[
 \|g*h\|_2\le\sqrt{C(\alpha)}\|h_1\|_2+
       \sqrt{\beta-\alpha}\|h_2\|_2
 \le\sqrt{C(\alpha)+\beta-\alpha},
\]
using Young on the second part. Monotonicity follows from support inclusion, giving the asserted Lipschitz bound.

For \(\alpha=1\), test \(g=h=1_{[0,1]}\); the squared norm of the triangular convolution is \(2/3\). If \(C(1)=1\), choose unit sequences \(g_j,h_j\) approaching this value. Young gives \(\|g_j\|_1,\|h_j\|_1\to1\). On their support interval,
\(\||g_j|-1\|_2^2=2(1-\|g_j\|_1)\to0\), and likewise for \(h_j\). Another application of Young shows \(|g_j|*|h_j|\to 1_{[0,1]}*1_{[0,1]}\) in \(L^2\). Since \(|g_j*h_j|\le |g_j|*|h_j|\), this contradicts the limiting norm one. Thus strict inequality holds without requiring numerical estimates or existence of a maximizer. For the final equality in (3), use Plancherel to write the convolution norm as the \(L^2\) norm of the product of Fourier transforms of \(g,h\). Center their unit intervals. By Cauchy–Schwarz the supremum over two unit band-limited functions equals the fourth power of the largest \(L^4\) norm of one (take both the same). This is precisely the stated operator norm. This constant, familiar from the ordinary Toeplitz theory, is not asserted to be newly discovered.

## 2. Linear convolution and exact Fourier compression

First assume \(X_t\) are independent real standard Gaussian variables. Set \(N=n+m\) and define the discrete unitary Fourier transform \(F_N\) by entries \(N^{-1/2}e^{2\pi i jr/N}\), \(0\le j,r<N\). For \(1\le s<N\), let \(U_s\) be its first \(s\) columns, and \(P_s=U_sU_s^*\). The dependence on \(N\) of these objects is understood. Let \(x=(X_1,\ldots,X_n)\) and
\[
 Z=\sqrt{N/n}\,U_nx,\qquad D=\operatorname{diag}(|Z_j|^2).
 \tag{4}
\]
Then
\[
 A_{m,n}=U_m^*DU_m,\qquad
 \lambda_{\max}(A_{m,n})=\|D^{1/2}P_mD^{1/2}\|.
 \tag{5}
\]
Indeed, the coefficient of the Fourier product \(|\sum_{r=0}^{n-1}X_{r+1}e^{ir\theta}|^2/n\) at lag \(i-j\) is exactly the sample covariance, with no aliasing for \(|i-j|<m\), since \(N=n+m\). Alternatively (5) is the Parseval identity for the full *linear*, not cyclic, convolution \(x*v\) of length \(n+m-1\):
\[
 \lambda_{\max}(A_{m,n})=\frac1n\|T(x,m)\|^2,\qquad
 T(x,m)v=x*v,\quad v\in\mathbb C^m .
 \tag{6}
\]
A real matrix has the same Euclidean operator norm over real and complex vectors. Formula (6) will also be used for the almost-sure passage in \(n\).

For the rest of Sections 2–5 consider a deterministic sequence \(m/n\to\alpha\in(0,\infty)\). Set \(c_n=n/N,\ d_n=m/N,\ c=(1+\alpha)^{-1},\ d=\alpha/(1+\alpha)\), so \(c_n+d_n=c+d=1\). All constants in estimates can be chosen uniformly for these ratios in sufficiently small fixed neighborhoods of their limits. Denote circular distance of two integer indices modulo \(N\) by \(\operatorname{dist}_N(j,k)\). The projection kernels are
\[
 (P_s)_{jk}=\frac1N\sum_{r=0}^{s-1}e^{2\pi i(j-k)r/N},\qquad
 |(P_s)_{jk}|\le \frac{1}{2\operatorname{dist}_N(j,k)}\quad(j\ne k).
 \tag{7}
\]
The bound uses the geometric sum and \(\sin(\pi z/N)\ge 2z/N\) for \(0\le z\le N/2\). Also \(P_s\) is Hermitian and \(0\preceq P_s\preceq I\). Let \(P_a^\infty\) be the orthogonal Fourier projection on \(\ell^2(\mathbb Z)\) corresponding to the frequency interval \([0,a]\subset\mathbb R/\mathbb Z\), whose kernel is
\[
 (P_a^\infty)_{jk}=\int_0^a e^{2\pi i(j-k)t}\,dt \qquad (0<a<1).
 \tag{8}
\]
For fixed integer differences and \(s/N\to a\), (7) converges to (8). For distances tending to infinity, (7) tends to zero uniformly.

Gaussian covariance identities are, from (4),
\[
 {\mathbb E}Z_j\overline{Z_k}=c_n^{-1}(P_n)_{jk},\qquad
 {\mathbb E}Z_jZ_k=\frac1n\sum_{r=0}^{n-1} e^{2\pi i(j+k)r/N}.
 \tag{9}
\]
Each \(Z_j\) has total second moment one; the generally nonzero second expression (the pseudo-covariance) encodes the reality of the data. Its magnitude is bounded by \(K/\operatorname{dist}_N(j,-k)\) when the distance is nonzero. Here and below \(K\) may change but is bounded for \(c_n\) bounded away from zero. The real covariance operator of the entire vector \((\operatorname{Re} Z,\operatorname{Im} Z)\) is bounded by \(c_n^{-1}\), since it is the image of \(n\) independent standard normals under a real-linear isometry times \(c_n^{-1/2}\). This also bounds any restriction to a subset of sites. For an individual site the largest real covariance eigenvalue is at most one, by the total second moment one.

## 3. Main finite block localization for an upper bound

We prove for every fixed \(\delta>0\) that
\[
 \Pr\left\{\frac{\lambda_{\max}(A_{m,n})}{\log n}>C(\alpha)+\delta\right\}
 \le K_\delta n^{-\kappa_\delta}
 \tag{10}
\]
for some \(\kappa_\delta>0\) and all sufficiently large \(n\). Constants may depend on the limiting ratio, and the sufficiently large \(n\) may depend on the given deterministic aspect-ratio sequence. No rate of convergence of the latter is assumed.

Fix a small threshold \(\varepsilon>0\). Let \(H=\{j:|Z_j|^2>\varepsilon\log n\}\), and put \(L=(\log n)^3\). Join sites of \(H\) whose circular distance is at most \(L\), and partition into connected components called clusters. There is a fixed integer \(k_0\) (depending on \(\varepsilon\) and the ratio bounds) so that, with failure probability at most \(O(n^{-\kappa})\), every cluster contains fewer than \(k_0\) sites. Indeed, any connected set of \(k_0\) sites can be grown by adding one site within circular distance \(L\) of a previous site. Thus the number of such sets is at most \(N(2k_0\lceil L\rceil)^{k_0-1}\) by enumerating a root and an order with this property. For a fixed such set \(J\), (9) and the real covariance bound imply
\[
 \sum_{j\in J}|Z_j|^2\ \preceq_{\rm st}\ K\chi^2_{2k_0}.
\]
Here stochastic domination follows by diagonalizing the real covariance and coupling its eigenvalue-weighted independent squared normals. The event that all \(J\) are high requires a sum above \(k_0\varepsilon\log n\), with probability \(O((\log n)^{k_0-1} n^{-k_0\varepsilon/(2K)})\), by the explicit chi-square tail. Choose \(k_0\varepsilon/(2K)>3\). A connected component of size at least \(k_0\) contains a connected \(k_0\)-vertex subset; the union bound proves the assertion. Also \(\max_j|Z_j|^2\le B\log n\) except with polynomially small failure, for fixed sufficiently large \(B\), by the individual covariance bound and a union bound over the \(N=O(n)\) sites.

Let \(\tau>0\) satisfy \(0<\tau<\varepsilon/8\) and \(\tau<1/4\). Exclude from the circle the sites within circular distance \(2n^\tau\) of \(0\) or \(N/2\) (the latter can be half-integer). Their number is \(O(n^\tau)\). The same individual bound gives
\[
 \Pr\{H\hbox{ meets the excluded sites}\}
 \le O(n^{\tau-\varepsilon/2}),
 \tag{11}
\]
since \(\chi^2_2\) has survival \(e^{-t/2}\). This real-covariance bound also covers the exact zero and Nyquist special sites, where there is no proper complex Gaussian assumption.

Consider the event where the above three properties hold. Truncate \(D\) by setting its entries off \(H\) to zero, obtaining \(D_H\). By (5) and the operator norm bound for positive diagonal matrices, the resulting largest eigenvalue differs from the original by at most \(\varepsilon\log n\). The nonzero spectrum of \(U_m^*D_H U_m\) is the same as that of \(D_H^{1/2}P_mD_H^{1/2}\). On \(H\) discard all entries connecting different clusters in the latter. The operator norm error is \(o(\log n)\), deterministically on the stated event. To see this, by (7) each off-cluster entry has absolute value at most \(B\log n/(2r)\) at circular distance \(r\). A cluster has size \(< k_0\), and any two sites in different clusters are at distance \(>L\). For a fixed \(j\in H\), split the two directions around the circle into intervals of integer length \(\lfloor L\rfloor\). Each such interval can meet at most one cluster (as its sites would otherwise have distance at most \(L\)), hence contains fewer than \(k_0\) sites. The first off-cluster interval occurs outside distance \(L\); the harmonic sum from later intervals is at most \(K k_0\log N/L\). Thus every off-cluster row sum is bounded by \(K B k_0\log n\,\log N/L=o(\log n)\). The error matrix is Hermitian, so its operator norm is bounded by its maximum absolute row sum. We have reduced the upper bound to the largest local principal block on a cluster \(J\).

We next control all local Gaussian vectors at once. Each cluster has at most \(k_0\) sites and can be unwrapped into an interval of length at most \(2k_0 L\), because it is connected by steps of length at most \(L\); this diameter is \(o(n^\tau)\). The factor two is harmless. No cluster wraps across an excluded neighborhood. For any such nonempty index set \(J\) of size at most \(k_0\), within a common unwrapped interval of length \(2k_0 L\), outside the excluded sites, write
\[
 C_J=c_n^{-1}(P_n)_{JJ}.
\]
This is positive definite for all sufficiently large \(n\), with its least eigenvalue bounded below uniformly over all these \(J\) by a positive constant depending on \(k_0,c\). More generally the same uniform lower bound holds for restrictions of \(P_n\) to all distinct index sets of size at most \(k_0\). Proof: otherwise take a sequence of such sets (fixed cardinality by subsequence), and partition the marked positions into groups with bounded circular distance; by a further subsequence every pairwise circular distance either stays bounded (and its signed offset is eventually constant under a choice of local lift) or diverges. Bounded distance is an equivalence relation by the triangle inequality. The finite matrices in (7) then converge into a block diagonal matrix, each block a finite restriction of (8) at distinct integer offsets. Such a block is strictly positive definite: its quadratic form is the integral of the squared modulus of a finite exponential polynomial on an interval of positive length \(c\), and a nonzero polynomial cannot vanish on the entire interval. A finite direct sum remains strictly positive definite, contradicting an eigenvalue tending to zero. This argument also applies to \(P_m\), with limit \(d\).

For the specified local sets \(J\), \(\operatorname{dist}_N(j,-k)\ge n^\tau\) for all pairs in \(J\) for large \(n\): all indices are farther than \(2n^\tau\) from the two exceptional positions, and their unwrapped diameter is \(o(n^\tau)\). Thus the pseudo-covariance matrix in (9) has norm \(O(k_0 n^{-\tau})\). Upon whitening with \(C_J^{-1/2}\), the complex covariance becomes \(I\) and the pseudo-covariance norm is \(O(n^{-\tau})\); the latter follows from the uniform lower eigenvalue bound just proved. In real coordinates the whitened covariance matrix is within \(O(n^{-\tau})\) in operator norm of \(I/2\). For clarity, if a complex vector \(W\) has covariance \(I\) and pseudo-covariance \(R\), then for any complex coefficient vector \(z\), the variance of \(\operatorname{Re}(z^*W)\) equals \((\|z\|^2+\operatorname{Re}(z^*R\overline z))/2\). This establishes the bound directly.

Consequently
\[
 Q_J=Z_J^* C_J^{-1}Z_J
          \ \preceq_{\rm st}\ \tfrac12(1+O(n^{-\tau}))\chi^2_{2|J|}.
 \tag{12}
\]
There are only \(O(N(4k_0 L+1)^{k_0})\) possible local sets as above. For every fixed \(\eta>0\), a union bound using (12) proves, with polynomially small failure probability, that simultaneously for all those sets
\[
 Q_J\le (1+\eta)\log n.
 \tag{13}
\]
Indeed the chi-square tail at this threshold is \(O((\log n)^{k_0-1}n^{-(1+\eta)/(1+O(n^{-\tau}))})\); all factor counts other than \(N\) are fixed powers of a logarithm. This argument does not condition on the random selection of the clusters. It bounds all deterministic candidate sets beforehand, eliminating selection bias.

For positive semidefinite matrices \(A,B\) of the same finite size define
\[
 \mathcal M(A,B)=\sup_{\|u\|,\|v\|\le1}
        \sum_j |(A^{1/2}u)_j|^2 |(B^{1/2}v)_j|^2 .
\]
This is continuous in \(A,B\) (finite norm, square-root continuity, compact unit balls). By (13), \(Z_J/\sqrt{\log n}=\sqrt{(1+\eta)/c_n}(P_n)_{JJ}^{1/2}u\) for some \(\|u\|\le1\). Writing the largest eigenvalue of the local positive block as the supremum of its quadratic form, or using \(\|D_J^{1/2}(P_m)_{JJ}D_J^{1/2}\|=\|(P_m)_{JJ}^{1/2}D_J(P_m)_{JJ}^{1/2}\|\), gives
\[
 \frac{\|D_J^{1/2}(P_m)_{JJ}D_J^{1/2}\|}{\log n}
 \le \frac{1+\eta}{c_n}\mathcal M((P_n)_{JJ},(P_m)_{JJ}).
 \tag{14}
\]

The deterministic local variational supremum converges in the needed upper sense:
\[
 \limsup_{n\to\infty}\ \max_{|J|\le k_0}
       \mathcal M((P_n)_{JJ},(P_m)_{JJ})\le \mathcal C(c,d),\quad
 \mathcal C(c,d)=\sup_{\|u\|_2,\|v\|_2\le1}
       \sum_{j\in\mathbb Z}|(P_c^\infty u)_j|^2 |(P_d^\infty v)_j|^2 .
 \tag{15}
\]
Use the same subsequence/block splitting argument as for the least eigenvalue. The finite blocks of both limiting matrices correspond to the same finite sets of integer offsets (because both kernels depend on the same distances), with \(P_c^\infty\) and \(P_d^\infty\) respectively; intergroup entries vanish. For one finite set \(S\), the image of the unit ball under \(R_S P_a^\infty:\ell^2\to\mathbb C^S\) equals the image of the finite unit ball under \(((P_a^\infty)_{SS})^{1/2}\), where \(R_S\) is coordinate restriction. This follows from the adjoint identity \(R_SP_a^\infty P_a^\infty R_S^*=(P_a^\infty)_{SS}\) and polar decomposition (or direct construction of the minimum-norm preimage). Thus each finite block's \(\mathcal M\) is at most \(\mathcal C(c,d)\). For a direct sum of blocks, a pair of unit vectors with squared component norms \(a_i,b_i\) produces total at most \(\mathcal C(c,d)\sum_i a_i b_i\le\mathcal C(c,d)\); the maximum is attained in, or approaches, the best individual block. By continuity the bound holds along every subsequence, yielding (15). This handles irregular cluster geometry, including components whose gaps diverge at different rates.

To identify the constant, Fourier-transform the projected sequences on the unit torus. Their transforms have respective supports \([0,c]\) and \([0,d]\), and the product of sequences corresponds to convolution of these transforms on the torus. Because \(c+d=1\), this agrees a.e. with convolution on the line after zero extension to the respective intervals, with no overlap under periodization except null endpoints. Plancherel therefore gives
\[
 \mathcal C(c,d)=c\, C(d/c)=c\,C(\alpha).
 \tag{16}
\]
Specifically, extend \(F,G\) supported in \([0,c],[0,d]\) to the line, set \(F(t)=c^{-1/2}g(t/c)\), \(G(t)=c^{-1/2}h(t/c)\); these preserve the unit \(L^2\) norms and \((F*G)(t)=(g*h)(t/c)\), so the squared norm scales by \(c\). All products are well-defined in \(L^2\) by Young, and on the sequence side a unit \(\ell^2\) sequence is bounded.

Combining the low-part truncation, block approximation, (14)–(16), for fixed \(\varepsilon,\eta>0\) the normalized largest eigenvalue is at most
\[
 \varepsilon+(1+\eta)C(\alpha)+o(1)
\]
outside polynomially small failure probability. Choose the two parameters sufficiently small for the desired \(\delta\), proving (10).

## 4. Lower bound via many nearly independent local profiles

We prove the other direction, again with polynomially small failure for each fixed error tolerance:
\[
 \Pr\left\{\frac{\lambda_{\max}(A_{m,n})}{\log n}<C(\alpha)-\delta\right\}
 \le K_\delta n^{-\kappa_\delta}.
 \tag{17}
\]
It suffices to consider \(0<\delta<C(\alpha)\). By (15)'s definition and monotone truncation of its nonnegative summands, choose a fixed finite set of distinct integer offsets \(S\) and unit vectors \(a,b\in\mathbb C^{S}\) (norm at most one suffices) such that, writing \(A=(P_c^\infty)_{SS},\ B=(P_d^\infty)_{SS}\),
\[
 u=A^{1/2}a,\quad v=B^{1/2}b,\qquad
 c^{-1}\sum_{j\in S}|u_j|^2|v_j|^2>C(\alpha)-\delta/4.
\]
The same restriction-of-projection unit-ball identity used in (15) justifies the finite vectors. Both \(A,B\) are positive definite.

Choose a small fixed \(\beta\in(0,1)\), and a complex target profile \(z_0=\sqrt{(1-\beta)/c}\,u\). Then \(z_0^*(c^{-1}A)^{-1}z_0\le1-\beta\). For a translate \(J=t+S\) with center \(t\) in a fixed macroscopic interval strictly between 0 and \(N/2\), the actual local covariance \(C_J\) converges to \(c^{-1}A\), uniformly in the centers by translation invariance, and the pseudo-covariance vanishes uniformly at rate \(O(1/n)\) by (9). Choose all centers in an interval such as \([N/8,N/4]\). In real coordinates the limit covariance is the one of a proper complex Gaussian vector with covariance \(c^{-1}A\), and has least eigenvalue bounded below by a positive constant.

A fixed sufficiently small open ball \(\mathcal B\subset\mathbb C^S\) about \(z_0\) has two properties for all sufficiently large \(n\):
(i) the real Gaussian density exponent at every point of \(\sqrt{\log n}\mathcal B\) is at most \((1-\beta/2)\log n\), after decreasing the radius if needed (the exponent is half the inverse real covariance quadratic form, converging to \(z^*(c^{-1}A)^{-1}z\) for the unscaled vector);
(ii) on the event \(Z_{t+S}/\sqrt{\log n}\in\mathcal B\), the normalized largest eigenvalue of the corresponding principal block exceeds \(C(\alpha)-\delta\). To verify (ii), first at its center and limiting \(P_m\) block \(B\), the eigenvalue is at least
\[
 \sup_{\|w\|\le1}\sum_{j\in S}|z_{0,j}|^2 |(B^{1/2}w)_j|^2
 \ge \frac{1-\beta}{c}\sum_{j\in S}|u_j|^2|v_j|^2.
\]
Take \(\beta\) small enough, use the strict margin from the finite vector choice, and apply continuity in \(z\) and \(B\), with \((P_m)_{JJ}\to B\). By (5) a principal block norm cannot exceed the full positive semidefinite matrix norm.

By (i), the profile event \(E_t=\{Z_{t+S}/\sqrt{\log n}\in\mathcal B\}\) has probability at least \(K^{-1} n^{-(1-\beta/2)}\), from the nondegenerate Gaussian density and the positive fixed ball volume times \((\log n)^{|S|}\). Constants are uniform over centers by the covariance bounds.

Now take centers separated by at least \(\lceil n^\xi\rceil\) for \(0<\xi<\beta/4\), and use all such centers on a regularly spaced grid in the above macroscopic interval. Their number is \(\Theta(n^{1-\xi})\). For distinct centers the total cross-block real covariance is \(O(n^{-\xi})\) by (9): differences have circular distance at least \(n^\xi-O_S(1)\) and the sums of the sites are away from 0 modulo \(N\) by a fixed positive fraction of \(N\). Each local covariance has its least real eigenvalue bounded below independently of \(n\). Thus the joint real Gaussian covariance differs from the block diagonal product covariance by operator norm \(O(n^{-\xi})\); its inverse and determinant ratio differ respectively by \(O(n^{-\xi})\) and \(1+O(n^{-\xi})\). In these fixed dimensions, on the product of the two scaled balls the squared Euclidean norm is \(O(\log n)\). The relative error of the joint density versus the product of the marginal densities is consequently \(1+O(n^{-\xi}\log n)\), uniformly in distinct centers and points in the balls, by the explicit normal density formula. Integrate to conclude
\[
 {\mathbb P}(E_t\cap E_s)
  =(1+O(n^{-\xi}\log n)){\mathbb P}(E_t){\mathbb P}(E_s)\quad(t\ne s).
\]
For \(Y=\sum_t1_{E_t}\), the mean is at least \(K^{-1}n^{\beta/2-\xi}\), tending to infinity. The variance bound
\[
 \frac{\operatorname{Var}Y}{({\mathbb E}Y)^2}
 \le ({\mathbb E}Y)^{-1}+O(n^{-\xi}\log n)
\]
is polynomially small. Chebyshev then guarantees at least one profile with polynomially small failure. This proves (17) without requiring exact independence of any overlapping Fourier samples or an independent-grid assumption. The same argument works with the centers restricted to any given nonempty fixed open frequency arc whose closure avoids \(0\) and \(\pi\): pick a closed subarc of length less than \(\pi/4\) inside one signed half of the circle, so sums of site indices stay away from zero modulo \(N\). For white noise this proves the stronger lower result on any such prescribed arc.

## 5. Almost sure convergence and all moments

From (10), (17), for every fixed positive tolerance the failure probability is bounded by a negative power of \(n\), for any deterministic aspect-ratio sequence. To pass from convergence on geometric grids to the full sequence, we use (6) and the following elementary fact about Gaussian signals.

If \(R_t\) is a real stationary mean-zero Gaussian process such that all its finite covariance matrices have norm at most \(\sigma^2\), then for the prefix of length \(r\),
\[
 \sup_{\theta\in[0,2\pi]}\left|\sum_{t=1}^rR_t e^{it\theta}\right|
     \le K\sigma\sqrt{r\log r}\quad\text{eventually a.s.}
 \tag{18}
\]
with an absolute constant \(K\). We also need a uniform version for white noise tail segments of lengths at most \(q-n\) starting at any fixed \(n<n'\le q\):
\[
 \max_{0\le r\le q-n}\ \sup_\theta
        \left|\sum_{t=n+1}^{n+r}X_t e^{i(t-n-1)\theta}\right|
       \le K \sqrt{(q-n)\log q}.
 \tag{19}
\]
The failure probability in (19) is \(O(q^{-2})\) for an absolute \(K\), simultaneously for the specified start and all lengths up to \(q-n\); if \(q=n\) the expression is zero.

For both statements, a polynomial of degree at most \(q\) on the circle has derivative bounded in sup norm by \(q\) times its sup norm (classical Bernstein inequality for trigonometric polynomials with frequencies in the interval \([0,q]\); alternatively the weaker order \(q^{3/2}\) by Cauchy–Schwarz and Parseval suffices). A deterministic equally spaced grid of \(O(q^2)\) points therefore controls the circle supremum within a factor two for all large \(q\). For the weaker elementary bound, \(\|\sum_{j=0}^{q} j a_j e^{ij\theta}\|_\infty\le q\sqrt{q+1}\|a\|_2\le q\sqrt{q+1}\|p\|_\infty\), so spacing \(q^{-2}\) suffices. At any fixed point, the real and imaginary coordinates of the indicated sum are Gaussian, each with variance at most \(\sigma^2 r\) in (18) or \(q-n\) in (19). Their squared modulus tail is at most \(4 e^{-u^2/(4 V)}\) for modulus threshold \(u\) and coordinate variance bound \(V\), by a union bound for exceeding \(u/\sqrt2\). Thus, with \(q=r\) in (18), a sufficiently large absolute constant \(K\) gives summable failure probabilities over \(r\). In (19) there are at most \(q\) lengths and \(O(q^2)\) grid points; the same argument with \(K\) larger gives \(O(q^{-2})\). Borel–Cantelli establishes (18) and allows (19) along any geometric grid. This proof also establishes uniform stochastic moment tail bounds for the supremum divided by \(\sigma\sqrt{r\log r}\).

For white noise let \(n_k=\lfloor(1+\rho)^k\rfloor\) for any fixed \(\rho>0\). All reference sequences with fixed positive limiting ratios converge on this grid almost surely by (10), (17) and Borel–Cantelli. For \(n_k\le n\le n_{k+1}\), equation (19) bounds the difference between the linear convolution operators of the prefix signals \(x^{(n)}\) and \(x^{(n_k)}\), with any input length, by \(K\sqrt{(n_{k+1}-n_k)\log n_{k+1}}\); this follows from the Fourier convolution norm bound by the supremum of the signal polynomial via Parseval, with zero-padding to the same output length where needed. The convolution operator norm is nondecreasing in the permitted input length, by padding input vectors with zeros.

Here is an explicit simultaneous sandwich. Fix rational \(\alpha>0\) and \(0<\rho<\alpha/2\) rational. For a sequence \(m_n/n\to\alpha\), eventually \((\alpha-\rho)n\le m_n\le(\alpha+\rho)n\). On each grid interval set \(p_k=\lfloor(\alpha-\rho)n_k\rfloor\) and \(q_k=\lceil(\alpha+\rho)n_{k+1}\rceil\), both positive eventually. The convolution operator norm at \((m_n,n)\), without the normalization in (6), lies between
\[
 \|T(x^{(n_k)},p_k)\|-K\sqrt{(n_{k+1}-n_k)\log n_{k+1}}
 \quad\text{and}\quad
 \|T(x^{(n_k)},q_k)\|+K\sqrt{(n_{k+1}-n_k)\log n_{k+1}} .
\]
The lower bound follows by testing only inputs of length \(p_k\); the upper follows from extending them to \(q_k\) and the triangle inequality. The two grid reference limits divided by \(\sqrt{n_k\log n_k}\) are \(\sqrt{C(\alpha-\rho)}\) and \(\sqrt{C((\alpha+\rho)(1+\rho))}\). This follows from (10), (17) applied to these deterministic lengths. The added-error normalized by \(\sqrt{n_k\log n_k}\) is \(O(\sqrt\rho)\) as \(k\to\infty\). The normalization \(\sqrt{n\log n}/\sqrt{n_k\log n_k}\) lies between one and \(\sqrt{1+\rho}+o(1)\). Taking \(\rho\downarrow0\) along a countable rational sequence, with the continuity proved for (1), establishes the limit \(\sqrt{C(\alpha)}\) for the convolution operator, hence (2) by (6). The event may be intersected over all rational \(\alpha,\rho\). For arbitrary real \(\alpha>0\), squeeze the input dimensions between \(\lfloor a n\rfloor\) and \(\lceil b n\rceil\) for rational \(a<\alpha<b\), then send \(a,b\to\alpha\). This proves the asserted common probability-one event for all aspect-ratio sequences, even if chosen pathwise.

For moments, (5) bounds the normalized eigenvalue by \((\sup_\theta|\sum_{t=1}^n X_t e^{it\theta}|)^2/(n\log n)\), independently of \(m\). The grid and Gaussian tail bound in (18) give an exponentially decaying upper tail in its level uniformly for all \(n\ge2\) at sufficiently high levels: a bound \(K n^2 \exp(-k u\log n)\) at level \(u\) is at most a constant times \(\exp(-k' u)\) there. Thus all powers are uniformly integrable. In conjunction with the almost sure result this yields each finite absolute error moment limit.

## 6. Gaussian filters and continuous spectra

We extend the proof to the full stated Gaussian class; the exact dependence on the maximum spectral density rather than its average is important.

First let \(X_t=\sum_{r=-R}^R a_r\epsilon_{t-r}\), where \(\epsilon_t\) are independent real standard normals, \(R\) finite, \(a_r\) real, and the nonzero transfer polynomial is \(H(\theta)=\sum_{r=-R}^R a_r e^{ir\theta}\). The sign convention in this expression agrees with the positive discrete Fourier transform; a unimodular common phase due to indexing has no effect. The spectral density is \(|H(\theta)|^2/(2\pi)\). For the sample Fourier polynomial,
\[
 \sum_{t=1}^n X_t e^{it\theta}
 =H(\theta)\sum_{t=1}^n\epsilon_t e^{it\theta}+\mathcal R_n(\theta).
 \tag{20}
\]
For fixed filter, the remainder consists only of a bounded number of innovation terms at the two boundaries, with fixed coefficients and unimodular phase factors. In particular \(\sup_\theta|\mathcal R_n(\theta)|=O(\sqrt{\log n})\) eventually a.s. by a Gaussian maximum union bound/Borel–Cantelli. More quantitatively for any fixed filter and any \(D_0>0\), it is bounded by a constant times \(\sqrt{\log n}\) with failure \(O(n^{-D_0})\). The white-noise sample modulus has maximum \(O(\sqrt{n\log n})\) with the same type of polynomial tail by the proof of (18). Thus after dividing by \(n\log n\), the squared diagonal Fourier multipliers for \(X\) and those for the ideal product \(H\) times the white-noise polynomial differ by \(o(1)\), uniformly over all frequencies, except with polynomially small failure probabilities. The same holds for normalized spectral norms of their compressions by the diagonal matrix norm bound in (5). This step does not require independence of the boundary innovations and the interior.

The upper limit for the ideal product follows since each multiplier is at most \(M_f=\max_\theta|H(\theta)|^2\) times its white-noise counterpart. For the lower limit restrict the profile centers in Section 4 to frequencies in any fixed closed subarc where \(|H(\theta)|^2>M_f-\zeta\), \(\zeta>0\). By continuity such an arc of positive length exists away from \(0,\pi\) even when all maximizers lie at those endpoints (and one signed half suffices). The proof of Section 4 on a prescribed arc applies. Every member of a fixed local offset set then has \(|H|^2\ge M_f-2\zeta\) for large \(n\), by uniform continuity or by choosing a shorter inner arc. For a local principal block with ideal diagonal \(D^H_J\ge (M_f-2\zeta)D_J\) entrywise, use the form \(B_J^{1/2} D^H_J B_J^{1/2}\) with \(B_J=(P_m)_{JJ}\) to conclude that its largest eigenvalue is at least \(M_f-2\zeta\) times that of the unweighted block. This establishes the lower bound with polynomially small failure after \(\zeta\) is fixed small, (17) is applied on the arc, and (20)'s error is absorbed. Hence (10), (17) hold for the filtered signal after including its \(M_f\) in the denominator. For the almost sure interpolation on the geometric grids, (19) still holds with the right side multiplied by a fixed bound for the filter's covariance norm square root, since each finite tail segment is Gaussian with covariance norm at most \(M_f\). The same proof handles all such segment lengths; no independence between grid blocks was used. The moment argument similarly applies by (18). This proves (2) for every fixed finite filter.

Finally let \(f\) be any continuous even nonnegative spectral density of a real stationary Gaussian process. Work first on a realization of the process constructed from iid real Gaussian innovations as follows. The real even continuous function \(H=\sqrt{2\pi f}\) has real symmetric square-summable Fourier coefficients \((a_r)_{r\in\mathbb Z}\). Then the two-sided Gaussian series \(X_t=\sum_{r\in\mathbb Z}a_r\epsilon_{t-r}\) converges in \(L^2\) and almost surely for each \(t\) (sum of squared coefficients finite; standard independent Gaussian series convergence), simultaneously for the countably many \(t\). Its covariance is the given Fourier series covariance by Plancherel; it has the prescribed stationary Gaussian law, determined by its mean and covariance. Thus any almost sure statement in sample paths transfers to every real Gaussian process with this spectral density.

Take a sequence of real even trigonometric polynomials \(H_j\) with uniform errors \(e_j=\|H-H_j\|_\infty\to0\), e.g. Fejér means of the continuous square root. Let \(X^{(j)}\) be the finite-filter process from the same innovations and transfer \(H_j\). The residual \(R^{(j)}=X-X^{(j)}\) is stationary Gaussian with covariance norm of every finite segment at most \(e_j^2\). Indeed its spectral multiplier is \(|H-H_j|^2\); the quadratic form of a segment is the integral of that multiplier times the squared finite coefficient polynomial with normalized circle measure, bounded by \(e_j^2\) times the squared coefficient norm by Parseval. No independence is assumed. Use (18) on each countable residual process, with absolute \(K\); on one common full-probability event, for every \(j\) and every input length \(m\), (6) and its triangle inequality yield
\[
 \limsup_{n\to\infty}
  \left|\sqrt{\frac{\lambda_{\max}(A_{m,n})}{\log n}}-
        \sqrt{\frac{\lambda_{\max}(A^{(j)}_{m,n})}{\log n}}\right|
   \le K e_j .
\]
In fact this bound is uniform in input length, since the residual convolution norm is bounded by its sample polynomial supremum. Intersect this event with the common full-probability events of all the finite-filter theorems, and let \(j\to\infty\) using \(\|H_j\|_\infty\to\|H\|_\infty=\sqrt{M_f}\). For all aspect sequences this gives (2) after squaring. For every deterministic sequence the \(L^q\) convergence follows from the same moment domination as in Section 5, now with Gaussian covariance norm bounded by \(M_f\) on every segment. No summability of the Fourier coefficients beyond square summability, no smoothness of \(f\), and no strictly positive lower bound on its density are required. The proof covers any real continuous spectral density, including zeros, with the normalization \(M_f>0\).

## 7. Literature scope and validation

The primary conjecture is in Xiao–Wu arXiv:1105.4563v2, published Ann. Statist. 40 (2012), DOI 10.1214/11-AOS967, §2 after (9). Their Eq. (3) uses a single trajectory, divisor \(n\), and the actual non-cyclic autocovariances. Their Theorem 2 establishes only logarithmic order with lower and upper constants under conditions met by independent Gaussian noise; after displaying (9) they explicitly conjecture the leading coefficient one. Their separate fluctuation conjecture after (10) is not resolved here. We use their assumed known mean-zero formulation. We do not assert the present exact result for arbitrary non-Gaussian innovations or singular/discontinuous spectra.

The broader theoretical prior is substantial. Arnab Sen and Bálint Virág, *The top eigenvalue of the random Toeplitz matrix and the sine kernel*, Ann. Probab. 41(6) (2013), 4050–4079, DOI 10.1214/13-AOP863, arXiv:1109.5494, developed the sparse-frequency-block method and the same sinc projection norm in an ensemble with independent diagonal coefficients. A. Onatski, *Precise asymptotics for the norm of large random rectangular Toeplitz matrices*, arXiv:2509.04349v1 (2025), Theorem 1, explicitly treats rectangular nonsymmetric Toeplitz matrices whose entire set of diagonal coefficients are real independent unit-variance entries, and its bilinear sine-kernel operator. These are essential adjacent precedents, not first findings of this note. A full convolution matrix from a length-\(n\) sample to length \(n+m-1\) has zeros on all diagonals outside the signal window; its Gram matrix is (3) of Xiao–Wu. The Fourier vector in (4) therefore has covariance \(c_n^{-1}P_n\), not independent entries. The whitening of local candidate clusters, matching covariance energy, and joint rare-profile second moment address this difference; the conjecture's white-noise square case and broader Gaussian continuity extension are the focus here. A separate Gumbel limit is not inferred from the leading result.

Direct WRS catalog screening at 12,447 works searched exact 1105.4563, sample autocovariance matrix largest eigenvalue, and Xiao Wu covariance matrix estimation stationary time series, all zero. The exact source ID also returned no internal GitHub code matches. Targeted conventional source searches located the credited ordinary/rectangular Toeplitz work and historical autocovariance order results, not the present zero-padded Gaussian theorem. The direct EvidencePress release catalog was additionally screened on 25 December 2026 for autocovariance, Xiao/Wu, sine-kernel and random Toeplitz titles and summaries, with no matching entry. Broader indexed searches do not conclusively exclude prior; direct Hexagon access was unavailable (HTTP 403) in the research browser. Priority remains provisional.

Two independent internal skeptical mathematical reviews of the exact 38,562-byte predecessor SHA-256 `e9e1cf8ab9190a0355d9f5ca85a46a492f920c0d91f34286df2c9ebfaba9b6b6` passed: Geometry review (12,583 bytes, `Xiao-Wu-Gaussian-Sample-Autocovariance-Sharp-Constant-Independent-Cold-Audit-Geometry-20261225.md`) and Taranenko review (9,684 bytes, `Xiao-Wu-2012-Sample-Autocovariance-Gaussian-Sine-Constant-Independent-Cold-Audit-20261225.md`). This revision changes review status, bibliographic metadata for Sen–Virág, and the priority-screening record only. All mathematical arguments and claims are unchanged. No Lean certification, external peer review, accepted erratum or established priority is claimed.

**End of manuscript.**