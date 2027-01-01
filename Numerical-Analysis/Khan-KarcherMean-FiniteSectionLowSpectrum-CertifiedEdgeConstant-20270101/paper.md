# Low eigenvalues of confining Karcher means: uniform finite-section approximation and a certified structured-matrix edge constant

Blake Stone — January 1, 2027

## Abstract

For a fixed family of uniformly elliptic finite-band matrices on the half-line, with positive diagonal factors whose weighted geometric product tends to infinity, we prove that the Karcher means of their finite principal sections have a well-defined discrete limiting low spectrum. Every fixed ordered eigenvalue decreases to its limit. A smooth two-piece partition gives an effective, relative quadratic-rate bound in the width between the low-energy region and the truncation boundary. In the three-matrix Toeplitz example from Khan's 2025 thesis, this answers the numerical-linear-algebra question MF-36 about the existence and value of the rescaled lowest eigenvalue: its limit is the bottom eigenvalue of the associated inverse-exhaustion operator, is computable with certified error at any accuracy, and lies strictly between 2.2265 and 2.2275. The same argument controls the entire initial quarter of the indexed finite-section spectrum with a uniform relative \(O(n^{-2})\) error. The proof uses the classical monotonicity and positive-unital-map inequality for the Karcher mean, but transfers a discrete localization estimate through that inequality; no new mean axioms or GLT distribution theorem are claimed.

## 1. The source question and statements

Khan [1], §4.2.3, printed page 56, defines
\[
 A_{1,n}=T_n(3+2\cos\theta),\quad A_{2,n}=D_n,\quad
 A_{3,n}=D_nT_n(4-2\cos\theta)D_n,\qquad
 D_n=\operatorname{diag}((j/n)^2)_{j=1}^n.
\]
The Toeplitz matrices have constant diagonal 3 and 4, respectively, and first off-diagonal +1 and -1, all other off-diagonals zero. Their equally weighted Karcher mean \(X_n\) is characterized by
\[
 \sum_{i=1}^3\log(X_n^{-1/2}A_{i,n}X_n^{-1/2})=0.
\]
The subsequent discussion §4.2.8.2, printed page 64, Table 4.2, observes numerical evidence for order \(n^{-2}\) of the least eigenvalue. Its printed third symbol in that later paragraph does not match §4.2.3; we use the exact matrices displayed in §4.2.3. The numerical-linear-algebra catalogue [2], MF-36, checked December 30, 2026, asks whether \(n^2\lambda_{\min}(X_n)\) converges to a strictly positive limit and asks for its value. A GLT-symbol distribution result alone does not control this edge eigenvalue.

Here is a more general statement. On \(\ell^2(\mathbb N)\), let \(T_1,\ldots,T_p\) be bounded Hermitian operators, all with finite bandwidth (at most \(b\)), and
\[
 a_i I\preceq T_i\preceq b_i I,\quad 0<a_i\le b_i<\infty .
\]
The bandwidth \(b\) and upper bound \(b_i\) are different quantities. Let \(d_i(j)>0\) be arbitrary scalar sequences, \(D_{i,n}=\operatorname{diag}(d_i(1),\ldots,d_i(n))\), \(T_{i,n}\) the first \(n\) principal section, and \(A_{i,n}=D_{i,n}T_{i,n}D_{i,n}\). Let \(\omega_i>0\) and \(\sum_i\omega_i=1\). Define
\[
 w(j)=\prod_i d_i(j)^{2\omega_i},\qquad c_-=\prod_i a_i^{\omega_i},
 \quad c_+=\prod_i b_i^{\omega_i}.
\]
Assume \(w(j)\to\infty\). Put \(G_n=\Lambda_\omega(A_{1,n},\ldots,A_{p,n})\), and arrange its eigenvalues increasingly as \(\ell_k(n)\), \(1\le k\le n\).

**Theorem A.** There exists an injective compact positive operator \(H\) on \(\ell^2(\mathbb N)\) such that \(G_n^{-1}\), extended by zero beyond the first \(n\) indices, increases in positive operator order to \(H\) and converges in operator norm. For each \(k\),
\[
 \ell_k(n)\downarrow \ell_k(\infty)=1/\mu_k(H)>0
 \quad(n\to\infty),                                      \tag{1}
\]
where \(\mu_k(H)\) are the positive eigenvalues of \(H\), in decreasing order with multiplicities.

For integers \(1\le k\le r\le m\), suppose
\[
 c_-\inf_{j>r}w(j)\ge c_+\max_{1\le j\le k}w(j).         \tag{2}
\]
Define \(L=m-r+1\) and
\[
 \delta_i=\frac{b_i}{a_i}
             \frac{\pi^2}{4L^2}\sum_{h=1}^b h^2 .
\]
Then
\[
 \left(\prod_i(1+\delta_i)^{-\omega_i}\right)\ell_k(m)
      \le \ell_k(n)\le\ell_k(m)\qquad(n\ge m),             \tag{3}
\]
and the same bound holds for \(\ell_k(\infty)\). In particular for a fixed \(k\), the rate is relative \(O(m^{-2})\). The bounds require neither a Toeplitz structure of the \(T_i\) nor a polynomial form or monotonicity of the scalar \(d_i(j)\).

**Theorem B (Khan's example).** Write \(J_n=\operatorname{diag}(1,\ldots,n)\) and
\[
 G_n=\Lambda(T_n(3+2\cos\theta),J_n^2,
                        J_n^2T_n(4-2\cos\theta)J_n^2).
\]
Then \(G_n=n^2X_n\). With \(\ell_k(n)=\lambda_k(G_n)\) and \(H\) as in Theorem A, for every \(m\ge2k\)
\[
 \left(1+\frac{\pi^2}{4(m-2k+1)^2}\right)^{-2/3}\ell_k(m)
 \le\ell_k(\infty)\le\ell_k(m).                           \tag{4}
\]
The ratio bound is valid simultaneously for every \(k\le m/4\), with error \(O(m^{-2})\) independent of \(k\). For \(k=1\) one can replace \(m-2k+1\) by \(m\) in (4). In particular an exact characterization of the requested coefficient is
\[
 c=1/\|H\|,\qquad
 [ (1+\pi^2/(4m^2))^{-2/3}\ell_1(m),\,\ell_1(m)]\ni c.    \tag{5}
\]
These intervals, combined with certified finite-dimensional Karcher evaluations, determine its value to arbitrary accuracy. The accompanying exact-integer/rational certificate gives \(2.2265<c<2.2275\), i.e. \(c\) rounds to \(2.227\) to three decimals. The uncertified higher-precision floating estimates suggest \(c\approx2.2270536400\), but only the stated interval is asserted numerically.

## 2. Classical mean properties and the inverse exhaustion

For positive definite matrices the weighted Karcher mean is the unique solution of
\(\sum_i\omega_i\log(G^{-1/2}A_iG^{-1/2})=0\). We use the following standard properties. It is monotone in each input, is invariant under common invertible congruence, and satisfies
\[
 \Lambda_\omega(t_1 A_1,\ldots,t_pA_p)
       =\left(\prod_i t_i^{\omega_i}\right)\Lambda_\omega(A_1,\ldots,A_p),
 \qquad t_i>0.
\]
The scalar homogeneity follows immediately by inserting the proposed value in the Karcher equation and using \(\log(tB)=\log(t)I+\log B\), and similarly direct sums are preserved by uniqueness and blockwise functional calculus. For any positive unital linear map \(\Phi\) between the finite matrix algebras in question,
\[
 \Phi(\Lambda_\omega(A_i)_i)\preceq\Lambda_\omega(\Phi(A_i))_i. \tag{6}
\]
Monotonicity and (6) are classical; for an explicit source including the general operator setting, Pálfia [3], Theorem 6.4(2),(7), specializes to the Karcher mean by Example 6.1, with existence and uniqueness from Theorems 6.9 and 6.13. No infinite noninvertible Karcher equation is needed here.

Since the \(A_{i,n}\) lie between \(a_iD_{i,n}^2\) and \(b_iD_{i,n}^2\), and positive diagonal means reduce to the scalar geometric mean coordinatewise, monotonicity yields
\[
 c_-\operatorname{diag}(w(j))_{1\le j\le n}
      \preceq G_n\preceq
 c_+\operatorname{diag}(w(j))_{1\le j\le n}.               \tag{7}
\]
In particular \(\ell_k(n)\le c_+\max_{1\le j\le k}w(j)\) by the min-max principle on the first \(k\) coordinates.

Let \(V\) be the inclusion of the first \(m\) coordinates into \(n\ge m\). Applying (6) to \(Z\mapsto V^*ZV\) and using consistency of principal sections gives \(V^*G_nV\preceq G_m\). Then min-max and inversion show
\[
 \ell_k(n)\le\ell_k(m),\qquad
 VG_m^{-1}V^*\preceq V(V^*G_nV)^{-1}V^*\preceq G_n^{-1}. \tag{8}
\]
The last inequality follows because \(G_n^{1/2}V(V^*G_nV)^{-1}V^*G_n^{1/2}\) is an orthogonal projection. Thus the zero-extended inverses \(H_n\) increase in order and by (7) are bounded above by the compact positive diagonal \(C=c_-^{-1}\operatorname{diag}(w(j)^{-1})\). They have a strong operator limit \(H\) by bounded monotone convergence of their quadratic forms. Also \(H\) is bounded below by \(c_+^{-1}\operatorname{diag}(w(j)^{-1})\) (first check finite-support vectors by (7), then extend by density), so it is injective.

For clarity, the convergence is actually in operator norm. If \(B=H-H_n\), then \(0\preceq B\preceq C\). Let \(P_s\) project onto the first \(s\) coordinates. The complementary diagonal block has norm at most \(\|(I-P_s)C(I-P_s)\|\to0\), uniformly in \(n\). For the off-diagonal block positivity implies
\(\|P_sB(I-P_s)\|\le\|B\|^{1/2}\|(I-P_s)B(I-P_s)\|^{1/2}\), by applying Cauchy–Schwarz in the positive quadratic form. On the first \(s\) coordinates the norm of \(P_sBP_s\) tends to zero for fixed \(s\) by strong convergence in finite dimension. First choose large \(s\), then large \(n\), to obtain \(\|H-H_n\|\to0\). This also proves compactness of \(H\), as a norm limit of finite-rank operators. The estimates give a genuine compact inverse-exhaustion operator, not an assumption of continuity of a Karcher mean of singular infinite inputs. The eigenvalues of compact positive operators are norm-Lipschitz by min-max, hence (8) implies (1).

## 3. Localization under a positive unital map

Fix \(n\ge m\) and integers \(r\le m\) satisfying (2). If \(n=m\) the desired lower bound is immediate; assume \(n>m\). Define a piecewise linear sequence
\[
 \vartheta_j=\frac{\pi}{2}
      \min\{1,\max\{0,(j-r)/(m-r+1)\}\},\qquad
 \chi_j=\cos\vartheta_j,\quad \zeta_j=\sin\vartheta_j .
\]
Then \(\chi_j^2+\zeta_j^2=1\), \(\chi_j=0\) for \(j\ge m+1\), and \(\zeta_j=0\) for \(j\le r\). Let \(\mathcal V:\mathbb C^n\to\mathbb C^m\oplus\mathbb C^{n-r}\) have components given by multiplication by \(\chi\) followed by restriction to \(1,\ldots,m\), and by \(\zeta\) followed by restriction to \(r+1,\ldots,n\). This is an isometry even on the overlap, because the squares sum to one. It induces the positive unital map \(B\mapsto\mathcal V^*B\mathcal V\).

Let \(T_i^{\rm head},T_i^{\rm tail}\) denote the principal sections on these two index sets. The entry at \(j,l\) of their block-sum compression is
\[
 (T_i)_{jl}(\chi_j\chi_l+\zeta_j\zeta_l)
       =(T_i)_{jl}\cos(\vartheta_j-\vartheta_l).
\]
This formula also holds when a row is outside a component's support, since its multiplier there is zero. Its difference \(E_i\) from \(T_{i,n}\) is Hermitian, has zero diagonal, vanishes for \(|j-l|>b\), and satisfies
\[
 |(E_i)_{jl}|\le b_i\frac{\pi^2|j-l|^2}{8L^2}
\]
using \(|(T_i)_{jl}|\le b_i\), \(1-\cos u\le u^2/2\), and the Lipschitz bound \(\pi/(2L)\) on \(\vartheta\). The maximum absolute row sum bounds its spectral norm by \(b_i\pi^2\sum_{h=1}^b h^2/(4L^2)\), since each row has at most two off-diagonals of each distance. Hence
\[
 \mathcal V^*(T_i^{\rm head}\oplus T_i^{\rm tail})\mathcal V
     \preceq T_{i,n}+a_i\delta_i I
     \preceq(1+\delta_i)T_{i,n}.                          \tag{9}
\]
The diagonal factors commute with the cutoff multipliers, in the sense that \(\mathcal V D_{i,n}=(D_i^{\rm head}\oplus D_i^{\rm tail})\mathcal V\). Consequently the same relative inequality (9) holds for the factored matrices \(A_i=D_iT_iD_i\), by congruence.

Let \(G^{\rm tail}\) be the Karcher mean of the corresponding factored tail matrices. By direct-sum preservation, (6), (9), monotonicity, and separate positive homogeneity,
\[
 \mathcal V^*(G_m\oplus G^{\rm tail})\mathcal V
 \preceq\Lambda_\omega\big(\mathcal V^*(A_i^{\rm head}
                              \oplus A_i^{\rm tail})\mathcal V\big)_i
 \preceq \left(\prod_i(1+\delta_i)^{\omega_i}\right)G_n.   \tag{10}
\]
The local lower bound (7) on the tail gives
\(\lambda_1(G^{\rm tail})\ge c_-\inf_{j>r}w(j)\ge\ell_k(m)\), by (2) and (7). Thus the kth eigenvalue of \(G_m\oplus G^{\rm tail}\) is exactly \(\ell_k(m)\), ties included. Every isometric compression has kth increasing eigenvalue at least that of the original matrix, by min-max on the image of the isometry. Applying this to (10) proves the lower bound in (3); the upper bound follows from (8). Sending \(n\) to infinity proves the limiting bound. For any fixed \(k\) one can choose \(r\) satisfying (2) because \(w(j)\to\infty\), and then \(L=m-r+1\asymp m\) as \(m\to\infty\). This completes Theorem A.

This is a discrete localization argument: the familiar cancellation of first-order cutoff terms follows here from the exact cosine identity, and all the resulting estimates are at the level of individual input forms. Inequality (6) transfers the estimate to their nonlinear matrix mean. There is no assumption of entrywise locality of the Karcher mean itself.

## 4. Specialization and effective edge value

In Khan's matrices, \(D_n=J_n^2/n^2\). Separate homogeneity with factors \(1,n^2,n^4\) gives \(n^2X_n=G_n\) as stated. From the two tridiagonal quadratic forms, their uniform ellipticity bounds are \(I\preceq T_n(3+2\cos)\preceq5I\) and \(2I\preceq T_n(4-2\cos)\preceq6I\). For instance use \(2|\overline{x_j}x_{j+1}|\le|x_j|^2+|x_{j+1}|^2\); the same bounds hold for the half-line operators. Thus \(c_-=2^{1/3}\), \(c_+=30^{1/3}\), \(w(j)=j^2\). We may improve (9) slightly by using the actual absolute off-diagonal entries, both equal to 1, in place of \(b_i\) there. For the first tridiagonal matrix this gives \(\delta=\pi^2/(4L^2)\). For the third it gives \(\delta/2\), which we may enlarge to \(\delta\). The identity middle factor has no error at all. Therefore (10) uses factor at most \((1+\delta)^{2/3}\). Choosing \(r=2k\) verifies (2), since
\(2^{1/3}(2k+1)^2>30^{1/3}k^2\); for \(k=1\) already \(r=1\) works because \(4\cdot2^{1/3}>30^{1/3}\). This gives (4) and (5).

The estimate (5) is an effective value prescription: for a desired positive error, choose \(m\) from its explicit width bound (using \(\ell_1(m)\le30^{1/3}\)), then compute the finite-dimensional mean to an independently certified accuracy. The same applies to every \(\ell_k(\infty)\) with its bounds (4). It is not necessary to name the value by a closed elementary formula, which is not claimed. A quantitative certificate for the concrete constant follows next.

## 5. Certified finite computations and the interval

We detail a rigorous finite approximation criterion so the value in (5) is computable with certified error, not only an extrapolation of the source's floating-point table.

On the positive definite Hermitian cone, the affine-invariant Riemannian metric has distance \(d_R(X,Y)=\|\log(X^{-1/2}YX^{-1/2})\|_F\). It is a Hadamard manifold, so the weighted function \(f(X)=\frac12\sum_i\omega_i d_R(X,A_i)^2\) is 1-strongly convex along unit-speed geodesics, and its unique minimum is the Karcher mean \(G\). At a candidate \(X\), its Riemannian gradient norm is
\[
 \eta(X)=\left\|\sum_i\omega_i\log(X^{-1/2}A_iX^{-1/2})\right\|_F .
\]
These are standard squared-distance convexity and first-variation facts; see Bhatia–Holbrook [4] on the trace-metric positive cone, and Sturm [5] on the Hadamard squared-distance inequality. For a unit-speed geodesic from \(X\) to \(G\), of length \(d_R(X,G)\), the terminal derivative of \(f\) is zero, and 1-strong convexity gives initial derivative at most \(-d_R(X,G)\). Its absolute value is bounded by \(\eta(X)\), so \(d_R(X,G)\le\eta(X)\). In particular, since the spectral norm is bounded by Frobenius norm,
\[
 e^{-\eta(X)}X\preceq G\preceq e^{\eta(X)}X.              \tag{11}
\]
A rational positive definite candidate with arbitrarily small residual can be found, for example, by enumerating rational matrices and checking residual accuracy: the root exists and the residual is continuous, while the rational positive definite matrices are dense. Matrix logarithms on rational positive definite arguments can be certified via the spectral bounds and rational series below, or a direct uniformly convergent matrix power series after choosing a scalar spectral interval. No efficiency claim is needed for this existence argument.

For the supplied finite certificate, precondition by the congruence \(J_m^{-1}\), so the three inputs become
\[
 B_1=J_m^{-1}T_m(3+2\cos)J_m^{-1},\quad B_2=I,\quad
 B_3=J_mT_m(4-2\cos)J_m .
\]
The candidate for this congruence is \(X=(R^{\mathsf T}R)^{-1}\) for an invertible rational real square matrix \(R\). The matrices \(RB_iR^{\mathsf T}\) have logarithms jointly orthogonally conjugate to those in (11), since \(RX^{1/2}\) is orthogonal. The target candidate in original coordinates is \(J_m XJ_m\); its least eigenvalue is the reciprocal of the largest eigenvalue of \(J_m^{-1}R^{\mathsf T}RJ_m^{-1}\).

The verifier obtains a candidate \(R\) and approximate eigendecompositions from ordinary floating-point linear algebra, then rounds to rational matrices. All inequalities establishing the final interval are checked in exact integer or rational arithmetic. Here are the specific certificates used.

For a rational symmetric matrix \(B\), an approximate decomposition \(QDQ^{\mathsf T}\), with \(Q,D\) rational and \(D\) real diagonal, compute exact row-sum upper bounds \(\delta\ge\|Q^{\mathsf T}Q-I\|\), \(r\ge\|B-QDQ^{\mathsf T}\|\). These bounds are valid in spectral norm because the differences are symmetric. Require \(\delta<1/2\). If \(U\) is the orthogonal polar factor of \(Q\), then \(\|Q-U\|\le\delta\) by the scalar square-root bound on singular values, and \(\|Q\|<2\). Consequently
\[
 \|B-UDU^{\mathsf T}\|\le e:=r+3\delta\|D\|.
\]
Require \(l:=\min D-e>0\); this certifies positivity and the individual eigenvalue errors at most \(e\) by Weyl's bound. For the candidate shape just described the latter also certifies invertibility of \(R\). For positive matrices with minimum eigenvalue at least \(l\), the integral resolvent identity for the logarithm gives \(\|\log B-\log C\|\le\|B-C\|/l\), since \(\int_0^\infty(l+t)^{-2}\,dt=1/l\). Therefore, if \(L\) is a rational diagonal approximation to \(\log D\) with scalar error at most \(\epsilon\),
\[
 \|\log B-QLQ^{\mathsf T}\|
    \le e/l+3\delta\|L\|+(1+\delta)\epsilon.             \tag{12}
\]
The last term uses \(\|Q\|^2\le1+\delta\) (the slightly sharper bound is not necessary but is used). Scalar logs are certified by reducing \(x\) by powers of 2 into \([1,2)\) and using
\[
 \log y=2\sum_{h\ge0}\frac{((y-1)/(y+1))^{2h+1}}{2h+1}.
\]
For \(y\in[1,2]\), all terms after the first 32 sum to less than \(3^{-64}\). The same expansion gives \(\log2\). In the concrete certificate the absolute power-of-two exponent is checked below 100, making the omitted tails far below the rounding precision \(10^{-12}\). Thus the total rational scalar error is at most \(10^{-12}\). The Frobenius residual of the average of the three logarithms is bounded by \(\sqrt m\) times the exact row-sum bound of the averaged approximation plus the three averaged errors (12). We use the slightly larger integer \(\lfloor\sqrt m\rfloor+1\) in the code.

At \(m=128\) the supplied script [6] checks the residual bound less than \(3.45\cdot10^{-5}\), and the candidate least eigenvalue is bounded between numbers whose floating displays are 2.227053639784066 and 2.22705364018276. Using the exact fractions in the code, (11), (5), \(e^{-\eta}\ge 1-\eta\), \(e^\eta\le(1-\eta)^{-1}\) for \(0\le\eta<1\), \(\pi^2<10\), and the convex tangent bound \((1+\delta)^{-2/3}\ge1-2\delta/3\), the resulting exact rational lower and upper bounds have floating displays 2.226750435860069 and 2.2271303069331556. The final comparison with the explicit rational endpoints 22265/10000 and 22275/10000 is made in exact arithmetic, not from the displays. This proves the interval claimed in Theorem B and gives a reproducible finite calculation with no reliance on the accuracy guarantee of the floating-point eigensolver or iteration beyond generating candidates that pass the exact checks.

## 6. Scope and closest source comparison

The Karcher mean properties used here are classical, directly credited above. The general GLT-symbol distribution theorem for structured Karcher means, Ferri–Loi–Serra-Capizzano–Tento [7], arXiv:2611.27335 (the November 2026 distribution result linked by MF-36), is adjacent but is not an extreme-eigenvalue statement of the type (3). Khan [1] directly gives the numerical observation, not the proved limiting coefficient. The targeted source and literature search found these and general computational Karcher methods, but no exact finite-section confinement theorem or relative quadratic enclosure for this example. The catalogue [2] as of December 30 lists MF-36 as open. The claim is the localization/exhaustion proof and effective low-spectrum result, not a first theorem on Karcher means, matrix localization, or spectral distributions. No statement is made here about factors with unbounded bandwidth, nonuniform ellipticity of the \(T_i\), an exact closed form of \(c\), or unrestricted high-index eigenvalues near the truncation boundary.

## References

[1] M. F. Khan, *GLT matrix-sequences and few emblematic applications*, arXiv:2511.06312 (2025), §§4.2.3 and 4.2.8.2, Table 4.2. https://arxiv.org/abs/2511.06312

[2] *Open Problems in Numerical Linear Algebra*, MF-36, “Does the rescaled lowest eigenvalue of a three-matrix Karcher mean converge?”, status checked December 30, 2026. https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-functions-and-stability/MF-36/README.md

[3] M. Pálfia, *Operator means of probability measures and generalized Karcher equations in the cone of positive definite operators*, arXiv:1601.06777, Theorems 6.4, 6.9, 6.13, Example 6.1. https://arxiv.org/abs/1601.06777

[4] R. Bhatia and J. Holbrook, *Riemannian geometry and matrix geometric means*, Linear Algebra Appl. 413 (2006), 594–618.

[5] K.-T. Sturm, *Probability measures on metric spaces of nonpositive curvature*, in Heat Kernels and Analysis on Manifolds, Graphs, and Metric Spaces, Contemp. Math. 338 (2003), 357–390.

[6] Companion verifier, \`KarcherEdgeCoefficientCertificate.py\`, included with this manuscript.

[7] S. Ferri, V. Loi, S. Serra-Capizzano and G. Tento, *Karcher means of structured matrices are asymptotically structured: a study via Schatten estimates for the additive Richardson iteration*, arXiv:2611.27335 (2026). https://arxiv.org/abs/2611.27335
