# Subcritical transmitting singular Grushin control: a uniform entire-characteristic moment method

## Abstract

For the same singular interior Grushin model and exact transmitting domain of Morancey (2015) treated in the companion critical-time theorem, we prove null controllability on every one-sided vertical strip in every positive time when \(0<\gamma<1\), for every inverse-square exponent \(0<\nu<1\). Thus the companion's critical and supercritical results and this subcritical theorem give the entire strip time phase for arbitrary real \(\gamma>0\). The proof is a direct moment method that does not require analytic continuation of the spatial potential or individual uniform eigenvalue gap estimates. We use the product of the even and odd characteristic entire functions. An exact Wronskian identity bounds its derivative at every spectral zero; a Paley–Wiener multiplier then constructs the time dual family with cost exponential in the transverse frequency plus the square root of the eigenvalue. The singular branch ground-state transformation proves a superlinear lower bound on the first mode energy for \(\gamma<1\), which absorbs that exponential cost.

## 1. Statement and earlier exact scope

Fix \(0<\nu<1\), \(\beta_\pm=1/2\pm\nu\), \(c_\nu=\nu^2-1/4\), \(q=n\pi\), \(n\ge1\), and \(\gamma>0\). Our one-dimensional mode is
\[
 A_{q,\gamma}=-\partial_x^2+\frac{c_\nu}{x^2}+q^2|x|^{2\gamma}
 \quad\text{on }(-1,1).
 \tag{1}
\]
The outer endpoints are Dirichlet. The exact singular domain is Morancey [1, equation (2.5)], as in the companion [2, §1]: the one-sided singular coefficients of \(x^{\beta_+},x^{\beta_-}\) obey
\[
 c_1^-+c_2^-+c_1^++c_2^+=0,\qquad
 \beta_+ c_1^-+\beta_-c_2^-=\beta_+c_1^++\beta_-c_2^+,
 \tag{2}
\]
with an \(H^2\) regular part vanishing along with its first derivative at zero. We import the established selfadjointness, nonnegativity, and Fourier mode decomposition of [1], exactly as in [2]. The \(q=0\) extension is nonnegative as in the proof of [1, Proposition 2.2]. Reflection invariance gives exact half-interval restrictions with
\[
 c_1=\kappa_e c_2,\quad \kappa_e=-1;\qquad
 c_1=\kappa_o c_2,\quad
 \kappa_o=(\nu-1/2)/(\nu+1/2).
 \tag{3}
\]
Their difference is strictly positive for every \(0<\nu<1\). These are not independently imposed boundary conditions at the singularity; they are the two parity sectors of (2).

As before for \(0<a<b<1\), observation on \(\omega=(a,b)\times(0,1)\) of the full two-dimensional heat semigroup is equivalent by Parseval to the mode inequality
\[
 \|e^{-T A_{q,\gamma}}v\|_2^2
 \le C_T\int_0^T\|e^{-tA_{q,\gamma}}v\|_{L^2(a,b)}^2dt
 \quad(q=n\pi)
 \tag{4}
\]
with one constant for all \(q\). Hilbert space duality gives the equivalence to null control. The explicit formulation and duality are proved in [2, §1] and not changed here.

**Theorem 1.** For every real \(0<\gamma<1\), every \(0<\nu<1\), and every such one-sided strip, (4) holds for every \(T>0\). More generally, for any fixed \(\gamma>0\) and \(T>0\) there are positive constants \(C,C_T,c_T\), independent of \(q=n\pi\), such that
\[
 \|e^{-T A_{q,\gamma}}v\|_2^2
 \le C_T \exp(Cq-c_T q^{2/(1+\gamma)})
       \int_0^T\|e^{-tA_{q,\gamma}}v\|_{L^2(a,b)}^2dt .
 \tag{5}
\]
The strong negative term in (5) is useful for subcritical \(\gamma<1\), when it dominates \(Cq\) for any fixed \(T\). In the critical case (5) is only a coarse observability bound at fixed \(q\); it is not the sharp critical-time statement.

**Corollary 2 (entire one-sided-strip phase).** Combining Theorem 1 with [2, Theorems 1–2], the null-control time set of the original transmitting model (2) on a one-sided strip is exactly
\[
 \begin{cases}
 (0,\infty), &0<\gamma<1,\\
 (a^2/[4(1-\nu)],\infty), &\gamma=1,\\
 \varnothing, &\gamma>1.
 \end{cases}
 \tag{6}
\]
In the middle line the endpoint fails. At \(\nu=1/2\) we still mean the exact domain (2), not automatically the usual nonsingular Grushin realization. No claim for arbitrary observation geometry is made.

The source [1] expressly leaves the singular two-dimensional null-control question after proving approximate controllability. Lissy–Lourme [3], actual 2025 v2 §5 pp.40–41 and 2026 publication, answer the one-dimensional inverse-square problem and explicitly retain the two-dimensional one-sided strip. Vanlaere [4] establishes sharp times for a different boundary-singularity/higher-dimensional Friedrichs setting, and the ordinary Grushin sources [5] prove the classical subcritical and critical regimes in their specified nonsingular domains. The present theorem concerns the exact transmitting sector for arbitrary real subcritical powers. The companion [2] handles the critical/supercritical regimes; its critical proof originally obtained a coarse estimate from a holomorphic spatial Frobenius transmutation specific to the oscillator \(\gamma=1\). The time-characteristic method here is an independent coarse bound valid for any real \(\gamma>0\), without analyticity in the spatial variable at zero.

## 2. Entire characteristic solutions for arbitrary powers

Put \(\eta_\pm=\pm\nu\). For \(x>0\), the normalized Frobenius branch \(x^{\beta_\sigma}F_\sigma(x;z,q)\) is constructed by the exact Volterra equation
\[
 F_\sigma(x)=1+
    \int_0^x t^{-2\beta_\sigma}
      \int_0^t s^{2\beta_\sigma}(q^2s^{2\gamma}-z)F_\sigma(s)\,ds\,dt .
 \tag{7}
\]
Since \(2\beta_\sigma>-1\), the nested integrals are well-defined; successive Volterra iterations give the unique solution. On \(0\le x\le1\) absolute values are bounded by the iterations with constant multiplier \(q^2+|z|\). The repeated double integral of one has denominator \(4^k k!(1+\eta_\sigma)_k\), bounded below by \(c_\nu^k(k!)^2\). Thus
\[
 |F_\sigma(x;z,q)|\le C e^{C(1+q+\sqrt{|z|})},\qquad
 |F_\sigma'(1;z,q)|\le C(1+q^2+|z|)
                e^{C(1+q+\sqrt{|z|})}.
 \tag{8}
\]
The derivative bound follows also directly from the once-differentiated (7). Uniform convergence of the Volterra series on compact \(z\)-sets establishes entire dependence on \(z\), including of the endpoint values and derivatives. No holomorphic spatial extension is required for \(x^{2\gamma}\).

Near zero, (7) gives \(F_\sigma(x)=1+O_{q,z}(x^2)\), \(F_\sigma'(x)=O_{q,z}(x)\), and \(F_\sigma''(x)=O_{q,z}(1)\) as \(x\downarrow0\); the latter follows by differentiating once more in its radial ODE. These estimates, since \(\beta_\sigma>-1/2\), show that the remainder \(x^{\beta_\sigma}(F_\sigma-1)\) has square-integrable second derivative and zero value and first trace at zero. In particular the two Frobenius solutions exactly match the domain coefficients in (2). Their Wronskian is \(2\nu\) when ordered minus then plus, by the asymptotics at zero and the absence of a first-derivative term in the original ODE. They span its solution space on \(x>0\).

For either \(\kappa\in\{\kappa_e,\kappa_o\}\) define
\[
 u_\kappa(x;z)=x^{\beta_-}F_-(x;z,q)
                     +\kappa x^{\beta_+}F_+(x;z,q),\qquad
 \phi_\kappa(z)=u_\kappa(1;z).
 \tag{9}
\]
These have fixed singular coefficients \(c_2=1,c_1=\kappa\) at every \(z\), solve the exact differential equation, and depend entirely on \(z\) at the regular endpoint. Nonzero solutions obeying (3) are multiples of (9): if \(c_2=0\) then \(c_1=0\) and the solution is zero by the Frobenius basis. Define the full-mode characteristic entire function
\[
 \Phi_q(z)=\phi_{\kappa_e}(z)\phi_{\kappa_o}(z).
 \tag{10}
\]
Its zeros are precisely the eigenvalues of the two parity restrictions, which combine to the full mode, by (9) and the original transmission domain. Selfadjointness implies all zeros are real. For every \(q\), the parity resolvents are compact, by the same rank-one comparison with the Friedrichs singular interval restriction as [2, §2]. Since the additional \(q^2x^{2\gamma}\ge0\) is a bounded multiplier for each fixed \(q\), the Hardy comparison for the Friedrichs restriction gives the uniform count
\[
 \#\{\lambda_j(A_{q,\gamma})\le\Lambda\}
       \le C(1+\sqrt\Lambda),\qquad\Lambda\ge0 .
 \tag{11}
\]
Indeed each parity differs from Friedrichs by a rank-at-most-one resolvent perturbation at a common negative point, imposing at most one difference in count by interlacing, and both parities are nonnegative. This is independent of \(q,\gamma\) in the stated range. The growth estimate from (8) yields
\[
 |\Phi_q(z)|\le \exp(C(1+q+\sqrt{|z|})).
 \tag{12}
\]

The crucial derivative estimate requires no gap theorem. We use the exact constant Wronskian
\[
 W(u_{\kappa_e},u_{\kappa_o})
 :=u_{\kappa_e}u_{\kappa_o}'-u_{\kappa_e}'u_{\kappa_o}
 =2\nu(\kappa_o-\kappa_e)=:w_\nu>0 .
 \tag{13}
\]
It is computed at zero from their fixed Frobenius coefficients; the higher terms give zero limit to the Wronskian since \(\beta_->-1/2\). Their common differential equation then makes it constant. In particular the characteristic factors in (10) have no common zero.

For a real eigenvalue \(\lambda\) of parity \(\kappa\), differentiate its normalized solution in \(z\) at \(z=\lambda\), denoting the derivative by \(\dot u\). The coefficients at zero of \(u=u_\kappa(\cdot;\lambda)\) are constant in \(z\), so those of \(\dot u\) vanish. The Wronskian \(W(u,\dot u)\) tends to zero at zero: one may either use the exact Frobenius expansions and their differentiated estimates \(O(x^2)\), or the resulting powers \(x^{2\beta_-+1}\to0\). The differentiated equation gives \(W'(u,\dot u)=-u^2\). At the regular endpoint \(u(1)=0\). Integrating gives the exact norming identity
\[
 u'(1)\phi_\kappa'(\lambda)=\int_0^1 u(x)^2 dx>0 .
 \tag{14}
\]
The solutions are real for real \(z\) because (7) and the coefficient \(\kappa\) are real. In particular \(u'(1)\ne0\) and \(\phi_\kappa'(\lambda)\ne0\). Together with (13), this proves every eigenvalue is simple in the full mode and every zero of (10) has precisely order one. More importantly,
\[
 |\Phi_q'(\lambda)|=w_\nu
     \frac{\int_0^1 |u_\kappa(x;\lambda)|^2 dx}{|u_\kappa'(1;\lambda)|^2}.
 \tag{15}
\]
Indeed at a zero of one factor, the other factor has absolute value \(w_\nu/|u_\kappa'(1)|\) by (13), and (14) evaluates the derivative of the vanishing factor. This identity automatically accounts for a possibly very close pair of parity eigenvalues.

For \(K=1+q+\sqrt\lambda\), choose \(\delta=c/K\) with a fixed sufficiently small \(c>0\). The Volterra estimate on \([0,\delta]\) gives uniformly
\(F_\pm(x)=1+O(c^2)\) there, since \(q^2+|\lambda|\le K^2\). With \(c\) also small enough that \(|\kappa| \delta^{2\nu}\) is uniformly small for both finite \(\kappa\)'s, we get
\[
 |u_\kappa(x;\lambda)|\ge c' x^{\beta_-}
       \qquad(\delta/2\le x\le\delta).
 \tag{16}
\]
Thus the integral in (15) is at least \(c''\delta^{2\beta_-+1}=c''\delta^{2-2\nu}\). The upper derivative bound (8) absorbs all polynomial factors into an exponential. We conclude
\[
 |\Phi_q'(\lambda_j)|\ge
       \exp(-C(1+q+\sqrt{\lambda_j})) .
 \tag{17}
\]
This is uniform in the eigenvalue index and \(q\). No estimate of the minimum pair separation, or product of spacings, has been assumed.

All eigenvalues are strictly positive for \(q\ge\pi\) and bounded away from zero uniformly in \(q\). Indeed \(A_{q,\gamma}\ge A_{\pi,\gamma}=A_{0,\gamma}+\pi^2 |x|^{2\gamma}\) as forms, where the \(q=0\) inverse-square realization is nonnegative by [1]. A vector with zero energy for \(A_{\pi,\gamma}\) would have zero integral against the strictly positive a.e. \(|x|^{2\gamma}\) and hence be zero. Compact resolvent then gives a strictly positive lowest eigenvalue. This argument uses only the fixed \(\gamma,\nu\), not the sharper high-\(q\) lower bound proved in §5.

## 3. A uniform family of compactly supported time dual functions

Fix any \(T>0\) and choose a positive \(\varepsilon<T/2\), for example \(\varepsilon=T/4\). From (12),(17) we construct duals to the time exponentials \(e^{-\lambda_j t}\) on \((0,2\varepsilon)\).

Choose \(A>0\) sufficiently large, depending only on the constant \(C\) in (12) (and the fixed parameters), and an integer \(K_0\ge2\) so large that \(\sum_{k\ge K_0}A/k^2\le\varepsilon\). Define the even entire multiplier
\[
 M(z)=\prod_{k=K_0}^\infty \frac{\sin(Az/k^2)}{Az/k^2},
 \tag{18}
\]
with value one at zero. Uniform convergence on compact sets follows from the quadratic Taylor bound and \(\sum k^{-4}<\infty\). Since each sinc factor is the Fourier transform of a normalized interval measure, its modulus is at most \(\exp((A/k^2)|\Im z|)\). Thus
\[
 |M(z)|\le e^{\varepsilon|\Im z|}.
 \tag{19}
\]
Moreover \(M(-i\lambda)\ge1\) for real \(\lambda\ge0\), since every factor becomes \(\sinh(A\lambda/k^2)/(A\lambda/k^2)\ge1\); the product is finite for each fixed \(\lambda\). On the real axis use the at most one bound on all factors and the at most \(1/2\) bound whenever \(A|x|/k^2\ge2\). Their number for \(K_0\le k\le\sqrt{A|x|/2}\) gives
\[
 |M(x)|\le C_{\varepsilon,A}
     \exp(-(\log2)\sqrt{A/2}\,\sqrt{|x|}),\qquad x\in\mathbb R .
 \tag{20}
\]
For smaller \(|x|\) enlarge the constant. Choose \(A\) so that the coefficient of \(\sqrt{|x|}\) in (20) exceeds that in (12) by at least one. This does not change the allowed type \(\varepsilon\), since \(K_0\) can be increased independently.

Define the entire interpolation functions
\[
 G_j(z)=
 \frac{\Phi_q(iz)}{(iz-\lambda_j)\Phi_q'(\lambda_j)}
      \frac{M(z)}{M(-i\lambda_j)} .
 \tag{21}
\]
The quotient is entire with the removable singularity at \(z=-i\lambda_j\), since the zero is simple by (14)–(15). It takes value \(\delta_{jk}\) at \(z=-i\lambda_k\), for every \(k\). Its exponential type is at most \(\varepsilon\) by (12),(19): the quotient involving \(\Phi_q\) has order at most \(1/2\) outside a fixed neighborhood of its removable point, and is analytic inside. Constants in the type statement for each function are immaterial. On the real axis \(|ix-\lambda_j|\ge\lambda_j\ge c>0\) by the preceding uniform ground positivity. By (12),(17),(20),
\[
 \|G_j\|_{L^2(\mathbb R)}
 \le C_{\varepsilon}\exp(C(1+q+\sqrt{\lambda_j})).
 \tag{22}
\]
The residual factor \(e^{-\sqrt{|x|}}\) is square-integrable, and \(M(-i\lambda_j)\ge1\).

The standard \(L^2\) Paley–Wiener theorem [6] for entire functions of exponential type at most \(\varepsilon\) whose real restriction is square integrable now gives \(g_j\in L^2(\mathbb R)\) supported on \([-\varepsilon,\varepsilon]\) (up to null sets) such that
\[
 G_j(z)=\int_{-\varepsilon}^{\varepsilon}g_j(t)e^{-izt}\,dt .
\]
The equality for all complex \(z\) follows from analyticity and the real-axis Fourier identity, and \(\|g_j\|_2=(2\pi)^{-1/2}\|G_j\|_2\) under this unnormalized transform convention. Evaluating at \(-i\lambda_k\) gives exact biorthogonality to \(e^{-\lambda_k t}\) on that interval. Shift the support into positive time by
\[
 h_j(t)=e^{\varepsilon\lambda_j}g_j(t-\varepsilon),
 \qquad 0<t<2\varepsilon.
\]
Then
\[
 \int_0^{2\varepsilon}h_j(t)e^{-\lambda_k t}\,dt=\delta_{jk},
 \qquad
 \|h_j\|_2\le C_\varepsilon
     \exp(\varepsilon\lambda_j+C(1+q+\sqrt{\lambda_j})).
 \tag{23}
\]
The sign in the shift is fixed by \(e^{-\lambda_k(t-\varepsilon)}e^{-\varepsilon\lambda_k}\). These are scalar linear duals, no conjugation is needed in their moment formula; Cauchy–Schwarz still applies to their absolute products. This explicit construction handles all eigenvalues including arbitrary close even/odd neighbors.

## 4. Observed eigenfunction norm and global mode cost

For every eigenvalue \(\lambda_j\) and corresponding \(L^2(-1,1)\)-normalized full eigenfunction \(\psi_j\), we show
\[
 \|\psi_j\|_{L^2(a,b)}
          \ge \exp(-C(1+q+\sqrt{\lambda_j})).
 \tag{24}
\]
Fix its parity and the real solution \(u=u_\kappa(\cdot;\lambda_j)\) from (9). First its half-line norm is bounded above by \(\exp(CK)\), \(K=1+q+\sqrt{\lambda_j}\), by (8) and integrability of the powers \(x^{\beta_\pm}\). It suffices to give a lower bound of this form for the observed norm of \(u\) before normalization. As in (16), choose \(\delta=c/K\) small enough that \(\delta<a\) for all \(q\) and \(|u(\delta)|\ge c'\delta^{\beta_-}\). On \(x\in[\delta,b]\), the pair \(Y=(u,u'/K)\) solves a first-order system whose coefficient matrix has norm at most \(CK\), because
\[
 |q^2x^{2\gamma}+c_\nu/x^2-\lambda_j|
          \le CK^2,\qquad\delta\le x\le b<1.
\]
The transfer matrix and its inverse between any two such points have norms at most \(\exp(CK)\) by the elementary Gronwall estimate for the first-order ODE, including the backwards equation. Therefore \(|Y(x)|\ge \exp(-CK)\) on any fixed smaller interval \([a',b']\subset(a,b)\), absorbing the possible polynomial value \(\delta^{\beta_-}\). A standard local Caccioppoli inequality on \((a,b)\) gives, with a fixed cutoff supported inside this interval and equal to one on \([a',b']\),
\[
 \int_{a'}^{b'} |u'|^2\,dx
          \le CK^2\int_a^b|u|^2\,dx .
\]
It follows directly by integrating the equation \(u''=(q^2x^{2\gamma}+c_\nu/x^2-\lambda_j)u\) against the squared cutoff times \(\bar u\), and absorbing the cross term by Cauchy–Schwarz; the potential there has absolute value at most \(CK^2\). Integrating the pointwise lower bound on \(|Y|^2\) over \([a',b']\) now gives \(\|u\|_{L^2(a,b)}\ge e^{-CK}\). Dividing by its upper half-interval norm and the \(\sqrt2\) factor for the full parity eigenfunction proves (24).

Let \(u(t)=e^{-t A_{q,\gamma}}v\), \(v=\sum_j b_j \psi_j\). For each \(j\), exact time biorthogonality (23) implies in \(L^2(a,b)\)
\[
 b_j\psi_j|_{(a,b)}
       =\int_0^{2\varepsilon} h_j(t)\,u(t)|_{(a,b)}\,dt.
 \tag{25}
\]
This is first true on finite spectral sums, and then on all \(v\): their partial sums converge uniformly in \(t\ge0\) in \(L^2\) by contraction and orthonormality, and the fixed \(h_j\) integral is a continuous map by Cauchy–Schwarz. Let \(I=\int_0^T\|u(t)\|_{L^2(a,b)}^2dt\). Since \(2\varepsilon<T\), (23)–(25) and (24) give
\[
 |b_j|^2
 \le C_T \exp(2\varepsilon\lambda_j+C(1+q+\sqrt{\lambda_j}))\,I.
 \tag{26}
\]
At the final time, orthogonality then gives
\[
 \begin{split}
 \|u(T)\|_2^2&\le
 C_T e^{Cq} I\sum_j
               \exp(-2(T-\varepsilon)\lambda_j+C\sqrt{\lambda_j})\\
 &\le C_T' e^{Cq-c_T'\lambda_0(q,\gamma)} I ,
 \end{split}
 \tag{27}
\]
where \(\lambda_0\) denotes the lowest eigenvalue. To justify the uniform last step, absorb \(C\sqrt\lambda\) into, for example, \((T-\varepsilon)\lambda+C_T''\) by the elementary square inequality, and factor \(\exp(-\frac12(T-\varepsilon)\lambda_0)\) from the remaining sum. The residual \(\sum_j e^{-\frac12(T-\varepsilon)\lambda_j}\) is bounded independently of \(q\) by (11), by integrating the counting function against a decaying exponential. Thus (27) holds for every fixed \(T>0\) and every \(q\ge\pi\). It is a coarse exact mode observability estimate whose parameter dependence is explicit.

## 5. Uniform positive scaled ground energy for every real \(\gamma>0\)

Set
\[
 r=q^{1/(1+\gamma)}x,\qquad L_q=q^{1/(1+\gamma)},\qquad
 \mu=q^{-2/(1+\gamma)}\lambda .
\]
The scaled positive-side operator is
\[
 -\frac{d^2}{dr^2}+\frac{c_\nu}{r^2}+r^{2\gamma}
 \quad(0<r<L_q),\qquad w(L_q)=0 .
\]
The endpoint condition in a parity sector becomes exactly
\[
 C_1=\kappa q^{-2\nu/(1+\gamma)} C_2 ,
 \tag{28}
\]
from the difference \(2\nu\) between the Frobenius exponents. For a normalized eigenfunction \(w(r)\), write \(w(r)=r^{\beta_-}v(r)\) and \(\omega_\nu(r)=r^{1-2\nu}\). The singular inverse-square expression conjugates to
\[
 -v''-(1-2\nu)r^{-1}v'+r^{2\gamma}v=\mu v .
\]
The weighted energy identity is exact:
\[
 \mu\int_0^{L_q}\omega_\nu|v|^2 dr
 =\int_0^{L_q}\omega_\nu(|v'|^2+r^{2\gamma}|v|^2)\,dr
      +2\nu\kappa q^{-2\nu/(1+\gamma)}|v(0)|^2 .
 \tag{29}
\]
To see the boundary term, the Frobenius expansion from (7) with oscillator coefficient one gives \(v(r)=C_2+C_1 r^{2\nu}+O(r^2)\) and derivative \(2\nu C_1 r^{2\nu-1}+O(r)\) as \(r\downarrow0\) (the plus-branch remainder is higher order). Thus \(\omega_\nu(r)v'(r)\to2\nu C_1\) and \(v(0)=C_2\). All weighted integrals near zero are finite since \(0<\nu<1\); in particular \(r^{1-2\nu}|v'|^2=O(r^{2\nu-1}+r^{3-2\nu})\). Integrating by parts on \((\delta,L_q)\), using \(v(L_q)=0\), and letting \(\delta\downarrow0\) gives \(+2\nu C_1\overline{C_2}\) as the lower-end boundary term, which equals the last term in (29) by (28). This accounts for its possibly negative even-sector sign rather than assuming a Friedrichs quadratic form.

For \(L_q\ge2\), define
\[
 E(v)=\int_0^{L_q}\omega_\nu (|v'|^2+r^{2\gamma}|v|^2)\,dr.
\]
There is a constant independent of \(L_q\) such that
\[
 \int_0^{L_q}\omega_\nu |v|^2\,dr+|v(0)|^2\le C_{\nu,\gamma} E(v).
 \tag{30}
\]
Indeed for \(r\in[0,1]\), \(s\in[1,2]\), Cauchy–Schwarz in the integral of \(v'\) gives
\[
 |v(r)|^2\le
 2|v(s)|^2+
 2\left(\int_0^2\omega_\nu |v'|^2\right)
   \left(\int_0^2\omega_\nu^{-1}\right).
\]
The integral of the reciprocal weight is finite for \(\nu>0\). Averaging the first term over \(s\in[1,2]\) with weight \(\omega_\nu\) bounds it by a constant times the potential part of \(E(v)\), since \(s^{2\gamma}\ge1\) there. This gives the uniform bound on \(|v(r)|^2\) including \(r=0\). Now integrate for \(r\in(0,1)\) against the finite weight \(\omega_\nu\) (finite because \(\nu<1\)); on \(r\ge1\), the weighted mass is already bounded by the potential part. This proves (30) for our eigenfunctions, or by trace approximation for the natural weighted energy class.

Both \(\kappa\)'s in (3) are fixed. Since \(q^{-2\nu/(1+\gamma)}\to0\), (29),(30) imply for all sufficiently large \(q\)
\[
 \mu\int \omega_\nu |v|^2
 \ge \tfrac12 E(v)\ge c_{\nu,\gamma}\int\omega_\nu|v|^2 .
\]
Every nonzero eigenfunction lies in a parity sector, so this gives the uniform lower bound
\[
 \lambda_0(q,\gamma)\ge c_{\nu,\gamma} q^{2/(1+\gamma)}
 \tag{31}
\]
for large \(q\). Adjusting the constant to the finitely many remaining \(q=n\pi\), which are strictly positive by §2, proves it for all modes. No spectral asymptotic or limiting half-line operator was needed for the lower bound.

Combining (27) and (31) proves (5). If \(0<\gamma<1\), \(2/(1+\gamma)>1\), so for any fixed \(T>0\) the factor \(\exp(Cq-c_Tq^{2/(1+\gamma)})\) is uniformly bounded on all \(q=n\pi\). This gives (4), hence the exact null-controllability assertion. For \(\gamma=1\), (27) in particular gives a coarse bound \(\exp(C_T+Cq)\) at every fixed positive time, an alternative to [2, §4]; the sharp low-mode proof of [2, §§5–6] is what determines the precise threshold. The noncontrol for \(\gamma>1\) remains the separate Agmon-based proof of [2, §7]. With these exact results the full one-sided-strip phase (6) follows.

## References and proof status

[1] M. Morancey, *Approximate controllability for a 2D Grushin equation with potential having an internal singularity*, Ann. Inst. Fourier 65 (2015), 1525–1556, exact domain (2.5), Proposition 2.2/2.10 and concluding open null-control question. https://www.numdam.org/item/10.5802/aif.2966.pdf

[2] *Morancey's transmitting singular Grushin equation: exact critical one-sided-strip null-control time*, companion manuscript January 2, 2027, exact critical and supercritical phase, independently cold-reviewed. See `critical-proof.md`, in this same repository folder. The present argument also provides a new direct coarse estimate replacing the spatial analytic-series estimate if desired, while relying on that companion for the sharp oscillator threshold and noncontrol.

[3] P. Lissy, T. Lourme, *Null controllability of the 1D heat equation with interior inverse square potential*, arXiv:2505.07302v2, J. Differential Equations 463 (2026), 114221, §5 printed preprint pp.40–41; exact remaining two-dimensional critical one-sided strip. https://arxiv.org/pdf/2505.07302v2 . Their moment-method strategy and one-dimensional result are credited; our entire-characteristic derivative identity and parameter estimates concern the distinct all-mode singular Grushin problem.

[4] R. Vanlaere, *Observability properties of the singular Grushin equation*, arXiv:2602.08044v2, introduction and Theorem 1.3, other Friedrichs boundary/interior geometries. https://arxiv.org/pdf/2602.08044v2

[5] K. Beauchard, P. Cannarsa and R. Guglielmi, *Null controllability of Grushin-type operators in dimension two*, J. Eur. Math. Soc. 16 (2014), 67–101; K. Beauchard, L. Miller and M. Morancey, *2D Grushin-type equations: Minimal time and null controllable data*, J. Differential Equations 259 (2015), 5813–5845. Earlier nonsingular Grushin phase.

[6] Classical \(L^2\) Paley–Wiener Fourier theorem for entire functions of bounded exponential type; e.g. R. E. A. C. Paley and N. Wiener, *Fourier Transforms in the Complex Domain*, AMS Colloquium Publications 19 (1934). We use its standard support conclusion only. The sinc multiplier, characteristic derivative estimate, and duals are constructed explicitly above.

The subcritical theorem permits every real \(0<\gamma<1\) without any rationality or analyticity assumption on the positive power; the underlying argument uses a real Volterra equation and entire dependence only on the spectral parameter. The companion exact critical and supercritical results are credited, as are the classical nonsingular and distinct Friedrichs antecedents. Two cold adversarial mathematical reviews and a director reconstruction checked the characteristic derivative, entire product Fourier dual, explicit growth and observed norm, and the weighted singular ground-state lower bound. No arbitrary-set observation geometry, critical cost asymptotic or external validation is claimed.
