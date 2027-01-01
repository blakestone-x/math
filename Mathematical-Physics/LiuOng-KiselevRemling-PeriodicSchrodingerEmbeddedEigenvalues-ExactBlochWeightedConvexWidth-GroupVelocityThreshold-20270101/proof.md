# Exact simultaneous embedded-eigenvalue envelopes for periodic Schrödinger backgrounds: a Bloch-weighted convex criterion and group-velocity threshold

## Abstract

Let a real smooth periodic one-dimensional Schrödinger background be perturbed by a real potential with prescribed asymptotic signed width \(W=b-a\), meaning \(a\leq\liminf xV(x)\leq\limsup xV(x)\leq b\). For arbitrary finitely or countably many specified regular band-interior energies, subject to rational independence of their Floquet phases together with the lattice frequency, we give an exact necessary-and-sufficient simultaneous embedded-eigenvalue criterion. It is the support function of a finite convex body obtained by averaging random unit-vector sums weighted by the inverse Bloch phase velocities over one period. Equality is attainable under the asymptotic envelope, and a single smooth perturbation realizes all feasible countable target lists. In particular the exact minimum width for one nonresonant band-interior energy is \(\pi|dE/d\kappa|/2\), where \(\kappa\) is physical Bloch wavenumber: the sharp cost is directly proportional to group velocity. We also obtain a strengthened aggregate estimate across arbitrary bands for jointly independent targets, and a sufficient countable embedding condition in terms of the sum of group velocities. We credit the generalized Prüfer dynamics, the Liu–Ong finite \(O(1/x)\) and countable \(h(x)/x\) embedding constructions, and Liu's earlier bandwise aggregate bound. The new theorem concerns the exact fixed width and all its feasible simultaneous target lists under the stated stronger independence condition; it does not cover resonant Floquet tuples or establish exact absence of undesignated eigenvalues.

## 1. Setting and precise classification

Fix a physical period \(T>0\), a smooth real \(T\)-periodic function \(V_0\), and define
\[
H_0=-\frac{d^2}{dx^2}+V_0(x),\qquad H=H_0+V(x).
\tag{1}
\]
On the half-line fix any real separated selfadjoint boundary condition at the origin. The perturbation \(V\) is bounded real, with
\[
\liminf_{x\to\infty}xV(x)\geq a,\qquad
\limsup_{x\to\infty}xV(x)\leq b,\qquad W=b-a\geq0,
\tag{2}
\]
for finite real \(a\leq b\). All such perturbations decay to zero. The essential spectrum of the half-line operator remains the union of the background spectral bands, by relative compactness of multiplication by \(V\) followed by the background resolvent; on bounded intervals use the compact local Sobolev embedding, and the omitted tail supremum tends to zero. We only prescribe energies with \(|\Delta_0(E)|<2\), where \(\Delta_0(E)\) denotes the background monodromy trace over period \(T\). These are the nondegenerate Floquet interiors, excluding even the closed-gap points at which the monodromy multiplier is repeated.

At any such energy take a complex Bloch solution \(\varphi\) of \(H_0\varphi=E\varphi\) with
\[
J=\operatorname{Im}(\overline\varphi\,\varphi')>0.
\tag{3}
\]
This is possible by selecting the appropriate one of the two conjugate Bloch solutions with nonreal conjugate multipliers. Their Wronskian is nonzero because their multipliers are distinct. The flux \(J\) is a nonzero constant by the real background differential equation, and conjugation reverses its sign. The Bloch function cannot vanish at a real point, as that would make the Wronskian zero. Thus write
\[
\varphi(x)=r(x)e^{i\gamma(x)},\qquad
r(x)>0,\quad r(x+T)=r(x),\quad \gamma'(x)=J/r(x)^2>0.
\tag{4}
\]
The smooth real phase can be lifted on all of \(\mathbb R\). Define its physical positive mean slope and inverse local speed
\[
\kappa(E)=\frac{\gamma(T)-\gamma(0)}{T},\qquad
\beta(x,E)=\gamma(x)-\kappa(E)x,\qquad
w_E(x)=\frac1{\gamma'(x)}=\frac{r(x)^2}{J}.
\tag{5}
\]
Here \(\beta\) and \(w_E\) are smooth \(T\)-periodic, and \(w_E>0\); an arbitrary multiplicative normalization or constant phase of the Bloch solution has no effect on \(w_E\). The physical Bloch multiplier is \(e^{i\kappa(E)T}\). Reduced quasimomenta differ by periods in reciprocal lattice, and the flux-positive choice is convenient for the formulas below.

Let \(E_j\) be a finite or countably infinite prescribed list of such energies, from arbitrary bands, with \(w_j=w_{E_j},\kappa_j=\kappa(E_j)\). We impose the joint nonresonance condition
\[
\ell_0\frac{2\pi}{T}+2\sum_{j\in F}\ell_j\kappa_j\ne0
\quad
\text{for every finite }F,\ 
(\ell_0,(\ell_j)_{j\in F})\in\mathbb Z^{1+|F|}\setminus\{0\}.
\tag{6}
\]
This is equivalent to rational independence of \(1\) and all \(\kappa_j T/\pi\). It is invariant under reciprocal-lattice shifts and changing the sign convention of any Bloch phase. It is strictly stronger than the pairwise nonresonance assumptions in the earlier embedding results, and is exactly what makes the full joint weighted phase law Haar. In particular it excludes repeated or opposite-reduced Floquet wavenumbers and rational individual Floquet angles. No Diophantine rate is assumed. We use only finite Fourier sums at each stage, with stage times chosen to accommodate however small their nonzero divisors are.

For a finite sublist of length \(m\), define
\[
\mathcal H_{V_0,m}(\lambda)
=\frac1T\int_0^T \mathbb E\left|
\sum_{j=1}^m \lambda_j w_j(x)e^{i\Theta_j}\right|\,dx,
\tag{7}
\]
where the \(\Theta_j\) are independent uniform angles on \([0,2\pi]\). The period average in (7) is over the spatial point in the background cell; the independent phases are auxiliary integral variables.

**Theorem 1 (exact fixed-width criterion).** Under (6), the following are equivalent for a nonempty finite or countable target list:

(i) There exists a bounded real perturbation satisfying (2) for which every \(E_j\) is an eigenvalue of the prescribed common half-line operator.

(ii) There exists a smooth bounded real perturbation with every \(E_j\) as an eigenvalue and
\[
\liminf xV(x)=a,\qquad \limsup xV(x)=b.
\tag{8}
\]
The perturbation can be zero near the origin. Alternatively, when \(0\leq a\leq b\), it can be strictly positive everywhere on the half-line.

(iii) For every finite sublist of length \(m\) and every \(\lambda_j\geq0\),
\[
\boxed{\quad\sum_{j=1}^m\lambda_j
\leq\frac{W}{\pi}\mathcal H_{V_0,m}(\lambda).\quad}
\tag{9}
\]
For a finite list it suffices to impose (9) on the whole list. There is no nonempty feasible list at \(W=0\).

The construction in (ii) also works for independently prescribed real initial directions at each target. This describes simultaneous real solutions meeting those directions, without claiming that differing boundary conditions would define a single half-line selfadjoint operator. A common prescribed boundary is just the corresponding special choice. All resulting eigenvalues are embedded at regular background band interiors; no claim is made that additional eigenvalues are absent.

In particular the exact critical width for any such list is
\[
W_{\min}=\pi\sup_{F,\lambda\geq0,\lambda\ne0}
\frac{\sum_{j\in F}\lambda_j}{\mathcal H_{V_0,|F|}(\lambda)},
\tag{10}
\]
where \(F\) runs over finite nonempty sublists. These are real convex support quantities, not a claim of an effective finite decision procedure for a countable list. A finite value \(W_{\min}\) is attained in the asymptotic sense (8).

The single-target and aggregate consequences are stated and proved below. The theorem extends the previously established free-background simultaneous criterion [1] through the generalized Prüfer formulation, and recovers that setting when \(V_0=0\) by taking \(w_j=1/\sqrt{E_j}\) (if a free period is artificially chosen, choose one meeting (6) when the free momenta are themselves rationally independent).

## 2. Generalized Prüfer normalization and the joint weighted phase law

We derive the precise factors in the amplitude and phase equations. The notation is related to the generalized Prüfer transform used in the periodic embedding literature [2,3], but the derivation here fixes our normalization explicitly.

For a single target suppress its index and use the Bloch function (4). It satisfies
\[
r''-r(\gamma')^2=(V_0-E)r,\qquad
2r'\gamma'+r\gamma''=0.
\tag{11}
\]
For every nonzero real solution \(u\) of \(Hu=Eu\), define \(R>0\) and a continuously lifted angle \(\theta\) by the two equations
\[
u=Rr\sin\theta,\qquad
u'=R\big(r'\sin\theta+r\gamma'\cos\theta\big).
\tag{12}
\]
The two quantities \(R\sin\theta\) and \(R\cos\theta\) are uniquely determined by \((u,u')\) since the coefficient matrix has determinant \(r^2\gamma'=J\ne0\). The solution and its derivative cannot both vanish at a point, so \(R>0\) and there is a real phase lift. Since the coefficient matrix and its inverse are bounded and periodic, there are constants depending on the fixed energy such that
\[
C^{-1}(|u|^2+|u'|^2)\leq R^2\leq C(|u|^2+|u'|^2).
\tag{13}
\]

Write \(A=(\log R)'\) and \(D=\theta'-\gamma'\). Differentiating the first relation in (12) and comparing with the second gives
\(A\sin\theta+D\cos\theta=0\).
Differentiate the second relation and use (11); the terms with \(A=D=0\) are \((V_0-E)u\), and the remaining terms are
\[
R\{r'(A\sin\theta+D\cos\theta)
+r\gamma'(A\cos\theta-D\sin\theta)\}.
\]
The actual equation is \(u''=(V_0+V-E)u\), so the remaining expression equals \(V Rr\sin\theta\). Solving the two real linear equations gives exactly
\[
(\log R)'=\frac{V}{2\gamma'}\sin(2\theta),\qquad
\theta'=\gamma'-\frac{V}{\gamma'}\sin^2\theta .
\tag{14}
\]
Conversely integrating (14) reconstructs \(u\) and \(u'\) by (12), as follows by reversing the same differentiations. This establishes the correct phase factor directly, independently of notation or normalization in the earlier literature.

With the definitions (5), set
\[
t_j(x)=2\theta_j(x)-2\beta_j(x),\qquad t_0(x)=2\pi x/T.
\tag{15}
\]
Under \(|V(x)|\leq C/x\) on an interval \(x\geq1\), (14) gives
\[
t_j'=2\kappa_j-2V(x)w_j(x)\sin^2\theta_j(x)
=2\kappa_j+O_j(1/x),\qquad t_0'=2\pi/T.
\tag{16}
\]
The error depends on the fixed energy and the bound on \(xV\) but not on initial phase values. Therefore for any nonzero integer mode \(\ell=(\ell_0,\ldots,\ell_m)\) and \(\Phi=\sum_{j=0}^m\ell_j t_j\),
\[
\Phi'=\omega_\ell+O_\ell(1/x),\qquad
\omega_\ell=\ell_0\frac{2\pi}{T}+2\sum_{j=1}^m\ell_j\kappa_j\ne0
\tag{17}
\]
by (6).

For completeness, the elementary finite-mode weighted estimate, used in the free theorem [1], follows by writing \(d(e^{i\Phi})/dx=i\Phi'e^{i\Phi}\). For \(1\leq X<Y\),
\[
\int_X^Y\frac{e^{i\Phi(x)}}x\,dx
=\left[\frac{e^{i\Phi(x)}}{i\omega_\ell x}\right]_X^Y
+\frac1{i\omega_\ell}\int_X^Y\frac{e^{i\Phi(x)}}{x^2}\,dx
-\frac1{\omega_\ell}\int_X^Y
\frac{(\Phi'(x)-\omega_\ell)e^{i\Phi(x)}}x\,dx.
\tag{18}
\]
Hence the absolute value is at most \(C_\ell/X\), uniform in \(Y\) and all initial phases. This does not differentiate the perturbation. By finite Fourier expansion, for a trigonometric polynomial \(P\) on the \((m+1)\)-torus,
\[
\int_X^Y P(t_0(x),\ldots,t_m(x))\,\frac{dx}x
=\langle P\rangle\log(Y/X)+O_P(1/X),
\tag{19}
\]
where brackets denote normalized Haar mean. The error is again uniform for every partial prefix of the interval on which the common tail bound holds. For continuous functions \(f\), approximation uniformly by trigonometric polynomials yields the qualitative but exact average
\[
\lim_{Y\to\infty}\frac1{\log Y}
\int_X^Y f(t_0(x),\ldots,t_m(x))\,\frac{dx}x
=\langle f\rangle.
\tag{20}
\]
There is no claim that the \(O_P(1/X)\) rate extends uniformly to general continuous functions at arbitrarily small divisors.

The functions that enter the amplitude drift are the continuous periodic functions
\[
s_j(t_0,t_1,\ldots,t_m)
=w_j(x_0)\sin(t_j+2\beta_j(x_0)),\qquad
x_0=\frac{Tt_0}{2\pi}\pmod T.
\tag{21}
\]
The choice of representative \(x_0\) is immaterial because both coefficients are \(T\)-periodic. Along the actual phase curve \(s_j(t(x))=w_j(x)\sin2\theta_j(x)\). Its Haar mean is zero, and conditionally on the coordinate \(x_0\) the angles \(t_1,\ldots,t_m\) are independent uniform with fixed additive shifts. Therefore
\[
\left\langle\left(-\sum_j\lambda_j s_j\right)_+\right\rangle
=\frac1\pi\mathcal H_{V_0,m}(\lambda).
\tag{22}
\]
Indeed at each \(x_0\), the distribution of the real sinusoidal sum is symmetric, and its first absolute moment is \(2/\pi\) times the expected complex resultant length, by averaging a common uniform rotation. Integrate that conditional identity over the background cell. This establishes the exact weighted support law including the spatial modulation of the Bloch functions.

## 3. Necessity, including every finite simultaneous constraint

Suppose \(V\) satisfies (2) and a finite sublist consists of eigenvalues. Choose real nonzero eigenfunctions. For each target, (14) and \(V=O(1/x)\) imply \((\log R)'=O(1/x)\). Also \(\gamma'\) is positive periodic, bounded away from zero and infinity, so for large \(x\), \(\theta'\) is bounded between two strictly positive constants. The modulus \(r(x)\) is similarly bounded above and below. Exactly as in the free proof, on \([x,2x]\) the amplitude \(R(t)\) is comparable to \(R(x)\) by integrating its logarithmic derivative, and the increasing lifted phase traverses a length comparable to \(x\). Thus
\[
\int_x^{2x}|u(t)|^2\,dt
=\int_x^{2x}R(t)^2r(t)^2\sin^2\theta(t)\,dt
\geq c x R(x)^2 .
\tag{23}
\]
This follows by substituting the phase variable and using the positive upper and lower phase derivative bounds; the integral of \(\sin^2\) on a real interval differs from half its length by a bounded amount. Square integrability implies \(xR(x)^2\to0\), hence \(\limsup\log R(x)/\log x\leq-1/2\).

Integrating the amplitude equation of (14) now gives, for each fixed target and sufficiently large \(X\),
\[
\liminf_{Y\to\infty}\frac1{\log Y}
\int_X^Y -V(x)s_j(t(x))\,dx\geq1.
\tag{24}
\]
There is no omitted factor \(k_j\) here because the local inverse Bloch speed is included in \(s_j\). For every \(\varepsilon>0\), the asymptotic envelope implies \(a-\varepsilon\leq xV(x)\leq b+\varepsilon\) on a sufficiently large tail. For \(\lambda_j\geq0\) and \(S=\sum\lambda_j s_j\), the pointwise support inequality is
\[
-(xV)S\leq-(a-\varepsilon)S+(W+2\varepsilon)(-S)_+.
\tag{25}
\]
Sum (24) with these nonnegative coefficients, apply (25), and integrate against \(dx/x\) divided by \(\log Y\). The Haar means from (20)–(22) give
\[
\sum_j\lambda_j\leq\frac{W+2\varepsilon}{\pi}\mathcal H_{V_0,m}(\lambda).
\]
Taking \(\varepsilon\downarrow0\) proves (9). This argument applies to every finite subset of a countable list, and also to the restriction of a full-line eigenfunction to either half-line.

## 4. Exact convex controls and interior surplus

Assume (9) for a fixed finite sublist and \(W>0\). The torus order interval \(\{g\in L^\infty:0\leq g\leq1\}\) is weak-* compact, because its positivity and upper bound are preserved under integration against every nonnegative \(L^1\) test. Its image
\[
\mathcal K_m=\{(-W\langle g s_j\rangle)_{j=1}^m:0\leq g\leq1\}
\tag{26}
\]
is compact convex in \(\mathbb R^m\), by linearity and weak-* continuity of the integrals. Its support function in direction \(\lambda\) is exactly \(W\langle(-\sum\lambda_j s_j)_+\rangle\), since the optimizing measurable control is the indicator of the region on which the sum is negative. In view of (22) it equals the right side of (9). The set \(\mathcal K_m-[0,\infty)^m\) is closed convex (compact plus closed cone), and its finite support directions are precisely the vectors with nonnegative coordinates. Finite-dimensional separation therefore says that (9) holds exactly when the all-ones vector belongs to that set. Equivalently there exists a single control \(0\leq g\leq1\) with
\[
-W\langle g s_j\rangle\geq1\qquad(1\leq j\leq m).
\tag{27}
\]
This is the exact convex feasibility step, including equality.

For \(0<\eta\leq1\), convolve this control with nonnegative normalized product Fejér kernels on the full \((m+1)\)-torus. The resulting real trigonometric polynomial \(g_\eta\) lies in \([0,1]\) pointwise and converges to \(g\) in \(L^1\). Since the finitely many \(s_j\) are bounded continuous, choose the degree so that
\[
-W\langle g_\eta s_j\rangle\geq1-\eta/4
\]
for every active target. The overshoot factor \(1+\eta\) then gives
\[
-(1+\eta)W\langle g_\eta s_j\rangle
\geq (1+\eta)(1-\eta/4)\geq1+\eta/2.
\tag{28}
\]
This small overshoot will disappear in the asymptotic envelope while ensuring integrable decay even in the equality case. A subtlety relative to the free setting is that \(s_j\) includes smooth but not generally Fourier-polynomial Bloch weights. We will approximate the complete amplitude observable by a finite trigonometric polynomial at each stage, preserving a fixed fraction of the surplus (28). This avoids any hidden uniform control over infinitely many spatial harmonics.

## 5. Smooth finite and countable realization at a fixed asymptotic width

Enumerate the targets. At stage \(n\) let \(N_n=n\) for a countable list and \(N_n=\min(n,m)\) for a finite list of length \(m\). Put \(\eta_n=1/n\). Use (27)–(28) for the first \(N_n\) targets to choose a fixed trigonometric polynomial \(0\leq g_n\leq1\) such that
\[
-(1+\eta_n)W\langle g_n s_j\rangle\geq1+\eta_n/2
\qquad(j\leq N_n).
\tag{29}
\]
The functions in (21) are always evaluated on the stage torus of dimension \(N_n+1\). Define
\[
A_n(t)=a+(1+\eta_n)Wg_n(t).
\tag{30}
\]
Its range lies in \([a,b+\eta_n W]\), and hence its absolute value is bounded by a fixed constant depending only on \(a,b\). For each \(j\leq N_n\), consider the continuous torus observable
\[
f_{n,j}(t)=-A_n(t)s_j(t),\qquad
\langle f_{n,j}\rangle\geq1+\eta_n/2
\tag{31}
\]
because \(\langle s_j\rangle=0\). Choose a real trigonometric polynomial \(P_{n,j}\) uniformly within \(\eta_n/16\) of \(f_{n,j}\). From (19), for every full or partial interval \([X,Y]\) on which the bounded coefficient feedback with these phases is used,
\[
\begin{aligned}
\int_X^Y f_{n,j}(t(x))\,\frac{dx}x
&\geq \int_X^Y P_{n,j}(t(x))\,\frac{dx}x
-\tfrac{\eta_n}{16}\log(Y/X)\\
&\geq \left(\langle f_{n,j}\rangle-\tfrac{2\eta_n}{16}\right)
\log(Y/X)-D_n/X\\
&\geq (1+\eta_n/4)\log(Y/X)-D_n/X.
\end{aligned}
\tag{32}
\]
Here \(D_n<\infty\) is the maximum of the finitely many Fourier error constants for all active targets, computed from (18) and the uniform absolute bound on \(xV\). The last inequality uses \(1/2-2/16=3/8\geq1/4\). No uniform bound on \(D_n\) across \(n\) is asserted or needed.

Specify the optional smooth baseline \(V_*(x)=0\) or, when strict positivity and \(a\geq0\) are requested, \(V_*(x)=e^{-x^2}\). Both are defined before the stage construction. The prospective feedback on the main part of stage \(n\) is
\[
V(x)=V_*(x)+x^{-1}A_n(t_0(x),\ldots,t_{N_n}(x)).
\tag{33}
\]
The absolute tail bound on \(xV(x)\) can therefore be fixed in advance, uniformly in all stages, including smooth transitions between them. For example take a common upper bound using \(\max\{|a|,|b|,|a+2W|\}\) and \(\sup_{x\geq1}x|V_*(x)|\), including zero for the initial transition. The constants \(D_n\) in (32) use that bound and the prescribed energies, rather than depending on any unknown future phase.

Choose times \(T_n\) (unrelated to the background period \(T\)) satisfying
\[
T_1>2,\quad T_{n+1}>T_n+2,\quad
T_n\geq e^{n^2},\quad
D_n/T_n\leq2^{-n},\quad T_n^{-1}\leq2^{-n}.
\tag{34}
\]
There is no obstruction to arbitrarily large choices; every \(D_n\) is finite, no quantitative independence is needed, and no uniform rate is assumed.

Use \(V=V_*\) up to \(T_1\). On \([T_n+1,T_{n+1}]\) use (33). On \([T_n,T_n+1]\) interpolate between the prior feedback coefficient \(A_{n-1}\) (zero for the first transition) and \(A_n\), via short exact constant plateaus \(a,b\), with smooth nonnegative partition coefficients flat on endpoint collars. In detail, move by convex interpolation successively from the outgoing coefficient to \(a\), hold \(a\), then to \(b\), hold \(b\), then to the incoming coefficient, using fixed flat smooth cutoffs on successive subintervals. The unused phases at the beginning of the transition do not enter the outgoing formula. All coefficients after the initial transition lie in \([a,b+\eta_{n-1}W]\). Write the resulting \(x\)- and phase-dependent coefficient during a stage as \(A(x,t_0,\ldots,t_{N_n})\). The perturbation is \(V_*+A/x\) on all these intervals, with \(x>1\).

The prescribed target directions at zero determine initial angles by the invertible real map in (12). At the time a target is first activated, solve its phase equation in (14) on the already constructed interval \([0,T_n]\), so its value at the activation time is well-defined. Inductively solve on \([T_n,T_{n+1}]\) the finite coupled system for the active \(\theta_j\) using
\[
\theta_j'
=\gamma_j'(x)-w_j(x)
\left[V_*(x)+\frac{A(x,2\pi x/T,2\theta_1-2\beta_1(x),\ldots,2\theta_{N_n}-2\beta_{N_n}(x))}{x}\right]\sin^2\theta_j .
\tag{35}
\]
Every fixed-stage right-hand side is smooth in all variables, periodic in the phase coordinates, and uniformly bounded for each of these finitely many energies because the background speeds and their inverses are bounded, the feedback coefficient is bounded, and \(x>1\). Thus ordinary ODE existence, uniqueness and continuation produce the full solution through the stage. The resulting \(V\) from the same feedback is smooth and bounded. When a new target is introduced, the outgoing coefficient agrees with the previous control on an initial collar, and the old coordinates obey their previous phase system by uniqueness. Hence all stages paste smoothly, assisted by the flat cutoffs; the new phase is simply another solution under the already-defined old potential up to activation. There is no finite accumulation of stages. This yields one exact smooth global perturbation, not a limiting subsequence of approximate potentials.

The amplitudes \(R_j\) are then obtained by integrating (14) under this common potential, and (12) reconstructs the true real Schrödinger solutions. Their initial directions are the specified ones. In particular a common half-line boundary condition is enforced by these choices. The coefficients along the constructed phase path take the exact values \(a,b\) on nonempty transition plateaus, while their overall eventual range is \([a,b+\eta_{n-1}W]\) and \(xV_*(x)\to0\). Thus (8) holds. The potential is zero near zero when \(V_*=0\); in the nonnegative version \(a\geq0\), \(V_*>0\) and the entire interpolation including its initial zero coefficient is nonnegative, giving strict positivity. All statements about the tail refer to the perturbation \(V\), not the periodic background.

We finally verify the embedded states quantitatively. Fix any target \(j\), and consider stages from its activation onward. On each active main interval \([X,Y]=[T_n+1,Y]\) with \(Y\leq T_{n+1}\), the exact oscillatory estimate (32), which applies uniformly to the constructed phase path, gives
\[
\int_X^Y -\frac{A_n(t(x))}{x}s_j(t(x))\,dx
\geq (1+\eta_n/4)\log(Y/X)-2^{-n}.
\tag{36}
\]
The integral of the baseline contribution \(-V_*s_j\) over all time has absolute value at most \(\|w_j\|_\infty\int|V_*|<\infty\). On each transition interval the contribution of \(-Vs_j\) is bounded in absolute value by \(C\|w_j\|_\infty/T_n\), because the uniform tail bound holds there and its length is one. The weighted contribution missing from the main-interval logarithms, including the surplus weights \(\eta_n\), is likewise \(O(T_n^{-1})\). Since the reciprocal time and Fourier errors are summable by (34), adding (36) over all active intervals up to \(Y\), including a final partial interval if necessary, gives
\[
\int_{T_j}^Y -V(x)s_j(t(x))\,dx
\geq \log Y+\frac14\int_{T_j}^Y\frac{\eta(x)}x\,dx-C_j
\quad\text{for all large }Y,
\tag{37}
\]
where \(\eta(x)=1/n\) on \([T_n,T_{n+1})\). The constants can depend on the chosen fixed target, and the earlier part of its solution prior to activation is a finite interval. The bound also applies if the endpoint lies inside a transition, since the same absolute error controls partial transitions. This is why no estimate uniform across all future targets is required.

Crucially, by (34) one has \(\eta(x)\geq1/\sqrt{\log x}\) on every active stage, independently of how large \(T_{n+1}/T_n\) is. Hence
\[
\int_{T_j}^Y\frac{\eta(x)}x\,dx
\geq2\sqrt{\log Y}-2\sqrt{\log T_j}.
\tag{38}
\]
The amplitude equation (14) has coefficient \(1/2\) times \(V s_j\), so (37)–(38) give
\[
R_j(Y)\leq C'_jY^{-1/2}\exp(-\tfrac14\sqrt{\log Y}).
\tag{39}
\]
This bound is square integrable for every fixed target. The periodic coefficients in (12) are bounded, so \((u_j,u'_j)\in L^2\), and the equation with bounded \(V_0+V\) implies \(u''_j\in L^2\). Thus \(u_j\) lies in the selfadjoint operator domain with its prescribed boundary data. The proof applies target by target to the *one* recursively defined perturbation, and all countably many states are simultaneously genuine eigenfunctions. This proves Theorem 1.

## 6. Exact group velocity threshold and aggregate consequences

### 6.1 The single-energy threshold

For \(m=1\), (7) becomes
\(\mathcal H_{V_0,1}(\lambda)=\lambda\,\bar w_E\) for \(\lambda\geq0\), where
\[
\bar w_E=\frac1T\int_0^T w_E(x)\,dx.
\]
Thus for an energy with \(\kappa(E)T/\pi\) irrational, Theorem 1 gives the exact single-target width
\[
W_{\min}(E)=\frac{\pi}{\bar w_E}.
\tag{40}
\]
The equality case is attained by the smooth construction, including nonnegative or strictly positive perturbations when \(a\geq0\).

This width admits a simple dispersion interpretation. Write the Bloch solution \(\varphi(x)=e^{i\kappa x}p(x)\) with periodic \(p\), and choose the local Bloch branch \(E(\kappa)\) through the energy in question. On the periodic interval the conjugated selfadjoint operator is
\[
H_0(\kappa)=(-i\,d/dx+\kappa)^2+V_0(x).
\]
Its eigenvalue at the prescribed \(\kappa\) is simple: the multiplier \(e^{i\kappa T}\) differs from its reciprocal, and its monodromy eigenspace is one-dimensional; selfadjointness makes this algebraic as well as geometric simplicity. The usual differentiability of a simple eigenvalue of this analytic compact-resolvent family and the Feynman–Hellmann formula give
\[
\frac{dE}{d\kappa}
=\frac{2\operatorname{Re}\int_0^T \overline p\,(-i p'+\kappa p)\,dx}{\int_0^T|p|^2\,dx}
=\frac{2T J}{\int_0^T r(x)^2\,dx}
=\frac{2}{\bar w_E}>0.
\tag{41}
\]
Here the integrand's real part equals \(\operatorname{Im}(\overline\varphi\,\varphi')=J\) pointwise, by direct substitution. The current-positive convention corresponds to the increasing local physical-wavenumber branch; with the other convention the derivative changes sign and the same absolute velocity appears. Adding a reciprocal lattice shift does not modify the derivative. Consequently
\[
\boxed{\quad W_{\min}(E)=\frac{\pi}{2}|E'(\kappa)|.\quad}
\tag{42}
\]
In the symmetric signed case \(a=-A,b=A\), the sharp critical \(A\) is \(\pi|E'(\kappa)|/4\). For a constant free background and physical dispersion \(E(\kappa)=\kappa^2\), this is exactly the prior free coefficient threshold \(A=\pi|\kappa|/2\).

This formula concerns a nonresonant band-interior energy. It does not assert the same scalar threshold at rational Floquet angles or at endpoints. At rational angles phase occupation can be different, and the full joint Haar argument used here does not apply.

### 6.2 A stronger aggregate estimate under full joint nonresonance

Put
\[
B_j=\frac1T\int_0^T w_j(x)^2\,dx>0 .
\]
For any finite coefficient vector, Cauchy–Schwarz first on the joint space of \(x_0\) and independent phases and then independence of the phases give
\[
\mathcal H_{V_0,m}(\lambda)
\leq\left(\sum_{j=1}^m\lambda_j^2 B_j\right)^{1/2}.
\tag{43}
\]
Apply (9) with \(\lambda_j=B_j^{-1}\). Squaring the resulting \(\sum B_j^{-1}\leq (W/\pi)\sqrt{\sum B_j^{-1}}\) yields
\[
\boxed{\quad \sum_j\frac1{B_j}\leq \frac{W^2}{\pi^2}.\quad}
\tag{44}
\]
For a countable list use monotone convergence of the finite positive sums. The bound is strict if there are at least two targets. For a finite list, condition on \(x_0\) and all but one of its nonzero phase terms in the complex sum in (43). The other sum is nonzero with positive conditional probability since at each \(x_0\) its second moment is the sum of the other strictly positive coefficient squares. On that event the remaining independent rotation changes the resultant length. The length is thus nonconstant on the joint space, so Cauchy–Schwarz is strict.

For a countably infinite list, on the product of the uniform cell and independent angle variables the partial sums
\(Z_m=\sum_{j=1}^m B_j^{-1} w_j(x_0)e^{i\Theta_j}\)
converge in \(L^2\), since their squared \(L^2\) differences equal tail sums of \(B_j^{-1}\), finite by (44). Hence their expected lengths converge and their limit \(Z\) has \(\mathbb E|Z|^2=\sum B_j^{-1}\). Conditional on \(x_0\) the squared coefficient sum is finite almost everywhere by Tonelli, and the remaining series excluding the first term is independent of \(\Theta_1\) conditionally on \(x_0\), with strictly positive conditional second moment when at least two terms are present. Thus the same conditional argument shows \(|Z|\) is not constant. Passing to the limit in (9) with these coefficients and using strict Cauchy–Schwarz proves the strict version of (44).

For comparison, Liu's earlier theorem [3, Theorem 1.1 and proof Eqs. (24)–(31)] gives the signed-tail bound on each half of a band, using the quadratic normalization \(\int(\gamma')^{-2}\) in its weighted-orthogonality calculation. In our notation (with period one there), this is the quantity \(B_j\). With the symmetric envelope \(W=2A\), our bound (44) has coefficient \(4/\pi^2<1/2\) in front of \(A^2\), and holds in one jointly independent list even across different bands. We emphasize the stricter independence assumption (6): the older bound uses milder pairwise conditions within a half-band, and is not replaced in its full scope. In [3] the introductory Wronskian-based displayed normalization and the subsequent explicit Eq. (10), Eq. (26) and free Eq. (43) differ by a factor four in the quantity denoted \(\Gamma\); we compare with the normalization actually used in its orthogonality proof, namely \(B=\int(\gamma')^{-2}\), to avoid importing that ambiguity. Our definition of \(B_j\) is explicit and all formulas above follow from (14).

### 6.3 A countable sufficient condition in terms of group velocities

For any fixed finite sublist choose the individual half-wave indicator controls
\[
g_j(t)=1_{\{\sin(t_j+2\beta_j(x_0))<0\}}.
\]
Conditioning on \(x_0\), independence of the other phase angles gives \(\langle g_j s_\ell\rangle=0\) for \(\ell\ne j\), and the one-coordinate integration gives
\[
-\langle g_j s_j\rangle=\bar w_j/\pi .
\]
If \(\sum_j\pi/\bar w_j\leq W\), each finite sublist admits the combined measurable control
\(g=\sum_j (\pi/(W\bar w_j))g_j\), whose values lie in \([0,1]\) and satisfy (27) with equality. Theorem 1 therefore proves the sufficient condition
\[
\boxed{\quad \sum_j |E_j'(\kappa_j)|\leq 2W/\pi
\quad\Longrightarrow\quad
\text{simultaneous embedded-state realization under (2)}.\quad}
\tag{45}
\]
This holds for finite or countable jointly independent lists. The sharp convex criterion (9) may admit a wider region than this separate-control sufficient condition. In particular the theorem permits countably many energies approaching a regular band edge with summable physical group velocities while keeping the same finite width, rather than allowing the coefficient envelope to grow without bound. No general characterization of resonant or arbitrary band-edge accumulations is asserted.

## 7. Exact full-line version and literal pointwise envelopes

The theorem extends directly to full-line potentials, with potentially different prescribed finite asymptotic widths on the two sides. Let the right envelope be \([a_+,b_+]\) for \(xV(x)\) as \(x\to+\infty\), and the left envelope \([a_-,b_-]\) for \(|x|V(x)\) as \(x\to-\infty\). Then the same target list satisfying (6) can be realized by one smooth full-line perturbation if and only if (9) holds with **each** of the two widths \(W_\pm=b_\pm-a_\pm\). Necessity on the right is the proof above; on the left reflect the coordinate.

For sufficiency on the left use the background \(V_0(-x)\) on \(x>0\). Its positive-current Bloch solution at energy \(E\) is \(\overline{\varphi(-x)}\), with the same positive flux \(J\), the same mean slope \(\kappa\), and inverse speed \(w_E(-x)\). Hence (6) and the period-averaged support function (7) are the same. Construct the two half-line perturbations by Theorem 1, each vanishing in a collar of its origin, and choose independently at every target a nonzero real initial data pair \((u(0),u'(0))\) for the right coordinate, and the reflected pair \((u(0),-u'(0))\) for the left coordinate. The theorem prescribes these directions (the overall amplitudes can be scaled to make the initial values exactly those pairs). Since the perturbations are zero near the origin and the background is the original smooth periodic function, the two ODE solutions glue there to the same smooth solution by uniqueness. Each is square integrable on its side, so the glued solution is an \(H^2\) full-line eigenfunction. The glued perturbation is also smooth because each side is zero in a collar. It meets the two prescribed envelopes with equality of liminf and limsup on both sides. In the even-background symmetric-envelope case one can instead reflect the same right perturbation to obtain an even perturbation and prescribe eigenfunction parity in the manner of the free theorem. This extra parity option is not assumed for the general non-even background.

For clarity, near the sharp support boundary Theorem 1 uses an **asymptotically** vanishing width overshoot; it does not promise the literal eventual pointwise envelope \(a\leq xV(x)\leq b\) for every large \(x\) at equality. If the finite support constraints are all strictly satisfied for every nonzero nonnegative \(\lambda\), compactness of the normalized simplex provides a positive fractional surplus uniformly on it. Equivalently, the vector of all ones can be scaled to \((1+\delta)\) while still satisfying (9). The convex proof then gives a smooth control without increasing width, with a positive Haar drift surplus for every target. The same polynomial approximation and stage construction prove realization under the literal eventual pointwise envelope, including exact extremal plateaus. For a countable list for which every finite sublist satisfies all strict inequalities, take possibly varying finite surplus \(\delta_n>0\), reduce to \(\delta_n\leq1\), choose each stage time also at least \(\exp(1/\delta_n^2)\), and use the same integrated-surplus argument as in (38). There is no uniform lower margin across the stages needed for this sufficient strict-interior statement.

Unlike the free scalar case, for a general periodic background the exact eventual pointwise **equality** threshold could depend on quantitative rates of weighted averaging with irrational possibly Liouville phases. Our theorem makes no claim on that literal boundary subclass. The asymptotic envelope including its entire closed feasibility region is what has been proved.

## 8. Historical scope and references

The generalized Prüfer method for periodic backgrounds and the difficulty of controlling multiple embedded energies are classical. In particular Kiselev–Remling–Simon [6, actual Theorem 2.3(b,c), Eqs. (30)–(31)] derive exactly our amplitude and phase normalizations. Their Theorem 4.2 proof also selects rationally independent lattice and Bloch phases and uses positive pulses aligned in a common phase sector (their Eq. (53)) to make a dense set of embedded eigenvalues under the enlarging envelope $F(x)/(1+x)$ for arbitrary $F(x)\to\infty$. Thus nonnegative sign control, phase alignment and joint independence themselves are credited antecedents, not first introduced here. The exact fixed-width simultaneous convex body and boundary attainment are the distinct new scope. The actual Liu–Ong paper [2, Theorems 2.2 and 2.4] constructs all finite nonresonant targets with a smooth \(O(1/x)\) perturbation of unspecified coefficient and all countable nonresonant targets with a prescribed arbitrarily slowly enlarging envelope \(h(x)/(1+x)\), under a milder pairwise condition. They also give the absence result for \(o(1/x)\). The actual Liu paper [3] proves a bandwise aggregate sum estimate and band-edge accumulation results under its own pairwise assumptions. These are direct antecedents. Lyu–Yang [4] give newer embedding constructions including separate resonant energies, again without the exact prescribed fixed-width full convex support region derived here. Their resonant results are not supplanted by our stronger independence-based theorem.

Our previous free-background result [1] gives the exact convex width criterion for rationally independent free momenta. The new steps in this extension are the normalized generalized phase system, joint weighted Haar law including the spatial lattice angle, the exact Bloch-weighted support function, the control proof handling the non-polynomial background coefficients uniformly on finite stages, and the group-velocity and full-line conclusions. The convex support separation and summable stage scheduling from [1] are deliberately reused. No first generalized-Prüfer, first embedded-multiple-state construction, or first periodic-band spectral transition claim is made.

References:

[1] *Sharp simultaneous embedded eigenvalue feasibility for one-dimensional Schrödinger operators with a prescribed signed tail envelope*, independently reviewed preceding free-background theorem, immutable https://github.com/blakestone-x/math/blob/6949dbc2ea50e14fedbc5d67a9d891501f1ff7a9/Mathematical-Physics/AtkinsonEveritt-Liu-KiselevLastSimon-SimultaneousEmbeddedEigenvalueFeasibility-ExactConvexCoulombEnvelope-RationallyIndependentCountableSpectrum-20270101/paper.pdf .

[2] W. Liu and D. C. Ong, *Sharp spectral transition for eigenvalues embedded into the spectral bands of perturbed periodic operators*, actual full author manuscript arXiv:1805.01569, https://arxiv.org/abs/1805.01569 . Theorems 2.1–2.2, 2.4 and §3 generalized Prüfer transform give the earlier existence/absence statements and finite/countable constructions with unspecified or growing width.

[3] W. Liu, *The asymptotical behaviour of embedded eigenvalues for perturbed periodic operators*, actual author manuscript arXiv:1809.04699v1, https://arxiv.org/abs/1809.04699v1 . Theorem 1.1, Eqs. (10), (24)–(31), and free Eq. (43) give the antecedent bandwise sum method and its proof normalization described in §6.2.

[4] K. Lyu and C. Yang, *On the perturbed periodic Schrödinger operators with separate resonant embedded eigenvalues*, Journal of Spectral Theory (2026), actual publisher https://ems.press/journals/jst/articles/14299746 . Prior distinct resonant finite/countable embeddings under unspecified or enlarging envelope.

[5] W. Liu, *Sharp bound on the largest positive eigenvalue for one-dimensional Schrödinger operators*, arXiv:1709.05611v2, https://arxiv.org/abs/1709.05611 . Signed free scalar sharp bound, with prior Atkinson–Everitt, Halvorsen, Remling and generalized Prüfer antecedents credited there and in [1].

[6] A. Kiselev, C. Remling and B. Simon, *Effective perturbation methods for one-dimensional Schrödinger operators*, J. Differential Equations 151 (1999), 290–312, https://doi.org/10.1006/jdeq.1998.3514 ; actual author PDF https://math.caltech.edu/papers/bsimon/p268.pdf . Theorem 2.3(b,c), Eqs. (30)–(31) give the generalized Prüfer factors; Theorem 4.2 and its actual proof, especially Eq. (53), use positive phase-aligned perturbation pulses and simultaneous irrational Bloch phases to embed dense point spectrum under an arbitrarily enlarging envelope. This is direct prior for the phase-alignment mechanism, not an exact prescribed finite-width feasibility criterion.

Direct searches for sharp periodic embedded-eigenvalue coefficient envelope, simultaneous rationally independent band-interior targets, and a group-velocity critical coefficient identified this Kiselev–Remling–Simon generalized-transform and growing-envelope phase-alignment prior, the exact preceding Liu–Ong finite/countable construction, Liu bandwise sum theorem, and recent resonant embedding prior. No matching exact full width region or group-velocity threshold appeared in the inspected results. Cached raw WRS14,045 and AIRR5,212 broad periodic-background embedded spectrum, coefficient envelope, convex support and Liu–Ong aliases returned no relevant exact records. The final live WRS (14,045 records) and AIRR (5,298 records) broad periodic embedded-state, Bloch-group-velocity and coefficient-envelope scan returned no matching exact theorem. The fresh full own repository tree at 2d5e3209 yielded no matching periodic embedded-eigenvalue alias beyond the independently published free-background parent [1]. Two independent cold mathematical reconstructions checked the flux-normalized generalized Prüfer identities, joint cell/phase Haar integration, support separation, polynomial approximation of the full observable, summable active-stage construction and countable equality, group-velocity and strict aggregate estimates, reflected full-line gluing and strict eventual envelope comparison. No unproved resonant or arbitrary exact eventual-boundary extension is claimed.
