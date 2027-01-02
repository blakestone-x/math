# Positive quasi-homogeneous quadratic Schrödinger pencils in all odd dimensions: the exact anisotropic counting exponent

## Abstract

Let \(d\ge3\) be odd and let \(m_1,\ldots,m_d\ge2\) be even integers, not necessarily equal. For a real polynomial whose top part under the dilation \(x_i\mapsto R^{1/m_i}x_i\) has weighted degree one and is positive away from zero, with all other monomials of weighted degree less than one, we prove that the quadratic pencil \(-\Delta+(P-\lambda)^2\) has nonlinear eigenvalue count comparable to \(R^{d+\sum_i1/m_i}\), with algebraic multiplicity and Schwartz eigenfunctions. The proof is an anisotropic extension of the preceding real-axis logarithmic-determinant theorem for ordinary positive-elliptic polynomials, using exact anisotropic Cwikel–Lieb–Rozenblum scaling and rectangular Dirichlet–Neumann bracketing. It covers the full positive quasi-homogeneous leading-polynomial class in odd dimension, not merely sums of pure powers such as \(x_1^2+x_2^4+x_3^6\). It does not claim a result for arbitrary quasi-elliptic pseudodifferential pencils with independent symbols.

## 1. Statement and source scope

Put \(w_i=1/m_i\) and \(\mu=\sum_{i=1}^d w_i\). For \(r>0\) let \(D_r y=(r^{w_1}y_1,\ldots,r^{w_d}y_d)\). Suppose
\[
 P=Q+P_{<1},\qquad
 Q(D_r y)=rQ(y),\qquad Q(y)>0\ (y\ne0),
 \tag{1}
\]
where \(P,Q\) are real polynomials and each monomial \(y^\alpha\) of \(P_{<1}\) satisfies \(\sum_i w_i\alpha_i<1\). This is exactly the positive quasi-homogeneous leading-polynomial class for a positive diagonal weighted dilation. Indeed if a positive weighted-homogeneous polynomial of weighted degree one is given with arbitrary positive weights \(w_i\), its restriction to the \(i\)-th coordinate axis is a single nonzero pure power of even integer degree \(m_i=1/w_i\ge2\). Thus the even integer presentation does not exclude any such positive polynomial.

**Theorem 1.** For every odd \(d\ge3\) and every \(P\) satisfying (1), the analytic Fredholm characteristic values of
\[
 L(\lambda)=-\Delta+(P(x)-\lambda)^2
\]
on the fixed operator domain of \(-\Delta+P^2\) are discrete, have no real point, and have nonzero Schwartz eigenfunctions. Their number with algebraic multiplicity satisfies
\[
 c_P R^{d+\mu}\le N_P(R)\le C_P R^{d+\mu}
 \qquad(R\ge R_P)
 \tag{2}
\]
for some positive constants depending on \(P,d\). Characteristic multiplicities agree with the algebraic eigenvalue multiplicities of the usual first-order linearization, as in the parent paper.

The ordinary elliptic case \(m_1=\cdots=m_d\) is precisely the preceding theorem [1], not a new claim here. The present anisotropic class includes, for example, \(Q=x_1^2+x_2^4+x_3^6\) and every lower weighted-degree perturbation, giving exponent \(3+1/2+1/4+1/6=47/12\). It allows all mixed monomials in the positive top part; no separability is needed.

The source family is the Helffer–Robert–Wang [2] and Aboud–Robert [3] spectral-existence question, in the exact quadratic Schrödinger form. The work of F. Aboud [4] directly addresses quasi-homogeneous and quasi-elliptic nonlinear operators in odd dimensions; its actual Theorems 4.1 and 5.1 use conditions on symbols/trace coefficients for special cases. In particular its Theorem 5.1 is conditional on an explicit nonzero coefficient. We credit its results on those models and do not equate its general pseudodifferential symbol assumptions with the present concrete polynomial pencil. Aboud–Jauberteau–Robert [5], introduction, explicitly mentions quasi-homogeneous positive polynomial examples with even total dimension as prior results. The present contribution is the unconditional odd-dimensional positive leading-polynomial class and full algebraic counting exponent (2), by the real-axis determinant method of [1].

## 2. Anisotropic coercivity and scaling

Define the continuous coercive gauge
\[
 \rho(y)=\sum_{i=1}^d |y_i|^{m_i}.
\]
Its level surface \(\{\rho=1\}\) is compact. Using (1) and \(\rho(D_r y)=r\rho(y)\), the positive minimum and finite maximum of \(Q\) on this level surface give
\[
 c\rho(y)\le Q(y)\le C\rho(y).
 \tag{3}
\]
A monomial of weighted degree \(\beta<1\) is bounded in absolute value by \(\rho(y)^\beta\) when it is not constant, since \(|y_i|^{m_i}\le\rho(y)\), and at \(y=0\) by continuity. Thus every such monomial is bounded by \(1+\rho(y)\). It follows that
\[
 P_R(y)=R^{-1}P(D_R y)\to Q(y)\quad\text{locally uniformly},\qquad
 c_0(1+\rho(y))\le P_R(y)+1\le C_0(1+\rho(y))
 \tag{4}
\]
for every sufficiently large \(R\), with constants independent of \(R,y\). Indeed the lower weighted monomial coefficients acquire factors \(R^{\beta-1}\to0\); absorb their sum into half the leading positive bound and half the constant. This argument allows arbitrary negative lower terms.

Under unitary dilation \(x=D_Ry\) and division by \(R^2\) the pencil becomes
\[
 B_R(z)=-\sum_{i=1}^d h_i^2\partial_{y_i}^2+(P_R-z)^2,\qquad
 h_i=R^{-1-w_i}.
 \tag{5}
\]
Put
\[
 \mathfrak h=\prod_{i=1}^d h_i=R^{-d-\mu},\qquad
 H_R=B_R(-1),\quad
 U_R(z)=-2(z+1)P_R+z^2-1,\quad
 T_R(z)=I+H_R^{-1/2}U_R(z)H_R^{-1/2}.
 \tag{6}
\]
The reference is uniformly bounded below by \(c_0^2\) and is confining. The form-domain isomorphism, compactness of the sandwich for every fixed \(R\), and exact multiplicity arguments of [1, §§2–3] apply without change to (5)–(6): the gradient form is now a fixed strictly positive diagonal combination of coordinate derivatives for each \(R\), and (4) supplies exactly the compact exterior estimate. The weak-form chains and the fixed strong-domain chains are the same because the first and second spectral derivatives are multiplication operators mapping the form domain into \(L^2\). Unitary dilation and division by \(R^2\) preserve local characteristic multiplicities. We now check explicitly every estimate in the parent proof that depends on isotropic scaling.

## 3. Exact anisotropic Schatten and near-zero estimates

For real \(V_R\) with \(|V_R(y)|\le C(1+\rho(y))\), take
\[
 J_R=H_R^{-1/2}V_R H_R^{-1/2}.
\]
It is compact selfadjoint, with uniform operator norm bound. Exact negative-index comparison gives
\[
 \#\{\lambda(J_R)>\epsilon\}
 =n_-(\epsilon H_R-V_R),\quad
 \#\{\lambda(J_R)<-\epsilon\}
 =n_-(\epsilon H_R+V_R).
 \tag{7}
\]
The anisotropic version of the classical CLR inequality follows by the exact linear change of variables \(y_i=h_i x_i\) (with its unitary \(L^2\) normalization):
\[
 n_-\left(-a\sum_i h_i^2\partial_{y_i}^2+W(y)\right)
 \le C_d a^{-d/2}\,\mathfrak h^{-1}
         \int_{\mathbb R^d}(W_-)^{d/2}dy,\qquad a>0.
 \tag{8}
\]
In the counting problem (7) divide by \(\epsilon\). The negative part of the potential \((P_R+1)^2\mp \epsilon^{-1} V_R\) can be nonzero only when
\(1+\rho(y)\le C/\epsilon\), with depth bounded by \(C'\epsilon^{-2}\), as follows from (4). The sublevel volume is exact:
\[
 |\{\rho<L\}|=L^\mu |\{\rho<1\}|
 \tag{9}
\]
by \(D_L\). Consequently (8)–(9) give
\[
 \#\{|\lambda(J_R)|>\epsilon\}
 \le C\mathfrak h^{-1}\epsilon^{-d-\mu},\qquad0<\epsilon\le1.
 \tag{10}
\]
This includes \(V_R=P_R\) or \(1\). For integer \(p>d+\mu\), the Schatten integral then gives
\(\|J_R\|_{\mathfrak S_p}^p\le C_p\mathfrak h^{-1}\), also using the uniform norm bound.

In particular \(K_R(z)=T_R(z)-I\) is an entire Schatten polynomial of degree at most two, and its regularized determinant satisfies
\[
 F_R(z)=\det\nolimits_p T_R(z),\quad F_R(-1)=1,\quad
 \log|F_R(z)|\le C_p\mathfrak h^{-1}(1+|z|)^{2p}.
 \tag{11}
\]
All zeros correspond exactly to the characteristic values counted in (2), after rescaling \(\lambda=Rz\), with their algebraic multiplicities, by the same analytic Schur and root-chain characterization as in [1]. For real \(s\), \(T_R(s)>0\) by its exact form and compact perturbation of the identity, since a zero vector in the nonnegative gradient-plus-potential form must be zero in \(L^2\). Thus \(F_R(s)>0\) as before.

Uniformly for \(s\) in a compact interval and \(0<t\le1/2\),
\[
 \#\{\lambda(T_R(s))<t\}
 =n_-\left(-(1-t)\sum_i h_i^2\partial_{y_i}^2
                 +(P_R-s)^2-t(P_R+1)^2\right).
\]
The potential's negative part requires \(|P_R-s|<\sqrt t\,|P_R+1|\), implying a uniform bound on \(|P_R|\); it is therefore supported on a fixed gauge sublevel by (4), and is at most \(C t\). Applying (8) proves
\[
 \mathfrak h\,\#\{\lambda(T_R(s))<t\}\le C t^{d/2}.
 \tag{12}
\]
This is the exact uniform logarithmic endpoint estimate in anisotropic scaling. No coordinate is approximated by a common \(h\).

## 4. Principal spectral measure and logarithm

The phase-space ratio expressed in the scaled dual variables is
\[
 \tau_s(y,\xi)=\frac{|\xi|^2+(Q(y)-s)^2}{|\xi|^2+(Q(y)+1)^2}.
 \tag{13}
\]
For each \(0<t<1\) the negative index of \(B_R(s)-tH_R\) equals the number of eigenvalues of \(T_R(s)\) strictly below \(t\). For \(t>1\), the negative index of \(tH_R-B_R(s)\) equals the number strictly above \(t\). Each is a scalar operator \(-a\sum_i h_i^2\partial_{y_i}^2+W_R\), with fixed \(a=|t-1|>0\), a potential locally uniformly converging to the same expression with \(P_R\) replaced by \(Q\), and negative part supported on a fixed compact set by (4). The scalar bracketing rule is now
\[
 \mathfrak h\, n_-\left(-a\sum_i h_i^2\partial_{y_i}^2+W_R\right)
 \longrightarrow (2\pi)^{-d}|\{(y,\xi):a|\xi|^2+W(y)<0\}|.
 \tag{14}
\]
To see this, exactly as in [1, §5], bracket on a fixed large cube containing all possible negative parts, with exterior Neumann form nonnegative, and subdivide into finitely many small cubes. Freeze the potential between local infimum and supremum. For a constant potential \(W_0\) in a cube of side \(L\), the Dirichlet kinetic eigenvalues are exactly \(a\pi^2\sum_i(h_i n_i/L)^2\), \(n_i\ge1\), and Neumann uses \(n_i\ge0\). The resulting weighted rectangular-lattice Riemann sums, multiplied by \(\prod_i h_i\), converge as every \(h_i\to0\) to the positive-orthant \(\xi\)-ball volume times the spatial volume and \((2\pi)^{-d}\) after the orthant factors. Both boundary conventions have the same limit: each excluded zero-coordinate slice has vanishing normalized mass (one extra factor \(h_i\)), or one can apply directly Riemann integrability of the orthant ball indicator and its measure-zero boundary. The conclusion holds as well when the frozen thresholds converge to zero, by monotonic squeezing using arbitrarily small fixed positive thresholds. For the fixed subdivision, local uniform convergence of \(W_R\) controls the infima and suprema. Then let the subdivisions tend to zero using continuity of \(W\). This proves (14). No bounded ratio of the \(h_i\)'s is needed.

There is no positive-measure phase-space boundary at \(\tau_s=t\) for \(t\ne1\) by the sphere-in-\(\xi\) argument of [1]. We get the same normalized discrete spectral-measure convergence as there, with \(h^d\) replaced by \(\mathfrak h\) and (13) as the limiting symbol.

For \(\ell_p(t)=\log t+\sum_{j=1}^{p-1}(-1)^j(t-1)^j/j\), the endpoint estimates (10), (12) give, respectively,
\[
 \begin{split}
 \mathfrak h\sum_{0<|\lambda(T_R(s))-1|<\delta}
       |\ell_p(\lambda(T_R(s)))|&\le C \delta^{p-d-\mu},\\
 \mathfrak h\sum_{\lambda(T_R(s))<\delta}
       |\ell_p(\lambda(T_R(s)))|&\le C\delta^{d/2}(1+|\log\delta|).
 \end{split}
 \tag{15}
\]
These are obtained by the exact layer integrations in [1, equations (24)–(25)], with the corresponding limiting symbol inequalities inherited from the limiting counts (or direct sublevel volumes). Large \(\lambda(T_R(s))\) are uniformly bounded on every compact \(s\)-interval by (4),(6). Therefore the same truncation proof, with (14) in place of its isotropic lattice count, yields
\[
 \mathfrak h\log F_R(s)\longrightarrow
 (2\pi)^{-d}\int_{\mathbb R^{2d}}\ell_p(\tau_s)\,dy\,d\xi
 \tag{16}
\]
for every real \(s\), and uniform boundedness of both absolute expressions on compact \(s\)-intervals. This supplies the exact dominated-convergence hypotheses for the real-axis test.

## 5. Nonzero averaged logarithm and algebraic count

Choose the real compactly supported smooth \(\varphi\) of [1, equation (28)] with vanishing moments through degree \(2p\), nonnegative and nonzero on the positive part of its support, and with the remainder of its support on the negative axis. These are exact polynomial cancellations, independent of the scaling. The determinant corrections in (16) and the symbol denominator are annihilated by these moments, leaving the grouped integral of \(\log(|\xi|^2+(Q(y)-s)^2)\). The odd-dimensional integration in the **unscaled \(\xi\) coordinates of the limiting principal ratio (13)** is exactly the one in [1, equations (31)–(34)], including its absolute Fubini justification and nonzero constant \(-\pi^{d/2}\Gamma(-d/2)\). It depends only on the physical dimension \(d\), which is still odd, not the gauge-volume exponent \(\mu\). Hence
\[
 \begin{split}
 \mathfrak h\int_{\mathbb R}\varphi(s)\log F_R(s)\,ds
 &\longrightarrow J_\rho\\
 J_\rho&=-2(2\pi)^{-d}\pi^{d/2}\Gamma(-d/2)
   \int_{\{Q<1\}}(1-Q(y))^d\,dy
   \int_0^\infty s^{d+\mu}\varphi(s)\,ds
 \ne0.
 \end{split}
 \tag{17}
\]
Indeed \(|Q-s|^d=(Q-s)^d+2(s-Q)_+^d\) for odd \(d\); the polynomial part cancels and the positive bump gives a strictly positive spatial integral of the remainder. Weighted homogeneity of \(Q\) under \(D_s\) gives
\(\int_{\{Q<s\}}(s-Q)^d=s^{d+\mu}\int_{\{Q<1\}}(1-Q)^d\). All integrals after grouping are absolutely convergent by (15) and (16), as in [1]. In particular the absolute unnormalized averaged logarithm is at least \(c_1\mathfrak h^{-1}\) for large \(R\).

Finally apply precisely the argument of [1, §7] to \(D_R(w)=F_R(w-1)\) with \(n_0=2p\). Its growth (11) gives Jensen
\[
 n_R(A)\le C\mathfrak h^{-1} A^{2p}\qquad(A\ge1).
\]
Its Hadamard polynomial and the correction powers in the canonical product are killed by the test moments. Each zero \(\zeta\) contributes the bounded-nearby logarithmic integral \(\int\varphi(s)\log|s+1-\zeta|\,ds\); the absolute far contribution is \(O_\varphi(|\zeta|^{-2p-1})\). Dyadic summation bounds the tail \(|\zeta|>A\) by \(C_\varphi\mathfrak h^{-1}/A\). Taking a fixed sufficiently large \(A\), the nonzero limit (17) forces \(n_R(A)\ge c_2\mathfrak h^{-1}\). The relation \(\lambda=R(\zeta-1)\) converts this to \(N_P((A+1)R)\ge c_2R^{d+\mu}\), whereas \(N_P(R)\le n_R(2)\le CR^{d+\mu}\). This is exactly (2), for all large real \(R\).

Finally \(P\) is confining by (3)–(4) and is bounded below. The fixed form is compactly embedded in \(L^2\), and the unchanged linearization equivalence establishes the algebraic multiplicities and discreteness. For the Schwartz property, \(\rho(y)\ge c|y|^{m_{\min}}-C\) with \(m_{\min}=\min_i m_i\ge2\); hence the real part of \((P-\lambda)^2\) is bounded below by \(c\langle y\rangle^{2m_{\min}}-C_\lambda\). The weighted identity [1, equation (49)] therefore bootstraps all polynomial \(L^2\) weights in increments \(m_{\min}\), and ordinary translated local elliptic estimates with the polynomial potential then bootstrap all weighted derivatives exactly as in [1, §8]. Thus the eigenfunctions are Schwartz, also for the quasi-homogeneous class. Real eigenvalues are excluded by positivity of the gradient-plus-real-square form as before.

## References and proof status

[1] *The Helffer–Robert–Wang polynomial-pencil conjecture: logarithmic determinant counting in every odd dimension*, companion manuscript, Theorem 1 and §§2–8, January 2, 2027. Its mathematical core was independently cold-reviewed before developing this extension. Canonical immutable parent publication: https://github.com/blakestone-x/math/blob/dc57fd010c6b799f433e891d342599ca8e333725/Mathematical-Physics/HelfferRobertWang-AboudRobert-PositiveEllipticPolynomialPencil-OddDimensions-FullNonlinearEigenvalueCountingOrder-20270102/paper.pdf . This companion explicitly depends on that theorem's determinant mechanism.

[2] B. Helffer, D. Robert, X. P. Wang, *Semiclassical analysis of a nonlinear eigenvalue problem and nonanalytic hypoellipticity*, Algebra i Analiz 16(1) (2004), 320–334; St. Petersburg Math. J. 16(1) (2005), 285–296, arXiv:math/0304201v1. https://arxiv.org/pdf/math/0304201

[3] F. Aboud, D. Robert, *Asymptotic expansion for nonlinear eigenvalue problems*, J. Math. Pures Appl. 93 (2010), 149–162, arXiv:0903.0919v1, especially introduction and §5. https://arxiv.org/pdf/0903.0919

[4] F. M. Aboud, *Existence of solution for some quasi-homogenous and quasi-elliptic Nonlinear Eigenvalue Problems*, ZANCO Journal of Pure and Applied Sciences 31(s2) (2019), 70–80, DOI 10.21271/ZJPAS.31.s2.9, actual Theorems 4.1 and 5.1, original full article https://pdfs.semanticscholar.org/612e/38b1199e54c738a27ad155e0a603541587c7.pdf . Its earlier distinct positive trace criteria and broader pseudodifferential setting are explicitly credited.

[5] F. Aboud, F. Jauberteau, D. Robert, *Numerical approaches to compute spectra of non-self adjoint operators in dimensions two and three*, arXiv:2412.02465v1, introduction. https://arxiv.org/html/2412.02465v1

This companion extends the same exact determinant argument to variable coordinate exponents. Current targeted quasi-homogeneous literature searches found the primary antecedents [4,5], but no matching unconditional positive quasi-homogeneous odd-dimensional polynomial-pencil counting theorem at the full exponent. Fresh live full-record screening at 00:57 UTC on 2 January 2027 of WRS 14,045 and AIRR 5,303 records found no matching quasi-homogeneous/pencil/nonlinear-eigenvalue/Aboud cross-alias. The root's complete repository gate at parent commit dc57fd010c6b799f433e891d342599ca8e333725 found only the already credited ordinary homogeneous parent. Independent root and two proof specialists cold-reconstructed the full 17,402-byte mathematical companion, including anisotropic CLR, gauge scaling, lattice bracketing without any bounded ratio assumption, and spectral determinant transfer, without finding a gap. No claim of a precise Weyl constant, arbitrary quasi-elliptic pseudodifferential extension, or complete root system is made.
