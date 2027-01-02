# Dimension-free Vaaler–Meyer–Pajor stability over the complex and quaternion fields

## 1. Result, notation, and prior scope

C. Tang and T. Tkocz, *Quantitative stability of Vaaler–Meyer–Pajor extremal volume sections*, arXiv:2612.43008v1, 26 December 2026, https://arxiv.org/pdf/2612.43008v1, Theorems 1–3, establish sharp, dimension-free stability exponents for all real \(\ell_p\) sections. Their p<2 proof (§4) uses a Gaussian-mixture determinant and a partition of Plücker weights; their p>2 proof (§5) uses partial Gaussianization, peakedness and a short/long-vector dichotomy. We give an all-real-\(p\) extension of this quantitative theorem to complex and quaternion-linear sections. The proof retains the principal mechanisms of Tang–Tkocz, explains the exact determinant bridge in the quaternion field, and supplies new field-valued normalization and peakedness estimates. We do not claim the real theorem or the qualitative coordinate-section inequalities as new.

Let \(\mathbb F=\mathbb C\) or \(\mathbb H\), \(d=\dim_{\mathbb R}\mathbb F=2\) or \(4\), and let
\[
 B_{p,\mathbb F}^n=\{z\in\mathbb F^n:\sum_i|z_i|^p\le1\}
\]
for \(0<p<\infty\), with \(B_\infty=\{z:\max_i |z_i|\le1\}\). Quaternionic subspaces are right-linear throughout, with the usual quaternionic Hermitian product, orthogonal projection, and real Euclidean volume of dimension \(dk\). For a \(k\)-dimensional \(\mathbb F\)-linear subspace \(H\subset\mathbb F^n\), put
\[
 \mathcal V_p(H)=\frac{\operatorname{vol}_{dk}(B_{p,\mathbb F}^n\cap H)}
 {\operatorname{vol}_{dk}(B_{p,\mathbb F}^k)},\qquad
 \delta(H)=\min_E\|P_H-P_E\|_{\rm HS,\mathbb F},
\]
where \(E\) ranges over \(k\)-dimensional coordinate subspaces. Here \(\|M\|_{\rm HS,\mathbb F}^2=\sum_{ij}|M_{ij}|^2\); it equals \(1/d\) times the squared real Hilbert–Schmidt norm. The cases \(k=0,n\) are immediate.

**Theorem.** For \(0<p<2\),
\[
 1-\mathcal V_p(H)\ge
 (1-e^{-1/2})^{p/2}\left(1-2^{\,d/2-d/p}\right)
 \min\{1,\delta(H)^p\}.
 \tag{1}
\]
For \(2<p\le\infty\), there exists an explicit positive constant \(C_{p,d}\), independent of \(n,k\), such that
\[
 \mathcal V_p(H)-1\ge C_{p,d}\min\{1,\delta(H)^2\}.
 \tag{2}
\]
One may take \(C_{p,d}=\lambda_{p,d}\min\{\tfrac d4(\log2-\pi/6),\,b_d\}\), where
\[
 b_2=1-\pi/4,\qquad b_4=1/2,
\]
and the explicitly defined one-variable quantity \(\lambda_{p,d}>0\) is (14) below; \(\lambda_{\infty,d}=1\). Moreover some \(\gamma_d>0\), depending only on \(d\), satisfies \(\lambda_{p,d}\ge\gamma_d(1-2/p)\) for all \(p>2\). At \(p=2\), \(\mathcal V_2(H)=1\) for every \(H\). The exponents \(p\) in (1) and 2 in (2) are optimal, already for one-dimensional \(\mathbb F\)-linear sections in \(\mathbb F^2\). Equality of the normalized section volume with 1 for \(p\ne2\) occurs exactly for coordinate subspaces.

## 2. Exact radial normalization and section identity

Write \(v_d=\pi^{d/2}/\Gamma(1+d/2)\) for the real unit-ball volume, and set
\[
 \phi_p(z)=e^{-\beta_{p,d}|z|^p},\qquad
 \beta_{p,d}=[v_d\Gamma(1+d/p)]^{p/d},
 \tag{3}
\]
so that \(\int_{\mathbb F}\phi_p=1\), \(\phi_p(0)=1\), and \(\phi_2(z)=e^{-\pi|z|^2}\). At infinity use the indicator \(\phi_\infty=\mathbf1_{\{|z|\le R_d\}}\), \(R_d=v_d^{-1/d}\). Polar integration over \(H\) and over \(\mathbb F^k\) shows
\[
 \mathcal V_p(H)=\int_H\prod_{i=1}^n\phi_p(z_i)\,dz .
 \tag{4}
\]
Indeed both numerator and denominator change by the common factor
\(\Gamma(1+dk/p)\beta_{p,d}^{-dk/p}\) upon integrating the exponential of the p-gauge, and the full coordinate integral is 1. For \(p=\infty\), (4) follows by volume scaling.

For \(\mathbb F\)-linear isometries \(U:\mathbb F^k\to H\), let \(u_i=U^*e_i\in\mathbb F^k\), so \(\sum_i u_i u_i^*=I_k\). Then \((Ux)_i=u_i^*x\). We use the Hermitian spectral theorem over \(\mathbb F\) (in the quaternion case a positive Hermitian operator admits a quaternionic orthonormal eigenbasis with nonnegative real eigenvalues). For \(A\ge0\), denote by \(\Delta(A)\) the product of its \(\mathbb F\)-eigenvalues. Its real-equivalent determinant is \(\Delta(A)^d\), because each field eigenvalue appears with real multiplicity \(d\). Thus
\[
 \int_{\mathbb F^k} e^{-\pi\langle Ax,x\rangle}\,dx
      =\Delta(A)^{-d/2}\quad(A>0),
 \tag{5}
\]
where \(\langle Ax,x\rangle\) is the real quadratic form, and the volume measure is real Euclidean.

## 3. The Gaussian-mixture regime \(0<p<2\)

Because \(t\mapsto e^{-\beta_{p,d}(t/\pi)^{p/2}}\) is completely monotone, the classical Bernstein theorem provides a positive random variable \(X\) such that
\[
 \phi_p(z)=\mathbb E e^{-\pi X |z|^2}.
\]
There is no atom at zero since the function tends to 0 at infinity. Integrating over \(\mathbb F\) and using (3) and Tonelli gives \(\mathbb E X^{-d/2}=1\). Applying this independent mixture coordinatewise in (4), then (5), proves the exact determinant formula
\[
 \mathcal V_p(H)=\mathbb E\left[
     \Delta\left(\sum_i X_i u_i u_i^*\right)^{-d/2}\right].
 \tag{6}
\]

### 3.1 Field-independent positive determinant polynomial

For each k-element subset \(S\subset[n]\), let \(U_S\) be the square matrix with columns \(u_i\), \(i\in S\), and let \(D_S=\Delta(U_S U_S^*)\ge0\). Then for arbitrary nonnegative scalars \(t_i\),
\[
 \Delta\left(\sum_i t_i u_i u_i^*\right)
     =\sum_{|S|=k}D_S\prod_{i\in S}t_i,\qquad \sum_S D_S=1.
 \tag{7}
\]
For the complex case this is ordinary Cauchy–Binet. We give a direct proof that works unchanged over quaternions, avoiding any ambiguous noncommutative determinant. If \(A>0\) and \(v\in\mathbb F^k\), write \(B=v^*:\mathbb F^k\to\mathbb F\), so its real adjoint is \(B^*=v\). The positive real operator \(A+t vv^*\) satisfies the ordinary real determinant lemma
\[
 \frac{\det_{\mathbb R}(A+t vv^*)}{\det_{\mathbb R} A}
 =\det_{\mathbb R}(I_d+t v^*A^{-1}v)
 =(1+t v^*A^{-1}v)^d .
\]
The scalar \(v^*A^{-1}v\) is real and nonnegative by Hermitian positivity. Taking the positive d-th root shows that \(\Delta(A+t vv^*)\) is affine in \(t\) as long as both operators are positive. On the open positive orthant \((t_i)\), the sum is positive by the spanning identity, so the left side of (7) is separately affine on each positive coordinate line (apply the determinant lemma from a positive reference point; endpoint extension by continuity). A separately affine continuous function on a product of intervals is a multiaffine polynomial, by induction on the number of variables. Homogeneity of degree k therefore leaves only squarefree monomials of degree k. Their coefficients are found by setting all coordinates outside \(S\) to zero and those in \(S\) to 1, using continuity on the closed orthant. This gives precisely \(D_S\ge0\), proving (7); summing at \(t_i=1\) gives 1.

Let \(X_S=\prod_{i\in S}X_i\) and \(\psi(x)=x^{-d/2}\). The determinant formula becomes \(\mathcal V_p(H)=\mathbb E\psi(\sum D_S X_S)\). We have \(\mathbb E\psi(X_S)=1\), so Jensen gives the qualitative upper bound.

### 3.2 Two-set quantitative gap and partition

For distinct k-sets \(S,T\), \(0\le\theta\le1\),
\[
 \mathbb E\psi(\theta X_S+(1-\theta)X_T)
 \le [\theta^{p/2}+(1-\theta)^{p/2}]^{-d/p}.
 \tag{8}
\]
To see this, factor \(X_{S\cap T}\), whose negative-power expectation is 1. The remaining products are independent, each of \(r=|S\setminus T|\ge1\) variables. The expectation in question is nonincreasing in r: separating a final factor on each product, condition on the preceding products \(P,Q\); then
\[
 \theta PX+(1-\theta)QY
  =(\theta P+(1-\theta)Q)(\eta X+(1-\eta)Y),\quad
 \eta=\frac{\theta P}{\theta P+(1-\theta)Q},
\]
and Jensen plus independence gives conditional expectation of the second negative-power factor at most 1. At r=1, formula (6) for the field-line spanned by \((\sqrt\theta,\sqrt{1-\theta})\) exactly gives equality in (8); its intersection norm is \((\theta^{p/2}+(1-\theta)^{p/2})^{1/p}|z|\). This establishes (8).

Put \(M=\max_S D_S\le1\). If \(M<1\), split the k-sets into two disjoint families of masses \(\theta,1-\theta\), where \((1-M)/2\le\theta\le1/2\). This is done by taking a partial sum closest to \(1/2\) in any ordering and replacing with its complement if necessary; consecutive increments are at most M. Independently sample one set from each family with probabilities proportional to its weights. Their weighted combination of \(X_S,X_T\) has conditional expectation \(\sum D_S X_S\) given all \(X_i\). Conditional Jensen and (8) bound \(\mathcal V_p(H)\) by \([\theta^{p/2}+(1-\theta)^{p/2}]^{-d/p}\). Set \(q=p/2\in(0,1)\). The function \(u\mapsto(1-u^{1/q})^q\) is concave for \(u\in[0,2^{-q}]\), so at \(u=\theta^q\) its chord gives
\((1-\theta)^q\ge1-(2^q-1)\theta^q\). The increasing concave function \(u\mapsto1-[1+(2-2^q)u]^{-d/(2q)}\), vanishing at 0, then gives
\[
 1-\mathcal V_p(H)\ge
 (1-2^{\,d/2-d/p})(2\theta)^{p/2}
 \ge(1-2^{\,d/2-d/p})(1-M)^{p/2}.
 \tag{9}
\]

### 3.3 Plücker weight versus coordinate distance

For any k-set \(S\), the eigenvalues \(a_j\in[0,1]\) of \(U_S U_S^*\) satisfy
\[
 \|P_H-P_{E_S}\|_{\rm HS,\mathbb F}^2
 =2k-2\sum_{i\in S}|u_i|^2=2\sum_{j=1}^k(1-a_j).
\]
This uses the real part of the quaternionic trace, or equivalently the real Hilbert–Schmidt expression divided by d. Consequently
\[
 D_S=\prod_j a_j\le e^{-\sum_j(1-a_j)}
 \le e^{-\delta(H)^2/2}.
\]
Hence \(1-M\ge (1-e^{-1/2})\min\{1,\delta(H)^2\}\). Together with (9) this gives (1), also when \(M=1\) since then \(\delta=0\).

## 4. The peakedness regime \(p>2\): comparison tools

For a radial density \(\phi_p\), let \(F_p(r)=\int_{|z|\le r}\phi_p(z)\,dz\). In the range \(2\le a<b\le\infty\), the densities \(\phi_b,\phi_a\) have exactly one radial crossing, with the former larger near zero and smaller outside (for finite exponents compare \(\beta_b r^b\) to \(\beta_a r^a\); for infinity use the same-height ball indicator). Their common total integral 1 implies
\[
 F_b(r)>F_a(r)\quad(0<r<\infty,\ a<b<\infty),
 \tag{10}
\]
and the same strict inequality for \(b=\infty\), \(a<\infty\). For radial densities, these CDF inequalities imply the peakedness comparison against every centrally symmetric convex set: along each direction such a set has a single radial interval from zero, so integrate the radial inequalities in direction. The comparison also holds for bounded superlevel tests that are even log-concave, by layer cake. Products of even log-concave measures preserve these comparisons (Kanter peakedness, as used in Tang–Tkocz §3.2); equivalently one can apply Prékopa to each convex symmetric test integrated over the other independent coordinates.

For a subset \(J\subset[n]\) put
\[
 I_{p,J}(H)=\int_H\prod_{i\in J}\phi_p(z_i)
                         \prod_{i\notin J}\phi_2(z_i)\,dz .
\]
By projecting the independent block variables onto \(H^\perp\), this integral is the density at zero of the resulting projected vector. The identity is ordinary orthogonal Fubini in the real Euclidean ambient space, and the projected density is continuous at 0: the product is even log-concave for all kernels here and positive in a neighborhood of 0, so its projection has a full-dimensional log-concave density, with its usual continuous representative near 0. A pointwise peakedness comparison of projected measures implies the same inequality for these densities by small-ball averages. Thus
\[
 \mathcal V_p(H)\ge I_{p,J}(H)\ge1,\qquad
 I_{\infty,J}(H)\ge I_{4,J}(H).
 \tag{11}
\]

Let \(\ell=n-k\) and choose field-linear isometry \(\widetilde U:\mathbb F^\ell\to H^\perp\). Set \(v_i=\widetilde U^* e_i\) and \(a_i=|v_i|^2\in[0,1]\), \(\sum_i v_i v_i^*=I_\ell\), \(\sum_i a_i=\ell\). For the retained coordinates J write \(B=\sum_{i\in J}v_i v_i^*\) and let \(\lambda_j(B)\) denote its \(\ell\) field eigenvalues. Assume \(\|B\|<1\). The Gaussian component from the complement has real covariance \((I-B)/(2\pi)\), interpreted as an \(\mathbb F\)-linear operator on the real Euclidean space. The independent radial variables with density \(\phi_p\) each have real block covariance \(\sigma_{p,d}^2 I_d\), \(\sigma_{p,d}^2=\mathbb E|Z|^2/d\). Consequently their retained sum \(S=\sum_{i\in J}v_i Z_i\) has real covariance \(\sigma_{p,d}^2 B\). Jensen applied to the Gaussian density of the complement gives the partial-Gaussianization estimate
\[
 \log I_{p,J}(H)\ge \frac d2\sum_{j=1}^\ell
       \left[-\log(1-\lambda_j(B))
              -c_{p,d}\frac{\lambda_j(B)}{1-\lambda_j(B)}\right],
 \qquad c_{p,d}=2\pi\sigma_{p,d}^2 .
 \tag{12}
\]
Indeed the density at zero equals \(\Delta(I-B)^{-d/2}\mathbb E e^{-\pi\langle(I-B)^{-1}S,S\rangle}\); the expectation of that quadratic form is \(d\sigma_{p,d}^2\sum_j\lambda_j/(1-\lambda_j)\). This is precisely the field version of Tang–Tkocz Lemma 10.

### 4.1 Two linear estimates for the uniform-ball kernel

For the uniform radial ball in (3), \(c_{\infty,d}=2\pi R_d^2/(d+2)\). It is \(1/2\) for d=2 and \(\sqrt2/3\) for d=4, both at most \(\pi/6\). On \(0\le t\le1/2\), the function \(g(t)=-\log(1-t)-(\pi/6)t/(1-t)\) is concave: \(g''(t)=(1-t-\pi/3)/(1-t)^3<0\). Hence \(g(t)\ge2(\log2-\pi/6)t\). When \(\sum_{i\in J}a_i\le1/2\), every eigenvalue of B is at most that sum, so (12) yields
\[
 \log I_{\infty,J}(H)\ge A_d\sum_{i\in J}a_i,\qquad
 A_d=d(\log2-\pi/6)>0.
 \tag{13a}
\]

For the complementary long-vector regime, let \(G\) be the standard Gaussian of density \(e^{-\pi|z|^2}\) on H. Its i-th field coordinate is radial Gaussian with block covariance \((1-a_i)I_d/(2\pi)\). Then from (11) and direct Jensen on H,
\[
 \log I_{\infty,J}(H)\ge\log I_{4,J}(H)
 \ge\sum_{i\in J}\left[\frac d2(1-a_i)
           -M_d(1-a_i)^2\right],
\quad M_d=\beta_{4,d}\frac{d(d+2)}{4\pi^2}.
\]
For d=2, \(\beta_{4,2}=\pi^3/4\), \(M_2=\pi/2\); for d=4, \(\beta_{4,4}=\pi^2/2\), \(M_4=3\). Therefore if each \(a_i\ge1/2\) on J,
\[
 \log I_{\infty,J}(H)\ge b_d\sum_{i\in J}(1-a_i),
 \quad b_d=d/2-M_d/2,\quad b_2=1-\pi/4>0,\ b_4=1/2.
 \tag{13b}
\]

## 5. Passing from uniform-ball to every finite \(p>2\)

Define
\[
 \lambda_{p,d}=
 \inf_{0<r<\infty}\frac{F_p(r)-F_2(r)}
                          {F_\infty(r)-F_2(r)},\qquad
 \lambda_{\infty,d}=1.
 \tag{14}
\]
By (10) the denominator is positive at every finite positive r, and the numerator also is. The ratio is continuous, at most 1, and tends to 1 at both endpoints. At zero, for fixed p>2, \(e^{-\beta_p t^p}=1+o(t^2)\), \(e^{-\pi t^2}=1-\pi t^2+O(t^4)\), and \(\phi_\infty=1\); integration gives the same leading \(r^{d+2}\) deficit. At infinity, \(F_\infty=1\) and the tail of \(\phi_p\) divided by the Gaussian tail tends to 0, as the ratio of the densities tends uniformly to 0 on \([r,\infty)\). Therefore \(0<\lambda_{p,d}\le1\).

Comparing CDFs, \(\phi_p\) is at least as peaked as \(\lambda_{p,d}\phi_\infty+(1-\lambda_{p,d})\phi_2\). This yields an exact averaged partial Gaussianization:
\[
 I_{p,J}(H)\ge \mathbb E_{J'} I_{\infty,J'}(H),
 \tag{15}
\]
where each element of J is independently retained in \(J'\) with probability \(\lambda_{p,d}\), and all other coordinates are Gaussian. For rigor, it is not necessary to assume the mixed density itself is log-concave. Replace one coordinate at a time against a centrally symmetric convex test of the projected vector. With all other blocks in a fixed log-concave configuration the conditional test is even log-concave by Prékopa, so the peakedness replacement is valid. Expand the two possible replacement kernels, and repeat in each constituent configuration. Small-ball averaging and the continuous density at zero of every finite constituent establish (15). This also works for a zero-dimensional projection, although that case is trivial.

If J is short as in (13a), so is every subset \(J'\); if J is long as in (13b), every subset is long. Using \(e^x\ge1+x\), (15) therefore gives
\[
 \mathcal V_p(H)\ge
 \begin{cases}
 1+\lambda_{p,d} A_d\sum_{i\in J}a_i,&\sum_{i\in J}a_i\le1/2,\\
 1+\lambda_{p,d} b_d\sum_{i\in J}(1-a_i),&a_i\ge1/2\ (i\in J).
 \end{cases}
 \tag{16}
\]

### 5.1 Global dimension-free selection

Let \(L=\{i:a_i\ge1/2\}\). If \(\sum_{L^c}a_i\ge1/4\), there is a subset \(J\subset L^c\) with sum in \([1/4,1/2]\): take one summand in this interval if it exists, otherwise add successively until attaining \(1/4\). Thus (16) gives a deficit at least \(\lambda A_d/4\). If the short mass is less than \(1/4\), the identity
\[
 |L|-\ell=\sum_{i\in L}(1-a_i)-\sum_{i\notin L}a_i
\]
and integrality imply \(|L|\ge\ell\). If \(|L|>\ell\), the long deficiency sum is at least 1 and the second estimate in (16) with J=L gives deficit at least \(\lambda b_d\). Finally, if \(|L|=\ell\), the coordinate subspace supported by L minimizes the distance to \(H^\perp\), since these are the largest \(\ell\) values of \(a_i\). Orthocomplementation preserves the distance to coordinate subspaces, so \(\delta(H)^2=2\sum_{L^c}a_i\). In this case \(J=L^c\) in (16) gives deficit at least \(\lambda A_d\delta(H)^2/2\). All three cases give (2) with \(C_{p,d}=\lambda_{p,d}\min\{A_d/4,b_d\}\), as stated.

### 5.2 Uniform linear behavior of the coefficient as \(p\downarrow2\)

We prove that some positive \(\gamma_d\), only depending on d, satisfies
\[
 \lambda_{p,d}\ge\gamma_d(1-2/p)
 \quad(2<p\le\infty).
 \tag{17}
\]
This supplies uniform linear behavior in the exponent, without seeking an optimal coefficient. Peakedness monotonicity (10) gives \(\lambda_{p,d}\ge\lambda_{4,d}>0\) when \(p\ge4\). It suffices to show that the ratio in (14), divided by \(p-2\), has a positive lower bound for \(2<p\le4\), uniformly in \(r>0\).

From smooth positivity of the gamma function in (3) there is \(K_d<\infty\) such that
\[
 |\log(\beta_{p,d}/\pi)|\le K_d(p-2)\quad(2\le p\le4).
\]
Choose fixed \(r_0>0\) below \(R_d,1\), with \(\log r_0\le-K_d-1\). For \(0<t\le r_0\),
\(\beta_p t^p\le\pi t^2 e^{-(p-2)}\), hence
\[
 e^{-\beta_p t^p}-e^{-\pi t^2}
 \ge e^{-\pi t^2}\pi t^2(1-e^{-(p-2)})
 \ge c_d (p-2)t^2 .
\]
Here the last constant is positive because \(0<p-2\le2\) and \(t\le r_0\). The denominator radial integrand \(1-e^{-\pi t^2}\le\pi t^2\) on this interval. Integrating in radial measure proves the desired ratio bound for \(r\le r_0\).

Choose \(R_0>R_d,1\) with \(\log R_0\ge K_d+1\). For \(t\ge R_0\), \(\beta_p t^p\ge\pi t^2 e^{p-2}\), so
\[
 e^{-\pi t^2}-e^{-\beta_p t^p}
 \ge e^{-\pi t^2}\big(1-e^{-\pi t^2(p-2)}\big)
 \ge c'_d(p-2)e^{-\pi t^2}.
\]
For \(r\ge R_0\) express \(F_p(r)-F_2(r)\) as the difference of Gaussian and p tails, and \(F_\infty(r)-F_2(r)\) as the Gaussian tail. This proves that ratio bound for large r.

On the compact interval \(r_0\le r\le R_0\), the difference quotient \((F_p(r)-F_2(r))/(p-2)\) extends continuously to \(p=2\) by differentiating (3). The derivative of the radial density at p=2 is
\[
 -e^{-\pi t^2}t^2(\beta'_{2,d}+\pi\log t).
\]
It is positive up to one radius, negative thereafter, and its full radial integral is zero since the mass of (3) is fixed. Differentiation under the integral is justified for \(p\in[2,4]\) by the common positive lower bound on \(\beta_p\), Gaussian tail times a polynomial-log majorant for \(t\ge1\), and local boundedness with \(t^p|\log t|\) for \(t\le1\). Hence its cumulative radial integral is strictly positive at every finite positive r. Together with (10), the extended continuous difference quotient is positive on the full compact set \([2,4]\times[r_0,R_0]\) and has positive minimum. The denominator in (14) is at most 1. This finishes the uniform lower bound on that compact range, and (17) follows, also at infinity by definition. In particular \(C_{p,d}\) can be bounded below by a positive d-dependent constant times \((p-2)/p\).

## 6. Sharpness and equality

Consider the field-line \(H_t\subset\mathbb F^2\) generated by the unit vector \((\sqrt{1-t^2},t)\), for \(0<t<1/\sqrt2\). Its distance is \(\delta(H_t)=\sqrt2\,t\), and its normalized section volume is exactly
\[
 \mathcal V_p(H_t)
 =[(1-t^2)^{p/2}+t^p]^{-d/p}.
\]
Thus \(1-\mathcal V_p(H_t)=(d/p)t^p+o(t^p)\) when \(0<p<2\), and \(\mathcal V_p(H_t)-1=(d/2)t^2+o(t^2)\) for \(p>2\). At infinity its volume ratio is \((1-t^2)^{-d/2}\), with the same quadratic asymptotic. No smaller exponent in the local deficit lower bounds can hold with a fixed positive coefficient. For \(p\ne2\), (1) and (2) imply that \(\mathcal V_p(H)=1\) forces \(\delta(H)=0\), exactly a coordinate field subspace; the converse is immediate. At \(p=2\) all field subspaces cut equivalent Euclidean balls.

## 7. Status

The source is the real Tang–Tkocz theorem, not an open conjecture claimed solved here. Our contribution is quantitative complex/quaternionic extension across every positive exponent, including nonconvex quasi-norms when p<1, with the real-dimensional normalization, sharp local powers, explicit positive dimension-free constants and uniform \(p\downarrow2\) order. No optimal coefficient claim. Standard Bernstein, Prékopa/Kanter and field spectral theorem inputs are classical; the determinant lemma proof above treats quaternion noncommutativity explicitly. Own main tree search at 1c651ce8a266c60903431087c903e254dae79d7a returned no relevant Tang–Tkocz/Vaaler/Meyer–Pajor field section stability path. Current broad external screen and independent verification pending.

## 8. Final verification and priority scope (2 January 2027)

Independent current screen at 10:03 UTC: live WRS 14,045 and AIRR 5,369 records searched with broad Vaaler/Meyer–Pajor, complex/quaternion/block sections, slicing/stability aliases. Actual nearest AIRR abstracts concern maximal high-codimension polydisc balanced-block sections, maximal complex hyperplane sections and resilience, not coordinate-block extremal volume stability for every p. No exact complex/quaternion theorem matching the present scope surfaced; real source Theorems 1–3 explicitly credited throughout. Own canonical main 1c651ce8a266c60903431087c903e254dae79d7a direct relevant path gate zero.

The director/root, comb, prior, and discovery independently reconstructed the exact 21,211-byte mathematical core (all HARD), including the positive-root real determinant lemma in the quaternionic case, the two-set negative-power partition and distance estimate, the log-concave constituent-by-constituent peakedness mixture, the short/long constants for d=2,4 and global selection, and the uniform linear coefficient as p tends to 2. The real theorem's mechanism is credited; no first real result, or optimal coefficient claim. Frozen ready for release.
