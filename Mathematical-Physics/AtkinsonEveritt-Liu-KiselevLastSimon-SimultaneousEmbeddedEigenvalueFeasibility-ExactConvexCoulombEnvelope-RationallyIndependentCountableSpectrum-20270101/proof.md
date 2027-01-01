# Sharp simultaneous embedded eigenvalue feasibility for one-dimensional Schrödinger operators with a prescribed signed tail envelope

## Abstract

For one-dimensional Schrödinger operators with bounded real potential satisfying
\[
a\leq\liminf_{x\to+\infty}xV(x)\leq\limsup_{x\to+\infty}xV(x)\leq b,
\]
we give an exact necessary-and-sufficient condition for simultaneous realization of finitely or countably many prescribed positive embedded eigenvalues whose square roots are rationally independent. The condition is a convex support inequality involving the mean length of a sum of independent random unit vectors. Every boundary point of the resulting spectral feasibility region is realized by a smooth potential, with an asymptotically vanishing overshoot of the pointwise envelope sufficient at equality. A single potential realizes all countably many targets for which every finite sublist meets the criterion. We also prove the sharp aggregate bound \(\sum_j E_j\leq (b-a)^2/\pi^2\) in this rationally independent class, strict for at least two positive energies, and distinguish the critical asymptotic envelope from the exact eventual pointwise envelope. For nonnegative potentials the single-target critical threshold is \(E=(b/\pi)^2\), also attained under the asymptotic envelope by a smooth strictly positive potential. The proof combines weighted torus equidistribution of modified Prüfer angles, finite-dimensional convex separation, bounded trigonometric controls, and a smooth stage construction with summable deterministic errors. The single-eigenvalue signed bounds of Atkinson–Everitt, Halvorsen, Remling and Liu, and existing constructions of multiple embedded eigenvalues, are explicitly credited. In particular positivity and spatial decay \(O(1/|x|)\) alone do not exclude stationary embedded bound states; this does not answer Soffer's broader time-dependent question under the actual assumption that each frozen Hamiltonian has no bound states.

## 1. Statements and background

On the half-line let
\[
H_V=-\frac{d^2}{dx^2}+V(x)
\]
have any fixed real separated selfadjoint boundary condition at zero, for example Dirichlet or Neumann. We consider bounded real \(V\), and fix finite real constants \(a\leq b\) such that
\[
\liminf_{x\to\infty}xV(x)\geq a,\qquad
\limsup_{x\to\infty}xV(x)\leq b.
\tag{1}
\]
In particular \(V(x)=O((1+x)^{-1})\) on the half-line, and the essential spectrum is \([0,\infty)\): multiplication by a bounded decaying function composed with the free resolvent is compact, as follows by truncation to bounded intervals and the local compact Sobolev embedding. We use “embedded eigenvalue” to mean a positive point-spectrum energy, regardless of whether eigenvalues are also present elsewhere.

Let \(k_j>0\) be finitely or countably many distinct wavenumbers, \(E_j=k_j^2\), rationally independent in the sense that every finite integer relation \(\sum_j \ell_j k_j=0\) is trivial. Set \(W=b-a\). For an integer \(m\geq1\), let \(\Theta_1,\ldots,\Theta_m\) be independent uniform random variables on \([0,2\pi]\) and put
\[
\mathcal H_m(\lambda)=\mathbb E\left|\sum_{j=1}^m\lambda_j e^{i\Theta_j}\right|,
\qquad \lambda=(\lambda_1,\ldots,\lambda_m)\in\mathbb R^m.
\tag{2}
\]
The phases in (2) are auxiliary integration variables; the theorem is deterministic.

**Theorem 1 (sharp envelope classification).** If the target list is nonempty, the following are equivalent.

(i) Some bounded real potential satisfying (1) has all \(E_j\) as eigenvalues for the prescribed common half-line boundary condition.

(ii) There is such a \(C^\infty\) real potential, zero near zero if desired, with
\[
\liminf_{x\to\infty}xV(x)=a,\qquad
\limsup_{x\to\infty}xV(x)=b.
\tag{3}
\]
If \(0\leq a\leq b\), one may instead choose \(V(x)>0\) for all \(x\geq0\), smooth and even at the origin (so it extends smoothly and evenly to the line). The zero-collar and strict-positivity options are alternatives.

(iii) For every finite sublist of length \(m\) and every \(\lambda\in[0,\infty)^m\),
\[
\boxed{\quad \sum_{j=1}^m\lambda_j k_j
\;\leq\; \frac{W}{\pi}\mathcal H_m(\lambda).\quad}
\tag{4}
\]
For a finite list it suffices to impose (4) on the whole list, since setting unselected \(\lambda_j=0\) gives all its sublists. If \(W=0\), no nonempty list satisfies (4).

The sufficiency construction additionally allows *each target solution* to have any independently prescribed real initial Prüfer angle, whether or not these angles represent a common boundary condition. Thus for the corresponding even extension of the potential to \(\mathbb R\), each target can separately be prescribed an even or odd eigenfunction, by selecting Neumann or Dirichlet data. This last mixed-parity statement concerns a single full-line operator; arbitrary different Robin angles on the half-line would not define one common half-line boundary condition.

The theorem does not require a rational independence estimate or a Diophantine rate, and gives no limit on the derivatives of the coefficient uniformly over the prescribed list. The construction claims inclusion of the specified target list, not absence of additional eigenvalues.

The exact minimum asymptotic envelope width for a fixed list of momenta is therefore
\[
W_{\min}=\pi\sup\left\{\frac{\sum_{j\in J}\lambda_j k_j}
{\mathcal H_{|J|}(\lambda)}:
J \text{ finite nonempty},\ \lambda\in[0,\infty)^J\setminus\{0\}\right\}.
\tag{5}
\]
The endpoint \(W_{\min}<\infty\) is attainable in the asymptotic sense (1), including (3).

**Corollary 2.** For every rationally independent list of actually embedded positive eigenvalues of a potential satisfying (1),
\[
\sum_j E_j\leq\frac{W^2}{\pi^2},
\tag{6}
\]
with strict inequality if the list contains at least two energies. The constant is attained by a single positive energy, including by a smooth positive potential when the envelope is nonnegative. A simple sufficient condition for any rationally independent list is
\[
\sum_j k_j\leq\frac W\pi.
\tag{7}
\]
The exact feasibility condition (4) generally permits more than (7).

Historically, Atkinson–Everitt [1] established the best-possible signed single-energy bound; Halvorsen [2] supplied the matching constructions, and Remling [3] established a related purely absolutely continuous region. Liu [4, Theorems 1.1–1.2 and Remark 1.3] gives a direct modified-Prüfer proof that the signed envelope \(\limsup |xV(x)|\leq A\) excludes \(E>4A^2/\pi^2\), with realizations of every strict subthreshold energy. Kiselev–Last–Simon [5] prove a global eigenvalue-sum bound for signed envelopes and supply the standard Prüfer tools. Naboko, Simon, Kiselev and others give multiple-eigenvalue and dense-point-spectrum constructions for appropriate slower-decay envelopes [6–9]. More directly, Lyu–Yang [11, Theorems 1.1–1.2 (2026)] construct smooth potentials with exactly prescribed finite positive eigenvalue sets under an unspecified $O(1/x)$ coefficient, and exactly prescribed countable positive sets of at most countable derived set under an arbitrarily slowly enlarging envelope $h(x)/(1+x)$. Their equations (2.4)–(2.5) and (3.7)–(3.8) explicitly use coupled modified-Prüfer phases and smooth stage activation, which we credit as antecedents. Their finite coefficient $100\sum_j k_j$ in (2.5) is not the optimal signed-width criterion (4). Our construction optimizes the width and handles its closed asymptotic boundary, not exclusion of additional eigenvalues. The new assertion here is the exact full simultaneous envelope criterion (4), including the closed boundary and countable-list realization under a fixed \(O(1/x)\) envelope, rather than the first positive embedded eigenvalue or first signed scalar bound.

## 2. Prüfer variables and weighted equidistribution

For a real nonzero solution \(-u''+Vu=k^2u\), use
\[
u=R\sin\theta,\qquad u'=kR\cos\theta,\qquad R>0.
\]
The phase is continuous as a real lift, since the solution and derivative cannot vanish together. Direct differentiation gives the standard modified-Prüfer equations
\[
\theta'=k-\frac Vk\sin^2\theta,\qquad
(\log R)'=\frac{V}{2k}\sin(2\theta).
\tag{8}
\]
These hold almost everywhere for bounded measurable \(V\), and smoothly for smooth \(V\). In particular \(\theta'=k+O(x^{-1})\) and \((\log R)'=O(x^{-1})\) uniformly for large \(x\) for each fixed energy.

We record a quantitative oscillatory estimate whose uniformity in the starting phases is important for the construction. Suppose \(x\geq1\) and \(m\) phases satisfy (8), with fixed \(k_1,\ldots,k_m\) and \(|V(x)|\leq C/x\) on the interval in question. For any integer vector \(\ell\in\mathbb Z^m\setminus\{0\}\) define
\[
\Phi(x) = 2\sum_{j=1}^m\ell_j\theta_j(x),\qquad
\omega=2\sum_{j=1}^m\ell_j k_j\ne0.
\]
Then \(|\Phi'-\omega|\leq C_\ell/x\), where \(C_\ell=2C\sum_j|\ell_j|/k_j\). For \(1\leq A<B\),
\[
\begin{aligned}
\int_A^B \frac{e^{i\Phi(x)}}x\,dx
={}&\left[\frac{e^{i\Phi(x)}}{i\omega x}\right]_A^B
+\frac1{i\omega}\int_A^B\frac{e^{i\Phi(x)}}{x^2}\,dx\\
&-\frac1{\omega}\int_A^B \frac{(\Phi'(x)-\omega)e^{i\Phi(x)}}x\,dx.
\end{aligned}
\tag{9}
\]
Indeed \(d(e^{i\Phi})/dx=i(\omega+\Phi'-\omega)e^{i\Phi}\). Thus
\[
\left|\int_A^B\frac{e^{i\Phi(x)}}x\,dx\right|
\leq \frac{3+C_\ell}{|\omega| A}.
\tag{10}
\]
There is no need to differentiate \(V\) or \(\Phi'\), and the estimate is independent of the initial phases and the endpoint \(B\). Rational independence alone suffices; the constant may be very large when a finite small divisor is small.

Consequently, for every trigonometric polynomial \(f\) on the \(m\)-torus \(\mathbb T^m=(\mathbb R/2\pi\mathbb Z)^m\),
\[
\left|\int_A^B \frac{f(2\theta_1(x),\ldots,2\theta_m(x))}{x}\,dx
-\langle f\rangle\log(B/A)\right|\leq\frac{D_f}{A},
\tag{11}
\]
where \(\langle f\rangle\) is the normalized Haar integral and \(D_f\) is the finite Fourier coefficient sum of the bounds in (10). In particular this bound holds for all prefixes \([A,B']\) of a fixed allowed interval. 

For continuous \(f\), approximate uniformly by trigonometric polynomials. Fix \(A\) large enough for the tail bound; dividing (11) by \(\log X\), first letting \(X\to\infty\) then the uniform approximation error tend to zero, proves
\[
\frac1{\log X}\int_A^X \frac{f(2\theta_1(x),\ldots,2\theta_m(x))}{x}\,dx
\longrightarrow\langle f\rangle.
\tag{12}
\]
The weighted torus law (12) is applied for necessity to continuous positive-part functions, while the stronger estimate (11) is applied for sufficiency only to *finite* trigonometric polynomials. This separation avoids a hidden uniform small-divisor claim.

A second elementary observation is that if \(u\in L^2(0,\infty)\) under \(V=O(1/x)\), then
\[
\lim_{x\to\infty}xR(x)^2=0.
\tag{13}
\]
To see this, (8) gives \(R(t)\geq c R(x)\) on \([x,2x]\), with a fixed positive constant for each energy because the logarithmic derivative integrates to at most \(C\log2/(2k)\). For large \(x\), \(k/2\leq\theta'\leq 3k/2\), so a phase change of variables (the absolutely continuous lift is bi-Lipschitz there) gives
\[
\int_x^{2x}\sin^2\theta(t)\,dt
\geq \frac{2}{3k}\int_{\theta(x)}^{\theta(2x)}\sin^2 s\,ds
\geq c' x.
\]
Here the last integral differs from half its interval length by at most \(1/2\), and the length is at least \(kx/2\). Thus \(\int_x^{2x}|u|^2\geq c''xR(x)^2\), proving (13) by the integrable tail. In particular
\[
\limsup_{X\to\infty}\frac{\log R(X)}{\log X}\leq-1/2.
\tag{14}
\]
All constants in (13)–(14) may depend on the fixed energy, which causes no difficulty for a prescribed finite sublist or one fixed member of a countable list.

## 3. Necessity: the sharp support inequality

Assume \(V\) obeys (1) and that the targets on a finite sublist are eigenvalues. Since the problem is real, a nonzero real eigenfunction can be selected at each energy. For every \(\varepsilon>0\), take \(A\) so large that
\[
a-\varepsilon\leq xV(x)\leq b+\varepsilon\qquad(x\geq A),
\tag{15}
\]
interpreted almost everywhere if necessary. Integrating the amplitude equation in (8) and applying (14) gives
\[
\liminf_{X\to\infty}
\frac1{\log X}\int_A^X -V(x)\sin(2\theta_j(x))\,dx
\;\geq\; k_j.
\tag{16}
\]
Multiply by any \(\lambda_j\geq0\), sum, and let
\(S(t)=\sum_j\lambda_j\sin t_j\). For any \(q\in[a-\varepsilon,b+\varepsilon]\),
\[
-q S\leq -(a-\varepsilon)S+(W+2\varepsilon)(-S)_+.
\tag{17}
\]
Apply this pointwise to \(q=xV(x)\), integrate with \(dx/x\), divide by \(\log X\), and use (12) for \(S\) and \((-S)_+\). The first mean vanishes, so (16) yields
\[
\sum_j\lambda_j k_j\leq (W+2\varepsilon)\langle(-S)_+\rangle.
\tag{18}
\]
Under Haar measure \(S\) has a symmetric distribution (replace every \(t_j\) by \(t_j+\pi\)); hence \(\langle(-S)_+\rangle=\frac12\mathbb E|S|\). Moreover the complex random vector \(Z=\sum_j\lambda_j e^{i\Theta_j}\) is rotation-invariant in law. Averaging a common rotation and using Tonelli,
\[
\mathbb E|\operatorname{Im}Z|
=\mathbb E\left[|Z|\frac1{2\pi}\int_0^{2\pi}|\sin t|\,dt\right]
=\frac2\pi\mathcal H_m(\lambda).
\tag{19}
\]
Thus \(\langle(-S)_+\rangle=\mathcal H_m(\lambda)/\pi\). Letting \(\varepsilon\downarrow0\) in (18) proves (4). This argument also applies to a prescribed full-line eigenfunction by restriction to the positive half-line: its real restriction cannot vanish identically by ODE uniqueness. Only one end of the line is needed for the bound.

## 4. Exact finite convex feasibility and smooth controls

Assume \(W>0\) and (4) on a finite sublist of length \(m\). For a real measurable \(g\) on \(\mathbb T^m\) with \(0\leq g\leq1\), set
\[
v_j(g)=-W\langle g(t)\sin t_j\rangle,\qquad
\mathcal K=\{v(g):0\leq g\leq1\}.
\tag{20}
\]
The order interval of controls is convex and weak-* compact in \(L^\infty(\mathbb T^m)\): it is a weak-* closed subset of the unit ball, as follows by testing positivity of \(g\) and \(1-g\) against nonnegative \(L^1\) functions. By the weak-* continuity of the integrals in (20), \(\mathcal K\) is compact convex in \(\mathbb R^m\). Its support function in any direction \(\lambda\in\mathbb R^m\) is
\[
h_{\mathcal K}(\lambda)
=W\langle(-\sum_j\lambda_j\sin t_j)_+\rangle
=\frac W\pi\mathcal H_m(\lambda).
\tag{21}
\]
The first equality follows by the pointwise maximizing indicator \(g=1_{\{\sum\lambda_j\sin t_j<0\}}\), and the second by (19).

The set \(\mathcal K-[0,\infty)^m\) is convex and closed: in a convergent sequence of differences one may first pass to a convergent subsequence of the compact \(\mathcal K\) components, after which the other components converge in the closed cone. If \(k=(k_1,\ldots,k_m)\) were outside this set, a finite-dimensional separation theorem would give a vector \(\lambda\) for which
\(\lambda\cdot k>\sup_{y\in\mathcal K-[0,\infty)^m}\lambda\cdot y\).
A finite supremum requires \(\lambda_j\geq0\) for every \(j\); for those \(\lambda\) the supremum equals (21). Thus (4) is exactly the condition that \(k\in\mathcal K-[0,\infty)^m\), or equivalently that there exists a measurable control \(g\) with
\[
-W\langle g\sin t_j\rangle\geq k_j\qquad(1\leq j\leq m).
\tag{22}
\]
This proves the finite convex control assertion including equality, with no assumption of smoothness.

To get smooth controls while retaining the sharp asymptotic endpoint, fix \(0<\eta\leq1\). Convolve \(g\) with the product of nonnegative normalized Fejér kernels of sufficiently large degree in each coordinate. The resulting real trigonometric polynomial \(g_\eta\) lies in \([0,1]\) pointwise and converges in \(L^1\) as the degrees grow (standard approximation identity). By selecting degrees large enough so that \(W|\langle(g_\eta-g)\sin t_j\rangle|\leq \eta k_j/4\) for all finitely many \(j\), (22) yields
\[
-(1+\eta)W\langle g_\eta\sin t_j\rangle
\geq (1+\eta)(1-\eta/4) k_j
\geq (1+\eta/2)k_j.
\tag{23}
\]
The last inequality holds for \(0<\eta\leq1\). This smooth control is feasible when the width \(W\) is enlarged by a factor \(1+\eta\). Taking \(\eta\downarrow0\) along successive intervals will give the exact asymptotic envelope (1), with a residual accumulated decay large enough for \(L^2\) even at equality.

## 5. Sufficiency including the boundary and countable lists

Here we give the full half-line potential construction. Enumerate the prescribed targets, let \(N_n=n\) for an infinite list and \(N_n=\min(n,m)\) for a finite list, and put \(\eta_n=1/n\). At stage \(n\), apply Section 4 to the first \(N_n\) frequencies to choose a fixed trigonometric polynomial
\[
0\leq g_n\leq1,\quad
-(1+\eta_n)W\langle g_n\sin t_j\rangle
\geq (1+\eta_n/2)k_j
\quad (1\leq j\leq N_n).
\tag{24}
\]
These choices depend on the target list but not on initial phases. Define
\[
A_n(t)=a+(1+\eta_n)W g_n(t).
\tag{25}
\]
Its range is contained in \([a,b+\eta_n W]\). In particular \(|A_n|\leq C_0\) for a finite constant \(C_0\) depending only on \(a,b\), not on \(n\).

We will use the feedback
\[
V(x)=V_0(x)+\frac{A_n(2\theta_1(x),\ldots,2\theta_{N_n}(x))}{x}
\tag{26}
\]
on the main part of stage \(n\), with \(V_0=0\) for the zero-collar regularity or \(V_0(x)=e^{-x^2}\) for the strictly positive regularity when \(a\geq0\). Both choices are smooth and even at zero; \(\int_0^\infty |V_0|<\infty\) and \(\sup_{x\geq1}x|V_0(x)|<\infty\). Before the first stage take \(V=V_0\). The first stage starts beyond \(x=1\), so the denominator in (26) never meets zero.

For each stage the Fourier polynomials \(A_n(t)\sin t_j\) for \(j\leq N_n\) have finitely many modes. Rational independence of the first \(N_n\) frequencies and (10)–(11), with the uniform bound
\[
C=C_0+\sup_{x\geq1}x|V_0(x)|
\]
on \(x|V(x)|\), give a finite constant \(D_n\), taken as the maximum of the constants in (11) across all those polynomials. Increase \(C_0\) if needed to bound also \(|a|,|b|\), which will be used in the transitions below. No uniform bound on \(D_n\), the Fourier degrees, or the reciprocals of the frequencies is assumed.

Choose a deterministic sequence of times \(T_n\), with \(T_1>2\), \(T_{n+1}>T_n+2\), and
\[
T_n\geq e^{n^2},\qquad D_n/T_n\leq2^{-n},\qquad T_n^{-1}\leq2^{-n}.
\tag{27}
\]
All the constants needed to choose \(T_n\) are determined by the prescribed finite controls and frequencies, not by the evolving phases. The stage construction remains valid for extremely rapid growth of these times.

On \([T_n+1,T_{n+1}]\), use the feedback (26). On the transition interval \([T_n,T_n+1]\), interpolate smoothly between the previous feedback and the new feedback through two short plateaus with coefficients \(a\) and \(b\), respectively. More explicitly, take smooth cutoff functions constant on neighborhoods of their endpoints; use an ordered finite partition of the unit interval to transition from the outgoing \(A_{n-1}(t_1,\ldots,t_{N_{n-1}})\) to the constant \(a\), then to the constant \(b\), then to the new \(A_n(t_1,\ldots,t_{N_n})\), with nonempty subintervals on which the constants are held exactly. Use convex interpolation of the two adjacent coefficients in each transition and take the outgoing coefficient zero at the first transition if \(V_0=0\) or \(V_0=e^{-x^2}\) has been the entire potential before \(T_1\). At this single initial transition the coefficient need not lie in the eventual envelope, but it stays between the minimum and maximum of \(0,a,b,a+(1+\eta_1)W\); the chosen \(C_0\) may accommodate this. At every later transition the coefficient lies in
\([a,b+W\eta_{n-1}]\). In the nonnegative case every coefficient, including at the first transition, is nonnegative. Each resulting potential is of the form \(V_0(x)+A(x,t)/x\) during the transition as well.

We justify the feedback construction rather than assuming the angles are given independently. Prescribe the initial angle \(\theta_j(0)\) for each target solution (one of the values representing the chosen boundary data, or separately chosen values as in Theorem 1). Start with the known potential on the interval before \(T_1\), and solve (8) for its first phase. Inductively suppose the potential is known up to \(T_n\), together with the previously active phases. If a new phase is introduced at stage \(n\), solve its scalar phase equation under the already constructed common potential on \([0,T_n]\) to obtain its deterministic initial value at \(T_n\). Now on \([T_n,T_{n+1}]\) solve the finite coupled system
\[
\theta_j'=k_j-\frac{V_0(x)+A(x,2\theta)/x}{k_j}\sin^2\theta_j,\qquad
1\leq j\leq N_n,
\tag{28}
\]
where \(A\) equals the transition interpolation just specified and then \(A_n\). This system has smooth bounded right-hand side with locally bounded derivatives in \((x,\theta)\) on the interval, periodic in each phase. For the finitely many active coordinates its absolute size is bounded by \(k_j+C/k_j\) on \(x\geq1\), so the unique solution exists through the whole finite interval (standard ODE continuation). Define \(V\) there from the same feedback. The phase values for old targets agree with their own scalar equations under the resulting potential by uniqueness. Because the transition coefficients agree with the outgoing and incoming smooth formulas on endpoint neighborhoods, old phase solutions and the potential paste smoothly; the newly added angle has no effect in the initial collar where the old formula is used. The stages have no finite accumulation point. Induction therefore gives a globally defined \(C^\infty\) real potential and the true Prüfer phases for each target on all \(x\geq0\), after solving its earlier segment on introduction. The amplitude \(R_j\) is obtained by integrating the second equation of (8), with positive initial amplitude; the resulting \(u_j=R_j\sin\theta_j\) is the corresponding nonzero solution of the second-order equation because (8) also gives \(u_j'=k_jR_j\cos\theta_j\). This last identity follows by differentiating \(R_j\sin\theta_j\); the two terms containing \(V\sin^2\theta_j\cos\theta_j/k_j\) cancel exactly.

The transition construction and (25) show that for large \(n\) the coefficient \(x(V-V_0)\) lies in \([a,b+\eta_{n-1}W]\) throughout stage \(n\), and it takes both \(a\) and \(b\) on the two transition plateaus. Since \(xV_0\to0\) and \(\eta_n\to0\), this proves the exact asymptotic envelope (3). It also proves global boundedness of \(V\). For the strictly positive option with \(a\geq0\), \(V_0>0\) and all coefficients are nonnegative, so \(V>0\) everywhere. Before the first transition the potential is exactly \(V_0\), yielding the stated zero collar or smooth even regularity at zero. 

It remains to prove square integrability simultaneously for every target, with particular care at equality. Fix \(j\). It is active on all stages \(n\geq j\) (or after its index in a finite list). For any interval \([A,B]\) contained in the main part \([T_n+1,T_{n+1}]\) and starting at \(A=T_n+1\), (11) applied to \(A_n(t)\sin t_j\) gives
\[
\int_A^B -\frac{A_n(2\theta(x))}{x}\sin(2\theta_j(x))\,dx
\geq (1+\eta_n/2)k_j\log(B/A)-2^{-n}.
\tag{29}
\]
Indeed the constant part \(a\) in (25) has zero mean against \(\sin t_j\), and (24) is exactly the lower estimate for the negative Haar mean; (27) bounds the uniform prefix error. The contribution from \(V_0\) over the whole half-line has absolute value at most \(\int |V_0|\), independent of the target. On every transition interval the absolute value of the corresponding \(\int V\sin\) term is at most \(C/T_n\) (including \(V_0\) in \(C\)); also its weighted logarithmic size is at most \(1/T_n\). Thus, when summing (29) across whole stages and one possibly partial stage, all the missing transition integrals, missing baseline \(\int dx/x\) over transitions, and missing additional \(\eta_n\int dx/x\) over transitions have a total bounded error, since \(\sum T_n^{-1}<\infty\). The Fourier integration errors \(\sum_{n\geq j}2^{-n}\) are also finite. All earlier stages for the fixed \(j\) lie in a finite interval and contribute only a fixed constant. Consequently for some \(C_j<\infty\) and all sufficiently large \(X\),
\[
\int_{T_j}^X -V(x)\sin(2\theta_j(x))\,dx
\geq k_j\log X +\frac{k_j}{2}\int_{T_j}^X\frac{\eta(x)}x\,dx-C_j,
\tag{30}
\]
where \(\eta(x)=1/n\) on the entire stage \([T_n,T_{n+1})\). The notation \(T_j\) refers to the stage at which the target with index \(j\) is introduced. Formula (30) continues to hold when \(X\) lies in a transition by the same absolute bound on a partial transition. This makes the estimate uniform in *all* large \(X\), not just the ends of stages.

By (27), for \(x\) in stage \(n\),
\[
\eta(x)=\frac1n\geq\frac1{\sqrt{\log x}}.
\]
Even if \(T_{n+1}/T_n\) is enormous, this lower bound holds on the whole stage. It follows that
\[
\int_{T_j}^X\frac{\eta(x)}x\,dx
\geq 2\sqrt{\log X}-2\sqrt{\log T_j}.
\tag{31}
\]
The amplitude equation (8), integrated using (30)–(31), therefore gives
\[
R_j(X)\leq C'_j X^{-1/2}\exp(-\tfrac12\sqrt{\log X})
\tag{32}
\]
for all sufficiently large \(X\). The positive coefficient \(1/2\) in the last exponent is independent of \(j\), although \(C'_j\) is not: the additional term in (30) divided by \(2k_j\) is one quarter of (31). Since \(\int^\infty X^{-1}e^{-\sqrt{\log X}}\,dX<\infty\) by the substitution \(s=\log X\), (32) implies \(u_j\in L^2(0,\infty)\) for every target. It also implies \(u'_j\in L^2\), using its exact expression in Prüfer variables; the equation then gives \(u''_j=(V-k_j^2)u_j\in L^2\). Thus the solution is in the usual half-line \(H^2\) operator domain with its prescribed boundary condition and is genuinely an eigenfunction. In the full-line even construction, even or odd extension across the origin is in \(H^2(\mathbb R)\) by the prescribed Neumann or Dirichlet condition, respectively, and solves the same equation with the smooth even potential. 

Every stage is finite-dimensional and all estimates are chosen before the stage begins. In particular the proof does not pass to the limit of a sequence of finite potentials or assume compactness of the corresponding eigenfunctions. The countable target result follows from the single recursively constructed potential, using the summability of the stage error for each fixed target. This completes the proof of Theorem 1.

## 6. Consequences: exact aggregate bound and comparison with the scalar theory

By Cauchy–Schwarz and independence,
\[
\mathcal H_m(\lambda)
\leq \left(\mathbb E\left|\sum_{j=1}^m\lambda_j e^{i\Theta_j}\right|^2\right)^{1/2}
=\left(\sum_{j=1}^m\lambda_j^2\right)^{1/2}.
\tag{33}
\]
With \(\lambda_j=k_j\) in (4), this gives
\[
\sum_{j=1}^m k_j^2\leq\frac W\pi\left(\sum_{j=1}^m k_j^2\right)^{1/2}.
\tag{34}
\]
For a countable list let \(m\to\infty\) monotonically to deduce (6). If \(m\geq2\), equality in (33) is impossible when two coefficients are nonzero: conditional on all phases except the first nonzero coefficient and with the other complex sum nonzero, rotation of that coefficient gives a nonconstant length. The remaining sum is nonzero with positive probability, since its second moment is the positive sum of the other squares. This proves strictness for a finite list with at least two targets.

For an infinite list, (34) gives \(\sum k_j^2<\infty\). The independently phased sums \(Z_m=\sum_{j=1}^m k_j e^{i\Theta_j}\) are Cauchy in \(L^2\) on the countable product probability space and therefore converge in \(L^2\) to \(Z\). Their expected lengths converge by the Lipschitz property of modulus, and \(\mathbb E|Z|^2=\sum k_j^2\). The tail sum \(Z-k_1e^{i\Theta_1}\) is independent of \(\Theta_1\) (it is an \(L^2\) limit of functions of the other phases) and has positive second moment when at least two \(k_j\) are nonzero. The same conditional argument shows that \(|Z|\) is not constant, hence
\(\mathbb E|Z|<(\sum k_j^2)^{1/2}\). Passing to the limit in the first inequality of (34), with \(\mathcal H_m(k)\) retained in place of its upper bound, proves strictness for the countable list as well.

For a single positive \(k\), \(\mathcal H_1(\lambda)=\lambda\) for \(\lambda\geq0\); the criterion is simply \(k\leq W/\pi\). By Theorem 1, including the equality case,
\[
\max\{E>0:\text{one eigenvalue }E \text{ realizable under (1)}\}
=(b-a)^2/\pi^2 \qquad (b>a).
\tag{35}
\]
This is consistent with the classical unsigned case \([a,b]=[-A,A]\), for which \(W=2A\), and recovers the earlier sharp signed bound \(4A^2/\pi^2\). We explicitly credit the classical scalar antecedents [1–4] even for possible variants formulated with an asymmetric differential coefficient envelope. The simultaneous support criterion and its countable sharp realization are the main claims, not priority for the scalar bound or its case-specific proof.

For \([a,b]=[0,B]\), (35) gives \(B^2/\pi^2\), and a smooth strictly positive potential realizes the endpoint. The same result holds for any nonnegative envelope with width \(W\), not its absolute maximum \(b\). An offset that is asymptotically a constant times \(1/x\) does not contribute to the logarithmic mean of the Prüfer amplitude, as seen in (17) and (29), so the width rather than the offset is the exact controlling parameter in the rationally independent setting.

The simple sufficient condition (7) follows either from (22) or directly from (4). In the first approach, take \(g=\sum_j p_j1_{\{\sin t_j<0\}}\), with \(p_j=\pi k_j/W\), for any finite sublist. This lies in \([0,1]\) if the coefficient sum is at most one, and independence gives \(-W\langle g\sin t_j\rangle=Wp_j/\pi=k_j\). Theorem 1 then covers finite or countable lists. In general this sufficient condition is not necessary. For instance for two phases, \(\mathcal H_2(\lambda)\) is strictly larger than \(\max(\lambda_1,\lambda_2)\) whenever both are positive, by conditional averaging and strictness of the norm along a nontrivial circle. For equal weights \(\mathcal H_2(1,1)=4/\pi\), since \(|e^{i\Theta_1}+e^{i\Theta_2}|=2|\cos((\Theta_1-\Theta_2)/2)|\). More generally \(\mathcal H_2\) is convex and exchange-symmetric, so for any weights with \(\lambda_1+\lambda_2=1\) its minimum occurs at \((1/2,1/2)\), where it equals \(2/\pi\). Hence any two \(k_j\) each less than \(2W/\pi^2\) satisfy (4), including rationally independent distinct wavenumbers close to \(2W/\pi^2\) from below. Their sum can exceed \(W/\pi\), since \(4/\pi^2>1/\pi\). This provides a concrete strict improvement over separate resonance allocation.

## 7. Asymptotic versus exact eventual envelope

The width overshoot in Section 5 tends to zero and is consistent with (1), but it is logically relevant at a critical point. We record two exact comparisons.

First, for a finite list assume (4) is strict for every \(\lambda\geq0\), \(\lambda\ne0\). Restricting to the compact simplex \(\sum_j\lambda_j=1\) and using continuity shows that for some \(\delta>0\) the scaled vector \((1+\delta)k\) also satisfies (4). Apply the control separation and Fejér approximation to that vector, choosing a trigonometric polynomial \(g_*\in[0,1]\) such that \(-W\langle g_*\sin t_j\rangle\geq(1+\delta/2) k_j\) for every \(j\). No width overshoot is then necessary: the feedback \((a+Wg_*(2\theta))/x\) on all sufficiently large \(x\) lies in \([a/x,b/x]\), and (11) gives \(R_j(X)\leq C_j X^{-(1+\delta/2)/2}\). Smoothly start the feedback from a zero-collar core as in Section 5. If exact limits \(a,b\) are wanted, insert arbitrarily sparse unit-length transitions through the constant coefficients \(a,b\); take start times with summable reciprocal sizes so that the bounded Fourier prefix errors and transition errors are summable, or use the stage construction with a fixed polynomial and appropriate times. The resulting potential lies in the literal eventual pointwise envelope with (3).

For a countable rationally independent list, the same conclusion holds if every finite sublist satisfies the strict support inequalities: select for each stage a smooth control with some positive fractional surplus \(\delta_n\), no width overshoot. Reduce \(\delta_n\) if necessary so \(0<\delta_n\leq1\), and choose each start time additionally larger than \(\exp(1/\delta_n^2)\). The weighted integrated surplus is then bounded below by \(\int dx/(x\sqrt{\log x})\) in exactly the manner of (31), and the same summable error proof applies. This demonstrates that lack of a uniform positive margin across increasing finite sublists causes no obstruction to this sufficient strict-interior assertion.

Second, at the single-energy endpoint \(k=W/\pi>0\), the exact eventual envelope \(a\leq xV(x)\leq b\) precludes an eigenfunction. In this case (17) with \(\varepsilon=0\) says
\[
-V(x)\sin(2\theta(x))
\leq x^{-1}\left[-a\sin(2\theta(x))+W(-\sin(2\theta(x)))_+\right].
\tag{36}
\]
The function in square brackets has mean \(W/\pi=k\). Its zero-mean part \(f(t)\) is continuous periodic and has a bounded \(C^1\) periodic primitive \(F\). Since \(t(x)=2\theta(x)\) satisfies \(t'=2k+O(1/x)\) at large \(x\), one has
\[
\int_A^B\frac{f(t(x))}{x}\,dx
=\frac1{2k}\left[\frac{F(t(x))}{x}\right]_A^B
+\frac1{2k}\int_A^B\frac{F(t(x))}{x^2}\,dx
-\frac1{2k}\int_A^B\frac{(t'(x)-2k)f(t(x))}{x}\,dx.
\tag{37}
\]
The right side is uniformly bounded as \(B\to\infty\) because \(F,f\) are bounded and the phase derivative error is \(O(1/x)\). Applying (36) gives
\(\int_A^B -V\sin(2\theta)\leq k\log B+O(1)\).
Equation (8) therefore implies \(R(B)\geq c B^{-1/2}\). This contradicts the necessary condition (13) for a square-integrable solution. Thus the critical scalar energy is allowed by the asymptotic envelope but excluded by the exact eventual inequality. This distinction explains why the vanishing overshoot in (23)–(26) is useful, not an artificial error in enforcing the desired tail. The general multiple-target boundary under an exact eventual envelope is not classified here.

## 8. Scope in relation to the positive-potential question

Soffer's 2024 review [10, §14.2, printed pp. 58–59] poses a positive spatially localized time-dependent potential question, then formulates the precise broader hypothesis that every fixed-time operator has no bound states. Theorem 1 shows why **positivity by itself**, with spatial decay only \(O(1/|x|)\), is not enough to infer that hypothesis: take \(a=0\), \(b>0\), a single \(k\leq b/\pi\), and extend the strictly positive smooth potential evenly to the line with odd or even initial data. This is a time-independent potential, bounded, strictly positive and decaying to zero. It has nonnegative quadratic form, no negative eigenvalues, and a positive \(L^2\) embedded eigenfunction. Thus \(e^{-ik^2t}u(x)\) is a stationary-in-modulus localized solution. The example is at the Coulomb spatial decay scale, not a compactly supported or short-range integrable potential. 

This is a qualification of a possible literal reading of positivity and spatial localization; it does not assert a resolution of the intended time-dependent short-range question or produce a dynamical localized state without an instantaneous eigenstate. The constructed example violates the explicit broader hypothesis about the absence of frozen bound states. The classical Kato absence theorem for \(o(1/|x|)\) tails (and the one-dimensional integrable-potential absence result) is unaffected. No claim is made for rationally dependent target frequencies, where (12) is no longer a full Haar law. The exact finite and countable convex criterion concerns rationally independent wavenumbers and fixed asymptotic coefficient width, not all long-range or periodic-background spectral constructions.

## References and source scope

[1] F. V. Atkinson and W. N. Everitt, *Bounds for the point spectrum for a Sturm–Liouville equation*, Proc. Royal Soc. Edinburgh A 80 (1978), 57–66. [Publisher abstract](https://www.cambridge.org/core/journals/proceedings-of-the-royal-society-of-edinburgh-section-a-mathematics/article/abs/bounds-for-the-point-spectrum-for-a-sturmliouville-equation/99D034DBA96633EBF937618A5EFCC653). Classical sharp signed point-spectrum bound; historical relation verified also through [4, Remark 1.3].

[2] S. Halvorsen, *Sharp bounds and \(L^p\)-stability for solutions of second-order linear ordinary differential equations*, Report No. 9/75, Matematisk Institutt, Trondheim (1975). Earlier realizations of strict subthreshold single eigenvalues, as specifically credited in [4, Remark 1.3].

[3] C. Remling, *The absolutely continuous spectrum of one-dimensional Schrödinger operators with decaying potentials*, Commun. Math. Phys. 193 (1998), 151–170. Signed sharp absolutely continuous region, credited in [4].

[4] W. Liu, *Sharp bound on the largest positive eigenvalue for one-dimensional Schrödinger operators*, actual full author version arXiv:1709.05611v2, 23 August 2018, https://arxiv.org/abs/1709.05611 . Direct Theorems 1.1–1.2, Remark 1.3 and equations (2)–(3) supply the exact signed scalar scope and standard Prüfer construction.

[5] A. Kiselev, Y. Last and B. Simon, *Modified Prüfer and EFGP transforms and the spectral analysis of one-dimensional Schrödinger operators*, Commun. Math. Phys. 194 (1998), 1–45. Earlier signed sum estimates and basic Prüfer lemmas. In [4, introduction] the bound for the signed envelope \(\limsup |xV|=A\) is quoted as \(\sum E_j\leq A^2\); our stronger rationally independent aggregate (6) and support region have additional hypotheses.

[6] S. N. Naboko, *Dense point spectra of Schrödinger and Dirac operators*, Theor. Math. Phys. 68 (1986), 646–653.

[7] B. Simon, *Some Schrödinger operators with dense point spectrum*, Proc. Amer. Math. Soc. 125 (1997), 203–208.

[8] A. Kiselev, *Imbedded singular continuous spectrum for Schrödinger operators*, J. Amer. Math. Soc. 18 (2005), 571–603. [Actual author PDF](https://services.math.duke.edu/~kiselev/scmod.pdf), introduction and finite-stage Prüfer feedback methods. No priority asserted for finite-stage feedback or multiple/dense embedded eigenvalue construction under looser decay.

[9] S. A. Denisov and A. Kiselev, *Spectral properties of Schrödinger operators with decaying potentials*, [actual author review PDF](https://sites.math.duke.edu/~kiselev/dec.pdf), §3. The discussion following Theorem 3.1 distinguishes Naboko's rational independence and Simon's arbitrary target momenta, for dense point-spectrum constructions with slower coefficient envelope. 

[10] A. Soffer, *A new paradigm for scattering theory of linear and nonlinear waves: review and open problem*, arXiv:2408.14269, https://arxiv.org/abs/2408.14269 , actual §14.2 printed pp. 58–59; the explicit no-frozen-bound-state hypothesis is preserved.

[11] K. Lyu and C. Yang, *On the Schrödinger operators with eigenvalues embedded into absolutely continuous spectrum*, Journal of Nonlinear Mathematical Physics 33 (2026), https://doi.org/10.1007/s44198-026-00409-6 . Actual publisher full text, Theorems 1.1–1.2 specify exact prescribed finite and countable embedded spectra with no other positive eigenvalues, under unoptimized $O(1/x)$ or arbitrary enlarging $h(x)/(1+x)$ bounds, respectively; equations (2.4)–(2.5), (3.7)–(3.8) give coupled phase feedback and smooth activation. The sharp fixed-width criterion is the distinct scope here.

Direct primary searches for nonnegative/signed embedded positive eigenvalue bounds, arbitrary simultaneous rationally independent momenta under a fixed Coulomb envelope, and convex spectral feasibility returned the existing signed scalar sharp bounds, general multiple embedded eigenvalue constructions including the exact-spectrum theorem [11], and the weaker signed sum criterion. No exact matching simultaneous convex support classification appeared in the inspected sources. Cached raw WRS (14,045 records), AIRR (5,212 records) broad embedded-eigenvalue/positive-eigenvalue and sign-definite/Prüfer/rational-independence/simultaneous aliases returned no exact matching record. The fresh recursively enumerated own repository tree at f3996246 returned no matching Atkinson–Everitt, Kiselev–Last–Simon, Liu embedded-eigenvalue feasibility or simultaneous embedded-spectrum aliases. Two independent cold mathematical reconstructions checked the uniform weighted oscillatory estimate, square-integrable amplitude lower bound, exact convex support separation, finite Fejér surplus, smooth stage activation and summable errors, countable boundary realization, strict aggregate bound and scalar exact-envelope exclusion. Final live registry scan (WRS 14,045 records; AIRR 5,298 records) returned no matching exact coefficient-envelope feasibility theorem under the expanded title, abstract and author alias check.
