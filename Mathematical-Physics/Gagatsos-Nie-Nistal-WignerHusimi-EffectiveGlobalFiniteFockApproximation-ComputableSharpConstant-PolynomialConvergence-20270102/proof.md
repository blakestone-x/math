# Effective finite-Fock approximation of the sharp one-mode Wigner–Husimi constant

**Status:** complete quantitative theorem, final current screening and three independent cold audits complete. The earlier attainment and strong compactness theorem of Nie is expressly credited, not claimed here as new. This paper does not establish the still-conjectured value of the constant.

## Abstract

For Gagatsos's conjectured sharp one-mode Wigner–Husimi inequality, let \(R_*\) denote the unknown optimal factor and \(R_K\) the maximum on the span of the first \(K+1\) Fock states. The earlier theorem of Zirun Nie establishes actual attainment and strong compactness modulo displacements for normalized pure maximizing sequences, using phase-space localization and the strict far-interference coefficient \(2\sqrt2/\pi<1\). We develop that mechanism in a quantitatively different direction: we prove an explicit **global upper error bound** for \(R_*\) in terms of \(R_K\), yielding in particular \(0\le R_*-R_K=O(K^{-1/6})\) and computability of the unrestricted sharp factor. The new ingredient is a two-scale grouping of coherent synthesis packets with randomized coarse boundaries, so that near interference is retained within the finite-cutoff self terms and far interference can be paid for with Nie's strict coefficient. Uniform coherent-state Fock tails then control all coarse packets simultaneously, including packets whose coefficients cancel. No conjectured value or improved numerical factor is asserted.

## 1. Normalization and main statements

Work on \(L^2(\mathbb R)\) with \([\hat x,\hat p]=i\). Our inner product is conjugate-linear in the first argument. Put \(g(x)=\pi^{-1/4}e^{-x^2/2}\). For \(z=(q,p)\in\mathbb R^2\), write
\[
 (\pi(z)f)(x)=e^{ip(x-q/2)}f(x-q),\qquad
 V f(z)=\langle\pi(z)g,f\rangle,\qquad dm(z)=\frac{dq\,dp}{2\pi}.
\]
The Weyl phase in \(\pi(z)\) is fixed only for convenience. The Gaussian norm is
\[
 N(f)=\int_{\mathbb R^2}|V f(z)|\,dm(z).
\]
Its finite-norm domain \(\mathcal M=\{f\in L^2:N(f)<\infty\}\) is the Feichtinger algebra with this specified window and norm. We verify the few basic facts about it used below.

For two wavefunctions define
\[
 W(f,h)(x,p)=\frac1\pi\int_{\mathbb R}
                    f(x+y)\overline{h(x-y)}e^{-2ipy}\,dy,\qquad W_f=W(f,f).
\]
The \(L^1\)-norm of \(W\) always uses ordinary Lebesgue measure \(dx\,dp\). In particular \(\int W_f=\|f\|_2^2\). For a unit wavefunction the Husimi probability density is \(Q_f=(2\pi)^{-1}|V f|^2\), and
\[
          \frac1{8\pi}\left(\int\sqrt{Q_f}\,dx\,dp\right)^2
                           =\frac14N(f)^2.                                \tag{1}
\]
Thus the sharp multiplicative constant in Gagatsos's conjecture is
\[
 R_*=\sup_{0\ne f\in\mathcal M}R(f),\qquad
 R(f)=\frac{4\|W_f\|_1}{N(f)^2}.                                            \tag{2}
\]
The ratio is homogeneous under nonzero scalar multiplication, and invariant under phase-space displacements \(\pi(z)\). The vacuum has \(N(g)=2\) and \(\|W_g\|_1=1\), so \(R_*\ge1\). The known bilinear bound gives \(R_*\le\sqrt2\); we reproduce that bound with attribution in §2. The conjecture asks for \(R_*=1\), with only coherent states attaining it among unit wavefunctions.

Let \(h_j\) be normalized number states, indexed by \(j\ge0\), with \(h_0=g\), and put \(E_K=\operatorname{span}\{h_0,\ldots,h_K\}\). Define the finite-dimensional maximum
\[
 R_K=\max_{0\ne f\in E_K}R(f).
\]
It is well defined by continuity and compactness of the unit sphere, and \(1\le R_K\le R_*\le\sqrt2\).

**Theorem 1.** Fix real parameters \(R\ge1\), \(M\ge1\), and integer \(J\ge1\), and set
\[
 S=2R(J+2),\qquad
 \tau_K(S)=2\sum_{j>K}\frac{S^j}{\sqrt{j!}}.
\]
Whenever \(\tau_K(S)\le1\), one has the effective bound
\[
 R_K\le R_*\le
 R_K(1+12/R)^2+
       \frac{32(1+R)}{M}+
       \frac{12M}{RJ}+16\tau_K(S).                                        \tag{3}
\]
For example, if \(K+2\ge4S^2\), then
\[
                  \tau_K(S)\le\frac{4S^{K+1}}{\sqrt{(K+1)!}}.             \tag{4}
\]
Consequently \(R_*\) is a computable real number. In particular the unrestricted sharp constant can be bracketed to any prescribed positive accuracy by a certified finite-dimensional optimization. This does not make the equality \(R_*=1\) decidable merely by numerical approximation, and we do not assert that equality.

**Corollary.** For every integer \(K\ge1\), \(0\le R_*-R_K\le2500K^{-1/6}\). The numerical constants are deliberately coarse; the new conclusion is an explicit global modulus, not a competitive computed numerical bound.

The proof uses the strict interference penalty and localization framework of Nie's earlier compactness theorem, with new two-scale grouping and a quantitative uniform Fock cutoff. We supply the needed estimates in the specified normalization for clarity and to give explicit constants.

## 2. Preliminary Gaussian and cross-Wigner identities

The resolution of identity for the Gaussian window gives
\[
 V^*F=\int F(z)\pi(z)g\,dm(z),\qquad V^*V=I,\qquad
 \|V f\|_{L^2(dm)}=\|f\|_2.                                                 \tag{5}
\]
The last two statements also follow directly by Plancherel in \(p\), then integrating \(q\) and using \(\|g\|_2=1\). For integrable \(F\), the integral in (5) exists as a Bochner integral in \(L^2\), since every atom has norm one. A direct Gaussian integral gives
\[
 |\langle \pi(z)g,\pi(w)g\rangle|=e^{-|z-w|^2/4},\quad
 N(\pi(w)g)=2.
\]
Consequently \(N(V^*F)\le2\|F\|_{L^1(dm)}\) by Tonelli and the triangle inequality. In particular \(\|f\|_2\le N(f)\) by (5). This proves completeness of \(\mathcal M\) in \(N\): if \(f_j\) is Cauchy in \(N\), it converges in \(L^2\) to some \(f\), while \(V f_j\) converges in \(L^1\) to a function necessarily equal a.e. to \(V f\), by the \(L^2\) convergence (or the pointwise bound by \(\|f_j-f\|_2\)). Also \(V^*F\) is a Bochner integral in \(\mathcal M\): the Gaussian atoms depend continuously on \(z\) in \(N\), by dominated convergence of their explicitly displaced Gaussian transforms, and are uniformly bounded in \(N\).

Let \(\mathcal P=VV^*\) be the Gaussian reproducing projector. Its integral kernel \(K(z,w)=\langle\pi(z)g,\pi(w)g\rangle\) has the above Gaussian absolute value. If \(F=Vf\), then \(\mathcal P F=F\). This will be the only localization identity used.

We use the bilinear cross-Wigner bound
\[
             \|W(f,h)\|_1\le\frac{\sqrt2}{4}N(f)N(h),
             \qquad f,h\in\mathcal M.                                     \tag{6}
\]
This is the one-mode sharp pair inequality in the earlier work of Wang (November 27 2026, working note) and Nistal (December 4 2026). For clarity, here is a derivation using the already established Lieb–Solovej Wehrl bound.

It suffices by homogeneity to treat unit wavefunctions. Take the beam-splitter state
\(H(u,v)=f((u+v)/\sqrt2)h((u-v)/\sqrt2)\), and let \(\sigma\) be its reduced state in the sum coordinate \(u\). The exact Wigner marginal and Moyal identities give
\[
                  W_\sigma(\sqrt2 r)=\pi |W(f,h)(r)|^2.                   \tag{7}
\]
Indeed the beam-splitter covariance and marginal identity show
\(W_\sigma(\sqrt2 r)=2\int W_f(w)W_h(2r-w)\,dw\). By the Moyal identity, the squared modulus of the displaced-parity overlap \(\pi W(f,h)(r)\) is \(2\pi\int W_f(w)W_h(2r-w)\,dw\). This proves (7) in the specified convention; both convolution and squared cross-Wigner expression are well defined for \(L^2\) wavefunctions by Moyal and Cauchy–Schwarz. These identities can first be obtained by the defining Fourier integral for Schwartz functions and extended using \(L^2\) convergence of Wigner transforms and \(L^1\) convergence of their squared moduli. In particular \(W_\sigma\ge0\) with integral one.

The Husimi density \(Q_\sigma=W_\sigma*W_g\), with \(W_g=\pi^{-1}e^{-|r|^2}\) a probability density. Jensen's inequality for the square root, integrated by Tonelli, gives
\[
              2\sqrt\pi\,\|W(f,h)\|_1
                  =\int\sqrt{W_\sigma}\le\int\sqrt{Q_\sigma}.
\]
For a coherent-state slice \(H_r=(\langle r|\otimes I)H\), its Hilbert norm equals \(\sqrt{\langle r|\sigma|r\rangle}\), and the one-mode Lieb–Solovej bound gives \(N(H_r)\ge2\|H_r\|_2\) (including the zero vector and infinite-norm cases). Integrating in \(dm(r)\), then using the passive beam-splitter change of coherent labels, gives
\[
 2\int\|H_r\|_2\,dm(r)\le \iint| \langle r,s|H\rangle |\,dm(r)dm(s)
                        =N(f)N(h).
\]
The equality follows because a balanced passive beam splitter is a unit-Jacobian orthogonal rotation of the coherent-state labels and preserves the vacuum. Thus
\(\int\sqrt{Q_\sigma}=\sqrt{2\pi}\int\|H_r\|_2 dm(r)\le\sqrt{2\pi}N(f)N(h)/2\), proving (6). All inequalities allow infinity until this last finite bound. This is a rederivation of the explicitly credited antecedent, not a novelty claim.

By sesquilinearity (6) implies, for all \(f,h\in\mathcal M\),
\[
          4\|W_f-W_h\|_1\le\sqrt2\,[N(f)+N(h)]N(f-h).                     \tag{8}
\]
In particular \(R\) is continuous at every nonzero \(\mathcal M\) element.

For later use we record the displaced cross-Wigner formula, obtained by substituting the definition of \(\pi\) in the integral:
\[
 W(\pi(u)a,\pi(v)b)(r)
 =e^{i\theta(u,v)+i\sigma(u-v,r)}
          W(a,b)\!\left(r-\frac{u+v}{2}\right),                            \tag{9}
\]
where \(\theta(u,v)\) is a real constant and \(\sigma\) is a choice of standard nondegenerate symplectic form (the sign has no effect below). The real linear phase \(r\mapsto\sigma(u-v,r)\) has Euclidean frequency magnitude \(|u-v|\). Also
\[
 |W(\pi(u)g,\pi(v)g)(r)|
             =\pi^{-1}e^{-|r-(u+v)/2|^2}.
\]
Differentiating this Gaussian-envelope formula, including the linear phase in (9), yields
\[
 \|\nabla W(\pi(u)g,\pi(v)g)\|_1
                 \le \sqrt\pi+|u-v|\le2+|u-v|.                            \tag{10}
\]
Indeed the \(L^1\)-integral of the gradient magnitude of the centered normalized two-dimensional Gaussian \(\pi^{-1}e^{-|r|^2}\) is \(\sqrt\pi\). Hence the cross Wigner transform of any two coherent synthesis packets made with total coefficient masses \(a,b\) and supported in a common radius-\(\ell\) phase-space ball has \(W^{1,1}\) derivative norm at most \((2+2\ell)ab\). To justify the last statement, express it as the absolutely convergent double Bochner integral of the atom cross-Wigners: both their \(L^1\) norms and their first weak derivative \(L^1\) norms are uniformly bounded by (9)–(10), and the identification with the cross-Wigner transform follows from sesquilinearity, approximation by simple functions, and \(L^2\) Moyal continuity. Complex coefficient phases cause no change to these bounds.

## 3. Uniform loss in oscillatory real interference

The following estimate is the central strict gain.

**Lemma 3.** For any complex \(H\in W^{1,1}(\mathbb R^2)\), any real \(\theta\), and any nonzero frequency \(\xi\in\mathbb R^2\),
\[
 \|\operatorname{Re}(e^{i(\xi\cdot r+\theta)}H(r))\|_1
 \le\frac2\pi\|H\|_1+\frac3{\pi|\xi|}\|\nabla H\|_1.                       \tag{11}
\]

**Proof.** The absolutely convergent Fourier expansion
\[
 |\cos t|=\frac2\pi+\frac4\pi\sum_{m\ge1}
            \frac{(-1)^{m+1}}{4m^2-1}\cos(2mt)
\]
follows by integrating its even \(\pi\)-periodic function against cosines (the coefficient sum converges absolutely). For a complex number \(z\) let \(A_m(z)=|z|(z/|z|)^{2m}\) when \(z\ne0\) and \(A_m(0)=0\). This is globally Lipschitz on \(\mathbb C\): in radial and angular directions away from zero, the operator norm of its derivative is at most \(1+2m\), and applying this bound along any straight segment, splitting at zero if necessary, gives the asserted global bound. The chain rule for Lipschitz compositions of Sobolev functions gives \(A_m(H)\in W^{1,1}\) and \(\|\nabla A_m(H)\|_1\le(1+2m)\|\nabla H\|_1\). This also follows by smoothing and using the a.e. derivative estimate; at zeros the chain rule is interpreted in the weak Sobolev sense.

The \(m\)-th oscillatory integral after multiplying the Fourier expansion by \(|H|\) is the real part of \(e^{i2m\theta}\int e^{i2m\xi\cdot r}A_m(H(r))\,dr\). Integrating by parts in the unit direction \(\xi/|\xi|\), justified for \(W^{1,1}\) by approximation or cutoff, its modulus is at most
\[
          \frac{1+2m}{2m|\xi|}\|\nabla H\|_1
                       \le\frac{3}{2|\xi|}\|\nabla H\|_1.
\]
The absolute sum of the nonconstant Fourier coefficients is
\((4/\pi)\sum_{m\ge1}(4m^2-1)^{-1}=2/\pi\), by telescoping. This proves (11). QED.

In particular set
\[
                            c_*=\frac{2\sqrt2}{\pi}<1.                    \tag{12}
\]
If \(f_i=\pi(z_i)a_i'\) and \(f_j=\pi(z_j)a_j'\) are two synthesis packets with their translated-back coherent atoms supported within radius \(\ell\) of zero, and with total coefficient masses \(a_i,a_j\), then \(W(f_j,f_i)=\overline{W(f_i,f_j)}\). Equations (6), (9), (10), and (11), followed by multiplication by four, show that whenever \(|z_i-z_j|\ge M>0\),
\[
 4\|W(f_i,f_j)+W(f_j,f_i)\|_1
 \le 2c_*\,N(f_i)N(f_j)
       +\frac{24(2+2\ell)}{\pi M}\,a_i a_j.                              \tag{13}
\]
For any pair, irrespective of separation, the raw bound (6) gives
\[
 4\|W(f_i,f_j)+W(f_j,f_i)\|_1\le2\sqrt2\,N(f_i)N(f_j).                    \tag{14}
\]
The synthesis coefficient masses, rather than the packet \(N\)-norms, appear in the error in (13). This distinction is essential: a small packet norm can result from cancellation of a much larger coefficient mass, and we make no unjustified relative-error estimate.

## 4. An almost norm-preserving phase-space partition

For \(R\ge1\), let \(\phi(t)=\max(1-|t|,0)\). For \(i=(i_1,i_2)\in\mathbb Z^2\) define
\[
 \chi_i(z)=\phi(z_1/R-i_1)\phi(z_2/R-i_2),\qquad z_i=Ri.
\]
They are nonnegative and sum identically to one. Each support lies inside the radius \(\sqrt2R\) ball around \(z_i\). Furthermore
\[
 \sum_i|\chi_i(z)-\chi_i(w)|
 \le\frac{2}{R}(|z_1-w_1|+|z_2-w_2|)
 \le\frac{2\sqrt2}{R}|z-w|.                                                \tag{15}
\]
For the one-dimensional tent partition, the \(\ell^1\)-norm of the derivative vector away from integer points is two per unit length, giving the first-dimensional bound by integrating along a segment. The tensor product bound follows by subtracting one coordinate at a time and summing the nonnegative partition in the other coordinate.

Normalize henceforth \(N(f)=1\), and put \(F=Vf\), \(a_i=\int \chi_i |F|\,dm\), \(f_i=V^*(\chi_iF)\), \(n_i=N(f_i)\). Then
\[
 \sum_i a_i=1,\qquad f=\sum_i f_i\text{ in }\mathcal M,\qquad
 n_i\le2a_i,\qquad \sum_i n_i\le 1+12/R.                                  \tag{16}
\]
Here the first claims follow by the partition and (5) with absolute convergence in \(\mathcal M\). For the improved last bound use
\[
 V f_i-\chi_i F=\mathcal P(\chi_i F)-\chi_i\mathcal P F.
\]
The integral kernel of this commutator is \(K(z,w)(\chi_i(w)-\chi_i(z))\). Summing its \(L^1\) bounds, (15) and Tonelli give
\[
 \sum_i\|V f_i-\chi_i F\|_{L^1(dm)}
 \le\frac{2\sqrt2}{R}\int |F(w)|\,dm(w)
       \int |u|e^{-|u|^2/4}\,dm(u)
 =\frac{4\sqrt{2\pi}}{R}<\frac{12}{R}.                                   \tag{17}
\]
The radial integral equals \(2\sqrt\pi\). Since \(\|\chi_i F\|_1=a_i\), (16) follows. In fact for any subset \(I\) of indices,
\[
                   \sum_{i\in I}n_i\le\sum_{i\in I}a_i+12/R.             \tag{18}
\]

After translating \(f_i\) back by \(z_i\), its synthesis atoms lie within radius \(\ell=\sqrt2R\) of zero, and the coefficient mass remains \(a_i\), because the phase from Weyl multiplication has modulus one. Thus (13) gives the explicit error bound
\[
 4\|W(f_i,f_j)+W(f_j,f_i)\|_1
 \le 2c_*n_i n_j+\frac{32(1+R)}{M}a_i a_j,\qquad |z_i-z_j|\ge M.          \tag{19}
\]
The constant is valid since \(24(2+2\sqrt2R)/\pi\le32(1+R)\). The bound (14) applies to all other pairs. Infinite sums over packets can be regrouped without changing the Wigner transform in \(L^1\), by (6) and \(\sum n_i<\infty\); thus triangle inequalities for these sums are legitimate.

## 5. Effective global upper approximation

The prior compactness theorem does not by itself produce a numerical convergence modulus for \(R_K\). We derive the explicit one (3) by grouping fixed fine cells into random shifted coarse boxes, so that nearby interference rarely crosses box boundaries. The self contribution of each group can then be approximated by a uniform Fock cutoff.

Fix \(R,M,J\) as in Theorem 1 and the decomposition (16) for arbitrary \(f\) with \(N(f)=1\). For a shift \(s\in\{0,\ldots,J-1\}^2\), partition the fine indices \(i\in\mathbb Z^2\) into blocks
\[
                 B_{\ell,s}=s+J\ell+\{0,\ldots,J-1\}^2,\quad
                   \ell\in\mathbb Z^2 .
\]
Let \(g_B=\sum_{i\in B}f_i\), \(b_B=\sum_{i\in B}a_i\), and \(m_B=\sum_{i\in B}n_i\). Then
\[
 N(g_B)\le m_B\le2b_B,\qquad
       \sum_B b_B=1,\qquad\sum_B m_B\le1+12/R.
\]
After translating by the fine center at a corner of \(B\), the coherent synthesis support for \(g_B\) lies in a phase-space ball of radius at most \(\sqrt2R(J+1)<S=2R(J+2)\), and its total coefficient mass is \(b_B\).

### 5.1. Uniform Fock approximation in each block

Let \(\Pi_K\) be the orthogonal projection onto \(E_K\). For a coherent state centered at \(z=(q,p)\), write \(\beta=(q+ip)/\sqrt2\). Its Fock coefficients have absolute values \(e^{-|\beta|^2/2}|\beta|^j/\sqrt{j!}\). The number-state Gaussian norm is
\[
 N(h_j)=\frac{2^{1+j/2}\Gamma(1+j/2)}{\sqrt{j!}}
                           \le 2^{1+j/2},
\]
where the integral is obtained from its Bargmann coefficient monomial and the inequality is log convexity of \(\Gamma\) (or Cauchy–Schwarz in its defining integral). Thus uniformly for \(|z|\le S\),
\[
 N((I-\Pi_K)\pi(z)g)
        \le 2\sum_{j>K}\frac{(\sqrt2|\beta|)^j}{\sqrt{j!}}
        \le\tau_K(S).                                                      \tag{21}
\]
The series of Fock coefficients here converges absolutely in \(\mathcal M\) by the displayed bound, and agrees with the usual \(L^2\) expansion. If \(K+2\ge4S^2\), successive terms in the tail have ratio \(S/\sqrt{j+1}\le1/2\); summing the geometric majorant gives (4).

Translate \(g_B\) to the corner-centered synthesis, apply \(\Pi_K\), and translate back to obtain \(\widetilde g_B\). By (21), the Bochner synthesis integral, and displacement invariance of \(N\),
\[
 N(g_B-\widetilde g_B)\le \tau b_B,\qquad
 N(\widetilde g_B)\le N(g_B)+\tau b_B,\quad \tau=\tau_K(S).
\]
Although \(\widetilde g_B\) need not lie in the unshifted Fock subspace, its ratio is bounded by \(R_K\) by displacement invariance. This is also an inequality of homogeneous norms if it is zero. Equation (8), \(R_K\le\sqrt2\), \(N(g_B)\le2b_B\), and \(\tau\le1\) give
\[
 4\|W_{g_B}\|_1
 \le R_K\,N(g_B)^2+16\tau b_B^2
 \le R_K m_B^2+16\tau b_B^2.                                              \tag{22}
\]
For transparency, replacing \(N(g_B)\) by \(N(g_B)+\tau b_B\) in the square costs at most \(\sqrt2(4+\tau)\tau b_B^2\). The Wigner comparison (8) costs at most another \(\sqrt2(4+\tau)\tau b_B^2\). Their sum is \(2\sqrt2(4+\tau)\tau b_B^2<16\tau b_B^2\).

### 5.2. Boundary leakage and distant interference

Consider pairs of fine cells in distinct coarse blocks. If \(|z_i-z_l|\ge M\), use (19). Its leading term is \(2c_*n_i n_l\), and the sum of all its errors is at most \(32(1+R)/M\), since \(\sum a_i=1\). For the remaining (near) pairs, the upper bound (14) is at most \(2c_*n_i n_l\) plus \(2\sqrt2 n_i n_l\le12 a_i a_l\).

Choose the shift \(s\) uniformly among the \(J^2\) possible values. For distinct indices \(i,l\) the probability that they are placed in different blocks is at most
\[
              \min\{1,(|i_1-l_1|+|i_2-l_2|)/J\}.
\]
For one coordinate this follows by counting the shift positions modulo \(J\) for which a block boundary lies between the two indices, capped at \(J\); the two-coordinate bound is the union bound. If their center separation is less than \(M\), this probability is at most \(2M/(RJ)\), using \(|i_j-l_j|\le M/R\). Consequently the expectation of the sum of near-pair excess terms across block boundaries is at most
\[
 \frac{24M}{RJ}\sum_{i<l}a_i a_l\le\frac{12M}{RJ}.
\]
All terms are nonnegative and summable, so there is at least one actual shift with near-pair excess no larger than this expectation.

Use that shift. Sesquilinear expansion across blocks, triangle inequalities for their self and cross terms, (22), and (19)–(14) yield
\[
 \begin{split}
 4\|W_f\|_1 \le{}&
 R_K\sum_B m_B^2+
  2c_*\sum_{B<C}m_Bm_C\\
 &+\frac{32(1+R)}M+\frac{12M}{RJ}+16\tau\sum_B b_B^2.
 \end{split}                                                              \tag{23}
\]
The notation \(B<C\) denotes any fixed order of the countable blocks. The cross leading terms in (23) sum exactly to \(2c_* \sum_{B<C}\sum_{i\in B,l\in C}n_in_l\); no estimate replaces a potentially larger fine-cell mass by an unjustified smaller coarse norm. This is why the self estimates also use \(m_B\), rather than \(N(g_B)\).

Finally \(R_K\ge1>c_*\), hence the first line of (23) is at most \(R_K(\sum_B m_B)^2\). The second line uses \(\sum_B b_B^2\le1\), and \(\sum_Bm_B\le1+12/R\). Since \(N(f)=1\), (23) is precisely the upper bound on \(R(f)\) in (3). It holds for every \(f\) in \(\mathcal M\), so taking the supremum proves Theorem 1.

### 5.3. Certified computability of the sharp constant

Here is an explicit order of parameter choices for any rational accuracy \(\varepsilon>0\). First choose a positive integer \(R\) so large that \(\sqrt2[(1+12/R)^2-1]<\varepsilon/4\). Next choose an integer \(M\) with \(32(1+R)/M<\varepsilon/4\). Then choose an integer \(J\) with \(12M/(RJ)<\varepsilon/4\). Now \(S=2R(J+2)\) is explicit; choose \(K\) with \(K+2\ge4S^2\) and \(16\cdot4 S^{K+1}/\sqrt{(K+1)!}<\varepsilon/4\) and with the tail bound at most one. Such \(K\) exists by factorial decay, and the comparisons can be made in rational arithmetic after squaring positive expressions. The inequalities (3)–(4) imply \(0\le R_*-R_K<\varepsilon\). No usable small cutoff is claimed; these deliberately coarse bounds are an effective guarantee rather than a fast numerical scheme.

For completeness, \(R_K\) itself is a computable real. On the \(L^2\)-unit sphere of the \((K+1)\)-dimensional complex coefficient space, \(N(f)\ge2\) by the Lieb–Solovej inequality, while \(N(f)\le C_K\|f\|_2\) with \(C_K=(\sum_{j=0}^K N(h_j)^2)^{1/2}\), bounded explicitly by the gamma bound in (21). Equation (8) and the norm triangle inequality then give an explicit finite Lipschitz constant for \(R\) on this sphere, depending only on \(K\) (using the lower bound two in the denominator). One can cover the unit sphere by a computable finite rational or algebraic mesh to arbitrary radius. At each mesh point the STFT amplitude and Wigner function are explicit polynomials (with algebraic coefficients for algebraic coefficient vectors, and known constants \(\pi\) and factorials) times Gaussians: this follows from the Hermite definitions and the Wigner Fourier integral, or by integrating each Hermite product term explicitly. The absolute integrals can be certified uniformly to arbitrary accuracy by first truncating to a box, bounding the tails by explicit polynomial-Gaussian radial integrals, and then taking rational Riemann sums of the absolute polynomials times Gaussian inside the box. The absolute function is Lipschitz there whenever the underlying polynomial-Gaussian function has bounded derivative; explicit coefficient and box bounds suffice. Outward rational bounds on \(\pi\), exponentials, square roots, and the normalization of mesh vectors give certified error. Thus the maximum over the compact domain can be given arbitrarily tight upper and lower rational bounds by the mesh and its Lipschitz modulus. Combining this with the preceding cutoff selection gives upper and lower approximations to \(R_*\) to every prescribed positive error.

This effective result supplies, for example, a finite-dimensional upper certification at any nonzero proposed tolerance above the true sharp constant. It is not an algorithm deciding whether the exact real \(R_*\) equals one, nor a proof of that equality.

### 5.4. Polynomial convergence in the dimension

For \(K\ge576\), put \(s=\lfloor(K/576)^{1/6}\rfloor\ge1\) and choose \(R=s\), \(M=J=s^2\) in (3). Then \(S=2s(s^2+2)\le6s^3\), while \(K\ge576s^6\ge16S^2\), so (4) applies. The elementary factorial estimate \(j!\ge(j/e)^j\) follows by bounding \(\sum_{i=1}^j\log i\) below by \(\int_1^j\log x\,dx\). In particular
\[
 16\tau_K(S)\le64\left(\frac{e S^2}{K+1}\right)^{(K+1)/2}
          \le64(3/16)^{(K+1)/2}
          \le64\,2^{-(K+1)}\le1/K\le1/s,
\]
using \(e<3\), \(K\ge576\), and \(s\le K\). Applying (3) and \(R_K\le\sqrt2<2\) now gives
\[
 0\le R_*-R_K\le
  2(24/s+144/s^2)+64/s+12/s+1/s
 \le 413/s.
\]
Since \(\lfloor x\rfloor\ge x/2\) for \(x\ge1\), and \(576^{1/6}<3\), this is at most \(2478K^{-1/6}<2500K^{-1/6}\). If \(1\le K<576\), the same claimed bound is trivial from \(R_*-R_K\le\sqrt2-1<1\). This proves the Corollary.

## 6. Scope for mixed states

As observed already by Gagatsos, the optimum over mixed states equals the pure-state optimum. For clarity, for a density \(\rho\) put \(N(\rho)=\int\sqrt{\langle r|\rho|r\rangle}\,dm(r)\); the mixed ratio is \(4\|W_\rho\|_1/N(\rho)^2\), with the same normalizing constant as in (1). For a spectral decomposition \(\rho=\sum_j\lambda_j|f_j\rangle\langle f_j|\) into unit vectors, Tonelli and Minkowski's inequality in the form
\[
 \left\|\int \big(\sqrt{\lambda_j}|Vf_j(r)|\big)_j\,dm(r)\right\|_{\ell^2}
 \le\int\left\|\big(\sqrt{\lambda_j}|Vf_j(r)|\big)_j\right\|_{\ell^2}\,dm(r)
\]
give \(\sum_j\lambda_jN(f_j)^2\le N(\rho)^2\). Convexity of the Wigner \(L^1\)-norm and the pure bound then give \(4\|W_\rho\|_1\le R_*N(\rho)^2\). If the mixed norm on the right is finite, the decomposition terms all have finite \(N\) for nonzero weights, the Wigner series converges absolutely in \(L^1\) by (6), and coincides with \(W_\rho\) by trace-class (hence Hilbert–Schmidt) convergence and the Moyal isometry. Infinite right-hand sides are immaterial to the sharp finite ratio. Thus the effective approximation controls the true unrestricted mixed-state factor as well, although only finite-dimensional *pure* optimizations need be performed. The pure attainment and compactness result is already established by Nie.

## 7. Prior art and exact scope

- C. N. Gagatsos, *Wigner negativity costs phase-space area: A conjectured refinement of the Lieb–Solovej inequality at Rényi order one half*, arXiv:2611.30969 (November 2026), Conjecture 1 and Propositions 1–2, https://arxiv.org/abs/2611.30969. The conjectured value is \(1\) and the original universal estimate is factor \(2\). The convex/concave pure-state reduction is credited there.
- E. H. Lieb and J. P. Solovej, *Proof of an entropy conjecture for Bloch coherent spin states and its generalizations*, Acta Math. 212 (2014), arXiv:1208.3632, Theorem 2.2 bosonic coherent-state case (order-one-half concave function \(t\mapsto\sqrt t\)), https://arxiv.org/abs/1208.3632. Used in the bilinear proof and the finite-dimensional denominator bound.
- X. Wang, working notes, November 27 2026, GitHub snapshot identified in the Open Quantum Problems F19 review at commit 0ba5e43: the sharp pair bound (6), the corresponding one-mode weak universal factor \(\sqrt2\), and several heat-flow/other refinements are earlier work.
- J. Nistal, *A sharp cross-Wigner–Husimi inequality and the failure of a multimode negativity conjecture*, December 4 2026, exact paper at https://github.com/n1stal/conjecture-lab/blob/9c7da374c9c38715e5515e878fde47b40592238a/research/f19-wigner-husimi/paper/paper.pdf. The sharp bilinear inequality (6) has this independent antecedent, as do the beam-splitter/Jensen proof and separated Gaussian packet results in one/two modes. We do not assert priority for them. The present proof uses arbitrary localized coherent synthesis packets, a quantitative uniform oscillatory estimate, and global concentration/effective finite-Fock approximation.
- Zirun Nie, *Local stability and compactness for the Wigner–Husimi inequality*, version 1.0 December 17 2026, version 1.1 December 31 2026, direct primary source https://github.com/GhoulRabbit/wigner-husimi-local/blob/b9f353ea6fc3bb8d655c07397b47046e53d482b5/paper.tex, section “Compactness above the splitting threshold,” Proposition `escape` and Corollary `compact`. This paper proves one-mode pure attainment and strong Gaussian coherent-amplitude norm compactness modulo displacements; it also develops exactly the strict coefficient \(2\sqrt2/\pi\), almost norm-preserving coherent synthesis localization by shifted cubes, the uniform derivative estimate for localized cross-Wigners, and phase averaging. These are direct methodological antecedents for our §§3–4, not new discoveries here. We use a tent partition and Fourier proof of the oscillatory estimate to keep constants explicit. Nie's actual full version 1.1 source (46,940 characters) has no quantitative finite-Fock global upper modulus or computability theorem: its corollary `compact` is based on subsequential weak convergence and a strict splitting bound; the only occurrence of Fock is bibliographical. Our new step is the quantitative two-scale grouping in §5, with the explicit packet truncation and resulting polynomial rate.
- F. Stra, E. A. T. Svela and S. I. Trapasso, *On the existence of optimizers for nonlinear time-frequency concentration problems: the Wigner distribution*, arXiv:2510.18683v3 (May 11 2026), J. Math. Pures Appl. 212 (2026), 103919, https://arxiv.org/abs/2510.18683. Their actual objective is \(\|Wf\|_{L^p(\Omega)}/\|f\|_2^2\), for finite-measure \(\Omega\), with existence via Heisenberg profile decomposition; it differs from the whole-phase-space \(L^1\) objective divided by Gaussian STFT \(L^1\)-norm squared studied here. The related interference compactness methodology is credited.
- Yi Yu, technical note 26 November 2026, DOI 10.5281/zenodo.24571414 (v1.1 DOI 10.5281/zenodo.24658460), universal factor below two, technical reduction of the supremum to compactly supported packet families as described in the current OQP review. This reduction is distinct from attainment/strong compactness and the explicit globally certified finite-Fock upper modulus. The exact current F19 survey is https://openquantumproblems.com/p/F19, which also records stronger upper bounds below \(\sqrt2\), including Zhang–Cui's factor \(1.149197\). Those bounds are compatible with the present variational results; none is replaced or weakened.


The results do not decide Gagatsos's conjectured exact constant or its equality characterization. The new conclusion is an effective global finite-Fock upper approximation with a polynomial modulus and computability. Nie has already established pure attainment and strong compactness. Known higher-mode counterexamples are outside this one-mode statement; the strict interference threshold (12) is explicitly one-mode.


## Final verification receipt

The director, discovery lane, and prior-art lane independently reconstructed the full narrowed 31,291-byte mathematical draft and all reported HARD. Checks included exact beam-splitter normalization of the expressly credited Wang–Nistal cross inequality and direct Lieb–Solovej Theorem 2.2 Eq. (6), Weyl displacement phase, uniform W^{1,1} absolute-cosine Fourier bound and coefficient sum, Gaussian tent reproducing-projector commutator, cancellation-safe absolute coefficient mass errors, randomized coarse-boundary separation probability, self/cross leading coefficients, gamma norm and coherent Fock factorial tails, finite mesh computability and the explicit 413/s and 2500 K^{-1/6} arithmetic, and the mixed-state reduction. Direct actual primary Nie version 1.1 (December 31 2026) source paper.tex at b9f353ea6fc3bb8d655c07397b47046e53d482b5, section Compactness above the splitting threshold, Proposition escape and Corollary compact, was checked in full relevant scope: attainment, strong M¹ compactness, coherent localization and strict far-interference coefficient are earlier exact results and explicitly credited, not novelty claims here. The source contains no global quantitative finite-Fock modulus or computability theorem. An initial independent attainment proof was therefore stopped and archived rather than released as new. Fresh 15:51 January 2 dual native title/abstract rankings screened 5,404 live AIRR records and the WRS 14,045-record fallback snapshot (live WRS transient 403). Exact targeted global finite Fock approximation/computable sharp factor aliases found no matching result; WRS P004330 is the adjacent Rényi obstruction, P001218 concerns Laguerre zeros/operator norm approximation, and P007035 a different ordered-symbol common cutoff. Direct current OQP and primary literature distinguish restricted finite-level inequalities from the unrestricted global upper approximation proved here. Exact canonical repository gate at immutable main 838c640362ae34346015d73d03dd8e3d634675b1 used direct HTTP200 complete nontruncated recursive relevant subtrees (Analysis 4,284; Functional-Analysis 351; Harmonic-Analysis 35; Information-Theory 247; Math-Physics 162; Mathematical-Physics 3,737; Quantum-Information 774; Papers 160; papers 89; science 3,935; notes 3,236; moonshot 96; Archive 20; research-review 3), with broad Gagatsos/Husimi/Wigner/Feichtinger/Fock cutoff/Nistal/modulation-space aliases; only unrelated quantum-estimation work and Wigner-negative finite-dimensional magic were found. Root README exact aliases also absent. Exact new scope: quantitative two-scale grouping, explicit **global** finite-Fock upper approximation and polynomial convergence modulus, and computability of the unknown one-mode sharp factor. No first attainment/compactness/phase penalty claim, no improved numerical universal factor claimed, no exact conjectured value or equality characterization. Independent proof reconstruction is not external peer review or full Lean formalization.
