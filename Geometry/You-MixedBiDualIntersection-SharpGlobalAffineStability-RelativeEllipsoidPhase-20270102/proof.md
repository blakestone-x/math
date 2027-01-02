# Sharp common-affine stability of the mixed bi-dual intersection-body inequality

January 2, 2027. A quantitative companion to Renqing You, *Minkowski Problems for Mixed Centro-Section Integrals*, arXiv:2611.34157v1, Theorems 6.2 and 6.8. We prove sharp stability for every interior real index and every symmetric convex pair. The equality classification and affine invariance in You's paper are prior. Our new result gives optimal dimension-dependent deficit powers, through a coupled second variation with two distinct harmonic sectors and a compactness argument that prevents **relative** affine degeneration. We also obtain the complete sign and two-sided growth of the normalized ratio for ellipsoid pairs when the real index lies outside or inside the sharp isoperimetric range. No outside-range sharp inequality for arbitrary convex pairs is asserted.

## 1. Setup and statements

Let \(n\ge3\), \(2\le m<n\), and \(1<q<n\). Write \(B=B^n\) and \(\kappa_n=|B|\). All sphere and Grassmannian measures are probability measures. For continuous \(f\) on \(S^{n-1}\) let
\[
 Af(E)=\int_{S^{n-1}\cap E}f\,d\sigma_E,\qquad E\in G(n,m),
\]
and let \(A^*\) be the dual incidence average (averaging over \(m\)-planes containing the unit direction \(u\)). The incidence probability identity gives adjointness. Both operators preserve constants, positivity and averages; both act as contractions on \(L^r\) for \(1\le r\le\infty\), by Jensen. The normal operator is \(N=A^*A\).

For an origin-symmetric convex body \(K\) of positive volume, put \(K_0=(\kappa_n/|K|)^{1/n}K\). Write \(r_K=\rho_{K_0}\), where \(\rho_M(u)=\max\{t:tu\in M\}\). Use analogous notation for \(L\). Set
\[
 a=q-1,\quad b=n-q,\quad a+b=n-1,\quad p=\frac n{n-m}.
\]
In these variables the normalized output volume in You's Theorem 6.8 is exactly
\[
 \mathcal F_q(K,L)=
 \frac{|\mathbb I_{m,q}(K_0,L_0)|}{|\mathbb I_{m,q}(B,B)|}
 =\int_{S^{n-1}}\big[A^*((Ar_K^m)^a(Ar_L^m)^b)\big]^p\,d\sigma .
 \tag{1}
\]
Indeed \(A\rho_M^m=|M\cap E|_m/\kappa_m\) by polar integration in \(E\), while the dual Radon normalization in the defining radial identity (1.4) of You cancels exactly against the ball output. Formula (1) is defined for every real \(q\), since both bodies contain an origin ball and hence all the bases of real powers are uniformly positive.

The source's Theorem 6.2 gives simultaneous \(\mathrm{SL}(n)\) invariance of \(\mathcal F_q\) for all real \(q\). For \(1<q<n\) and \(m\ge2\), Theorem 6.8 gives \(\mathcal F_q\le1\), with equality precisely when \(K_0=L_0\) is a centered ellipsoid. Define the nonnegative deficit \(\delta=1-\mathcal F_q\), and the common-affine distance
\[
 d(K,L)=\inf_{T\in\mathrm{SL}(n)}
       \max\{\|\rho_{TK_0}-1\|_\infty,\|\rho_{TL_0}-1\|_\infty\}.
 \tag{2}
\]
The distance measures simultaneous radial proximity, not the separate Banach–Mazur distances of the two bodies.

**Theorem A (sharp deficit stability for convex pairs).** For each \(n,m,q\) in the displayed interior range there exist constants \(0<c<C<\infty\) such that every pair of origin-symmetric convex bodies of positive volume satisfies
\[
 c\min\{1,d(K,L)\}^{(n+3)/2}
 \le 1-\mathcal F_q(K,L)
 \le C\min\{1,d(K,L)\}^{2}.                              \tag{3}
\]
Each exponent is optimal, with smooth strictly convex examples in which \(L=B\). In particular near equality the common-affine distance is \(O(\delta^{2/(n+3)})\), and no larger power of \(\delta\) is possible.

There is also a sharper local Hilbert-space statement. Define the volume-normalized second-moment matrix
\[
 Q_L=\frac1{\kappa_n}\int_{L_0}xx^T\,dx,\qquad
 W_L=(\det Q_L)^{1/(2n)}Q_L^{-1/2}\in\mathrm{SL}(n).
 \tag{4}
\]
There is \(\delta_0>0\) depending only on the three parameters such that if \(\delta<\delta_0\) then the radial functions of \(W_LK_0,W_LL_0\) are uniformly close to 1. In this gauge, writing \(f=\rho_{W_LK_0}-1,\ g=\rho_{W_LL_0}-1\), we have
\[
 c(\|f\|_2^2+\|g\|_2^2)\le\delta\le C(\|f\|_2^2+\|g\|_2^2). \tag{5}
\]
The uniform proximity here can be made arbitrarily small by taking a sufficiently small threshold \(\delta_0\). Estimate (5) is genuinely coupled: it controls the relative deformation even in harmonic degree two, where common affine deformations have zero cost.

**Theorem B (complete real-index ellipsoid phase).** Let \(K,L\) be centered ellipsoids of positive volume, \(1\le m<n\), \(n\ge3\). Normalize their volumes and put them into simultaneous determinant-one coordinates so that \(L_0=B\) and \(K_0=e^HB\), where \(H\) is symmetric and \(\operatorname{tr}H=0\). Let \(s\) be the spread of its eigenvalues, \(s=\lambda_{\max}(H)-\lambda_{\min}(H)\). Then \(\mathcal F_q=1\) identically at \(q=1,n\), or at \(H=0\) for every real \(q\). For \(H\ne0\),
\[
 \mathcal F_q<1 \ (1<q<n),\qquad
 \mathcal F_q>1\ (q<1\text{ or }q>n).
 \tag{6}
\]
For each fixed \(q\notin\{1,n\}\) there are strictly positive constants \(c,C\) such that
\[
 c\min\{s^2,s\}\le|\log\mathcal F_q|\le C\min\{s^2,s\}.       \tag{7}
\]
The precise infinitesimal formula is
\[
 \log\mathcal F_q=
 \frac{nm(q-1)(q-n)}{(n+2)(n-1)^2}\operatorname{tr}(H^2)
       +O(\|H\|^3).                                      \tag{8}
\]
Consequently the infimum over normalized ellipsoid pairs at an interior index is zero (not attained), and the supremum is 1. At either outside range the infimum is 1 and the supremum is infinite. These conclusions prove in particular that the upper inequality of You's Theorem 6.8 cannot extend to a single additional real index, even when \(m\ge2\). The source already states outside failure for \(m=1\) in Remark 6.10; the extension to every section dimension and the quantitative phase are the assertions here about ellipsoids.

## 2. Second variation with uniform integrated remainder

For this section let \(a,b\) be any real numbers with \(a+b=n-1\); in particular the calculation also applies outside the isoperimetric range. Suppose the normalized radial functions of \(K_0,L_0\) are \(1+f,1+g\), with
\[
 \epsilon=\max(\|f\|_\infty,\|g\|_\infty)\le\epsilon_0,\qquad
 D=\|f\|_2^2+\|g\|_2^2,
\]
where \(\epsilon_0\) is a sufficiently small fixed constant. All subsequent implicit constants depend only on \(n,m,q\). These functions are even. Volume normalization gives \(\int(1+f)^n=\int(1+g)^n=1\). Taylor expansion, with pointwise cubic remainder bounded by \(C\epsilon f^2\), yields
\[
 \overline f=-\frac{n-1}{2}\|f\|_2^2+O(\epsilon\|f\|_2^2),
 \qquad
 \overline g=-\frac{n-1}{2}\|g\|_2^2+O(\epsilon\|g\|_2^2).
 \tag{9}
\]
Here and below the bars mean probability sphere averages.

Write \(X=Ar_K^m,\ Y=Ar_L^m\). Taylor expansion of the inner powers gives
\[
 X=1+mAf+\frac{m(m-1)}2 A(f^2)+R_f,\qquad
 |R_f|\le C\epsilon A(f^2),
\]
and similarly for \(Y\). Both \(X,Y\) are uniformly \(1+O(\epsilon)\). Further expand
\[
\begin{split}
 X^aY^b={}&1+mA(af+bg)
 +\frac{m(m-1)}2A(af^2+bg^2)\\
 &+\frac{m^2}2\left[(A(af+bg))^2-a(Af)^2-b(Ag)^2\right]+R,
 \tag{10}
\end{split}
\]
where \(|R|\le C\epsilon A(f^2+g^2)\). For clarity, the Hessian of \(x^ay^b\) at \((1,1)\) has entries \(a(a-1),ab,b(b-1)\), giving the quadratic expression in (10). Jensen bounds \((Af)^2\le A(f^2)\), and \(2|AfAg|\le A(f^2+g^2)\). In replacing quadratic terms involving \(X-1\) by those involving \(mAf\), note that \(X-1-mAf=O(Af^2)\) while both \(X-1\) and \(mAf\) are \(O(\epsilon)\). These observations also prove the claimed uniform remainder for real powers.

Apply \(A^*\), preserving positivity. The resulting function is \(1+mN(af+bg)+P+O(\epsilon N(f^2+g^2))\), where the notation for the error means the incidence averages \(A^*A=N\) applied to \(f^2+g^2\), and \(P\) is the \(A^*\) image of the quadratic terms in (10). In particular \(|P|\le CN(f^2+g^2)\) and the true deviation from 1 is uniformly \(O(\epsilon)\). Expanding its outer power \(p\) and integrating gives
\[
\begin{split}
 \mathcal F_q-1={}&
 -\frac{pm(n-m)}2\left(a\|f\|_2^2+b\|g\|_2^2\right)\\
 &+\frac{pm^2}2\left(\|A(af+bg)\|_2^2
                  -a\|Af\|_2^2-b\|Ag\|_2^2\right)\\
 &+\frac{p(p-1)m^2}2\|N(af+bg)\|_2^2+O(\epsilon D).
 \tag{11}
\end{split}
\]
Indeed the mean linear term is \(pm(a\bar f+b\bar g)\), whose contribution by (9), together with the \(pm(m-1)/2\) terms from (10), gives the first line. The outer quadratic uses \(mN(af+bg)\); the same pointwise replacement bound as above controls its integrated error by \(C\epsilon D\). All averages preserve integrals, including the error majorants. Thus (11) is uniform even for nonsmooth convex radial functions or arbitrarily high harmonic frequencies; no derivative norm of \(f,g\) occurs.

Define
\[
 h=\frac{af+bg}{n-1},\qquad z=f-g .
\]
For the interior range \(a,b>0\), this is an invertible linear change with constants depending only on the fixed \(q,n\), and
\[
 a\|f\|_2^2+b\|g\|_2^2
  =(n-1)\|h\|_2^2+\frac{ab}{n-1}\|z\|_2^2 ,
 \tag{12}
\]
likewise after applying \(A\). The algebra is valid for all real \(a,b\) as well. On the sphere, let \(P_\ell\) denote the orthogonal projection onto the harmonics of degree \(\ell\). Lin–Tang's normal-operator formula (arXiv:2611.23812v2, Lemma 3.1, Equation (3.1)) is
\[
 \lambda_{2j}=\frac{(1/2)_j((n-m)/2)_j}{(m/2)_j((n-1)/2)_j},
 \quad j\ge0,\qquad \lambda_2=\frac{n-m}{m(n-1)}.              \tag{13}
\]
The odd eigenvalues vanish. In particular for \(m\ge2\) all even eigenvalues are positive and strictly decreasing in degree. For \(m=1\), \(N\) is the identity on even functions, and (13) gives their eigenvalue 1. Since \(A^*A=N\), the quadratic squared-norm terms of (11) diagonalize in this basis.

For each even degree \(\ell\), the coefficient of \(\|P_\ell h\|_2^2\) in (11) is
\[
 \frac{pm(n-1)}2
 \left\{-(n-m)+m(n-2)\lambda_\ell
    +(p-1)m(n-1)\lambda_\ell^2\right\}.                      \tag{14}
\]
The coefficient of \(\|P_\ell z\|_2^2\) is
\[
 -\frac{pmab}{2(n-1)}
      \left\{(n-m)+m\lambda_\ell\right\}.                    \tag{15}
\]
To check the common sector directly, the difference of the inner squared terms in (11) is
\((n-1)(n-2)\|Ah\|_2^2-ab\|Az\|_2^2/(n-1)\).
The outer squared term uses \(af+bg=(n-1)h\), which gives the last part of (14). This also shows there is no cross term between the two sectors.

For \(m\ge2\), the expression in braces in (14) is strictly increasing in the nonnegative variable \(\lambda_\ell\), is zero at \(\lambda_2\) (use \(p-1=m/(n-m)\)), and is strictly negative with a uniform negative margin on every even \(\ell\ge4\), since \(\lambda_\ell\le\lambda_4<\lambda_2\). In the interior range all the coefficients (15) have a uniform negative margin, including degree two. The constant-mode squared norms from (9) are \(O(D^2)\); because \(D\le2\epsilon^2\), these can be absorbed by the \(O(\epsilon D)\) error. Odd modes do not occur.

We deduce constants \(c,C>0\) such that
\[
\begin{split}
 1-\mathcal F_q&\ge c\left(\|z\|_2^2+
                       \left\|\sum_{\ell\ge4}P_\ell h\right\|_2^2\right)
                    -C\epsilon D,\\
 |1-\mathcal F_q|&\le CD .
 \tag{16}
\end{split}
\]
The first line uses (14)–(15) only in the interior range and \(m\ge2\); the upper line is true for every real \(q\) and for \(m=1\) as well.

## 3. The common affine gauge

Suppose the positive-volume pair is normalized, \(r_K=1+f,\ r_L=1+g\), and the second-moment matrix of \(L_0\) is scalar. By sphere polar integration, for every traceless symmetric matrix \(S\),
\[
 \int_{S^{n-1}}(1+g)^{n+2}u^TSu\,d\sigma(u)=0 .
 \tag{17}
\]
The spherical integral of \(u^TSu\) alone is zero. Taylor expansion gives \((1+g)^{n+2}=1+(n+2)g+O(\epsilon |g|)\) uniformly. Pairing against each vector in an orthonormal basis of the finite-dimensional degree-two harmonic space (each is a restriction of a traceless quadratic form) yields
\[
 \|P_2 g\|_2\le C\epsilon\|g\|_2.
 \tag{18}
\]
Since \(h=g+a z/(n-1)\), this gives
\[
 \|P_2 h\|_2^2\le C\big(\|z\|_2^2+\epsilon^2D\big).
\]
By (9) the omitted \(P_0h\) similarly has squared norm \(O(D^2)\). Inverting the linear change (12), we conclude
\[
 D\le C\left(\|z\|_2^2+
          \left\|\sum_{\ell\ge4}P_\ell h\right\|_2^2\right)+C\epsilon^2D .
\]
Absorb this last term and then the remainder in (16) for sufficiently small \(\epsilon\). This proves (5) in the near-ball scalar-second-moment gauge, with constants uniform over all such bodies.

## 4. Compactness prevents relative degeneration

We now establish that the gauge assumption is automatically available near extremality. The only nontrivial compactness issue is that the distance in (2) is relative to *one common* affine map: separately normalizing \(K\) and \(L\) would not suffice.

The generalized Busemann section inequality in Gardner, Corollary 7.5 (also Lemma 6.4 of You), in probability normalization states
\[
 \|Af\|_n\le\|f\|_{n/m},\qquad f\ge0 .                         \tag{19}
\]
Initially take \(f\) positive continuous and represent it as a radial \(m\)-th power; polar integration yields this formula from the geometric inequality. Approximation extends it to nonnegative \(f\) in \(L^{n/m}\). By positivity the estimate extends to signed \(f\) using \(|Af|\le A|f|\). Duality gives
\[
 \|A^*G\|_p\le\|G\|_{n/(n-1)},\qquad p=n/(n-m).               \tag{20}
\]

Let \((K_j,L_j)\) be any sequence of normalized symmetric pairs with \(\mathcal F_q(K_j,L_j)\to1\). Apply a common determinant-one linear change to each pair that makes the John ellipsoid of \(L_j\) a Euclidean ball. By John's theorem, its radius lies in \([1/\sqrt n,1]\), hence
\[
 n^{-1/2}B\subset L_j\subset\sqrt n B.                        \tag{21}
\]
Use \(E_j\) for the centered John ellipsoid of \(K_j\). Its volume lies in \([n^{-n/2}\kappa_n,\kappa_n]\), and \(E_j\subset K_j\subset\sqrt n E_j\). Suppose, to derive a contradiction, that the ratio of its largest and smallest semiaxes is unbounded. Pass to a subsequence with that ratio tending to infinity and rotate the pair simultaneously so that \(E_j=\operatorname{diag}(t_{1j},\ldots,t_{nj})B\), where \(t_{1j}\le\cdots\le t_{nj}\). Condition (21) is unchanged. The sum of the logarithms of these axes is bounded, and their spread diverges. It follows that the product of the \(m\) shortest axes tends to zero. Here is an explicit verification: for each \(1\le r<n\) the ordered log axes \(x_i=\log t_i\) have gaps \(\Delta_r=x_{r+1}-x_r\ge0\). Subtract \((m/n)\sum_i x_i\) from \(\sum_{i\le m}x_i\). The result is
\[
 -\sum_{r=1}^{n-1}\left[\min(m,r)-\frac{mr}{n}\right]\Delta_r .
\]
Every bracket is strictly positive, and \(\sum_r\Delta_r\) is the spread.

For a fixed \(m\)-plane \(F\), choose an orthonormal matrix \(U\) whose columns span \(F\). Its section of \(E_j\) has normalized volume
\[
 s_j(F)=\frac{|E_j\cap F|_m}{\kappa_m}
 =\det(U^T\operatorname{diag}(t_{1j}^{-2},\ldots,t_{nj}^{-2})U)^{-1/2}.
\]
Cauchy–Binet bounds this by \(t_{1j}\cdots t_{mj}/|\det U_{[1,m]}|\) whenever that minor is nonzero. This occurs for Haar almost every \(F\): the determinant condition is a nonzero polynomial on a Gaussian matrix whose column space is Haar, and orthonormalization multiplies it by a nonzero determinant. Therefore \(s_j(F)\to0\) almost everywhere. Inequality (19) and the bounded volume of \(E_j\) show \(\|s_j\|_n\le C\). For each \(0<\gamma<n\), \(\int s_j^\gamma\to0\), by this almost everywhere convergence and uniform integrability. Explicitly split into the region \(s_j\le R\), where dominated convergence applies, and the tail whose integral is at most \(R^{\gamma-n}C^n\).

Now \(Ar_{K_j}^m\le n^{m/2}s_j\) and \(Ar_{L_j}^m\le n^{m/2}\) by inclusion. Both exponents \(a,b\) in (1) are positive. By (20),
\[
 \mathcal F_q(K_j,L_j)^{1/p}
 \le C\|A^*(s_j^a)\|_p
 \le C\left(\int_{G(n,m)}s_j^{a n/(n-1)}\,dF\right)^{(n-1)/n}.
 \tag{22}
\]
Because \(0<a<n-1\), the moment exponent is strictly between zero and \(n\), so the right side tends to zero. This contradicts near extremality.

Thus after the common John normalization, the axis ratios of \(E_j\) are bounded, and its bounded positive volume bounds all its axes above and below away from zero. This bounds both \(K_j,L_j\) between two fixed origin balls. Blaschke's selection theorem gives a common subsequence converging in Hausdorff distance to convex symmetric bodies with interior. In such a bounded sandwich, Hausdorff convergence implies uniform radial convergence: the support functions converge uniformly, and an additive Hausdorff error can be absorbed by multiplicative dilation of each body using the common inner ball. Formula (1), consisting of probability averages and positive continuous powers on a compact positive interval, is continuous under uniform radial convergence. Both limiting volumes remain \(\kappa_n\), and their limiting \(\mathcal F_q\) is 1. You's exact equality classification implies that both limits equal one centered ellipsoid.

The matrix \(Q_L\) in (4) is continuous under this convergence (for instance by radial polar integration). Applying its whitening \(W_L\) to both bodies sends the common limiting ellipsoid of volume \(\kappa_n\) to \(B\). Indeed for \(L=SB\) with \(\det S=1\), \(Q_L=SS^T/(n+2)\), and \(W_LS\) is orthogonal. Also if an initial common \(U\in\mathrm{SL}(n)\) was applied, the two whitening coordinates differ only by an orthogonal matrix: \(Q_{UL}=UQ_LU^T\), and \(W_{UL}U(W_L)^{-1}\) is orthogonal by direct multiplication. Thus the conclusion holds in the canonical gauge (4) of the original bodies. Since the sequential argument applies to *every* near-extremal sequence, there is a uniform deficit threshold for canonical-gauge uniform radial proximity of any prescribed size. In particular choose the threshold small enough for §3. This proves the full assertion (5).

## 5. Sharp passage to the common-affine distance

An elementary convexity estimate is useful here. Suppose an origin-symmetric convex body \(M\) has radial function \(1+f\) with \(\eta=\|f\|_\infty<1/4\). Its polar \(M^\circ\) is between \((1+\eta)^{-1}B\) and \((1-\eta)^{-1}B\), and \(h_{M^\circ}=1/\rho_M\) on the sphere. At any \(u\), a maximizing support point \(y\in M^\circ\) has \(y\cdot u=h_{M^\circ}(u)\ge(1+\eta)^{-1}\) while \(|y|\le(1-\eta)^{-1}\). Consequently its component tangent to the sphere at \(u\) is \(O(\sqrt{\eta})\). This implies
\[
 |h_{M^\circ}(u)-h_{M^\circ}(v)|
 \le C\left(\sqrt{\eta}\,\theta+\theta^2\right)
\]
for unit vectors at spherical distance \(\theta\): evaluate one support point at the other direction and use \(1-\cos\theta\le \theta^2/2\) in both directions. Subdivide a shortest great-circle arc into \(N\) equal pieces and let \(N\to\infty\); the squared-distance errors vanish. Thus \(h_{M^\circ}\), and therefore \(\rho_M\), are Lipschitz for geodesic distance with constant at most \(C\sqrt{\eta}\).

At a direction of maximal absolute deviation \(\eta>0\), \(|f|\) is at least \(\eta/2\) throughout a spherical cap of radius \(c\sqrt{\eta}\). The probability measure of such a cap is at least \(c_n\eta^{(n-1)/2}\), by geodesic polar integration. Therefore
\[
 \|f\|_2^2\ge c_n\eta^{(n+3)/2}.                             \tag{23}
\]
This holds also at \(\eta=0\). Apply (23) to the two whitened bodies in (5), recalling that \(d(K,L)\) is bounded above by the maximum of their deviations. It follows that \(\delta\ge c d^{(n+3)/2}\) for all sufficiently small \(\delta\). At larger \(\delta\) the global truncated lower bound follows by replacing \(c\) by \(\min(c,\delta_0)\). For the upper bound, choose any nearly minimizing common map in (2) and use the uniform upper expansion (16) whenever \(d\) is sufficiently small. In particular by letting the distance of the chosen map to the infimum tend to zero, \(\delta\le Cd^2\). Outside a fixed small distance the upper truncated bound follows from \(\delta\le1\). This proves (3).

We next check sharpness of both exponents for smooth symmetric bodies. We use \(L=B\). For such pairs, if \(K\) already has normalized volume and \(\eta_K=\|\rho_K-1\|_\infty\) is small, then
\[
 c\eta_K\le d(K,B)\le\eta_K.                               \tag{24}
\]
For a common linear map giving maximum deviation at most \(t<1/4\), the closeness of \(TB\) to \(B\) means all singular values of \(T\) lie in \([1-t,1+t]\). Applying \(T^{-1}\) to \((1-t)B\subset TK\subset(1+t)B\) gives \((1-t)/(1+t)B\subset K\subset(1+t)/(1-t)B\), whence \(\eta_K\le Ct\). If the common map gives \(t\ge1/4\) this lower comparison is trivial after reducing \(c\), and the upper comparison follows from \(T=I\). Taking the infimum proves (24).

For the lower-bound exponent of (3), fix a nonnegative \(C^\infty\) bump \(\xi\) on \(\mathbb R^{n-1}\) supported in the Euclidean unit ball, identically one near zero and radially symmetric. On the sphere use a fixed pair of opposite unit vectors \(v,-v\) and their exponential coordinate neighborhoods. For a small parameter \(\eta>0\), construct an even function \(\xi_\eta\) by inserting \(\xi(\exp_v^{-1}(u)/\sqrt{\eta})\) and its antipodal copy in the two caps and zero elsewhere. Then \(0\le\xi_\eta\le1\), \(\xi_\eta(v)=1\), and its spherical Hessian is bounded in norm by \(C/\eta\). For a fixed sufficiently small constant \(c_0>0\) the function
\[
 H_\eta(u)=1+c_0\eta\,\xi_\eta(u)
\]
is a smooth support function with everywhere positive radius matrix \(\nabla_S^2H_\eta+H_\eta I\). This follows from the Hessian bound and the fact that the unperturbed matrix is \(I\). Its homogeneous extension is convex, and therefore it defines a symmetric convex body \(M_\eta\) with smooth positively curved boundary; the inverse Gauss map is \(u\mapsto H_\eta u+\nabla_SH_\eta\).

We have \(B\subset M_\eta\subset(1+c_0\eta)B\). Outside the two caps, \(H_\eta=1\), so \(\rho_{M_\eta}(u)\le h_{M_\eta}(u)=1\) there, and the inner inclusion forces equality. At the cap centers \(\nabla_SH_\eta=0\), and the inverse Gauss map gives \(\rho_{M_\eta}(v)=1+c_0\eta\). Polar volume integration now shows
\[
 |M_\eta|/\kappa_n=1+O(\eta^{(n+1)/2}).
\]
Normalize \(K_\eta=(\kappa_n/|M_\eta|)^{1/n}M_\eta\). Its radial max deviation is comparable to \(\eta\), and
\[
 \|\rho_{K_\eta}-1\|_2^2
 \le C\left(\eta^2\eta^{(n-1)/2}+\eta^{n+1}\right)
 \le C\eta^{(n+3)/2}.
\]
The \(L=B\) gauge is already scalar, and (16) or (5) gives \(\delta(K_\eta,B)\le C\eta^{(n+3)/2}\). Together with (24) and (3) this proves exact order \(\eta^{(n+3)/2}\) and optimality of the lower-bound exponent.

For the upper-bound exponent, one can instead take the normalized centered ellipsoid \(K_\eta=e^{\eta S}B\), where \(S\ne0\) is any fixed real symmetric traceless matrix. Its determinant is one, and the radial function is
\[
 \rho_{K_\eta}(u)=(u^Te^{-2\eta S}u)^{-1/2}
      =1+\eta u^TSu+O(\eta^2)
\]
uniformly. Thus its uniform deviation is comparable to \(\eta\) and its squared \(L^2\) deviation comparable to \(\eta^2\). Apply (5) with \(L=B\) and (24): \(\delta\asymp d^2\). This proves sharpness of the second exponent. All witness bodies used are smooth with strictly positive curvature.

## 6. The exact ellipsoid phase

For this section \(1\le m<n\). In simultaneous determinant-one coordinates one can always take \(L_0=B\), since \(L_0=SB\) for a positive definite \(S\) of determinant 1. Then \(S^{-1}K_0\) is an ellipsoid of the form \(e^HB\) with \(H\) symmetric traceless, using its positive definite shape matrix. Set \(X= A\rho_{e^HB}^m>0\), a continuous Grassmannian function. Equation (1) becomes
\[
 \mathcal F_q=\int [A^*X^{q-1}]^p\,d\sigma.                   \tag{25}
\]
For any real \(t_1,t_2\) and \(0<\theta<1\), Hölder in the conditional probability defining \(A^*\) bounds
\[
 A^*X^{\theta t_1+(1-\theta)t_2}
       \le (A^*X^{t_1})^\theta(A^*X^{t_2})^{1-\theta}.
\]
After raising to \(p\), Hölder in outer sphere probability shows that \(q\mapsto\log\mathcal F_q\) is convex on the entire real line. At \(q=1,n\), the exact volume identity and ellipsoid equality in You's Theorem 6.8 (Theorem 6.7 when \(m=1\)) give \(\mathcal F_q=1\). At all strictly interior indices, its equality classification says the ratio is strictly below 1 unless \(H=0\), since equal-volume ellipsoids can be dilates only if they coincide. Convexity then implies the strict reversed sign outside: for \(q<1\), express 1 as a strict convex combination of \(q\) and any fixed interior \(q_*\), use \(\log\mathcal F_1=0\) and \(\log\mathcal F_{q_*}<0\); the case \(q>n\) is the same using \(n\). This proves (6) without any need to classify all conditional Hölder equality cases.

To compute the infinitesimal coefficient, if \(H\) is small the radial deviation of \(e^HB\) is \(f(u)=u^THu+O(\|H\|^2)\) uniformly, \(g=0\), and the first-order term \(u^THu\) is in degree two. The exact trace-zero fourth moments give
\[
 \int_{S^{n-1}}(u^THu)^2\,d\sigma(u)
       =\frac{2\operatorname{tr}(H^2)}{n(n+2)} .
\]
In (11)–(15), all other degrees contribute at most \(O(\|H\|^3)\) including the integrated Taylor error. The common degree-two coefficient (14) vanishes identically for every \(m\), and \(z=f\). Substituting \(\lambda_2=(n-m)/(m(n-1))\) into (15) produces
\[
 -\frac{pmab}{2(n-1)}
       ((n-m)+m\lambda_2)\frac{2\operatorname{tr}(H^2)}{n(n+2)}
 =-\frac{nmab}{(n+2)(n-1)^2}\operatorname{tr}(H^2).
\]
This equals the leading term of (8), since \(ab=(q-1)(n-q)\). Replacing \(\mathcal F_q-1\) by \(\log\mathcal F_q\) changes only order \(O(\|H\|^4)\). The trace-zero matrix norm and eigenvalue spread \(s\) are comparable in fixed dimension. Thus (7) holds when \(s\) is sufficiently small.

We next bound the ratio far from identity. Let the positive axes of \(e^HB\) be \(t_1\le\cdots\le t_n\) with \(\prod t_i=1\); use \(\Delta_j=\log(t_{j+1}/t_j)\), so \(s=\sum_j\Delta_j\). Define \(J_\gamma=\int X^\gamma\) on Grassmannian probability. Jensen in the outer sphere variable (whose incident average has mean \(\int X^{q-1}\)) and (20) yield for any real \(q\)
\[
 J_{q-1}\le\mathcal F_q^{1/p}
     \le J_{(q-1)n/(n-1)}^{(n-1)/n}.                       \tag{26}
\]
These bounds do not require \(q-1\) to be positive.

For \(1<q<n\), both moment indices in (26) belong to \((0,n)\). Use the exact positive-moment theorem of the separate ellipsoid section manuscript (pinned below). In its notation, for \(0<\gamma<n\),
\[
 J_\gamma\asymp t_n^{m\gamma}
       \prod_{j=1}^{n-1}(t_j/t_{j+1})^{g_j(m,\gamma)}
       \prod_{j\in\mathcal T(m,\gamma)}(1+\Delta_j),
\]
and \(g_j(m,\gamma)>m\gamma j/n\) for every proper \(j\). Since \(\log t_n=\sum_j j\Delta_j/n\), there are constants \(c,C>0\), depending only on the indicated moment, such that
\[
  -Cs-C\le\log J_\gamma
      \le -cs+C\log(1+s)+C .                              \tag{27}
\]
Indeed the negative coefficients on all gaps are bounded between two strictly negative constants, and the number of logarithmic factors is at most \(n-1\). Combining with (26) gives
\(c's\le-\log\mathcal F_q\le C's\)
for all sufficiently large \(s\).

For \(q<1\), both moment indices in (26) are negative. An elementary Cauchy–Binet argument suffices at every negative real index, and does not require the positive-moment theorem. For \(u>0\) and \(m\)-frame \(U\), the determinant compression in the section formula is a sum of products \(\prod_{i\in I}t_i^{-2}\) times the squared minors of \(U\). These squared minors sum to one. The largest product is \((t_1\cdots t_m)^{-2}\). Thus
\[
 c_{n,m,u}(t_1\cdots t_m)^{-u}
 \le J_{-u}=\int \det(U^T e^{-2H}U)^{u/2}\,dF
 \le (t_1\cdots t_m)^{-u},
\]
where the lower constant is the strictly positive integral of the \(u\)-th power of the absolute minor on the first \(m\) rows. The ordered logarithmic-gap identity in §4 now gives
\(c s-C\le\log J_{-u}\le C s\).
With (26) it follows that \(c's\le\log\mathcal F_q\le C's\) for sufficiently large \(s\).

For \(q>n\), the exact identity \(\mathcal F_q(K,L)=\mathcal F_{n+1-q}(L,K)\) follows from swapping the two section powers in (1). The substituted index is below 1. Simultaneous determinant-one normalization of the swapped ellipsoid pair replaces \(H\) by \(-H\), with the same spread, so the preceding estimates apply.

Between the sufficiently small and large regimes, the traceless matrices \(H\) with spread in a fixed closed positive bounded interval form a compact set, and \(\log\mathcal F_q\) is continuous there and has strict sign by (6). This yields (7) on the remaining annulus. Taking \(H=tS\) for a fixed nonzero symmetric traceless \(S\) and \(t\to\infty\) gives the assertions about infima and suprema and completes the proof.

## Sources and scope

* Renqing You, *Minkowski Problems for Mixed Centro-Section Integrals*, [arXiv:2611.34157v1](https://arxiv.org/html/2611.34157v1), 25 November 2026; especially radial definition (1.4), Theorems 6.2, 6.7, 6.8, Lemma 6.4, and Remark 6.10. The normalized inequality, affine invariance, and qualitative equality cases in their full original star-body scope are prior; the present paper does not claim them as new. The original sharp-range failure explicitly stated in Remark 6.10 for \(m=1\) is credited.
* Youjiang Lin and Zhongwen Tang, *Fixed and periodic shapes of bi-dual intersection operators with integer indices*, [arXiv:2611.23812v2](https://arxiv.org/html/2611.23812v2), 15 December 2026, Lemma 3.1, Equations (3.1) and (3.3), exact probability normal-operator spectrum. No nonlinear convergence theorem is used in our proof. The mixed indices here are real.
* R. J. Gardner, *The dual Brunn–Minkowski theory for bounded Borel sets: dual affine quermassintegrals and inequalities*, Advances in Mathematics 216 (2007), 358–386, Corollary 7.5. The probability section \(L^{n/m}\to L^n\) estimate and its adjoint are prior. The original paper's Corollary 7.5 has also been verified from the author's primary preprint, p. 23.
* *Optimal ellipsoid centro-section moments for every order and index: anisotropic powers, logarithmic thresholds, and the even Minkowski problem*, [immutable proof](https://github.com/blakestone-x/math/tree/9270f38053a2ec6e161b20b4f0877a13cd570a80/Geometry/CaiLengWuXi-CentroSectionEllipsoid-OptimalAllRealAnisotropicEstimates-SharpVariationalMassThresholds-20270102), Theorems 1 and 2. Only the large-spread positive ellipsoid stability in §6 uses this exact power/logarithmic estimate; the global convex-pair compactness argument in §4 is independent of it.
* John's ellipsoid theorem, Blaschke compactness, spherical harmonic orthogonality, the standard positive support-radius matrix criterion, and polar volume formulas are classical geometric tools used in their usual finite-dimensional forms.

Theorem A concerns arbitrary origin-symmetric convex bodies and every strictly interior real index \(1<q<n\) with section dimension \(m\ge2\); it does not assert global stability for arbitrary nonconvex star bodies, for a metric still involving the inactive body at an endpoint, or outside the sharp isoperimetric range. Theorem B concerns centered ellipsoid pairs only, with \(1\le m<n\), for all real indices. Neither theorem asserts a sharp outside-range lower bound over arbitrary nonellipsoidal convex pairs. The stability constants for interior indices may depend on the fixed exponent \(q\) as well as on \(n,m\).

Current-source and internal verification: the exact source Theorems 6.2, 6.7 and 6.8, Lemma 6.4 and Remark 6.10 were directly checked, including their original equality and outside-range (m=1) scope. The Lin–Tang probability spectrum was checked from v2 Lemma 3.1 and the full positive ellipsoid parent is pinned above. Current canonical broad alias screening passed. Focused direct current search and live WRS/AIRR screening at 08:05–08:12 UTC on January 2, 2027 (14,045 and 5,366 records respectively) found no exact matching common-affine mixed-pair stability or all-section-dimensional quantitative relative-ellipsoid real-index phase. Four independent mathematical cold reconstructions (director and three reviewers) found no mathematical gap in the 31,236-byte core, including the uniform coupled harmonic Hessian, relative John-ellipsoid compactness, optimal cap witness, and exact ellipsoid phase. These are internal proof checks, not external peer review or a machine-checked proof.
