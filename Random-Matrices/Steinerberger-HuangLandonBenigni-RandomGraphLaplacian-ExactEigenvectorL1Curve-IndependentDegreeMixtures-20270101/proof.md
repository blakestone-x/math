# The exact eigenvector ℓ¹ curve of Erdős–Rényi Laplacians

## Abstract and historical question

Steinerberger's open-problem list (also MathOverflow 378785, December 2020), asks for the striking reproducible curve obtained by plotting the ℓ¹ norms of normalized Laplacian eigenvectors of dense Erdős–Rényi graphs against their spectral ranks. We derive a deterministic formula at every fixed bulk spectral quantile, including the full limiting distribution of finitely many degree-marked rescaled coordinates of a single bulk eigenvector and its empirical joint distribution. The formula is strictly increasing up to the middle rank and strictly decreasing thereafter, with zero endpoint limits. The theorem is unconditional, applies to every fixed edge probability \(0<p<1\), and also to probabilities \(p=p_n\) such that \(np(1-p)\ge n^\delta\) for some fixed \(\delta>0\). The proof uses the exact Gaussian Laplacian decomposition, local law and short-time comparison of Huang–Landon (2015), and Benigni's eigenvector moment theorem (2020), adding a projection-resolvent estimate and an OU comparison for eigenvector coordinates rather than just eigenvalues.

The result gives convergence in probability for every deterministic sequence of bulk ranks and a mean-square integrated curve over all ranks; it does not assert simultaneous maximum deviation over all ranks or a microscopic endpoint law.

## 1. Statement

Let \(G(n,p)\) be the simple undirected Erdős–Rényi graph, \(L=\operatorname{diag}(\deg)-A\) its combinatorial Laplacian with the positive sign convention, \(N=n-1\), and \(\mathbf e=n^{-1/2}\mathbf1\). We work on \(\mathbf e^\perp\), with eigenvectors \(u_k\) of Euclidean norm one indexed by increasing eigenvalue, \(1\le k\le N\). In case of multiplicity choose an orthonormal basis equivariantly in distribution (e.g. independent Haar basis in each eigenspace). This choice is immaterial at any fixed bulk rank with probability tending to one. For connected graphs these are the nonconstant eigenvectors of \(L\).

Let \(\mu=\mathcal N(0,1)\boxplus\mu_{\rm sc}\) with the variance-one semicircle \(\mu_{\rm sc}\). Its Stieltjes transform in the convention \((x-z)^{-1}\) satisfies
\[
 m(z)=\int_{\mathbb R}\frac{\phi(x)\,dx}{x-z-m(z)},\quad
 \phi(x)=(2\pi)^{-1/2}e^{-x^2/2}.
\tag{1}
\]
The boundary value \(m(E)=a(E)+ib(E)\) has \(b(E)>0\) for each real \(E\); its density \(b(E)/\pi\) is continuous, strictly positive, symmetric, and analytic. These classical facts, including the bounds on compact intervals, follow from [HL, §2.2 and Lemma 3.4]. For \(0<\alpha<1\) let \(E(\alpha)\) be the unique \(\mu\)-quantile.

**Theorem.** Suppose \(np_n(1-p_n)\ge n^\delta\) eventually for a fixed \(\delta>0\). For any deterministic \(k=k_n\) with \(k/N\to\alpha\in(0,1)\),
\[
 \frac{\|u_k\|_1}{\sqrt n}\ \xrightarrow{\mathbb P}\ 
 C(E(\alpha)),\qquad
 C(E)=\sqrt{\frac2\pi}\int_{\mathbb R}
 \frac{\phi(x)\,dx}{\sqrt{(x-E-a(E))^2+b(E)^2}}. \tag{2}
\]
In fact the finite joint law of the squared rescaled coordinates \(n|u_k(j)|^2\), for any fixed number of distinct vertices, converges to independent copies of
\[
 \frac{Z^2}{(X-E-a(E))^2+b(E)^2},\qquad X,Z\text{ independent standard real Gaussians}. \tag{3}
\]
More precisely, with \(d_j=(\deg(j)-Np)/\sqrt{Np(1-p)}\), the joint law of the pairs \((d_j,n|u_k(j)|^2)\) for finitely many distinct vertices converges to iid copies of the marked pair
\[
 \left(X,Z^2 V_E(X)\right),\qquad V_E(x)=\frac1{(x-E-a(E))^2+b(E)^2}. \tag{3a}
\]
The empirical probability measure \(n^{-1}\sum_j\delta_{(d_j,n|u_k(j)|^2)}\) therefore converges weakly in probability to this deterministic joint probability measure. In particular its conditional mean squared-coordinate weight at a degree mark \(x\) is \(V_E(x)\). The function \(C\) is even, strictly decreasing on \(E>0\), strictly positive at finite \(E\), and
\[
 C(E)\sim \sqrt{2/\pi}/|E|\quad (|E|\to\infty). \tag{4}
\]
Consequently the quantile curve has a unique maximum at \(\alpha=1/2\) and continuous extension zero at the two endpoints. Moreover, with the curve extended in that way,
\[
 \frac1N\sum_{k=1}^N
 \left(\frac{\|u_k\|_1}{\sqrt n}-C(E(k/(N+1)))\right)^2
 \ \xrightarrow{\mathbb P}\ 0. \tag{5}
\]
The dense assertion uses constant \(p\) and in particular the original example \(p=.4\); the stated growing sparse extension does not include bounded average degree. Equation (5) describes rank-averaged concentration, not uniform concentration in the maximum over all ranks.

## 2. Normalization and precise imported tools

Use the centered normalized Laplacian
\[
 H=\frac{L-np(I-\mathbf e\mathbf e^*)}{\sqrt{Np(1-p)}}.
\tag{6}
\]
It has the same ordered eigenvectors on \(\mathbf e^\perp\). Its off-diagonal entries \(h_{ij}=-(A_{ij}-p)/\sqrt{Np(1-p)}\) are independent up to symmetry, centered, of variance \(1/N\); its diagonal is the negative sum of the off-diagonal row. For every integer \(l\ge3\),
\[
 \mathbb E|h_{ij}|^l\le N^{-1}(Np(1-p))^{-(l-2)/2}.
\]
Thus Huang–Landon [HL, Definition 2.2] applies with \(q=\sqrt{Np(1-p)}\), \(N^\beta\le q\le\sqrt N\) for some fixed \(\beta>0\), both for fixed \(p\) and in the asserted polynomially sparse regime. The sign of the off-diagonal does not affect their hypotheses. Write \(d_j=H_{jj}\). For any fixed distinct indices \(j_1,\ldots,j_l\), the vector \((d_{j_1},\ldots,d_{j_l})\) tends to independent \(N(0,1)\) variables: delete the finitely many edges internal to these indices (their total contribution tends to zero in L²), leaving independent sums of \(N-O(1)\) centered independent terms, each bounded by \(1/q=o(1)\). The ordinary triangular-array Lindeberg theorem applies.

Here are the exact imported results we use. We denote the small parameter in [HL] by \(\xi=N^\nu\), with \(\nu>0\) arbitrarily small, and use fixed compact real-energy intervals, enlarged as needed.

* [HL, Theorem 2.5, Corollary 2.6] give the entrywise local law down to \(\eta\ge \xi^3/N\), error \(O(\xi(q^{-1}+(N\eta)^{-1/2}))\), with the diagonal approximation \(1/(H_{jj}-z-m(z))\) and off-diagonal approximation zero, and rigidity of each fixed bulk rank to its classical \(\mu\)-quantile within \(O(\xi^2/q)\). The actual sign of the diagonal here is fixed directly by Schur complementation. The centered matrix has norm at most \(\xi\) with overwhelming probability (their §3).
* The independent-entry OU flow on the off-diagonals preserves the Laplacian constraint, with law \(H_s=e^{-s/2}H+\sqrt{1-e^{-s}}W\), where \(W\) is an independent Gaussian Laplacian with off-diagonal variance \(1/N\) [HL, (4.1)–(4.2)]. The compressed resolvent is \(\widehat G(z,H_s)=R(R^*H_sR-z)^{-1}R^*\), with \(R\) a deterministic real orthonormal basis of \(\mathbf e^\perp\). For every fixed \(s\), Proposition 4.4 uniformly in all deformations that replace one off-diagonal \(h_{ab}(s)\) by \(\theta h_{ab}(s)\), \(0\le\theta\le1\), gives
\[
 \max_{ij}|\widehat G_{ij}(E+i\eta,\theta^{ab}H_s)|\le C
 \quad(|E|\le M,\ \xi^3/N\le\eta\le M) \tag{7}
\]
with overwhelming probability, uniformly in \(s\). Constants may depend on fixed \(M\).
* [HL, Proposition 4.8 proof and (4.58)] for \(s=0,t\), \(t=N^{-1+\varepsilon}\) with sufficiently small fixed \(\varepsilon>0\), and fixed sufficiently small \(\tau>0\), furnish
\[
 Q_k(H_s):=\frac1{N^2}\sum_{j\ne k}
     \frac1{(\lambda_j(H_s)-\lambda_k(H_s))^2},
 \qquad \Pr(Q_k(H_s)>N^{2\tau})=o(1). \tag{8}
\]
The source displays the stronger \(N^{-\tau/2}\) bound (4.58). At a repeated eigenvalue define \(Q_k=+\infty\). Their exact proof uses the short-time comparison for the truncated \(Q_k\). We will extend comparison to a different observable with our own derivative argument.
* [HL, Lemma 4.5] states that for a smooth function \(F\) on symmetric matrices, the short-time difference of expectations is bounded by
\[
 Ct\sup_{0\le s\le t,a<b}
 \mathbb E[(N^2|h_{ab}(s)|^3+N|h_{ab}(s)|)
       \sup_{\theta\in[0,1]}|\partial_{ab}^3 F(\theta^{ab}H_s)|], \tag{9}
\]
where the directional derivative changes exactly one edge, including its matching two diagonal entries. In particular the expectation of the prefactor is \(O(N/q)\) by the defining moments. Fixed higher moments also give polynomial upper bounds on any fixed moment of that prefactor, uniformly over the same parameters.
* [HL, Proposition 2.10, Lemma 4.2] give the exact equality in law as a matrix on \(\mathbf e^\perp\),
\[
 R^*H_tR\ \overset d=\ B_t+\sqrt{v}\,G,\quad
 v=1-e^{-t},\quad
 B_t=R^*(e^{-t/2}H+\sqrt v\,D)R+\sqrt v\,gI_N, \tag{10}
\]
where \(G\) is standard real GOE (off-diagonal variance \(1/N\), diagonal \(2/N\)), \(D\) is diagonal iid Gaussian of variance \(n/N\), and \(g\) is Gaussian variance \(1/N\), all independent and independent of \(H\). The statement is the full matrix law, not merely equality of eigenvalues: it follows directly from the Gaussian covariance calculation in their Proposition 2.10. For instance on \(\mathbf e^\perp\) the covariance of two quadratic forms of \(W\) equals \(N^{-1}(\|x\|^2\|y\|^2+2(x^*y)^2+n\sum_jx_j^2y_j^2)\), precisely the three independent terms of (10).
* [HL, Lemma 4.2 proof, specifically after (4.11) through (4.18)] gives the trace local law for \(B_t\). The proof states that Theorem 2.5 extends to the full matrix \(A_t=e^{-t/2}H+\sqrt v D\), with the same proof, the only additional scalar errors \(O(t+\xi\sqrt{t/N})\), and Gaussian reference variance \(1+v/N\). Its entrywise conclusion is consequently
\[
 (A_t-z)^{-1}_{ij}=\frac{\delta_{ij}}{(A_t)_{ii}-z-m(z)}+o(1)
 \tag{11}
\]
uniformly on each compact real-energy interval for \(\operatorname{Im} z\ge c\,N^{-1+\varepsilon}\), up to a fixed upper imaginary bound, in probability. To make clear why the full-entry statement follows from their proof rather than the trace display alone: in the Schur-complement step the row-excluded Laplacian minor has the independent added diagonal \(D\) with the same deleted row index, so it is still independent of the incident edge weights. The expansion \(H^{(i)}=\widetilde H^{(i)}-\operatorname{diag}h_{ji}\) holds with those edge entries scaled by \(e^{-t/2}\); precisely the one quadratic-row estimate changes by the variance factor \(e^{-t}\), bounded in their (4.14). Their diagonal approximation in Theorem 2.5 and off-diagonal estimates therefore apply as stated in the text introducing (4.14). The variance-adjusted reference transform tends uniformly to \(m\) on compact bulk energies by the same stability argument as (4.17). The other errors \(\xi(q^{-1}+(N\eta)^{-1/2})+\xi\sqrt{t/N}+t\) vanish by taking \(\nu<\varepsilon/12,\beta/4\). This choice also places every \(\eta\ge N^{-1+\varepsilon/3}\) above the local-law lower cutoff \(\xi^3/N\). This uses exactly their extension of the local-law proof, not a claim that the trace estimate alone implies (11).
* [B, Theorem 1.3, formula (1.3)] for a deterministic diagonal deformation with \((\eta_*,r)\)-regular empirical Stieltjes transform (imaginary part bounded above and below on a window of radius \(r\) for \(\eta_*\le\eta\le10\)), and a mesoscopic independent Gaussian Wigner perturbation of variance \(v\), gives asymptotically Gaussian projections of the \(k\)-th normalized eigenvector, up to a uniform random sign, onto every deterministic unit vector. The projection multiplied by \(\sqrt N\) has variance
\[
 \sigma^2(q_0,k)=
 \frac{\operatorname{Im}\langle q_0,(B-\gamma_{k,v}-v m_v(\gamma_{k,v}))^{-1}q_0\rangle}
      {\operatorname{Im}m_v(\gamma_{k,v})},\tag{12}
\]
after conjugation into the eigenbasis of \(B\). Here \(m_v\) is the empirical law of \(B\) free-convolved with the variance-\(v\) semicircle, and \(\gamma_{k,v}\) its \(k/N\)-quantile. Formula (12) is their normalized formula (1.3) at zero imaginary regularization. We use their GOE Gaussian specialization, for which orthogonal invariance permits arbitrary deterministic real symmetric \(B\): diagonalize \(B\) before the independent GOE is sampled. Their Theorem 1.3 for one vector, with a uniform independent sign, implies one-dimensional centered Gaussian convergence for the signed projection; all finite joint signed projections then follow by the Cramér–Wold criterion from variance polarization. Regularity constants are uniform in this application, as are the parameters in their theorem. Equivalently, convergence holds along every deterministic sequence satisfying the same regularity hypotheses, which implies uniformity on this set by a subsequence contradiction. The displayed Definition 1.1 permits the required mesoscopic parameter choices; no macroscopic-time GOE theorem is assumed. The norm scope is also explicit in the sources used by [B]: Landon–Yau [LY, Definition 2.1, Eq. (2.5)] allows polynomially growing diagonal entries, and Bourgade–Huang–Yau [BHY, Assumption 1.3] permits a polynomially growing initial matrix norm. The actual [B, Theorem 1.3] assumes its stated local regularity, not a uniform constant bound on the deformation. We note a typographical inconsistency in the upper denominator bound displayed in [B, Lemma 2.1], inherited from [LY, Lemma 7.2, Eq. (7.8)]: a constant upper bound for every individual denominator is incompatible with the explicitly permitted polynomial-size entries. The lower denominator bound and the uniform bounds on the imaginary part are the relevant estimates, and are the bounds invoked in [B] at (3.30) and (3.39)–(3.40). The underlying local and anisotropic laws [LY, Theorem 3.3; BHY, Theorem 2.1] allow the polynomial norm hypothesis. In our application the norm is subpolynomial with high probability, and the particular projection variances have a positive finite limiting law. We do not invoke the spurious upper denominator bound.

The use of both [HL] and [B] is essential: Gaussianity of coordinates for the ordinary adjacency Wigner matrix alone does not apply to its correlated Laplacian.

## 3. Conditional Gaussian coordinate variances after short-time flow

Fix \(k/N\to\alpha\), write \(E=E(\alpha)\), and fix sufficiently small \(\varepsilon>0\), \(t=N^{-1+\varepsilon}\). Set \(v=1-e^{-t}\sim t\). By (10) condition on \(B_t\). Its empirical Stieltjes transform \(m_B\) is close to \(m\) on compact real-energy intervals down to imaginary parts \(\ge N^{-1+\varepsilon/3}\) by [HL, Lemma 4.2]. In particular it is regular in Benigni's sense with \(\eta_*=N^{-1+\varepsilon/3}\). Choose \(\varepsilon'\) positive smaller than \(\varepsilon/12,\beta/4,1/12\), \(r=N^{-\varepsilon'}\), \(\omega<\varepsilon'/10\); then
\(\eta_*\ge N^{-1}\), \(\eta_*\le N^{-\varepsilon'}\), \(N^{\varepsilon'}\eta_*\le r\), and \(N^\omega\eta_*\le v\le N^{-\omega}r\) eventually. Fixed compact bulk intervals have all the required regularity constants including for the upper imaginary bound 10. The matrix norm is at most \(N^{\nu}+o(N^{2\nu})\) with overwhelming probability by the norm bound for \(H\) and the independent Gaussian maximum.

For completeness let \(E_N\) denote the deterministic \(k/N\)-quantile of \(\mu\), not necessarily at a fixed distance \(o(r)\) from \(E\). The source regularity hypotheses hold about this deterministic energy, uniformly in its compact neighborhood. To use literally a fixed energy center as in [B, Definition 1.1], subtract the deterministic scalar \(E_N I\) from \(B_t\) before invoking the theorem and use center zero; the eigenvectors and all variance expressions after translating the spectral arguments are unchanged. The \(k\)-th eigenvalue of \(B_t\) is within \(O(\xi^2/q+\sqrt t\,\xi)\) of \(E_N\), by rigidity and the operator norm difference in (10), allowing the \(O(1/N)\) change from midpoint quantile to \(k/N\). Free convolution by the variance-\(v\) semicircle moves each quantile of any empirical measure by at most \(2\sqrt v\), in the sense that its \(k/N\)-quantile is between the corresponding empirical left quantile minus \(2\sqrt v\) and plus \(2\sqrt v\), allowing either adjacent empirical endpoint at an atom. This follows from operator order in the free sum by the semicircle operator bound \(-2\sqrt v I\le S\le2\sqrt v I\), or by applying the ordinary eigenvalue Weyl bound to repeated copies of the finite diagonal matrix plus an increasing-size GOE and taking their limiting empirical distribution. Both adjacent quantiles satisfy the same rigidity estimate. Consequently \(\gamma_{k,v}=E_N+o(r)\) on the regular event, as required by [B]. In particular \(\gamma_{k,v}\to E\) in probability.

Write \(m_v=m_B\boxplus\mu_{{\rm sc},v}\) for the Stieltjes transform of the free-convolved law. At the real point \(\gamma=\gamma_{k,v}\), we have, with high probability,
\[
 w=\gamma+v m_v(\gamma),\quad
 c v\le \operatorname{Im}w\le C v,\qquad
 m_v(\gamma)=m_B(w)\to m(E). \tag{13}
\]
Here are details including the boundary value. For \(u\) in a fixed compact interval surrounding \(E\), regularity and the local law give \(c_0\le\Im m_B(u+iy)\le C_0\) and \(|m_B(u+iy)|\le C_0'\) uniformly for \(y\in[c v,C v]\), with any fixed positive \(c,C\). The real function \(y\mapsto\int((x-u)^2+y^2)^{-1}d\mu_B(x)\) is strictly decreasing for \(y>0\). At \(y=c v\) with \(c<c_0\) it exceeds \(1/v\); at \(y=C v\) with \(C>C_0\) it is below \(1/v\). Thus it has a unique continuous solution \(y(u)\) in these bounds. The function \(u-v\Re m_B(u+iy(u))\) differs uniformly from \(u\) by \(O(v)\). By the intermediate value theorem it takes the value \(\gamma\) for some \(u=\gamma+O(v)\). The resulting \(u+iy(u)\) satisfies the real boundary subordination equation \(w=\gamma+v m_B(w)\), with positive imaginary part. It is the actual solution: \(w-vm_B(w)\) has nonzero complex derivative there because \(|v m_B'(w)|<v\int|x-w|^{-2}d\mu_B(x)=1\) unless the denominators squared have identical arguments, impossible for a measure with two distinct support points. The implicit function theorem therefore continues this solution locally to upper-half-plane energies, with positive imaginary \(m_B(w)\). Uniqueness of the upper-half-plane Stieltjes solution of free convolution identifies its boundary value. The strict inequality applies to \(B_t\), whose regular empirical spectrum is not a singleton. Finally the uniform trace local law at \(\Im w\asymp v\) and continuity of \(m\) yield (13).

To identify (12), lift the compressed resolvent of \(B_t\) back to the vertex space. Put \(A_t'=A_t+\sqrt v\,gI_n\), with \(A_t\) as in (11). Define
\[
 K(w)=R(B_t-w)^{-1}R^*,\qquad G'(w)=(A_t'-wI_n)^{-1}.
\]
Their difference has rank at most two and operator norm at most \(2/\Im w\). In fact the difference is rank one: block inversion in the basis \([R,\mathbf e]\) subtracts the resolvent of the missing scalar block and its cross terms; the difference has the outer-product factorization from the scalar Schur complement. The weaker rank-two bound suffices. Therefore
\[
 \sum_j |(K-G')_{jj}|\le\|K-G'\|_{\rm tr}\le4/\Im w,\qquad
 \sum_{i,j}|(K-G')_{ij}|^2\le8/(\Im w)^2. \tag{14}
\]
Here the trace-norm diagonal inequality follows by duality with unit-modulus diagonal matrices.

The argument \(w\) in (13) is random but permutation invariant: \(\gamma,m_v\) depend only on the compressed spectrum. The entire model and the event of the bounds in (13) are invariant under permutations of vertices; the embedded \(K\) does not depend on which basis \(R\) is used. Apply (14) on that event. For a fixed vertex, exchangeability yields expectation of the diagonal absolute error restricted to the event at most \(4/(c n v)=o(1)\). For any two distinct vertices exchangeability gives a restricted second moment at most \(8/(c^2 n(n-1)v^2)=o(1)\). Since the event has probability tending to one, every fixed matrix entry of \(K-G'\) tends to zero in probability. This controls the actual projection without an unjustified anisotropic law for a rank-one compressed deformation.

By (11), uniformly for our argument \(w-\sqrt v\,g\) (which has unchanged imaginary part and real part \(E+o_{\mathbb P}(1)\)),
\[
 K_{jj}(w)-\frac1{d_j-E-m(E)}\xrightarrow{\mathbb P}0,\qquad
 K_{ij}(w)\xrightarrow{\mathbb P}0\quad(i\ne j). \tag{15}
\]
Indeed \((A_t)_{jj}=e^{-t/2}d_j+\sqrt v D_{jj}=d_j+o_{\mathbb P}(1)\) for fixed \(j\). The reference denominator has imaginary part bounded away from zero near \(E\), so substitution is continuous. The uniform law permits the random argument without conditioning on \(B_t\) in that law.

Take any fixed real combination \(q_0=R^*(\sum_{j=1}^l a_j \mathbf e_j)\) of selected vertex coordinate vectors. Its norm tends to \((\sum a_j^2)^{1/2}\). Apply (12) to its normalized version, then multiply back by the norm. Equations (13)–(15) identify its conditional variance, up to \(o_{\mathbb P}(1)\), as
\[
 \sum_{j=1}^l a_j^2 V_E(d_j),\qquad
 V_E(x)=\frac1{(x-E-a(E))^2+b(E)^2}. \tag{16}
\]
All terms are bounded above by \(b(E)^{-2}\); the limit is nonzero for any nonzero combination. The theorem [B] gives convergence of the signed standardized projection to a standard real Gaussian; conditioning on \(B_t\), its variance is (12). Conditional approximation may also condition on all variables determining \(B_t\), since the GOE is independent of them. By bounded test functions, the high-probability regular event and tightness of (16) allow integration of the conditional convergence: on any range of conditional variances bounded away from zero and infinity, use uniform approximation of the characteristic function by a finite mesh of scalar arguments; variance ranges outside such a compact interval have arbitrarily small probability by (16). Thus the unconditional characteristic function for the combination of rescaled signed coordinates converges to the expectation of \(\exp(-\frac12\sum a_j^2 V_E(X_j))\), where the \(X_j\) are iid standard real Gaussians by the degree CLT. This is the characteristic function of independent normal scale mixtures \(Z_j\sqrt{V_E(X_j)}\). Cramér–Wold yields the full fixed-coordinate joint convergence modulo the common eigenvector sign. Taking coordinate squares gives (3) for \(H_t\). For clarity the same conditional characteristic-function argument preserves the degree marks: multiply each conditional expectation by any bounded continuous function of the finitely many original degrees \(d_j\). They are measurable in the conditioning independent of the additive GOE. Equations (15)–(16) and the joint degree CLT give precisely the mixed law (3a), jointly for those original degree marks and the new eigenvector coordinates. Under the realization (10), the actual new vertex-space Laplacian is \(e^{-t/2}H+\sqrt v\,W\), with the independent Gaussian Laplacian \(W\) reconstructed from the independent terms of (10). Its diagonal differs from \(d_j\) by \((e^{-t/2}-1)d_j+\sqrt v W_{jj}=o_{\mathbb P}(1)\) at every fixed index, since both variables have bounded second moments. Thus actual new degrees can replace the original degrees without changing the joint limit. The difference between \(\sqrt N\) and \(\sqrt n\) tends to one and is immaterial. Only the square conclusion will be transferred.

## 4. Removal of the Gaussian component: exact smooth-observable comparison

We now prove that the preceding finite-coordinate law holds for the original Bernoulli Laplacian, not just the Gaussian perturbation. This is the principal additional step beyond the imported local eigenvalue statistics.

Fix \(l\) and a bounded smooth function \(f:\mathbb R^l\to\mathbb R\) with bounded derivatives through order three, e.g. \(C_c^\infty\). We allow the test function to depend additionally on the finitely many diagonal entries \(J_{jj}\) (the standardized degree marks), using \(f:\mathbb R^{2l}\to\mathbb R\) with the same boundedness and smoothness. To simplify notation below we suppress these extra arguments until the derivative estimate. Let \(\Pi_k=u_ku_k^*\) be the rank-one spectral projector of the restricted \(N\)-dimensional matrix, embedded into the vertex space. Where the \(k\)-th eigenvalue is simple put
\[
 F(H)=f(n(\Pi_k)_{11},\dots,n(\Pi_k)_{ll})\,
 \psi(Q_k/N^{2\tau}), \tag{17}
\]
where \(\psi\) is a fixed smooth function equal to 1 on \([0,1]\), zero on \([2,\infty)\), and valued in \([0,1]\). Define \(F=0\) at multiplicities. This is a globally smooth function on the real symmetric Laplacian subspace: near a collision of the \(k\)-th eigenvalue its cutoff vanishes in an open neighborhood. Other eigenvalue collisions do not affect the analytic simple eigenprojection or the reduced-resolvent trace defining \(Q_k\). It extends smoothly to all real symmetric matrices by first applying the linear map \(H\mapsto R^*HR\). We estimate its derivatives along edge directions \(X_{ab}=-(\mathbf e_a-\mathbf e_b)(\mathbf e_a-\mathbf e_b)^*\), with either sign equivalent.

Take a fixed real matrix \(J=\theta^{ab}H_s\) on the event (7), and assume \(Q_k(J)\le2N^{2\tau}\); outside the support of the cutoff all relevant real derivatives vanish. The \(k\)-th eigenvalue \(\lambda\) is simple, all other nontrivial eigenvalues have distance at least \((\sqrt2 N^{1+\tau})^{-1}\). Moreover \(\lambda\) remains in a fixed compact interval with overwhelming probability, uniformly in \(s,\theta\): rigidity holds for \(H_s\) since it is itself in the same Laplacian-type class, and the change of a single edge has operator norm \(O(|h_{ab}(s)|)=o(1)\) with overwhelming probability, by high moments and \(q\ge N^\beta\). Enlarge the interval in (7) to contain this bulk interval plus two units. Work on the subspace \(\mathbf e^\perp\) throughout.

Put \(r_0=N^{-1-2\tau}\). For sufficiently large \(N\) the circles \(|z-\lambda|=r_0\) and \(r_0/2\) enclose just \(\lambda\). For the embedded resolvent \(G_J(z)\) on either circle we claim
\[
 \max_{a,b}|(G_J(z))_{ab}|\le N^{C(\tau+\nu)},\quad
 \|G_J(z)\|_{\rm HS}\le N^{1+C\tau},\quad
 \|G_J(z)d\|^2+\|G_J(z)^*d\|^2\le N^{1+C(\tau+\nu)}
 \tag{18}
\]
for \(d=\mathbf e_a-\mathbf e_b\), with an absolute \(C\) (enlarged finitely if needed). These bounds do not need individual far-edge eigenvector delocalization. To prove them, use (7) at \(\lambda+i u\), \(\eta_0=\xi^3/N\le u\le1\). The spectral mass at a vertex \(a\) of the interval \(|\lambda_j-\lambda|\le u\) is at most \(2u\Im(G_J(\lambda+i u))_{aa}\le Cu\). For \(u<\eta_0\) the same mass is at most \(C\eta_0\). For the first bound sum \(|u_j(a)u_j(b)|/|\lambda_j-z|\) by dyadic shells: on \(|\lambda_j-\lambda|\le\eta_0\) the denominator is at least \(r_0/2\) (the central eigenvalue has distance \(r_0/2\) or \(r_0\); all others at least \(r_0\)), so Cauchy–Schwarz bounds this contribution by \(C\eta_0/r_0\). On each shell with radii \(u,2u\), \(\eta_0\le u\le1\), the mass bound and denominator \(\ge u/2\) give \(O(1)\). Farther eigenvalues contribute at most a constant by orthonormality. This proves the first estimate, absorbing \(\log N\). The same dyadic argument with squared denominators and the spectral mass for \(d\) (bounded by twice the sum for its two vertices) gives \(O(\eta_0/r_0^2+\eta_0^{-1}+1)\), proving the last bound. Finally the Hilbert–Schmidt norm squared is the sum of inverse squared distances, bounded by \(4r_0^{-2}+4N^2 Q_k(J)\), proving the middle bound.

For complex edge perturbation \(J+h X_{ab}\) with \(|h|\le N^{-C_1(\tau+\nu)}\), choose \(C_1\) large. On both circles the Sherman–Morrison denominator \(1\pm h d^*G_J(z)d\) stays in modulus at least \(1/2\), by (18). The perturbed resolvent is \(G_J(z)\) plus or minus a rank-one term \(h G_J(z)d d^*G_J(z)/(1\pm h d^*G_J(z)d)\). Its individual entries remain bounded by \(N^{C_2(\tau+\nu)}\); more sharply the rank-one correction has Hilbert–Schmidt norm bounded by \(2|h|\|G_J(z)d\|\|G_J(z)^*d\|\), so the entire resolvent has HS norm at most \(N^{1+C_2(\tau+\nu)}\). By homotopy on both circles the isolated spectral projection retains rank one and its analytic eigenvalue \(\lambda(h)\) stays inside the inner circle. The projection on the outer circle, with the appropriate minus sign in our resolvent convention, has entries bounded by its length times the maximum resolvent entries. Thus
\[
 \sup_{|h|\le N^{-C_1(\tau+\nu)}} n|\Pi_k(J+hX_{ab})_{ij}|
       \le N^{C_3(\tau+\nu)}. \tag{19}
\]

We similarly control the analytic continuation of \(Q_k\) without differentiating individual far eigenvectors. The reduced resolvent \(T(h)\) at \(\lambda(h)\) is the regular part of the resolvent there, given by
\[
 T(h)=\frac{1}{2\pi i}\oint_{|z-\lambda|=r_0}
                   \frac{G_{J+hX_{ab}}(z)}{z-\lambda(h)}\,dz .
\]
The double pole from the rank-one projection has zero residue, leaving precisely the regular part on the complementary invariant space. Since \(\lambda(h)\) lies in the inner circle the denominator has modulus at least \(r_0/2\). Its HS norm is bounded by \(N^{1+C_2(\tau+\nu)}\) from (18) and the same perturbed bound. Therefore the analytic scalar \(N^{-2}\operatorname{Tr}(T(h)^2)\) is bounded by \(N^{C_4(\tau+\nu)}\), by the HS inequality, and equals \(Q_k(J+hX_{ab})\) along the real perturbation in a neighborhood of zero. The trace of the square of the regular part sums inverse squared gaps for real \(h\), independent of any repeated eigenvalues other than \(k\). Cauchy's derivative estimate on the complex parameter disk now gives, for each \(j=1,2,3\),
\[
 |\partial_{ab}^j(n\Pi_k(J)_{ii})|+|\partial_{ab}^j Q_k(J)|
                 \le N^{C_5(\tau+\nu)}. \tag{20}
\]
The absolute exponent constant is independent of sufficiently small \(\tau,\nu>0\). The extra diagonal arguments in the degree-marked case are affine in each edge parameter, with derivative at most one in absolute value and all higher derivatives zero. Thus (20) and the same chain rule suffice for them. By the real chain and product rules and the bounded derivatives of \(f,\psi\), we obtain
\[
 \sup_{\theta\in[0,1]}
    |\partial_{ab}^3 F(\theta^{ab}H_s)|\le C_f N^{C_6(\tau+\nu)}
\tag{21}
\]
on the overwhelming-probability event, with \(C_6\) independent of \(\tau,\nu\). Points with cutoff zero pose no issue: all derivatives vanish off its support, and its boundary is smooth with zero derivatives.

A crude global polynomial upper bound on these derivatives holds even on the exceptional event. On the active support \(Q_k\le2N^{2\tau}\) the same two contours exist. The real base resolvent operator norm is bounded by \(2/r_0\); choose now a complex parameter disk of radius \(c r_0\) and use the Neumann series to bound the entire perturbed resolvent operator norm by \(4/r_0\). Rank-one stability on both circles holds. Contour formulas and \(\|G\|_{\rm HS}\le\sqrt N\|G\|\), followed by Cauchy's parameter estimate, give fixed polynomial powers of \(N\) for (20) and hence (21) on every matrix; the exact exponents need not be small. The bound also covers edges at repeated eigenvalue because the cutoff is identically zero near such points. This justifies using overwhelming-probability estimates inside the expectation of (9), by Cauchy–Schwarz and the uniform finite moments of its weight.

Choose \(\tau,\nu>0\) so small that \(C_6(\tau+\nu)<\beta/4\), and choose \(\varepsilon>0\) sufficiently small for the source (8) and \(\varepsilon<\beta/4\). Also choose \(\nu<\varepsilon/12\), as required for the preceding local laws; shrinking \(\nu\) preserves the comparison bounds. Equation (9) now bounds the difference of expectations of (17) at \(H_0,H_t\) by
\[
 C_f t\,(N/q)N^{C_6(\tau+\nu)}+o(1)=o(1).
\]
The estimates are uniform for \(s\in[0,t]\) as required by (9). By (8) removing the cutoff incurs \(o(1)\) at the two endpoints, for bounded \(f\). Therefore the expectations of every such smooth test of the squared rescaled coordinates at \(H_0\) and at \(H_t\) differ by \(o(1)\). Tightness at \(H_0\) follows from vertex exchangeability and \(\sum_j n|u_k(j)|^2=n\) (the prescribed equivariant law at multiplicity suffices); at \(H_t\) it follows from Section 3. Smooth bounded tests consequently determine the joint weak limit, proving both (3) and (3a) for \(H_0\). Tightness of its degree marks follows also from their variance one, and at \(H_t\) from the same variance or Section 3. For every bounded continuous test of a single marked pair, the empirical average converges in L² to its deterministic mean by exchangeability and joint convergence of two distinct marked pairs. This yields weak convergence in probability of the empirical measure against all bounded continuous tests (equivalently along a countable convergence-determining collection with tightness from the degree second moments and the exact sum of squared-coordinate weights). This is the asserted degree-marked empirical profile. This is a comparison of genuine Bernoulli Laplacians; no entrywise independent model for the correlated diagonal is substituted.

## 5. The deterministic ℓ¹ curve and its shape

For one eigenvector put \(Y_j=\sqrt n\,|u_k(j)|\). The vector is exchangeable, and \(n^{-1}\sum_jY_j^2=1\). By (3), any fixed pair of distinct \(Y_j\) converges jointly to iid copies of \(|Z|\sqrt{V_E(X)}\). For every fixed \(K>0\), the empirical average of the bounded continuous truncation \(Y_j\wedge K\) converges in L² to its limiting expectation: expand its first and second moments and use exchangeability and the independent pair limit. The deterministic truncation error satisfies
\[
 0\le n^{-1}\sum_j[Y_j-(Y_j\wedge K)]
 \le n^{-1}\sum_jY_j^2/K=1/K.
\]
In the limit \(\mathbb E V_E(X)=1\), by taking imaginary parts in (1) at real E and dividing by \(b(E)>0\). Thus the limiting random variable also has second moment 1 and the same expectation truncation bound. Let \(K\to\infty\). This proves convergence in probability (2) and indeed in L², since \(\|u_k\|_1/\sqrt n\le1\). No uniform integrability of higher moments on rare events is required.

Here is an exact analytic description of the shape. Write \(u=E+a(E)\), \(v=b(E)>0\), and define \(I_s(u,v)=\int \phi(x)((x-u)^2+v^2)^{-s}dx\). By (1),
\[
 I_1(u,v)=1,\quad E=u-\int \frac{x-u}{(x-u)^2+v^2}\phi(x)dx. \tag{22}
\]
For every \(u\in\mathbb R\), \(I_1(u,v)\) is continuous and strictly decreasing from infinity to zero as \(v\) goes from zero to infinity, because \(\phi\) is positive, so this equation defines a unique \(v(u)>0\), smooth by the implicit function theorem. The map from \(u\) to \(E\) in (22) is strictly increasing. For a direct proof put \(y=x-u, R_0=y^2+v^2\), \(J=\int y R_0^{-2}\phi(x)dx\), \(K=\int R_0^{-2}\phi(x)dx\). Differentiating \(I_1=1\) gives \(v v'=J/K\). Differentiating the real integral in (22), using \(I_1=1\), yields
\[
 E'(u)=2v^2K+2J^2/K>0. \tag{23}
\]
Indeed the derivative of \(y/R_0\) along \(v(u)\) is \(-R_0^{-1}+2y^2R_0^{-2}-2yvv'R_0^{-2}\), whose integral equals \(1-2v^2K-2J^2/K\). Also \(|u-E|\le1\) by Cauchy–Schwarz and \(I_1=1\), hence the increasing map has range all \(\mathbb R\). The positive-imaginary solution of (22) is the boundary value in (1), by the same uniqueness/implicit-function argument as in (13). Gaussian symmetry makes \(v\) even and \(E(u)\) odd.

The curve divided by \(\sqrt{2/\pi}\) is \(I_{1/2}(u,v(u))\). Differentiation gives
\[
 \frac{d}{du}I_{1/2}(u,v(u))
 = I_{3/2}(u,v)
       \left( \mathbb E_{3/2}y-\mathbb E_2 y\right), \tag{24}
\]
where \(\mathbb E_s\) is expectation under probability density proportional to \(\phi(y+u)(y^2+v^2)^{-s}\). For \(u>0\), condition on \(z=|y|>0\): the conditional mean of \(y\) equals \(-z\tanh(uz)\), strictly decreasing in \(z\). Moving from \(s=3/2\) to \(s=2\) reweights the law of \(z\) by the strictly decreasing factor \((z^2+v^2)^{-1/2}\); hence it strictly increases the expectation of the strictly decreasing conditional mean. The strict covariance inequality follows by integrating \((f(z)-f(z'))(g(z)-g(z'))/2>0\) for independent continuous copies. Thus the right side of (24) is strictly negative for \(u>0\). By (23) and symmetry, \(C(E)\) is even, strictly decreasing in \(E>0\), and positive. At infinity \(v\le1\) because \(I_1=1\); on \(|x|\le|u|/2\), \(|u|/\sqrt{(x-u)^2+v^2}\le2\) and tends to one for each fixed \(x\). The remaining integral times \(|u|\) is at most \(|u|\sqrt{\Pr(|X|>|u|/2)}\) by \(I_1=1\) and Cauchy–Schwarz, tending to zero. Dominated convergence and \(|u-E|\le1\) prove (4).

Finally fix \(\kappa>0\). Pointwise convergence along every deterministic sequence of ranks in \([\kappa N,(1-\kappa)N]\) implies that the supremum over such ranks of the expected squared deviation from the deterministic value at their rank tends to zero: otherwise select a deterministic maximizing subsequence, extract a limiting quantile in the compact interval, and use (2), continuity and bounded convergence. Here using \(k/(N+1)\) instead of \(k/N\) changes no limit. The remaining at most \(2\kappa N+O(1)\) ranks have bounded squared deviation (both quantities in \([0,1]\), by \(I_1=1\) and Cauchy–Schwarz). Average expectations, then let \(\kappa\downarrow0\); Markov proves (5). This completes all claimed assertions.

## References and exact scope

[S] S. Steinerberger, *Some open problems*, updated March 31, 2026, printed p. 13, heading “A Curve through the ℓ¹-norm of eigenvectors of Erdős–Rényi graphs,” actual author PDF https://faculty.washington.edu/steinerb/openproblems.pdf#page=13 ; and exact MathOverflow question 378785 https://mathoverflow.net/questions/378785/ell1-norm-of-eigenvectors-of-erd%C5%91s-renyi-graphs . The source concerns graph Laplacians \(D-A\), not ordinary adjacency, with normalized eigenvectors and a reproducible peaked curve. Its earlier observation was in work on the dual geometry of Laplacian eigenfunctions (2018).

[HL] J. Huang and B. Landon, *Spectral statistics of sparse Erdős–Rényi graph Laplacians*, arXiv:1510.06390v1, actual full source https://arxiv.org/html/1510.06390 . Definition 2.2, Theorem 2.5, Corollaries 2.6–2.7, Proposition 2.10, Lemma 4.2 (including its explicit local-law proof extension (4.11)–(4.18)), Proposition 4.4, Lemma 4.5, Proposition 4.8 and (4.58). The exact decomposition, delocalization, free-convolution law, and eigenvalue universality are all theirs; our new transfer concerns eigenvector coordinate observables.

[B] L. Benigni, *Eigenvectors distribution and quantum unique ergodicity for deformed Wigner matrices*, Ann. Inst. H. Poincaré Probab. Statist. (2020), DOI 10.1214/20-AIHP1060, actual full arXiv:1711.07103v3 https://arxiv.org/html/1711.07103 . Definition 1.1, Theorem 1.3 and Corollary 1.4, variance formula (1.3), especially the real Gaussian perturbation specialization. We invoke the mesoscopic theorem after conditioning on the regular diagonalized deformation, not an unsupported universality assertion for the correlated graph entries.

[LY] B. Landon and H.-T. Yau, *Convergence of local statistics of Dyson Brownian motion*, Commun. Math. Phys. 355 (2017), 949–1000, actual full https://arxiv.org/html/1504.03605 . Definition 2.1, especially the polynomial norm condition (2.5), Theorem 3.3 and Lemma 7.2. The source does not require a constant norm bound.

[BHY] P. Bourgade, J. Huang and H.-T. Yau, *Eigenvector statistics of sparse random matrices*, Electron. J. Probab. 22 (2017), paper 64, actual full https://arxiv.org/html/1609.09022 . Assumption 1.3 explicitly permits polynomial norm, Theorem 2.1 gives the anisotropic local law used by [B]. Their adjacency eigenvector universality theorem uses an additional isotropic assumption and is not invoked for Laplacians.

Current exact searches found these sources and adjacency-eigenvector antecedents but no exact graph-Laplacian eigenvector ℓ¹ formula. Independent prior worker checked the actual HL (4.58) and Benigni Theorem 1.3 (1.3)-(1.4), including polynomial-norm regularity in the cited local-law sources, and independently reconstructed the full 39,604-byte marked theorem. Independent comb worker reconstructed the 34,704-byte base and 39,604-byte marked extension; root independently reconstructed the 36,948-byte source-refined core. Live prior search of 14,045 WRS and 5,289 AIRR entries returned zero exact bulk-Laplacian ℓ¹-profile/localization matches. Own tree 000dfd51 broad Steinerberger/Laplacian/eigenvector aliases zero per root. All scope checks are as of January 1, 2027; no claim of exhaustive priority or formal verification.

