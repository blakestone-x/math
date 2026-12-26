# Exact quadrature for the asymmetric shear-flow crossing intervals of Bray and Majumdar

**Current verification status (26 December 2026):** two separate cold mathematical audits passed. Original exact audit source SHA256 `07c10391c60c20b1f2f2cead3ad5892390e93e46439964930036894f8e7cbd69`; only status and tiny editorial notation corrections, no proof change. External acceptance and priority provisional.

Candidate mathematical answer to the explicit last open question in Alan J. Bray and Satya N. Majumdar, *Partial survival and crossing statistics for a diffusing particle in a transverse shear flow*, J. Phys. A 39 (2006), L625–L632, DOI10.1088/0305-4470/39/45/L01, arXiv:cond-mat/0609710, https://arxiv.org/pdf/cond-mat/0609710. Direct source printed pp.3–4 Eqs. (24), (27), (28) and final paragraph: logarithmic-time mean interval lengths \(l_+,l_-\) at positive/negative sides are determined by the stationary sign probabilities and crossing intensity; source evaluates these for \(\alpha=0\) and asks determination for other \(\alpha\), particularly \(\alpha=1\). We give an exact deterministic absolutely convergent one-dimensional quadrature for every \(\alpha>0\), all positive asymmetry ratios, with explicit special-function integrand for \(\alpha=1\), and a finite-ODE approximation with quantitative error control. This is an analytic quadrature solution, not a claimed elementary function or a new closed elementary stationary density. We use the published crossing-intensity formula (24) and the interval identity (27) as the source's prior results; no new proof of its persistence exponent or crossing-intensity limit is asserted.

Prior screen 26 December 2026: exact source-ID GitHub blakestone-x/math search returned zero. Focused author/title and mean crossing interval searches, including indexed specialist archive terms, returned source and related Brownian-area literature, not a matching exact interval quadrature. Important prior: Mihael Perman and Jon A. Wellner, *On the distribution of Brownian areas*, Ann. Appl. Probab. 6 (1996), 1091–1111, DOI 10.1214/aoap/1035463325; Svante Janson, *Brownian excursion area, Wright's constants in graph enumeration, and other Brownian areas*, Probab. Surveys 4 (2007), 80–145, arXiv:0704.2289, especially Appendix C Lemma C.1 Eq. (343) (general real killing potential Green/Wronskian transform) and Eq. (361) (joint double Laplace transform of positive/negative Brownian areas, credited to Perman–Wellner). The latter contains the \(\alpha=1\) joint transform in the real positive-Laplace domain. We explicitly credit that underlying transform and classical Wronskian/Feynman–Kac method. The distinct candidate contribution is exact sign inversion for the shear-weighted signed area and source crossing intervals, arbitrary power, including rigorous convergence and controllable deterministic truncations. Comprehensive priority provisional; no first-priority/external acceptance claim.

## 1. Statements and exact model

Let \(Y_t=\sqrt{2D}\,W_t\) be Brownian motion from 0 with diffusion coefficient \(D>0\), where \(W\) is standard Brownian motion. Let \(\alpha>0\) and \(v_\pm>0\). Put
\[
f(y)=
\begin{cases}
v_+y^\alpha,& y\ge0,\\
-v_-(-y)^\alpha,& y<0,
\end{cases}
\qquad
A_t=\int_0^t f(Y_s)\,ds,\quad \nu=1+\alpha/2,\quad \beta=1/(\alpha+2),\quad \gamma=(v_+/v_-)^\beta .
\]
The canonical logarithmic-time stationary Lamperti process is \(X_\tau=e^{-\nu\tau}A_{e^\tau}\). Brownian scaling and homogeneity show stationarity and \(\Pr(X_\tau>0)=\Pr(A_1>0)\) for every \(\tau\). Use the source crossing density
\[
\rho=\frac{\sin(\pi\beta)}{2\pi\beta\,(\cos(\pi\beta)+\cosh(\log\gamma))}
\]
from (24); with its interval convention (27), \(\rho_\pm=\rho/2\) and \(l_\pm=2\Pr(\pm A_1>0)/\rho\). We determine these probabilities exactly.

For real \(k>0\), define \(\psi_+(x;k)\), \(\psi_-(x;k)\) on \(x\ge0\) as the unique bounded solutions of
\[
D\psi_\pm''(x)=(1\mp i k v_\pm x^\alpha)\psi_\pm(x),\qquad
\psi_\pm(0)=1,\qquad \lim_{x\to\infty}\psi_\pm(x)=0.
\tag{1}
\]
Their existence, uniqueness and exponentially accurate Dirichlet approximations are proved below. Define
\[
I_\pm(k)=\int_0^\infty \psi_\pm(x;k)\,dx,\quad
d_\pm(k)=\psi_\pm'(0;k),\quad
\Phi(k)=-\frac{I_+(k)+I_-(k)}
{D(d_+(k)+d_-(k))}.
\tag{2}
\]
The integrals defining \(I_\pm\) are absolutely convergent and the denominator never vanishes. Then:
\[
\boxed{\quad l_\pm=
\frac{1}{\rho}\left[1\pm\frac{2}{\pi}
\int_0^\infty \frac{\operatorname{Im}\Phi(k)}{k}\,dk
\right].\quad}
\tag{3}
\]
The frequency integral is absolutely convergent at zero and infinity. It is a deterministic quadrature of two ordinary differential equations, not an inversion of an unknown probability density or a simulation.

For the special case \(\alpha=1\) explicitly singled out by the source, put
\[
c_\pm=(\mp i k v_\pm/D)^{1/3},\quad
z_\pm=(D c_\pm^2)^{-1},\quad
\operatorname{Ai}_1(z)=\tfrac13-\int_0^z\operatorname{Ai}(w)\,dw ,
\]
with principal cube roots. Thus \(c_+\) has argument \(-\pi/6\), \(c_-\) has argument \(+\pi/6\). Then in (2) the exact special-function expressions are
\[
I_\pm(k)=\frac{\operatorname{Ai}_1(z_\pm)}
{c_\pm\operatorname{Ai}(z_\pm)},\qquad
d_\pm(k)=\frac{c_\pm\operatorname{Ai}'(z_\pm)}{\operatorname{Ai}(z_\pm)}.
\tag{4}
\]
This is consistent with the classical Airy joint-transform literature just cited, with imaginary Laplace parameters and the normalizations explicit. Equations (3)–(4) give the asymmetric random acceleration case by a single frequency integral of known entire special functions.

For \(\alpha=0\), the known source formula (28) follows either by elementary arcsine occupation or by our transform with the simple constant-coefficient half-line ODE. We do not claim novelty for that case. For symmetric \(v_+=v_-\) at any \(\alpha>0\), conjugation gives \(\Phi\) real and \(l_+=l_-=1/\rho\), another check. The sign probabilities depend only on \(\alpha\) and \(v_+/v_-\), since common velocity and diffusion scaling multiply \(A_1\) by positive constants.

## 2. Reduction to exponential observation time

Let \(E\) have rate-one exponential law independent of the Brownian path. Brownian scaling gives \(A_t\stackrel d=t^\nu A_1\); hence \(A_E\stackrel d=E^\nu A_1'\) where \(A_1'\) is an independent copy of \(A_1\) independent of \(E\) in this distributional representation. In particular the sign of \(A_E\) has exactly the desired probability. The exponential-time characteristic function is
\[
\mathbb E e^{ik A_E}=\int_0^\infty e^{-t}\mathbb E_0 e^{ik\int_0^t f(Y_s)\,ds}\,dt.
\tag{5}
\]
Here exponential observation is used solely for the sign law; it does not replace the crossing process itself or assert that \(A_E\) has the fixed-time area distribution.

## 3. Complex half-line resolvent, unique solutions, and exact transform

For \(x\ge0\), let \(B\) be Brownian motion with generator \(D\,d^2/dx^2\) started at \(x\), and let \(\tau_0\) be its first hit of zero. Define
\[
\psi_\pm(x;k)=\mathbb E_x\exp\left(-\tau_0\pm i k v_\pm\int_0^{\tau_0} B_s^\alpha\,ds\right).
\]
This is finite and \(|\psi_\pm(x;k)|\le\mathbb E_xe^{-\tau_0}=e^{-x/\sqrt D}\). It equals the unique solution of (1). To verify regularity/existence without invoking unbounded complex-potential PDE results, first solve the ordinary two-point boundary value problem on [0,L] with values 1 at0 and 0 atL. Uniqueness follows by multiplying the homogeneous zero-endpoint difference equation by the conjugate solution, integrating, and taking real parts: \(\int(D|\psi'|^2+|\psi|^2)=0\). Hence the linear boundary problem is nonsingular and an elementary fundamental basis yields a solution. Stopped Itô calculus on [0,L] (bounded coefficients) identifies it with the transform above restricted to hitting0 beforeL. Sending \(L\to\infty\) gives the stated expectation and uniform convergence on compact sets, with the following stronger bound. By the strong Markov property at the first exit from [0,L],
\[
|\psi_\pm(x;k)-\psi_\pm^{(L)}(x;k)|
 \le e^{-L/\sqrt D}\frac{\sinh(x/\sqrt D)}{\sinh(L/\sqrt D)},\quad 0\le x\le L.
\tag{6}
\]
The right factor is the rate-one discounted probability of exit at L. The integral equation for (1) on any fixed compact interval, together with this bound and the finite boundary values of the derivative, shows convergence of derivatives: for two approximate solutions their difference \(w\) solves the homogeneous equation and
\[
w'(0)=\frac{w(x)-w(0)-D^{-1}\int_0^x(x-s)(1\mp i k v_\pm s^\alpha)w(s)\,ds}{x}.
\]
Thus derivatives at 0 are Cauchy for fixed \(x>0\), and the limiting solution has the claimed initial derivative and ODE regularity. Any bounded homogeneous difference with zero at0 vanishes by the same stopped transform at [0,L], allowing its uniformly bounded endpoint values at L and sending \(L\to\infty\); alternatively the discounted exit probability to L tends to zero.

Define the bounded full-line exponential resolvent
\[
U(x)=\int_0^\infty e^{-t}\mathbb E_x e^{ik\int_0^t f(Y_s)\,ds}\,dt,\qquad |U(x)|\le1.
\]
It is continuous by Brownian translation coupling and dominated convergence (on each finite path interval f continuous and polynomially bounded). Stopping at first exit from any compact interval, the Markov property decomposes U into discounted endpoint values plus integrated inhomogeneous forcing before exit. The unique C² solution on that interval to
\[
D U''(x)-(1-i k f(x))U(x)=-1
\tag{7}
\]
with its two boundary values has precisely that representation, by stopped Itô calculus. Nonzero real part of the potential ensures uniqueness by the same real-energy argument. Thus the full-line U is C² for \(\alpha>0\), including continuity of \(U'\) through zero, and obeys (7).

For a positive half-line solution ψ and corresponding U-side coordinate, differentiate \(D(\psi U'-\psi' U)\); by (1), (7) the result is \(-\psi\). The boundary term at infinity vanishes: \(|\psi(x)|\le e^{-x/\sqrt D}\) and thus \(|\psi''(x)|\le C_k(1+x^\alpha)e^{-x/\sqrt D}\). Applying the fundamental theorem over [x,x+1] gives \(|\psi'(x)|\le C'_k(1+x^\alpha)e^{-x/\sqrt D}\); e.g. express derivative at x as secant difference minus the integrated second derivative. Similarly \(|U''(x)|\le C''_k(1+|x|^\alpha)\) from (7) and boundedness, yielding a polynomial bound on \(U'(x)\). This justifies the boundary limit. Integration on x≥0 gives
\[
D[U'(0+)-d_+ U(0)]=I_+.
\]
For negative x use coordinate \(-x\ge0\), yielding
\[
D[-U'(0-)-d_- U(0)]=I_-.
\]
Since \(U'(0+)=U'(0-)\), summing proves \(U(0)=\Phi(k)\) in (2). By (5), this is the characteristic function of \(A_E\).

For completeness the denominator is bounded away from zero uniformly in \(k\). Multiply each half-line equation by \(\overline{\psi_\pm}\), integrate and take real parts. All boundary terms vanish at infinity by the preceding decay; at zero the value is1. Thus
\[
\operatorname{Re}[-D d_\pm]=\int_0^\infty (D|\psi_\pm'|^2+|\psi_\pm|^2)\,dx
\ge \sqrt D.
\tag{8}
\]
The last inequality follows from \(D|\psi'|^2+|\psi|^2\ge 2\sqrt D\,|\psi'||\psi|\ge-2\sqrt D\,\Re(\psi'\bar\psi)\) and the endpoint norms 1 and0. Therefore \(|D(d_++d_-)|\ge2\sqrt D\), and \(|I_++I_-|\le2\sqrt D\) by exponential decay. The same lower bound on the denominator holds for finite L Dirichlet approximations, where the upper endpoint value is also zero. This fully justifies (2) even on oscillatory Fourier parameters. No inversion of a complex-valued probability measure has been assumed.

## 4. Explicit Airy case

If \(\alpha=1\), equation (1) is an Airy equation after coordinate substitution \(z=c_\pm x+z_\pm\), since \(D c_\pm^3=\mp i k v_\pm\) and \(D c_\pm^2 z_\pm=1\). The Airy function \(\operatorname{Ai}\) decays in these two rays at infinity, by its standard asymptotic in the sector \(|\arg z|<\pi/3\). Therefore the normalized decaying solution is
\[
\psi_\pm(x;k)=\frac{\operatorname{Ai}(c_\pm x+z_\pm)}{\operatorname{Ai}(z_\pm)}.
\]
The denominator cannot vanish: otherwise the nonzero decaying homogeneous solution would have value zero at0, contrary to the real-energy argument (8) with boundary0; equivalently Ai zeros lie on the negative real axis whereas \(z_\pm\) have arguments ±\(\pi/3\). Differentiation gives \(d_\pm\). The entire primitive \(\operatorname{Ai}_1(z)=\frac13-\int_0^z\operatorname{Ai}(w)dw\) agrees with the Airy tail integral along any ray tending to infinity inside the decaying sector, by contour deformation and exponential decay on the connecting arcs; in particular \(\operatorname{Ai}_1(c_\pm x+z_\pm)\to0\). Integration in x gives \(I_\pm\) in (4). The underlying real-Laplace Airy transform for the joint positive/negative areas is prior by Perman–Wellner and Janson; this derivation supplies explicit imaginary-parameter normalization needed for sign inversion.

## 5. Absolute convergence of the sign integral

We give a direct small-ball estimate to ensure absence of a zero atom and quantitative convergence; no density formula is required.

Condition \(Y_s\), \(0\le s\le1\), on its Brownian bridge \(\mathcal B_s=Y_s-sY_1\), independent of the Gaussian endpoint \(Z=Y_1\) with variance \(2D\). The conditional area is the increasing function \(\mathcal A(z)=\int_0^1 f(\mathcal B_s+sz)\,ds\). Put \(v_{\min}=\min(v_+,v_-)>0\).
If \(\alpha\ge1\), for real \(b>a\),
\[
f(b)-f(a)\ge v_{\min}2^{1-\alpha}(b-a)^\alpha.
\]
For same-sign arguments this follows from convexity of \(x^\alpha\) on the positive half-line, and across zero from convexity of the sum of the two positive powers. Thus
\(\mathcal A(z_2)-\mathcal A(z_1)\ge c_\alpha(z_2-z_1)^\alpha\) by integrating \(s^\alpha\). As Z has bounded density, the preimage in z of an interval of length \(2\varepsilon\) has length at most \(C\varepsilon^{1/\alpha}\), uniformly in the bridge. This gives \(\Pr(|A_1|\le\varepsilon)\le C\varepsilon^{1/\alpha}\).

If \(0<\alpha<1\), take \(R\ge1\). On the event \(\sup_s|\mathcal B_s|\le R/2\), restrict \(z\) to \([-R/2,R/2]\), so all arguments of f lie in \([-R,R]\). The absolutely continuous increasing f has derivative at least \(\alpha v_{\min}R^{\alpha-1}\) almost everywhere there (its singularity at0 is integrable). Hence \(\mathcal A(z_2)-\mathcal A(z_1)\ge(\alpha v_{\min}/2)R^{\alpha-1}(z_2-z_1)\) in that interval, giving conditional small-ball probability \(\le C\varepsilon R^{1-\alpha}\). The excluded Gaussian endpoint/bridge supremum events have probability \(\le C_De^{-c_D R^2}\): for the bridge use \(\sup|\mathcal B|\le\sup|Y|+|Y_1|\) and the standard Brownian reflection bound. Choosing \(R=\varepsilon^{-1/2}\) for \(0<\varepsilon\le1\) gives \(\Pr(|A_1|\le\varepsilon)\le C\varepsilon^{1/2}\). Thus for all \(\alpha>0\), explicitly with some exponent \(\eta>0\),
\[
\Pr(|A_1|\le\varepsilon)\le C\varepsilon^\eta,\qquad
\mathbb E |A_1|^{-\delta}<\infty \quad (0<\delta<\eta).
\tag{9}
\]
The negative moment follows by integrating the small-ball tail. In particular \(A_1\) has no atom at0.

Let \(R_E=E^\nu\) for the independent rate-one exponential. Its density on the positive axis is \(p(r)=\nu^{-1}r^{\chi-1}e^{-r^\chi}\), where \(\chi=1/\nu\in(0,1)\). It is decreasing. For its characteristic function \(Q(u)\) and \(|u|\ge1\), split the integral at \(|u|^{-1}\). The initial mass is at most \(|u|^{-\chi}\), and integrating by parts on the tail gives absolute value at most \(2p(|u|^{-1})/|u|\le 2\chi |u|^{-\chi}\), since the derivative is nonpositive. Thus
\[
|Q(u)|\le C\min(1,|u|^{-\chi}).
\]
Using the independent representation in Section 2, \(\Phi(k)=\mathbb E Q(k A_1)\). For any \(0<\delta<\min(\chi,\eta)\), (9) implies
\[
|\Phi(k)|\le C_\delta |k|^{-\delta},\qquad |k|\ge1.
\tag{10}
\]
Near zero \(|\operatorname{Im}\Phi(k)|\le |k|\mathbb E|A_E|\), with finite expectation by Brownian Gaussian moments and exponential-time scaling. Equations (9)–(10) prove absolute integrability of \(\Im\Phi(k)/k\) over the positive frequency axis, and a tail bound \(C K^{-\delta}/\delta\).

Finally, for \(\varepsilon>0\), the elementary Abel identity
\[
\int_0^\infty e^{-\varepsilon k}\frac{\sin(kx)}k\,dk=\arctan(x/\varepsilon)
\]
follows by differentiation in x and evaluation at0. Fubini against \(x=A_E\) is justified for each ε by the first absolute moment near k=0 and the exponential bound at infinity. Bounded convergence on the right as ε↓0 gives \(\frac{\pi}{2}\mathbb E\operatorname{sgn} A_E\), and absolute convergence on the left gives the unregularized integral. Since there is no zero atom and sign probabilities equal those of \(A_1\),
\[
\Pr(A_1>0)=\frac12+\frac1\pi\int_0^\infty \frac{\Im\Phi(k)}k\,dk .
\]
Using the source interval formula gives exactly (3).

## 6. Reproducible deterministic approximation and checks

For arbitrary \(\alpha>0\) the bounded solutions in (1) are not an unspecified stochastic expectation: they are fixed ordinary equations with controllable boundary truncation. At finite L the two fundamental solutions with initial data (1,0) and (0,1) are uniquely generated by the Volterra equation
\[
y(x)=y(0)+x y'(0)+D^{-1}\int_0^x(x-s)(1\mp i k v_\pm s^\alpha)y(s)\,ds .
\]
Successive iteration converges uniformly on each finite x interval, uniformly for k in compact intervals, by the standard Volterra factorial domination (iterate a bounded continuous kernel, giving powers L^n/n!). The linear combination imposing \(y(0)=1,y(L)=0\) exists by real-energy uniqueness. Thus all ODE evaluations can be performed with deterministic convergent quadrature or interval error bounds.

For \(\psi^{(L)}\) of Section 3, (6) implies
\[
|d_\pm-d_\pm^{(L)}|\le
\frac{e^{-L/\sqrt D}}{\sqrt D\,\sinh(L/\sqrt D)},\qquad
|I_\pm-I_\pm^{(L)}|\le (L+\sqrt D)e^{-L/\sqrt D},
\]
where \(I_\pm^{(L)}=\int_0^L\psi_\pm^{(L)}\), by dividing (6) by x at zero, integrating over [0,L], and using the exponential infinite tail. The denominator bound (8) for both exact and finite solutions then yields
\[
|\Phi(k)-\Phi^{(L)}(k)|\le C_D(L+1)e^{-L/\sqrt D}
\]
for \(L\ge1\), uniformly in real k, with \(\Phi^{(L)}\) defined through finite I,d. Near-zero cutoff error below k_0 is at most \(k_0\mathbb E|A_E|\); large-frequency tail is bounded by (10). On a compact interval [k_0,K], replace exact functions by finite L with integrated error at most \(C_D(L+1)e^{-L/\sqrt D}\log(K/k_0)\), and ordinary continuous quadrature converges there. This proves the formula determines the requested numbers to arbitrary accuracy without sampling Brownian motion or a latent density inversion. Bounds in (9) are constructive in coefficients and Brownian Gaussian/maximum bounds, making the tail estimate quantitative if desired.

As a check, when \(\alpha=0\) the two constant-coefficient solutions are \(\psi_\pm=e^{-\sqrt{(1\mp i k v_\pm)/D}\,x}\) with positive real part roots. Their integrals and initial derivatives straightforwardly yield the characteristic transform of the arcsine occupation law, or use that known law directly to get
\[
\Pr(A_1>0)=\frac12+\frac1\pi\arcsin\frac{v_+-v_-}{v_++v_-}
\]
and \(\rho=1/[\pi\cosh(\log\gamma)]\), reproducing source (28). At \(v_+=v_-\) for all positive powers, \(\psi_-=\overline{\psi_+}\) gives a real transform and sign probability 1/2. For asymmetric \(v_+,v_-\) at \(\alpha=1\), formula (4) is the previously known real-Laplace area transform with imaginary substitutions now explicitly justified; the exact interval evaluation is its sign quadrature (3).

## Scope

The source asked determination of the two mean intervals, particularly \(\alpha=1\), and here they are computed by an absolute convergent explicit formula (3). For \(\alpha=1\) no ODE numerical solution is needed, while for arbitrary \(\alpha>0\) the deterministic ODE has a prescribed elementary coefficient and exponentially controlled finite truncation. This is not an elementary closed formula in \(v_\pm,\alpha\) or a claimed proof of the source crossing density. If the phrase "exact calculation" is construed as requiring a finite combination of elementary functions only, that narrower goal remains open; the present theorem determines the numbers rigorously as convergent special-function/ODE quadratures. No claim for singular negative powers \(\alpha<0\), arbitrary nonhomogeneous shear, or non-Brownian driving noise. No first-priority or external acceptance; two independent internal mathematical reviews have passed.
