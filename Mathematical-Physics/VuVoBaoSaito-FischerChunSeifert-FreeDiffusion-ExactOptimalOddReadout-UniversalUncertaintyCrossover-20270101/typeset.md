# The optimal odd current in driven free diffusion: exact uncertainty variational principle and universal strong-drive time crossover

Blake Stone — 1 January 2027

## Abstract

For stationary driven free underdamped diffusion, recent work exhibits an exponentially small conventional thermodynamic uncertainty factor using a prescribed error-function velocity readout. We determine the sharp optimum over **all** time-independent odd velocity readouts of finite stationary variance, including smooth bounded readouts. For dimensionless mean velocity \(\mu>0\) and dimensionless observation time \(t\), the optimal factor \(\mathcal Q_\mu(t)\) is strictly positive and has an exact dual variational characterization. As \(\mu\to\infty\) the entire time crossover occurs at \(t\mu^2\) of order one:
$$
\mathcal Q_\mu(t)\sim\frac{\phi(\mu)}{\mu}\,\mathcal{C}(t\mu^2),
\qquad
\mathcal{C}(a)\sim\frac{\pi a}{2}\ (a\downarrow0),
\qquad \mathcal{C}(\infty)=\frac{\pi^3}{4}.
$$
Here \(\phi\) is the standard Gaussian density; the asymptotic holds along every sequence of positive observation times, including the infinite-time diffusivity. The universal intermediate profile is determined by a coercive, one-dimensional constant-coefficient spectral variational problem and is continuous and strictly increasing. An explicit smooth bounded readout \(F(\mu v)=\tanh(\mu v)+\mu v\,\operatorname{sech}^2(\mu v)\) attains the sharp large-time coefficient whenever \(t\mu^2\to\infty\); the simple \(\tanh(\mu v)\) readout attains the small-time coefficient. Thus the best steady-current uncertainty scales as \(\kappa^{-1/2}e^{-\kappa/2}\), with an exact prefactor, where \(\kappa=\mu^2\) is the dimensionless dissipation. No position-dependent or feedback readout is optimized here; the friction-response uncertainty bound is not contradicted.

## 1. Model, source, and claims

Consider a unit-mass particle driven by a positive constant force \(f\) with friction \(\gamma>0\) and temperature \(T>0\), on a ring:
$$
dx_s=v_s\,ds,\qquad dv_s=(f-\gamma v_s)ds+\sqrt{2\gamma T}\,dW_s .
$$
The stationary velocity has mean \(f/\gamma\), variance \(T\), and the steady entropy production rate is \(\sigma=\gamma\kappa\), \(\kappa=(f/\gamma)^2/T\). Under \(V=v/\sqrt T\), \(t=\gamma s\), put \(\mu=\sqrt\kappa\); the dimensionless stationary velocity solves
$$
dV_t=(\mu-V_t)dt+\sqrt2\,dW_t,\qquad p_\mu(v)=\phi(v-\mu).
\tag{1}
$$
A current with integrand \(F(V)\), \(F\) real and odd, is antisymmetric under velocity reversal. For smooth odd \(F\) it is also a velocity-resolved displacement current with even weight \(F(v/\sqrt T)/v\) interpreted continuously at zero.

Vu, Vo, Bao and Saito [1], actual v2 (28 September 2026), Eq. (19) chooses \(F(V)=\operatorname{erf}(\alpha V)\), \(\alpha>0\), mean approaching one, and derives in Eqs. (20)–(21) the long-time conventional factor asymptotic at each fixed \(\lambda=2\alpha^2/(1+2\alpha^2)\in(0,1)\):
$$
Q_{\rm erf}\sim \ell(\lambda)\kappa^{-1}
 e^{-\lambda\kappa/(1+\lambda)}.
$$
This establishes exponential suppression, with an exponent strictly smaller than \(1/2\) for every fixed \(\alpha\). Their Eq. (22) friction-response factor remains bounded below by one. They explicitly distinguish their readout from the fixed odd-power free-diffusion conjecture of Fischer, Chun and Seifert [2]. Our question is optimization of the conventional factor over the entire odd velocity-readout class, rather than another family of examples. The foundational fluctuation-response identities and the phenomenon of exponential suppression are prior. We do not assert anything here about the periodic-potential comparator of [2] or their monomial-only conjecture, nor about other thermodynamic observables or an experiment.

Let \(\langle u\rangle=\int u(v)p_\mu(v)dv\). For \(0<t<\infty\) and \(F\in L^2(p_\mu)\) with \(m=\langle F\rangle\ne0\), define
$$
D_{\mu,t}(F)=\frac1{2t}\operatorname{Var}\left(\int_0^t F(V_s)ds\right),
\qquad
Q_{\mu,t}(F)=\frac{\mu^2D_{\mu,t}(F)}{m^2}.
\tag{2}
$$
For \(t=\infty\), use the limiting diffusivity in (2). This is precisely [1]'s normalization for the infinite-time conventional factor, with the finite-time version equal to half the product in [2] (their Eq. (1) uses lower bound two). Physical time change cancels \(\gamma\) in this dimensionless factor. Put
$$
\mathcal Q_\mu(t)=\inf_{\substack{F\in L^2(p_\mu),\ F(-v)=-F(v)\\
\langle F\rangle\ne0}} Q_{\mu,t}(F).
\tag{3}
$$
The infimum is unchanged if restricted to real odd compactly supported smooth readouts, or to smooth bounded odd readouts. It allows readouts depending on \(\mu,t\). We will give fixed formulas in the scaled variable \(\mu v\) for the two outer regimes.

Write \(\mathbb R_+=(0,\infty)\), let
$$
\mathcal{S}=\{r\in L^2(\mathbb{R};\mathbb{R}):r(-x)=e^x r(x)\ {\rm a.e.}\ x>0\},
\quad
B=-\partial_x^2+1/4,
$$
and on \(\mathcal{S}\) define the bounded real linear functional
$$
\ell(r)=2\int_0^\infty e^{-x/2}r(-x)\,dx .
\tag{4}
$$
For \(a>0\) put
$$
g_a(b)=\frac{b}{1-(1-e^{-ab})/(ab)}\quad(b>0),\qquad
g_a(0)=2/a,\qquad g_\infty(b)=b.
\tag{5}
$$
These are continuous nonnegative spectral multipliers. For \(a\in(0,\infty]\) define
$$
\mathcal{C}(a)=\sup_{0\ne r\in\mathcal{S}\cap H^1(\mathbb{R})}
\frac{\ell(r)^2}{\langle r,g_a(B)r\rangle_{L^2(dx)}}.
\tag{6}
$$
Unbounded operator quadratic expressions denote closed forms on their natural form domains.

**Theorem 1.** For every \(\mu>0\), \(\mathcal Q_\mu(t)>0\) for \(0<t\le\infty\). The profile (6) is positive, finite, continuous on \((0,\infty]\), strictly increasing on \((0,\infty)\), with
$$
\lim_{a\downarrow0}\mathcal{C}(a)/a=\pi/2,\qquad
\mathcal{C}(\infty)=\pi^3/4.
\tag{7}
$$
As \(\mu\to\infty\), uniformly in the sequential sense over \(0<t\le\infty\),
$$
\frac{\mathcal Q_\mu(t)}
{(\phi(\mu)/\mu)\mathcal{C}(t\mu^2)}\longrightarrow1.
\tag{8}
$$
In particular,
$$
\mathcal Q_\mu(\infty)\sim \frac{\pi^3}{4\sqrt{2\pi}}\,
\kappa^{-1/2}e^{-\kappa/2}.
\tag{9}
$$

**Theorem 2.** The explicit smooth bounded odd currents
$$
F_\mu^{\rm long}(v)=\tanh(\mu v)+\mu v\operatorname{sech}^2(\mu v),
\qquad F_\mu^{\rm short}(v)=\tanh(\mu v)
\tag{10}
$$
satisfy \(Q_{\mu,t}(F_\mu^{\rm long})/\mathcal Q_\mu(t)\to1\) whenever \(t\mu^2\to\infty\), and \(Q_{\mu,t}(F_\mu^{\rm short})/\mathcal Q_\mu(t)\to1\) whenever \(t\mu^2\to0\). These statements include no readout derivative constraint uniform in \(\mu\).

## 2. Stationary covariance, oddness, and exact duality

The self-adjoint nonnegative OU generator on \(L^2(p_\mu)\) is \(A=-\partial_v^2+(v-\mu)\partial_v\), associated to \(\int|h'|^2p_\mu\). Its eigenvalues are \(k=0,1,2,\ldots\), with shifted normalized Hermite polynomials; constants form its nullspace. The stationary Markov semigroup is \(e^{-sA}\). If \(u=F-\langle F\rangle\), stationarity and Fubini give
$$
D_{\mu,t}(F)=\int_0^t(1-s/t)\langle u,e^{-sA}u\rangle\,ds
=\langle u,K_t(A)u\rangle,
$$
where on positive eigenvalues
$$
K_t(k)=k^{-1}\left(1-\frac{1-e^{-tk}}{tk}\right),
\qquad K_\infty(k)=1/k.
\tag{11}
$$
All expressions are finite, and monotone convergence yields the infinite-time formula. In particular \(D_{\mu,t}\le D_{\mu,\infty}\). For \(k\ge1\), \(K_t(k)\) is comparable to \(1/k\) at each fixed positive \(t\). Consequently the norm \(\|u\|_{-1,t}^2=\langle u,K_t(A)u\rangle\) has a Hilbert completion on centered real functions, dual to the centered form domain of \(g_t(A)=K_t(A)^{-1}\), namely centered weighted \(H^1\). A dual test \(h\) can be used modulo constants with squared dual norm
$$
\mathcal E_{\mu,t}(h)=\langle h-\langle h\rangle,
g_t(A)(h-\langle h\rangle)\rangle .
\tag{12}
$$
For \(t=\infty\) this is just \(\int h'^2p_\mu\).

Set
$$
\mathcal H_\mu=\{h\in H^1(p_\mu):h(v)p_\mu(v)=h(-v)p_\mu(-v)\ {\rm a.e.}\}.
$$
Then the **exact positive optimum** is
$$
\boxed{\displaystyle
\mathcal Q_\mu(t)=\mu^2
\sup_{0\ne h\in\mathcal H_\mu}
\frac{\langle h\rangle^2}{\mathcal E_{\mu,t}(h)}.}
\tag{13}
$$
Here \(H^1(p_\mu)\) consists of locally weakly differentiable functions with both function and derivative square-integrable against \(p_\mu\).

For the proof, normalize currents to \(\langle F\rangle=1\). Such odd currents exist since \(\mu>0\); for instance a nonzero rescaling of a bounded smooth increasing odd function. Fix one \(F_0\). The centered currents to minimize form an affine subspace \(u_0+\mathcal{U}\), where \(u_0=F_0-1\), and \(\mathcal{U}\) consists of all odd \(L^2\) functions of zero mean. The squared distance to its closure in the Hilbert norm is the supremum of squared evaluation at \(u_0\) divided by squared dual norm over dual tests annihilating \(\mathcal{U}\). This assertion follows by orthogonal projection onto the closed linear subspace, or directly by Cauchy–Schwarz and its equality for the orthogonal component. It applies without assuming the original affine infimum is attained in \(L^2\).

We identify all those tests, not just a sufficient subclass. If \(g\in H^1(p_\mu)\) represents an annihilator, then its ordinary \(L^2(p_\mu)\) pairing with odd \(F\) vanishes for every such \(F\) with \(\langle F\rangle=0\). Since the mean functional is nonzero on the odd subspace, there is a real constant \(c\) with \(\langle Fg\rangle=c\langle F\rangle\) for all odd \(F\). Taking compactly supported odd test functions identifies the odd part of \((g-c)p_\mu\) as zero, so \(h=g-c\in\mathcal H_\mu\). Conversely every such \(h\) annihilates all odd \(F\) by reflection, so \(\langle u_0h\rangle=-\langle h\rangle\). Centering the dual test leaves its pairing and norm unchanged. This proves (13). A nonnegative even-weight compact test produces \(\langle h\rangle>0\), and no nonzero constant belongs to \(\mathcal H_\mu\); hence the ratio gives a strictly positive bound. Finiteness also follows using \(F_0\). Compactly supported smooth odd functions are dense in the odd subspace of \(L^2(p_\mu)\): restrict first to positive \(v\), where the norm is integration against \(p_\mu(v)+p_\mu(-v)\), then cut off near zero and infinity and approximate locally before odd reflection. Continuity of the mean and the covariance norm, followed by normalization, proves the smooth-compact assertion.

## 3. Rescaling the dual exactly

Every \(h\in\mathcal H_\mu\) has the representation
$$
h(v)=e^{-\mu v}H(v),\qquad H(-v)=H(v).
$$
Set \(x=\mu v\) and
$$
r(x)=e^{-x/2-x^2/(4\mu^2)}H(x/\mu).
\tag{14}
$$
Then \(r\in\mathcal{S}\),
$$
\|h\|_{L^2(p_\mu)}^2=\frac{\phi(\mu)}{\mu}\|r\|_2^2,\qquad
\langle h\rangle=\frac{\phi(\mu)}{\mu}\ell_\mu(r),
\quad
\ell_\mu(r)=2\int_0^\infty e^{-x^2/(4\mu^2)}e^{-x/2}r(-x)\,dx.
\tag{15}
$$
Both \(\ell,\ell_\mu\) are bounded on \(\mathcal{S}\), and \(\|\ell_\mu-\ell\|_{\mathcal{S}^*}\to0\) by dominated convergence in \(L^2(\mathbb R_+)\). One can also verify
$$
\|\ell\|_{\mathcal{S}^*}^2
=4\int_0^\infty\frac{e^{-x}}{1+e^{-2x}}dx
=\pi .
\tag{16}
$$
Indeed \(z(x)=r(-x)\) specifies \(r\), and \(\|r\|^2=\int_0^\infty(1+e^{-2x})z(x)^2dx\).

The unitary transformation by multiplication with \(\sqrt{p_\mu}\), then dilation of \(v\), turns \(A\) into \(\mu^2B_\mu\), with
$$
B_\mu=-\partial_x^2+(1-x/\mu^2)^2/4-1/(2\mu^2).
\tag{17}
$$
This follows by differentiating the Gaussian weight on smooth compactly supported functions and closing its nonnegative quadratic form. \(B_\mu\) is the translated and rescaled harmonic oscillator, nonnegative with a one-dimensional ground space; write its orthogonal projection \(P_\mu\). Its form domain consists of \(r\in H^1\) with \(xr\in L^2\). The transformed operator identity thus applies to exactly the tests in (13). Since the transform of the constant 1 is the unit ground vector, (15) implies, for all \(r\in\mathcal{S}\),
$$
\|P_\mu r\|^2=\frac{\phi(\mu)}{\mu}\ell_\mu(r)^2.
\tag{18}
$$
Let \(a=t\mu^2\), allowing infinity. For \(a<\infty\) the exact scaling of the positive inverse covariance multiplier is \(g_t(\mu^2b)=\mu^2g_a(b)\), and the same holds at infinity. Removing the ground component as in (12) therefore gives
$$
\mathcal E_{\mu,t}(h)=\phi(\mu)\mu
\left[\langle r,g_a(B_\mu)r\rangle-g_a(0)\|P_\mu r\|^2\right],
$$
with \(g_\infty(0)=0\). Thus (13) becomes
$$
\frac{\mu}{\phi(\mu)}\,\mathcal Q_\mu(t)=
\sup_{\substack{0\ne r\in\mathcal{S}\cap H^1\\xr\in L^2}}
\frac{\ell_\mu(r)^2}
{\langle r,g_a(B_\mu)r\rangle-g_a(0)\|P_\mu r\|^2}.
\tag{19}
$$
No approximation has yet been made.

## 4. Limits of the spectral forms

We give the compactness argument, including the infinite-time and vanishing-time endpoints.

The scalar functions in (5) obey, with fixed absolute constants \(C,C'\),
$$
b\le g_a(b)\le b+C/a,\qquad
2\le a\,g_a(b)\le2+C'ab \quad(a>0,b\ge0).
\tag{20}
$$
For example write \(x=ab\), \(a g_a(b)=x^2/(x-1+e^{-x})\). The lower bound two follows from \(e^{-x}\le1-x+x^2/2\); the denominator is positive for \(x>0\). The first lower bound is evident from (5). For \(x\ge2\), subtraction of \(x\) is at most two by \(x-1+e^{-x}\ge x/2\); on \([0,2]\) the continuous removable expression is bounded, and its derivative at zero is finite, proving both upper bounds. For fixed \(b>0\), \(g_a(b)\) strictly decreases as \(a\) increases, since \(K_a(b)=\int_0^a(1-s/a)e^{-bs}ds\) strictly increases. The difference \(g_a(b)-b\) is continuous and bounded for \(b\ge0\), with limit \(1/a\) at infinity. If \(a_j\to a>0\) finite, this difference converges uniformly in \(b\ge0\): use its explicit expression and the compact interval plus uniform large-\(b\) expansion for \(a_j\) bounded away from zero. If \(a_j\to\infty\), uniform convergence to zero follows from (20).

A key parity estimate prevents escape of near-maximizers into the remote moving ground state. For \(r\in\mathcal{S}\), at least half of its squared norm lies on the negative half-line. Thus from (17)
$$
\langle r,B_\mu r\rangle\ \ge\
\|r'\|_2^2+(1/8-1/(2\mu^2))\|r\|_2^2 .
\tag{21}
$$
The potential contribution is at least \(1/4-1/(2\mu^2)\) on \(x\le0\) and at least \(-1/(2\mu^2)\) everywhere. This estimate is on the restricted subspace, not a global oscillator spectral gap. Since the ground-centered \(g_a(B_\mu)\) form is at least the \(B_\mu\) form by the spectral theorem and (20), (21) applies to the denominator of (19) for all \(a\).

As \(\mu\to\infty\), \(B_\mu\to B\) in the strong resolvent sense. For completeness, they are self-adjoint nonnegative; \(C_c^\infty(\mathbb{R})\) is a core for \(B=-\partial_x^2+1/4\), and on this core \(B_\mu r\to Br\) in \(L^2\) since the potentials converge uniformly on compact sets. To see the resolvent conclusion directly, for \(y=(B+1)r\) in the dense image of this core,
$$
(B_\mu+1)^{-1}y-r=(B_\mu+1)^{-1}(B-B_\mu)r\to0,
$$
and the resolvents have norm at most one. Bounded continuous functions of the operators with finite limits at infinity then converge strongly by continuous functional calculus (approximate uniformly by polynomials in \((b+1)^{-1}\)).

Suppose \(\mu_j\to\infty\), \(a_j\to a\in(0,\infty]\). We prove that the right side of (19) converges to (6). For a lower bound use \(r\in C_c^\infty\cap\mathcal{S}\): the \(B_{\mu_j}\) form converges by compact support, and the bounded perturbation \(g_{a_j}-b\) converges uniformly to \(g_a-b\) as above. Thus the denominator converges to \(\langle r,g_a(B)r\rangle\) and the ground subtraction tends to zero by (18). Such test functions are dense in \(\mathcal{S}\cap H^1\) in \(H^1\): first cut off symmetrically, then on a larger compact interval write \(H(x)=e^{x/2}r(x)\), mollify the even function \(H\) by even smooth kernels, and multiply by \(e^{-x/2}\). This construction respects the defining relation. Bound (20) gives convergence in the target form. Hence the liminf is at least (6).

For the limsup, normalize approximate maximizers \(r_j\) to denominator one. By (21) they are uniformly bounded in \(H^1(\mathbb{R})\), so a subsequence converges weakly there and in \(L^2\) to \(r_*\in\mathcal{S}\cap H^1\). The relation subspace is closed: convergence in \(L^2\) implies a subsequence converges almost everywhere on both half-lines, and the relation passes to this limit. Thus it is weakly closed too. By (15), \(\ell_{\mu_j}(r_j)\to\ell(r_*)\). To bound the limiting quadratic form, for each fixed \(M>0\) put \(h_{j,M}(b)=\min\{g_{a_j}(b),M\}\). The functions converge uniformly to \(h_M(b)=\min\{g_a(b),M\}\), are bounded continuous with finite limit at infinity, and their square roots also converge uniformly. Strong resolvent convergence gives \(h_{j,M}(B_{\mu_j})^{1/2}\to h_M(B)^{1/2}\) strongly. Applied to bounded weakly convergent \(r_j\), this implies weak convergence of their images to \(h_M(B)^{1/2}r_*\) by testing against arbitrary fixed vectors. Their squared norms therefore have liminf at least the limiting squared norm. The ground subtraction in (19) tends to zero by (18), since \(g_{a_j}(0)\) is bounded. Monotone convergence as \(M\to\infty\) gives \(\langle r_*,g_a(B)r_*\rangle\le1\). Hence the limsup of the ratios is at most \(\mathcal{C}(a)\); this also covers the case \(r_*=0\). Supremum ratios are bounded uniformly by (21) and boundedness of \(\ell_\mu\), so there is no hidden divergent case. We have proved
$$
\frac{\mu}{\phi(\mu)}\,\mathcal Q_\mu(t)\to\mathcal{C}(a)
\quad\hbox{if }t\mu^2\to a\in(0,\infty].
\tag{22}
$$

For the endpoint \(a_j=t_j\mu_j^2\to0\), multiply the denominator of (19) by \(a_j\). By (20) and (18) it is at least
$$
2\left(\|r\|^2-\|P_{\mu_j}r\|^2\right)
\ge 2(1-o(1))\|r\|^2
$$
uniformly on \(\mathcal{S}\). Since \(\ell_{\mu_j}\to\ell\) in dual norm and (16) holds, this bounds the limsup of the right side of (19) divided by \(a_j\) by \(\pi/2\). For any fixed compact smooth \(r\in\mathcal{S}\), (20) also bounds its scaled denominator above by \(2\|r\|^2+C'a_j\langle r,B_{\mu_j}r\rangle\), tending to \(2\|r\|^2\); subtraction can only reduce it. Such tests are dense in \(\mathcal{S}\) in \(L^2\) by the same cutoff and mollification argument. Optimize and use (16) for the liminf. This proves
$$
\frac{\mu}{a_j\phi(\mu)}\mathcal Q_\mu(t_j)\to\pi/2 .
\tag{23}
$$

## 5. Universal profile and its exact endpoints

For fixed \(a>0\) the denominator in (6) is a coercive form equivalent to \(H^1\) norm by (20), since \(B\ge1/4\). The same holds at \(a=\infty\). The linear functional \(\ell\) is nonzero and bounded, so its norm squared in the Hilbert form is positive and finite, attained by its Riesz representing vector (up to scalar). For \(0<a_1<a_2\), the strict pointwise multiplier inequality on the spectrum of \(B\), \([1/4,\infty)\), gives strictly smaller denominator for every nonzero test at \(a_2\). Evaluating on the optimizer at \(a_1\) proves strict increase. The bounded multiplier perturbation continuity from Section 4, together with common coercivity, implies norm continuity of the ratio optimum locally for \(a>0\), including \(a\to\infty\). The two-sided bound (20) and density of compact smooth tests give
$$
\mathcal{C}(a)/a\to \|\ell\|_{\mathcal{S}^*}^2/2=\pi/2
$$
as \(a\downarrow0\), exactly as in (23) without the ground component.

To evaluate the infinite-time optimum, use \(r(x)=e^{-x/2}H(x)\), \(H\) even. For compact smooth even \(H\), integration by parts gives
$$
\langle r,Br\rangle
=\int_{\mathbb{R}} (|r'|^2+|r|^2/4)dx
=2\int_0^\infty \cosh x \,H'(x)^2dx,
\qquad
\ell(r)=2\int_0^\infty H(x)\,dx .
\tag{24}
$$
The cross term in the first integral is \(2\int_0^\infty\sinh x\,H H' dx\), which cancels its remaining zeroth-order term after integration. Compact-supported test density in the form allows us to evaluate the supremum there. Since \(\int_0^\infty H=-\int_0^\infty xH'\) on such tests, weighted Cauchy–Schwarz bounds the ratio by \(2\int_0^\infty x^2/\cosh x\,dx\). Equality is possible in the form domain with
$$
H_*(x)=\int_{|x|}^\infty \frac{s}{\cosh s}\,ds,\qquad
H_*'(x)=-x\operatorname{sech}x .
\tag{25}
$$
This smooth even function and its derivative decay as \(O((1+|x|)e^{-|x|})\), so \(e^{-x/2}H_*\in H^1\); all boundary terms vanish, and (24) holds directly. Thus
$$
\mathcal{C}(\infty)=2\int_0^\infty \frac{x^2}{\cosh x}dx
=8\sum_{j\ge0}\frac{(-1)^j}{(2j+1)^3}
=\frac{\pi^3}{4}.
\tag{26}
$$
The sum follows by the absolutely integrated exponential expansion of \(\operatorname{sech}\); the last equality is the classical Dirichlet beta value \(\beta(3)=\pi^3/32\). It also follows by twice integrating the elementary square-wave sine Fourier series \(\sum_{j\ge0}\sin((2j+1)y)/(2j+1)=\pi/4\) for \(0<y<\pi\) with zero boundary values, then taking \(y=\pi/2\).

Equations (22), (23), continuity, and the small-\(a\) law prove (8) along every sequence: each subsequence has a further subsequence with \(t\mu^2\) converging in \([0,\infty]\). The positive interior and endpoint constants ensure relative, not merely absolute, convergence. This proves Theorem 1.

## 6. Explicit asymptotically optimal readouts

### 6.1 Long-time side

Let \(F(x)=\tanh x+x\operatorname{sech}^2x\), \(q(x)=F(x)-1\), and use \(H_*\) from (25). Direct differentiation gives on the whole real line
$$
q(x)e^x=H_*''(x)-H_*'(x),\qquad
J(x):=\int_{-\infty}^x q(u)e^u du=H_*'(x)-H_*(x).
\tag{27}
$$
In particular \(\int_{\mathbb{R}}q(x)e^x dx=0\). The functions \(q(x)e^x\) and \(x^2q(x)e^x\) are absolutely integrable: \(q\) is bounded at negative infinity and \(q(x)=O((1+x)e^{-2x})\) at positive infinity. With \(w_\mu(x)=e^{-x^2/(2\mu^2)}\), the stationary mean of \(F_\mu(v)=F(\mu v)\) is \(m_\mu=1+\delta_\mu\), where
$$
\delta_\mu=\frac{\phi(\mu)}{\mu}\int_{\mathbb{R}} q(x)e^x w_\mu(x)dx
=O(\phi(\mu)/\mu^3).
\tag{28}
$$
Indeed replace \(w_\mu\) by \(w_\mu-1\) using the zero integral, and use \(|1-w_\mu|\le x^2/(2\mu^2)\).

The one-dimensional OU resolvent form admits the exact primitive identity
$$
D_{\mu,\infty}(F_\mu)=
\int_{\mathbb{R}}\frac{\left(\int_{-\infty}^v(F_\mu(s)-m_\mu)p_\mu(s)ds\right)^2}{p_\mu(v)}dv .
\tag{29}
$$
To verify it, the centered Poisson solution \(\psi=A^{-1}(F_\mu-m_\mu)\) exists in \(H^1(p_\mu)\) by the OU spectral gap. In distributions, \(-(p_\mu\psi')'=(F_\mu-m_\mu)p_\mu\), implying \(p_\mu\psi'\) equals minus the displayed primitive plus a constant. A nonzero constant at negative infinity violates \(\int|\psi'|^2p_\mu<\infty\), as the primitive tends to zero. Thus the right side equals \(\|\psi'\|_{L^2(p_\mu)}^2=\langle F_\mu-m_\mu,A^{-1}(F_\mu-m_\mu)\rangle\), proving (29).

Rescale \(x=\mu v\) in the primitive, and write it as \((\phi(\mu)/\mu)J_\mu(x)\), with
$$
J_\mu(x)=\int_{-\infty}^x(q(u)-\delta_\mu)e^u w_\mu(u)du.
$$
Then pointwise \(J_\mu(x)\to J(x)\), and the scaled diffusivity is
$$
\frac{\mu^3}{\phi(\mu)}D_{\mu,\infty}(F_\mu)
=\int_{\mathbb{R}}J_\mu(x)^2 e^{-x+x^2/(2\mu^2)}dx .
\tag{30}
$$
We justify dominated convergence with explicit tail estimates. For \(x\le0\), \(w_\mu(u)\le w_\mu(x)\) for \(u\le x\), and \(q-\delta_\mu\) is bounded, giving \(|J_\mu(x)|\le C e^x w_\mu(x)\). The integrand in (30) is then bounded by \(C e^x\).

For \(0\le x\le\mu^2\), the \(q\) contribution to \(J_\mu\) is uniformly bounded by the absolute integral of \(qe^u\). The centering contribution is bounded by
$$
|\delta_\mu|\int_{\mathbb{R}} e^u w_\mu(u)du
=O(\mu^{-2}),
$$
using \(\int e^u w_\mu(u)du=\mu/\phi(\mu)\) and (28). Therefore on this growing interval the integrand is at most \(C e^{-x/2}\). For \(x>\mu^2\), return to \(v>\mu\) in (29) and use the equivalent negative right-tail primitive (centered integral zero). On \(v>\mu\), \(|q(\mu v)|\le C(1+\mu^2)e^{-2\mu^2}\) for large \(\mu\). The primitive is bounded by this quantity plus \(|\delta_\mu|\), times the Gaussian right-tail \(\bar\Phi(v-\mu)\). The integral of \(\bar\Phi(z)^2/\phi(z)\) over \(z\ge0\) is finite, by the standard Mills upper bound for \(z>1\) and continuity on \([0,1]\). Thus this last part of (29) is \(O((1+\mu^2)^2e^{-4\mu^2}+\delta_\mu^2)\), negligible versus \(\phi(\mu)/\mu^3\). These estimates prove that (30) tends to
$$
\int_{\mathbb{R}} (H_*'-H_*)^2 e^{-x}dx
=\int_{\mathbb{R}} H_*'(x)^2e^{-x}dx
=2\int_0^\infty x^2\operatorname{sech}x\,dx
=\pi^3/4.
$$
The first equality follows by integrating the mixed derivative term (both weighted boundaries vanish); the second uses oddness of \(H_*'\) and its explicit formula. Since \(m_\mu\to1\), this gives \(Q_{\mu,\infty}(F_\mu)\sim(\phi(\mu)/\mu)\pi^3/4\). Monotonicity \(D_{\mu,t}\le D_{\mu,\infty}\), the lower bound from the infimum, and Theorem 1 give the same asymptotic optimality whenever \(t\mu^2\to\infty\), including infinite time.

### 6.2 Short-time side

The bounded odd function \(F_\mu^{\rm short}(v)=\tanh(\mu v)\) equals \((p_\mu(v)-p_\mu(-v))/(p_\mu(v)+p_\mu(-v))\). Set
$$
I_\mu=\int_{\mathbb{R}}\frac{2p_\mu(v)p_\mu(-v)}{p_\mu(v)+p_\mu(-v)}\,dv
=\frac{2\phi(\mu)}{\mu}\int_0^\infty e^{-x^2/(2\mu^2)}\operatorname{sech}x\,dx
\sim\pi\,\frac{\phi(\mu)}{\mu}.
\tag{31}
$$
By symmetrizing integrals on positive and negative half-lines one obtains \(\langle F_\mu^{\rm short}\rangle=\langle(F_\mu^{\rm short})^2\rangle=1-I_\mu\). Hence its stationary variance divided by squared mean is \(I_\mu/(1-I_\mu)\). This is the optimal instantaneous relative variance over odd functions: on the positive half-line the mean is pairing against \(p_\mu(v)-p_\mu(-v)\), with squared norm weighted by \(p_\mu(v)+p_\mu(-v)\), so ordinary Cauchy–Schwarz identifies the optimizer. For our finite-time purpose, the spectral kernel (11) is at most \(t/2\), giving \(D_{\mu,t}(F)\le(t/2)\operatorname{Var}(F)\). Consequently
$$
Q_{\mu,t}(F_\mu^{\rm short})
\le\frac{\mu^2t}{2}\frac{I_\mu}{1-I_\mu}
\sim\frac{\pi t\mu^2}{2}\frac{\phi(\mu)}{\mu}.
$$
Equation (23) and the infimum inequality prove the desired ratio convergence for \(t\mu^2\to0\). This completes Theorem 2.

## 7. Interpretation and limits

The controlling rare region is a velocity boundary layer near the time-reversal fixed point \(v=0\), not the typical driven velocity \(v=\mu\). Its Gaussian mass scale is \(\phi(\mu)/\mu\), and the dimensionless OU fluctuation time within the layer is \(\mu^{-2}\). The variational limit makes both scales exact. The short-time optimum is the optimal instantaneous odd observable. The long-time optimum differs from a simple threshold: the term \(\mu v\operatorname{sech}^2(\mu v)\) adjusts the transition layer, attaining the universally sharp integrated covariance coefficient. Readouts may have arbitrarily fine velocity resolution as drive increases; a fixed physical bandwidth or amplitude-derivative constraint is a different problem. We make no claim about experimental accessibility, nonstationary initial laws, position-dependent currents, external control, or the friction-response TUR of [1].

The stationary linear Gaussian dynamics, the covariance Green–Kubo formula and Hermite expansion are classical, and [1]'s exponential counterexamples and response-based TUR are explicitly antecedents. Our statements concern the sharp **all-odd-readout** optimum, exact strong-drive prefactor, complete finite-time crossover and its explicit endpoint readouts. Independent source and mathematical audit are separate from any claim of external peer review.

## References

[1] Tan Van Vu, Van Tuan Vo, Ruicheng Bao, Keiji Saito, *Exact Fluctuation-Response Relations for Underdamped Langevin Dynamics*, arXiv:2608.20013v2 (28 September 2026), https://arxiv.org/pdf/2608.20013v2 . Actual Eqs. (1), (8), (19)–(22), Supplement S2. The author-manuscript date on the title page is 30 September 2026.

[2] Lukas P. Fischer, Hyun-Myung Chun, Udo Seifert, *Free diffusion bounds the precision of currents in underdamped dynamics*, Phys. Rev. E 102, 012120 (2020), arXiv:1912.01469, https://arxiv.org/abs/1912.01469 . Their fixed odd monomial comparator is distinct.

[3] Zixuan He, *A finite-time counterexample to the odd-power free-diffusion bound*, WRS-P004036-v1, https://worldresearchstate.com/research/papers/WRS-P004036/v/1/paper.pdf . The actual proof gives the 11th-power counterexample at dimensionless drive 50 and time .001, and persists with a small cosine potential. This overlaps the December 26 repository monomial counterexample [4]; both concern [2]'s different comparator, not the all-odd-readout optimization here.

[4] Blake Stone, *Fischer–Chun–Seifert free-diffusion TUR odd-power Conjecture 32 counterexample*, 26 December 2026, https://github.com/blakestone-x/math/tree/main/Mathematical-Physics/Fischer-Chun-Seifert-Free-Diffusion-TUR-Odd-Power-Conjecture32-Counterexample-20261226 . The explicit monomial counterexample and high-power regime are not new results of the present paper.
