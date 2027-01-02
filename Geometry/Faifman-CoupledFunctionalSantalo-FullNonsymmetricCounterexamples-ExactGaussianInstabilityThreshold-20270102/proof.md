# Failure of Faifman's coupled functional Santaló conjectures and an exact Gaussian instability threshold

## Abstract and source

Dmitry Faifman, *A Funk perspective on billiards, projective geometry and Mahler volume*, arXiv:2012.12159v3 (April 22, 2021), Conjectures 8.7 and 8.9, proposes a coupled functional Blaschke–Santaló inequality, extending the classical functional Santaló problem at coupling zero. For \(\rho\in[0,1)\), it asserts that
\[
  \int_{\mathbb R^n\times\mathbb R^n}
       e^{-\phi(x)-\psi(y)+\rho\langle x,y\rangle}\,dx\,dy
            \le (2\pi)^n(1-\rho^2)^{-n/2}
\tag{1}
\]
whenever \(\phi(x)+\psi(y)\ge\langle x,y\rangle\) and
\(\int x e^{-\phi(x)}\,dx=0\), with equality conjecturally only for dual quadratic potentials. Theorem 8.11 of the same source proves the bound in the unconditional class; that result is not contradicted by the examples here.

We disprove the unrestricted nonsymmetric assertion in **every dimension \(n\ge2\)**, even for \(\psi=\phi^*\) and smooth uniformly strongly convex potentials with exactly zero barycenter, arbitrarily close to a Gaussian. A single explicit coupling \(\rho=99/100\) suffices in every such dimension. In fact we calculate the exact constrained second variation at the Gaussian for every \(n,\rho\). There is a unique critical coupling \(\rho_n\in(0,1)\) for \(n\ge2\): below it the Gaussian Hessian is strictly negative modulo the constant and quadratic affine-invariance directions, at it the Hessian remains nonpositive, and above it there are admissible smooth strictly improving perturbations. For \(n=1\) the centered Gaussian Hessian is nonpositive for every \(0\le\rho<1\) (no conclusion here about global dimension-one validity). The critical couplings satisfy
\[
                      \rho_n\sim (\lambda_*/n)^{1/4},
\tag{2}
\]
where \(\lambda_*>0\) is the unique solution of an explicit absolutely convergent scalar series below. In particular **every fixed positive coupling fails in all sufficiently high dimensions**. The counterexamples can furthermore be chosen with **both** dual densities exactly centered and the antipodal self-duality identity \(\phi^*(y)=\phi(-y)\); this is not evenness of \(\phi\). This is a negative solution of both functional conjectures in their claimed generality, not a proof or disproof of the separate geometric Conjecture 8.2, nor of the even or unconditional versions.

Direct primary source: D. Faifman, arXiv:2012.12159v3, https://arxiv.org/pdf/2012.12159v3 , printed pp. 28–29 (Conjecture 8.7, equation (7), and Conjecture 8.9), printed p. 27 (Definition 8.3), Theorem 8.11. We work with precisely the source's barycenter constraint on \(e^{-\phi}\), not the barycenter of a different tilted density. The two potentials in our examples are the exact Fenchel–Legendre dual pair. The unstable directions are nonsymmetric.

## 1. Statements of the phase diagram and counterexamples

For a proper convex potential \(\phi:\mathbb R^n\to\mathbb R\cup\{+\infty\}\) with convex conjugate
\(\phi^*(y)=\sup_x(\langle x,y\rangle-\phi(x))\), let
\[
 I_\rho(\phi)=\int e^{-\phi(x)-\phi^*(y)+\rho\langle x,y\rangle}\,dx\,dy.
\tag{3}
\]
Hereafter our actual constructed potentials are finite and smooth; all these integrals converge by Gaussian tail bounds. Let \(q(x)=|x|^2/2\). The conjectured sharp constant in (1) is precisely
\[
                         I_\rho(q)=(2\pi)^n(1-\rho^2)^{-n/2}.
\tag{4}
\]
By direct Gaussian integration this is the integral of a \(2n\)-dimensional positive definite quadratic density with block precision \(\left(\begin{smallmatrix}I&-\rho I\\-\rho I&I\end{smallmatrix}\right)\).

For integers \(k\ge3\), define the polynomial
\[
 P_k(t)=(k-2)+2\sum_{i=1}^{k-2}(k-i-1)t^i.
\tag{5}
\]
Its coefficients are strictly positive, its degree is \(k-2\), and
\[
 k(1-t^2)-2(1-t^k)=(1-t)^2P_k(t),\qquad
                     P_k(1)=k(k-2).
\tag{6}
\]
These identities follow by multiplying the finite geometric-polynomial sum in (5) by \(1-2t+t^2\), or by direct coefficient comparison.

Write \((a)_j=a(a+1)\cdots(a+j-1)\) for the rising factorial, and put, for \(n\ge1,\ 0\le t<1\),
\[
                \mathcal R_n(t)=\sum_{j=1}^\infty
                  \frac{((n+2)/2)_j}{j!}
                         \frac{t^{4j}}{P_{2j+1}(t)} .
\tag{7}
\]
This is a finite, continuous and strictly increasing function on \(0\le t<1\), with \(\mathcal R_n(0)=0\); the assertions are proved below. For \(n\ge2\), it tends to infinity as \(t\uparrow1\). Thus there is a unique \(\rho_n\in(0,1)\) for which \(\mathcal R_n(\rho_n)=1\).

Our precise results are as follows.

**Theorem A (Gaussian tangent-space phase diagram).** The constrained second variation of \(I_\rho\) at \(q\) under the original barycenter constraint has a nonpositive quadratic form on its Gaussian \(H^1\) tangent space exactly when \(\mathcal R_n(\rho)\le1\). At \(\rho=0\) and at every coupling \(0<\rho<1\) with \(\mathcal R_n(\rho)<1\), the only zero directions in this tangent-space quadratic form are the constants and homogeneous quadratic variations (equivalently the Hermite degrees zero and two). These are the tangent directions of multiplying the density by a constant and making invertible linear changes of coordinates. At the critical point the form remains nonpositive; no higher-order local result is asserted there. For \(n=1\) it is nonpositive and strict modulo these directions for all \(0\le\rho<1\). For \(n\ge2\) it has a strictly positive direction whenever \(\rho>\rho_n\).

The “Gaussian \(H^1\) tangent space” here is specified exactly in Section 2, including the barycenter linearization at variance one. The form is initially computed along actual smooth bounded-derivative perturbations and extended continuously to that tangent space. The positive directions for \(\rho>\rho_n\) are realized by actual smooth uniformly strongly convex exactly centered potentials, not merely formal nonconvex polynomial perturbations.

**Theorem B (actual counterexamples).** For every \(n\ge2\) and every \(\rho\in(\rho_n,1)\), there exist \(C^\infty\) uniformly strongly convex potentials \(\phi\) with
\[
               \int_{\mathbb R^n} xe^{-\phi(x)}\,dx=0,\qquad
                   I_\rho(\phi)>I_\rho(q).
\tag{8}
\]
They can be chosen arbitrarily close to \(q\) in the \(C^\infty\) topology on compact sets, and their Hessians converge uniformly on all of \(\mathbb R^n\) to \(I_n\). Taking \(\psi=\phi^*\) in (1) is admissible by the Fenchel inequality and violates the proposed bound. In fact one may impose \(\phi^*(y)=\phi(-y)\), so both \(e^{-\phi}\) and \(e^{-\phi^*}\) have exactly zero barycenter; see Section 6. In particular \(\rho=99/100\) gives a counterexample in every \(n\ge2\). The same construction disproves Conjecture 8.9 in the source, since Definition 8.3 identifies its functional Funk–Mahler expression at the fixed center zero with
\(\rho^n I_\rho(\phi)/n!\) for \(f=e^{-\phi}\).

**Theorem C (threshold behavior).** The critical value \(\rho_n\) strictly decreases with \(n\ge2\). Moreover (2) holds with \(\lambda_*\) uniquely defined by
\[
                 \sum_{j=1}^\infty
                        \frac{(\lambda_*/2)^j}{j!(2j-1)}=1 .
\tag{9}
\]
No global inequality for \(\rho\le\rho_n\) is asserted by these local second-variation results.

## 2. Exact constrained second variation

Fix \(n\ge1,\ 0\le\rho<1\), and put
\[
        \sigma=(1-\rho^2)^{-1/2},\qquad
        t=1-\rho^2=\sigma^{-2}.
\]
Let \(\gamma_a\) denote the centered Gaussian probability measure on \(\mathbb R^n\) with covariance \(aI_n\), and abbreviate \(\gamma=\gamma_1\). Thus the symbol \(\sigma\) is the scalar standard deviation of the marginals of the coupled quadratic density.

We first work with an actual smooth perturbation \(g:\mathbb R^n\to\mathbb R\) whose gradient and Hessian are bounded, and whose higher derivatives are bounded as well when used in the Taylor estimates. Such a perturbation may grow at most linearly. Assume its tangent barycenter is zero:
\[
                       \int xg(x)\,d\gamma(x)=0.
\tag{10}
\]
For \(\varepsilon\) sufficiently small, define
\(\phi_\varepsilon(x)=q(x)+\varepsilon g(x)\). Its Hessian is \(I_n+\varepsilon\nabla^2g\), uniformly positive definite. Hence its gradient is a global diffeomorphism: strict monotonicity gives injectivity, the quadratic coercivity of \(\phi_\varepsilon(x)-y\cdot x\) gives its unique minimizer for every \(y\), and the ordinary smooth inverse theorem applies at each such point. The optimizer in its Legendre transform is characterized by
\[
                   x_\varepsilon(y)+\varepsilon\nabla g(x_\varepsilon(y))=y .
\]
The bound on \(\nabla g\) gives \(|x_\varepsilon(y)-y|=O(|\varepsilon|)\) uniformly in \(y\), and the bound on the Hessian then gives
\(x_\varepsilon(y)=y-\varepsilon\nabla g(y)+O(\varepsilon^2)\) uniformly in \(y\). Completing the square or expanding the defining Legendre evaluation yields
\[
 \phi_\varepsilon^*(y)=q(y)-\varepsilon g(y)
                   +\frac{\varepsilon^2}{2}|\nabla g(y)|^2
                   +O(\varepsilon^3)
\tag{11}
\]
uniformly in \(y\). Indeed
\(\phi_\varepsilon^*(y)=q(y)-\frac12|x_\varepsilon(y)-y|^2-\varepsilon g(x_\varepsilon(y))\), and first-order Taylor expansion of \(g\) around \(y\) with bounded Hessian suffices for the claimed uniform remainder.

To meet the exact (not just first-order) barycenter condition, let
\[
 b(\varepsilon)=\frac{\int x e^{-\phi_\varepsilon(x)}\,dx}
                          {\int e^{-\phi_\varepsilon(x)}\,dx},
 \qquad \widetilde\phi_\varepsilon(x)=\phi_\varepsilon(x+b(\varepsilon)).
\tag{12}
\]
Since \(|g(x)|\le C(1+|x|)\), differentiation of the Gaussian integrals defining \(b(\varepsilon)\) any finite number of times is justified for sufficiently small \(\varepsilon\) by Gaussian domination. We have \(b(0)=0\), \(b'(0)=-\int xg(x)\,d\gamma(x)=0\) from (10). Thus \(b(\varepsilon)=O(\varepsilon^2)\). Equation (12) gives exactly
\(\int x e^{-\widetilde\phi_\varepsilon(x)}dx=0\) by change of variables. Its Legendre transform is
\(\widetilde\phi_\varepsilon^*(y)=\phi_\varepsilon^*(y)-b(\varepsilon)\cdot y\).
The Hessian remains uniformly positive definite, and the translation does not alter any global Hessian bound.

Let \((X,Y)\) be the normalized Gaussian with density proportional to
\(\exp(-q(x)-q(y)+\rho x\cdot y)\), i.e. the Gaussian of (4). Both marginals are \(\gamma_{\sigma^2}\), and \(X/\sigma,Y/\sigma\) are standard Gaussians with coordinatewise correlation \(\rho\) and zero cross-coordinate correlation. This follows directly by inverting the block precision matrix or completing the square. Equations (11)–(12), expanding the perturbed integral relative to this density, yield
\[
 \frac{I_\rho(\widetilde\phi_\varepsilon)}{I_\rho(q)}
       =1+\varepsilon^2 Q_\rho(g)+o(\varepsilon^2),
 \quad
 Q_\rho(g)=\frac12
      \mathbb E\left[(g(Y)-g(X))^2-|\nabla g(Y)|^2\right].
\tag{13}
\]
Here the first-order expectation vanishes since \(X,Y\) have the same marginal law. The second-order center correction has no effect: changing from \(\phi_\varepsilon\) to the centered path changes the exponent by
\[
 b(\varepsilon)\cdot(Y-X)
       -\tfrac12|b(\varepsilon)|^2
       -\varepsilon[g(X+b(\varepsilon))-g(X)].
\]
The first term has zero expectation under the unperturbed density; the second is \(O(\varepsilon^4)\), and the third \(O(|\varepsilon|^3)\) uniformly by the bounded gradient. Products of the \(O(\varepsilon^2)(|X|+|Y|)\) first correction with the original \(O(\varepsilon)(1+|X|+|Y|)\) perturbation contribute only \(O(|\varepsilon|^3)\) in expectation. To justify these expansions in the actual integrals, the uncentered first-order exponent has at most linear growth in \(|X|+|Y|\) with coefficient \(O(|\varepsilon|)\); (11) contributes uniformly bounded \(O(\varepsilon^2)\) and \(O(\varepsilon^3)\) terms. The center correction has the same linear-growth bound with coefficient \(O(\varepsilon^2)\). Taylor remainders of the exponential are thus bounded by polynomial moments times \(\exp(C(|X|+|Y|))\), integrable under the fixed nondegenerate coupled Gaussian. Dominated convergence proves (13) including its stated remainder.

Rescale to the standardized marginal coordinates by writing
\[
                            f(s)=g(\sigma s).
\]
The tangent condition (10) is now
\[
                         \int \nabla f(s)\,d\gamma_t(s)=0 .
\tag{14}
\]
Indeed for \(X_0\sim\gamma\), \(S=X_0/\sigma\sim\gamma_t\), and Gaussian integration by parts gives
\(\mathbb E X_{0,i} g(X_0)=\sigma\mathbb E S_i f(S)=\sigma t\,\mathbb E\partial_i f(S)=\sigma^{-1}\mathbb E\partial_i f(S)\).

Use the probabilists' Hermite polynomials \(H_j(x)\), defined by
\(\exp(zx-z^2/2)=\sum_{j\ge0}H_j(x)z^j/j!\). For a multi-index \(\alpha\), write \(H_\alpha(s)=\prod_i H_{\alpha_i}(s_i)\), with squared \(L^2(\gamma)\) norm \(\alpha!=\prod_i\alpha_i!\). Decompose \(f=\sum_{k\ge0}f_k\) into orthogonal Hermite degrees \(k\). The classical Hermite Mehler identity yields
\(\mathbb E f_k(X/\sigma) f_l(Y/\sigma)=\mathbf 1_{k=l}\rho^k\|f_k\|_2^2\).
It follows, for instance, by comparing coefficients in the Gaussian generating function
\(\mathbb E e^{a\cdot X/\sigma-|a|^2/2}e^{c\cdot Y/\sigma-|c|^2/2}
=e^{\rho a\cdot c}\).
The differentiation identity for Hermites gives
\(\int|\nabla f|^2d\gamma=\sum k\|f_k\|_2^2\). Hence (13) becomes exactly
\[
    Q_\rho(g)=\mathscr Q_\rho(f)=
            \sum_{k=0}^\infty a_k(\rho)\|f_k\|_{L^2(\gamma)}^2,
          \qquad
    a_k(\rho)=1-\rho^k-\frac k2(1-\rho^2),
\tag{15}
\]
with the convention \(\rho^0=1\). This identity defines a continuous quadratic form on the Gaussian Sobolev space \(H^1(\gamma)\), whose norm is equivalently \(\sum(k+1)\|f_k\|_2^2\). The formula holds first for finite expansions, then by standard Hermite \(H^1\) convergence; our actual smooth perturbations fall in this space. The tangent-space condition is exactly (14) on this space. Since \(t\in(0,1]\), the density \(d\gamma_t/d\gamma\) is bounded, so each linear functional \(\int\partial_i f\,d\gamma_t\) is continuous on \(H^1(\gamma)\), including when taking Hermite partial sums.

We have
\[
 a_0=a_2=0,\qquad a_1=\frac{(1-\rho)^2}{2}>0,\qquad
                  a_k<0\quad(k\ge3)
                 \qquad(0\le\rho<1).
\tag{16}
\]
Indeed for \(k\ge3\), equations (5)–(6) give
\[
                       |a_k|=\frac{(1-\rho)^2}{2}P_k(\rho).
\tag{17}
\]
The positive degree-one direction is excluded if centering is measured in the standardized marginal \(\gamma\). The essential distinction of the actual conjecture is that its barycenter constraint is measured in the unweighted density \(e^{-\phi}\), so after rescaling it is (14) with the strictly smaller variance \(t\) when \(\rho>0\). This couples the linear direction to all higher odd Hermite degrees.

## 3. Exact norm of the barycenter linearization on every odd degree

Fix a coordinate \(i\) and integer \(j\ge1\), and consider the Hermite degree \(k=2j+1\). Let \(e_i\) denote the standard multi-index unit vector when used as an index. The linear functional
\(\mathcal L_i(f)=\int\partial_i f\,d\gamma_t\) restricted to this degree has the following Riesz representer for the \(L^2(\gamma)\) inner product:
\[
       W_{i,j}(s)=\frac{(-\rho^2)^j}{2^j}
                      \sum_{|\beta|=j}\frac{H_{2\beta+e_i}(s)}{\beta!}.
\tag{18}
\]
To verify, the one-dimensional generating formula gives
\[
 \int H_{2b}(z)\,d\gamma_t(z)
       =\frac{(2b)!}{2^b b!}(t-1)^b,\qquad
 \int H_{2b+1}(z)\,d\gamma_t(z)=0,
\]
by expanding \(\exp((t-1)z^2/2)\) in the generating parameter. Moreover
\(\partial_iH_\alpha=\alpha_iH_{\alpha-e_i}\). Thus \(\mathcal L_i(H_\alpha)\) is zero unless \(\alpha=2\beta+e_i\), and in that case
\[
 \mathcal L_i(H_{2\beta+e_i})
      =(2\beta_i+1)\frac{(-\rho^2)^j}{2^j}
                               \frac{\prod_\nu(2\beta_\nu)!}{\beta!}.
\]
Dividing by its squared norm \((2\beta+e_i)!\) gives exactly the coefficient in (18). This proves the representer identity
\(\mathcal L_i(f_{2j+1})=\langle f_{2j+1},W_{i,j}\rangle\).
For all even Hermite degrees the functional is zero by parity, and on the linear degree its values are precisely the coefficients of the linear form.

The representers at fixed degree for distinct coordinates are pairwise orthogonal: every index in (18) has an odd coordinate exactly at \(i\). They have the same squared norm, denoted \(c_{n,j}^2\), and the exact formula is
\[
                      c_{n,j}^2=\rho^{4j}
                               \frac{((n+2)/2)_j}{j!}.
\tag{19}
\]
Indeed, by orthogonality of Hermite polynomials,
\[
 \|W_{i,j}\|_2^2
 =\rho^{4j}\sum_{|\beta|=j}
          (2\beta_i+1)\prod_{\nu=1}^n
                     \frac{\binom{2\beta_\nu}{\beta_\nu}}{4^{\beta_\nu}} .
\]
The generating function of the factor \(\binom{2b}{b}4^{-b}\) is
\((1-z)^{-1/2}\). The generating function for the weighted factor
\((2b+1)\binom{2b}{b}4^{-b}\) is
\((1+2z\partial_z)(1-z)^{-1/2}=(1-z)^{-3/2}\).
Multiplying it with \(n-1\) copies of the unweighted function yields
\((1-z)^{-(n+2)/2}\), whose coefficient of \(z^j\) is
\(((n+2)/2)_j/j!\). This proves (19). Orthogonality across different degrees is automatic.

When \(\rho>0\) define
\[
                  S_n(\rho)=\sum_{j=1}^\infty
                            \frac{c_{n,j}^2}{|a_{2j+1}(\rho)|}.
\tag{20}
\]
This converges for every \(\rho<1\): the rising-factorial coefficient grows only polynomially in \(j\) for each fixed dimension, \(\rho^{4j}\) decays geometrically, and by (17) the denominator is bounded below by a positive multiple of \(2j-1\). Equations (17), (19) give
\[
                            a_1(\rho)S_n(\rho)=\mathcal R_n(\rho).
\tag{21}
\]

Let \(f_1(s)=u\cdot s\) be the degree-one part of a tangent vector \(f\). The exact tangent constraint (14) is
\[
           u_i+\sum_{j\ge1}\langle f_{2j+1},W_{i,j}\rangle=0
                           \quad (1\le i\le n).
\tag{22}
\]
The sums are justified by the \(H^1\) continuity of the linearization just established, or by Cauchy–Schwarz in the convergent weighted series (20). At \(\rho=0\) every \(W_{i,j}=0\) and (22) simply forces \(u=0\); from (15)–(16) the strict negative-modulo-affine conclusion follows immediately.

For \(0<\rho<1\), denote by \(L_j(f_{2j+1})\in\mathbb R^n\) the vector with the \(n\) scalar representer inner products in (22). By their orthogonality,
\(|L_j(f_{2j+1})|\le c_{n,j}\|f_{2j+1}\|_2\).
Consequently Cauchy–Schwarz and (22) give
\[
       |u|^2\le S_n(\rho)\sum_{j\ge1}
                          |a_{2j+1}(\rho)|\|f_{2j+1}\|_2^2 .
\tag{23}
\]
All higher even Hermite coefficients have negative \(a_k\) as well. Thus
\[
 \mathscr Q_\rho(f)
   \le \left(a_1-\frac1{S_n(\rho)}\right)|u|^2
       -\sum_{\substack{k\ge4\\ k\ {\rm even}}}|a_k|\|f_k\|_2^2.
\tag{24}
\]
If \(\mathcal R_n(\rho)\le1\), equivalently \(a_1 S_n\le1\), this proves the nonpositive tangent-space Hessian. If the inequality is strict and \(u\ne0\), the right side is strictly negative. If strict and \(u=0\), equation (15) with (16) shows it is strictly negative unless all degrees \(\ge3\) vanish. Conversely degree zero and degree two are exactly zero directions and satisfy (14): their derivatives have integral zero by parity (or constants vanish). This establishes strictness modulo the two affine-invariance degrees claimed below the threshold.

We also prove the converse by finite explicit polynomial directions, not by merely optimizing an infinite-dimensional inequality. If \(\mathcal R_n(\rho)>1\), then for some finite \(J\),
\[
         S_{n,J}:=\sum_{j=1}^J c_{n,j}^2/|a_{2j+1}(\rho)|,
                               \qquad a_1 S_{n,J}>1 .
\]
The ordinary real polynomial
\[
              f(s)=s_1-\frac1{S_{n,J}}
                            \sum_{j=1}^J
                              \frac{W_{1,j}(s)}{|a_{2j+1}(\rho)|}
\tag{25}
\]
satisfies (22) exactly: the linear part gives \(u=e_1\), the inner products with each \(W_{1,j}\) contribute
\(-c_{n,j}^2/(S_{n,J}|a_{2j+1}|)\), and the other coordinates vanish by orthogonality. Substitution in (15) yields
\[
                      \mathscr Q_\rho(f)=a_1-\frac1{S_{n,J}}>0 .
\tag{26}
\]
This is an explicit strict positive tangent-space direction, completing both directions of Theorem A's Hessian characterization once the properties of \(\mathcal R_n\) are verified.

## 4. Actual strongly convex counterexamples and an exact fixed coupling

Polynomial directions of degree greater than two cannot simply be added globally to the quadratic potential without checking convexity and integrability. We now realize the positive direction (25) by admissible smooth convex perturbations.

For a fixed \(\rho<1\) with \(\mathcal R_n(\rho)>1\), take the finite polynomial \(f\) from (25), and let
\(g(x)=f(x/\sigma)\). The exact constraint (22) implies (10) by the equivalence (14). Choose a standard smooth even radial cutoff \(\chi\) equal to one on the unit ball, zero outside the radius-two ball, and \(0\le\chi\le1\), and let \(\chi_R(x)=\chi(x/R)\). Put
\[
           g_R(x)=\chi_R(x)g(x)-\ell_R\cdot x,\qquad
           \ell_R=\int x\chi_R(x)g(x)\,d\gamma(x).
\tag{27}
\]
For every finite \(R\), this function is smooth with globally bounded gradient, Hessian and higher derivatives: the first term is smooth compactly supported and the second is a linear form. Its tangent barycenter is exactly zero since \(\int xx^T\,d\gamma=I_n\).

As \(R\to\infty\), \(\ell_R\to0\) by Gaussian polynomial domination and (10). Also \(g_R\to g\) in \(H^1(\gamma_{\sigma^2})\): the terms \(\chi_R g-g\) and \((\chi_R-1)\nabla g\) tend to zero in that Gaussian \(L^2\) by dominated convergence of the polynomial tails; the derivative term \(\nabla\chi_R\,g\) has norm tending to zero since \(\|\nabla\chi_R\|_\infty=O(R^{-1})\) and \(g\) is Gaussian square integrable. The linear correction and its derivative converge to zero as well. Thus the standardized functions \(f_R(s)=g_R(\sigma s)\) converge to \(f\) in \(H^1(\gamma)\), and the continuous form (15) gives
\(\mathscr Q_\rho(f_R)\to\mathscr Q_\rho(f)>0\).
Fix one sufficiently large finite \(R\) so that it is strictly positive. Apply (11)–(13) with this admissible \(g_R\), including the exact barycenter translation (12). For every sufficiently small nonzero \(\varepsilon\), the resulting uniformly strongly convex centered potential \(\widetilde\phi_\varepsilon\) satisfies \(I_\rho(\widetilde\phi_\varepsilon)>I_\rho(q)\). Its smooth derivatives on compacts converge to those of \(q\) as \(\varepsilon\to0\); the Hessians converge uniformly on the entire space because
\(\nabla^2\widetilde\phi_\varepsilon(x)=I_n+\varepsilon\nabla^2g_R(x+b(\varepsilon))\) and the latter perturbation is uniformly bounded. The density and its Legendre dual are integrable by Gaussian-tail bounds, and the coupled integral is finite by the domination used in (13). This completes the actual admissible counterexample for each strictly unstable coupling.

Here is a particularly simple universal choice of coupling, with an exact rational verification that no numerical approximation is needed. In dimension two, \(((n+2)/2)_j/j!=j+1\). For \(\rho=99/100\), the first four terms of (7) exceed, respectively,
\[
                    644/1000,\quad186/1000,\quad
                         103/1000,\quad69/1000.
\tag{28}
\]
Their sum is \(1002/1000>1\). To verify (28) by integer arithmetic, put \(a=99,\ b=100\), \(k=2j+1,\ d=k-2\), and set
\[
        p_j=d\,b^d+2\sum_{i=1}^d(k-i-1)a^i b^{d-i}.
\]
The \(j\)-th term in dimension two is exactly
\((j+1)a^{4j}/(b^{4j-d}p_j)\). If \(q_j=644,186,103,69\) for \(j=1,2,3,4\), respectively, the following four integer differences verify (28):
\[
 \begin{array}{c|r}
 j & 1000(j+1)a^{4j}-q_j b^{4j-d}p_j\\ \hline
 1&207202000\\
 2&152484552837603000\\
 3&11922798465117122635204000\\
 4&2448732804993757822507205992005000
 \end{array}
\tag{29}
\]
Each is strictly positive. These values can also be obtained by evaluating the small finite integer sums directly, as above. Since the rising factorial \(((n+2)/2)_j\) increases with \(n\), the same four-term lower bound holds for every \(n\ge2\). Thus (25) with \(J=4\), followed by the cutoff and exact centering construction, provides a counterexample at the single rational coupling \(99/100\) in every dimension \(n\ge2\). All Hermite directions used before cutoff have degrees at most nine.

Using the Legendre dual \(\psi=\widetilde\phi_\varepsilon^*\) satisfies the source's pointwise hypothesis \(\phi(x)+\psi(y)\ge x\cdot y\) exactly by the defining supremum, and the exact barycenter was verified in (12). The violation of (1) therefore disproves Conjecture 8.7 in its stated nonsymmetric generality. By the exact functional identity in Definition 8.3 of the source,
\[
          \widetilde M_\rho(e^{-\phi},0)
                 =\frac{\rho^n}{n!}I_\rho(\phi).
\]
The right side of Conjecture 8.9 is precisely \(\rho^n/n!\) times the Gaussian constant in (1). Our strictly positive couplings and actual centered densities thus also disprove Conjecture 8.9. This is a direct consequence of the definition, with no new geometric approximation step.

## 5. The unique threshold and its high-dimensional behavior

We conclude the spectral analysis by proving the properties of the threshold stated in Theorems A and C.

For \(j\ge1\), \(k=2j+1\), the term of (7) apart from the positive rising factorial factor is \(t^{4j}/P_k(t)\). Each \(P_k\) has positive coefficients and degree \(2j-1<4j\). Thus for \(0<t<1\),
\[
         \frac{d}{dt}\frac{t^{4j}}{P_k(t)}
             =\frac{t^{4j-1}}{P_k(t)^2}
                   (4j P_k(t)-tP_k'(t))>0,
\]
since every coefficient of the polynomial in parentheses is positive. The series in (7) converges uniformly on compact subintervals of \([0,1)\) by polynomial growth of the rising-factorial coefficient and geometric decay. Hence \(\mathcal R_n\) is continuous, strictly increasing from zero on that interval.

As \(t\uparrow1\), monotone convergence of the positive terms and (6) give
\[
       \lim_{t\uparrow1}\mathcal R_n(t)
                   =\sum_{j=1}^\infty
                  \frac{((n+2)/2)_j}{j!(2j+1)(2j-1)}.
\tag{30}
\]
For \(n=1\),
\((3/2)_j/j!=(2j+1)\binom{2j}{j}4^{-j}\), so the sum is
\[
                       \sum_{j=1}^\infty
                           \frac{\binom{2j}{j}4^{-j}}{2j-1}=1.
\tag{31}
\]
The last identity is the binomial series for \(1-\sqrt{1-z}\) evaluated at \(z=1\) by monotone convergence: its coefficient of \(z^j\) is exactly the displayed summand. Strict monotonicity then gives \(\mathcal R_1(t)<1\) for every \(t<1\), establishing the dimension-one **local quadratic** assertion. This does not prove the global inequality when \(n=1\).

For \(n=2\), the numerator coefficient in (30) is \(j+1\), and the resulting series diverges by comparison with \(1/(4j)\). For every \(n>2\) the coefficients are larger, so divergence holds there as well. Consequently for \(n\ge2\), continuity and strict monotonicity yield a unique root \(\rho_n\in(0,1)\) of \(\mathcal R_n(\rho_n)=1\). For each fixed \(t>0\), the rising factorial is strictly increasing with \(n\), so \(\mathcal R_{n+1}(t)>\mathcal R_n(t)\); hence the roots strictly decrease. The sign of the constrained Hessian on either side and the actual counterexamples now follow from Sections 3–4.

For the asymptotic, fix \(\lambda>0\) and take \(t=(\lambda/n)^{1/4}\), for \(n>\lambda\). For each fixed \(j\),
\[
 \frac{((n+2)/2)_j}{j!}\left(\frac{\lambda}{n}\right)^j
                        \longrightarrow\frac{(\lambda/2)^j}{j!},
 \qquad
                       P_{2j+1}(t)\longrightarrow 2j-1 .
\]
The convergence of the sums follows from a simple uniform tail bound. Namely, \(P_{2j+1}(t)\ge1\), and for \(n>2\lambda\),
\[
 \sum_{j\ge J}\frac{((n+2)/2)_j}{j!}
                         \left(\frac{\lambda}{n}\right)^j
 \le 2^{-J}
       \left(1-\frac{2\lambda}{n}\right)^{-(n+2)/2}
 \le C_\lambda\,2^{-J}
\]
for all sufficiently large \(n\), by the elementary binomial generating series and its finite limit \(e^\lambda\). Thus passage to the limit is justified and gives
\[
     \lim_{n\to\infty}\mathcal R_n((\lambda/n)^{1/4})
                      =\sum_{j=1}^\infty
                              \frac{(\lambda/2)^j}{j!(2j-1)}
                         =:\mathcal S(\lambda).
\tag{32}
\]
The last series is finite for every finite nonnegative \(\lambda\), continuous and strictly increasing from zero, and diverges as \(\lambda\to\infty\) (already its \(j=1\) term). Its root \(\lambda_*\) of \(\mathcal S(\lambda)=1\) is therefore unique and positive. For any \(0<\lambda_-<\lambda_*<\lambda_+\), equation (32) and strict monotonicity imply for all sufficiently large \(n\)
\[
                (\lambda_-/n)^{1/4}<\rho_n<
                                      (\lambda_+/n)^{1/4}.
\]
Letting \(\lambda_-,\lambda_+\) tend to \(\lambda_*\) proves (2). The approximate value \(\lambda_*\approx1.7081\) is only an illustration; the definition (9) and proof of the asymptotic are exact. Likewise a threshold below which the Gaussian Hessian is locally nonpositive does **not** imply that the full global functional inequality holds there.

## 6. Stronger counterexamples with both dual barycenters zero

The conjecture only fixes the barycenter of \(e^{-\phi}\). In fact its failure persists even if the barycenter of \(e^{-\phi^*}\) is required to vanish as well. We prove this through an exact antipodal self-duality construction
\[
                              \phi^*(y)=\phi(-y).
\tag{33}
\]
This is not the assertion \(\phi(y)=\phi(-y)\): a non-even convex potential can satisfy (33) because the gradient of such a potential is conjugate to its inverse by point reflection in the sense made precise below.

Fix \(n\ge2\) and a strictly unstable coupling from Theorem B. We can choose the admissible positive tangent \(g=g_R\) in Section 4 to be odd: every Hermite polynomial in (25) has odd total degree, the cutoff \(\chi_R\) is even, and the subtracted linear form is odd. It has exactly zero tangent barycenter, globally bounded derivatives of positive orders, and
\[
                            Q_\rho(g)>0,
 \qquad
                    \int xg(x)\,d\gamma(x)=0 .
\tag{34}
\]
We now realize this *same* tangent direction within the submanifold (33) of dual potentials.

Define the smooth odd function \(\eta(u)=g(u/\sqrt2)\) and the auxiliary potential
\[
                   \Phi_\varepsilon(u)=q(u)-\varepsilon\eta(u).
\]
For sufficiently small \(|\varepsilon|\), its Hessian \(I-\varepsilon\nabla^2\eta\) is uniformly positive definite. Its gradient is a global smooth diffeomorphism by the same coercivity and inverse-function argument as in Section 2. Define
\[
                     \phi_\varepsilon(x)
                       =\Phi_\varepsilon^*(\sqrt2\,x)-q(x).
\tag{35}
\]
For each \(x\), let \(u\) be the unique solution of
\(\nabla\Phi_\varepsilon(u)=\sqrt2 x\). Direct differentiation of (35) gives
\[
             x=\frac{u-\varepsilon\nabla\eta(u)}{\sqrt2},\qquad
             p=\nabla\phi_\varepsilon(x)
                   =\frac{u+\varepsilon\nabla\eta(u)}{\sqrt2}.
\tag{36}
\]
In particular the differential of \(p\) with respect to \(x\) is the symmetric positive definite matrix
\[
               \nabla^2\phi_\varepsilon(x)=
                  (I+\varepsilon\nabla^2\eta(u))
                            (I-\varepsilon\nabla^2\eta(u))^{-1}.
\tag{37}
\]
The two factors commute (each is a function of the same symmetric matrix). Their eigenvalues are \((1+\varepsilon\lambda)/(1-\varepsilon\lambda)\) for Hessian eigenvalues \(\lambda\) of \(\eta\), uniformly positive and bounded for small \(|\varepsilon|\), with uniform convergence to one. Thus \(\phi_\varepsilon\) itself is smooth and uniformly strongly convex and has a smooth Legendre dual.

Because \(\eta\) is odd, \(\nabla\eta\) is even. Replacing \(u\) by \(-u\) in (36) replaces \((x,p)\) exactly by \((-p,-x)\). If \(T=\nabla\phi_\varepsilon\), this implies \(T(-T(x))=-x\) for all \(x\). By strong convexity and coercivity \(T\) is a global diffeomorphism and \(\nabla\phi_\varepsilon^*=T^{-1}\). Consequently
\[
           \nabla\phi_\varepsilon^*(y)=T^{-1}(y)
                      =-T(-y)=\nabla\big(\phi_\varepsilon(-y)\big).
\]
Their difference is a constant:
\(\phi_\varepsilon^*(y)=\phi_\varepsilon(-y)+C_\varepsilon\).
Adding \(C_\varepsilon/2\) to the primal potential changes its conjugate by \(-C_\varepsilon/2\), and therefore gives exact equality (33). Constants do not change the normalized barycenters or the integral \(I_\rho\), because they cancel between a potential and its conjugate. For the centering and expansion argument below we may work with this normalized potential, denoted \(\widehat\phi_\varepsilon\).

The explicit expansion from (11), applied now to \(q-\varepsilon\eta\) at \(\sqrt2\,x\), gives
\[
       \phi_\varepsilon(x)
          =q(x)+\varepsilon g(x)
                  +\frac{\varepsilon^2}{4}|\nabla g(x)|^2
                  +O(\varepsilon^3)
\tag{38}
\]
uniformly in \(x\), since
\(\eta(\sqrt2 x)=g(x)\) and
\(|\nabla\eta(\sqrt2 x)|^2=\frac12|\nabla g(x)|^2\).
This expansion has the same justification as (11) from the uniformly bounded gradient and Hessian of \(\eta\). In particular \(\phi_\varepsilon=q+O(|\varepsilon|(1+|x|))\) globally and depends smoothly on \(\varepsilon\) on compact sets by its explicit inverse-gradient description. The constant \(C_\varepsilon=\phi_\varepsilon^*(0)-\phi_\varepsilon(0)\) is smooth in \(\varepsilon\) by the same inverse-gradient implicit function, is zero at \(\varepsilon=0\), and its first derivative vanishes because \(g(0)=0\). The normalizing constant consequently has no effect on the first-order tangent. More importantly, it has exactly no effect on the coupled integral, so one does not need to compute its higher Taylor coefficients.

We next center the density without losing the identity (33). For \(a\in\mathbb R^n\) define
\[
       \widehat\phi_{\varepsilon,a}(x)=
              \widehat\phi_\varepsilon(x+a)+a\cdot x+\tfrac12|a|^2 .
\tag{39}
\]
Legendre translation and linear-shift rules, together with (33) for \(\widehat\phi_\varepsilon\), give
\[
 \begin{aligned}
 (\widehat\phi_{\varepsilon,a})^*(y)
     &=\widehat\phi_\varepsilon^*(y-a)
                            -a\cdot(y-a)-\tfrac12|a|^2\\
     &=\widehat\phi_\varepsilon(a-y)
                            -a\cdot y+\tfrac12|a|^2
      =\widehat\phi_{\varepsilon,a}(-y).
 \end{aligned}
\tag{40}
\]
Hence the family (39) stays in the exact antipodal self-duality class for every \(a\).

Let \(m(\varepsilon,a)\) denote the barycenter of the normalized density \(e^{-\widehat\phi_{\varepsilon,a}}\). This is a smooth function of \((\varepsilon,a)\) near zero. For the differentiability needed here, one can differentiate (35) implicitly through (36) (with the uniformly invertible Hessian of \(\Phi_\varepsilon\)); the first few parameter derivatives of the Legendre part have at most polynomial growth uniformly for small parameters because \(\eta\) has at most linear growth and bounded derivatives of positive order. The shift in (39) retains quadratic coercivity up to a uniform linear-growth error. The barycenter integrals and their derivatives of the needed orders are therefore dominated by a fixed integrable Gaussian times a polynomial and a linear exponential. The same applies to the smooth additive normalization, which in any event cancels in normalized means.

At the Gaussian \(\varepsilon=0\), equation (39) gives
\(q(x+a)+a\cdot x+|a|^2/2=q(x)+2a\cdot x+|a|^2\).
Accordingly \(m(0,a)=-2a\) and \(D_a m(0,0)=-2I\) is invertible. By (34) and the first-order tangent in (38),
\(\partial_\varepsilon m(0,0)=-\int xg(x)\,d\gamma(x)=0\).
The implicit function theorem yields a smooth \(a=a(\varepsilon)\) with
\[
          a(0)=0,\quad m(\varepsilon,a(\varepsilon))=0,
          \quad a'(0)=0,\quad a(\varepsilon)=O(\varepsilon^2).
\tag{41}
\]
Hence the actual potential
\(\Psi_\varepsilon=\widehat\phi_{\varepsilon,a(\varepsilon)}\)
has exactly centered density. Its exact conjugate is \(\Psi_\varepsilon(-y)\) by (40); the conjugate density is the reflection of the primal density, and therefore **both barycenters vanish exactly**. In particular zero is also the functional Santaló point at zero coupling: the translation-minimized polar integral \(a\mapsto\int e^{-\Psi_\varepsilon^*(y)+a\cdot y}dy\) is strictly convex and has derivative zero there. This is not a statement about the coupled-optimal center at positive \(\rho\).

It remains to check that this additional constraint has not removed the positive second variation. The additive normalization cancels in \(I_\rho\), so first work with \(\phi_\varepsilon\) of (38) before centering. Its conjugate is obtained either by Legendre expansion, giving
\[
 \phi_\varepsilon^*(y)=q(y)-\varepsilon g(y)
                         +\frac{\varepsilon^2}{4}|\nabla g(y)|^2
                         +O(\varepsilon^3),
\tag{42}
\]
or by the reflection identity and a constant, which cancels on using the normalized pair. For a direct verification of (42), (38) is a uniform expansion with first-order term of bounded derivatives and second-order term \(|\nabla g|^2/4\) with bounded derivatives. Legendre transforming the truncated expansion changes the uniform \(O(\varepsilon^3)\) error by at most the same magnitude, since changing a potential by a uniformly bounded error changes its conjugate by at most that error (compare the defining suprema in both directions). Applying the maximizing-point expansion in Section 2 to \(q+\varepsilon g+\varepsilon^2|\nabla g|^2/4\) gives
\(q-\varepsilon g+\varepsilon^2(|\nabla g|^2/2-|\nabla g|^2/4)\), proving (42).

Under the same coupled Gaussian of (13), the sum of (38), (42) therefore produces first exponent variation \(g(Y)-g(X)\) and second exponent coefficient \(-(|\nabla g(X)|^2+|\nabla g(Y)|^2)/4\). The marginal laws coincide, so the quadratic coefficient of the normalized integral is again exactly \(Q_\rho(g)\) in (13).

Finally the centering transform (39) with \(a=O(\varepsilon^2)\) changes the primal expansion, up to its additive constant, by \(2a\cdot x+O(|\varepsilon|^3)\) uniformly in the nonlinear remainder: the quadratic terms give the indicated linear change plus \(O(|a|^2)\), and the higher terms have bounded derivatives or uniformly \(O(\varepsilon^3)\) remainders. The conjugate is the reflected potential, hence its corresponding linear change is \(-2a\cdot y\) and the additive constants cancel in the normalized pair integral. The combined exponent change is \(2a\cdot(Y-X)+O(|\varepsilon|^3)\), whose order-two expectation is zero under the coupled Gaussian by equal zero marginal means. Products with the existing first-order exponent contribute only order three in expectation, by the same Gaussian domination in Section 2. Therefore
\[
                 \frac{I_\rho(\Psi_\varepsilon)}{I_\rho(q)}
                    =1+\varepsilon^2 Q_\rho(g)+o(\varepsilon^2)>1
\]
for sufficiently small nonzero \(\varepsilon\), by (34). These actual smooth strongly convex counterexamples satisfy both center constraints and (33), completing the promised stronger version of Theorem B.

In particular no failure of the asserted bound can be dismissed merely as having chosen a centered primal density but an uncentered Legendre-dual density: the example may be chosen so that the two densities are point reflections of one another and both are exactly centered. They remain nonsymmetric and do not contradict the unconditional restriction.

## 7. Scope and related questions

The factor \(a_1>0\) in (16) is not by itself a counterexample: a linear perturbation changes the barycenter. The crucial new mechanism is (18)–(23), showing that higher odd trace-radial Hermite components can cancel the source's barycenter constraint at sufficiently small cost when the variance of the coupled marginal differs from the variance that defines that constraint. This is precisely why replacing the original centering condition by a different centering condition under the coupled marginal would remove this particular instability. The cutoff and exact recentering steps make the direction an actual smooth strongly log-concave example, rather than a formal divergent cubic or a merely approximate zero-mean function.

We emphasize again that the original statement (1) allows those nonsymmetric centered examples and requires the same bound for every dimension and coupling. Our examples violate it even for true dual potentials. The source's closely related Conjecture 8.9 is disproved by its exact functional identity. We do not infer failure of Conjecture 8.2 for convex domains centered at their Lebesgue centroid, nor of the version with minimization over the center, nor of any even or unconditional restriction. Such geometric/alternative-center reductions require additional analysis; a high-dimensional convex-body approximation need not preserve the required barycenter after the variance rescaling. At coupling zero the classical functional Santaló inequality remains entirely consistent with our calculation.

Prior and internal verification: direct actual arXiv:2012.12159v3 Definition 8.3 and Conjectures 8.7/8.9 were inspected, including the original fixed-center barycenter condition and the unconditional Theorem 8.11. A fresh live screen at 00:50 UTC January 2 across WRS (14,045 records) and AIRR (5,303 records) and targeted conventional current searches returned no exact coupled-functional centered counterexample; the canonical own tree 6c14261964cecbe973f32ad904dbb44fc8a077e6 broad Faifman–Santaló/coupled-functional/Funk-functional aliases likewise returned no matching prior. All four internal independent mathematical audits (root, comb, discovery and prior) cold reconstructed the constrained Hessian, exact finite positive direction, actual centered cutoff examples, phase threshold and high-dimensional limit, and the antipodal-self-dual both-barycenter refinement. Comb and discovery independently replayed all four integer margins in (29), matching exactly. This is scoped prior screening and internal proof review, not external peer review or a first-priority guarantee.
