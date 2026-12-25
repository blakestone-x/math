# Same-matrix Gaussian limits, rational resonances, moving-point crossovers and several mesoscopic arcs for modified Ewens permutation matrices

Blake Stone — independent mathematical research with substantial AI assistance, December 25, 2026.

## Source problem and result

Dang and Zeindler, *The characteristic polynomial of a random permutation matrix at different points*, SPA 124 (2014), 411–439, DOI 10.1016/j.spa.2013.08.003, arXiv:1110.4514v2, p. 4, following Proposition 1.2, leave open the joint limit at several circle points of the logarithm of the characteristic polynomial of a **single** uniformly modified matrix. Their Proposition 1.2 uses different independent families of modifications, albeit the same underlying permutation. Definition 1.1 fixes the logarithm as the sum over cycles of the principal logarithm of the cycle factors. We use precisely that branch, not the principal logarithm of the total determinant.

Fix \(\theta>0\). Let \(\sigma\) have Ewens distribution on \(S_n\), and \(U_1,\ldots,U_n\) be iid uniform on the unit circle independent of \(\sigma\). Put \(M_{ij}=U_i\,1_{\{i=\sigma(j)\}}\). Write \(L_n(\phi)\) for the branch-specified logarithm from Definition 1.1 of \(\det(I-e^{-2\pi i\phi}M)\). Put
\[
a_n=\sqrt{\frac{\pi^2}{12}\theta\log n},\qquad \phi\in\mathbb R/\mathbb Z.
\]
All conclusions are for a finite fixed number \(d\) of observation points.

**Theorem 1 (Fixed points).** For arbitrary fixed \(\phi_1,\ldots,\phi_d\), the vector \(a_n^{-1}(L_n(\phi_j))_{j=1}^d\) converges in law to \(X+iY\), where \(X,Y\) are independent centered real Gaussian vectors of identical covariance matrix
\[
 K_{ij}=
 \begin{cases}
 q^{-2},&\phi_i-\phi_j\equiv p/q\pmod1,\ \gcd(p,q)=1,\ q\ge1,\\
 0,&\phi_i-\phi_j\notin\mathbb Q/\mathbb Z .
 \end{cases} \tag{1}
\]
Moreover all joint polynomial moments converge. Thus the expected CLT holds in full generality. Distinct points have independent limits exactly when all pairwise angular differences are irrational. Rational differences instead produce explicit nontrivial correlation. For pairwise distinct points the covariance matrix is positive definite; coincident points simply repeat the same variable.

**Theorem 2 (Arbitrary moving points).** Let \(\phi_{i,n}\) be arbitrary deterministic triangular-array angles and \(\delta_{ij,n}=\phi_{j,n}-\phi_{i,n}\pmod1\). For \(t\in\mathbb R/\mathbb Z\), define
\[
 h_n(t)=\min\left\{1,\frac{\log(1/\|t\|)}{\log n}\right\},\qquad h_n(0)=1,
\]
where \(\|t\|\) is circle distance to zero and \(n\ge2\). Put
\[
 K_{ij,n}=\frac{1}{\zeta(2)}\sum_{\ell=1}^{\infty}\ell^{-2}h_n(\ell\delta_{ij,n}).
 \tag{2}
\]
Every subsequence on which \(K_n\) converges entrywise to \(K\) has vector limit \(X+iY\) with independent centered Gaussian \(X,Y\), each of covariance \(K\). Conversely, convergence in distribution of the vector implies entrywise convergence of \(K_n\). Every limit matrix is positive semidefinite. Along each convergent subsequence all joint polynomial moments also converge. Formula (2) therefore completely characterizes convergence and all subsequential limiting distributions without any Diophantine assumptions.

In particular, suppose \(\delta_{ij,n}\to\delta\) in the circle.
- If \(\delta\) is irrational, the limiting entry is zero.
- If \(\delta=p/q\) is rational, and
\[
 \beta=\lim_{n\to\infty}\min\{1,\log(1/\|\delta_{ij,n}-p/q\|)/\log n\}
\]
exists (with exact equality giving the value one), the entry tends to \(\beta/q^2\).

Thus correlation near the rational resonance \(p/q\) develops according to the logarithmic separation scale: differences at distance \(n^{-\gamma+o(1)}\) for \(\gamma>0\) have limiting correlation \(q^{-2}\min(\gamma,1)\). The formula covers same-point merging, separated rational resonances and irrational differences. Mere convergence to a rational difference, at subpolynomial speed, need not create any limiting correlation.

**Theorem 3 (Several mesoscopic arcs).** A second source question arises in Bahier, arXiv:1611.06699, Section 4, p. 24 Remark following the proof of the mesoscopic CLT (equation (27)). Write \(I_{k,n}=(e^{2\pi i \alpha_{k,n}},e^{2\pi i\beta_{k,n}}]\) for a directed arc of length \(\Delta_{k,n}=\beta_{k,n}-\alpha_{k,n}\in(0,1]\), with arbitrary deterministic endpoints. Suppose for each of finitely many \(k\) that \(\Delta_{k,n}\to0\) and \(n\Delta_{k,n}\to\infty\). Let \(N_{k,n}\) count the eigenvalues of the single modified matrix in this arc, and put
\[
 b_{k,n}=\sqrt{\frac{\theta}{6}\log(n\Delta_{k,n})},
 \qquad S_n(t)=\log n\,\frac1{\zeta(2)}\sum_{\ell\ge1}\ell^{-2}h_n(\ell t).
\]
Define the explicit symmetric matrix
\[
 R_{kl,n}=\frac{
 S_n(\alpha_{k,n}-\alpha_{l,n})+S_n(\beta_{k,n}-\beta_{l,n})
 -S_n(\alpha_{k,n}-\beta_{l,n})-S_n(\beta_{k,n}-\alpha_{l,n})
 }{2\sqrt{\log(n\Delta_{k,n})\log(n\Delta_{l,n})}}. \tag{11}
\]
Then the centered, standardized count vector \(((N_{k,n}-n\Delta_{k,n})/b_{k,n})_k\) converges in distribution **if and only if** every entry of \(R_n\) converges. Whenever it does, its limit is a centered Gaussian with covariance the corresponding limit of \(R_n\). The same characterization applies along every subsequence, and every joint polynomial moment converges along convergent subsequences. This gives an explicit necessary and sufficient criterion at the individual mesoscopic scales, even when those scales are much smaller than \(\sqrt{\log n}\). In particular universal convergence in the source remark is false, even with distinct fixed initial endpoints, as the example below shows.

Bahier's Theorem 3 proves the one-arc variance and CLT used below. Theorem 2 (and Wieand for parameter one) proves the joint limit for fixed-arc count fluctuations, equivalently fixed-point imaginary-log *differences*. That part is prior. The new scope here is the full same-matrix complex log-polynomial vector, its arbitrary moving angles, and the exact criterion for several shrinking arcs with distinct fluctuation scales, not the previously known fixed-arc imaginary differences.

The results concern the logarithm branch specified by the problem and the uniformly modified matrix, not an unmodified permutation matrix or a general nonuniform phase law.

## 1. Marked independent cycles

Condition on the permutation. For each cycle of length \(m\), the determinant factor is \(1-e^{-2\pi i m\phi}T\), where \(T\) is the product of the modifications along the cycle. These products are iid Haar uniform on the circle, because cycles have disjoint vertex sets. Their conditional distribution does not depend on the permutation. Hence the entire vector of logarithms has the same distribution as
\[
 \sum_{m=1}^{n}\sum_{k=1}^{C_m}
 \big(F(e^{-2\pi i m\phi_{j,n}} T_{m,k})\big)_{j=1}^d,
 \qquad F(z)=\log(1-z),
 \tag{3}
\]
where \(C_m\) counts \(m\)-cycles, all \(T_{m,k}\) are iid Haar uniform independent of the counts, and \(F\) is the principal logarithm. For each finite list of points the argument 1 occurs with probability zero, including at rational angles.

We use the standard Feller coupling recalled in Dang–Zeindler Section 2.1, Theorem 2.2 and Lemmas 2.3–2.4. There are independent Poisson \(P_m\) of mean \(\theta/m\) coupled to \((C_m)_{m\le n}\) with
\[
 \sum_{m\le n}\mathbb E|C_m-P_m|\le C_\theta.
 \tag{4}
\]
For clarity (4) follows directly from their explicit estimate \(K_\theta/n+(\theta/n)\Psi_n(m)\), where for \(m<n\), \(\Psi_n(m)\le K_\theta'(1-m/n)^{\theta-1}\), and for \(m=n\), \(\Psi_n(n)\le K_\theta''n^{1-\theta}\). The normalized sum of these bounds is uniformly finite: \(n^{-\theta}\sum_{j=1}^{n-1}j^{\theta-1}=O_\theta(1)\), because \(\theta>0\). Take an independent array of the same marks \(T_{m,k}\) for both count sequences. With \(C_m\) replaced by \(P_m\), the resulting vector \(B_n\) is an independent compound-Poisson sum over lengths.

The Haar moments \(\int |F(z)|^r\,dz\) are finite for every fixed \(r>0\), since near \(z=1\) the real part has a logarithmic singularity and the imaginary part is bounded. Here and below integration means normalized Haar measure. The expected Euclidean norm of each vector mark is uniformly bounded, independently of \(m,n\) and all observation angles, by summing the \(d\) identical marginal expectations. Using the shared marks in (3), condition on both counts and sum over unmatched marks. By (4),
\[
 \mathbb E\left\| (L_n(\phi_{j,n}))_{j=1}^d-B_n\right\|_2\le C_{\theta,d}.
 \tag{5}
\]
The underlying coupling produces a version of the original vector with precisely its law. Thus the normalized error tends to zero in \(L^1\), and it suffices to prove the limit for \(B_n/a_n\).

## 2. Exact mark covariances

The radial Taylor expansion and Parseval give the boundary Fourier series
\[
 F(U)=-\sum_{\ell\ge1}\frac{U^\ell}{\ell}\quad\text{in }L^2,\qquad
 \mathbb E F(U)=0.
\]
Indeed the series converges in \(L^2\) by square summability, the radial analytic logarithms converge to the same \(L^2\) limit by their coefficients, and converge pointwise to the stated branch except at 1. For Haar \(T\) and any unit \(u,v\), orthogonality therefore gives
\[
 \mathbb E[F(uT)F(vT)]=0,\qquad
 \mathbb E[F(uT)\overline{F(vT)}]
 =\sum_{\ell\ge1}\frac{(u\bar v)^\ell}{\ell^2}.
 \tag{6}
\]
Both products converge in mean when approximating the factors in \(L^2\), justifying the identities for boundary values. In particular the real and imaginary parts of a single mark have respective variances \(\zeta(2)/2=\pi^2/12\), and zero covariance.

The normalized Gaussian covariance of \(B_n\) can now be calculated in the complex notation:
\[
 \frac{\mathbb E (B_n)_i\overline{(B_n)_j}}{2a_n^2}
 =\frac{1}{\zeta(2)\log n}
   \sum_{\ell\ge1}\frac{1}{\ell^2}
   \sum_{m\le n}\frac{e^{2\pi i m\ell\delta_{ij,n}}}{m}.
 \tag{7}
\]
All nonconjugate covariances vanish exactly. Absolute convergence permits the two sums to be interchanged. No covariance from shared cycle counts remains, because conditional mark means vanish.

## 3. A uniform logarithmic harmonic kernel

For \(n\ge2\) and any \(t\) in the circle,
\[
 \sum_{m=1}^n\frac{e^{2\pi i mt}}m
 =\log n\,h_n(t)+O(1), \tag{8}
\]
where the absolute complex error is bounded by one constant independent of both \(t,n\). Here is an elementary proof. At \(t=0\) this is the harmonic number estimate. Otherwise put \(u=\|t\|\in(0,1/2]\) and \(M=\min(n,\lfloor1/u\rfloor)\ge2\). For \(m\le M\), comparing \(e^{2\pi i mt}\) to 1 gives total error bounded by \(\sum_{m\le M}2\pi u\le2\pi\). The harmonic sum to \(M\) is \(\log M+O(1)\). If \(M<n\), finite partial sums of the exponential terms have modulus at most \(2/|1-e^{2\pi it}|\le C/u\), by the geometric series and \(\sin(\pi u)\ge2u\). Summation by parts with the decreasing weights \(1/m\) then bounds the entire remaining sum in modulus by \(C/(uM)=O(1)\). Finally \(\log M=\log(\min(n,1/u))+O(1)\), giving (8). In particular the imaginary part of the harmonic kernel is uniformly bounded.

Inserting (8) into (7) and using \(\sum\ell^{-2}<\infty\), uniformly for all triangular arrays,
\[
 \frac{\mathbb E (B_n)_i\overline{(B_n)_j}}{2a_n^2}
 =K_{ij,n}+O((\log n)^{-1}),
 \qquad
 \mathbb E(B_n)_i(B_n)_j=0 . \tag{9}
\]
The same estimate holds for the original logarithm vector in place of \(B_n\): the mean is exactly zero, its corresponding conjugate covariances replace the rates \(\theta/m\) in (7) by \(\mathbb EC_m\), and the absolute sum of the differences in these rates is bounded by (4). The individual mark covariances have modulus at most \(\zeta(2)\), while nonconjugate covariances are still exactly zero. This proves the uniform covariance asymptotic for the original vector as well. The first error in (9) is a complex error. Consequently the real covariance of \((\operatorname{Re}B_n,\operatorname{Im}B_n)/a_n\) is the block diagonal matrix \(\operatorname{diag}(K_n,K_n)\) up to entrywise \(O((\log n)^{-1})\). To check this explicitly, writing \(Z_i=X_i+iY_i\), the relation \(\mathbb E Z_iZ_j=0\) implies \(\mathbb EX_iX_j=\mathbb EY_iY_j\) and \(\mathbb EX_iY_j=-\mathbb EY_iX_j\). These quantities are recovered from one half of the real and negative imaginary parts, respectively, of \(\mathbb E Z_i\bar Z_j\). The imaginary term in (9) tends to zero.

## 4. Gaussian limit without convergence-rate assumptions

For any real linear functional \(v\) of a complex \(d\)-vector, write \(W_{m,n}\) for its value on one mark in (3). Then \(\mathbb EW_{m,n}=0\) and \(\sup_{m,n}\mathbb E|W_{m,n}|^3<\infty\), by the finite Haar moments and fixed \(d,v\). The compound-Poisson characteristic function has logarithm of its explicit exponential representation
\[
 \sum_{m\le n}\frac{\theta}{m}
 \left(\mathbb E e^{i W_{m,n}/a_n}-1\right)
 =-\frac{1}{2a_n^2}\sum_{m\le n}\frac{\theta}{m}\mathbb E W_{m,n}^2
 +O\left(\frac{\log n}{a_n^3}\right).
 \tag{10}
\]
The Taylor remainder is bounded by \(|W|^3/(6a_n^3)\) pointwise. The error tends to zero for every fixed \(\theta>0\). The quadratic term is minus one half the variance of the linear functional of \(B_n/a_n\), and by (9) this approaches the corresponding Gaussian exponent whenever \(K_n\to K\).

Every such limiting covariance is positive semidefinite, being the limit of actual covariance matrices by (9). The characteristic-function convergence proves the joint centered Gaussian limit, with independent real and imaginary Gaussian vectors because their cross covariances vanish. The error estimate (5) transfers the limit to the original same-matrix vector. Conversely, all entries of \(K_n\) belong to \([0,1]\) by (2), so any two subsequences have further convergent covariance subsequences. If the normalized vectors converge in law, all these subsequences must have the same Gaussian law, and the covariance matrices of those Gaussian laws are unique (including degenerate Gaussians). It follows that \(K_n\) converges entrywise.

We record joint moment convergence as well. For any fixed real linear functional of the logarithm vector, the mark \(W\) has a uniformly bounded exponential moment \(\mathbb E e^{c|W|}\) for a sufficiently small \(c>0\), independent of all phases and lengths. This follows by bounding \(|W|\) by a fixed multiple of the sum of the \(d\) absolute logarithms and applying Hölder's inequality; Haar logarithmic singularities have an integrable exponential of sufficiently small positive order. Since the mark has zero mean, Taylor's formula then gives \(\mathbb E e^{tW}\le e^{Ct^2}\) for all sufficiently small real \(t\), uniformly. Conditional on the original cycle counts, for any fixed \(u\) and all sufficiently large \(n\) the moment generating function of the normalized linear functional is therefore bounded by \(\exp(Cu^2 K^{\rm cyc}_n/a_n^2)\), where \(K^{\rm cyc}_n=\sum_m C_m\) is the total cycle count. The elementary Ewens generating function
\[
 \mathbb E y^{K^{\rm cyc}_n}=\prod_{j=0}^{n-1}\left(1+\frac{\theta(y-1)}{\theta+j}\right)
\]
bounds its expectation uniformly when \(y=\exp(Cu^2/a_n^2)=1+O(1/\log n)\). The identity follows either from the Ewens normalizing product with parameter \(\theta y\) or the cycle-count probability generating function. Applying the bound to each coordinate and both signs and then Hölder's inequality gives a uniformly bounded exponential moment of a fixed positive multiple of the normalized vector's norm (for all sufficiently large n). This implies uniform integrability of every polynomial in its coordinates. Convergence in law along any convergent subsequence consequently implies convergence of every joint polynomial moment, completing Theorem 2.

## 5. Explicit resonances and positive definiteness

Fix \(i,j\) and suppose \(\delta_{ij,n}\to \delta\) in the circle. If \(\delta\) is irrational, for each fixed \(\ell\ge1\) we have \(\|\ell\delta_{ij,n}\|\to \|\ell\delta\|>0\), hence \(h_n(\ell\delta_{ij,n})\to0\). Dominated convergence in (2) proves zero correlation.

Otherwise \(\delta=p/q\), and for each fixed \(\ell\) not divisible by \(q\), the same argument applies. If \(q\mid\ell\), then for all large \(n\),
\(\|\ell\delta_{ij,n}\|=\ell\|\delta_{ij,n}-p/q\|\), because the latter distance tends to zero. This also includes the zero case. The corresponding \(h_n\) differs from \(h_n(\delta_{ij,n}-p/q)\) by at most \((\log\ell)/\log n\) since clipping is 1-Lipschitz (and both terms equal one at zero). Thus
\[
K_{ij,n}\to\frac{\beta}{\zeta(2)}\sum_{q\mid\ell}\ell^{-2}=\frac{\beta}{q^2}.
\]
For fixed angles the rational case has \(\beta=1\), which proves (1).

For pairwise distinct fixed angles the matrix in (1) is positive definite. Indeed for each \(\ell\ge1\), the matrix \(Q^{(\ell)}\) with entries \(1_{\{\ell(\phi_i-\phi_j)\equiv0\}}\) is positive semidefinite: it is a block of ones on each equivalence class under equality of \(\ell\phi_i\) modulo 1, zero between classes. Then \(K=\zeta(2)^{-1}\sum_{\ell\ge1}\ell^{-2}Q^{(\ell)}\). The term \(\ell=1\) is the identity for distinct angles. Hence \(K\succeq I/\zeta(2)\). Gaussian independence is exactly equivalent to zero cross covariances, yielding the stated criterion. In particular a fixed rational pair separated by \(1/2\) has limiting correlation \(1/4\), even for irrational individual angles that cannot satisfy linear independence together.

## 6. Several shrinking spectral arcs

We prove Theorem 3, taking care not to transfer only the coarse \(\sqrt{\log n}\) normalization to a finer mesoscopic scale.

For a cycle of length \(m\), its eigenvalues form an equally spaced rotated set of \(m\) points on the circle. Their count in an arc of length \(\Delta\) differs from \(m\Delta\) by a centered random variable of modulus at most one, under the independent uniform cycle rotation. Its variance is \(\{m\Delta\}(1-\{m\Delta\})\), since the count is either \(\lfloor m\Delta\rfloor\) or \(\lceil m\Delta\rceil\) and its expectation is \(m\Delta\). Taking all cycles proves \(\mathbb EN_{k,n}=n\Delta_{k,n}\).

There is also the exact identity, with the branch convention of the paper,
\[
 N_{k,n}-n\Delta_{k,n}
 =\pi^{-1}\big(\operatorname{Im}L_n(\beta_{k,n})-\operatorname{Im}L_n(\alpha_{k,n})\big). \tag{12}
\]
To justify it, first note that the sum of individual eigenvalue logarithms coincides with the cycle-factor branch. For a radial factor \(\rho<1\), the sum of analytic logarithms \(\log(1-\rho e^{-2\pi i\phi}\lambda_j)\) equals the analytic logarithm of the cycle factor \(1-\rho^m e^{-2\pi i m\phi}T\), by the product identity and their common value zero at \(\rho=0\); equivalently this follows from the convergent Taylor series. Let \(\rho\uparrow1\). For finitely many deterministic endpoints, no eigenvalue equals an endpoint with probability one, so the boundary branches coincide. For one eigenvalue \(e^{2\pi i u}\) the imaginary part of the logarithm at \(\phi\) is \(\pi(\{u-\phi\}-1/2)\), away from equality. Its difference between \(\beta\) and \(\alpha\) is \(-\pi(\beta-\alpha)\) plus \(\pi\) exactly when that eigenvalue lies in the directed arc. Summing gives (12).

By (7)–(9), not just their limiting versions, the covariance of imaginary log-polynomials at any endpoints is \(\theta\zeta(2)S_n(t)/2+O_\theta(1)\). Since \(\zeta(2)=\pi^2/6\), (12) yields uniformly
\[
 \operatorname{Cov}(N_{k,n},N_{l,n})
 =\frac{\theta}{12}\big[S_n(\alpha_{k,n}-\alpha_{l,n})
 +S_n(\beta_{k,n}-\beta_{l,n})
 -S_n(\alpha_{k,n}-\beta_{l,n})
 -S_n(\beta_{k,n}-\alpha_{l,n})\big]+O_\theta(1).
 \tag{13}
\]
After division by the \(b_{k,n}b_{l,n}\) this is \(R_{kl,n}+o(1)\), because each fluctuation scale tends to infinity. Theorem 3 of Bahier states precisely that \(\operatorname{Var}(N_{k,n})\sim b_{k,n}^2\) under our two assumptions on each arc width; no additional assumption on its initial endpoint is required for the modified model. Hence \(R_{kk,n}\to1\), and by Cauchy–Schwarz the entries of \(R_n\) are bounded, with every subsequential limiting matrix positive semidefinite.

For completeness we verify the Gaussian conclusion at these individual scales. Using the marks given by the bounded centered cycle counts \(D_{m,k,n}\), replace all actual cycle counts with the coupled independent Poisson counts as in (4). The expected sum of absolute unmatched centered count marks for each arc is \(O_\theta(1)\), so their normalized errors vanish in \(L^1\). Each Poisson surrogate marginal variance differs from the original variance by \(O_\theta(1)\), using (4), bounded marks, and conditional mark means zero. For any fixed real coefficients \(v_k\), the normalized scalar mark
\[
 W_{m,n}=\sum_k v_kD_{m,k,n}/b_{k,n}
\]
has mean zero and is uniformly bounded in absolute value by \(\eta_n=\sum_k |v_k|/b_{k,n}\to0\). Its sum-of-Poisson-rates weighted second moment is bounded uniformly, by the marginal variance asymptotics and Cauchy–Schwarz. Thus the sum-of-rates third absolute moment is at most \(\eta_n\) times this bound, and tends to zero. The independent compound-Poisson characteristic-function expansion in (10), here already applied to normalized marks, proves convergence to the Gaussian with the limiting standardized covariance (13). The coupling transfers the joint distribution. Compactness of the covariance matrices, uniqueness of deterministic Gaussian laws, and the subsequence argument of Theorem 2 give the claimed necessary and sufficient condition.

Joint moments converge too. We provide a direct argument, rather than assuming the \(L^1\) coupling controls higher moments at these scales. For one arc \(k\), write \(v_m=\mathbb E D_{m,k,n}^2\le1\), \(b=b_{k,n}\). For any fixed real \(u\) and sufficiently large \(n\), conditional on counts,
\[
 \mathbb E\left[\exp\!\left(\frac{u(N_{k,n}-n\Delta_{k,n})}{b}\right)\middle|(C_m)_{m\le n}\right]\le \exp\!\left(\frac{C_u}{b^2}\sum_{m\le n}v_m C_m\right).
 \tag{14}
\]
This is the elementary mgf bound for a centered variable of modulus at most one, using the variance in its Taylor remainder, followed by independence given counts.

We show uniformly bounded expectation of the right side of (14), using the exact Ewens count generating function and a simple split. Put \(J=\lfloor n/2\rfloor\). For \(m>J\) there is at most one actual cycle, so its contribution to \(\sum v_m C_m\) is at most one. For \(m\le J\), set \(z_m=e^{C_uv_m/b^2}-1\le C'_u v_m/b^2\), and \(z_m=0\) for larger \(m\). The factorial cycle count formula is
\[
 \mathbb E\prod_m\binom{C_m}{r_m}
 = \Psi_n(K)\prod_m\frac{(\theta/m)^{r_m}}{r_m!},
 \qquad K=\sum_m m r_m\le n,
 \tag{15}
\]
with zero for \(K>n\) and \(\Psi_n(K)\) as in the Feller formula. This follows by counting ordered disjoint marked cycles under Ewens and summing over the remaining permutation.
Expand \(\mathbb E\prod_m(1+z_m)^{C_m}\) using (15). If \(\theta\ge1\), \(\Psi_n(K)\) is bounded uniformly, so the expansion is directly bounded by \(C_\theta\exp(\sum_m\theta z_m/m)\). For \(0<\theta<1\) a direct bound on \(\Psi_n(K)\) near \(K=n\) is not uniform. Instead use the following generating-function argument, valid for all \(\theta>0\). Put \(g_j=[t^j]\exp(\sum_{m\le J}\theta z_m t^m/m)\), all \(g_j\ge0\). Then \(\sum_{j\ge0}g_j=\exp(\sum_{m\le J}\theta z_m/m)\). Differentiating the generating function gives
\[
 j g_j=\sum_{m\le\min(j,J)}\theta z_m g_{j-m}
 \le\frac{C_{\theta,u}}{b^2}\sum_{r\ge0}g_r .
\]
Consequently, for \(j>n/2\), \(g_j\le C_{\theta,u}(\sum_rg_r)/(n b^2)\). The sum \(\sum_{j=0}^n \Psi_n(j)g_j\) equals the factorial expansion just considered. For \(j\le n/2\) its terms are bounded by \(C_\theta g_j\), while for larger \(j\) the tail bound on \(g_j\) and \(\sum_{j\le n}\Psi_n(j)=O_\theta(n)\), already verified after (4), show that the tail contributes at most \(C_{\theta,u}(\sum_rg_r)/b^2\).

Finally, \(\sum_m\theta v_m/m\) is the variance of the Poisson surrogate, which is \(\sim b^2\) as shown above, so \(\sum_m\theta z_m/m=O_u(1)\). Thus (14) has bounded expectation for both signs of \(u\). For finitely many arcs, Hölder's inequality yields a bounded exponential moment of a fixed positive multiple of the norm of the standardized vector. This supplies uniform integrability of all joint polynomials and proves moment convergence.

To exhibit failure of universal convergence, choose \(0<a<b<1\), fixed starts \(\alpha_{1,n}=0,\alpha_{2,n}=1/2\), set \(\Delta_{1,n}=n^{-a}\) always, and \(\Delta_{2,n}=n^{-a}\) for even \(n\) and \(n^{-b}\) for odd \(n\). Both satisfy the source mesoscopic assumptions. By the rational-resonance calculation of Section 5, in the even subsequence \(S_n(\alpha_1-\alpha_2)/\log n=S_n(\beta_1-\beta_2)/\log n\to1/4\), whereas the cross-start/end values tend to \(a/4\). Therefore \(R_{12,n}\to1/4\) along even \(n\). Along odd \(n\), the four values in the numerator of (11), after normalizing by \(\log n\), tend to \(1/4,a/4,b/4,a/4\), respectively. The limiting correlation is \(\frac18\sqrt{(1-b)/(1-a)}<1/8\). Both marginal variance limits are one, so these are two different Gaussian subsequential laws. The source question is therefore answered conditionally by the exact kernel, and unconditional existence is false.

## Scope, prior work, and references

- K. Dang and D. Zeindler (2014), cited above, Definition 1.1, p. 4 Prop. 1.2 and following paragraph (source open question), Theorem 2.2 and Lemmas 2.3–2.4 (the Feller coupling and uniform bound used here). Direct primary source https://arxiv.org/pdf/1110.4514v2. Their Theorem 3.1 already gives a general scalar marked-cycle CLT under a Lyapunov condition, and its proof uses the same Feller coupling; the characteristic-function argument here is an explicit triangular-array treatment including zero variance limits. We do not claim a new Feller coupling or the already known individual-point CLT.
- C. Hughes, J. Najnudel, A. Nikeghbali and D. Zeindler, *Random permutation matrices under the generalized Ewens measure* (source theorem cited as HNNZ), arXiv:1109.5010, contains the related scalar marked-statistic CLT credited by Dang–Zeindler.
- V. Bahier, *On the number of eigenvalues of modified permutation matrices in mesoscopic intervals*, J. Theor. Probab. 32 (2019), 974–1022, DOI 10.1007/s10959-017-0798-5, arXiv:1611.06699, direct primary source https://arxiv.org/pdf/1611.06699. Theorem 2 credits Wieand's earlier fixed arcs for theta=1 and proves fixed-arc joint CLT for general theta; by (12) these are imaginary-log differences. Theorem 3 gives the one-arc mesoscopic variance and CLT used here. Section 4 p. 24 Remark following the mesoscopic proof, Eq. (27), explicitly asks about the existence of the multi-arc covariance limits. Theorem 3 here provides the complete convergence criterion and an explicit failure example for the modified-matrix half of that question; the unmodified half is not addressed.

Indexed direct searches on December 25, 2026 for the same uniformly modified characteristic polynomial at several points, rational covariance, and the original open question returned Dang–Zeindler's original paper and related eigenvalue-counting and one-point studies, but no exact multiple-point law. A separate direct WRS search of exact source identifiers 1110.4514 and 1611.06699, title/abstract `modified Ewens characteristic polynomial covariance`, and full text `Dang Zeindler modified covariance` and `Bahier mesoscopic arcs covariance` returned zero. Bahier's separate unmodified single-arc question is outside the present scope. No matching result was identified in these provisional priority checks. Novelty is provisional, and this is a candidate proof requiring independent audits; no Lean-formalization or external mathematical acceptance is claimed.

## Additional precise prior citation

Dang–Zeindler already state a multivariate marked-cycle CLT (Theorem 3.2, arXiv:1110.4514v2, with the complex-valued remark immediately following). That general fixed-point multivariate mechanism is credited explicitly. The specific same-matrix covariance kernel, rational resonance criterion and triangular/moving-angle or differing mesoscopic-scale refinements are the proposed contribution.
