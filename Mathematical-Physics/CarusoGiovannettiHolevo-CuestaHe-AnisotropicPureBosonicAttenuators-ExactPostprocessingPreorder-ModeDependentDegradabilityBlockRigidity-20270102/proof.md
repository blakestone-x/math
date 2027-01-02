# Complete anisotropic postprocessing order for pure-environment bosonic attenuation

## Abstract

We extend the common-transmissivity pure-environment comparison theorem to arbitrary mode-dependent strictly interior transmissivities on a fixed finite set of paired modes. The exact criterion is coordinatewise and block-structural. No mode's transmissivity may increase under output postprocessing. For all modes whose transmissivity decreases, partition them by equality of the environmental transfer-amplitude ratios \(a_i=\sqrt{(1-\tau_{1,i})\tau_{2,i}/[\tau_{1,i}(1-\tau_{2,i})]}\). Both pure environments must factorize across these groups and the unchanged-transmissivity block; the factors in each decreasing group must be pure Gaussian with identical centered covariance, while the arbitrary pure unchanged-block factors must differ by a displacement. These conditions are sufficient, and no other output postprocessing works. The proof treats the radical of the completely positive Weyl multiplier's symplectic defect explicitly: a regular GNS representation splits off the nondegenerate oscillator representation and a commuting spectral measure, yielding a trace-class-valued probability density over classical displacements. Exact purity reduces that representation to a product-input passive/active mixer. Mixed holomorphic derivatives force the Gaussian block partition. No environmental moment condition is used. We obtain, in particular, the exact degradability and antidegradability classification for mode-dependent loss with arbitrary correlated pure environments. This is a structural comparison theorem, not an unrestricted capacity-positivity theorem.

## 1. Setting and theorem

Let \(\mathcal H_s=L^2(\mathbb R^s)\) for \(1\le s<\infty\), with phase space \(\mathcal Z=\bigoplus_{i=1}^s\mathbb R^2\) and Weyl convention
\[
 W(z)W(w)=e^{-i\omega(z,w)/2}W(z+w),\quad W(z)^*=W(-z),
\quad
 \omega(z,w)=\sum_i(q_i p'_i-p_i q'_i).
 \tag{1}
\]
For a normal state \(\sigma\), let \(\chi_\sigma(z)=\operatorname{Tr}\sigma W(z)\). A normal state has a positive trace-class density of trace one. We consider channels formed from independent real beam splitters on corresponding mode pairs, with a fixed, possibly correlated arbitrary normal pure environment state \(\sigma\) on all \(s\) environmental modes. Different mode pairs may have different transmissivities \(\tau_i\in(0,1)\); no equality among them is assumed. Let
\[
 T=\bigoplus_i \sqrt{\tau_i}\,I_2,\qquad R=\bigoplus_i\sqrt{1-\tau_i}\,I_2 .
\]
We write \(\mathcal A_{\boldsymbol\tau,\sigma}\) for the channel, specified by
\[
 \mathcal A_{\boldsymbol\tau,\sigma}^*(W(z))
       =\chi_\sigma(Rz)W(Tz)
 \tag{2}
\]
on its Heisenberg adjoint. Its normal Schrödinger form is the usual partial trace of the paired beam-splitter unitary. Its true complement for a pure environment is precisely the second collection of outgoing modes.

Fix two channels \(\mathcal A_j=\mathcal A_{\boldsymbol\tau_j,\sigma_j}\), \(j=1,2\), with the **same labeled mode pairs** and \(0<\tau_{j,i}<1\) for all modes. An arbitrary normal CPTP postprocessor \(\mathcal D\) may couple all receiver modes, not just the corresponding ones, but comparison means exactly
\[
 \mathcal A_2=\mathcal D\circ\mathcal A_1
 \tag{3}
\]
as maps of the fixed input system. No input unitary relabeling is allowed as part of (3).

Set
\[
 k_i=\frac{\sqrt{\tau_{2,i}}}{\sqrt{\tau_{1,i}}},\qquad
 a_i=\frac{\sqrt{1-\tau_{1,i}}\sqrt{\tau_{2,i}}}
              {\sqrt{\tau_{1,i}}\sqrt{1-\tau_{2,i}}}.
 \tag{4}
\]
Both ratios are strictly positive, compare with one in the same direction, and \(a_i=1\) exactly when the transmissivities are equal. Let \(I_0=\{i:\tau_{2,i}=\tau_{1,i}\}\), \(I_-=\{i:\tau_{2,i}<\tau_{1,i}\}\), \(I_+=\{i:\tau_{2,i}>\tau_{1,i}\}\). Partition \(I_-\) into groups \(G\) of equal \(a_i\), not necessarily equal \(\tau_{1,i}\) or equal \(\tau_{2,i}\). The tensor factors associated with these mode sets use their canonical labeled Fock spaces; factors over empty sets are omitted.

**Theorem 1 (complete anisotropic comparison).** Suppose \(\sigma_1,\sigma_2\) are arbitrary normal pure states. Then (3) admits a normal CPTP postprocessor if and only if all the following conditions hold:

(i) \(I_+=\varnothing\).

(ii) Both environment states factorize as
\[
 \sigma_j = \sigma_{j,0}\otimes \bigotimes_G \sigma_{j,G},\qquad j=1,2,
 \tag{5}
\]
with the common mode partition \(I_0\) and the groups \(G\) of equal \(a_i<1\). Factors are pure. If \(I_0\ne\varnothing\), \(\sigma_{1,0},\sigma_{2,0}\) may be arbitrary normal pure states on that block, and must differ by a displacement.

(iii) For every decreasing group \(G\), \(\sigma_{1,G},\sigma_{2,G}\) are pure Gaussian with identical centered covariance matrices (within the same fixed physical group coordinates); their mean displacements may differ.

When these conditions hold, the postprocessing can be implemented by ordinary per-mode beam splitters of amplitude gains \(k_i<1\) on \(I_-\) with a suitable Gaussian environment that may correlate modes within a group \(G\), plus an output displacement on \(I_0\). When no mode decreases, the single unchanged block contains all modes, and the criterion is the arbitrary pure displacement-equivalence theorem of [1]. When all gains are scalar on modes, the groups reduce to the scalar comparison result [1]. We make no first claim on those already proved subsets or on the conventional Gaussian thresholds.

**Corollary 2 (degradability and antidegradability).** For a pure environment \(\sigma\), write \(I_b=\{i:\tau_i=1/2\}\).

* The channel is degradable if and only if every \(\tau_i\ge1/2\), the environment factorizes across \(I_b\) and the groups of equal transmissivity \(\tau_i>1/2\), each strict-group factor is pure Gaussian, and the arbitrary pure factor on \(I_b\) is invariant under parity about a displacement center.
* It is antidegradable if and only if every \(\tau_i\le1/2\), the analogous factorization holds across \(I_b\) and the groups of equal \(\tau_i<1/2\), with each strict-group factor pure Gaussian and the arbitrary pure balanced factor displaced-parity invariant.
* In particular if some modes are strictly above and others strictly below one half, the channel is neither degradable nor antidegradable for every pure environment.

At a fully balanced list these statements recover the prior arbitrary multimode pure parity classification [2]. The covariance and factorization requirements for distinct nonbalanced groups arise from the actual arbitrary CPTP comparison, not from assuming a Gaussian degrading map.

**Corollary 3.** If the comparison is impossible, its infimum postprocessing error in the energy-constrained diamond norm is strictly positive at every \(E>0\), even on unentangled normal input states of total mean photon number at most \(E\). This is the analogue of [1]'s strict approximate separation. There is no quantitative uniform lower bound claimed.

We first derive a general exact comparison factorization for arbitrary normal environment states; the purity hypothesis is subsequently used to make the block criterion exact. In mixed environments their true complement retains a purifying register, so no general mixed-state AD classification follows.

## 2. Covariant reduction and defect form

Let \(T_j,R_j\) be the diagonal positive transfer matrices from (2), and let \(K=T_2 T_1^{-1}=\bigoplus_i k_i I_2\). Suppose (3) holds. For a phase-space displacement \(y\in\mathcal Z\), the translated postprocessor
\[
 \mathcal D_y=\operatorname{Ad}_{W(-Ky)}\circ\mathcal D\circ\operatorname{Ad}_{W(y)}
 \tag{6}
\]
also satisfies (3), by covariance under input displacement \(T_1^{-1}y\). Average the normal adjoints of (6) over normalized growing boxes and take a subnet pointwise ultraweak limit \(\Lambda^*\) of these UCP maps, exactly as in [1, Section 2]. Briefly, each value at a bounded operator lies in the ultraweak-compact operator-norm ball of the same radius, and product compactness gives a joint subnet. Linearity, unitality and finite operator-matrix positivity pass to this limit. The identity
\(\mathcal A_1^*\Lambda^*=\mathcal A_2^*\)
passes by normality of the source channel. The norm change when the box is translated by any fixed vector tends to zero by the Følner volume ratio, proving the covariance
\[
 \operatorname{Ad}_{W(-y)}\circ\Lambda^*\circ\operatorname{Ad}_{W(Ky)}
 =\Lambda^* .
 \tag{7}
\]
We do not assume that the limit \(\Lambda^*\) itself is normal.

Since \(K\) is scalar on each symplectic mode pair, \(\omega(Ky,z)=\omega(y,Kz)\). Covariance (7) implies that \(\Lambda^*(W(z)) W(Kz)^*\) commutes with all displacements \(W(y)\). Irreducibility of the Weyl representation gives
\[
 \Lambda^*(W(z))=f(z)W(Kz),\quad f(0)=1,\quad |f(z)|\le1,\qquad
 \chi_{\sigma_2}(R_2 z)=\chi_{\sigma_1}(R_1 K z) f(z).
 \tag{8}
\]
The ratio of the two normal state characteristic functions near zero shows that \(f\) is continuous at the origin; we divide nowhere else. A block matrix complete positivity test on \(W(z_i)^*W(z_j)\), conjugated with the diagonal matrix of unitaries \(W(Kz_i)\), gives that for every finite list of phase-space vectors
\[
 [f(z_j-z_i)\exp(i\,\omega_{\Delta}(z_i,z_j)/2)]_{ij}\succeq0,
 \quad
 \omega_{\Delta}(z,w)=\omega(z,w)-\omega(Kz,Kw)
   =\sum_i(1-k_i^2)\omega_i(z_i,w_i).
 \tag{9}
\]
Here the subscripts \(z_i,w_i\) in the final sum denote mode components, not the vectors in the finite-list test. Equation (9) is the defect-form quantum/classical positive-type condition. The proof is identical to the scalar calculation in [1, Section 3] with the scalar \(k\) replaced by the mode-diagonal \(K\). In particular it has no reliance on invertibility of the original channel as a linear map on states. The quantum Bochner criterion for linear bosonic multipliers is classical [3].

The new issue is that \(\omega_\Delta\) has both possible signs and also a radical. Write \(I_q=I_-\cup I_+\) for the nondegenerate quantum block, \(I_0\) for its radical. If \(Z(q,p)=(-q,p)\) is anti-symplectic, set
\[
 S_\Delta|_i=
 \begin{cases}
 \sqrt{1-k_i^2}\,I_2,&i\in I_-,\\
 \sqrt{k_i^2-1}\,Z,&i\in I_+ .
 \end{cases}
 \tag{10}
\]
Then \(\omega_\Delta(z,w)=\omega_q(S_\Delta z_q,S_\Delta w_q)\), where \(z_q\) denotes the collection of active coordinates and \(\omega_q\) their standard symplectic form. The inactive coordinates do not enter the form.

## 3. Regular quantum/classical disintegration of the multiplier

We detail the normal-state representation across the radical rather than assuming a noncompact twirl gives a normal map.

**Lemma 1 (mixed symplectic-defect representation).** Under (9), continuity at zero and \(f(0)=1\), there exists a probability measure \(\mu\) on the radical's dual phase space \(\mathcal Z_0\) and a trace-norm measurable family of normal quantum states \(\eta_x\) on \(\mathcal H_q\) (the oscillator space for \(|I_q|\) modes), defined \(\mu\)-almost everywhere, such that
\[
 f(z)=\int_{\mathcal Z_0} e^{-i\omega_0(x,z_0)}
         \operatorname{Tr}\big(\eta_x W_q(S_\Delta z_q)\big)\,d\mu(x).
 \tag{11}
\]
Here \(\omega_0\) is the standard symplectic form on the inactive phase-space coordinates, used only to identify their additive dual. If \(I_q\) is empty, the oscillator factor is the scalar space and (11) is ordinary classical Bochner; if \(I_0\) is empty, it is ordinary regular quantum Bochner with one normal quantum state.

Proof. The positive kernel condition (9) with \(f(0)=1\) defines a positive functional on the algebraic Weyl relations with defect form \(\omega_\Delta\). The GNS construction gives unitaries representing those Weyl relations, with a cyclic vector \(\Omega\) of norm one such that their expectation is \(f\). As in [1, Section 3], continuity at the origin forces strong continuity of the representation: the squared difference on \(\Omega\) follows from \(2-2\Re f(z)\), and on the dense linear span of translates of \(\Omega\) it follows by the Weyl phases, which are continuous. Uniform boundedness of the unitaries extends strong continuity to the whole GNS Hilbert space. Invertibly rescale the active coordinates by (10). The restriction to the active standard nondegenerate Weyl system is therefore a regular representation for finitely many modes. By the multiplicity form of the Stone–von Neumann theorem it is unitarily equivalent to \(W_q(u)\otimes I_{\mathcal K}\) on \(\mathcal H_q\otimes\mathcal K\). If there are no active modes, take \(\mathcal H_q=\mathbb C\).

The inactive Weyl system is an ordinary strongly continuous unitary representation of the additive group \(\mathcal Z_0\). Its members commute with the active system because the defect form vanishes on this block and between the two blocks. The irreducible active Weyl operators generate \(\mathcal B(\mathcal H_q)\), so their commutant on the product space is \(I\otimes\mathcal B(\mathcal K)\). The inactive representation thus has form \(I\otimes V(z_0)\), with \(V\) a strongly continuous unitary representation of the finite-dimensional additive real group. The joint spectral theorem for its commuting one-parameter groups gives a projection-valued measure \(M\) on \(\mathcal Z_0\) satisfying
\[
 V(z_0)=\int e^{-i\omega_0(x,z_0)}\,dM(x).
 \tag{12}
\]
If the radical is empty, let \(M\) be the one-point unit spectral measure. These facts reduce the problem to the expectation of \(W_q\otimes M\) in the GNS unit vector.

Define a positive trace-class-operator-valued measure on \(\mathcal Z_0\) by
\[
 F(A)=\operatorname{Tr}_{\mathcal K}
 \big((I\otimes M(A))|\Omega\rangle\langle\Omega|(I\otimes M(A))\big)
 \quad (A\text{ Borel}).
 \tag{13}
\]
In particular \(\mu(A)=\operatorname{Tr}F(A)=\|(I\otimes M(A))\Omega\|^2\) is a probability measure. Countable additivity for \(F\) is in trace norm: for mutually disjoint sets, the projected vectors on \(\mathcal K\) are orthogonal across sets, and each cross term vanishes against every bounded test operator \(B\otimes I\), because \(B\otimes I\) commutes with their mutually orthogonal projections. Thus finite additivity is exact in the partial trace. For a countable disjoint union use the spectral measure's strong additivity and the summable nonnegative traces of the terms, which make the finite positive partial sums trace-norm convergent, with limit satisfying the same bounded-test equality. No Hilbert-space separability of \(\mathcal K\) is needed.

Here is an explicit construction of the trace-class Radon–Nikodym density, avoiding any unstated operator-measure disintegration theorem. Choose a countable ONB \((e_i)_{i\ge1}\) of the oscillator Hilbert \(\mathcal H_q\) (or the finite basis if scalar). Every scalar complex measure \(F_{ij}(A)=\langle e_i,F(A)e_j\rangle\) is absolutely continuous with respect to \(\mu\): if \(\mu(A)=0\), positivity and zero trace give \(F(A)=0\). It is a finite complex measure by trace-norm countable additivity. More explicitly on arbitrary disjoint finite sets, \(\sum_A |F_{ij}(A)|\le\sum_A\sqrt{F_{ii}(A)F_{jj}(A)}\le1\) by Cauchy–Schwarz, so the total variation is finite. Let \(h_{ij}(x)\) be scalar Radon–Nikodym derivatives with respect to \(\mu\).

Fix one common null set outside which the countably many Hermiticity relations \(h_{ij}=\overline{h_{ji}}\), the finite rational-complex positive quadratic form inequalities, and \(\sum_i h_{ii}=1\) hold. The inequalities hold almost everywhere because each corresponding scalar measure of \(F\) is nonnegative; countable rational complex coefficient vectors are dense in each finite-dimensional coordinate space. The diagonal sum equality follows from monotone convergence for the nonnegative diagonal derivatives and \(\mu(A)=\operatorname{Tr}F(A)\) on every Borel set. At each remaining \(x\), the infinite matrix \(h_{ij}(x)\) has positive finite principal matrices with traces at most one. Each finite-coordinate quadratic form is therefore bounded by the squared Hilbert norm of its coefficient vector. By extension from the dense finitely supported vectors these entries define a positive bounded operator \(\eta_x\) on \(\mathcal H_q\) with \(\|\eta_x\|\le1\). Its diagonal sum is one, so it is positive trace class of trace one. Its finite compressions have measurable entries and converge in trace norm to \(\eta_x\) for each \(x\) (standard finite-rank compression for trace-class operators, or approximate a fixed trace-class operator by finite-rank ones). They converge in the separable trace-class space, so \(x\mapsto\eta_x\) is trace-norm measurable. Since \(\|\eta_x\|_1=1\), it is Bochner integrable on any Borel set. Entrywise RN identities now give
\[
 F(A)=\int_A\eta_x\,d\mu(x)
 \tag{14}
\]
as trace-class operators: equality against matrix entries determines the operator. On the null exceptional set the density may be set to a fixed known state without altering its integral.

Finally \(W_q(S_\Delta z_q)\) is a bounded operator, so (12)–(14) applied to its matrix element against the joint vector state give (11), first for simple scalar functions of \(x\) and then bounded measurable functions by uniform bound and scalar integration. This proves the normal quantum-state-valued representation in all cases. In particular the radical does not require a normality assumption on the earlier twirled map. The conditional normal states have been constructed explicitly from the regular representation and a countable scalar RN procedure.

## 4. The exact environmental comparison factorization

The modewise version of the scalar identity [1, eq. (15)] is
\[
 1-a_i^2=\frac{1-k_i^2}{1-\tau_{2,i}} .
 \tag{15}
\]
Put \(u=R_2 z\) in (8), use (11) and absorb the positive rescaling of the inactive dual variable into its probability measure. Let \(A=\bigoplus_i a_i I_2\), with \(a_i=1\) on \(I_0\). Let \(B\) denote the active diagonal map on \(u_q\), with \(B_i=\sqrt{1-a_i^2}I_2\) for \(i\in I_-\) and \(B_i=\sqrt{a_i^2-1}\,Z\) for \(i\in I_+\). We obtain
\[
 \chi_{\sigma_2}(u)=
 \int e^{-i\omega_0(x,u_0)}\,
 \chi_{\sigma_1}(Au)\,\chi_{\eta_x}(B u_q)\,d\mu(x),
 \tag{16}
\]
with \(\mu,\eta_x\) as in Lemma 1 after the harmless scale change (relabel the density composed with the inverse of that scaling). In (16), separate active noise states may be correlated over all active modes.

The product \(\chi_{\sigma_1}(Au)\chi_{\eta_x}(B u_q)\) is exactly the characteristic function of the first output of the following product mixer on \(\mathcal H_s\otimes\mathcal H_q\). On every active mode pair \(i\in I_-\), use a real beam splitter with amplitude transmission \(a_i\) and reflection \(b_i=\sqrt{1-a_i^2}\). On every \(i\in I_+\), use a real two-mode squeezer of amplitude gain \(a_i>1\) and coefficient \(b_i=\sqrt{a_i^2-1}>0\), so its environmental momentum signs are conjugated as in \(Z\). On \(I_0\) use identity and no ancillary mode. Prepare the source subsystem in \(\sigma_1\), the active noise subsystem in \(\eta_x\), and keep the first outgoing system including the unchanged modes. Multiply by the ordinary characteristic phase in (16), equivalently apply a displacement on \(I_0\), with a sign convention \(x\mapsto-x\) if needed (this sign is immaterial and can be absorbed in the indexing of \(\mu\)). The conditional output is a trace-class density and measurable in trace norm as a function of \(x\): \(\eta_x\) is measurable and enters a fixed normal channel contractively, and displacement of a trace-class density is jointly continuous in the displacement variable and in trace norm. The integral is thus an actual trace-class mixture. Characteristic uniqueness identifies this mixture with \(\sigma_2\).

This proves necessity of the mixed environmental factorization (16) even for arbitrary normal, possibly mixed states \(\sigma_1,\sigma_2\). Conversely if such a factorization holds for normal \(\eta_x\) and a probability measure, use the same type of mixer but on the receiver's actual output modes with gains \(k_i\) instead of \(a_i\), and scale the inactive displacements inversely to the change of variable used in (16). The scalar multiplier is (11), and direct use of (15) and the characteristic forms gives (8) for its composition with the first attenuation channel. This normal CPTP mixture is a comparison map. This converse is not needed for necessity below, but confirms that the reduction has lost no normal physical comparators. The actual purity classification will dispense with all possible classical randomization and mixed noise.

Suppose now that \(\sigma_1,\sigma_2\) are pure. From (16), almost every conditional channel output is exactly the pure density \(\sigma_2\): test the positive trace-class mixture against the orthogonal complement of its rank-one support, and use positivity and zero integral. For some such \(x\), \(\eta_x\) is a normal state. Spectrally decompose that state into pure components on the active modes. Repeating the same purity argument for the countable positive mixture shows that the selected pure component, together with pure \(\sigma_1\), yields a pure first output (before the fixed displacement, a pure displacement of \(\sigma_2\)). The full outgoing vector for these two pure inputs is pure, because the mixed passive/active operation is unitary. Its first marginal is pure, so it is a product across the full kept system (including \(I_0\)) and the entire discarded active system. We have reduced any arbitrary CPTP comparison to one such pure product-in/product-out real Gaussian mixer with the required fixed coordinate gains.

## 5. Excluding increases and deriving the Gaussian block partition

If \(I_+\ne\varnothing\), select one increased mode \(i\). The two input positions \(X,Y\) in this active pair have independent distributions, since \(\sigma_1\) and the selected pure noise component are a product across the two input systems; internal correlations within each subsystem do not alter this marginal independence. Both \(X,Y\) have absolutely continuous distributions because a position spectral measure of a normal oscillator state is absolutely continuous (use its pure \(L^2\) components and integrate over the other modes). They are not point masses. Under the two-mode squeezer, the outgoing positions are two commuting linear forms \(a_i X+b_iY\) and \(b_iX+a_iY\) with \(a_i>1,b_i>0\). The global product output makes their joint measurement independent. The classical Darmois–Skitovich theorem forces \(X,Y\) to be Gaussian, therefore have finite strictly positive variances. But the covariance of the two forms equals \(a_i b_i(\operatorname{Var}X+\operatorname{Var}Y)>0\), contradictory. This is exactly [1, Lemma 2] on a single pair; correlations between modes, or the presence of passive or inactive pairs, are irrelevant because the two selected measured positions on the distinct output subsystems must be independent under the global product. Thus \(I_+=\varnothing\). This proves the first necessary condition of the theorem, with no moments assumed.

If \(I_-=\varnothing\) as well, every mode is unchanged, (16) is merely a classical displacement mixture of \(\sigma_1\); purity gives displacement equivalence exactly as in [1]. Assume henceforth \(I_-\ne\varnothing\). We use Bargmann coordinates for the pure product-in/product-out passive mixing and prove the exact factorization. Denote inactive variables by \(e\in\mathbb C^{|I_0|}\) and active first and second output variables by \(z,w\in\mathbb C^{|I_-|}\). The environment source pure vector has nonzero entire Bargmann function \(F(e,u)\), jointly in the inactive and active input variables. The selected pure noise has nonzero entire \(G(v)\) on the active modes only. Product output before the chosen inactive displacement has nonzero entire \(H(e,z)J(w)\). Let \(C=\operatorname{diag}(a_i)_{i\in I_-}\) and \(S=\operatorname{diag}(b_i)_{i\in I_-}\), \(b_i=\sqrt{1-a_i^2}\), with all diagonal entries strictly positive and \(C^2+S^2=I\). The mixing identity is
\[
 F(e,Cz-Sw)\,G(Sz+Cw)=H(e,z)\,J(w).
 \tag{17}
\]
The passive beam-splitter Bargmann substitution is the same as in [1, Lemma 1]; inactive variables are unchanged. Its exact validity on entire Bargmann functions follows from finite-polynomial approximation by unitary rotation and continuous evaluation; no moments or nonvanishing hypotheses are made.

Choose any inputs \(e_*,u_*,v_*\) for which \(F(e_*,u_*),G(v_*)\ne0\) and map them back to corresponding \(z_*,w_*\) by the invertible block rotation. Then both \(H(e_*,z_*)\) and \(J(w_*)\) are nonzero. Holomorphic logarithms exist on small neighborhoods of these points. We differentiate logarithmic identities locally, so any branch difference is an irrelevant constant. From (17), for every inactive coordinate \(e_\ell\) and active coordinate \(w_j\),
\[
 -b_j\,\partial_{e_\ell}\partial_{u_j}\log F(e,u)=0 .
 \tag{18}
\]
There is no term from \(G\), \(H\) or \(J\) in this mixed derivative. The variables \(e,u,v\) vary independently in smaller product neighborhoods because the rotation is invertible. Since \(b_j>0\), (18) implies that \(\log F(e,u)\) splits locally as a sum of a function in \(e\) and a function in \(u\), so \(F\) factorizes locally. For explicit entire continuation, define \(F_0(e)=F(e,u_*)/F(e_*,u_*)\) and \(F_-(u)=F(e_*,u)\); the local factorization gives \(F(e,u)=F_0(e)F_-(u)\) near \((e_*,u_*)\), hence identically everywhere by the entire-function identity theorem. Both factors are nonzero and Bargmann-square-integrable: Fubini on the factorized squared modulus integral, equal to the nonzero finite norm of \(F\), forces each separate factor integral finite and nonzero. Thus the input state really tensor-factorizes across inactive and active modes. If the inactive set is empty no such factor is needed.

The mixed \(z_i,w_j\) derivatives of (17) now give, for all active \(i,j\),
\[
 -a_i b_j\,\partial_{u_i}\partial_{u_j}\log F_-(u)
   + b_i a_j\,\partial_{v_i}\partial_{v_j}\log G(v)=0 .
 \tag{19}
\]
The variables \(u,v\) are locally independent; all coefficients are nonzero. Hence each Hessian entry is constant (vary one variable with the other fixed). As in the scalar Bargmann proof, integrate locally and use entire continuation to obtain
\[
 F_-(u)=c_F e^{u^T A_F u/2+\ell_F^T u},\qquad
 G(v)=c_G e^{v^T A_G v/2+\ell_G^T v}
 \tag{20}
\]
for complex symmetric constant matrices \(A_F,A_G\). Their singular values are strictly less than one by Bargmann integrability/Takagi as in [1, Lemma 1], so they describe pure Gaussian states. No conclusion that every active mode of a pure environment is always Gaussian is being assumed; it is forced by having a pure output of this particular passive mixing.

Let \(d_i=a_i/b_i>0\). Relation (19) between the constant Hessians is
\[
 (A_G)_{ij}=\frac{d_i}{d_j}(A_F)_{ij}.
 \tag{21}
\]
Interchanging \(i,j\) and using symmetry of both matrices gives
\[
 \left(\frac{d_i}{d_j}-\frac{d_j}{d_i}\right)(A_F)_{ij}=0.
 \tag{22}
\]
Because \(d_i>0\) and \(a\mapsto a/\sqrt{1-a^2}\) is strictly increasing on \((0,1)\), entries between different values of \(a_i\) vanish in **both** matrices. Within each group of equal \(a_i\), (21) says the two blocks are identical. Thus the two Gaussian vectors in (20) factor into pure Gaussian vectors of the groups \(G\), with identical quadratic coefficients (hence equal centered covariance) in each group. The passive input factor \(F_0\) on \(I_0\) remains arbitrary.

Expanding the exponent of (20) through the substitutions \(u=Cz-Sw\) and \(v=Sz+Cw\), the cross \(z,w\) terms cancel by (19). Inside each group, \(C,S\) are scalar matrices and \(A_F=A_G\) there; consequently both output quadratic blocks equal the same shared input block, since \(a_i^2+b_i^2=1\). There are no quadratic cross terms between groups. The inactive factor \(F_0(e)\) is unchanged. The kept output therefore has centered covariance identical to the corresponding active input in each group, with arbitrary transformed linear displacement terms, and its inactive factor is the same as the source input inactive factor. The chosen classical displacement from (16) may change this inactive factor only by displacement. As this output is exactly \(\sigma_2\) after displacement, (5) and condition (iii) follow for both pure states. This proves all necessity of Theorem 1.

The partition by equality of \(a_i\), rather than \(k_i\) or either original transmissivity list, is essential in (21)–(22). It is determined by the **environmental** mixer of (16), and arises from comparing both mixed Hessian indices. For instance, several different original gains may have the same environmental transfer ratio and then their Gaussian factor is allowed to correlate those modes. Conversely an unequal pair of ratios forbids even Gaussian covariance coupling across those two subgroups for an exact pure comparison.

## 6. Sufficiency and consequences

Assume the three conditions of Theorem 1. On each decreasing group \(G\), choose a pure Gaussian noise factor \(\eta_G\) with the common centered covariance of \(\sigma_{1,G}\) and \(\sigma_{2,G}\). Since \(a_i=a_G<1\) on this group, choose its mean to solve the vector equation
\[
 m_{\sigma_{2,G}}=a_G m_{\sigma_{1,G}}+\sqrt{1-a_G^2}\,m_{\eta_G}.
 \tag{23}
\]
A displacement realizes every mean for the given pure covariance. The passive mixer within this group produces precisely the required output mean and covariance, hence \(\sigma_{2,G}\). Tensor the factors across groups on the active noise subsystem. On the unchanged group use the fixed displacement mapping \(\sigma_{1,0}\) to \(\sigma_{2,0}\). Thus the environmental factorization (16) holds with one fixed normal pure Gaussian noise and a deterministic inactive displacement. Use postprocessing mixers with the original gain ratios \(k_i<1\) (possibly different within an environmental group), the same chosen noise \(\bigotimes_G\eta_G\), and the appropriate fixed output displacement on \(I_0\) (scale the environmental displacement by \(R_{2,i}\)). The characteristic comparison in (8) and (15) is exact, as in Section 4's converse. These are actual normal CPTP maps. This proves sufficiency even if the required \(k_i\) differ within a group having equal \(a_i\). The comparator need not share a single gain across that group; only the separate environmental transformation in (16) does so.

For Corollary 2, the paired complement after output parity is \(\mathcal A_{\mathbf{1}-\boldsymbol\tau,\Pi\sigma\Pi}\) with \(\Pi=(-1)^{\sum_i N_i}\). Degradability is the comparison from \(\boldsymbol\tau\) to \(\mathbf{1}-\boldsymbol\tau\), and antidegradability reverses it. A mixed list of above/below half gains violates coordinatewise monotonicity in one mode in either comparison direction. If \(\tau_i\ge1/2\) for all \(i\), the inactive set is exactly the balanced modes. The decreasing environmental ratio on the strict group in the degrading comparison is \(a_i=(1-\tau_i)/\tau_i\), so equality partitions by equal original transmissivity. Parity acts separately on all modes. In the active Gaussian blocks it changes only the mean, so the same covariance condition for the pure Gaussian factors is automatic. In the balanced factor, displacement equivalence of \(\sigma_0\) and its parity image is exactly displaced-parity invariance, as shown in [1, Section 5] and already established in [2]. Thus all listed degrading conditions are necessary and sufficient. If \(\tau_i\le1/2\) for all \(i\), the antidegrading comparison has active ratio \(a_i=\tau_i/(1-\tau_i)\), again grouping equal original transmissivity and leaving precisely the balanced block; the same argument gives its asserted criterion. This proves the corollary in every boundary configuration of the interior parameter lists, including empty strict groups and fully balanced lists.

Corollary 3 also follows with the same proof as [1, Section 6]. If the approximate comparison errors tend to zero uniformly on mean photon budget \(E>0\), mix any fixed finite-energy state with vacuum using a suitable positive weight to meet the budget and use linearity; the errors then tend to zero pointwise on all finite-energy states and, by density and the CPTP trace norm bounds, all normal states. Before taking a limit, for the \(n\)-th box of phase-space translations select a sufficiently accurate approximating normal postprocessor to ensure its errors uniformly on all translated states from the first \(n\) elements of a countable dense family. These translation orbits are trace-norm compact for each fixed box and state because of norm-continuity of the translations; finite nets and the common Lipschitz bound make the choice possible. The normalized box averages then converge along a subnet to a UCP comparison limit that satisfies (7) and (8), by the same Følner and product-compactness argument of Section 2. The mode-diagonal gain \(K\) changes only the covariance labels, not any of these norm estimates. Sections 3–5 force the same exact alternatives, and Section 6 constructs a normal comparator, contradicting impossibility. Thus failure of exact comparison has positive infimum even for unentangled inputs on each fixed positive energy constraint. No quantitative uniform bound or attainment of an optimal postprocessor is asserted.

## 7. Scope and attribution

The common-scalar-gain pure-environment comparison theorem [1] is the direct antecedent. The covariant twirl, continuity-at-zero quantum Bochner step, pure passive and active lemmas, and approximate averaging were already used there; their inputs are explicitly credited. The new issues resolved in the anisotropic theorem are the possibly nontrivial radical/negative sectors of the multiplier's symplectic defect, a rigorous quantum/classical normal-state disintegration across the radical, and the mode-group Gaussian purity rigidity in (18)–(22). We do not assert novelty for the standard finite-mode Weyl theory, product Gaussian mixing, the scalar quantum Darmois–Skitovich theorem [4], or the classical Darmois–Skitovich theorem [5]. The single-mode and balanced arbitrary pure classifications [2,6] are already prior.

The theorem works for a fixed finite labeled set of strictly interior mode-pair transmissivities, applied independently to the paired modes while allowing arbitrary correlations in each fixed pure environment. It does not classify channels with arbitrary off-diagonal linear phase-space transformations unrelated to these mode-pair mixers, mode-count changes, or the actual purified complements of mixed environments. Capacities outside the degradable/antidegradable cases are not determined by this structural result. In particular no inference of arbitrary multimode non-Gaussian positive capacity is made.

## References

[1] *Exact postprocessing order of bosonic attenuators with arbitrary normal pure environments*, January 2, 2027, previous common-scalar-gain proof in this program. Immutable proof https://github.com/blakestone-x/math/tree/1fb13838ee32e218c3dd31ae1ee0e4d5570feeaa/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-ArbitraryNormalPureBosonicAttenuators-ExactPostprocessingPreorder-DegradabilityAntidegradability-20270102 .

[2] *Exact single-use quantum-capacity classification at balanced bosonic attenuation with arbitrary normal pure environments*, January 1, 2027, https://github.com/blakestone-x/math/blob/b8c81a29afb92a2918a54e4ebfa9cb0c4fe356c3/Quantum-Information/XiongKimZhaoFei-LamiPlenioGiovannettiHolevo-He-BalancedBosonicAttenuation-ArbitraryNormalPureEnvironment-ExactSingleUseQuantumCapacityParityClassification-20270101/proof.md . Direct balanced arbitrary-normal multimode pure antecedent.

[3] A. S. Holevo, *Quantum Systems, Channels, Information: A Mathematical Introduction*, De Gruyter (2012); L. Lami, K. K. Sabapathy, A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, New J. Phys. 20, 113012 (2018), https://arxiv.org/abs/1806.11042 , Lemmas 2–3. Norm-continuous regular quantum Bochner and complete-positivity criteria for linear bosonic channels. Standard finite regular Weyl multiplicity theorem and joint spectral theorem are used in Section 3.

[4] J. Cuesta, *A stable quantum Darmois-Skitovich theorem*, arXiv:1902.05298, https://arxiv.org/abs/1902.05298 , Theorem 7. Identical passive scalar mixing and Gaussian product-output rigidity are credited.

[5] G. Darmois, V. P. Skitovich, classical independence characterization of Gaussian variables, e.g. A. M. Kagan, Yu. V. Linnik and C. R. Rao, *Characterization Problems in Mathematical Statistics*, Wiley (1973).

[6] F. Caruso, V. Giovannetti, A. S. Holevo, *One-mode Bosonic Gaussian channels: a full weak-degradability classification*, New J. Phys. 8, 310 (2006), https://arxiv.org/abs/quant-ph/0609013v2 . Z. He, *Antidegradability and observable shadows of balanced bosonic channels*, WRS-P001513, https://worldresearchstate.com/research/papers/WRS-P001513/v/1/paper.pdf . Classical one-mode Gaussian and more recent balanced antidegradability antecedents.

Verification receipt: independent prior reviewer cold HARD complete 37,117-byte mathematical core, reconstructed nonnormal covariant limit, GNS radical spectral measure and trace-class RN disintegration, pure output reduction, active classical DS contradiction, anisotropic Hessian and inactive factorization, suff and approximate energy separation. Fresh WRS14,045/AIRR5,340 raw broad zero anisotropic/mode-dependent pure attenuator/postprocessing exact aliases. Current explicit scalar antecedent credited; anisotropic scoped GREEN by prior worker. Immutable scalar parent pinned at the confirmed Mathematical-Physics path. Director and independent discovery reviewers also cold HARD complete 37,117-byte mathematical core (Director editorial37,724B version); their independent reconstructions confirmed the exact radical RN density and countable positivity/normalization, pure output reduction, inactive factorization and equal-a block partition, sufficiency and energy-constrained approximate closure. No capacity converse outside structural classes.
