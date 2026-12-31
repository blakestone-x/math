# Exact high-frequency leakage coefficient at a fixed horizon in the closed-waveguide model

Blake Stone — mathematical research note, 31 December 2026

## Abstract

We determine the leading coefficient, not just the exponent, of the largest possible high-frequency field tail created from a fixed initially excited emitter over a fixed finite time horizon in the massive closed-waveguide Friedrichs–Lee model. The supremum is over arbitrary locally integrable Hermitian controls acting on the finite emitter sector, with no common amplitude bound. The coefficient is an explicit variational quantity involving two time-folding operators on the ring, and has closed forms for one emitter at all horizons and for any number of sufficiently separated emitters at short horizons. The upper bound applies also to weak or diagonal controls; sharpness uses the unrestricted mathematical model and makes no assertion about experimental large-detuning validity.

## 1. Setting and theorem

Use the massive closed-waveguide one-excitation model of Lonigro [L, §3.2, Eq. (35)] as in the companion note [S]. The Hilbert space is \(\mathcal{H}=\mathbb{C}^N\oplus\ell^2(\mathbb{Z})\), with emitter projection \(P:\mathcal{H}\to\mathbb{C}^N\). Write \(c=2\pi/L\), where \(L>0\) is the ring length, and
\[
 \omega_r=\sqrt{c^2r^2+m^2},\quad f_r=\sqrt{\gamma/(L\omega_r)},\quad
 F_j(r)=f_r e^{-icr x_j},
\]
where \(m,\gamma>0\), the distinct emitter positions \(x_j\in[0,L)\), and the static emitter energies are \(\epsilon_j\). The Hamiltonian \(H\) is the self-adjoint operator of the quadratic form [L, Eq. (31), Lemma 5]. Here \(\sum |f_r|^2/\omega_r<\infty\) but \(F_j\notin\ell^2\); all arguments below respect this singularity. The propagator \(U_K(t)\) corresponds to \(H+P^*K(t)P\) for any locally norm-integrable Hermitian matrix \(K(t)\). Write \(Q_{>M}\) for field restriction to \(|r|>M\), and fix the initial emitter basis state \(P^*e_{j_0}\), with \(1\le j_0\le N\).

For a measurable \(v:[0,T]\to\mathbb{C}^N\) with \(\|v(s)\|\le1\) almost everywhere, extend each component by zero outside \([0,T]\), and define two folded scalar functions on \(0\le u<L\):
\[
 (\mathcal{F}_\pm v)(u)=
 \sum_{j=1}^N\sum_{k\in\mathbb{Z}}v_j(u\pm x_j+kL).
 \tag{1}
\]
Their sums have only finitely many terms at each \(u\), with the number uniformly bounded at fixed \(T\) and \(N\). Define the deterministic number
\[
 \mathcal{A}_T=\sup_{\|v(s)\|\le1\ {\rm a.e.}}
 \int_0^L \left(|\mathcal{F}_+v(u)|^2+|\mathcal{F}_-v(u)|^2\right)\,du .
 \tag{2}
\]
One may equivalently take the supremum over nonnegative real components of \(v\) with \(\|v(s)\|\le1\), because replacing components by their absolute values can only increase each squared absolute folded sum. We do not assume a maximizer exists.

**Theorem.** For every \(T>0\) and every \(j_0\),
\[
 \lim_{M\to\infty} M\sup_{\substack{K\\0\le t\le T}}
 \|Q_{>M}U_K(t)P^*e_{j_0}\|^2=
 \frac{\gamma L}{2\pi}\mathcal{A}_T .
 \tag{3}
\]
The same limit holds with the supremum restricted to \(t=T\) exactly. The two suprema in this statement are over the stated unrestricted emitter Hermitian controls. In particular the coefficient does not depend on \(j_0\), the static emitter energies, or the effective mass \(m\). The coefficient is finite and strictly positive.

**Closed forms.** For a single emitter (\(N=1\)), write \(T=qL+r\), \(q\in\mathbb{Z}_{\ge0}\), \(0\le r<L\). Then
\[
 \mathcal{A}_T=2\big((L-r)q^2+r(q+1)^2\big),\qquad
 \lim_{M\to\infty}M\sup_{K,t\le T}\|Q_{>M}U_K(t)P^*e_1\|^2
 =\frac{\gamma L}{\pi}\big((L-r)q^2+r(q+1)^2\big).
 \tag{4}
\]
Since a \(1\times1\) Hermitian matrix is a real diagonal control, this assertion uses only the one emitter frequency control. For \(N\ge2\), let \(d_x\) be the smallest positive circular distance between distinct emitter positions. If \(0<T\le d_x\), then
\[
 \mathcal{A}_T=2T,\qquad
 \lim_{M\to\infty}M\sup_{K,t\le T}\|Q_{>M}U_K(t)P^*e_{j_0}\|^2
 =\frac{\gamma LT}{\pi}.
 \tag{5}
\]
For \(N=1\), (5) also holds for \(0<T\le L\). For general numbers of emitters and horizons, (2) is the exact variational coefficient; no separate closed-form evaluation is claimed.

## 2. Exact field equation and Bessel bounds

For the initial pure emitter state, put \(\psi(s)=U_K(s)P^*e_{j_0}=(a(s),\xi(s))\). The field-coordinate weak equation [S, Eq. (13)] gives
\[
 \xi_{\pm r}(t)=
 -i e^{-i\omega_rt}f_r\sum_j e^{\mp icr x_j}\int_0^t e^{i\omega_rs}a_j(s)\,ds,
 \quad r\ge1 .
 \tag{6}
\]
Indeed the field test vector \((0,\delta_{\pm r})\in D(H)\) by [L, Lemma 5(b)], and the control vanishes on it. Pairing the propagator weak equation gives the scalar forced field equation and integrating gives (6); no unweighted square-integrability of the form factor is used. Unitarity gives \(\|a(s)\|\le1\). Extend \(a\) by zero to \([0,T]\) after the observation time \(t\).

For clarity recall the elementary separated-frequency Bessel bound from [S, §2]. If \(\nu_r\) is any set of mutually \(d\)-separated real numbers and \(g\in L^2(0,T)\), then
\[
 \sum_r \big|\widehat g(\nu_r)\big|^2
 \le C_{T,d}\|g\|_{L^2(0,T)}^2,\quad
 \widehat g(\nu)=\int_0^T e^{i\nu s}g(s)\,ds,\quad
 C_{T,d}=2\pi\max\{T,3/d\}.
 \tag{7}
\]
The proof majorizes the indicator of \([0,T]\) by twice the translated sinc-square with argument \(\alpha(s-T/2)\), \(\alpha=\min(1/T,d/3)\), whose Fourier support is \([-2\alpha,2\alpha]\) and integral is \(\pi/\alpha\). Distinct terms in a finite exponential sum are orthogonal for this weight by separation, and duality gives (7), followed by monotone convergence. This proves in particular that all the sampled sequences below are in \(\ell^2\) at fixed \(T\).

## 3. Uniform replacement by the linear frequency lattice

The dispersion has \(\omega_r-cr=O(1/r)\) for \(r\ge1\), since
\[
 \omega_r-cr=\frac{m^2}{\sqrt{c^2r^2+m^2}+cr}.
\]
Let \(h_r=\omega_r-cr\). For \(\theta\in[0,1]\), the frequencies \(\nu_{r,\theta}=cr+\theta h_r=(1-\theta)cr+\theta\omega_r\) have successive gaps bounded below by \(d_0:=\min(c,\omega_1-\omega_0)>0\) uniformly in \(\theta\), because \(r\mapsto\omega_r\) is convex and strictly increasing for nonnegative \(r\). For any \(g\in L^2(0,T)\), the exact fundamental theorem of calculus identity is
\[
 \widehat g(\omega_r)-\widehat g(cr)
 = i h_r\int_0^1 \widehat{(s g)}(\nu_{r,\theta})\,d\theta .
\]
Here \(s g(s)\in L^2(0,T)\) and hence in \(L^1(0,T)\), so differentiation under the integral is legitimate. Jensen, Tonelli, and (7) imply, as \(M\to\infty\),
\[
 \begin{aligned}
 \sum_{r>M}|\widehat g(\omega_r)-\widehat g(cr)|^2
 &\le (\sup_{r>M}|h_r|^2)\int_0^1
       \sum_{r>M}|\widehat{(s g)}(\nu_{r,\theta})|^2\,d\theta\\
 &\le O_T(M^{-2})\,\|g\|_{L^2(0,T)}^2 .
 \end{aligned}
 \tag{8}
\]
The constants are independent of \(g\), \(t\), and the controls.

For \(v\in L^2([0,T];\mathbb{C}^N)\) define the sampled vectors
\[
 D_{M}^{\omega}(v)_{r,\pm}
 =\sqrt M\,f_r\sum_j e^{\mp icr x_j}\widehat v_j(\omega_r),\qquad
 D_{M}^{\rm lin}(v)_{r,\pm}
 =\sqrt M\,f_r\sum_j e^{\mp icr x_j}\widehat v_j(cr),\quad r>M .
 \tag{9}
\]
For \(M\ge1\), \(M f_r^2=M\gamma/(L\omega_r)\le\gamma/(2\pi)\) when \(r>M\). Then Cauchy–Schwarz over \(j\), (8), and (7) give uniform operator norm bounds
\[
 \|D_M^\omega-D_M^{\rm lin}\|_{L^2\to\ell^2}=O_T(M^{-1}),\qquad
 \sup_{M\ge1}(\|D_M^\omega\|+\|D_M^{\rm lin}\|)<\infty .
 \tag{10}
\]
This proves linear-lattice replacement even for arbitrary controls depending on \(M\). By (6),
\[
 M\|Q_{>M}U_K(t)P^*e_{j_0}\|^2=\|D_M^\omega(a)\|^2
 \tag{11}
\]
with \(a\) zero padded as above.

## 4. Folding, Parseval, and the upper bound

For each sign, change variables in (1). With the Fourier coefficient convention in (7),
\[
 \int_0^L e^{icru}(\mathcal{F}_\pm v)(u)\,du
 =\sum_j e^{\mp icr x_j}\widehat v_j(cr),\qquad r\in\mathbb{Z} .
 \tag{12}
\]
Indeed \(s=u\pm x_j+kL\), and \(e^{icr(u)}=e^{icr(s\mp x_j)}\), since \(cL=2\pi\). Summing over \(k\) covers the whole real line once almost everywhere for each \(j\), and the time extension is zero outside \([0,T]\). The folded operators are bounded from \(L^2([0,T];\mathbb{C}^N)\) to \(L^2(0,L)\): at each \(u\), the number of nonzero summands is bounded by \(N(\lfloor T/L\rfloor+2)\), and the integral of the sum of their squared absolute values is \(\sum_j\int_0^T|v_j(s)|^2ds\). Apply the finite-sum Cauchy–Schwarz inequality. Therefore Parseval on the circle applies, and yields
\[
 \sum_{r\in\mathbb{Z}}\sum_\pm
  \left|\sum_j e^{\mp icr x_j}\widehat v_j(cr)\right|^2
 = L\int_0^L \sum_\pm |(\mathcal{F}_\pm v)(u)|^2\,du .
 \tag{13}
\]
For the actual padded emitter history, \(\|a(s)\|\le1\). From (9), \(Mf_r^2\le\gamma/(2\pi)\), and (13), we conclude
\[
 \|D_M^{\rm lin}(a)\|^2\le\frac{\gamma L}{2\pi}\mathcal{A}_T.
\]
Combining this with (10), (11), and the uniform bound \(\|a\|_{L^2}\le\sqrt T\), gives the upper bound on the limsup of (3) uniformly over all horizons \(t\le T\) and all allowed controls. The same estimate also implies finiteness of \(\mathcal{A}_T\). Positivity follows by taking any constant basis vector on a nonempty segment of length at most \(\min(T,L)\); each of the two single-component folds is nonzero.

## 5. Preparing envelopes and high-frequency carriers

We first explain two deterministic approximation facts.

**Unit smooth envelopes.** The supremum in (2) is unchanged if it is taken only over \(C^1\) paths \(v:[0,T]\to\mathbb{C}^N\) satisfying \(\|v(s)\|=1\) for every \(s\) and \(v(0)=e_{j_0}\). Indeed let \(v\) first be any admissible measurable vector. When \(0<\|v(s)\|\le1\), put
\[
 v_\pm(s)=v(s)\pm\sqrt{1-\|v(s)\|^2}\,i v(s)/\|v(s)\|;
\]
when \(v(s)=0\), put \(v_\pm(s)=\pm e_1\). These are measurable unit vectors, their average is \(v\), and the two-fold squared norm is convex, so at least one of their objective values is no smaller than that for \(v\). Every measurable unit-vector path can in turn be approximated in \(L^2\) by unit-vector piecewise constant paths on finitely many intervals: finite-valued approximations on the compact unit sphere and finite interval approximations of the resulting measurable level sets provide such paths. Connect adjacent unit vectors by smooth paths on the connected real unit sphere in \(\mathbb{C}^N\), smoothing within arbitrarily small intervals around the finitely many jumps, with vanishing derivatives at the ends of the connections. Connect \(e_{j_0}\) to the first unit vector similarly on an arbitrarily short initial interval. This produces \(C^1\) unit paths with the prescribed initial condition, with arbitrarily small \(L^2\) error because all vectors have norm one. By boundedness of the folding maps the objective is continuous in \(L^2\), proving the assertion.

**Return carriers.** There exists a sequence of positive integers \(\ell_M\) (for integer \(M\to\infty\), which is sufficient for a cutoff of integer modes) such that
\[
 \ell_M-M\longrightarrow\infty,\qquad \ell_M/M\longrightarrow1,\qquad
 e^{ic\ell_M x_j}\longrightarrow1\quad(1\le j\le N).
 \tag{14}
\]
Here no incommensurability condition is imposed. Let \(z=(e^{ic x_1},\ldots,e^{ic x_N})\) in the compact torus, and \(G=\overline{\{z^n:n\in\mathbb{Z}\}}\). The nonnegative powers are dense in \(G\). For justification, compactness supplies arbitrarily large positive exponents returning to the identity: choose a convergent subsequence \(z^{n_j}\) with \(n_{j+1}-n_j\to\infty\), then \(z^{n_{j+1}-n_j}\to1\); subtracting any fixed integer exponent yields all negative powers as limits of positive powers. Thus every point of \(G\) is approximated by nonnegative powers. For any neighborhood \(V\) of the identity in \(G\), the sets \(z^{-k}V\) for nonnegative \(k\) cover \(G\) since the positive orbit is dense (with inverses of target points in \(G\)); finitely many suffice by compactness. Hence there exists an integer \(K(V)\) such that any integer starting point \(b\ge0\) has some \(b\le n\le b+K(V)\) with \(z^n\in V\). Choose a sequence of neighborhoods \(V_M\) decreasing to the identity sufficiently slowly that \(K(V_M)\le\sqrt M\) for all sufficiently large \(M\). Take \(b=M+\lfloor\sqrt M\rfloor\) and one return in that bounded following interval. This gives (14).

## 6. Dynamical realization of a rotating envelope

Fix one of the smooth unit paths \(v\) from Section 5. There exists a continuous bounded Hermitian matrix \(J(s)\) on \([0,T]\) satisfying \(i v'(s)=J(s)v(s)\); for example
\[
 J(s)=i(v'(s)v(s)^*-v(s)v'(s)^*)-i(v(s)^*v'(s))v(s)v(s)^*.
 \tag{15}
\]
Since \(v^*v'=-(v')^*v\) is purely imaginary, the second term is Hermitian and multiplication by \(v\) verifies the displayed equation. Continuity and boundedness follow from \(v\in C^1\).

For \(\ell\ge1\) take the admissible control
\[
 K_{\ell,v}(s)=\operatorname{diag}(\omega_\ell-\epsilon_j)_{j=1}^N+J(s)
 \quad(0\le s\le T).
 \tag{16}
\]
Extend it arbitrarily, for example by zero, beyond \(T\). In the frame rotating at rate \(\omega_\ell\), the Hamiltonian is \(A_\ell+P^*J(s)P\), where \(A_\ell=H+P^*\operatorname{diag}(\omega_\ell-\epsilon_j)P-\omega_\ell I\). By the companion result [S, Eq. (16)],
\[
 \varepsilon_\ell(T):=\sup_{0\le s\le T}
       \|(e^{-isA_\ell}-I)P^*\|\longrightarrow0 .
 \tag{17}
\]
For completeness the underlying proof is via the compressed resolvent
\[
 P(A_\ell-i)^{-1}P^*=
 \left[-i I-\sum_{r\in\mathbb{Z}}
    \frac{b_r^*b_r}{\omega_r-\omega_\ell-i}\right]^{-1},
 \quad b_r=(F_1(r),\ldots,F_N(r)).
\]
The formula follows by solving the weak form resolvent equation for the field and then pairing against an emitter form-domain vector; the series converges absolutely since \(\sum f_r^2/\omega_r<\infty\). Because \(\omega_r\) has uniformly separated positive branches, \(f_r^2=O((1+|r|)^{-1})\), and \(\omega_r=\omega_{-r}\), the sum has matrix norm \(O(\log(2+\ell)/\ell)\): for \(r\ge0\) split below \(\ell/2\), between \(\ell/2\) and \(2\ell\), and above \(2\ell\) in the bound \(\sum_r(1+r)^{-1}(1+|r-\ell|)^{-1}\), and count both signs. The compressed resolvent tends to \(iI\). Its imaginary part is the spectral-measure integral of \(1/(1+u^2)\), so the spectral measure of every unit pure emitter vector concentrates at zero uniformly. For fixed \(T\), \(|e^{-isu}-1|^2\le T^2\rho^2\) on \(|u|\le\rho\), and is at most four elsewhere. Taking \(\ell\to\infty\), then \(\rho\downarrow0\), proves (17). This reproduces the essential earlier resolvent ingredient rather than assuming the desired envelope control.

Let \(W_\ell(s)=e^{i\omega_\ell s}U_{K_{\ell,v}}(s)P^*e_{j_0}\). The variation-of-constants formula gives
\[
 W_\ell(s)=e^{-isA_\ell}P^*e_{j_0}
      -i\int_0^s e^{-i(s-r)A_\ell}P^*J(r)P W_\ell(r)\,dr.
\]
The target \(P^*v(s)\) satisfies the same formula with the free evolution replaced by the identity on the emitter sector, using (15) and the prescribed initial condition. Subtract the two formulas. For every \(s\le T\) the error is bounded by
\[
 \|W_\ell(s)-P^*v(s)\|
 \le \varepsilon_\ell(T)(1+\int_0^T\|J(r)\|dr)
 +\int_0^s\|J(r)\|\|W_\ell(r)-P^*v(r)\|dr.
\]
For instance split the integral into \(e^{-i(s-r)A_\ell}P^*J(r)P(W_\ell(r)-P^*v(r))\) and the error from acting on \(P^*J(r)v(r)\); unitarity and (17) bound the pieces. Gronwall proves uniform convergence
\[
 \sup_{0\le s\le T}\|W_\ell(s)-P^*v(s)\|\longrightarrow0.
 \tag{18}
\]
In particular, with the carrier \(\ell_M\) from (14), the actual emitter history \(a_M(s)=P U_{K_{\ell_M,v}}(s)P^*e_{j_0}\) satisfies
\[
 \|a_M(s)-e^{-ic\ell_M s}v(s)\|_{L^2(0,T)}\longrightarrow0.
 \tag{19}
\]
Indeed the rotation in (18) uses \(\omega_{\ell_M}\) and \(\sup_{s\le T}|e^{-i(\omega_{\ell_M}-c\ell_M)s}-1|\to0\). The controls (16) are large diagonal frequency shifts plus a fixed bounded envelope control. We make no weak-control or physical large-detuning validity assertion.

## 7. Lower bound and exact coefficient

Use the constructed controls at time \(T\), not an earlier horizon. By (10) and (19), the difference between \(D_M^\omega(a_M)\) and \(D_M^{\rm lin}(e^{-ic\ell_M(\cdot)}v)\) tends to zero in \(\ell^2\). The latter sequences have uniformly bounded norm, so the squared norms also differ by \(o(1)\).

For the carrier envelope, after changing index \(r=\ell_M+n\), (9) gives the exact expression
\[
 \begin{aligned}
 \|D_M^{\rm lin}(e^{-ic\ell_M(\cdot)}v)\|^2
 =\sum_{n\in\mathbb{Z}:\ \ell_M+n>M} M f_{\ell_M+n}^2
   \sum_\pm\left|\sum_j
     e^{\mp ic\ell_M x_j} e^{\mp icn x_j}\widehat v_j(cn)\right|^2 .
 \end{aligned}
 \tag{20}
\]
For every fixed integer \(n\), the cutoff condition eventually holds because \(\ell_M-M\to\infty\). The prefactor tends to \(\gamma/(2\pi)\) by \(\ell_M/M\to1\), and all carrier phases tend to one by (14). Uniformly the prefactor is at most \(\gamma/(2\pi)\) on the summation region, and the inner sum of absolute squares is bounded by \(2N\sum_j|\widehat v_j(cn)|^2\). This dominates a summable sequence over \(n\in\mathbb{Z}\), by (7) on the separated linear grid. Dominated convergence on the counting measure, then (13), prove
\[
 \lim_{M\to\infty}\|D_M^{\rm lin}(e^{-ic\ell_M(\cdot)}v)\|^2
 =\frac{\gamma L}{2\pi}
       \int_0^L\sum_\pm|\mathcal{F}_\pm v(u)|^2\,du .
\]
By (11) at \(t=T\), this is the limiting scaled field tail for the particular constructed control sequence. Taking the liminf of the supremum and then the supremum over the smooth unit paths with fixed initial emitter from Section 5 gives the lower bound \(\gamma L\mathcal{A}_T/(2\pi)\). Section 4 proved the reverse upper bound even for the supremum over all \(t\le T\). The two limits agree, proving (3). Although we chose integer cutoffs in (14), the tail set for real \(M\) agrees with the set for \(\lfloor M\rfloor\), while \(M/\lfloor M\rfloor\to1\), so the same limit holds through all real cutoffs.

## 8. Evaluation in two regimes

For \(N=1\), a single fold at \(u\) contains a number \(n(u)\) of time arguments in \([0,T]\), translated by the emitter position. Apart from endpoints, when \(T=qL+r\) this count is \(q\) on a set of measure \(L-r\) and \(q+1\) on a set of measure \(r\). Since \(|v(s)|\le1\), each folded absolute value is bounded by \(n(u)\); both signs achieve their respective upper bounds with \(v(s)=1\). Thus each folded squared norm has integral \((L-r)q^2+r(q+1)^2\), and (4) follows.

For \(N\ge2\) and \(T\le d_x\), each of the intervals \(\{s\mp x_j\bmod L:0<s<T\}\), at a fixed sign, is a circular arc of length \(T\). For distinct \(j\) these arcs have pairwise disjoint interiors because the smallest gap between consecutive emitter positions around the circle is precisely the smallest positive circular pair-distance \(d_x\). Also \(T<L\), so each arc itself folds injectively up to endpoints. Thus within each sign at almost every \(u\) at most one summand in (1) is nonzero, and no interference terms occur in the integral:
\[
 \int_0^L|\mathcal{F}_\pm v(u)|^2\,du=\sum_j\int_0^T|v_j(s)|^2ds\le T .
\]
Both signs attain \(T\) for any unit path. This gives (5). The one-emitter case \(T\le L\) follows either by the same reasoning or from (4).

## 9. Scope and direct antecedents

The closed-waveguide dispersion and coupling used in this note are directly antecedent in [LFG+21, Eqs. (1)–(4)], which studies stable dressed states in the one-excitation model and its self-energy. Lonigro's source [L] proves eventual approximate controllability on the incommensurate closed waveguide and amplitude-independent speed bounds for individual field test vectors (Proposition 2, Eq. (42)–(43)). The earlier companion [S] proves bounded-time norm compactness, the sharp cutoff exponent \(M^{-1/2}\), and exact asymptotic transfer singular-value bounds for individual longitudinal mode pairs; its Bessel estimate, weak scalar field equation and emitter spectral concentration are direct ingredients here. The new claim is the *exact coefficient* of the supremal total high-frequency tail norm squared, including both directions and all modes past the cutoff, with the positive-time folding formula and its stated closed-form regimes. We make no general novelty claim for Fourier Parseval, separated-frequency estimates, simultaneous torus recurrence, or finite-dimensional control of a prescribed smooth unit path; these elementary ingredients were supplied with proofs. The previous own same-source infinite-waveguide embedded bound-state work is a different sector and geometry, credited in [S].

The mathematical control class in (3) allows arbitrary emitter Hermitian matrices and arbitrarily large instantaneous detuning. Source [L, §3.2] notes that small drive amplitudes matter for the validity of the rotating-wave approximation in physical implementations. The upper bound remains valid upon restricting to weak or diagonal controls, but the lower construction is not asserted for these restrictions except the one-emitter diagonal case in its unrestricted amplitude class. This is a mathematical theorem on the exact one-excitation Friedrichs–Lee model, not a hardware or high-detuning physical performance claim. No claim is made about finite-amplitude experimental control, continuous-spectrum waveguides, or higher excitations.

## References

[L] Davide Lonigro, *Rank-one quantum control in infinite dimensions with application to closed waveguides*, arXiv:2612.48969v1, 30 December 2026. https://arxiv.org/abs/2612.48969v1. Source §3.2 Eq. (35), Lemma 5, Theorem 2, Proposition 2 and §4.1.

[S] Blake Stone, *Finite-time compactness and sharp high-mode transfer in a closed quantum waveguide*, 31 December 2026, accompanying exact manuscript. Its Proposition-style tail, field equation, and compressed resolvent are used as expressly indicated.


[LFG+21] Davide Lonigro, Paolo Facchi, Andrew D. Greentree, Saverio Pascazio, Francesco V. Pepe, Domenico Pomarico, *Photon-emitter dressed states in a closed waveguide*, Phys. Rev. A 104 (2021), 053702. https://arxiv.org/abs/2103.10926. Primary Eqs. (1)–(4), rotating-wave and stable-state spectral framework.
