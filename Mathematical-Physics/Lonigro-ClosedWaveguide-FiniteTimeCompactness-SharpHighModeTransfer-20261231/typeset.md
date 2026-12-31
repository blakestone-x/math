# Finite-time compactness and sharp high-mode transfer in a closed quantum waveguide

Blake Stone — mathematical research note, 31 December 2026

## Abstract

The massive closed-waveguide Friedrichs–Lee model has approximate controllability at unrestricted time when emitter separations are incommensurate, by Lonigro's recent theorem. We prove a complementary finite-time obstruction: for every initial state and every finite horizon, the set of reachable states is relatively compact in norm even with no common amplitude or integral-norm bound on the allowed emitter controls. The quantitative high-frequency tail bound has sharp decay exponent for the source's physical form factors. We further determine, asymptotically at high mode number and fixed time, the optimal singular values for transfer from the emitter sector into either degenerate two-dimensional longitudinal-mode eigenspace. Both transfer channels have their sharp leading constants simultaneously approached by a single constant frequency tuning, including modes arbitrarily close to geometric dark states. These are statements about the exact one-excitation mathematical model; the sharpness construction uses unbounded-in-mode-index detunings and is not a claim about the small-detuning regime of the rotating-wave approximation or about hardware.

## 1. Setting and results

We use the setting of Lonigro [L, §3, Lemma 5 and Eqs. (30)–(36)]. Let the number of emitters be \(N\ge1\), the ring length be \(L>0\), and their positions \(x_j\in[0,L)\), \(1\le j\le N\), be distinct. The Hilbert space is
\[
 \mathcal{H}=\mathbb{C}^N\oplus\ell^2(\mathbb{Z}).
\]
Put \(P:\mathcal{H}\to\mathbb{C}^N\) for the emitter coordinate projection, and \(P^*a=(a,0)\) for its adjoint inclusion. Write \(\psi=(a,\xi)\). The scalar product is antilinear in its first entry. The field energies satisfy \(\omega_{-\ell}=\omega_\ell>0\), are strictly increasing for \(\ell\ge0\) and tend to infinity. Let
\[
 F_j(\ell)=f_\ell e^{-2\pi i\ell x_j/L},\qquad
 \sum_\ell |f_\ell|^2/\omega_\ell<\infty,\qquad f_\ell\ne0 .
\]
The diagonal emitter energies are \(\epsilon_j\in\mathbb{R}\). The quadratic form
\[
 h[(a,\xi)]=\sum_j\epsilon_j|a_j|^2+
 \sum_\ell\omega_\ell|\xi_\ell|^2+
 2\Re\sum_j\overline{a_j}\langle F_j,\xi\rangle
\]
on \(\mathbb{C}^N\oplus D(\omega^{1/2})\) defines the self-adjoint \(H\) as in [L, Lemma 5]. In particular \((0,\delta_\ell)\in D(H)\) and
\[
 H(0,\delta_\ell)=((\overline{F_j(\ell)})_{j=1}^N,\omega_\ell\delta_\ell).
 \tag{1}
\]
These facts use the weighted form-factor condition; the \(F_j\) need not belong to ordinary \(\ell^2\).

Allow any measurable emitter Hermitian matrix \(K(t)\in\mathbb{C}^{N\times N}\) locally integrable in operator norm, acting on the full space as \(P^*K(t)P\). In particular the source's diagonal controls are included. Denote the unitary propagator of \(H+P^*K(t)P\) by \(U_K(t,s)\) and \(U_K(t)=U_K(t,0)\). Bounded perturbations with locally integrable norm give this propagator through the norm-integrable interaction-picture integral equation, where strong operator integrals act on each vector; no uniform bound in \(K\) is imposed. Let \(Q_{>M}\) be the field-coordinate projection onto \(|\ell|>M\), viewed either into the field or onto the corresponding orthogonal subspace of \(\mathcal{H}\). Let \(Q_\ell:\mathcal{H}\to\mathbb{C}^2\) select the two field coordinates \((+\ell,-\ell)\), for \(\ell\ge1\).

**Theorem 1 (uniform bounded-time compactness).** Suppose in addition that
\[
 d:=\inf_{\ell\ge0}(\omega_{\ell+1}-\omega_\ell)>0,\qquad
 b_M:=\sup_{|\ell|>M}|f_\ell|\longrightarrow0.
 \tag{2}
\]
For every \(T>0\), every initial vector \(\psi_0=(a_0,\xi_0)\), and all allowed controls, one has uniformly in \(0\le t\le T\)
\[
 \|Q_{>M}U_K(t)\psi_0\|
 \le \|Q_{>M}\xi_0\|+
 b_M\sqrt{4\pi N T\max\{T,3/d\}}\,\|\psi_0\|.
 \tag{3}
\]
Consequently the union of all states reachable from \(\psi_0\) by time \(T\) has compact norm closure. Moreover the entire propagator family
\[
 \mathcal{U}_T:=\{U_K(t):0\le t\le T,\ K\text{ as above}\}
\]
has compact closure in the strong-star operator topology, within the unitary group. In particular it does not act densely on any nonzero fixed initial state's norm sphere in this infinite-dimensional space. No uniform pointwise amplitude bound or \(L^1\)-budget is required.

**Theorem 2 (sharp fixed-time high-mode transfer).** In the exact massive one-excitation model [L, Eq. (35)], let \(m,\gamma>0\), and take
\[
 \omega_\ell=\sqrt{(2\pi\ell/L)^2+m^2},\qquad
 f_\ell=\sqrt{\gamma/(L\omega_\ell)}.
 \tag{4}
\]
For each positive \(\ell\) put
\[
 B_\ell a=
 \begin{pmatrix}\sum_j F_j(+\ell)a_j\\
                 \sum_j F_j(-\ell)a_j\end{pmatrix},
 \qquad S_\ell=\sum_j e^{4\pi i\ell x_j/L}.
 \tag{5}
\]
We list two singular values for maps from \(\mathbb{C}^N\) to \(\mathbb{C}^2\), padding by zero if the rank or the input dimension is smaller than two. Then
\[
 s_1(B_\ell)=f_\ell\sqrt{N+|S_\ell|},\qquad
 s_2(B_\ell)=f_\ell\sqrt{N-|S_\ell|}.
 \tag{6}
\]
At any fixed \(T>0\), for every \(\ell\) and every allowed control the emitter-to-pair block satisfies
\[
 s_k(Q_\ell U_K(T)P^*)\le T s_k(B_\ell),\qquad k=1,2.
 \tag{7}
\]
There is a single explicit constant diagonal control for each \(\ell\),
\[
 K_\ell=\operatorname{diag}(\omega_\ell-\epsilon_1,\ldots,\omega_\ell-\epsilon_N),
 \tag{8}
\]
and numbers \(\eta_\ell(T)\to0\), independent of \(k\), such that, for all sufficiently large \(\ell\),
\[
 (1-\eta_\ell(T))T s_k(B_\ell)
 \le s_k(Q_\ell e^{-iT(H+P^*K_\ell P)}P^*)\le T s_k(B_\ell),
 \quad k=1,2.
 \tag{9}
\]
In particular the relative asymptotic is valid on every subsequence where a singular value is strictly positive, no matter how small the ratio \(s_2/s_1\) is; if \(s_2=0\) it is exactly zero for all controls. No division by a near-zero singular value is needed.

For any fixed emitter basis state \(P^*e_j\) and fixed \(T>0\), the same constant controls satisfy
\[
 \frac{|\langle(0,\delta_\ell),e^{-iT(H+P^*K_\ell P)}P^*e_j\rangle|}{f_\ell T}
 \longrightarrow1 .
 \tag{10}
\]
As a consequence, for that fixed initial state the uniform cutoff leakage satisfies, as \(M\to\infty\),
\[
 \sup_{K,\ 0\le t\le T}\|Q_{>M}U_K(t)P^*e_j\|=\Theta_T(M^{-1/2}).
 \tag{11}
\]
The upper and lower constants can depend on the fixed geometry, coupling, \(T\), and \(N\). We do not assert the exact leading coefficient of the total tail norm, only the sharp order (11) and the exact leading two-channel modal bounds (7)–(9).

## 2. A uniform time-window Fourier Bessel bound

Let \((\nu_r)\) be distinct real frequencies with mutual separation at least \(d>0\), and let \(g\in L^2(0,t)\), \(0\le t\le T\). Then
\[
 \sum_r\left|\int_0^t e^{i\nu_r s}g(s)\,ds\right|^2
 \le C_{T,d}\int_0^t |g(s)|^2\,ds,\qquad
 C_{T,d}:=2\pi\max\{T,3/d\}.
 \tag{12}
\]
Here the constant need not be optimal. To prove it directly, set \(\alpha=\min\{1/T,d/3\}>0\) and
\[
 w(s)=\left(\frac{\sin(\alpha(s-T/2))}{\alpha(s-T/2)}\right)^2
\]
with its continuous value at the center. For \(0\le s\le T\), the argument lies in \([-1/2,1/2]\), so \(w(s)\ge1/2\). The Fourier transform of \(w\) vanishes for frequencies of absolute value greater than \(2\alpha\); this is the elementary transform of the square of a sinc (the convolution of two interval indicators, with a phase from translation), and \(\int_{\mathbb{R}} w(s)\,ds=\pi/\alpha\). For each finite family of complex coefficients \(c_r\),
\[
 \begin{aligned}
 \int_0^T\left|\sum_r c_r e^{-i\nu_r s}\right|^2 ds
 &\le 2\int_{\mathbb{R}} w(s)\left|\sum_r c_r e^{-i\nu_r s}\right|^2 ds\\
 &= (2\pi/\alpha)\sum_r |c_r|^2 .
 \end{aligned}
\]
All off-diagonal terms vanish because \(|\nu_r-\nu_{r'}|\ge d>2\alpha\). The adjoint operator bound, extending \(g\) by zero to \([0,T]\), proves (12) first for a finite selection and then for all frequencies by monotone convergence. The same bound holds for negative frequencies. This is a standard separated-frequency Bessel estimate, included with its elementary proof; no new general nonharmonic Fourier theorem is claimed.

## 3. Exact field equations despite singular coupling

For every initial \(\psi_0\in\mathcal{H}\), put \(U_K(t)\psi_0=(a(t),\xi(t))\). The scalar weak Schrödinger equation tested against \((0,\delta_r)\) is legitimate by (1). In fact the general weak equation holds for every test vector in \(D(H)\): the bounded time-dependent perturbation norm is locally integrable, and the interaction-picture variation-of-constants equation implies by pairing and differentiating the scalar free evolution that
\[
 i\frac d{dt}\langle\varphi,U_K(t)\psi_0\rangle
 =\langle H\varphi,U_K(t)\psi_0\rangle+
 \langle\varphi,P^*K(t)P U_K(t)\psi_0\rangle
\]
almost everywhere for fixed \(\varphi\in D(H)\). One can justify this by the integrated Duhamel equation: the free paired evolution is continuously differentiable; the integral term differentiates by the scalar bounded derivative of the tested free propagator and the locally integrable norm of the interaction, using Fubini. For the field test the control term is zero, proving
\[
 i\dot\xi_r(t)=\omega_r\xi_r(t)+\sum_j F_j(r)a_j(t),
\quad
 \xi_r(t)=e^{-i\omega_rt}\xi_r(0)-i e^{-i\omega_rt}
 \sum_j F_j(r)\int_0^t e^{i\omega_rs}a_j(s)\,ds .
 \tag{13}
\]
The coordinate formula requires neither \(\psi_0\in D(H)\) nor \(F_j\in\ell^2\). It holds simultaneously for all countably many coordinates and all times by their continuous representatives. Unitarity gives
\[
 \|a(s)\|^2\le\|\psi_0\|^2.
 \tag{14}
\]
Thus even controls with arbitrarily large integrable norms cannot exceed the finite norm budget in the emitter sector.

## 4. Compactness and its uniform quantitative tail

For each sign of \(r\), the positive frequencies \(\omega_{|r|}\), \(|r|>M\), form a \(d\)-separated family. By Cauchy–Schwarz in the emitter sum in (13),
\[
 \left|\sum_j F_j(r)\int_0^t e^{i\omega_rs}a_j(s)\,ds\right|^2
 \le N |f_r|^2\sum_j\left|\int_0^t e^{i\omega_rs}a_j(s)\,ds\right|^2 .
\]
Apply (12) separately to each sign and sum \(j\); the squared norm of the inhomogeneous field term in (13) restricted to \(|r|>M\) is bounded by
\[
 2N b_M^2 C_{T,d}\int_0^t\|a(s)\|^2 ds
 \le 4\pi N b_M^2 T\max\{T,3/d\}\|\psi_0\|^2.
\]
The initial free field term has unchanged tail norm. The triangle inequality proves (3).

All the reachable states have common norm \(\|\psi_0\|\), and their tails beyond finite-dimensional emitter-plus-\(|r|\le M\) subspaces are uniformly small as \(M\to\infty\). For any desired covering radius choose \(M\) so that the tail bound is smaller than half that radius; cover the bounded finite-dimensional projections by a finite net of half that radius and lift the centers to the full space. Thus the set is totally bounded, and completeness of \(\mathcal{H}\) gives compact closure. In particular a norm sphere of positive radius in this infinite-dimensional Hilbert space is not such a closure (it contains an infinite separated orthonormal sequence).

For the strong-star refinement, we also need that for each fixed \(\psi_0\) the vectors \(U_K(t)^*\psi_0\) are relatively compact uniformly over \(0\le t\le T\) and controls. At a fixed \(t\), the reverse propagator \(V(s)=U_K(t-s,t)\), \(0\le s\le t\), is generated by \(-H-P^*K(t-s)P\), with \(V(0)=I\), and \(V(t)=U_K(t,0)^*\). This follows either by the inverse two-parameter propagator equation or directly by reversing the interaction-picture Duhamel equation, with the time-reflected, sign-negated locally integrable perturbation. The self-adjoint generator \(-H\) has the same domain as \(H\), so its field tests remain in the domain; the field equation is now (13) with both drift frequency and form factor negated. Only the modulus of the form factor and separation of frequencies enter (12)–(14), so the same bound (3) holds for the inverse family. We have used only self-adjointness for \(-H\), not semiboundedness or a new quadratic-form construction.

For every sequence in \(\mathcal{U}_T\), choose a countable dense set of vectors in \(\mathcal{H}\) and extract a diagonal subsequence along which both the operators and their adjoints converge on each vector. The uniform norm bounds extend these limits strongly to bounded linear isometries \(U,V\) on all of \(\mathcal{H}\). For each vector, strong convergence of both factors and their uniform bounds allow passage to the identities \(U_nU_n^*=U_n^*U_n=I\), giving \(UV=VU=I\). Also \(V=U^*\) by the scalar product. Thus \(U\) is unitary and the subsequence converges in strong-star topology. On the unitary group of a separable Hilbert space this topology is metrized by the countable sum of truncated pointwise norm distances for the operators and adjoints on a dense countable set. The same subsequence argument applies to sequences of closure points by approximating them in that metric by family elements. Sequential compactness is compactness in this metric. This proves Theorem 1 in full.

## 5. Modal channel upper bounds

Let the initial vector range over the pure emitter space, so that \(\xi(0)=0\). The two coordinates \(+\ell,-\ell\) have the same frequency. Formula (13) then gives the exact operator identity
\[
 Q_\ell U_K(T)P^*=-i e^{-i\omega_\ell T} B_\ell M_{\ell,K}(T),
 \qquad
 M_{\ell,K}(T):=\int_0^T e^{i\omega_\ell s}P U_K(s)P^*\,ds .
 \tag{15}
\]
This is a finite-dimensional matrix integral. Since \(P\) and \(P^*\) contract norms and \(U_K(s)\) is unitary, \(\|M_{\ell,K}(T)\|\le T\) for every \(K\), proving (7) by the singular-value product inequality \(s_k(AB)\le\|B\|s_k(A)\). For example this follows from the minimum rank approximation characterization of singular values: approximate \(A\) by rank \(<k\), multiply by \(B\), and minimize. Padding by zeros handles \(N=1\).

For (4) the \(2\times2\) Gram matrix of the rows of \(B_\ell\) is
\[
 B_\ell B_\ell^*=f_\ell^2
 \begin{pmatrix}N&\overline{S_\ell}\\S_\ell&N\end{pmatrix}.
\]
Its eigenvalues are \(f_\ell^2(N\pm |S_\ell|)\), proving (6). The second is zero precisely when all phases in \(S_\ell\) agree, equivalently \(2\ell(x_j-x_k)/L\in\mathbb{Z}\) for all \(j,k\). This is exactly the source's dark-mode criterion [L, Theorem 2 and Eq. (37)], which is credited, not claimed as new. Our two singular-value statement controls the quantitative transfer in both channels, including arbitrarily close to that criterion.

## 6. Sharp high-mode attainment by a constant diagonal tuning

For (4), put \(c=2\pi/L\). The function \(r\mapsto\sqrt{c^2r^2+m^2}\) is strictly convex and strictly increasing on nonnegative integers, so
\[
 d=\omega_1-\omega_0=\sqrt{c^2+m^2}-m>0
\]
is a lower bound on all successive gaps. There are constants \(C,c'>0\) such that \(c'(1+|r|)\le\omega_r\le C(1+|r|)\), and \(f_r^2\le C/(1+|r|)\). Thus (2) holds.

Consider the self-adjoint operators
\[
 A_\ell=H+P^*K_\ell P-\omega_\ell I,
\]
where \(K_\ell\) is (8). We claim
\[
 \sup_{0\le s\le T}\|(e^{-isA_\ell}-I)P^*\|_{\mathbb{C}^N\to\mathcal{H}}\longrightarrow0
 \qquad (\ell\to\infty)
 \tag{16}
\]
for every fixed \(T>0\). We prove this by the resolvent, directly in the singular form model.

For each \(r\) let \(b_r=(F_1(r),\ldots,F_N(r))\) be a row vector; its Euclidean norm squared is \(N f_r^2\). Define for nonreal \(z\)
\[
 \Sigma_\ell(z)=\sum_{r\in\mathbb{Z}}
       \frac{b_r^*b_r}{\omega_r-\omega_\ell-z}.
 \tag{17}
\]
The series is absolutely convergent in matrix norm: with \(\ell,z\) fixed, outside finitely many \(r\) its norm is bounded termwise by \(2N f_r^2/\omega_r\), summable by assumption. Let \((a,\xi)=(A_\ell-z)^{-1}P^*u\) for \(u\in\mathbb{C}^N\). Since \(A_\ell\) differs from \(H\) by a bounded operator (for each fixed \(\ell\)), it has the same operator domain and equivalent quadratic-form domain. Its weak resolvent equation tested against \((0,\delta_r)\) gives
\[
 \xi_r=-\frac{b_ra}{\omega_r-\omega_\ell-z}.
\]
This sequence belongs to \(D(\omega^{1/2})\) for every \(a\): for large \(r\), the weighted square summand is at most a constant times \(f_r^2\|a\|^2/\omega_r\); finitely many remaining denominators are nonzero. Pairing the form equation with any pure emitter test (which lies in the form domain, even if not in the operator domain), the tuned diagonal energies after subtraction of \(\omega_\ell\) are all zero. The field pairing contributes the absolutely convergent series \(-\Sigma_\ell(z)a\), giving
\[
 (-zI-\Sigma_\ell(z))a=u,\qquad
 P(A_\ell-z)^{-1}P^*=(-zI-\Sigma_\ell(z))^{-1}.
 \tag{18}
\]
The inverse exists because the first matrix maps onto \(\mathbb{C}^N\) by the full self-adjoint resolvent equation for every \(u\). There is no counterterm or formal evaluation of a divergent unweighted coupling: precisely the source's form assumption ensures every pairing used here.

At \(z=i\), the self-energy vanishes:
\[
 \|\Sigma_\ell(i)\|
 \le \sum_r \frac{Nf_r^2}{\sqrt{(\omega_r-\omega_\ell)^2+1}}
 =O\bigl(\log(2+\ell)/\ell\bigr).
 \tag{19}
\]
For completeness, \(|\omega_r-\omega_\ell|\ge d\,||r|-\ell|\). Thus the denominator is bounded below by \(c_d(1+||r|-\ell|)\) for some positive \(c_d\). Using symmetry, it suffices to bound
\(\sum_{r\ge0}(1+r)^{-1}(1+|r-\ell|)^{-1}\).
For \(r<\ell/2\), bound the second factor by \(C/\ell\) and sum the first to obtain \(O(\log(2+\ell)/\ell)\). For \(\ell/2\le r\le2\ell\), bound the first by \(C/\ell\) and sum \((1+|r-\ell|)^{-1}\) over \(O(\ell)\) terms, with the same bound. For \(r>2\ell\), the product is \(O(r^{-2})\) and its sum is \(O(1/\ell)\). This proves (19), including the resonant indices \(r=\pm\ell\), whose individual terms are \(O(1/\ell)\).

Equation (18) now implies \(P(A_\ell-i)^{-1}P^*\to iI\) in matrix norm. Let \(\mu_{\ell,a}\) be the scalar spectral probability measure of \(A_\ell\) in \(P^*a\) for any unit vector \(a\in\mathbb{C}^N\). By the spectral theorem,
\[
 \int_{\mathbb{R}}\frac{1}{1+u^2}\,\mu_{\ell,a}(du)
 =\Im\langle P^*a,(A_\ell-i)^{-1}P^*a\rangle\to1,
\]
uniformly over unit \(a\). For any \(\rho>0\), since \(1-(1+u^2)^{-1}\ge\rho^2/(1+\rho^2)\) on \(|u|\ge\rho\), this gives \(\sup_{\|a\|=1}\mu_{\ell,a}(\{|u|\ge\rho\})\to0\). Consequently for \(0\le s\le T\),
\[
 \|(e^{-isA_\ell}-I)P^*a\|^2
 =\int |e^{-isu}-1|^2\,\mu_{\ell,a}(du)
 \le T^2\rho^2+4\mu_{\ell,a}(\{|u|\ge\rho\}).
\]
Taking the uniform supremum, then \(\ell\to\infty\) and \(\rho\downarrow0\), proves (16).

For the constant control (8), the matrix in (15) equals
\[
 M_\ell(T)=\int_0^T P e^{-isA_\ell}P^*\,ds.
\]
By (16), \(\|M_\ell(T)/T-I\|\le\eta_\ell(T)\to0\). For large \(\ell\) it is invertible, and \(\|M_\ell(T)^{-1}\|\le[T(1-\eta_\ell(T))]^{-1}\). Apply the singular-value product bound to \(B_\ell=(B_\ell M_\ell(T))M_\ell(T)^{-1}\) to obtain \(s_k(B_\ell M_\ell(T))\ge T(1-\eta_\ell(T))s_k(B_\ell)\). The upper half of (9) is (7). This argument is valid for every singular value, including a zero one and sequences of extremely small positive ones; the approximation is a right factor near the identity, not an additive small error in the nearly dark singular value. Equation (9) follows.

For a fixed basis vector \(e_j\), the row corresponding to \(+\ell\) in (15) gives, for the same tuning,
\[
 \xi_\ell(T)=-i e^{-i\omega_\ell T}
       [T F_j(\ell)+b_\ell(M_\ell(T)-TI)e_j].
\]
The error has modulus at most \(T\sqrt N f_\ell\,\eta_\ell(T)\). Since \(|F_j(\ell)|=f_\ell\), dividing by \(T f_\ell\) proves (10). For \(M\) large, choose \(\ell=\lfloor M\rfloor+1\), so that this coordinate is in the tail. It supplies a lower bound \(T f_\ell(1-o(1))\) for the supremum in (11). Since \(f_\ell\sim\sqrt{\gamma/(2\pi\ell)}\), this is bounded below by a positive fixed-\(T\) multiple of \(M^{-1/2}\). The upper bound from (3), with zero initial field, uses \(b_M=O(M^{-1/2})\). This completes Theorem 2.

## 7. Consequences and distinction from prior results

At incommensurate emitter separations, [L, Theorem 2] proves eventual approximate controllability, even by small diagonal controls. Theorem 1 says that there is nevertheless no common finite control horizon within which any nonzero initial state's orbit is dense on its norm sphere, even if arbitrary-amplitude emitter matrices are permitted. For every high-mode cutoff the quantitative bound limits the norm transferable beyond it at bounded time. In the full mathematical amplitude class, that cutoff power is exact by Theorem 2. For the two-dimensional degenerate photonic block the exact geometric Gram factors in (6), including a nearly-dark factor, are the sharp first-order high-frequency transfer amplitudes at any fixed time. The upper bound is independent of the size of the control, so remains valid for the smaller diagonal weak-control class. The matching construction is not asserted for weak controls: the detuning in (8) is of order \(\omega_\ell\), and the source explicitly notes in §3.2 that small detunings are relevant to the physical approximation. This is not an experimental prediction beyond the exact stated mathematical model.

The classical Ball–Marsden–Slemrod obstruction [BMS] and its extension to \(L^1\) controls [BCC] show that bilinear reachable sets in infinite dimensions lie in a countable union of compact subsets under their assumptions. The \(L^1\) extension's compact pieces bound both time and control \(L^1\) norm, as explicitly shown in [BCC, Lemma 12 and proof of Theorem 2]. Such a conclusion on its own does not give compactness of the union over all control magnitudes in a fixed time interval, nor a quantitative high-mode bound or modal transfer constants. We do not claim novelty of the classical meagreness obstruction, of the separated-frequency Bessel inequality, or of the generic weak Schrödinger or resolvent method.

The precise source [L, Proposition 2, Eq. (42)–(43)] derives amplitude-independent speed bounds for a single purely photonic test vector and identifies near-node modes requiring long time. Theorem 1 strengthens the bounded-time conclusion to the norm compactness of an entire reachable set and an all-high-mode tail estimate. Theorem 2 adds matching high-mode tail scaling and asymptotic sharp attainable two-channel transfer constants within the unrestricted mathematical control model. The exact dark-mode criterion, eventual controllability, and the source's Hamiltonian form construction are direct antecedents.

A distinct earlier repository result on this same source handles embedded bound-state control in the infinite waveguide, using weak averaging and spectral confinement (immutable repository commit b023b9b62c2091dd66bc29cfb9a09375f1738dfa). It is not the finite closed-waveguide bounded-horizon result here. We make no new claim about controllability on the infinite line, infinite-dimensional exact controllability, path-space compactness, higher excitations, or hardware.

## References

[L] Davide Lonigro, *Rank-one quantum control in infinite dimensions with application to closed waveguides*, arXiv:2612.48969v1, 30 December 2026. https://arxiv.org/abs/2612.48969v1 . Directly inspected §2 Proposition 2, §3 Lemma 5 and Eq. (35), Theorem 2 and §4 limitations.

[BMS] John M. Ball, Jerrold E. Marsden, Marshall Slemrod, *Controllability for distributed bilinear systems*, SIAM J. Control Optim. 20 (1982), 575–597, DOI:10.1137/0320042. https://doi.org/10.1137/0320042 . Classical meagreness obstruction.

[BCC] Nabile Boussaïd, Marco Caponigro, Thomas Chambrion, *On the Ball-Marsden-Slemrod obstruction for bilinear control systems*, arXiv:1903.05846, 2019. https://arxiv.org/abs/1903.05846 . Directly inspected the proof of compactness with both time and \(L^1\) norm bounded, and the resulting countable compact union for all local \(L^1\) controls.

[Stone] Blake Stone, *Control of embedded bound states in an infinite waveguide*, 31 December 2026, immutable commit b023b9b62c2091dd66bc29cfb9a09375f1738dfa, https://github.com/blakestone-x/math/tree/b023b9b62c2091dd66bc29cfb9a09375f1738dfa/Mathematical-Physics/Lonigro-InfiniteWaveguide-EmbeddedBoundStateControl-UniformSpectralConfinement-20261231 . Distinct earlier same-source result, concerning the infinite waveguide and arbitrarily weak controls.

