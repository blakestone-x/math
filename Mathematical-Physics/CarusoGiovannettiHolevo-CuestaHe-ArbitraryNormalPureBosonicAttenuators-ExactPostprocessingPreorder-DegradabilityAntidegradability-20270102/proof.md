# Exact postprocessing order of bosonic attenuators with arbitrary normal pure environments

## Abstract

We characterize when one fixed pure-environment bosonic attenuator is obtainable from another by an arbitrary quantum output channel. For any finite number of mode pairs (the transmissivity being common to all pairs), arbitrary normal pure environment states and \(0<\tau_1,\tau_2<1\), the result is exact: increasing the transmissivity by output postprocessing is impossible; at equal transmissivity, comparison is possible if and only if the two pure environments differ by a phase-space displacement; decreasing the transmissivity is possible if and only if both pure environments are Gaussian with the same covariance. There is no environmental energy or nonvanishing-characteristic-function assumption. The proof first twirls an arbitrary degrading map over phase-space translations, takes a pointwise ultraweak compactness limit, then uses the complete positivity of its Weyl multiplier and continuity at the origin recovered from the exact comparison. This yields a regular quantum/classical Bochner factor and reduces the problem to pure outputs of a nontrivial beam splitter or two-mode squeezer. A Bargmann product-factorization argument gives the moment-free Gaussian rigidity of the passive case; a position-distribution Darmois–Skitovich argument excludes pure amplifier outputs. As consequences, unbalanced pure-environment attenuators are degradable or antidegradable exactly on the corresponding side of one half with pure Gaussian environment; all non-Gaussian pure environments are neither at every unbalanced transmissivity. At balance the already established displaced-parity classification is recovered. Failure of exact comparison also implies a strictly positive separation in every positive energy-constrained channel comparison distance. This is a structural channel-order theorem; it does not assert that every non-antidegradable infinite-support channel has positive quantum capacity.

## 1. Channels, comparison and theorem

Let \(\mathcal H=L^2(\mathbb R^s)\) be the oscillator Hilbert space of \(s\ge1\) modes, and let \(\mathcal Z=\mathbb R^{2s}\) be its phase space. Use the Weyl convention
\[
 W(z)W(w)=e^{-i\omega(z,w)/2}W(z+w),\quad W(z)^*=W(-z),
 \qquad \omega((q,p),(q',p'))=q\cdot p'-p\cdot q' .
 \tag{1}
\]
For a normal state (positive trace-class operator of trace one) \(\sigma\), write \(\chi_\sigma(z)=\operatorname{Tr}(\sigma W(z))\). This is continuous, satisfies \(\chi_\sigma(0)=1\), and determines the state uniquely. In particular it is nonzero in some neighborhood of zero, whether or not it is nonzero elsewhere. For \(x\in\mathcal Z\), the displacement of a state is \(\operatorname{Ad}_{W(x)}(\sigma)=W(x)\sigma W(x)^*\).

For \(0<\tau<1\), \(T=\sqrt\tau\), \(R=\sqrt{1-\tau}\), the bosonic attenuator \(\Phi_{\tau,\sigma}\) is the channel obtained by applying the real passive mixing with input amplitudes \(a,b\) and outputs \(Ta+Rb,-Ra+Tb\), preparing the second input in \(\sigma\), then keeping the first output. The characteristic formula and Heisenberg adjoint are
\[
 \chi_{\Phi_{\tau,\sigma}(\rho)}(z)=\chi_\rho(Tz)\chi_\sigma(Rz),
 \qquad
 \Phi_{\tau,\sigma}^*(W(z))=\chi_\sigma(Rz)W(Tz).
 \tag{2}
\]
All channels on trace-class operators below are normal in the sense that their adjoints on bounded operators are ultraweakly continuous. No Gaussian restriction is placed on a postprocessing channel. The environmental state is arbitrary normal pure, not necessarily finite-energy or finitely supported.

**Theorem 1 (complete postprocessing order).** Let \(\sigma_1,\sigma_2\) be normal pure states on the same finite number \(s\) of oscillator modes, and \(0<\tau_1,\tau_2<1\). There exists a normal CPTP map \(\mathcal D\) with
\[
 \Phi_{\tau_2,\sigma_2}=\mathcal D\circ\Phi_{\tau_1,\sigma_1}
 \tag{3}
\]
if and only if one of the following cases holds:

* \(\tau_2=\tau_1\), and \(\sigma_2\) is a displacement of \(\sigma_1\).
* \(\tau_2<\tau_1\), and \(\sigma_1,\sigma_2\) are pure Gaussian states with identical covariance matrices (their means can differ).

In particular (3) is impossible whenever \(\tau_2>\tau_1\), regardless of the two pure environment states. In the equal-transmissivity case a single displacement on the receiver implements comparison. In the decreasing case a Gaussian attenuator with the gain ratio and a suitable pure Gaussian environment implements it.

Identical covariance is meant in the same fixed physical phase-space coordinates of the two channels. A pure Gaussian state is a displacement of a pure centered squeezed multimode vacuum, with covariance characterized by this symplectic structure; no finite-energy condition has been assumed in the theorem, but the necessity forces that condition in the Gaussian case.

**Corollary 2 (degradability and antidegradability).** For pure \(\sigma\), the actual Stinespring complement is the second oscillator output. After applying parity to that output the complement becomes \(\Phi_{1-\tau,\Pi\sigma\Pi}\), where \(\Pi W(z)\Pi=W(-z)\). Thus:

* At \(0<\tau<1/2\), \(\Phi_{\tau,\sigma}\) is antidegradable if and only if \(\sigma\) is pure Gaussian, and is never degradable.
* At \(1/2<\tau<1\), it is degradable if and only if \(\sigma\) is pure Gaussian, and is never antidegradable.
* At \(\tau=1/2\), degradability and antidegradability both hold if and only if \(\sigma\) is invariant under parity about a phase-space point.

The balanced statement has already been established in the direct prior [1] for single-mode antidegradability and in our general arbitrary-normal pure balanced capacity classification [2]; we recover it as the equal-gain comparison case but make no fresh priority claim on it. The usual Gaussian vacuum/squeezed-vacuum degradability thresholds are also classical [3]. The novel target here is the full arbitrary pure-environment postprocessing order on both sides of balance, which is stronger than those special classifications. In particular for every non-Gaussian pure environment and every unbalanced strictly positive transmissivity the channel is neither degradable nor antidegradable.

**Corollary 3 (strict approximate separation).** If (3) fails, then for every \(E>0\),
\[
 \inf_{\mathcal D\ {\rm normal\ CPTP}}
 \|\Phi_{\tau_2,\sigma_2}-\mathcal D\circ\Phi_{\tau_1,\sigma_1}\|_{\diamond,E}>0,
 \tag{4}
\]
where the norm is the energy-constrained diamond norm using total signal photon number and arbitrary finite reference, with the supremum over input states of mean signal energy at most \(E\). The same conclusion holds even if the supremum is restricted to unentangled input states without any reference; no explicit numerical separation constant is asserted. Consequently a pure non-Gaussian environment's failure of (anti)degradability at each fixed unbalanced \(\tau\) cannot be approximated arbitrarily well even on a fixed positive-energy input set.

We prove these statements below. In particular the comparison theorem does not rely on information-theoretic capacity assumptions or an implication from non-antidegradability to positive quantum capacity.

## 2. Reduction of arbitrary comparisons to Weyl multipliers

Write \(\mathcal A_j=\Phi_{\tau_j,\sigma_j}\), \(T_j=\sqrt{\tau_j}\), \(R_j=\sqrt{1-\tau_j}\) and \(k=T_2/T_1>0\). Suppose (3) holds. The source and target channel have displacement covariance:
\[
 \mathcal A_j\circ\operatorname{Ad}_{W(x)}
   =\operatorname{Ad}_{W(T_jx)}\circ \mathcal A_j .
 \tag{5}
\]
This identity is also immediate from (2) and the Weyl phase.

For \(y\in\mathcal Z\), form the normal CPTP map
\[
 \mathcal D_y
 =\operatorname{Ad}_{W(-ky)}\circ\mathcal D\circ\operatorname{Ad}_{W(y)}.
 \tag{6}
\]
Since \(T_1>0\), apply (5) with \(x=y/T_1\); it gives
\[
 \mathcal D_y\circ\mathcal A_1
 =\operatorname{Ad}_{W(-ky)}\circ\mathcal D\circ\mathcal A_1
        \circ\operatorname{Ad}_{W(y/T_1)}
 =\mathcal A_2
 \tag{7}
\]
for every \(y\).

Average the adjoints \(\mathcal D_y^*\) over the symmetric boxes \(Q_n=[-n,n]^{2s}\) with their normalized Lebesgue measures. For each \(A\in\mathcal B(\mathcal H)\), this defines a bounded operator \(\Lambda_n^*(A)\) by its weak matrix elements (equivalently ultraweak integral). The integrands are bounded by \(\|A\|\) and weakly continuous in \(y\): unitary translations are strongly continuous, and the fixed map \(\mathcal D^*\) is normal. Each average is UCP by testing positivity of arbitrary finite operator matrices against vectors and integrating. Equation (7) gives \(\mathcal A_1^*\Lambda_n^*=\mathcal A_2^*\), using normality of \(\mathcal A_1^*\) to pass the finite integral.

The product of the ultraweak-compact balls \(\{B:\|B\|\le\|A\|\}\) indexed by \(A\in\mathcal B(\mathcal H)\) is compact (Banach–Alaoglu and product compactness). Take a subnet with a pointwise ultraweak limit \(\Lambda^*\). The limit is linear, unital and completely positive because finite operator-matrix positivity is weak-operator closed. Passing (7) by normality of \(\mathcal A_1^*\) yields
\[
 \mathcal A_1^*\circ\Lambda^*=\mathcal A_2^*.
 \tag{8}
\]
We do **not** assume the limit is normal. That matters: arbitrary amenable-group averages of normal maps need not have normal limits.

For each fixed displacement \(v\), shifting the averaging box by \(v\) changes the averaged image of \(A\) in norm by at most \(2\|A\||Q_n\triangle(Q_n+v)|/|Q_n|\), which tends to zero. This estimate follows directly by writing the two integrals on their intersection and bounding the remaining pieces in operator norm. From (6), composition of translations shifts the parameter \(y\) (projective Weyl phases cancel in conjugation), so the limit has the covariance
\[
 \operatorname{Ad}_{W(-v)}\circ\Lambda^*
       \circ\operatorname{Ad}_{W(kv)}=\Lambda^* .
 \tag{9}
\]
Conjugations are normal, so (9) passes to the limit.

Apply (9) to a Weyl operator \(W(z)\). Because
\(\operatorname{Ad}_{W(v)} W(z)=e^{-i\omega(v,z)}W(z)\),
the operator \(\Lambda^*(W(z))\) transforms under \(\operatorname{Ad}_{W(v)}\) in exactly the same phase character as \(W(kz)\). The quotient \(\Lambda^*(W(z))W(kz)^*\) therefore commutes with all Weyl operators. The irreducibility of the regular Schrödinger Weyl representation implies that the quotient is scalar. Thus
\[
 \Lambda^*(W(z))=f(z)W(kz),\qquad f(0)=1,\quad |f(z)|\le1 .
 \tag{10}
\]
The last bounds follow from unitality and operator-norm contraction of UCP. Apply (8) and (2) to (10). Since \(T_1k=T_2\) and Weyl operators are nonzero unitaries,
\[
 \chi_{\sigma_2}(R_2 z)=\chi_{\sigma_1}(R_1 k z)\,f(z).
 \tag{11}
\]
In a neighborhood of zero \(\chi_{\sigma_1}(R_1kz)\ne0\), hence \(f(z)=\chi_{\sigma_2}(R_2z)/\chi_{\sigma_1}(R_1kz)\) there. In particular \(f\) is continuous at the origin. We never form a ratio at possible zeros away from the origin.

This gives a multiplier rather than an asserted normal limit map, which is enough for the next step. It also avoids any injectivity or inverse-channel assumption about \(\mathcal A_1\).

## 3. Quantum Bochner and environmental factorization

We derive the exact positive-type condition. For arbitrary \(z_1,\ldots,z_n\in\mathcal Z\), the operator matrix \([W(z_i)^*W(z_j)]_{ij}\) is positive; it is the Gram matrix of a row of operators. Complete positivity of \(\Lambda^*\) and (1), (10) yield a positive operator matrix with entries
\[
 f(z_j-z_i)e^{i\omega(z_i,z_j)/2}W(k(z_j-z_i)).
\]
Conjugate by the diagonal unitaries \(W(kz_i)\) (left) and \(W(kz_j)^*\) (right), using \(W(k(z_j-z_i))=e^{-ik^2\omega(z_i,z_j)/2}W(kz_i)^*W(kz_j)\). The result is a scalar matrix times the identity, so
\[
 \left[f(z_j-z_i)e^{i(1-k^2)\omega(z_i,z_j)/2}\right]_{i,j=1}^n
 \succeq0 .
 \tag{12}
\]
This is the regular positive-type condition for a Weyl characteristic function with symplectic form \((1-k^2)\omega\).

If \(k<1\), ordinary finite-mode quantum Bochner implies
\[
 f(z)=\chi_\eta(\sqrt{1-k^2}\,z)
 \tag{13}
\]
for a normal state \(\eta\) on \(\mathcal H\). If \(k>1\), choose the fixed anti-symplectic map \(Z(q,p)=(-q,p)\), so \(\omega(Zz,Zw)=-\omega(z,w)\). The same theorem with the sign of the form reversed gives
\[
 f(z)=\chi_\eta(\sqrt{k^2-1}\,Zz)
 \tag{14}
\]
for a normal state \(\eta\). If \(k=1\), classical Bochner gives a probability measure \(\mu\) on \(\mathcal Z\) with \(f(z)=\int e^{-i\omega(x,z)}\,d\mu(x)\), using the nondegenerate form to identify the dual additive group; the minus sign is merely the convention for parametrizing the measure.

For precision about regularity in these applications, a normalized function satisfying (12) defines a positive functional on the algebraic Weyl relations for that symplectic form; its GNS vector gives that function as a matrix coefficient. Continuity at the origin implies strong continuity of the corresponding Weyl representation on its cyclic dense span: the squared difference of nearby-translated cyclic vectors is obtained from \(2-2\Re f(z)\), and conjugation by other Weyls multiplies the scalar phase by a continuous factor. Thus the representation is regular. For a finite-dimensional nondegenerate symplectic form, the Stone–von Neumann theorem realizes every regular representation as copies (a multiplicity space) of the Schrödinger representation, and a cyclic unit vector gives a trace-class density operator on the latter by partial trace over the multiplicity space. This is the normal-state form of quantum Bochner used for (13)–(14). In the degenerate zero-form case the same continuity and positive-definiteness give the ordinary classical Bochner probability measure. This explains why the originally possibly nonnormal twirl has produced a genuinely normal quantum or classical noise factor without assuming anything about the behavior of \(f\) at zeros of \(\chi_{\sigma_1}\).

Let
\[
 a=\frac{R_1 k}{R_2}>0 .
\]
The identity
\[
 1-a^2=\frac{1-k^2}{R_2^2}
 \tag{15}
\]
uses \(R_j^2=1-T_j^2\) and \(T_1^2 k^2=T_2^2\). Put \(u=R_2 z\) in (11). If \(\tau_2<\tau_1\) then \(k<1,a<1\), and
\[
 \chi_{\sigma_2}(u)
 =\chi_{\sigma_1}(a u)\chi_\eta(\sqrt{1-a^2}\,u).
 \tag{16}
\]
This says exactly that \(\sigma_2\) is the first output of a nontrivial passive beam splitter with product input states \(\sigma_1,\eta\). If \(\tau_2>\tau_1\) then \(k>1,a>1\), and
\[
 \chi_{\sigma_2}(u)
 =\chi_{\sigma_1}(a u)\chi_\eta(\sqrt{a^2-1}\,Zu).
 \tag{17}
\]
This is exactly the output characteristic function of a phase-insensitive two-mode-squeezing amplifier with input \(\sigma_1\), environmental state \(\eta\) and amplitude gain \(a>1\). In the physical quadrature notation \(W(q,p)=e^{i(pQ-qP)}\), this amplifier has the first output \(Q_B=aQ_A+\sqrt{a^2-1}Q_F\), \(P_B=aP_A-\sqrt{a^2-1}P_F\) on every mode pair, giving \(Z(q,p)=(-q,p)\) in (17). The complementary positions are \(Q_C=\sqrt{a^2-1}Q_A+a Q_F\). These are the standard real symplectic two-mode-squeezer relations and do not presume that \(\eta\) is Gaussian.

Finally at \(\tau_1=\tau_2\), \(k=a=1\) and \(f(u/R_2)\) is an ordinary characteristic function. Thus
\[
 \sigma_2=\int \operatorname{Ad}_{W(x)}(\sigma_1)\,d\nu(x)
 \tag{18}
\]
for a probability measure \(\nu\), up to the harmless sign convention and scale change \(x\mapsto\pm x/R_2\) in the measure. The integral is a trace-class state: the displacement orbit is trace-norm continuous, the trace-one positive integrands are uniformly bounded in trace norm, and integration against a probability measure gives a well-defined Bochner integral. The characteristic functions agree with (11) at all \(u\), hence the states agree. This factorization is valid for all normal environments (not only pure ones) when an exact comparison exists; purity is crucial in the following section.

## 4. The pure-output rigidity of the passive and active mixers

We give the needed exact pure-state statements, including their hypotheses and the absence of energy assumptions.

**Lemma 1 (passive rigidity, moment-free).** A nontrivial beamsplitter with the same real nonzero mixing coefficients on any fixed finite number of mode pairs maps a product of two pure normal inputs to a product pure output only if both input vectors are pure Gaussian with the same centered covariance matrix. In this case both output centered covariances are the same as the inputs'. This is the pure special case of the quantum Darmois–Skitovich theorem [4]; the following direct Bargmann proof requires no moments.

Proof. In the holomorphic Bargmann representation, input vectors are nonzero entire functions \(F\) and \(G\) of \(s\) complex variables, square-integrable with Gaussian measure. The corresponding output functions \(H,J\), also nonzero entire, satisfy
\[
 F(cz-dw)\,G(dz+cw)=H(z)\,J(w),
 \qquad c,d>0,\ c^2+d^2=1 .
 \tag{19}
\]
This follows from the Bargmann action of the real beam splitter, first for finite Fock polynomials and then for the entire functions by Hilbert-space unitarity/continuous evaluation in the reproducing kernel Bargmann space (equivalently from the action on creation operators). Choose \(u_0,v_0\) with \(F(u_0),G(v_0)\ne0\) and set \(z_0=cu_0+dv_0,w_0=-du_0+cv_0\). Equation (19) gives \(H(z_0),J(w_0)\ne0\). Local nonvanishing at these points permits holomorphic logarithms of all four functions on suitably small neighborhoods. One may either differentiate the logarithmic identity modulo its constant \(2\pi i\) branch difference, or use their logarithmic derivatives, giving for all \(1\le i,j\le s\)
\[
 -cd\,\partial_{u_i}\partial_{u_j}\log F(u)
 +cd\,\partial_{v_i}\partial_{v_j}\log G(v)=0,
 \quad u=cz-dw,\quad v=dz+cw .
 \tag{20}
\]
The change of variables is invertible. The identity therefore holds over a product of neighborhoods of \(u_0\) and \(v_0\), and varying \(u,v\) independently shows that the two logarithmic Hessians are one common constant symmetric complex matrix \(A\).

Integrating the constant Hessians on connected smaller polydisks gives quadratic exponentials for both functions there. By the identity theorem for entire functions in several complex variables, each equality extends across the whole \(\mathbb C^s\). Thus
\[
 F(u)=C_F e^{u^T A u/2+b_F^T u},\qquad
 G(v)=C_G e^{v^T A v/2+b_G^T v}
 \tag{21}
\]
with nonzero constants, arbitrary linear terms and the **same** quadratic coefficient \(A\). There was no assumption that any Bargmann function was globally nonvanishing; that condition follows from (21).

For completeness, Takagi factorization of the complex symmetric matrix \(A\) gives singular values \(r_j\ge0\) after a unitary coordinate change. The Gaussian Bargmann norm of (21) is a product of real Gaussian integrals with quadratic exponents \(-(1-r_j)x_j^2-(1+r_j)y_j^2\) and real linear terms. Finiteness forces every \(r_j<1\): \(r_j>1\) gives growth in one real coordinate and \(r_j=1\) leaves an integral of the exponential of a linear function on the whole real axis, which always diverges. Therefore the functions (21) are exactly pure Gaussian squeezed-vacuum Bargmann functions up to displacement. This standard identification follows, for example, by the unitary Takagi rotation and single-mode squeezed-vacuum functions \(C\exp(r_j z_j^2/2)\); displacement realizes all linear coefficients because the real-linear map \(\alpha\mapsto\alpha-A\bar\alpha\) is invertible when \(\|A\|<1\). The shared \(A\) determines the centered covariance, which is unaffected by the linear displacement. Finally direct expansion of the exponent of the product in (19) cancels the cross term because \(A\) is identical on both sides and \(c^2+d^2=1\), leaving the same quadratic coefficient \(A\) in both output variables. This proves all claims of the lemma.

**Lemma 2 (active impossibility).** A nontrivial two-mode-squeezing amplifier with amplitude gain \(a>1\), applied pairwise to two normal pure \(s\)-mode inputs, cannot produce a product pure output.

Proof. Let \(b=\sqrt{a^2-1}>0\). For any single paired mode, the two input position measurement outcomes \(X,Y\) are independent real random variables because the inputs are a product across the two subsystems. Both distributions are absolutely continuous: for a normal state's spectral decomposition this follows from its pure-state \(L^2\) wave-function position density and integration over the other coordinates. In particular neither is a point mass. The two output position observables are the commuting linear combinations \(a X+bY\) and \(bX+aY\) in their joint spectral distribution, by the symplectic amplifier relation above. If the joint output were a product, these two output random variables would be independent. The classical Darmois–Skitovich theorem [5] says that if two linear forms of independent real random variables are independent, every variable with nonzero coefficients in both forms is Gaussian (degeneracy permitted). Here all four coefficients are nonzero. Thus \(X,Y\) are Gaussian, hence have finite variances, and absolute continuity excludes zero variance. But independence of their linear forms requires zero covariance, whereas
\[
 \operatorname{Cov}(aX+bY,bX+aY)
       =ab(\operatorname{Var} X+\operatorname{Var} Y)>0 .
\]
The contradiction proves the result. No finite moments had to be assumed: the classical independence theorem furnished them. This also gives a direct way to exclude product pure amplifier outputs without using a Gaussianity theorem for arbitrary active multimode unitaries.

We now apply these lemmas to (16)–(18). If a state \(\eta\) is mixed, its normal density operator has a countable spectral decomposition into pure states with positive weights summing to one (zero weights omitted). If the first output of a channel's product input with this mixture is a pure state \(\sigma_2\), each pure spectral component must yield exactly the same pure first output: test the positive sum against the orthogonal complement of the rank-one support of \(\sigma_2\), and each summand has zero expectation there. A density operator supported on a rank-one subspace is uniquely that pure state. The input \(\sigma_1\) is also pure. For each selected pure component the global unitary output is a pure bipartite vector; purity of one marginal implies a product vector (Schmidt rank one). Hence the passive and active pure-state lemmas apply even though \(\eta\) in (16) or (17) need not initially be pure.

If \(\tau_2<\tau_1\), (16) and Lemma 1 force \(\sigma_1\) and \(\sigma_2\) both Gaussian with the same centered covariance. If \(\tau_2>\tau_1\), (17) and Lemma 2 give a contradiction. For equal transmissivities, (18) is a probability mixture of displacements of the pure \(\sigma_1\). Testing its pure average \(\sigma_2\) against the complement of its support shows that \(\operatorname{Ad}_{W(x)}(\sigma_1)=\sigma_2\) almost everywhere under \(\nu\), hence in particular for some \(x\). This proves all necessity claims of Theorem 1, including the absence of gain increases even with different environments.

## 5. Sufficiency and the (anti)degradable cases

If \(\tau_1=\tau_2\) and \(\sigma_2=\operatorname{Ad}_{W(v)}(\sigma_1)\), (2) implies directly that the receiver displacement \(W(R_1v)\) implements (3). This is simply beam-splitter displacement covariance on the environmental input.

If \(\tau_2<\tau_1\) and both environments are pure Gaussian with identical covariance \(V\), choose a pure Gaussian state \(\eta\) of the same covariance and a mean chosen so that \(a\) times the mean of \(\sigma_1\) plus \(\sqrt{1-a^2}\) times the mean of \(\eta\) is the mean of \(\sigma_2\). Such a displacement exists because \(a<1\). The covariance of the first beam-splitter output of these two states equals \(a^2 V+(1-a^2)V=V\). Therefore the output is exactly \(\sigma_2\), establishing (16). The normal CPTP attenuator with amplitude gain \(k<1\) and environment \(\eta\) has the multiplier (13). By (15)–(16) its composition with \(\mathcal A_1\) has (11), hence equals \(\mathcal A_2\) on all inputs by characteristic uniqueness. This supplies an explicit ordinary Gaussian postprocessing channel and proves sufficiency.

For Corollary 2, recall that the actual complement for pure \(\sigma\) corresponds to the second beam-splitter output alone; no purifying environmental mode needs to be retained. In the convention (2) its input displacement gain is \(-R\). Conjugating that output by parity changes both its displacement sign and its environmental characteristic sign, giving \(\Phi_{1-\tau,\Pi\sigma\Pi}\) with positive input gain \(R\). Degradability of the original channel is equivalent to comparison from \(\Phi_{\tau,\sigma}\) to this parity-reflected complement; antidegradability reverses the comparison. If \(\sigma\) is pure Gaussian, \(\Pi\sigma\Pi\) has the same centered covariance, with negative mean. Theorem 1 then gives precisely the asserted direction for \(\tau\ne1/2\), and rules out the opposite direction for every pure environment. If \(\sigma\) is non-Gaussian, Theorem 1 excludes both comparisons at unbalanced transmissivities.

At \(\tau=1/2\), the equal-gain comparison condition is that \(\Pi\sigma\Pi\) and \(\sigma\) are displacement equivalent. This is equivalent to invariance under parity about a point: if \(\Pi\sigma\Pi=W(v)\sigma W(v)^*\), then \(W(-v)\Pi\) fixes \(\sigma\), and \(W(-v)\Pi=W(-v/2)\Pi W(-v/2)^*\) up to an irrelevant scalar phase. Conversely invariance under that displaced parity gives the displacement equality. The displacement relation is symmetric, so both comparison directions hold (indeed the channels are related by an output displacement). This recovers the prior balanced criterion [1,2]. The theorem concerns only the strict range \(0<\tau<1\); at the endpoints replacement and identity are elementary, and the stated formula does not divide by a vanishing amplitude.

The resulting (anti)degradability theorem extends the ordinary Gaussian-channel thresholds to the full arbitrary normal pure environment family. A mixed environment would have a purifying register in the actual complement, and the pure-state argument in Section 4 would no longer apply; no such general mixed-environment AD classification is asserted. The comparison theorem also does not alone settle unassisted quantum capacity outside the degradable/antidegradable classes.

## 6. Strict approximate separation at positive energy

Define, for a linear trace-preserving channel difference \(\Delta\),
\[
 \|\Delta\|_{\diamond,E}
 =\sup_{\rho_{AR}:\operatorname{Tr}(N_A\rho_A)\le E}
     \|(\Delta\otimes\operatorname{id}_R)(\rho_{AR})\|_1
\]
with finite reference \(R\) arbitrary, and \(N_A\) the total signal photon-number operator. The proof below works for the weaker seminorm with one-dimensional reference. Suppose contrary to (4) that there exists a sequence \(\mathcal D_n\) of normal CPTP postprocessors whose comparison error tends to zero on all input states of mean energy at most \(E\), uniformly in trace norm. In particular the error at vacuum tends to zero. For any state \(\rho\) of finite mean signal energy \(M\), choose a fixed \(0<\lambda\le1\) with \(\lambda M\le E\). The mixture \(\rho_\lambda=\lambda\rho+(1-\lambda)|0\rangle\langle0|\) is admissible. By linearity the error at \(\rho\) is bounded by the error at \(\rho_\lambda\) plus \(1-\lambda\) times the error at vacuum, all divided by \(\lambda\). It therefore tends to zero for every fixed finite-energy input. Finite-energy states are trace-norm dense in the normal state space, by normalized photon-cutoff compression. Since all maps involved are CPTP, their differences have trace-norm Lipschitz bound at most two on Hermitian operators. Approximation by a fixed cutoff followed by \(n\to\infty\) gives convergence of the comparison error at **every** normal input state, not just finite-energy ones.

We must preserve enough regularity for the covariant twirling argument. Rather than averaging any possibly nonnormal limit map, average the approximating normal maps over successively larger boxes. Explicitly, index the maps \(\mathcal D_n^*\) and for each \(n\) take the normalized box average \(\Lambda_n^*\) of the translates in (6) over \(Q_n=[-n,n]^{2s}\), after passing to a sufficiently accurate subsequence \(m(n)\) as follows. We need (8) in the limit. For a fixed normal input \(\rho\), fixed bounded test \(A\), and a fixed box \(Q_n\), the untranslated comparisons converge pointwise on the compact trace-norm orbit \(\{\operatorname{Ad}_{W(y/T_1)}\rho:y\in Q_n\}\). The convergence is uniform there: each channel difference has Lipschitz bound two, and the orbit is compact by trace-norm continuity and compactness of \(Q_n\), hence has finite nets. Thus after any fixed finite list of normal inputs one can choose \(m(n)\) so that the translates' comparison errors, uniformly over \(y\in Q_n\), are at most \(1/n\) for these inputs. Use the first \(n\) of a countable trace-norm dense family of normal input states (trace class on this separable Hilbert space is separable), and choose one \(m(n)\) for all of them. The averaged normal adjoints over \(Q_n\) then have comparison error tending to zero on every state in the dense family and, by the same Lipschitz bound, on every normal state. The covariance limit argument with box boundaries is independent of which normal map is averaged, since each is UCP and the bound is in operator norm. Taking a pointwise ultraweak subnet limit of these averaged maps therefore yields a covariant UCP map satisfying (8)–(9).

This simultaneous dense-family/box choice avoids any assumption that a possibly nonnormal map has continuous translates. From the covariant UCP limit, Sections 2–4 reconstruct \(f\), its regular Bochner factor, and the **same necessary alternatives** of Theorem 1. Section 5 then supplies a normal comparator. This contradicts failure of (3). Hence the infimum of the nonnegative error in (4) cannot be zero, proving strict separation. No compactness in the energy-constrained diamond norm and no continuity of nonnormal maps was assumed.

## 7. Scope and source boundary

The usual pure Gaussian attenuator degradability and antidegradability thresholds are known [3]. Caruso's earlier thesis [9, p. 81, footnote 4] explicitly records the composition identity for two beam splitters or two amplifiers even with non-Gaussian environments, folding the environment via an additional mixing operation. We credit this composition mechanism; our new step is the structural reduction of arbitrary output postprocessing followed by the exact pure-state comparison classification. Holevo's theory of linear bosonic maps [6] supplies the quantum Bochner multiplier language, which is a standard antecedent; our argument reduces an unrestricted comparison to that language even at characteristic zeros and without a normal invariant-mean limit. The quantum Darmois–Skitovich theorem [4] already gives Gaussian rigidity for independent product inputs/outputs under nontrivial passive mixing. We credit that theorem and provide an elementary pure-state Bargmann derivation without moment hypotheses. The active impossibility reduces to the classical Darmois–Skitovich theorem [5], also standard. The balanced pure-env result is already established [1,2] and is not a novelty claim. The finite ideal and cat/Fock capacity results [7,8] address positivity by explicit coding witnesses, whereas the present structural theorem requires neither finite supports nor coding; it does not settle positivity for arbitrary pure non-Gaussian environments. This distinction is important: non-antidegradability is not, in general, a proof of positive quantum capacity.

Our comparison theorem assumes input/output mode counts equal to the same fixed finite \(s\), with the scalar transmissivity applied on every mode pair. It permits arbitrary multimode correlations within each fixed normal pure environment. It does not address anisotropic/mode-dependent gains or changes of mode count. Mixed environment comparison may have nontrivial examples beyond our pure-state alternatives.

## References

[1] Z. He, *Antidegradability and observable shadows of balanced bosonic channels*, WRS-P001513 v1, https://worldresearchstate.com/research/papers/WRS-P001513/v/1/paper.pdf . The direct balanced single-mode structural antecedent is credited.

[2] *Exact single-use quantum-capacity classification at balanced bosonic attenuation with arbitrary normal pure environments*, January 1, 2027, https://github.com/blakestone-x/math/blob/b8c81a29afb92a2918a54e4ebfa9cb0c4fe356c3/Quantum-Information/XiongKimZhaoFei-LamiPlenioGiovannettiHolevo-He-BalancedBosonicAttenuation-ArbitraryNormalPureEnvironment-ExactSingleUseQuantumCapacityParityClassification-20270101/proof.md . All-mode arbitrary-normal pure balanced prior result.

[3] F. Caruso, V. Giovannetti, A. S. Holevo, *One-mode bosonic Gaussian channels: a full weak-degradability classification*, New J. Phys. 8, 310 (2006), https://arxiv.org/abs/quant-ph/0609013 . Pure Gaussian attenuator case and weak/complement distinction.

[4] J. Cuesta, *A stable quantum Darmois–Skitovich theorem*, arXiv:1902.05298, https://arxiv.org/abs/1902.05298 . Theorem 7 independent output from two input states under nontrivial beam splitter implies Gaussian states with equal covariance; we use the pure case and give a direct proof.

[5] G. Darmois, V. P. Skitovich, classical independence-of-linear-forms characterization of Gaussian distributions, as in A. M. Kagan, Yu. V. Linnik, C. R. Rao, *Characterization Problems in Mathematical Statistics*, Wiley (1973), Chapter on linear statistics. No moment hypothesis needed.

[6] A. S. Holevo, *Quantum Systems, Channels, Information: A Mathematical Introduction*, De Gruyter (2012), linear bosonic channels and regular quantum characteristic functions; Stone–von Neumann and quantum Bochner theorems. Also L. Lami, K. K. Sabapathy, A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, New J. Phys. 20, 113012 (2018), https://arxiv.org/abs/1806.11042 , Lemma 2 (normal-state quantum Bochner), Lemma 3 (linear-channel complete positivity), and its constructive Appendix A proof.

[7] L. Lami, M. B. Plenio, V. Giovannetti, A. S. Holevo, *Bosonic Quantum Communication across Arbitrarily High Loss Channels*, Phys. Rev. Lett. 125, 110504 (2020), https://arxiv.org/abs/2003.08895 . Tunable environment and balanced obstruction prior.

[8] *Every nontrivial finite coherent superposition unlocks bosonic quantum communication at every unbalanced transmissivity*, January 2, 2027, https://github.com/blakestone-x/math/tree/a726c7ff0f9675ef9e0d44cad6ccc02e34d19781/Quantum-Information/VossLiWangJiang-LamiPlenioGiovannettiHolevo-FiniteCoherentSuperpositionEnvironments-ExactAllTransmissivityQuantumCapacityPositivity-TwoUseUniformFiberProof-20270102 . Its positive-capacity witnesses address a different finite coherent subset. The prior finite-Fock theorem is at https://github.com/blakestone-x/math/tree/80aa3d6fa914b7c1d6d46d159529da81cba53186/Quantum-Information/LamiPlenioGiovannettiHolevo-XiongKimZhaoFei-He-BosonicFiniteFockPureEnvironments-ExactQuantumCapacityPositivityClassification-TwoUseSinglePhoton-20270101 .

[9] F. Caruso, *Quantum Information transfer over Quantum Channels*, doctoral thesis, p. 81 footnote 4 (actual PDF p. 87), https://ricerca.sns.it/retrieve/handle/11384/85840/77409/Caruso_Filippo.pdf#page=87 . General BS/BS and amplifier/amplifier composition under arbitrary environmental states explicitly credited.

Verification receipt: Director, independent prior reviewer and independent discovery reviewer separately cold HARD full 34,761-byte mathematical core. Independently reconstructed UCP nonnormal twirl and covariance, regular quantum/classical Bochner, all gain scales and signs, moment-free passive Bargmann factorization, active position Darmois–Skitovich and exact pure-component selection, sufficiency and strict energy-constrained approximate separation. Primary Cuesta Theorem 7, Caruso thesis p. 81 footnote 4, Caruso–Giovannetti–Holevo, Lami–Sabapathy–Winter Lemmas 2–3, and balanced He/previous proof antecedents explicitly credited. Independent live WRS 14,045 / AIRR 5,340 broad and exact aliases at 04:25–04:28 UTC January 2 located only distinct balanced He and unrelated strong-dephasing result, no matching full arbitrary pure modal scalar preorder. Current targeted scope GREEN (no exact broader theorem surfaced). No positive Q inference from arbitrary non-antidegradability.
