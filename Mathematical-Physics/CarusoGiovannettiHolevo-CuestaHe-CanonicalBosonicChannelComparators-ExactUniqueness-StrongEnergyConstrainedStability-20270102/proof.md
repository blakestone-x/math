# Unique canonical bosonic channel comparators and their strong energy-constrained stability

Research manuscript, January 2, 2027. Companion to the complete canonical pure-target comparison theorem [1]. All channels are normal CPTP maps on trace-class operators over finite-mode bosonic Fock spaces. No moment hypothesis on environmental states.

## 1. Results

Let two s-mode canonical channels be \(\Phi_j=\Phi_{X_j,\sigma_j}\), \(j=1,2\), with
\[
\chi_{\Phi_j(\rho)}(z)=\chi_\rho(X_jz)\chi_{\sigma_j}(Y_jz),\quad
X_{j,i}=c_{j,i}Z^{p_{j,i}},\quad
Y_{j,i}=\sqrt{|d_{j,i}|}Z^{1_{d_{j,i}<0}},\quad
d_{j,i}=1-(-1)^{p_{j,i}}c_{j,i}^2,
\]
where \(Z(q,p)=(-q,p)\), all \(c_{j,i}>0\), \(p_{j,i}\in\{0,1\}\), \(d_{j,i}\ne0\), and the target noise \(\sigma_2\) is pure. These are exactly the strict attenuator, amplifier and phase-conjugator cases of [1]; a unit-gain noiseless or classical-noise source/target is excluded, but an identity-gain comparator is allowed. Suppose \(\Phi_2=\mathcal D\Phi_1\) is possible. Theorem 1 of [1] identifies all such comparisons and constructs one Gaussian-on-changing-modes comparator \(\mathcal D_0\).

**Theorem 1 (uniqueness).** Every normal CPTP comparator is exactly \(\mathcal D_0\) on all normal states of the intermediate receiver. Thus every comparator is Gaussian, not just equivalent on the range of \(\Phi_1\). This includes arbitrary normal pure non-Gaussian noise in unchanged modes, even when its characteristic function has zeros on open sets.

**Theorem 2 (strong stability).** Fix any signal energy budget \(E>0\) for the total number operator \(N\). If arbitrary normal CPTP maps \(\mathcal D_n\) satisfy
\[
\epsilon_n:=\sup_{\rho\in\mathcal S,\ \operatorname{Tr}N\rho\le E}
\|\Phi_2(\rho)-\mathcal D_n\Phi_1(\rho)\|_1\longrightarrow0,
\]
then \(\mathcal D_n\to\mathcal D_0\) strongly on all trace-class operators, and for every intermediate receiver energy budget \(E'>0\),
\[
\|\mathcal D_n-\mathcal D_0\|_{\diamond,E'}\longrightarrow0
\]
with arbitrary reference and the energy constraint on the intermediate receiver. Conversely this strong convergence implies \(\epsilon_n\to0\) without assuming any intermediate-output energy bound. If comparison does not exist, the same compactness argument instead yields strictly positive error as in [1]. No numerical rate or unrestricted infinite-dimensional diamond convergence is claimed.

In particular every permissible degrading or antidegrading map in the canonical pure-environment classification is unique, once the particular complementary output representation is fixed, and its approximate versions converge in every constrained diamond topology. Complementary output unitary equivalences only change the representing map by that unitary.

The main point is a non-informationally-complete rigidity lemma. It is generally incorrect to argue that an arbitrary state's displacement orbit spans the trace class: the Fourier-Weyl zero set controls this property by Werner's quantum harmonic analysis [2,3]. Nonetheless fixing an entire displacement orbit by a channel forces that channel to be the identity.

## 2. Fixing a complete displacement orbit forces identity

Let \(W(x)\) be standard Weyl unitaries with \(W(x)W(z)=e^{-i\omega(x,z)/2}W(x+z)\). Write \(d\mu(x)=(2\pi)^{-s}dx\). For normal state \(\rho\), put \(\rho_x=W(x)\rho W(x)^*\). The standard weak Weyl resolution is
\[
\int\rho_x\,d\mu(x)=I.                                                     \tag{1}
\]
For every normal state this follows from its positive spectral expansion, Weyl orthogonality \(\int|\langle u,W(x)v\rangle|^2d\mu=\|u\|^2\|v\|^2\), and Tonelli. For every bounded positive \(B\), including non-trace-class, it implies
\[
\int\operatorname{Tr}(B\rho_x)d\mu(x)=\operatorname{Tr}B\in[0,\infty].   \tag{2}
\]
Indeed \(B^{1/2}P_jB^{1/2}\uparrow B\) for finite-rank projections \(P_j\uparrow I\), each finite rank gives equality by (1), and monotone convergence on both sides gives (2).

**Lemma 1.** If a normal channel D fixes every \(\rho_x\) for one normal state \(\rho\), then D is identity globally.

**Proof.** For positive finite-rank \(B\),
\[
\int\operatorname{Tr}(D^*(B)\rho_x)d\mu
=\int\operatorname{Tr}(B\rho_x)d\mu=\operatorname{Tr}B.
\]
By (2), the normal UCP map \(D^*\) sends positive finite-rank operators to positive trace-class of identical trace. The same follows for arbitrary positive trace-class \(B\) by increasing finite-rank spectral truncations and normality, so its restriction to trace class is a bounded positive trace-preserving linear map (decompose real and imaginary parts). It is completely positive by restriction of the original matrix amplifications. Its normal UCP dual, denoted F on bounded operators, agrees with D on trace class: for trace-class \(A,B\),
\[
\operatorname{Tr}(A F(B))=\operatorname{Tr}(D^*(A)B)
=\operatorname{Tr}(A D(B)).
\]
Trace-class tests separate bounded operators. In particular \(F(\rho_x)=\rho_x\).

Consider the bounded weak Fourier integral
\[
L(z)=\int e^{-i\omega(x,z)}\rho_x\,d\mu(x).                             \tag{3}
\]
It exists because positivity and (1) give
\[
\int|\langle u,\rho_x v\rangle|d\mu
\le(\int\langle u,\rho_x u\rangle d\mu)^{1/2}
(\int\langle v,\rho_x v\rangle d\mu)^{1/2}=\|u\|\|v\|.
\]
Truncated integrals have norm at most one; their exhaustion limit is weak operator and ultraweak. By normality \(F(L(z))=L(z)\).

In the convention \(\chi_A(u)=\operatorname{Tr}A W(u)\), Hilbert-Schmidt Weyl Plancherel gives
\[
L(z)=\chi_\rho(z)W(-z).                                                    \tag{4}
\]
Indeed for trace-class \(A\), the function \(x\mapsto\operatorname{Tr}(A\rho_x)\) is integrable with norm at most \(\|A\|_1\) by the preceding estimate and singular-value expansion, while
\[
\operatorname{Tr}(A\rho_x)=
\int\chi_A(-u)\chi_\rho(u)e^{i\omega(x,u)}d\mu(u)
\]
since \(W(x)^*W(u)W(x)=e^{i\omega(x,u)}W(u)\). The product on the right is integrable by Plancherel and continuous by trace-class regularity. Fourier inversion therefore yields its value at every z, so \(\operatorname{Tr}(A L(z))=\chi_A(-z)\chi_\rho(z)\). This proves (4).

As \(\chi_\rho(0)=1\) and is continuous, F fixes the unitary \(W(-z)\) throughout an open neighborhood of zero. A fixed unitary lies in the multiplicative domain of a UCP map: both Schwarz inequalities are equalities, giving \(F(UX)=F(U)F(X)\), \(F(XU)=F(X)F(U)\). In a Stinespring representation \(F(X)=V^*\pi(X)V\), equality forces \(\pi(U)V=VF(U)\) and likewise for \(U^*\). For any z choose integer m with \(z/m\) in the neighborhood. The Weyl relation along a line gives \(W(z/m)^m=W(z)\), so F fixes all Weyls. Their linear span is a unital algebra and ultraweakly dense in bounded operators by irreducibility. Thus F is identity by normality, and agreement on trace class proves D is identity. ∎

The proof requires neither purity, finite energy, nor a nowhere-vanishing characteristic function.

## 3. Gaussian orbit density (credited)

Werner's quantum Wiener theorem [2] and Kiukas–Lahti–Schultz–Werner [3, Proposition 4(1)] state: the trace-norm closed linear span of the Weyl translates of trace-class T is all trace class iff its Fourier-Weyl transform has no zero. Every finite-mode normal Gaussian state \(\omega\), pure or mixed, displaced or correlated, has everywhere nonzero Gaussian characteristic function, so its orbit is linearly total in trace class. This is prior, not a new tomography theorem.

For a self-contained Gaussian proof, Williamson reduction by a Gaussian unitary maps the state to a product of thermal states and changes displacement variables invertibly. Each thermal state is a classical Gaussian mixture of coherent projectors (zero temperature gives a point measure), as follows by radial integration of the coherent-state expansion giving geometric number weights. If a bounded \(A\) has \(\operatorname{Tr}(A\omega_x)=0\) for all x, then in the reduced coordinates the bounded continuous Husimi function \(f(x)=\langle x|A|x\rangle\) satisfies \(f*G=0\) for a possibly degenerate Gaussian measure G. Fourier transformation in tempered distributions gives \(\widehat f\,\widehat G=0\). This follows by Fubini against Schwartz tests, since convolution with G maps Schwartz functions to Schwartz functions by finite moments of every order. Its Fourier transform is smooth and nowhere zero. Divide compactly supported smooth tests locally by \(\widehat G\), proving \(\widehat f=0\) and \(f=0\). Then
\[
e^{|\alpha|^2}\langle\alpha|A|\alpha\rangle
=\sum_{m,n\in\mathbb N^s}
\frac{\langle m|A|n\rangle}{\sqrt{m!n!}}\bar\alpha^m\alpha^n
\]
converges absolutely locally (matrix entries bounded and \(\sum R^j/\sqrt{j!}<\infty\)). Wirtinger derivatives at zero recover every entry, giving \(A=0\). Trace-class duality and Hahn–Banach prove density.

## 4. Comparison uniqueness

Partition the modes into Q with different canonical source and target parameters, and U unchanged. Admissibility [1] implies that the source noise is pure and factors
\[
\sigma_1=\sigma_{1,Q}\otimes\sigma_{1,U},
\]
where \(\sigma_{1,Q}\) is Gaussian (product of Gaussian blocks) and \(\sigma_{1,U}\) arbitrary normal pure. The explicit comparator constructed in [1] factors as
\[
\mathcal D_0=\mathcal G_Q\otimes\operatorname{Ad}_{W(v)_U},              \tag{5}
\]
where \(\mathcal G_Q\) is Gaussian and the second factor a single Weyl displacement. The source factors as \(\Phi_{1,Q}\otimes\Phi_{1,U}\). Feed independently displaced vacua. Each gain is invertible, so its symplectic adjoint is invertible as a shift map. Consequently the range of \(\Phi_1\) contains the full product family
\[
\omega_x\otimes\rho_y\quad
(x\in\mathbb R^{2|Q|},\ y\in\mathbb R^{2|U|}),                          \tag{6}
\]
where \(\omega\) is the normal Gaussian output of vacuum in Q and \(\rho\) the arbitrary normal output of vacuum in U. If either sector is empty its Hilbert space is one dimensional.

Let \(\mathcal D\) be any comparator and undo its output U displacement, defining \(\widetilde{\mathcal D}=(\mathrm{id}_Q\otimes\operatorname{Ad}_{W(v)^*})\mathcal D\). Equality on (6) gives
\[
\widetilde{\mathcal D}(\omega_x\otimes\rho_y)=\mathcal G_Q(\omega_x)\otimes\rho_y. \tag{7}
\]
Fix x. The marginal channel \(L_x(\tau)=\operatorname{Tr}_Q\widetilde{\mathcal D}(\omega_x\otimes\tau)\) fixes every \(\rho_y\); Lemma 1 implies \(L_x=\mathrm{id}_U\).

Every normal channel \(K:\mathcal T_1(\mathcal H_U)\to\mathcal T_1(\mathcal H_Q\otimes\mathcal H_U)\) with \(\operatorname{Tr}_Q K=\mathrm{id}_U\) must equal \(K(\tau)=\theta_Q\otimes\tau\) for a fixed state \(\theta_Q\). To see this, choose a Stinespring isometry and reorder factors as \(V:\mathcal H_U\to\mathcal H_U\otimes(\mathcal H_Q\otimes\mathcal H_F)\). For pure unit u, its marginal is the pure state \(|u\rangle\langle u|\), so \(Vu=u\otimes\eta_u\). Taking an orthonormal basis and applying linearity to \((e_i+e_j)/\sqrt2\) forces every \(\eta_{e_i}\) equal. Thus \(\eta\) is fixed on a dense span and everywhere. Trace out F to obtain the claim.

Apply this to \(K_x(\tau)=\widetilde{\mathcal D}(\omega_x\otimes\tau)\); one orbit point in (7) identifies \(\theta_Q=\mathcal G_Q(\omega_x)\). Thus (7) holds for every normal \(\tau\) in place of \(\rho_y\). By §3 the Gaussian orbit is linearly total on Q. Simple tensor trace-class operators span a dense subset of trace class on the tensor-product Hilbert space (approximate rank-one vectors by finite sums of elementary tensors, then finite-rank operators). Bounded linear extension and restoring the displacement give \(\mathcal D=\mathcal D_0\). ∎

Complete positivity is crucial when unchanged noise has open characteristic zero sets; linear extrapolation from (6) alone generally does not suffice. The result concerns uniqueness of the channel, not of its dilations.

## 5. Approximate comparison implies strong convergence

Write \(\Delta_n=\Phi_2-\mathcal D_n\Phi_1\). For finite-energy state \(\zeta\), choose a fixed \(0<t\le1\) with \(t\operatorname{Tr}N\zeta\le E\), set \(\zeta_t=t\zeta+(1-t)|0\rangle\langle0|\). Then
\[
\|\Delta_n(\zeta)\|_1
\le t^{-1}(\|\Delta_n(\zeta_t)\|_1+(1-t)\|\Delta_n(|0\rangle\langle0|)\|_1)
\le(2-t)t^{-1}\epsilon_n.
\]
Finite-energy states are dense by normalized finite-number projections. The maps have uniform bound two, so \(\Delta_n\to0\) pointwise on all normal states, without output energy hypotheses.

### 5.1 Faithful intermediate input

Let \(\rho=\Phi_1(|0\rangle\langle0|)\), take a dense sequence of phase-space shifts \(x_j\) and weights \(w_j>0,\sum w_j=1\). Since all source gains are invertible, each \(\rho_{x_j}\) is its output on some displaced vacuum \(\zeta_j\). Thus the trace-norm convergent sums give
\[
\rho_*=\sum_jw_j\rho_{x_j}=\Phi_1(\zeta_*),\qquad
\zeta_*=\sum_jw_j\zeta_j.                                                   \tag{8}
\]
The state \(\rho_*\) is faithful: \(\langle u,\rho_*u\rangle=0\) forces every summand zero, then all displacements by strong continuity of Weyls, and (1) gives \(u=0\). Consequently
\[
\mathcal D_n(\rho_*)\to\Phi_2(\zeta_*)=\mathcal D_0(\rho_*)                \tag{9}
\]
in trace norm. The first convergence remains valid if an exact comparator is not assumed.

### 5.2 Compactness of candidate outputs

Write \(\rho_*=\sum_jp_j|j\rangle\langle j|\), all \(p_j>0\), and \(P_m\uparrow I\) its finite spectral projections. Every state \(\tau\) supported on \(P_m\) satisfies \(\tau\le C_m\rho_*\) for \(C_m=(\min_{j\le m}p_j)^{-1}\). Hence \(\mathcal D_n(\tau)\le C_m\mathcal D_n(\rho_*)\). By (9), for every \(\delta>0\) there is a finite-rank output projection R such that \(\sup_n\operatorname{Tr}[(I-R)\mathcal D_n(\rho_*)]<\delta\): choose one for the limit and sufficiently late terms; enlarge for finitely many earlier terms. Thus the same uniform tail bound multiplied by \(C_m\) holds on \(\mathcal D_n(\tau)\). The gentle estimate for positive trace-one a,
\(\|a-RaR\|_1\le2\sqrt{\operatorname{Tr}[(I-R)a]}\), follows by purification and the pure-vector estimate. Truncated positive matrices of trace at most one form a compact finite-dimensional set. So the candidate outputs on \(\tau\) are totally bounded in trace norm. For an arbitrary \(\tau\), approximate by normalized \(P_m\tau P_m\) and use contractivity; the outputs are again totally bounded.

This is the faithful-state compactness mechanism [4]. Here (8) supplies the witness even though arbitrary intermediate inputs need not be in the actual source-channel range.

### 5.3 Subsequences

Trace class is separable. Choose a countable dense sequence of states; every subsequence has a further diagonal subsequence converging in trace norm on all these input states simultaneously, by §5.2. Contractivity extends convergence to all states, then to all trace class by linear decomposition. Its limit is linear trace-preserving and positive; every finite matrix amplification is entrywise trace-norm convergent, so closedness of positive matrices of operators gives complete positivity. Thus the limit is a normal CPTP map on trace class. All-state convergence of \(\Delta_n\) makes it an exact comparator. In the admissible case Theorem 1 forces it to equal \(\mathcal D_0\); if inadmissible, this contradicts [1]. Every subsequence in the admissible case has a further subsequence strongly converging to \(\mathcal D_0\). Failure of the full strong convergence would supply an input and a strictly positive trace-distance gap along some subsequence, contradiction.

### 5.4 Energy-constrained diamond convergence

Let \(P_{\le M}\) be the finite-dimensional intermediate number projection onto levels at most M. For any joint state \(\gamma\) with arbitrary reference and energy on the intermediate subsystem at most \(E'\),
\[
\operatorname{Tr}[(I-P_{\le M})\otimes I\,\gamma]\le E'/(M+1).
\]
Apply the gentle projection estimate to system and reference. Contractivity of both CPTP maps bounds the contribution of discarded part by \(4\sqrt{E'/(M+1)}\). On the compressed input, choose matrix units \(E_{ij}\) and express the compressed joint state as \(\sum E_{ij}\otimes\gamma_{ij}\). Every block satisfies \(\|\gamma_{ij}\|_1\le1\), by factoring through the positive square root and applying Hilbert-Schmidt Cauchy–Schwarz. Thus
\[
\|[(\mathcal D_n-\mathcal D_0)\otimes\mathrm{id}](\gamma)\|_1
\le4\sqrt{E'/(M+1)}+
\sum_{i,j=1}^{\operatorname{rank}P_{\le M}}\|(\mathcal D_n-\mathcal D_0)(E_{ij})\|_1 .
\]
For fixed M the sum tends to zero by strong convergence. Then let \(M\to\infty\), proving the constrained diamond conclusion with arbitrary references. This agrees with Shirokov's general equivalence [5].

Conversely the initial signal set \(\mathcal S_E\) is trace-norm compact: tails and gentle projection give total boundedness, and lower semicontinuity of energy by finite spectral truncations gives closedness. Its image under \(\Phi_1\) is compact, with no moment bound on that image required. The strongly convergent difference maps have uniform norm at most two, so pointwise convergence is uniform on this compact set by a finite-net argument. Hence \(\epsilon_n\to0\). ∎

In fact the forward argument requires only pointwise vanishing error for each input of one positive signal energy budget, not uniformity on that budget. It requires no energy limitation or moment condition on approximating channels.

## References

[1] Complete canonical linear bosonic channel order with pure target noise: attenuators, amplifiers and conjugators, January 2, 2027. https://github.com/blakestone-x/math/blob/5c418ebfa4cd7f738248da2dc47498c14687d719/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-CanonicalPureTargetLinearBosonicChannels-FullPostprocessingPreorder-MixedSourceMaximality-AmplifierConjugator-20270102/proof.md .

[2] R. F. Werner, Quantum harmonic analysis on phase space, J. Math. Phys. 25 (1984), 1404–1411.

[3] J. Kiukas, P. Lahti, J. Schultz and R. F. Werner, Characterization of informational completeness for covariant phase space observables, J. Math. Phys. 53 (2012), 102103, arXiv:1204.3188, Proposition 4(1). https://arxiv.org/abs/1204.3188

[4] M. E. Shirokov, Compactness criterion for families of quantum operations in the strong convergence topology and its applications, arXiv:2307.13694. https://arxiv.org/abs/2307.13694

[5] M. E. Shirokov, Energy-constrained diamond norms and their use in quantum information theory, arXiv:1706.00361, Problems of Information Transmission 54 (2018), 20–33. https://arxiv.org/abs/1706.00361

[6] F. Caruso and V. Giovannetti, Degradability of bosonic Gaussian channels, Phys. Rev. A 74 (2006), 062307. https://arxiv.org/abs/quant-ph/0603257

[7] L. Lami, K. K. Sabapathy and A. Winter, All phase-space linear bosonic channels are approximately Gaussian dilatable, New J. Phys. 20 (2018), 113012. https://arxiv.org/abs/1806.11042

**Audit record.** Independently cold HARD by root, prior and discovery on the complete 19,320-byte mathematical draft. Prior live WRS14,045/AIRR5,340 full title/abstract broad aliases (04:47–04:49) zero on arbitrary normal displacement-orbit rigidity, canonical comparator uniqueness, and strong stability. Exact current targeted prior returned Gaussian classification/regularity, fermionic invertible-map uniqueness and general fixed points/compactness, no matching result for non-informationally-complete arbitrary displacement orbit or this canonical theorem. Werner/Kiukas et al. trace-class regularity and Shirokov faithful compactness/ECD topology explicitly credited. Root full own canonical tree broad uniqueness/stability aliases clear apart published scalar/aniso/canonical parents. Final edits are immutable parent citation and this receipt only. No externally refereed priority claim.
