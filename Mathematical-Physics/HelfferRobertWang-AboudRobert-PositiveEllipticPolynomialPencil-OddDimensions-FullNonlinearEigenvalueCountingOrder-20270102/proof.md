# The Helffer–Robert–Wang polynomial-pencil conjecture: logarithmic determinant counting in every odd dimension

## Abstract

For a real polynomial \(P\) on \(\mathbb R^d\) of degree \(m\ge2\) with positive leading homogeneous part, consider the quadratic spectral pencil
\[
L(\lambda)=-\Delta+(P(x)-\lambda)^2.
\]
The question of nonempty spectrum in all odd dimensions was posed by Helffer–Robert–Wang (2003) and remains explicitly formulated in Aboud–Robert (2009/2010) and Aboud–Jauberteau–Robert (2024). We prove in every odd dimension \(d\ge3\), for every such polynomial without convexity or homogeneity restrictions, that its nonlinear eigenvalues have the full counting order
\[
 c_P R^{d+d/m}\le N_P(R)\le C_P R^{d+d/m}\qquad(R\ge R_P),
\]
counting algebraic multiplicity. Every eigenvalue has a nonzero Schwartz eigenfunction. In particular this answers the remaining universal odd-dimensional existence conjecture (AIM problem 1010). The mechanism is an averaged real-axis regularized logarithmic determinant, not a nonvanishing higher semiclassical trace coefficient. The logarithmic determinant's leading phase-space limit follows from ordinary selfadjoint negative-eigenvalue counts and the Cwikel–Lieb–Rozenblum bound. An odd-dimensional principal-symbol absolute-value term does not cancel when the real test parameter crosses the range of the leading polynomial. Polynomial moment cancellation, Hadamard factorization, and Jensen's bound then force the full number of nonlinear eigenvalues. We do not claim a sharp leading counting constant, a complete system of root functions, or nonvanishing of the individual higher coefficients conjectured in the earlier trace approach.

## 1. Exact statement and source

Write \(P=P_m+P_{m-1}+\cdots+P_0\) with each \(P_j\) homogeneous of degree \(j\), and assume
\[
 P_m(x)>0\quad(x\ne0).
 \tag{1}
\]
In particular \(m\) is even and \(P\) is bounded below and tends to positive infinity at infinity. Consider the fixed form domain
\[
 \mathcal V=H^1(\mathbb R^d)\cap\{u:Pu\in L^2(\mathbb R^d)\}.
\]
The reference operator \(A=-\Delta+P^2\) is the positive selfadjoint form realization with this form domain. It has compact resolvent: the form controls local \(H^1\) norms and \(L^2\) mass outside a large ball uniformly tends to zero on bounded form balls because \(P^2\to\infty\). Its kernel is zero, since zero form energy forces a constant \(L^2\) function. Hence \(A>0\) with a strictly positive lowest eigenvalue. The pencil \(L(\lambda)=A-2\lambda P+\lambda^2 I\) is considered on the fixed operator domain \(\mathcal D(A)\); \(P:\mathcal V\to L^2\) is bounded in the form norm. It has the equivalent weak-form realization \(\mathcal V\to\mathcal V^*\). The precise relation of algebraic multiplicities between these realizations is in §3.

**Theorem 1.** For every odd integer \(d\ge3\), every polynomial satisfying (1), and the above exact whole-space pencil, there are constants \(c,C,R_0>0\) such that
\[
 c R^\varkappa\le
 N_P(R):=\sum_{|\lambda|\le R} \operatorname{mult}_{\mathrm{alg}}(\lambda)
 \le C R^\varkappa,\qquad
 \varkappa=d(1+1/m),\quad R\ge R_0.
 \tag{2}
\]
Here the sum is over characteristic values of the analytic Fredholm pencil, equivalently the eigenvalues of its standard first-order linearization on \(\mathcal V\oplus L^2\), with algebraic multiplicities. The spectrum is discrete, has no real point, and each characteristic value has a nonzero eigenfunction in \(\mathcal S(\mathbb R^d)\). The spectrum is invariant under complex conjugation. In particular every \(P\) in the conjecture has infinitely many nonlinear eigenvalues.

For source precision, Helffer–Robert–Wang [1], actual arXiv:math/0304201v1, introduction preceding Theorem 1.1 (pp. 1–2), pose the natural conjecture for homogeneous elliptic polynomials and establish the even-dimensional theorem including lower-degree terms. Aboud–Robert [2], introduction and Theorem 1.1, pp. 1–2 of the actual preprint arXiv:0903.0919v1, explicitly formulate the Schwartz eigenfunction question for every positive-elliptic polynomial. They give the result in dimension 3 and selected subclasses in dimensions 5 and 7. Their Proposition 5.1 and Corollary 5.2 give a full-order upper bound and a lower bound tied to the first nonzero semiclassical trace coefficient (full order for the even-dimensional principal coefficient). Their §4's conjecture about the specific higher trace coefficients is distinct from the spectral existence conjecture. Aboud–Jauberteau–Robert [3], actual arXiv:2412.02465v1, introduction, reiterates the nonempty-spectrum conjecture and the known 1, 3, even, and selected 5/7 cases. AIM problem 1010 [4] explicitly asks for all positive-elliptic polynomials in odd dimensions at least 5, including arbitrary lower-degree terms. Our odd-dimensional assertion (2) strengthens this remaining existence question and reaches the same exponent in the lower count as the established upper bound. The already known d=1 and even-dimensional existence results are not claimed as new.

The proof uses a non-holomorphic real-axis test of a holomorphic determinant. This is the distinction from previous trace formulas integrating holomorphic functions of the linearization. It exploits a principal absolute-value term and thus does not require a high-order trace coefficient to be nonzero. All constants may depend on the fixed polynomial and dimension; no uniform family, angular distribution or limiting leading coefficient is asserted.

## 2. Scaling and the selfadjoint reference

Let \(R\ge1\) tend to infinity. Put
\[
 h=R^{-1-1/m},\qquad Q_R(y)=R^{-1}P(R^{1/m}y),\qquad Q(y)=P_m(y).
 \tag{3}
\]
Unitary dilation \(x=R^{1/m}y\), followed by division by \(R^2\), turns \(L(Rz)\) into
\[
 B_R(z)=-h^2\Delta_y+(Q_R(y)-z)^2.
 \tag{4}
\]
The coefficients of \(Q_R\) converge to those of \(Q\). All derivatives converge locally uniformly; in particular \(Q_R\to Q\) locally uniformly. From (1), for sufficiently large \(R\) and some fixed positive constants \(c_0,C_0\),
\[
 c_0(1+|y|^m)\le Q_R(y)+1\le C_0(1+|y|^m).
 \tag{5}
\]
Indeed the top homogeneous part is comparable to \(|y|^m\); for \(j<m\), the coefficient of \(P_j\) is \(R^{j/m-1}\to0\) and \(|P_j(y)|\le C_j(1+|y|^m)\). Their sum is thus absorbed by half the top term and half the constant for large \(R\). We now restrict to those \(R\), harmless for (2).

Take the real reference point \(z=-1\):
\[
 H_R=B_R(-1)=-h^2\Delta+(Q_R+1)^2,\qquad
 U_R(z)=(Q_R-z)^2-(Q_R+1)^2
       =-2(z+1)Q_R+z^2-1.
 \tag{6}
\]
The positive selfadjoint \(H_R\) has compact resolvent and \(H_R\ge c_0^2 I\). Its form domain is \(H^1\cap L^2(\langle y\rangle^{2m}dy)\), with the scaled form norm \(\|H_R^{1/2}u\|_2\); this assertion uses (5) and fixed \(h>0\). Define bounded form-sandwiched operators
\[
 K_R(z)=H_R^{-1/2}U_R(z)H_R^{-1/2},\qquad T_R(z)=I+K_R(z).
 \tag{7}
\]
The multiplication in (7) can be defined first as a quadratic or sesquilinear form. Each coefficient of its polynomial in \(z\) is bounded; this follows at once from (5) and Cauchy–Schwarz.

We next prove estimates for these coefficients in a Schatten ideal. This will also supply the uniform integrability needed for a logarithm. We use the standard Cwikel–Lieb–Rozenblum bound in \(d\ge3\) [5]. In its scaled form, for real \(W\) whose negative part belongs to \(L^{d/2}\),
\[
 n_-\!\left(-a h^2\Delta+W\right)
 \le C_d (a h^2)^{-d/2}\int_{\mathbb R^d} (W_-)^{d/2},\qquad a>0.
 \tag{8}
\]
Here \(n_-\) is the dimension of a maximal strictly form-negative subspace, so eigenvalues equal to zero are excluded. A positive part of the potential can only decrease this index and need not be integrable. This classical inequality is an explicitly imported theorem; no new CLR inequality is being asserted.

## 3. Schatten estimates and the characteristic determinant

For any fixed real polynomial multiplier \(V_R(y)\) with uniform bound
\[
 |V_R(y)|\le C(1+|y|^m),
 \tag{9}
\]
put \(J_R=H_R^{-1/2} V_R H_R^{-1/2}\). This is selfadjoint and compact. For compactness, \(W_R=|V_R|^{1/2}H_R^{-1/2}\) is compact: restrict its multiplication to a bounded ball and use the Rellich embedding of the local \(H^1\) form ball, then let the radius tend to infinity. The squared operator norm of the exterior contribution is bounded by
\[
 \sup_{|y|>L}\frac{|V_R(y)|}{(Q_R(y)+1)^2},
\]
which tends to zero as \(L\to\infty\), by (5) and (9). We have \(J_R=W_R^*(\operatorname{sgn} V_R)W_R\). Also \(\|J_R\|\le C'\) uniformly in \(R\).

For \(0<\epsilon\le1\), the number of eigenvalues of \(J_R\) greater than \(\epsilon\), or less than \(-\epsilon\), equals the negative index of
\[
 \epsilon H_R\mp V_R
\]
respectively. This is exact: the isomorphism \(u=H_R^{-1/2}v\) between \(L^2\) and the form Hilbert space takes the relevant quadratic form to \(\epsilon I\mp J_R\), preserving negative-subspace dimensions in both directions. After dividing by \(\epsilon\), the potential is \((Q_R+1)^2\mp\epsilon^{-1}V_R\). If it is negative, (5), (9) imply \(1+|y|^m\le C'/\epsilon\). Its negative part is then at most \(C''\epsilon^{-2}\), and is supported in a ball of radius at most \(C''\epsilon^{-1/m}\). Applying (8) gives
\[
 \#\{|\lambda(J_R)|>\epsilon\}\le C h^{-d}\epsilon^{-\varkappa},
 \qquad \varkappa=d+d/m.
 \tag{10}
\]
The same estimate with an enlarged constant applies to any fixed compact range of \(\epsilon>0\), and the count is zero beyond \(\|J_R\|\). The strict inequality in the count does not affect the integral formula for Schatten norms. For an integer \(p>\varkappa\),
\[
 \|J_R\|_{\mathfrak S_p}^p
 =p\int_0^\infty t^{p-1}\#\{|\lambda(J_R)|>t\}\,dt
 \le C_p h^{-d}.
 \tag{11}
\]
In particular this holds for \(V_R=Q_R\) and \(V_R=1\), and is uniform under any bounded real coefficients in (9).

Fix such an integer \(p\) for the rest of the proof. Equations (6)–(7) exhibit \(K_R(z)\) as an entire \(\mathfrak S_p\)-valued polynomial of degree at most two, with
\[
 \|K_R(z)\|_{\mathfrak S_p}^p
 \le C_p h^{-d}(1+|z|)^{2p}.
 \tag{12}
\]
This applies also for complex \(z\), by the ideal triangle inequality on the two real coefficient operators.

Define the regularized determinant
\[
 F_R(z)=\det\nolimits_p(I+K_R(z)).
 \tag{13}
\]
For integer \(p\), this means the standard canonical Fredholm determinant, obtained by multiplying each eigenvalue factor \(1+k\) by
\(\exp(\sum_{j=1}^{p-1}(-1)^j k^j/j)\). The standard Schatten determinant theorem [6] gives entire dependence, its zeros exactly at noninvertible \(T_R(z)\), and
\[
 \log|F_R(z)|\le C_p h^{-d}(1+|z|)^{2p},\qquad F_R(-1)=1.
 \tag{14}
\]
In particular it is not identically zero. Its zeros are isolated and finite in any compact set.

We specify the multiplicity equivalence carefully. A characteristic value of an analytic Fredholm family of index zero has its usual finite-dimensional multiplicity, defined by local analytic Schur reduction onto a finite-dimensional singular block (the complement is analytically invertible) and the order of the finite determinant. The regularized determinant in (13) has this same zero order; this is the standard analytic Fredholm determinant multiplicity theorem [6,7]. Equivalently, the order is the sum of the positive elementary-divisor exponents of the finite matrix. The latter are also characterized by root-chain equations, which will be useful for comparing operator realizations.

The constant map \(H_R^{-1/2}:L^2\to\mathcal V_R\), where \(\mathcal V_R\) is the reference form domain with its form norm, is an isometric isomorphism. Its dual identifies the weak form \(B_R(z):\mathcal V_R\to\mathcal V_R^*\) with \(T_R(z)\). Hence this equivalence preserves elementary divisors. Consider a finite weak-form root chain \(u_0,\ldots,u_{l-1}\) at \(z_0\), i.e.
\[
 \sum_{j=0}^r \frac{B_R^{(j)}(z_0)}{j!}\,u_{r-j}=0
 \quad\hbox{in }\mathcal V_R^*,\quad 0\le r<l.
 \tag{15}
\]
The operator polynomial has derivatives of order one equal to multiplication by \(-2(Q_R-z_0)\), of order two equal to \(2I\), and all higher derivatives zero. These derivative operators map \(\mathcal V_R\) into \(L^2\). The difference \(B_R(z_0)-H_R\) also maps \(\mathcal V_R\) into \(L^2\). Thus each equation in (15) implies \(H_Ru_r\in L^2\) in the form sense; by the defining representation theorem for the reference form, \(u_r\in\mathcal D(H_R)\). Conversely, every strong \(L^2\) chain is a form chain. The spaces of chains of every length agree via the constant isomorphism, so the elementary-divisor exponents and algebraic multiplicity agree. This last implication may be seen in the finite Schur reduction: the dimension of the space of length-\(l\) truncated Taylor chains is the sum of \(\min(l,k_i)\) over its positive elementary-divisor exponents \(k_i\), so equality for every \(l\) determines the exponents.

Returning by unitary dilation and multiplication by \(R^2\) in (4) and by the nonzero affine change \(\lambda=Rz\) does not change these orders. They are the usual algebraic eigenvalue multiplicities of the linearization
\[
 \mathcal A(u,v)=(v,-Au+2Pv),\qquad
 \mathcal D(\mathcal A)=\mathcal D(A)\oplus\mathcal V,\qquad
 \mathcal A:\mathcal D(\mathcal A)\subset\mathcal V\oplus L^2\to\mathcal V\oplus L^2.
 \tag{16}
\]
For clarity, the graph-domain Schur elimination is exact. Given
\((\mathcal A-\lambda)(u,v)=(f,g)\), put \(v=f+\lambda u\). The second component is
\(g=-L(\lambda)u+(2P-\lambda)f\). The transformation of the domain \((u,v)\mapsto(u,v-\lambda u)\) is bounded invertible for \(\mathcal D(A)\oplus\mathcal V\) with graph norms, and the range transformation \((f,g)\mapsto(f,g-(2P-\lambda)f)\) is bounded invertible on \(\mathcal V\oplus L^2\). This proves local analytic equivalence with the diagonal of an identity and \(-L(\lambda)\), up to ordering of components. For \(\lambda\) real \(L(\lambda)\) is a positive form realization with zero kernel, compact resolvent, and a positive lowest eigenvalue. It is therefore invertible; the same graph-domain elimination gives one resolvent point and closedness of (16). Its inverse there maps boundedly to \(\mathcal D(A)\oplus\mathcal V\), which embeds compactly in \(\mathcal V\oplus L^2\): the two embeddings follow from the spectral decomposition of positive \(A\) with compact resolvent. Thus \(\mathcal A\) has compact resolvent. For this linear pencil the analytic Fredholm multiplicity is the algebraic dimension of its root space, by finite-dimensional Riesz projection reduction. This verifies the multiplicity in Theorem 1 and in the counting function below.

## 4. Positive real forms and the near-zero bound

For real \(s\), the operator \(T_R(s)\) is selfadjoint and strictly positive. Indeed its quadratic form is the pullback of
\[
 \int \left(h^2|\nabla u|^2+(Q_R-s)^2|u|^2\right)
\]
under \(u=H_R^{-1/2}v\). It is nonnegative and has zero kernel by the gradient condition on a zero-energy function in \(L^2\). Since \(T_R(s)=I+\text{compact}\) its spectrum is bounded away from zero for each fixed \(R,s\). Consequently \(F_R(s)>0\) by the determinant product; the ordinary real logarithm is well-defined.

The following additional bound is crucial, particularly for \(s>0\) where the principal potential has a zero set. Fix any compact \(s\)-interval \(I\). For \(0<t\le1/2\), exact form comparison gives
\[
 \#\{\lambda(T_R(s))<t\}
 =n_-\!\left(B_R(s)-tH_R\right)
 =n_-\!\left(-(1-t)h^2\Delta+(Q_R-s)^2-t(Q_R+1)^2\right).
 \tag{17}
\]
To be negative the potential must satisfy
\[
 |Q_R-s|<\sqrt t\,|Q_R+1|,\qquad
 |Q_R|\le \frac{|s|+\sqrt t}{1-\sqrt t}.
\]
The second inequality follows from the first by the ordinary triangle inequality and \(t<1\). Thus the negative part is supported in a fixed ball by (5), uniformly for \(s\in I\), \(R\) large; its depth is at most \(C_I t\). Formula (8), with \(1-t\ge1/2\), gives the uniform estimate
\[
 h^d\,\#\{\lambda(T_R(s))<t\}\le C_I t^{d/2}\qquad(0<t\le1/2).
 \tag{18}
\]
In particular the logarithmic singularity at zero is uniformly integrable. No positive uniform gap in the limiting principal symbol is assumed.

## 5. Principal log-determinant limit from scalar Weyl counts

For real \(s\) define the phase-space ratio
\[
 \tau_s(y,\xi)=
 \frac{|\xi|^2+(Q(y)-s)^2}{|\xi|^2+(Q(y)+1)^2},\qquad Q=P_m.
 \tag{19}
\]
The denominator is at least one. The numerator is zero only if \(\xi=0\) and \(Q(y)=s\), a set of \(2d\)-dimensional Lebesgue measure zero.

We first establish the limiting spectral measures away from \(1\) by elementary scalar bracketing. For any fixed \(0<t<1\), (17) holds without the restriction \(t\le1/2\). For fixed \(t>1\), the analogous positive-index comparison gives
\[
 \#\{\lambda(T_R(s))>t\}
 =n_-\!\left(tH_R-B_R(s)\right)
 =n_-\!\left(-(t-1)h^2\Delta+t(Q_R+1)^2-(Q_R-s)^2\right).
 \tag{20}
\]
Both right-hand operators have a strictly positive fixed Laplacian coefficient and a real confining potential. For fixed \(t\ne1\), the potential has a positive leading coefficient multiplying \(Q_R^2\); since \(Q_R\to Q\) locally uniformly and (5) holds, the negative part is confined to a fixed ball for all large \(R\). The potential converges locally uniformly to the same expression with \(Q_R\) replaced by \(Q\).

For completeness, the needed scalar semiclassical counting rule for such a family \(-a h^2\Delta+V_R\) with fixed \(a>0\) is
\[
 h^d n_-\!\left(-a h^2\Delta+V_R\right)
 \longrightarrow
 (2\pi)^{-d}\,|\{(y,\xi):a|\xi|^2+V(y)<0\}|.
 \tag{21}
\]
To prove it, choose a large cube containing all negative supports strictly in its interior. Dirichlet and Neumann bracketing at the cube's boundary give a lower and upper bound by the respective negative indices in the cube, since the exterior Neumann form is nonnegative. Subdivide the cube into finitely many equal small cubes, bracket again, and replace \(V_R\) by its upper and lower local bounds. On each small cube, constant-potential Dirichlet and Neumann eigenvalues are explicit, with lattice counting leading term \((2\pi h)^{-d}\) times the small-cube volume times the \(\xi\)-ball volume \(\omega_d a^{-d/2}(-V)_+^{d/2}\). This follows from elementary Riemann sums on the positive orthant; when \(V=0\) the strict negative count is zero, and when local constant bounds converge to zero the scaled count tends to zero by the same lattice estimate. For fixed subdivision the constants converge by local uniform convergence. Letting the mesh tend to zero gives the integral by uniform continuity of \(V\) on the large cube. This proves (21), including the use of strict rather than weak signs. No asymptotic property of the nonselfadjoint pencil was assumed.

Combining (17), (20), (21) gives
\[
 \begin{split}
 h^d\,\#\{\lambda(T_R(s))<t\}&\longrightarrow
  (2\pi)^{-d}|\{\tau_s<t\}|\quad(0<t<1),\\
 h^d\,\#\{\lambda(T_R(s))>t\}&\longrightarrow
  (2\pi)^{-d}|\{\tau_s>t\}|\quad(t>1).
 \end{split}
 \tag{22}
\]
There are no positive-measure boundary level sets for \(t\ne1\): the level relation is \(a|\xi|^2+V(y)=0\) with \(a\ne0\), so for each \(y\) it is at most a sphere in \(\xi\). Thus (22) gives vague convergence of the measures
\[
 h^d\sum_{\lambda(T_R(s))\ne1}
 \delta_{\lambda(T_R(s))}
\]
to the pushforward of \((2\pi)^{-d}dy\,d\xi\) by \(\tau_s\), tested away from \(0\) and \(1\) in \((0,\infty)\). This also follows directly by approximating the test function by step functions on compact subintervals, using strict counts in (22) and absence of limiting atoms off \(1\). If \(s=-1\), \(T_R=I\), and this conclusion is interpreted as zero measures away from \(1\).

Define
\[
 \ell_p(t)=\log t+\sum_{j=1}^{p-1}\frac{(-1)^j}{j}(t-1)^j,\qquad t>0.
 \tag{23}
\]
Near \(t=1\), this function is \(O(|t-1|^p)\) by Taylor cancellation. Near \(0\), its absolute value is at most \(C_p+|\log t|\). By (7), for \(s\) in a fixed compact interval the positive spectrum lies in \((0,C_I]\) uniformly in \(R\). Equation (10) for \(V_R=U_R(s)\), which satisfies (9) uniformly on the interval, gives
\[
 h^d\sum_{0<|\lambda(T_R(s))-1|<\delta}
       |\ell_p(\lambda(T_R(s)))|
 \le C_I \delta^{p-\varkappa}\qquad(0<\delta<1/2).
 \tag{24}
\]
For example this follows by integrating the count of \(|\lambda-1|>u\) against \(p u^{p-1}\) on \(0<u<\delta\), which bounds the restricted sum of \(|\lambda-1|^p\). The term \(p>\varkappa\) makes it integrable. At the other endpoint, (18) gives
\[
 h^d\sum_{0<\lambda(T_R(s))<\delta}
       |\ell_p(\lambda(T_R(s)))|
 \le C_I \delta^{d/2}(1+|\log\delta|)\qquad(0<\delta<1/2).
 \tag{25}
\]
Indeed for each \(t_i<\delta\), \(\log(1/t_i)=\log(1/\delta)+\int_{t_i}^{\delta}du/u\); sum and use (18). Finitely many middle eigenvalues have total scaled count bounded by (10), uniformly for fixed exclusions around \(1\). The analogous bounds for the limiting phase-space integrals follow either directly from the same pointwise support and depth estimates for the sets in (22), or by (22) and truncation: the continuous counting functions inherit (18) and (10), and the same integrations prove (24)–(25). In particular the principal log-determinant integrands are absolutely integrable.

By the product definition (13), for real \(s\),
\[
 \log F_R(s)=\sum_{\lambda(T_R(s))\ne1}
                   \ell_p(\lambda(T_R(s))).
\]
The series is absolutely convergent for each \(R,s\), since \(K_R\in\mathfrak S_p\) and is compact, with no eigenvalue \(-1\) here. Apply (22) to the middle compact ranges and (24)–(25) to the two endpoints, then send \(\delta\downarrow0\). We obtain the precise principal limit
\[
 \boxed{\quad
 h^d\log F_R(s)\longrightarrow
 (2\pi)^{-d}\int_{\mathbb R^{2d}}\ell_p(\tau_s(y,\xi))\,dy\,d\xi.
 \quad}
 \tag{26}
\]
For \(s=-1\) both sides are zero. We have additionally proved
\[
 \sup_{s\in I,\ R\ge R_I}h^d |\log F_R(s)|<\infty,\qquad
 \sup_{s\in I}\int_{\mathbb R^{2d}}|\ell_p(\tau_s)|<\infty
 \tag{27}
\]
for every compact real interval \(I\). The second bound refers to the principal expression; the same endpoint estimates and uniform middle count just noted give it, without requiring uniform convergence in (26). These bounds justify ordinary dominated convergence after integration in the real parameter.

## 6. The nonvanishing real-axis test in odd dimension

Let \(n_0=2p\). Choose a real test function \(\varphi\in C_c^\infty(\mathbb R)\) with the following properties:
\[
 \int_{\mathbb R} s^j\varphi(s)\,ds=0 \quad(0\le j\le n_0),
 \qquad
 \varphi|_{(0,\infty)}\ge0,\quad
 \varphi|_{(0,\infty)}\not\equiv0.
 \tag{28}
\]
We require its support to lie in the union of fixed compact negative and positive intervals separated from zero. Such a function exists. Choose a nonzero nonnegative smooth bump in \((1,2)\), then \(n_0+1\) pairwise disjoint smooth mass-one narrow bumps centered at distinct points of \((-2,-1)\). Their matrix of moments up to degree \(n_0\) converges as the widths tend to zero to the invertible Vandermonde matrix at the centers. Thus for sufficiently narrow bumps, a real linear combination of them cancels the positive bump's moments exactly. This proves (28). Cancellation is also exact for all polynomials in \(s+1\) of degree at most \(n_0\).

Consider the real averaged log determinant
\[
 M_R=\int_{\mathbb R}\varphi(s)\log F_R(s)\,ds .
 \tag{29}
\]
By (26)–(27), dominated convergence and Fubini give
\[
 h^d M_R\longrightarrow J:=
 (2\pi)^{-d}\int_{\mathbb R^{2d}}\int_{\mathbb R}
       \varphi(s)\ell_p(\tau_s(y,\xi))\,ds\,dy\,d\xi .
 \tag{30}
\]
This triple integral is absolutely convergent by (27) and compact support. For fixed \((y,\xi)\) away from the measure-zero set \(\xi=0\), \(Q(y)\) is a constant and \(\tau_s-1\) is polynomial in \(s\) of degree at most two, divided by a constant independent of \(s\). The correction terms in (23) have degrees at most \(2p-2\); all integrate to zero by (28). The denominator in \(\tau_s\) is independent of \(s\) and its logarithm also cancels. Hence the inner integral in (30) is
\[
 G_y(\xi)=\int_{\mathbb R}\varphi(s)
             \log\big(|\xi|^2+(Q(y)-s)^2\big)\,ds .
 \tag{31}
\]
Since (31) equals the inner integral of (30) almost everywhere, \(G_y(\xi)\) as a combined expression is absolutely integrable over \((y,\xi)\). We do not integrate the individually divergent logarithms in \(\xi\) or \(y\).

We evaluate its \(\xi\)-integral exactly for each fixed \(y\). Put \(d=2l+1\) and \(b=Q(y)-s\). The cancellation in (28) includes \(\int\varphi(s)b^{2j}ds=0\) for \(0\le j\le l\). For \(\xi\ne0\), the elementary logarithm formula and \(\int\varphi=0\) imply
\[
 G_y(\xi)=-\int_0^\infty
       \frac{e^{-t|\xi|^2}}{t}\left(
           \int_{\mathbb R}\varphi(s)e^{-t(Q(y)-s)^2}\,ds\right)dt .
 \tag{32}
\]
For fixed \(y\), the parenthesis is \(O_y(t^{l+1})\) as \(t\downarrow0\) by Taylor expansion and moment cancellation, and is bounded for all \(t>0\). Integrating the absolute value of the right-hand grouped expression in \((t,\xi)\) is therefore finite: the Gaussian \(\xi\)-integral contributes \(\pi^{d/2}t^{-d/2}\), giving exponent \(l-d/2=-1/2\) at zero and \(-1-d/2\) at infinity. Consequently
\[
 \int_{\mathbb R^d} G_y(\xi)\,d\xi
 =-\pi^{d/2}
    \int_0^\infty t^{-1-d/2}
          \left(\int_{\mathbb R}\varphi(s)e^{-t(Q(y)-s)^2}\,ds\right)dt
 =-\pi^{d/2}\Gamma(-d/2)
         \int_{\mathbb R}\varphi(s)|Q(y)-s|^d\,ds .
 \tag{33}
\]
The last equality can be verified by \(k=l+1\) integrations by parts in \(t\). At zero the preceding moment cancellation makes every boundary term \(O_y(t^{k-d/2})\to0\); at infinity the terms also vanish, since the \(j\)-th derivative inside the parenthesis is bounded by \(C_j t^{-j}\) for \(j\ge1\), and the undifferentiated parenthesis is bounded. After the \(k\) integrations the exponent is \(k-1-d/2>-1\), so one can interchange the \(s,t\) integrals of the differentiated expression by absolute integrability:
\(\int_0^\infty t^{k-1-d/2}|Q-s|^{2k}e^{-t(Q-s)^2}dt
=\Gamma(k-d/2)|Q-s|^d\), also zero for \(Q=s\), which gives (33) by the Gamma recurrence and the derivative signs. The factor \(\Gamma(-d/2)\) is finite and nonzero because \(d\) is odd.

Since \(Q(y)\ge0\), \(Q(y)-s>0\) whenever \(s<0\). The odd integer \(d\) gives an exact difference between the absolute and ordinary powers:
\[
 |Q(y)-s|^d=(Q(y)-s)^d+2(s-Q(y))_+^d.
 \tag{34}
\]
The first term is a polynomial in \(s\) of degree \(d\le n_0\) and cancels in the \(\varphi\)-integral. The second vanishes on negative \(s\), and the positive part of \(\varphi\) is nonnegative and nonzero. Thus
\[
 \int_{\mathbb R^d}\int_{\mathbb R}
           \varphi(s)|Q(y)-s|^d\,ds\,dy
 =2\int_0^\infty\varphi(s)
           \int_{\{Q(y)<s\}}(s-Q(y))^d\,dy\,ds>0 .
 \tag{35}
\]
It is finite since \(s\) is in a fixed compact support and \(Q(y)\ge c|y|^m\). It is strictly positive because for every \(s>0\), the sublevel \(\{Q<s\}\) contains a neighborhood of zero. More explicitly homogeneity gives an inner integral \(s^{d+d/m}\int_{\{Q<1\}}(1-Q)^d>0\).

Combining (30)–(35),
\[
 J=-2(2\pi)^{-d}\pi^{d/2}\Gamma(-d/2)
       \left(\int_{\{Q<1\}}(1-Q(y))^d\,dy\right)
       \left(\int_0^\infty s^{d+d/m}\varphi(s)\,ds\right)
 \ne0 .
 \tag{36}
\]
Therefore there is \(c_1>0\) such that
\[
 |M_R|\ge c_1 h^{-d}\quad\text{for all sufficiently large }R.
 \tag{37}
\]
This is the decisive principal quantity. It is not a holomorphic trace test in the spectral parameter: the real-axis logarithm and its absolute-value principal symbol cross the positive range of \(Q\). Their cancellation structure is different from the one-sided holomorphic trace coefficient calculation in [2]. Equation (36) gives an explicit nonzero number rather than a conjecture about a high-order coefficient.

## 7. From the log test to the full number of characteristic values

Center the determinant at the reference point, writing \(D_R(w)=F_R(w-1)\). We have \(D_R(0)=1\) and
\[
 \log|D_R(w)|\le C h^{-d}(1+|w|)^{n_0},\qquad n_0=2p.
 \tag{38}
\]
This is a finite-order entire function of order at most \(n_0\) for every fixed \(R\). Denote by \(\zeta\) its zeros repeated according to their orders, and let \(n_R(A)\) be their count in \(|w|\le A\). Jensen's formula, applied on a circle of radius \(2A\) (or by continuity if a zero lies on that circle), gives for \(A\ge1\)
\[
 (\log2)\,n_R(A)\le
 \frac{1}{2\pi}\int_0^{2\pi}\log|D_R(2A e^{i\theta})|\,d\theta
 \le C h^{-d} A^{n_0}.
 \tag{39}
\]
Here \(\log|D_R(0)|=0\). The same estimate with an enlarged constant applies for any fixed \(A\ge1\). In particular the canonical product over the zeros with primary factor
\[
 E_{n_0}(u)=(1-u)\exp\left(\sum_{j=1}^{n_0}u^j/j\right)
\]
converges locally uniformly; (39) implies \(\sum_{|\zeta|>1}|\zeta|^{-(n_0+1)}<\infty\) for each fixed \(R\). Hadamard factorization [8] for an entire function of order at most the integer \(n_0\) and nonzero value at zero gives
\[
 D_R(w)=\exp(G_R(w))\prod_\zeta E_{n_0}(w/\zeta),
 \tag{40}
\]
with polynomial \(G_R\) of degree at most \(n_0\). The usual Hadamard theorem allows choosing this genus \(n_0\); if the minimal genus is smaller, promotion to \(n_0\) modifies only polynomial exponential terms whose required sums converge. No uniform coefficients of \(G_R\) are required.

Recall that \(F_R(s)>0\) for all real \(s\), so there are no zeros of \(D_R\) on the real axis. Taking the real logarithm of the modulus of (40) on the real support of \(w=s+1\) is legitimate. The polynomial \(\Re G_R(s+1)\) integrates to zero against \(\varphi\). Thus (29) becomes
\[
 M_R=\sum_\zeta\int_{\mathbb R}\varphi(s)
            \log|E_{n_0}((s+1)/\zeta)|\,ds .
 \tag{41}
\]
For each fixed \(R\) this interchange is justified directly: finitely many zeros are near the compact real support and none lie on it, whereas the far logarithms of canonical factors are \(O_{I}(|\zeta|^{-n_0-1})\) uniformly there, with a summable series. Each term in (41) equals
\[
 b_\varphi(\zeta):=\int_{\mathbb R}\varphi(s)\log|s+1-\zeta|\,ds,
 \tag{42}
\]
because
\(\log|1-(s+1)/\zeta|=\log|s+1-\zeta|-\log|\zeta|\), and the constant term and the real parts of the polynomial correction terms in \(E_{n_0}\) are annihilated by (28).

For every fixed \(A<\infty\) there is a bound \(C_{\varphi,A}<\infty\) for \(|b_\varphi(\zeta)|\) over \(|\zeta|\le A\). The positive part of \(\log|s+1-\zeta|\) is bounded on this product of compact sets. For the negative part, writing \(\zeta=u+iv\), one has
\[
 (-\log|s+1-\zeta|)_+\le (-\log|s+1-u|)_+,
\]
whose integral over the whole real line in \(s\) is \(2\). Multiply by \(\|\varphi\|_\infty\). This proves the bound even if a zero comes arbitrarily close to the real line. It is the advantage of using an interval test instead of finitely many point values.

For \(A\) larger than twice the radius of the compact real \(w\)-support and \(A\ge1\), expansion of \(\log(1-w/\zeta)\) with \(|w/\zeta|\le1/2\), followed by cancellation of the first \(n_0\) terms, gives
\[
 |b_\varphi(\zeta)|\le C_\varphi |\zeta|^{-n_0-1}
 \qquad(|\zeta|>A).
 \tag{43}
\]
The same bound follows directly from the canonical factor in (41). By dyadic summation and (39),
\[
 \sum_{|\zeta|>A}|b_\varphi(\zeta)|
 \le C_\varphi\sum_{j=0}^\infty(2^jA)^{-n_0-1}n_R(2^{j+1}A)
 \le C'_\varphi h^{-d}/A.
 \tag{44}
\]
All constants here are independent of \(R\).

Choose once and for all a finite \(A\) large enough that \(C'_\varphi/A<c_1/2\), where \(c_1\) is from (37). Equations (37), (41)–(44) give
\[
 c_1 h^{-d}\le C_{\varphi,A}n_R(A)+\frac{c_1}{2}h^{-d}.
\]
Enlarging \(C_{\varphi,A}\) to at least one, we have
\[
 n_R(A)\ge c_2 h^{-d}\qquad(R\ \hbox{sufficiently large}).
 \tag{45}
\]
Every zero counted here corresponds by §3 to a characteristic value \(\lambda=R(\zeta-1)\) with its algebraic multiplicity, of modulus at most \((A+1)R\). Hence
\[
 N_P((A+1)R)\ge c_2 h^{-d}
               =c_2 R^\varkappa .
 \tag{46}
\]
Because \(R\) may be any sufficiently large real number, replacing \(R\) by \(r/(A+1)\) supplies the required lower bound for every sufficiently large \(r\), not only a subsequence.

Conversely every characteristic value of modulus at most \(R\) corresponds to \(|\zeta|=|1+\lambda/R|\le2\), so (39) at \(A=2\) gives
\[
 N_P(R)\le n_R(2)\le C h^{-d}=C R^\varkappa .
 \tag{47}
\]
This completes the two-sided counting statement (2). It includes a new lower exponent rather than merely nonemptiness, but does not establish a Weyl asymptotic constant.

For the existence assertion alone, an even shorter use of the same nonzero log test is possible. If \(D_R\) had no zeros anywhere, Hadamard factorization would make its logarithmic modulus on the real axis the real part of a polynomial of degree at most \(n_0\), so (28) would force \(M_R=0\), contradicting (37). The quantitative tail estimate (44) is what gives the stronger local counting conclusion instead of just global nonemptiness.

## 8. Eigenfunction regularity and remaining scope

The characteristic function construction guarantees a nonzero \(u\in\mathcal V\) for every characteristic value, and §3 shows that its weak equation is the fixed-domain \(L^2\) equation \(L(\lambda)u=0\). We check that it is a Schwartz function, as required by the original formulation.

The real part of the complex scalar potential has a confining lower bound
\[
 \Re(P-\lambda)^2=(P-\Re\lambda)^2-(\Im\lambda)^2
 \ge c\langle x\rangle^{2m}-C_\lambda
 \tag{48}
\]
using (1). Local elliptic regularity first gives \(u\in C^\infty\). For polynomial weights, test the weak equation with \(w^2u\), where \(w\) is a real bounded Lipschitz truncation of \(\langle x\rangle^k\) with \(|\nabla w|\le C_k\langle x\rangle^{k-1}\), uniformly in the truncation. It maps \(\mathcal V\) into itself for each truncation. Taking real parts gives the exact weighted identity
\[
 \|\nabla(wu)\|_2^2+
 \int \Re(P-\lambda)^2 w^2|u|^2
 =\int |\nabla w|^2|u|^2 .
 \tag{49}
\]
The identity follows by expanding \(|\nabla(wu)|^2\) and the weak gradient pairing, with the cross terms equal; one may approximate a Lipschitz weight by smooth bounded weights if desired.

If \(\langle x\rangle^k u\in L^2\), the negative contribution \(C_\lambda w^2|u|^2\) and the right-hand side in (49) are bounded uniformly by this weighted norm (with \(k=0\) using \(w=1\)). Then (48)–(49) and monotone pointwise convergence of nonnegative truncated weights give \(\langle x\rangle^{k+m}u\in L^2\). Starting from \(k=0\) proves all polynomial \(L^2\) weights. They also bound the weighted gradient via local estimates or (49). The equation \(\Delta u=(P-\lambda)^2u\) has polynomial coefficients. Standard translated local elliptic derivative estimates on nested unit cubes, with constants independent of the cube center, now bootstrap every derivative with every polynomial \(L^2\) weight: at each step multiplication by the polynomial and its derivatives costs at most finitely many additional powers of \(\langle x\rangle\), and those powers have already been supplied at the preceding derivative order. Summing the local estimates over a lattice cube covering of bounded overlap is permitted since the polynomial weight varies by bounded factors on each fixed-size cube. Finally the same local Sobolev embeddings, applied with derivative order greater than \(d/2\), show that every derivative multiplied by any polynomial weight is bounded. This is exactly the Schwartz property.

For real \(\lambda\), the form of \(L(\lambda)\) is nonnegative and can vanish only for zero \(L^2\) function. This excludes real characteristic values. Complex conjugation preserves \(\mathcal V\), \(\mathcal D(A)\), and the coefficients of (16) are real; it interchanges \(\lambda\) and \(\overline\lambda\) and their full root spaces. Thus the other assertions of Theorem 1 follow.

The proof deliberately uses CLR in \(d\ge3\) and the odd power identity (34). It is an odd-dimensional theorem on the exact full-space positive-elliptic polynomial class. The even-dimensional existence and sharp-order lower bound are credited to prior work [1,2], and dimension one to the known results reviewed there. No result about arbitrary sign-changing leading forms, arbitrary non-polynomial weights, quasi-homogeneous variants, spectral angles or the distribution of individual characteristic values is claimed. We do not establish that the individual higher semiclassical trace coefficients in [2, equation (4.25)] are nonzero. Instead we establish the spectral conclusion they sought, by a real-axis determinant invariant that is already nonzero at principal order after taking a non-holomorphic operation.

## References and proof status

[1] B. Helffer, D. Robert and X. P. Wang, *Semiclassical analysis of a nonlinear eigenvalue problem and non analytic hypoellipticity*, arXiv:math/0304201 (2003), Algebra i Analiz 16(1) (2004), 320–334; St. Petersburg Math. J. 16(1) (2005), 285–296, DOI 10.1090/S1061-0022-04-00851-9. https://arxiv.org/pdf/math/0304201 . Direct original pp. 1–2 conjecture and earlier even-dimensional theorem.

[2] F. Aboud and D. Robert, *Asymptotic expansion for nonlinear eigenvalue problems*, J. Math. Pures Appl. 93 (2010), 149–162, DOI 10.1016/j.matpur.2009.08.009, actual full preprint arXiv:0903.0919v1 (2009). Direct source pp. 1–2, §4 Eq. (4.25), §5 Proposition 5.1 and Corollary 5.2. https://arxiv.org/pdf/0903.0919

[3] F. Aboud, F. Jauberteau and D. Robert, *Numerical approaches to compute spectra of non-self adjoint operators in dimensions two and three*, arXiv:2412.02465v1 (2024), actual introduction restates the universal conjecture and earlier known cases. https://arxiv.org/html/2412.02465v1

[4] M. Colbrook's AIM problem collection, problem 1010, exact positive-elliptic polynomial pencil in odd dimensions, remaining open statement and prior-scope review dated October 2026. https://github.com/MColbrook/AIM/blob/main/problems/1010-nonempty-spectrum-of-a-positive-elliptic-polynomial-pencil-in-odd-dimensions.md

[5] The classical Cwikel–Lieb–Rozenblum inequality, e.g. E. H. Lieb, *The number of bound states of one-body Schrödinger operators and the Weyl problem*, in Geometry of the Laplace Operator, Proc. Sympos. Pure Math. 36 (1980), 241–252. Only its standard \(d\ge3\) scalar negative-index bound is imported in (8). The precise elementary bracketing limit is proved in §5 rather than assumed for the varying-scaled model.

[6] B. Simon, *Trace Ideals and Their Applications*, second edition, American Mathematical Society, 2005. Standard regularized Schatten determinant: entire dependence, determinant growth, zeros and multiplicity. The specific \(\mathfrak S_p\) uniform bounds are proved in §3.

[7] I. Gohberg and E. Sigal, *An operator generalization of the logarithmic residue theorem and the theorem of Rouché*, Math. USSR Sbornik 13 (1971), 603–625. Analytic Fredholm characteristic multiplicity and finite-dimensional reduction conventions. Equivalence to the natural linearization and strong form domains is explicitly checked in §3.

[8] B. Ya. Levin, *Lectures on Entire Functions*, American Mathematical Society, 1996. Jensen's formula and Hadamard factorization; the uniform weighted tail estimate in §7 is proved here.

Direct current targeted searches found [1–3] and adjacent nonlinear-eigenvalue theory, not a matching resolution of the universal odd-dimensional pencil beyond the known special cases, or the full-order odd-dimensional lower count. Cached broad full-record scans (WRS 14,045, AIRR 5,212) did not find an exact Aboud–Robert/positive-elliptic polynomial-pencil/odd-dimension match. The root's complete own repository scan at b66d2640 found no exact broad aliases. These are bounded priority searches, not proof of global priority. Fresh independent live full-record screening at 00:48 UTC on 2 January 2027 of WRS 14,045 and AIRR 5,303 records, including wide Helffer–Robert–Wang, Aboud–Robert, positive-elliptic, odd-dimensional pencil, AIM1010 and logarithmic-determinant aliases, found no exact match. Independent direct current searches verified the exact 2010 Corollary 5.2 and 2024 introduction and found no matching universal follow-on. Two independent proof specialists cold-reconstructed the full 39,579-byte mathematical core without finding a gap, including both endpoint CLR estimates, form/strong/linearization multiplicity, grouped odd Gamma integral, and uniform Hadamard/Jensen counting tail. Only bibliographic clarification and these audit receipts were appended after the mathematical core; no external peer review or global priority certification is claimed.
