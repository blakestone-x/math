# A positive time-dependent Schrödinger potential with no instantaneous bound states and a persistently localized solution: an all-dimensional Coulomb-tail counterexample

## Abstract

Soffer's 2024 quantum ping-pong question asks whether a bounded nonnegative spatially localized interaction, with no bound states for any frozen Hamiltonian, can support a localized Schrödinger solution. In every dimension we construct a smooth positive time-dependent potential with uniform spatial decay \(O(\langle x\rangle^{-1})\), whose frozen-time potentials are rapidly decaying and whose frozen Hamiltonians have empty point spectrum, but whose true time-dependent evolution has a normalized solution asymptotic in weighted Sobolev spaces to a stationary-modulus localized state. The construction works with an arbitrarily prescribed finite order of spatial moments; the potential can be chosen monotone increasing in time and all its space and time derivatives bounded. An alternative has nonnegative potentials compactly supported in space at every finite time. The mechanism is a nonnegative oscillatory Coulomb-rate *limiting* potential bearing a positive embedded eigenfunction, together with expanding smooth cutoffs and an exact backward Cook limit. No frozen Hamiltonian equals that limiting operator. We give the radial embedded-state construction and the weighted propagator estimates explicitly in all dimensions. The example answers the no-frozen-bound-state question negatively in the uniformly Coulomb-decaying class and also yields uniformly localized interaction \(V(t)\psi(t)\) in arbitrarily prescribed weighted \(L^2\) spaces. It deliberately does not claim a counterexample with uniform spatial potential decay \(o(1/|x|)\), a fixed compact spatial support, or the stronger uniform short-range potential class.

## 1. Precise statement and relation to the source

We consider the nonautonomous equation
\[
i\partial_t\psi(t,x)=H(t)\psi(t,x),\qquad
H(t)=-\Delta+V(t,x)
\tag{1}
\]
on \(L^2(\mathbb R^d)\), \(t\geq0\), with the common operator domain \(H^2(\mathbb R^d)\). A frozen bound state here means **any nonzero \(L^2\) eigenfunction**, including one at a positive embedded eigenvalue. This is the stronger instantaneous absence requirement.

The actual source is A. Soffer, *A new paradigm for scattering theory of linear and nonlinear waves: review and open problem*, arXiv:2408.14269, §14.2, printed pp. 58–59 [1]. It first asks whether positive, bounded, regular, spatially localized potentials can have bound states, and then explicitly states the broader question under the assumption that each \(-\Delta+V(x,t)\) has no bound states. His ICERM 2024 slides [2], “Quantum Ping-Pong” on the open-problem slide, likewise ask about bounded, nonnegative, spatially localized interactions and localized solutions without specifying a numerical spatial decay exponent in that statement. Elsewhere in the review, §9, Assumption 9.1 (9.20) formulates a localized *interaction* through a uniform weighted norm of its action on the solution, whereas Example 9.1 gives a typical one-dimensional potential satisfying a stronger uniform weighted pointwise bound with exponent \(>1\). These conditions must be distinguished. We state exactly which one we attain below.

Let \(M\geq2\) be an integer. On functions of \(x\in\mathbb R^d\) define the weighted Sobolev space
\[
\Sigma^M=\{f:x^\alpha\partial^\beta f\in L^2
\text{ for all multi-indices }|\alpha|+|\beta|\leq M\},
\quad
\|f\|_{\Sigma^M}=\sum_{|\alpha|+|\beta|\leq M}
\|x^\alpha\partial^\beta f\|_2 .
\tag{2}
\]
In particular its norm controls \(H^M\) and \(\|\langle x\rangle^M f\|_2\). The weights are genuine spatial moments, not a moving localization window.

**Theorem 1.** For every dimension \(d\geq1\), every \(E>0\), and every integer \(M\geq2\), there exist a smooth, radial, strictly positive, time-dependent real potential \(V(t,x)\), a normalized state \(u\in\Sigma^M\), and a normalized solution \(\psi(t)\) of (1) with the following properties.

1. The potential is bounded, all its derivatives in \(x,t\) of every fixed finite order are bounded uniformly on \([0,\infty)\times\mathbb R^d\), and
   \[
   0<V(t,x)\leq C\langle x\rangle^{-1},\qquad \partial_tV(t,x)\geq0.
   \tag{3}
   \]
   For every fixed finite \(t\), \(V(t,\cdot)\) and its spatial derivatives decay rapidly at infinity.
2. Every frozen operator \(H(t)\) has empty point spectrum, and its essential spectrum is \([0,\infty)\).
3. The solution is strongly localized and satisfies for some \(c,C'>0\),
   \[
   \|\psi(t)-e^{-iEt}u\|_{\Sigma^M}\leq C'e^{-ct}\quad(t\geq0).
   \tag{4}
   \]
   In particular \(\sup_{t\geq0}\|\langle x\rangle^M\psi(t)\|_2<\infty\), and
   \[
   \sup_{t\geq0}\int_{|x|>L}|\psi(t,x)|^2\,dx=O(L^{-2M}).
   \tag{5}
   \]
4. For every real \(\sigma\leq M+1\),
   \[
   \sup_{t\geq0}\|\langle x\rangle^\sigma V(t)\psi(t)\|_2<\infty.
   \tag{6}
   \]
   The solution is therefore localized even in the weighted-interaction sense, with an arbitrarily prescribed finite weight exponent by selecting \(M\) sufficiently large.

The same conclusions hold with the alternative regularity condition that \(V(t,x)\geq0\) is compactly supported in space for every finite \(t\), instead of strict positivity in item 1. Its support is not required to lie in one time-independent compact set. In both versions \(H(t)\) converges in norm resolvent to a nonnegative limiting operator \(H_\infty\) with \(H_\infty u=Eu\), where \(E>0\) is embedded in its essential spectrum. The limit is reached only at \(t=\infty\); no \(H(t)\) has such an eigenfunction.

The construction has uniform spatial potential decay exactly at the Coulomb scale. It is not a counterexample to a version imposing uniform \(o(1/|x|)\), uniform \(\langle x\rangle^{-1-\varepsilon}\), uniform bounded support, or a fixed short-range potential envelope. The ability to choose arbitrarily high finite moments in (4)–(6) does not change this potential-decay limitation. We return to this distinction after the proof.

## 2. Positive embedded eigenfunctions of a radial limiting operator

We require a positive smooth limiting coefficient with a prescribed positive eigenenergy and sufficiently localized eigenfunction. Classical oscillatory \(O(1/r)\) potentials can have positive embedded eigenvalues, beginning with the von Neumann–Wigner mechanism. The sharp signed one-dimensional point-spectrum bound and standard Prüfer-feedback methods are classical [3–6]. We give an elementary radial specialization with a positive offset and adjustable polynomial eigenfunction decay, rather than claim priority for all embedded-eigenvalue constructions. The related simultaneous signed-envelope classification [7] is separately credited; the present radial construction can be verified without importing that theorem.

Fix \(k=\sqrt E>0\), two constants \(a,A>0\) (the modulation amplitude \(A\) will be chosen large), and put \(v_*=E/2>0\). Write \(r=|x|\). On a collar of the origin take \(V_\infty(r)=v_*\). The regular radial solution of
\[
-\phi''(r)-\frac{d-1}{r}\phi'(r)+v_*\phi(r)=E\phi(r)
\tag{7}
\]
with \(\phi(0)=1,\phi'(0)=0\) is smooth and even at zero. For example it is given by the convergent even power series with coefficients \(c_0=1\) and
\[
c_{m+1}=-\frac{(E-v_*)c_m}{2(m+1)(2(m+1)+d-2)},\qquad m\geq0.
\]
All denominators are positive for \(d\geq1\), and the series converges everywhere by the ratio test. Thus the radial function is smooth in Cartesian coordinates on the origin collar. For \(d=1\) we take its even extension, and (7) has the same interpretation.

Set
\[
w(r)=r^{(d-1)/2}\phi(r),\qquad
c_d=\frac{(d-1)(d-3)}4.
\]
For \(r>0\) the radial equation becomes
\[
-w''(r)+\left(V_\infty(r)+\frac{c_d}{r^2}\right)w(r)=k^2w(r).
\tag{8}
\]
Choose \(r_0>1\) and use the solution of (7) up to \(r_0\). The two values \(w(r_0),w'(r_0)\) cannot both vanish, by the uniqueness of the nonsingular ODE at \(r_0\). Thus we may initialize real Prüfer variables \(R(r_0)>0,\theta(r_0)\) by
\[
w=R\sin\theta,\qquad w'=kR\cos\theta .
\tag{9}
\]

Let \(\zeta(r)\) be a smooth nondecreasing cutoff on \([r_0,\infty)\), zero on a collar of \(r_0\) and one for \(r\geq r_0+1\). Define the limiting actual potential on \(r\geq r_0\) by
\[
V_\infty(r)=(1-\zeta(r))v_*+
\frac{\zeta(r)}r\left[a+A(1-\sin(2\theta(r)))\right].
\tag{10}
\]
The potential is implicit only in a scalar initial-value ODE, not in a spectral existence assumption. Specifically solve
\[
\theta'=k-\frac{V_\infty(r)+c_d/r^2}{k}\sin^2\theta
\tag{11}
\]
with (10) inserted into its right side. On \(r\geq r_0\) this right side is smooth and bounded in absolute value by a constant depending on \(d,E,r_0,a,A\), uniformly in \(\theta\). Standard scalar ODE existence, uniqueness and continuation give a global smooth real phase. Next solve
\[
(\log R)'=\frac{V_\infty(r)+c_d/r^2}{2k}\sin(2\theta)
\tag{12}
\]
by direct integration. These are exactly the standard Prüfer equations for (8): differentiating \(R\sin\theta\) yields \(kR\cos\theta\) using (11)–(12), and differentiating the latter gives \((V_\infty+c_d/r^2-k^2)R\sin\theta\). Hence they reconstruct the real solution \(w\) of (8), with the original initial values at \(r_0\). On the collar where \(\zeta=0\), the reconstructed function agrees with the already prescribed regular radial core by ordinary uniqueness. Therefore taking (10) outside and \(v_*\) inside defines a smooth positive \(V_\infty(x)\) on the whole space, and \(\phi(r)=r^{-(d-1)/2}w(r)\) reconstructs a globally smooth solution including the origin.

For \(r\geq r_0+1\), (10) is simply
\[
V_\infty(r)=\frac{a+A-A\sin(2\theta(r))}{r},\quad
\frac ar\leq V_\infty(r)\leq\frac{a+2A}{r}.
\tag{13}
\]
In particular \(\theta'=k+O(1/r)\). We show that the amplitude has any desired polynomial decay order by choosing \(A\). If \(f\) is a continuous \(2\pi\)-periodic function of mean zero, let \(F\) be its bounded periodic primitive. With \(s(r)=2\theta(r)\) and \(s'=2k+O(1/r)\), integration by parts gives
\[
\begin{aligned}
\int_B^L \frac{f(s(r))}{r}\,dr
={}&\frac1{2k}\left[\frac{F(s(r))}{r}\right]_B^L
+\frac1{2k}\int_B^L\frac{F(s(r))}{r^2}\,dr\\
&-\frac1{2k}\int_B^L\frac{(s'(r)-2k)f(s(r))}{r}\,dr.
\end{aligned}
\tag{14}
\]
This is uniformly bounded as \(L\to\infty\), and converges for each fixed sufficiently large \(B\). Apply (14) first to \(f(s)=\sin s\) and then \(f(s)=\sin^2s-\frac12\). The contribution from the centrifugal coefficient \(c_d/r^2\) in (12) is absolutely integrable. Consequently
\[
\begin{aligned}
\log R(r)&=\text{constant}
 +\frac{a+A}{2k}\int_B^r\frac{\sin(2\theta(s))}{s}\,ds
 -\frac A{2k}\int_B^r\frac{\sin^2(2\theta(s))}{s}\,ds+O(1)\\
&=-\frac A{4k}\log r+O(1).
\end{aligned}
\tag{15}
\]
In fact the bounded term converges, though this refinement is not needed. Set
\[
p=\frac A{4k}.
\]
Equations (9) and (15) give \(w,w'=O(r^{-p})\). For every finite \(m\), all derivatives of \(\theta\) of order at least one are bounded on \(r\geq r_0+1\): (11) has bounded right side there, and successively differentiating it expresses each higher derivative as a sum of products of bounded earlier derivatives and bounded partial derivatives of the smooth function of \(r,\theta\) on its right side. From (13) it follows that \(V_\infty^{(m)}(r)=O(1/r)\) for every \(m\); each differentiation still leaves a factor \(1/r\) or faster decay, multiplied by bounded derivatives of the phase. In particular all these coefficient derivatives are globally bounded, also through the smooth finite transition. Differentiating (8) inductively, using bounded coefficient derivatives and the estimates for \(w,w'\), next gives
\[
w^{(m)}(r)=O(r^{-p})
\]
for every fixed \(m\). Thus ordinary radial derivatives of \(\phi(r)=r^{-(d-1)/2}w(r)\), and by the radial chain rule all Cartesian derivatives on the exterior \(r\geq1\), satisfy
\[
|\partial^\beta \phi(x)|\leq C_\beta r^{-(d-1)/2-p}.
\tag{16}
\]
Likewise the Cartesian derivatives of \(V_\infty(x)\) satisfy
\[
|\partial^\beta V_\infty(x)|\leq C_\beta\langle x\rangle^{-1}
\tag{17}
\]
on the whole space: the radial chain rule introduces only bounded direction factors and nonpositive powers of \(r\) outside the origin, while the interior is smooth with constant potential near zero.

Choose \(A\) so large that \(p>M+1/2\), for example \(A=4k(M+2)\). Squaring (16) and using the radial volume element gives
\[
\int_{|x|\geq1} |x|^{2M}|\partial^\beta\phi(x)|^2\,dx
\leq C_\beta\int_1^\infty r^{2M-2p}\,dr<\infty
\tag{18}
\]
for every fixed derivative order. All corresponding integrals on bounded sets are finite by smoothness. In particular \(\phi\) is a nonzero \(H^2\) eigenfunction with arbitrarily prescribed finite spatial moments. Normalize it in \(L^2\) to obtain \(u\).

We have proved directly:
\[
H_\infty u=Eu,\qquad H_\infty=-\Delta+V_\infty,\qquad
0<V_\infty(x)\leq C\langle x\rangle^{-1},\qquad u\in\Sigma^M.
\tag{19}
\]
Since \(V_\infty\) is bounded real and nonnegative, \(H_\infty\) is selfadjoint on \(H^2\) and nonnegative. Since it tends to zero at spatial infinity, its essential spectrum is \([0,\infty)\). The latter follows by relative compactness of multiplication by \(V_\infty\) composed with \((-\Delta+1)^{-1}\): truncate the coefficient in a large ball, use compactness of the local \(H^2\)-to-\(L^2\) embedding, and approximate in norm because the omitted supremum tends to zero. Thus \(E>0\) truly is embedded. The nonnegative actual potential has an oscillatory tail exploiting positive-energy resonance, not a negative binding well.

## 3. Smooth expanding cutoffs and instantaneous spectral absence

For a constant \(c>0\) to be specified, define a radial cutoff scale
\[
L(t)=e^{ct},\qquad t\geq0.
\]
There are two choices of cutoff. For the strictly positive version take
\[
\chi_L(x)=e^{-|x|^2/L^2};
\]
for the compact-support alternative take \(\chi_L(x)=\chi(|x|/L)\), where \(\chi\in C^\infty([0,\infty))\) is nonincreasing, lies in \([0,1]\), equals one near zero and vanishes for \(r\geq2\). In this second case \(\chi(|x|)\) is smooth on \(\mathbb R^d\) because it is constant on a collar of zero. In both cases put
\[
V(t,x)=\chi_{L(t)}(x)V_\infty(x).
\tag{20}
\]
The Gaussian cutoff is strictly positive; the other is nonnegative and compactly supported for every finite \(t\). Both are monotone increasing in \(t\) for every \(x\) since \(L\) increases and the cutoff profile is nonincreasing. Therefore \(V\) satisfies (3) and the stated positivity or support properties. It is smooth in \(x,t\). All spatial derivatives are bounded uniformly in \(t\): a derivative of the scaled cutoff carries a factor \(L^{-|\beta|}\) times a fixed bounded derivative of its original smooth function on \(\mathbb R^d\), and \(L\geq1\), while the derivatives of \(V_\infty\) are bounded. All mixed time and space derivatives are likewise bounded. Indeed differentiation in \(t\) of a scaled function of \(x/L(t)\) applies the operator \(-c y\cdot\nabla_y\) to its profile with \(y=x/L(t)\); iterated derivatives are finite sums of bounded polynomial-times-Gaussian functions in the first version, or of smooth compactly supported derivatives in the second version. Fixed spatial differentiation introduces at most the bounded factors \(L^{-q}\), and fixed powers of \(c\) do not depend on time. The product with \(V_\infty\) therefore has the claimed derivative bounds.

For every integer \(m\geq0\) we have the crucial uniform estimate
\[
\|V(t)-V_\infty\|_{W^{m,\infty}}\leq C_m L(t)^{-1}.
\tag{21}
\]
To verify it, consider first the undifferentiated cutoff difference multiplied by any derivative of \(V_\infty\); the latter is bounded by \(C_\beta/(1+|x|)\) by (17). In the Gaussian case, for \(r\leq L\), \(1-\chi_L\leq r^2/L^2\), so the product is bounded by \(C_\beta L^{-1}\) since \(r^2/(1+r)\leq r\leq L\); for \(r>L\), use \(1-\chi_L\leq1\) and \(1+r\geq L\). In the compact-support case the cutoff difference vanishes on \(|x|\leq c_0 L\) for a fixed \(c_0>0\), and the same bound follows in its complement. Every derivative term in which a positive-order derivative hits the cutoff is bounded by \(C L^{-|\gamma|}\leq C/L\) for \(|\gamma|\geq1\), times a bounded derivative of \(V_\infty\). Summing the Leibniz terms proves (21). The constants in the uniform spatial derivative estimates and (21) are independent of the temporal growth constant \(c\), since these are estimates valid for every scale \(L\geq1\).

The operators \(H(t)\) are selfadjoint on \(H^2\), nonnegative, and have essential spectrum \([0,\infty)\) by the same relative-compactness argument as for \(H_\infty\). Their point spectra are empty. Negative eigenvalues are excluded by the nonnegative form, and a zero-energy eigenfunction would obey
\[
0=\|\nabla f\|_2^2+\int V(t,x)|f(x)|^2\,dx,
\]
so it would be constant almost everywhere and hence zero in \(L^2(\mathbb R^d)\).

We give the direct positive-energy absence argument in each dimension, to ensure that “no bound states” includes embedded ones. Fix a finite time and a positive \(k_0^2\). Its radial potential \(V(t,r)\) decays faster than any power (or is compactly supported). In \(d=1\) it suffices to restrict any candidate eigenfunction to the positive half-line, where the potential is integrable at infinity. A nonzero real component of the solution cannot vanish identically there by ODE uniqueness. In \(d\geq2\), expand an \(L^2\) candidate eigenfunction into spherical harmonics. Since the potential is radial, each corresponding radial coefficient solves the same radial equation with the angular-momentum term \(\ell(\ell+d-2)/r^2\): this follows by projecting the elliptic equation (the eigenfunction is \(H^2\), and smooth by local elliptic regularity with smooth potential) onto a spherical harmonic. At least one angular coefficient is nonzero, and its radial function lies in \(L^2((0,\infty),r^{d-1}dr)\) by Parseval and Tonelli. After multiplication by \(r^{(d-1)/2}\), it gives a nonzero \(L^2(dr)\) solution of
\[
-w''(r)+Q_\ell(r)w(r)=k_0^2w(r),\qquad
Q_\ell(r)=V(t,r)+\frac{c_d+\ell(\ell+d-2)}{r^2}.
\tag{22}
\]
On the exterior half-line \(Q_\ell\) is in \(L^1\) and tends to zero. If the coefficient is complex, take a nonzero real or imaginary component, which solves the real equation and is still square integrable; it is nonzero outside every large ball unless identically zero by ODE uniqueness. The same exterior analysis applies in \(d=1\) with \(Q_\ell=V(t,r)\). Its modified Prüfer radius and phase obey
\[
(\log R)'=\frac{Q_\ell}{2k_0}\sin 2\theta,\qquad
\theta'=k_0-\frac{Q_\ell}{k_0}\sin^2\theta.
\]
Integrability of \(Q_\ell\) implies \(\log R\) converges to a finite real value, so \(R\) tends to a strictly positive finite limit. The phase derivative tends to \(k_0>0\), and \(\int^\infty \sin^2\theta(r)\,dr=\infty\) by a change of variable on the tail where \(k_0/2\leq\theta'\leq3k_0/2\). Thus \(w=R\sin\theta\notin L^2\), a contradiction. This establishes empty point spectrum for every frozen operator, in both versions, without excluding only negative eigenvalues. An arbitrary angular momentum causes no difficulty because its centrifugal term is integrable on the exterior.

Finally (21) at \(m=0\) implies norm-resolvent convergence to \(H_\infty\) as \(t\to\infty\). For example the second resolvent identity at \(z=i\) gives
\[
\|(H(t)-i)^{-1}-(H_\infty-i)^{-1}\|
\leq \|V(t)-V_\infty\|_\infty.
\]
The limit has the embedded eigenstate from (19), but no finite-time operator does. Norm-resolvent convergence is compatible with the creation of point spectrum embedded in essential spectrum at the limiting operator; there is no eigenvalue continuity issue requiring a finite-time eigenstate.

## 4. Weighted propagator estimates

We prove the specific propagation estimate required for the backward asymptotic state, rather than assuming uniform localization a priori. Let \(U(t,s)\) denote the unitary propagator of (1) on \(L^2\) for finite \(t,s\geq0\). Its existence follows from the standard interaction-picture Dyson integral equation for a bounded, strongly continuous, selfadjoint perturbation \(V(t)\) of the fixed free generator. In particular \(U(t,s)U(s,r)=U(t,r)\) and \(U(t,s)^*=U(s,t)\); equivalently one can obtain it by Picard iteration of the free Duhamel equation and use the selfadjointness of the bounded multiplication perturbation to verify norm preservation. The smooth bounded derivatives here also give strong evolution on the common \(H^2\) domain.

For the higher weighted estimates, the space \(\Sigma^M\) in (2) is a Banach space with the indicated sum norm: Cauchy sequences in every component converge in \(L^2\) and the weighted weak derivatives of the common \(L^2\) limit are identified by distribution testing. Schwartz functions are dense, by spatial truncation and smoothing (the derivatives of the cutoff are bounded powers of its inverse scale and the compactly supported approximations converge in each defining weighted norm). The free group \(S(s)=e^{is\Delta}\) satisfies, on Schwartz functions and then by density,
\[
\partial_j S(s)=S(s)\partial_j,\qquad
x_j S(s)=S(s)(x_j-2is\partial_j).
\tag{23}
\]
For the second identity one may differentiate the Fourier multiplier \(e^{-is|\xi|^2}\). Iterating (23) and moving derivatives across weights using \([\partial_j,x_k]=\delta_{jk}\), every expression \(x^\alpha\partial^\beta S(s) f\) with total order at most \(M\) becomes \(S(s)\) applied to a finite linear combination of \(x^\gamma\partial^\delta f\) of total order at most \(M\), with coefficients polynomial in \(s\), the zero-order-in-\(s\) contribution being the original \(x^\alpha\partial^\beta f\). Unitarity therefore gives
\[
\|S(s)f\|_{\Sigma^M}\leq P_M(|s|)\|f\|_{\Sigma^M}
\leq e^{b_M|s|}\|f\|_{\Sigma^M}
\tag{24}
\]
for a fixed polynomial \(P_M\) with nonnegative coefficients and \(P_M(0)=1\), and a finite constant \(b_M\). The final inequality holds since \(\log P_M(r)/r\) is bounded for \(r>0\), by its finite limit at zero and logarithmic growth at infinity. The free group is strongly continuous in this norm, first on Schwartz functions by (23), then on \(\Sigma^M\) by density and the local uniform bound.

Multiplication by any \(f\in W^{M,\infty}\) is bounded on \(\Sigma^M\), with
\[
\|fg\|_{\Sigma^M}\leq C_M\|f\|_{W^{M,\infty}}\|g\|_{\Sigma^M}.
\tag{25}
\]
This follows from the Leibniz formula for each \(x^\alpha\partial^\beta(fg)\): every term has a bounded derivative of \(f\) times a weighted derivative of \(g\) of total order at most \(M\). By Section 3 the multiplication operators \(V(t)\) are uniformly bounded on this Banach space, with bound independent of \(c\), and strongly continuous in \(t\) (the derivatives vary continuously pointwise and are uniformly bounded, yielding continuity on each weighted \(L^2\) term by dominated convergence). Thus the free Duhamel equation can also be iterated on \(\Sigma^M\). It yields a propagator there equal to the restriction of the \(L^2\) propagator by uniqueness of the \(L^2\) integral equation. For \(t\geq s\),
\[
\|U(t,s)g\|_{\Sigma^M}
\leq e^{b_M(t-s)}\|g\|_{\Sigma^M}
+K_M\int_s^t e^{b_M(t-r)}\|U(r,s)g\|_{\Sigma^M}\,dr.
\]
After multiplication by \(e^{-b_M(t-s)}\), Gronwall's inequality gives
\[
\|U(t,s)\|_{\Sigma^M\to\Sigma^M}\leq e^{B_M|t-s|},
\qquad B_M=b_M+K_M,
\tag{26}
\]
and the same argument for the backward integral equation proves the estimate for \(t\leq s\). Importantly \(B_M\) depends on the static profile, dimension and weight order but not on the growth rate \(c\): the spatial multiplier bound for all \(L\geq1\) is independent of \(c\). This permits the choice of cutoff growth in the next section without a circular estimate.

## 5. An exact backward asymptotic-state construction

Let \(w(t)=e^{-iEt}u\), with \(u\) from (19). It is an exact normalized solution of the limiting **autonomous** equation, not of the time-dependent equation. Its time-dependent defect is
\[
(H(t)-E)w(t)=(V(t)-V_\infty)w(t).
\tag{27}
\]
Combining (21) at \(m=M\) with (25) yields
\[
\|(V(t)-V_\infty)w(t)\|_{\Sigma^M}\leq D_M e^{-ct},
\tag{28}
\]
with a finite \(D_M\). Choose \(c>B_M+1\). This is possible because (26) is uniform in the yet unspecified cutoff growth rate.

For \(T\geq t\geq0\), the usual variation-of-constants identity is
\[
U(t,T)w(T)-w(t)
=i\int_t^T U(t,s)(V(s)-V_\infty)w(s)\,ds .
\tag{29}
\]
For clarity its sign and exactness follow by differentiating \(U(t,s)w(s)\) in \(s\): \(\partial_s U(t,s)=iU(t,s)H(s)\) on the common domain and \(w'=-iEw\), giving \(iU(t,s)(H(s)-E)w(s)\). The right side is integrable in \(L^2\). It is also a Bochner integral in \(\Sigma^M\) by the estimates above and strong continuity there, and the identity in \(\Sigma^M\) follows since all its terms are in that space and it is already an equality in \(L^2\).

Equations (26) and (28) bound the integrand's norm by \(D_M e^{B_M(s-t)}e^{-cs}\). This is integrable for \(s\geq t\), because \(c>B_M\). Thus the exact limit
\[
\psi(t):=\lim_{T\to\infty}U(t,T)e^{-iET}u
=w(t)+i\int_t^\infty U(t,s)(V(s)-V_\infty)w(s)\,ds
\tag{30}
\]
exists in \(\Sigma^M\) for every \(t\geq0\), and has the bound
\[
\|\psi(t)-w(t)\|_{\Sigma^M}
\leq D_M\int_t^\infty e^{B_M(s-t)-cs}\,ds
=\frac{D_M}{c-B_M}e^{-ct}.
\tag{31}
\]
Unitarity gives \(\|U(t,T)w(T)\|_2=1\) for all \(T\), so the strong limit has norm one. For any finite \(t,s\), the propagator composition law and continuity give
\(U(t,s)\psi(s)=\psi(t)\), upon taking the same \(T\to\infty\) with \(T\geq t,s\). Thus \(\psi(t)\) is a genuine solution of the nonautonomous problem with initial datum \(\psi(0)\), not a sequence of independently chosen near-eigenstates or an approximate orbit. Since \(M\geq2\), it is in the strong \(H^2\) domain; the integral evolution then yields the time derivative in \(L^2\) and solves (1).

Equation (31) proves (4) and the uniform \(\Sigma^M\) bound. Since \(\|\langle x\rangle^M f\|_2\) is controlled by (2), Chebyshev's inequality proves (5). The uniform potential bound from (3) implies
\[
\|\langle x\rangle^\sigma V(t)\psi(t)\|_2
\leq C\|\langle x\rangle^{\sigma-1}\psi(t)\|_2,
\]
and the right side is uniformly bounded for \(\sigma\leq M+1\), giving (6). The estimates hold starting from \(t=0\); there is no sequence of exceptional times or expanding localization window for the state. This completes the proof of Theorem 1.

In particular the solution cannot scatter to a free \(L^2\) evolution in the usual strong time-asymptotic sense. Every free \(L^2\) state has local \(L^2\) norm tending to zero as \(t\to\infty\): this follows first for Schwartz data from the free dispersive estimate and then for all \(L^2\) data by density and unitarity. In contrast, for a ball with positive \(u\)-mass, (31) implies the local mass of \(\psi(t)\) tends to that positive value. Its asymptotic bound-like spatial profile is therefore not a free scattering state hidden by a slowly moving cutoff.

## 6. Exact scope of the counterexample

There are three different questions that should not be conflated.

First, if one only asks whether a nonnegative, bounded, regular, spatially decaying static potential can have any positive \(L^2\) state, then at the Coulomb tail scale it can: Section 2 gives the explicit radial example. This is part of the classical embedded-eigenvalue phenomenon. The absence of *negative* binding energies of a nonnegative potential does not imply absence of *embedded* point spectrum.

Second, Soffer's broader §14.2 question explicitly assumes that **every** frozen operator has no bound states. Theorem 1 meets that stronger hypothesis and provides a persistently localized time-dependent solution under a uniform Coulomb decay envelope for the actual potential. Each frozen operator, even in the strictly positive Gaussian version, is an entirely short-range nonnegative Schrödinger operator with no point spectrum at any energy. The limiting operator with a positive embedded eigenstate is never attained at a finite time. The backward limit (30) is a true dynamical solution. The mechanism is not just an instantaneous embedded eigenstate at a fixed time or an attractive eigenstate transported through space.

Third, if “localized potential” is intended to mean a **uniform in time short-range pointwise potential bound** such as \(\sup_{t,x}\langle x\rangle^{1+\varepsilon}|V(t,x)|<\infty\), the theorem does not meet that condition. In fact for our \(V(t)\),
\[
\sup_{t\geq0} V(t,x)=V_\infty(x)\geq a/|x|
\quad\text{for all sufficiently large }|x|
\]
by (13) and monotonically expanding cutoffs. Thus the faster uniform envelope is genuinely absent, not a missing estimate. Soffer's Example 9.1 in [1] gives typical stronger potential assumptions with exponent \(>1\); the counterexample does not refute a question restricted to those pointwise assumptions. What it does establish is the more general failure under bounded nonnegative potentials and uniform Coulomb spatial localization, even with the product-weighted interaction bound (6) of arbitrarily high finite prescribed order and every frozen potential rapidly decaying. In particular it meets the corresponding weighted-interaction condition itself (cf. [1, Assumption 9.1, Eq. (9.20)]), not its stronger pointwise sufficient examples. The explicit question paragraph §14.2 and the ICERM slide [2] do not give a numerical decay exponent, so the present theorem is a precise negative answer in a substantial long-range class, not an unqualified answer for all intended local-potential regimes.

A nearby antecedent is Gutiérrez-Altamirano, Contreras-Astorga and Raya [8], who construct freezable bound states in the continuum via point and SUSY transformations; their actual finite freezing time leaves a stationary potential with a BIC, unlike our empty frozen point spectra at every finite time. Stewart–Soffer [9] establish a weakly bound/dispersion decomposition and localized energy for general faster-decaying one-dimensional time-dependent potentials; that is a different localization theorem, not the positive no-frozen-state construction here.

The proof uses neither a time-periodic drive nor finite-dimensional Floquet truncation; our potential is monotone increasing in time and converges in norm to a limiting coefficient. A version requiring time periodicity, one fixed compact spatial support, or a uniform short-range envelope remains outside this argument. Nor does the construction assert robustness under arbitrary changes of the coefficient, as positive embedded eigenvalues are inherently delicate.

## References and verification scope

[1] A. Soffer, *A new paradigm for scattering theory of linear and nonlinear waves: review and open problem*, arXiv:2408.14269, https://arxiv.org/abs/2408.14269 ; official publisher https://doi.org/10.1186/s13662-024-03831-6 . Actual §14.2 printed pp. 58–59, and §9 Assumption 9.1, Eq. (9.20), Example 9.1 distinguish the broader no-frozen-bound-state question and weighted-interaction versus stronger pointwise examples.

[2] A. Soffer, *Multichannel Scattering Theory*, ICERM 2024 lecture slides, actual quantum ping-pong open-problem slide, https://app.icerm.brown.edu/assets/490/7834/7834_4682_Soffer_082020241530_Slides.pdf . The slide asks about bounded nonnegative spatially localized interactions and localized solutions, with no quantitative decay exponent specified on that slide.

[3] F. V. Atkinson and W. N. Everitt, *Bounds for the point spectrum for a Sturm–Liouville equation*, Proc. Royal Soc. Edinburgh A 80 (1978), 57–66. Classical sharp single-energy estimates.

[4] W. Liu, *Sharp bound on the largest positive eigenvalue for one-dimensional Schrödinger operators*, arXiv:1709.05611v2, https://arxiv.org/abs/1709.05611 . Actual Theorems 1.1–1.2 and Remark 1.3 credit earlier sharp signed bounds, Halvorsen's constructions and Remling's absolutely continuous region; equations (2)–(3) are the classical modified-Prüfer equations used in the radial argument.

[5] A. Kiselev, Y. Last and B. Simon, *Modified Prüfer and EFGP transforms and the spectral analysis of one-dimensional Schrödinger operators*, Commun. Math. Phys. 194 (1998), 1–45. Standard tools and embedded spectrum theory.

[6] K. Lyu and C. Yang, *On the Schrödinger operators with eigenvalues embedded into absolutely continuous spectrum*, Journal of Nonlinear Mathematical Physics 33 (2026), https://doi.org/10.1007/s44198-026-00409-6 . Actual finite and countable exact embedded-spectrum constructions under suitable real decaying potentials, including the coupled Prüfer feedback method. No priority asserted here for static embedded-eigenvalue construction, ordinary ODE or Cook-type arguments.

[7] *Sharp simultaneous embedded eigenvalue feasibility for one-dimensional Schrödinger operators with a prescribed signed tail envelope*, accompanying independently reviewed manuscript. Its positive embedded-state construction and signed width theorem motivated this dynamical question; Section 2 above gives a self-contained radial specialization with freely chosen moment order. Immutable repository snapshot https://github.com/blakestone-x/math/blob/6949dbc2ea50e14fedbc5d67a9d891501f1ff7a9/Mathematical-Physics/AtkinsonEveritt-Liu-KiselevLastSimon-SimultaneousEmbeddedEigenvalueFeasibility-ExactConvexCoulombEnvelope-RationallyIndependentCountableSpectrum-20270101/paper.pdf .

[8] I. Gutiérrez-Altamirano, A. Contreras-Astorga and A. Raya, *Freezable bound states in the continuum for time-dependent quantum potentials*, Annals of Physics 441 (2022), 168882, https://doi.org/10.1016/j.aop.2022.168882 and arXiv:2112.04544. Actual publisher abstract and introduction define a finite freezing time and a subsequent stationary BIC, unlike the hypothesis that every frozen operator has empty point spectrum.

[9] G. Stewart and A. Soffer, *Weakly localized states of one dimensional Schrödinger equations have localized energy*, arXiv:2510.16283v2, https://arxiv.org/abs/2510.16283 . Actual revised abstract: faster-decaying general one-dimensional time-dependent potentials, decomposition into free radiative and weakly bound parts, and spatial localization of the energy of the latter. Distinct from constructing a strictly positive potential with no frozen eigenstates.

Direct searches for Soffer's quantum ping-pong problem, positive time-dependent potentials with no instantaneous bound states, localized asymptotic bound states via expanding cutoffs and embedded-eigenfunction truncations returned the original review and actual lecture slides, the adjacent finite-freezing and weakly localized energy results [8–9], standard time-dependent scattering and attractive-well mechanisms, and related classical static embedded-eigenvalue work, but no matching construction of a strictly positive, uniformly Coulomb-decaying monotone potential with empty frozen point spectra and a persistently localized exact orbit. Cached WRS (14,045 records) and AIRR (5,212 records) broad Soffer/quantum-ping-pong/frozen-state/positive-potential time-dependent aliases returned no matching record (one unrelated finite-dimensional GKLS control item). Two independent cold mathematical reconstructions verified the all-dimensional radial embedded-state feedback, exact exponent and derivative bounds, positive and zero instantaneous eigenvalue exclusion including all angular sectors, uniform cutoff derivative difference, weighted propagator bounds independent of temporal growth rate, and exact backward Cook limit and normalization. The final live WRS (14,045 records) and AIRR (5,298 records) broad Soffer/quantum-ping-pong/frozen-bound-state/positive-time-dependent-localization scan returned no matching exact result. The independently published static theorem [7] is credited by its immutable citation above. The prior scope is the all-dimensional time-dependent no-frozen-point-state theorem under a uniform Coulomb envelope, not a uniform short-range result and not priority for static embedded states, finite freezing BICs, or Cook and standard spectral tools. The fresh complete canonical own repository tree at 6949dbc2ea50e14fedbc5d67a9d891501f1ff7a9 returned no matching Soffer, QuantumPingPong or NoFrozenBound aliases.
