# Last-two-iterate near-optimality of Lanczos approximation at an interior real pole

## A solution of the double-pole problem with sharp one-step slack, and all single-pole rational functions

Blake Stone — January 1, 2027

### Abstract

For a real symmetric matrix with spectrum in \([-\kappa,-1]\cup[1,\kappa]\), we prove that one of the last two Lanczos matrix-function iterates for \(x^{-2}\) is within \(28\kappa^5\) times the best approximation in the one-step-smaller Krylov space. This answers the interior double-pole problem IE-54, formulated from Amsel, Chen, Greenbaum, Cameron Musco and Chris Musco's 2024 outlook on near-optimal Lanczos matrix-function approximation. There is no iteration-count dependence in the bound, and the selected iterate can be determined just from the projected Ritz spectra. The same proof treats every fixed pole multiplicity and every rational function with one real pole and numerator of degree below the iteration budget. The key point is that two consecutive projected tridiagonal matrices cannot both have a Ritz value very close to the same spectral gap: their normalized near-gap Ritz vectors have large last coordinates, which contradicts the exact bordered eigenvector identity. When the later projected matrix is unsafe, its residual lower bound also controls the unique boundary-returning path in the earlier matrix-power compression. For the double pole the one-step allowance in the comparison space is essential, even with a fixed condition number three and even if all earlier Lanczos iterates are considered. A second exact three-dimensional counterexample shows that no analogous uniform best-iterate bound holds for a fixed rational function with two distinct simple interior poles, even while all available projected evaluations are defined. All results are for exact arithmetic.

## 1. Setting and statement

Let \(A\in\mathbb R^{n\times n}\) be symmetric, \(b\ne0\), and let
\[
 \mathcal K_j(A,b)=\operatorname{span}\{b,Ab,\ldots,A^{j-1}b\}.
\]
In exact arithmetic let \(Q_j\) be the Lanczos orthonormal basis of this subspace up to its first invariant (breakdown) index, with \(q_1=b/\|b\|_2\), and \(T_j=Q_j^{\mathsf T}AQ_j\) its tridiagonal projection. For a function defined on the eigenvalues of \(T_j\), its Lanczos-FA iterate is
\[
 L_j(f)=Q_j f(T_j)Q_j^{\mathsf T}b.
\tag{1}
\]

The actual Amsel–Chen–Greenbaum–Musco–Musco paper [1, Theorem 4] proves instance-near-optimality for rational functions with poles outside the convex hull of the spectrum. Its §5, and Appendix E.2, explicitly discuss the difficult case of real poles inside that hull: one iterate can be arbitrarily poor because a Ritz value can approach the pole, but the sequence of best observed iterates appears to track optimal approximation. Their source points to the earlier simple inverse result of Chen–Meurant [2]. The current numerical linear algebra problem catalogue [3, IE-54, last checked December 30, 2026] gives the precise double-pole specialization: if
\[
 \sigma(A)\subseteq[-\kappa,-1]\cup[1,\kappa],\qquad k\ge2,
\]
is the minimum of \(\|A^{-2}b-Q_jT_j^{-2}Q_j^{\mathsf T}b\|_2\) over \(j\le k\) with \(T_j\) invertible bounded by a polynomial in \((k,\kappa)\) times \(\min_{y\in\mathcal K_{k-1}}\|A^{-2}b-y\|_2\)? This is the precise editorial question we answer, not the entirety of the general rational-pole outlook of [1].

**Theorem 1 (single-real-pole bound).** Suppose \(\kappa\ge1\) and \(\sigma(A)\subseteq[-\kappa,-1]\cup[1,\kappa]\). Let \(r\ge2\) be an integer and \(p(x)\) a real polynomial of degree at most \(k-1\), with \(k\ge r\), and put \(f(x)=p(x)/x^r\). If Lanczos has not already terminated before \(k\), one of \(j=k-1,k\) has an invertible \(T_j\) and
\[
 \|f(A)b-L_j(f)\|_2
 \le \left[1+3^r\kappa^{2r}(1+2\kappa)\right]
       \min_{y\in\mathcal K_{k-r+1}(A,b)}\|f(A)b-y\|_2.
\tag{2}
\]
In fact the following deterministic selection works, independent of the numerator and of \(r\): choose \(j=k\) if every eigenvalue of \(T_k\) has modulus at least \(1/(3\kappa)\); otherwise choose \(j=k-1\). If Lanczos has already reached its invariant subspace at any index at most \(k\), its iterate there gives the exact answer, without a factor. For \(r=1\) and \(k\ge2\), the analogous statement holds with comparison space \(\mathcal K_k\) and factor \(1+2\kappa+3\kappa^2(1+2\kappa)\).

In particular taking the numerator \(p=1\) and \(r=2\) gives the complete affirmative answer to IE-54:
\[
 \boxed{
 \min_{\substack{j\le k\\ T_j\ \mathrm{invertible}}}
 \|A^{-2}b-Q_jT_j^{-2}Q_j^{\mathsf T}b\|_2
 \le 28\kappa^5
 \min_{y\in\mathcal K_{k-1}(A,b)}\|A^{-2}b-y\|_2.}
\tag{3}
\]
The exponent in this sufficient constant is not asserted best possible. Its key advantages are polynomial dependence on the condition number for every fixed multiplicity, independence of the dimension and iteration count, and requiring only two consecutive candidate iterates.

A shift and positive scale give the same assertion for \(f(x)=p(x)/(x-a)^r\) when the single real pole \(a\) is separated from the spectrum by \(g>0\) and all eigenvalue distances to it are at most \(g\kappa\); see §5. Thus numerator degrees at most \(k-1\) and one real pole of arbitrary fixed multiplicity are covered. We do not assert a simultaneous-selection bound for several distinct real poles; §6 in fact gives a fixed-function obstruction to such a general theorem.

## 2. Consecutive Ritz matrices cannot both be unsafe

Let \(\ell\) be the dimension of the full cyclic invariant subspace generated by \(b\). In exact Lanczos arithmetic we have a tridiagonal representation on \(\mathcal K_\ell\), with coefficients \(\alpha_i\in\mathbb R\) and off-diagonal coefficients \(\beta_{i+1}>0\) between positions \(i\) and \(i+1\) for \(i<\ell\). The coefficient beyond termination is \(\beta_{\ell+1}=0\). We use unit coordinate vectors \(e_i\) in the applicable projected space and Lanczos vectors \(q_i\) as columns of \(Q_\ell\). All \(\beta_{i+1}\le\|A\|_2\le\kappa\).

For \(j<\ell\) the exact recurrence is
\[
 AQ_j=Q_j T_j+\beta_{j+1}q_{j+1}e_j^{\mathsf T}.
\tag{4}
\]
If \(u\) is a unit Ritz vector \(T_j u=\theta u\), orthogonality of \(q_{j+1}\) to the columns of \(Q_j\) yields
\[
 1\le\|AQ_ju\|_2^2
       =\theta^2+\beta_{j+1}^2 |u_j|^2.
\tag{5}
\]
The first inequality is exactly the assumed spectral gap of \(A\), since \(Q_j u\) has norm one. In particular for \(|\theta|<1\),
\[
 \beta_{j+1}|u_j|\ge\sqrt{1-\theta^2}.
\tag{6}
\]
This is a lower bound on the residual of a near-gap Ritz pair, not an upper residual estimate. It also implies that such a Ritz value is impossible at the invariant index \(\ell\), where \(T_\ell\) is the restriction to an \(A\)-invariant subspace and has its spectrum contained in the spectrum of \(A\).

**Lemma 2.** For \(2\le k\le\ell\), at least one of \(T_k,T_{k-1}\) has all eigenvalues of modulus at least \(\delta=1/(3\kappa)\). If \(T_k\) does not, then \(k<\ell\), \(\beta_{k+1}\ge \sqrt{1-\delta^2}>1/2\), and \(T_{k-1}\) does.

*Proof.* If both matrices had Ritz values \(\theta,\eta\) respectively with \(|\theta|,|\eta|<\delta\), let \(u\in\mathbb R^k\) and \(v\in\mathbb R^{k-1}\) be associated unit eigenvectors. The later unsafe matrix is not at termination, by the preceding invariant-subspace observation. On embedding \(v\) as \(\tilde v=(v,0)\) in \(\mathbb R^k\), the tridiagonal bordering identity gives
\[
 T_k\tilde v=\eta\tilde v+\beta_k v_{k-1}e_k.
\]
Taking its scalar product with \(u\) gives exactly
\[
 (\theta-\eta)\langle u,\tilde v\rangle=\beta_k u_k v_{k-1}.
\tag{7}
\]
Apply (6) for \(j=k\) and \(j=k-1\). Since \(\beta_k>0\),
\[
 \begin{aligned}
 |\theta-\eta|
 &\ge \beta_k|u_k v_{k-1}|\\
 &\ge \frac{\sqrt{1-\theta^2}\sqrt{1-\eta^2}}{\beta_{k+1}}\\
 &> \frac{1-\delta^2}{\kappa}.
 \end{aligned}
\tag{8}
\]
The first inequality uses \(|\langle u,\tilde v\rangle|\le1\); no division by that inner product is needed. Since \(\kappa\ge1\), \((1-\delta^2)/\kappa\ge8/(9\kappa)\), whereas \(2\delta=2/(3\kappa)\). This contradicts \(|\theta-\eta|<2\delta\). Thus both cannot be unsafe. If the later is unsafe, (6) and \(|u_k|\le1\) imply the asserted lower bound on \(\beta_{k+1}\). \(\square\)

This statement does not assume a simple spectrum of \(A\). The argument uses any unit Ritz vector of an eigenvalue in the bad interval, and the actual Lanczos recurrence. Exact zero Ritz values are included among the unsafe values.

## 3. Exact boundary-return identities for powers

We now assume \(k<\ell\); if \(k=\ell\), or if breakdown occurred earlier, the Lanczos function approximation on the invariant subspace is exact for all functions here because \(b\) lies in that subspace and the pole is excluded from its spectrum. Let \(J=T_\ell\) denote the full tridiagonal matrix on the cyclic subspace. Since this subspace is invariant, all matrix powers of \(A\) applied to its vectors can be calculated exactly using \(J\). The leading \(j\times j\) principal submatrix of \(J\) is \(T_j\).

For an integer \(r\ge2\), \(k\ge r\), put \(s=k-r+1\). Let \(y\in\mathcal K_s\), and write its Lanczos coordinates \(a_i=\langle q_i,y\rangle\) for \(i\le s\), and zero for \(i>s\). Define
\[
 \Gamma=\left(\prod_{i=s+1}^{k}\beta_i\right)a_s.
\tag{9}
\]
Empty products below are interpreted as one. In the indicated ranges \(1\le s\le k-1\).

**Lemma 3.** The exact compression and escape identities are
\[
 \begin{aligned}
 Q_k^{\mathsf T}A^r y&=T_k^r Q_k^{\mathsf T}y,\\
 Q_{k-1}^{\mathsf T}A^r y&=T_{k-1}^r Q_{k-1}^{\mathsf T}y
                +\beta_k\Gamma e_{k-1},\\
 q_{k+1}^{\mathsf T}A^r y&=\beta_{k+1}\Gamma.
 \end{aligned}
\tag{10}
\]
For every polynomial \(p\) of degree at most \(k-1\),
\[
 Q_j^{\mathsf T}p(A)b=p(T_j)Q_j^{\mathsf T}b\quad(j=k-1,k),
 \qquad q_{k+1}^{\mathsf T}p(A)b=0.
\tag{11}
\]

*Proof.* Each matrix-power entry of the tridiagonal matrix \(J\) is a sum over walks on its coordinate line, with one step either staying at the same index or changing it by one. Staying contributes a diagonal entry; a move between \(i-1\) and \(i\) contributes \(\beta_i\). The initial vector \(y\) has support in positions \(1,\ldots,s\).

To leave the first \(k\) positions from there requires reaching \(k+1\), at distance at least \(k+1-s=r\). There is no time to return in an \(r\)-step walk. Thus the first identity holds: every contributing walk ending in the first \(k\) positions remains there. To leave the first \(k-1\) positions and return in \(r\) steps requires reaching \(k\), at distance at least \(k-s=r-1\), and making one final step back to \(k-1\). The only walk that can do so starts at \(s\), moves right at every step to \(k\), and then moves left to \(k-1\) in the final step. Its coefficient is exactly \(\beta_k\Gamma\), with no other escape-return contribution. The unique \(r\)-step walk from the support of \(y\) to \(k+1\) starts at \(s\) and moves right on every step; its coefficient is \(\beta_{k+1}\Gamma\). This proves (10).

For (11), the starting vector \(b\) is a scalar multiple of \(q_1\). Any walk leaving and returning to the first \(j\) coordinates must take at least \(j+1\) steps. This exceeds the degree of \(p\), because \(j\ge k-1\). Hence all within-compression terms are exactly those of \(p(T_j)\). A walk from position 1 to \(k+1\) requires at least \(k\) steps, so the last coordinate assertion of (11) also holds. \(\square\)

These identities are exact even if some of their coefficients vanish. In particular they are not perturbation bounds that degrade with the iteration count or system size.

## 4. Near-optimality proof

Define \(x=f(A)b=A^{-r}p(A)b\). Choose a best approximant \(y\in\mathcal K_{k-r+1}\) and set \(E=\|x-y\|_2\). Since \(A^r x=p(A)b\),
\[
 \|A^r y-p(A)b\|_2\le\kappa^r E.
\tag{12}
\]
Let \(\delta=1/(3\kappa)\) as in Lemma 2.

### 4.1 Safe later iterate

If \(T_k\) has all eigenvalues of modulus at least \(\delta\), choose \(j=k\). Since \(y\) lies in \(\mathcal K_j\), (10)–(12) imply
\[
 \begin{aligned}
 \|y-L_k(f)\|_2
 &=\|T_k^{-r}(T_k^r Q_k^{\mathsf T}y
                    -p(T_k)Q_k^{\mathsf T}b)\|_2\\
 &=\|T_k^{-r}Q_k^{\mathsf T}(A^r y-p(A)b)\|_2\\
 &\le \delta^{-r}\kappa^r E.
 \end{aligned}
\tag{13}
\]
Here \(\|T_k^{-r}\|_2\le\delta^{-r}\) by symmetry. The triangle inequality gives (2), already with the smaller factor \(1+\delta^{-r}\kappa^r\).

### 4.2 Unsafe later iterate and safe earlier iterate

Otherwise choose \(j=k-1\). Lemma 2 gives \(\|T_j^{-r}\|_2\le\delta^{-r}\) and \(\beta_{k+1}>1/2\). The third identity in (10), the orthogonality in (11), and (12) show
\[
 |\beta_{k+1}\Gamma|
   =|q_{k+1}^{\mathsf T}(A^r y-p(A)b)|
   \le\kappa^r E.
\tag{14}
\]
Consequently the unique earlier-compression boundary-return term has norm bounded by
\[
 |\beta_k\Gamma|
     \le\frac{|\beta_k|}{\beta_{k+1}}\kappa^r E
     \le 2\kappa^{r+1}E.
\tag{15}
\]
This division is by a positive, quantitatively bounded off-diagonal Lanczos coefficient, not by an unsafe Ritz value. Since \(s\le k-1\), the vector \(y\) lies in \(\mathcal K_j\). The second identity of (10) and first of (11) now give
\[
 \begin{aligned}
 \|y-L_j(f)\|_2
 &\le \|T_j^{-r}\|_2
 \left(\|Q_j^{\mathsf T}(A^r y-p(A)b)\|_2+|\beta_k\Gamma|\right)\\
 &\le\delta^{-r}\kappa^r(1+2\kappa)E.
 \end{aligned}
\tag{16}
\]
Combining with \(\|x-y\|_2=E\) proves (2).

For the double inverse \(r=2,p=1\), the factor in (2) equals \(1+9\kappa^4(1+2\kappa)\le28\kappa^5\) for \(\kappa\ge1\). Since the selected index is one of the two admissible last indices and is invertible, the minimum over all invertible indices is no larger. This proves (3), including the case of a zero best-approximation error.

### 4.3 The simple inverse

For completeness, consider \(r=1\), \(k\ge2\), and \(y\) a best approximant in \(\mathcal K_k\), \(E=\|f(A)b-y\|_2\). The residual bound (12) holds with \(r=1\). If \(T_k\) is safe, the identity \(Q_k^{\mathsf T}Ay=T_kQ_k^{\mathsf T}y\) and (11) prove (13) with \(r=1\).

If \(T_k\) is unsafe, decompose
\[
 y=y'+a_k q_k,\qquad y'\in\mathcal K_{k-1}.
\]
Then \(q_{k+1}^{\mathsf T}Ay=\beta_{k+1}a_k\). By (11), (12) and Lemma 2,
\[
 |a_k|\le2\kappa E .
\]
For \(j=k-1\), \(Q_j^{\mathsf T}Ay=T_j Q_j^{\mathsf T}y'+\beta_k a_ke_j\). Thus
\[
 \|y'-L_j(f)\|_2
 \le\delta^{-1}(\kappa E+\beta_k|a_k|)
 \le\delta^{-1}\kappa(1+2\kappa)E.
\]
Add the errors \(E\) and \(|a_k|\) to obtain the simple-pole factor asserted in Theorem 1. The overall near-optimality result for the simple inverse is not new in itself: [2, Theorem 2.1] proves a sharp \(\sqrt{k+1}\) residual bound for the best FOM iterate including earlier indices, for general nonsymmetric systems. Its §3.3 explains the matrix-function consequence, also credited in [1]. Our estimate is specific to a gapped symmetric matrix and shows a last-two selection with a condition-number-dependent, iteration-independent factor; it is offered as a companion to the new higher-order-pole theorem rather than a first simple-inverse result.

## 5. Arbitrary shift and gap; sharpness of the double-pole slack

Given real \(a\), \(g>0\), assume
\[
 g\le|\lambda-a|\le g\kappa\quad\text{for all }\lambda\in\sigma(A).
\]
Let \(B=(A-aI)/g\). Affine changes with nonzero scale preserve all Krylov subspaces. The exact Lanczos basis with positive off-diagonal coefficients is the same for \(A\) and \(B\), because \(g>0\); the projected matrices are related by \(T_j(B)=(T_j(A)-aI)/g\). If \(f(x)=p(x)/(x-a)^r\), define \(\tilde p(t)=g^{-r}p(a+gt)\). Its degree is the same as that of \(p\). Then \(f(A)=\tilde p(B)B^{-r}\), and its projected iterate is precisely the one from the normalized problem. Apply Theorem 1 to \(B\). This proves the same factor for any real pole separated from the spectrum as above, including an interior pole. One selects the later iterate if its Ritz values have distance at least \(g/(3\kappa)\) from \(a\), and otherwise the earlier.

The one-step slack in the double-pole problem cannot be removed.

**Proposition 4.** There is no finite universal factor, even at \(k=2\) and \(\kappa=3\), relating the best double-inverse Lanczos iterate among all \(j\le k\) to the best double-inverse approximation in \(\mathcal K_k\).

*Proof.* Take
\[
 A=\operatorname{diag}(-1,3/2,3),\qquad b=(1,1,1)^{\mathsf T}.
\]
These three distinct eigenvalues with nonzero \(b\)-coordinates yield Krylov dimension three; in particular \(\beta_2,\beta_3>0\). Direct componentwise evaluation gives
\[
 x=A^{-2}b=\frac79 b-\frac29 Ab.
\tag{17}
\]
Thus \(x\in\mathcal K_2\setminus\mathcal K_1\), so the proposed no-slack comparator error is zero. The first Lanczos iterate, if defined, lies in \(\mathcal K_1\) and is not exact. For the second, the exact recurrence implies
\[
 Q_2^{\mathsf T}A^2Q_2=T_2^2+\beta_3^2 e_2e_2^{\mathsf T}.
\tag{18}
\]
Indeed \(Q_2^{\mathsf T}A^2Q_2=(AQ_2)^{\mathsf T}AQ_2\), so this follows from (4) by orthogonality. The second Lanczos coordinate \(c_2\) of \(x\) is nonzero by (17) and \(\beta_2>0\). As \(A^2x=b\), (18) gives
\[
 T_2^2Q_2^{\mathsf T}x=Q_2^{\mathsf T}b-\beta_3^2c_2e_2
                    \ne Q_2^{\mathsf T}b.
\]
Therefore \(Q_2 T_2^{-2}Q_2^{\mathsf T}b\) cannot equal \(x\) if this iterate is defined. In fact both candidates are defined here: the first Ritz value is \(7/6\), and a direct moment computation gives \(\det T_2=-27/14\ne0\). Hence the minimum of the two positive errors is positive, while the best error in \(\mathcal K_2\) is zero. This disproves any finite no-slack bound. \(\square\)

The theorem and proposition together identify the exact integer comparison-space allowance for the double pole: one dimension suffices and zero does not, even permitting all earlier iterations. We make no claim about optimal slack for higher pole orders or the best possible power of \(\kappa\).

## 6. A negative companion: two distinct poles can defeat every available iterate

The single-pole hypothesis in Theorem 1 is essential to the general form of its conclusion. We give a fixed rational function with two distinct real poles in the same fixed spectral gap, for which no finite uniform multiplicative guarantee of the analogous kind holds even at \(k=2\). This is stronger than one unsafe iterate: all available positive-index iterates are simultaneously poor while remaining well-defined. It concerns the general multi-pole extension of the outlook in [1], not IE-54's single double pole.

**Proposition 5.** There is a fixed real rational function \(f\) of denominator degree two, with two distinct simple poles in \((-1,1)\), and a family of real symmetric \(3\times3\) matrices \(A_\varepsilon\) satisfying \(\sigma(A_\varepsilon)\subseteq[-21,-1]\cup[1,21]\) and a fixed starting vector \(b\), such that both \(L_1(f)\) and \(L_2(f)\) are well-defined before breakdown, and
\[
 \min_{j=1,2}\|f(A_\varepsilon)b-L_j(f)\|_2\ \longrightarrow\ \infty,
 \qquad
 \sup_\varepsilon\min_{y\in\mathcal K_1(A_\varepsilon,b)}
                   \|f(A_\varepsilon)b-y\|_2<\infty .
\tag{19}
\]
In particular even a comparison factor depending arbitrarily on this fixed function and the spectral condition bound cannot hold uniformly.

*Proof.* Let
\[
 A_0=\begin{pmatrix}0&2&0\\2&10&10\\0&10&10\end{pmatrix},
 \qquad A_\varepsilon=A_0+\varepsilon I_3,\quad b=e_1.
\]
The exact characteristic determinant is
\[
 \det(A_0-\lambda I)=-\lambda^3+20\lambda^2+4\lambda-40.
\]
At \(\lambda=-21,-1,1,20,21\) its signs are respectively \(+,-,-,+,-\). Thus its three real roots lie strictly in \((-21,-1),(1,20),(20,21)\). For all sufficiently small positive \(\varepsilon\), the translated spectrum stays strictly inside the claimed two intervals.

The Lanczos basis is the ordinary coordinate basis, since the starting vector is \(e_1\) and the two positive off-diagonal coefficients are 2 and 10; breakdown occurs only after iteration three. The two candidate projections are
\[
 T_1(\varepsilon)=(\varepsilon),\qquad
 T_2(\varepsilon)=\begin{pmatrix}\varepsilon&2\\2&10+\varepsilon\end{pmatrix}.
\]
The smaller eigenvalue of \(T_2(0)\) is \(\theta=5-\sqrt{29}\in(-1,0)\). Fix the function, independently of \(\varepsilon\),
\[
                      f(x)=\frac{1}{x(x-\theta)}.
\tag{20}
\]
Its two poles are 0 and \(\theta\), both in the gap. For sufficiently small positive \(\varepsilon\), neither candidate matrix has an eigenvalue equal to either pole. But
\[
 |f(\varepsilon)|\to\infty,\qquad
 |f(\theta+\varepsilon)|\to\infty \quad(\varepsilon\downarrow0).
\]
The eigenvector of \(T_2(0)\) at \(\theta\) is also an eigenvector of the shifted matrix, and its first coordinate is nonzero because the off-diagonal entry 2 is nonzero. Hence \(\|L_1(f)\|_2=|f(\varepsilon)|\to\infty\), and \(\|L_2(f)\|_2\) is at least \(|f(\theta+\varepsilon)|\) times the fixed nonzero magnitude of that unit eigenvector's first coordinate, so it too tends to infinity. No cancellation between orthogonal eigenspaces changes these norm lower bounds.

On the actual spectrum, both pole distances stay uniformly positive, at least \(1-|\theta|>0\) in the stated two intervals. Thus \(\|f(A_\varepsilon)b\|_2\) is uniformly bounded. The zero vector is in \(\mathcal K_1\), so the comparator error is uniformly bounded as well. The reverse triangle inequality proves the divergent minimum (19). \(\square\)

This obstruction has no degeneracy of the actual linear algebra problem, no exact singularity of a selected projected evaluation, no varying rational function, and no condition-number growth. The proof illustrates why a blanket extension of a single-pole last-two or best-so-far bound to several distinct poles cannot hold with unchanged parameters. It does not rule out new algorithms, pole-specific combinations of iterates, or bounds with different comparison spaces or additional iteration budgets.

## 7. Diagnostic, references and scope

A standalone exact integer diagnostic, \(\texttt{LanczosSinglePoleTridiagonalPathCertificate.js}\), independently checks the three identities (10) in 1,100 distinct generated integer tridiagonal cases with dimensions 3–12, all preterminal indices and all applicable integer orders, using exact BigInt arithmetic. The run returned \(\texttt{PASS}\) for all 1,100 cases. This is an indexing and boundary-term check, not a replacement for the proof.

[1] Noah Amsel, Tyler Chen, Anne Greenbaum, Cameron Musco and Chris Musco, *Nearly Optimal Approximation of Matrix Functions by the Lanczos Method*, NeurIPS 2024, arXiv:2303.03358v3 (November 6, 2024), https://arxiv.org/html/2303.03358v3, Theorem 4, §5 and Appendix E.2. The latter two places explicitly describe the unresolved near-optimal overall behavior for interior real poles, and the known poor single-iterate behavior. We credit their original near-instance-optimality theorem and their stated rational-pole outlook.

[2] Tyler Chen and Gérard Meurant, *Near-optimal convergence of the full orthogonalization method*, Electronic Transactions on Numerical Analysis 60 (2024), 421–427, DOI 10.1553/etna_vol60s421, https://etna.ricam.oeaw.ac.at/vol.60.2024/pp421-427.dir/pp421-427.pdf. Actual Theorem 2.1 gives the best-so-far \(\sqrt{k+1}\) FOM residual factor (sharp generally). Their Section 3.3 and [1, Appendix E.2] explain the earlier simple-pole consequence. Our higher-order results do not invoke that theorem and do not claim a first simple-inverse bound.

[3] *Open Problems in Numerical Linear Algebra*, IE-54, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/linear-systems-and-elimination/IE-54/README.md, actual December 30, 2026 status and statement. Its editorial formulation is precisely the gapped double inverse with best over invertible indices and comparison against \(\mathcal K_{k-1}\). Equation (3) answers it in full, with no iteration-count dependence.

[4] Tyler Chen and David Persson, *Optimal near-optimality bounds for the Lanczos method for matrix functions*, arXiv:2608.07160v1 (7 August 2026), https://arxiv.org/abs/2608.07160. The actual abstract states the optimal near-optimality factor for Hermitian positive definite matrices and the Stieltjes class (or a function divided by its argument in that class). This recent antecedent is distinct from the indefinite interior-real-pole setting here and is not claimed or rederived.

The classical Lanczos recurrence, tridiagonal walk description of powers, orthogonal spectral calculus, and ordinary Ritz residual identity are credited as standard. The new combination is the strict quantitative separation of unsafe consecutive Ritz matrices, and control of the single boundary-returning compression term by that same unsafe residual coefficient, giving explicit near-optimality of one of the last two projected iterates for all single-real-pole rational functions in the stated slack range. The negative companion shows failure of an unchanged general multi-distinct-pole best-iterate bound. Finite precision, other rational-pole architectures, complex poles and approximation of discontinuous functions themselves remain outside the positive theorem. Current direct source searches on interior/double-pole best-iterate Lanczos found [1–4] and adjacent rational Krylov or restarting results, but no matching theorem or fixed two-pole unchanged-budget counterexample. Fresh raw WRS 14,045-record and AIRR 5,212-record searches across source identifiers and broader synonymous terms found no matching result, and the own full 86,168-path index at ddcffedc was likewise clear. Two independent full cold mathematical audits reconstructed the complete single-pole proof, sharp slack example, and the added fixed-two-pole obstruction; the exact path diagnostic was also replayed. This is a scoped source and proof audit, not an external refereed or formal proof claim.
