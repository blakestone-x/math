# Exact simulation of a qubit channel from one copy of its own Choi state

## A complete two-dimensional answer to Leung–Matthews, and a quantitative negativity obstruction

Blake Stone — January 1, 2027

## Abstract

Leung and Matthews (2015, §§VI, VIII) asked for a characterization of quantum channels that can be implemented exactly using a single copy of their Choi state and forward classical communication. We give a complete answer for all qubit-to-qubit channels: this is possible if and only if the channel is unital or entanglement breaking. In fact, if neither holds, exact deterministic simulation from the channel's own Choi state is impossible even with unrestricted two-way LOCC or more general completely PPT-preserving operations. The classification therefore does not depend on the direction of classical communication or on the distinction between LOCC and complete PPT operations in dimension two. The proof uses the unique negative eigenvector of an entangled two-qubit Choi state under partial transpose: monotonicity of negativity under a hypothetical simulator forces this eigenvector to be maximally entangled, and the Pauli multiplication rule then forces the channel's affine Bloch translation to vanish. For every excluded qubit channel we also give an explicit, strictly positive lower bound on the best deterministic diamond error, and a heralded success-probability/error obstruction. A finite-dimensional negative-part marginal condition and an exact multi-use resource-rate obstruction follow from the same argument. Higher-dimensional exact classification and optimal approximate simulation are not asserted.

## 1. The exact source question and conventions

Let \(\mathcal N:{\cal B}(\mathbb C^{d_A})\to{\cal B}(\mathbb C^{d_B})\) be completely positive and trace preserving (CPTP). Its normalized Choi state is
\[
 J_{\mathcal N}=(\operatorname{id}_A\otimes\mathcal N)(\Phi_{d_A}),
 \qquad \Phi_d=|\phi_d\rangle\langle\phi_d|,\quad
 |\phi_d\rangle=d^{-1/2}\sum_{i=1}^d |ii\rangle.
\tag{1}
\]
Consequently \(\operatorname{tr}_B J_{\mathcal N}=I_A/d_A\). Alice holds the actual input \(S\) as well as the Choi-reference register \(A\), and Bob holds \(B\). An exact simulation from its own Choi state means a **fixed deterministic** allowed bipartite operation \(\mathcal L\) for which
\[
 \mathcal N(X)=\mathcal L(X\otimes J_{\mathcal N})
\tag{2}
\]
for all input states \(X\), with the simulated output held by Bob. Local ancillas, shared classical randomness, and the specified classical communications are permitted; no additional shared entangled state, other invocation of \(\mathcal N\), or quantum communication is allowed. Equality in (2) as a channel entails its equality on inputs entangled with an arbitrary reference, by linearity or by the Choi correspondence. We allow local calibration unitaries and discard all output registers except Bob's simulated system.

Leung and Matthews [1] introduce this exact forward-communication simulation problem in §VI near their Eqs. (54)–(56), and explicitly request a complete characterization again in the conclusion §VIII. In actual arXiv:1406.7142v2 p. 10 their proof gives a sufficient covariance condition allowing implementation of one channel use with one Choi state and classical communication from Alice to Bob. Their concluding question is on p. 13. Pirandola–Laurenza–Ottaviani–Banchi [2] and Cope et al. [3] subsequently discuss this property under the name **Choi-stretchability**, again with teleportation covariance as a sufficient condition, and use it to reduce adaptive protocols to state manipulation. Distinguish the problem from simulating a channel by an arbitrary resource (one can always use sufficient ideal entanglement) or by a different Choi state of some other channel.

For the converse we use the relaxation of completely PPT-preserving operations: a bipartite CPTP map \(\Lambda\) with Bob's input and output partial transposes \(\Gamma_{\rm in},\Gamma_{\rm out}\) is complete PPT if \(\Gamma_{\rm out}\circ\Lambda\circ\Gamma_{\rm in}\) is also CP. It is automatically trace preserving. This condition holds for LOCC with any amount or direction of classical communication, and for separable CPTP operations, since each product Kraus has a product Kraus after the indicated conjugations. We also allow local discarding of registers and an untouched Alice reference.

**Theorem 1 (complete qubit classification).** For every CPTP channel \(\mathcal N:{\cal B}(\mathbb C^2)\to{\cal B}(\mathbb C^2)\), the following are equivalent:

1. The channel has a deterministic exact simulation of the form (2) by forward-only LOCC.
2. It has such a simulation by arbitrary two-way LOCC.
3. It has such a simulation by a separable CPTP operation.
4. It has such a simulation by a completely PPT-preserving CPTP operation.
5. The channel is unital, \(\mathcal N(I)=I\), **or** it is entanglement breaking.

This is an intrinsic all-channel characterization on the full qubit-channel set, including boundary channels, every Choi rank, and arbitrary affine Bloch maps; no generic-position or invertibility restriction is imposed. For example every nontrivial amplitude-damping channel (\(0<\gamma<1\)) is excluded, not merely from the standard Bell-measurement/correction implementation but from every deterministic exact own-Choi LOCC simulation.

We will also prove a quantitative result. Write \(K=J_{\mathcal N}^{\Gamma_B}\), \(N=(\|K\|_1-1)/2\). For a nonunital, non-entanglement-breaking qubit channel, \(N>0\) and \(K\) has a unique eigenvector (up to phase) \(v\) with negative eigenvalue \(-N\). Let
\[
 r=\left\|\operatorname{tr}_B(|v\rangle\langle v|)\right\|_{\rm Bloch}
       \in(0,1),\qquad
 t=\frac{r}{1+\sqrt{1-r^2}}\in(0,1).
\tag{3}
\]
Here the Bloch length of a qubit state \((I+b\cdot\sigma)/2\) is \(|b|\). The quantity \(r\) depends only on the Choi matrix; in particular it need not be estimated from an optimized channel probe.

**Theorem 2 (explicit quantitative obstruction).** Let \(\mathcal S\) be any deterministic CPTP simulation using one copy of \(J_{\mathcal N}\) and a complete-PPT bipartite operation. Its normalized diamond error obeys
\[
 \boxed{\frac12\|\mathcal N-\mathcal S\|_\diamond
 \ \ge\ \frac{2N t^2}{1+t+\sqrt{1-t^2}}
 \ \ge\ \frac{2N t^2}{1+\sqrt2}\ >0.}
\tag{4}
\]
More generally consider a flagged complete-PPT instrument with **input-independent** success probability \(0<p\le1\) and conditional simulated CPTP channel \(\mathcal S\) (that is, its success map on every input equals \(p\mathcal S\)). Then
\[
 \boxed{\frac12\|\mathcal N-\mathcal S\|_\diamond
 \ \ge\ \frac{2N(1+t^2-p^{-1})_+}{1+t+\sqrt{1-t^2}}.}
\tag{5}
\]
In particular exact heralded simulation in these relaxed operations must have \(p\le (1+t^2)^{-1}<1\). These bounds do not claim the optimal nonzero error or optimal heralded probability.

As a bound directly in terms of the channel's affine Bloch translation, write \(\mathcal N(I/2)=(I+b\cdot\sigma)/2\). Then in Theorem 2,
\[
 r\ge |b|/6,\qquad t\ge |b|/12,\qquad
 \frac12\|\mathcal N-\mathcal S\|_\diamond
       \ge \frac{N|b|^2}{72(1+\sqrt2)}
\tag{6}
\]
for all deterministic simulators. The basis-invariant bound (4) is usually stronger. It certifies a positive error gap for every excluded channel, not just failure of exact equality for an individual protocol.

## 2. A negativity witness for the Choi simulation problem

For any finite-dimensional bipartite density operator \(\rho\), let
\[
 {\cal E}_{\rm neg}(\rho)=\operatorname{tr}(\rho^\Gamma)_-
             =\frac{\|\rho^\Gamma\|_1-1}{2},
\tag{7}
\]
where \(H_-\) is the positive negative part of a Hermitian operator \(H\). Under a complete-PPT CPTP map, the partial-transpose conjugated map is itself a CPTP map. Trace-norm contraction on Hermitian matrices therefore makes (7) nonincreasing. This is the usual negativity monotonicity [4]; it applies in particular to all deterministic LOCC and SEP operations under discussion.

Consider any Hermitian \(H\) on the Alice reference space \(A\) with \(\operatorname{tr}H=0\), and for sufficiently small real \(s\) define
\[
 F_s=(I+sH)^{1/2},\qquad
 |\psi_s\rangle=(F_s\otimes I)|\phi_{d_A}\rangle .
\]
Since \(\operatorname{tr}F_s^2=d_A\), \(\psi_s\) is normalized. Alice can prepare this probe from local resources alone: its reference and input halves are both in her possession initially. The output of the desired channel on the second half has density
\[
 J_s=(F_s\otimes I)J_{\mathcal N}(F_s\otimes I),
\qquad J_s^\Gamma=(F_s\otimes I)K(F_s\otimes I).
\tag{8}
\]
It has trace one because the first marginal of \(J_{\mathcal N}\) is maximally mixed. Since the probe was wholly on Alice's side, the input negativity across the Alice–Bob cut of the hypothetical simulator is precisely the negativity of the one shared copy of \(J_{\mathcal N}\), not the sum of this value and the entanglement of the local probe between its two halves. The latter is local relative to the simulation bipartition.

If (2) holds by a complete-PPT CPTP operation, then output \(J_s\) must have negativity at most that of \(J_{\mathcal N}\) for both signs of \(s\) sufficiently small, for every such \(H\). Let \(K_-\) denote the positive negative part of \(K\). The negative spectral cluster of (8) varies smoothly near zero parameter \(s=0\) (the negative eigenvalues of \(K\) are separated from its nonnegative spectrum; congruence by the invertible positive \(F_s\otimes I\) preserves inertia, including zero multiplicity). The derivative of the negative spectral sum at zero is
\[
 \frac{d}{ds}\operatorname{tr}(J_s^\Gamma)_-\bigg|_{s=0}
   =-\operatorname{tr}\left[P_-(K)
       \frac{(H\otimes I)K+K(H\otimes I)}2\right]
   =\operatorname{tr}((H\otimes I)K_-).
\tag{9}
\]
The derivative formula follows by the spectral projection trace derivative (or finite-dimensional first-order eigenvalue perturbation, summing any multiplicities); the derivative of the spectral projection does not contribute to the trace against \(K\). Since zero is a local maximum for all \(H\), the derivative vanishes. We have proved the following general dimension obstruction, which does not depend on covariance or a particular teleportation scheme:
\[
 \boxed{\operatorname{tr}_B K_-=
                \frac{\operatorname{tr}K_-}{d_A}I_A}
\tag{10}
\]
is necessary for deterministic exact complete-PPT simulation of \(\mathcal N\) from its own Choi state. No sufficiency of (10) is asserted outside Theorem 1; for example it gives no constraint when the Choi state is PPT.

## 3. Why the obstruction is complete for qubit-to-qubit channels

We now take \(d_A=d_B=2\). A two-qubit entangled state is NPT by the Peres–Horodecki criterion [5,6]. Its partially transposed Hermitian matrix has at most one strictly negative eigenvalue. Here is a short direct proof of this last fact. The matrix \(J^\Gamma\) is block-positive:
\[
 \langle x\otimes y,J^\Gamma(x\otimes y)\rangle
       =\langle x\otimes\overline y,J(x\otimes\overline y)\rangle\ge0.
\]
Every complex two-dimensional subspace of \(\mathbb C^2\otimes\mathbb C^2\) contains a nonzero product vector: identify vectors with \(2\times2\) matrices, and solve \(\det(zA+wB)=0\) for a nonzero pair \((z,w)\). A homogeneous complex quadratic has such a root on the projective line even if it is identically zero or a constant multiple of a pure monomial; independence of \(A,B\) makes the chosen matrix nonzero. The negative spectral subspace cannot contain a product vector by block positivity. Its dimension is therefore at most one. For an entangled Choi state it is exactly one.

If the channel's Choi state is separable, it is entanglement breaking by the Choi criterion [7]; this is one branch of Theorem 1. Otherwise \(K_- = N|v\rangle\langle v|\) with \(N>0\). Equation (10) forces
\[
 \operatorname{tr}_B(|v\rangle\langle v|)=I_A/2 .
\tag{11}
\]
As \(v\) is pure and both registers are qubits, it is maximally entangled.

Apply suitable local unitaries to the Choi state so that its partial-transpose negative eigenvector is \(v=\phi_2\). More explicitly, under a transformation \(J\mapsto(U\otimes V)J(U\otimes V)^\ast\), the partial transpose \(K\) transforms under \(U\otimes\overline V\); these can send any maximally entangled vector to \(\phi_2\). The first marginal of the transformed Choi state is still \(I/2\). The Pauli expansion, in these bases, therefore has the form
\[
 J=\frac14\left(I\otimes I+I\otimes b\cdot\sigma+
                       \sum_{i,j=1}^{3}T_{ij}\sigma_i\otimes\sigma_j\right),
 \qquad b\in\mathbb R^3,\ T\in M_3(\mathbb R).
\tag{12}
\]
Here \(\sigma_1,\sigma_2,\sigma_3\) are the usual Hermitian Pauli matrices and their coefficients are real by Hermiticity.

The maximally entangled vector identity \((A\otimes B^T)|\phi_2\rangle=(AB\otimes I)|\phi_2\rangle\) gives
\[
 K|\phi_2\rangle
    =\frac14 \left[\left(I+b\cdot\sigma+
                      \sum_{i,j}T_{ij}\sigma_i\sigma_j\right)\otimes I\right]
                        |\phi_2\rangle .
\tag{13}
\]
Since \(K\phi_2=-N\phi_2\) and the map \(M\mapsto(M\otimes I)\phi_2\) is injective, the bracketed first-factor matrix is a real scalar multiple of \(I\). But the Pauli multiplication identity is
\[
 \sigma_i\sigma_j=\delta_{ij}I+i\sum_k\epsilon_{ijk}\sigma_k .
\]
Thus the coefficient of each traceless \(\sigma_k\) in (13) is
\[
 b_k+i\sum_{i,j}T_{ij}\epsilon_{ijk}.
\tag{14}
\]
Both \(b_k\) and the sum are real. Its vanishing forces \(b_k=0\). The second marginal of (12) is \(I/2\), and this is basis invariant. Therefore the original channel satisfies \(\mathcal N(I/2)=I/2\): it is unital. This proves (4)\(\Rightarrow\)(5) of Theorem 1 and is the reason the negativity witness becomes complete in qubit dimension. In larger dimensions symmetric products of traceless basis matrices need not be scalar, and this last reasoning does not generalize as stated.

For sufficiency, first suppose \(\mathcal N\) is entanglement breaking. It is a measure-and-prepare channel. Indeed a separable decomposition \(J_{\mathcal N}=\sum_\ell w_\ell \alpha_\ell\otimes\beta_\ell\) gives the POVM \(E_\ell=d_A w_\ell \alpha_\ell^T\), \(\sum E_\ell=I\), and
\[
 \mathcal N(X)=\sum_\ell \operatorname{tr}(E_\ell X)\beta_\ell
\]
by the Choi correspondence. Alice measures, announces the result, and Bob prepares \(\beta_\ell\), ignoring the resource. This is forward-only LOCC.

Now suppose \(\mathcal N\) is a unital qubit channel. Its affine Bloch map \(u\mapsto M u\) has no translation. A real singular-value decomposition using proper rotations of \(\mathbb R^3\) on both sides (absorbing determinant signs into the diagonal) diagonalizes \(M\) up to qubit input and output unitaries, since \({\rm SU}(2)\) induces all proper Bloch rotations. The resulting diagonal unital channel \(\mathcal D\) is a Pauli channel. One verification is that its normalized Choi state is Bell diagonal, so its four eigenvalues are nonnegative and sum to one; by the Choi correspondence these four coefficients are precisely the weights of the four Pauli conjugation channels. Such a channel is simulated exactly by standard Bell teleportation over its Choi state, with one classical message from Alice to Bob: the Pauli error commutes with the correction up to an irrelevant phase.

If \(\mathcal N=\mathcal U_{\rm out}\circ\mathcal D\circ\mathcal U_{\rm in}\), its Choi state is related to \(J_{\mathcal D}\) by local unitaries, the input unitary transferred to the first Choi register by transpose. These fixed known unitaries let the parties locally convert the given \(J_{\mathcal N}\) to \(J_{\mathcal D}\), calibrate the actual input by \(U_{\rm in}\), run the Pauli-channel simulation, and calibrate the output by \(U_{\rm out}\). No additional entanglement or quantum message is used. Thus condition (5) implies (1). The other implications follow from inclusions of the classes. Theorem 1 follows.

## 4. A strictly positive approximation and heralding obstruction

We keep the nonunital, non-entanglement-breaking qubit case. The negative eigenvector \(v\) is nonproduct by block positivity, and cannot be maximally entangled by the calculation in Section 3, so its first marginal has Bloch length \(0<r<1\). In its Schmidt basis let \(H\) be the traceless Hermitian unitary whose \(+1\) eigenvector is the more probable Schmidt vector; then \(\langle v|(H\otimes I)|v\rangle=r\). For \(0\le e<1\) put \(F=(I+eH)^{1/2}\) and \(J_e\) as in (8). Let
\[
 w_e=\frac{(F^{-1}\otimes I)v}
                 {\sqrt{\langle v|(F^{-2}\otimes I)|v\rangle}} .
\]
By direct cancellation, without perturbation or expansion, this normalized test vector satisfies
\[
 \langle w_e|J_e^\Gamma|w_e\rangle
     =\frac{-N}{\langle v|(F^{-2}\otimes I)|v\rangle}
     =-N\frac{1-e^2}{1-er}.
\tag{15}
\]
The maximum of \((1-e^2)/(1-er)\) for \(e\in[0,1)\) is \(1+t^2\), attained at
\[
 e=t=\frac{r}{1+\sqrt{1-r^2}},\qquad r=\frac{2t}{1+t^2}.
\tag{16}
\]
Indeed differentiating gives the quadratic numerator \(r e^2-2e+r\); the root in \((0,1)\) is (16). Alternatively substitute the relation between \(r,t\). At this probe \(w=w_t\), the first reduced state's Bloch length is
\[
 \frac{r-t}{1-rt}=t .
\tag{17}
\]
This follows by rescaling the two Schmidt probabilities \((1\pm r)/2\) by \(1/(1\pm t)\) and normalizing.

Let \(W=(|w\rangle\langle w|)^\Gamma\). Its eigenvalues are the two Schmidt probabilities \((1\pm t)/2\) and the two opposite numbers \(\pm\sqrt{1-t^2}/2\). Its spectral diameter (largest minus smallest eigenvalue) is
\[
 d(W)=\frac{1+t+\sqrt{1-t^2}}2
       \le \frac{1+\sqrt2}{2}.
\tag{18}
\]
By (15), \(\operatorname{tr}(WJ_t)=-N(1+t^2)\).

If an allowed deterministic approximate simulator acts on the same local probe, call its output state \(\widetilde J_t\). Monotonicity (7) gives \(\operatorname{tr}(\widetilde J_t^\Gamma)_-\le N\), so \(\langle w|\widetilde J_t^\Gamma|w\rangle\ge-N\) for every unit \(w\). Consequently
\[
 \operatorname{tr}\big(W(\widetilde J_t-J_t)\big)\ge Nt^2 .
\tag{19}
\]
For any traceless Hermitian matrix \(Z\),
\[
 |\operatorname{tr}(WZ)|\le \frac{d(W)}2\|Z\|_1,
\tag{20}
\]
by subtracting the midpoint of the spectrum times the identity from \(W\), then applying operator/trace-norm duality. The diamond norm of the difference of the two channels is at least the trace distance of their outputs on the particular normalized reference-entangled probe. Combining (18)–(20) gives exactly (4).

For a flagged complete-PPT instrument, negativity is nonincreasing on average:
\[
 \sum_\ell p_\ell\,{\cal E}_{\rm neg}(\sigma_\ell)
       \le {\cal E}_{\rm neg}(\rho).
\tag{21}
\]
To see this, duplicate the classical outcome labels to the two local parties. The overall flagged partial-transpose conjugated map is CPTP, since each branch is CP under that conjugation. The partial transpose of its classical block-diagonal output is still block diagonal, whose trace norm is the sum of branch trace norms. Apply trace-norm contraction to the flagged output to prove (21). This applies to success and failure maps **separately** satisfying complete-PPT preservation, not merely to an arbitrary discarded-flag average.

For the simulated channel conditional on success and input-independent probability \(p\), (21) yields negativity of \(\widetilde J_t\) at most \(N/p\). The analogue of (19) is therefore
\[
 \operatorname{tr}\big(W(\widetilde J_t-J_t)\big)
       \ge N(1+t^2)-N/p .
\]
Taking its nonnegative part as necessary, and using (20), proves (5).

To obtain the direct bound in terms of the affine translation, take the same Schmidt bases as above, so \(v=\sqrt{(1+r)/2}|00\rangle+\sqrt{(1-r)/2}|11\rangle\). The Pauli expansion (12) still holds in these bases, since the first marginal is maximally mixed, and \(|b|\) is unchanged by local conjugations. The vectors \(\phi_2\) and \((\sigma_j\otimes I)\phi_2\), \(j=1,2,3\), are an orthonormal basis. By the same computation as (13)–(14), whether or not \(\phi_2\) is now an eigenvector, the traceless components of \((K+NI)\phi_2\) have coefficients \(\frac14(b_j+i\sum T_{ik}\epsilon_{ikj})\). Hence
\[
 |b|/4\le\|(K+NI)\phi_2\|
       =\|(K+NI)(\phi_2-v)\|
       \le (1+N)\|\phi_2-v\|
       \le \tfrac32\,r .
\tag{22}
\]
We used \(N\le1/2\) and \(\|K\|_{\rm op}\le1\), which follow from the pure-state partial-transpose eigenvalues and convexity (decompose \(J\) into pure states), and the elementary overlap bound
\[
 \|\phi_2-v\|^2=
 2\left[1-\sqrt{(1+\sqrt{1-r^2})/2}\right]\le
       1-\sqrt{1-r^2}\le r^2 .
\]
This proves the first two bounds in (6); inserting \(t\ge r/2\ge|b|/12\) into (4) proves the last one. Theorem 2 follows.

## 5. Exact multi-use resource consequences and an amplitude-damping example

The same witness gives a resource-rate obstruction for **exact** simulation of several channel uses. Suppose a deterministic complete-PPT protocol uses \(k\) shared copies of \(J_{\mathcal N}\) and simulates \(\mathcal N^{\otimes n}\) exactly on arbitrary inputs, without additional shared entanglement. Using the product of the \(n\) local probes from (16)–(17), the output is \(J_t^{\otimes n}\). By multiplicativity of the trace norm under tensor products, partial transpose, and complete-PPT monotonicity,
\[
 (1+2N)^k\ \ge\ \|(J_t^\Gamma)^{\otimes n}\|_1
    =\|J_t^\Gamma\|_1^n
    \ge [1+2N(1+t^2)]^n .
\]
Consequently for every excluded qubit channel,
\[
 \frac{k}{n}\ \ge\
 \frac{\log[1+2N(1+t^2)]}{\log(1+2N)}\ >1 .
\tag{23}
\]
This is an exact fixed-copy resource inequality, including collective deterministic simulators; no estimate for asymptotically small simulation errors is inferred from it. The nonexistence conclusion even persists in the presence of an arbitrary finite-dimensional entangled catalyst that must be returned **exactly and independently** of the simulated output: its positive partial-transpose trace-norm factor cancels in the same inequality. We do not infer a no-go for catalysts whose correlations with the output are unrestricted.

For the amplitude-damping channel with damping probability \(0<\gamma<1\) and \(q=\sqrt{1-\gamma}\), the Kraus operators are \(\operatorname{diag}(1,q)\) and \(\sqrt{\gamma}|0\rangle\langle1|\). The normalized Choi partial transpose has negative eigenvalue \(-q^2/2\) and unit eigenvector
\[
 v=\frac{|01\rangle-q|10\rangle}{\sqrt{1+q^2}} .
\]
Thus \(N=q^2/2,\ r=\gamma/(2-\gamma),\ t=(1-q)/(1+q)\). In particular the positive deterministic-error lower bound in (4) becomes
\[
 \frac{q^2\,[(1-q)/(1+q)]^2}
      {1+(1-q)/(1+q)+\sqrt{1-[(1-q)/(1+q)]^2}} .
\tag{24}
\]
Every nonzero noncomplete damping value is consequently at a strictly positive distance from the entire class of deterministic simulators consuming its one shared Choi state. The endpoints \(\gamma=0\) and \(\gamma=1\) are respectively the identity and an entanglement-breaking replacement channel, and are correctly covered by the affirmative part of Theorem 1. The bound (24) is a lower bound, not an optimal-error formula.

## 6. Scope and references

[1] D. Leung, W. Matthews, *On the power of PPT-preserving and non-signalling codes*, IEEE Trans. Inf. Theory 61 (2015), 4486–4499, arXiv:1406.7142, https://arxiv.org/abs/1406.7142. Actual printed pp.10 and 13 explicitly request a complete characterization of channels exactly implementable with one Choi state and forward classical communication. Eqs. (54)–(56) prove the teleportation-covariant sufficient condition. We resolve their exact question in the full equal-input-output-dimension-two class, even against a larger converse set. We do not assert the unrestricted-dimensional characterization.

[2] S. Pirandola, R. Laurenza, C. Ottaviani, L. Banchi, *Fundamental limits of repeaterless quantum communications*, Nat. Commun. 8 (2017), 15043, https://arxiv.org/abs/1510.08863. Actual Eq. (8) defines Choi-stretchability; Proposition 2 proves teleportation covariance sufficient, and the discussions of amplitude-damping and other channels distinguish simulations using other resource states. The classical teleportation-simulation mechanism and operational relevance are antecedent; our qubit necessity is beyond any particular teleportation-covariance protocol.

[3] T. P. W. Cope, L. Hetzel, L. Banchi, S. Pirandola, *Simulation of non-Pauli channels*, Phys. Rev. A 96 (2017), 022323, https://arxiv.org/abs/1706.05384. Actual Definitions 3–4 specify resource-stretchability and Choi-stretchability, followed by the teleportation-covariance sufficient condition. Actual Theorem 16 classifies non-Pauli channels generated using a specified noisy-teleportation implementation and an amplitude-damping Choi resource. That is an adjacent lower/constructive result, not a necessity theorem for arbitrary LOCC from a channel's own Choi state. We do not claim all non-Pauli channels are unsimulable with other resources.

[4] G. Vidal, R. F. Werner, *Computable measure of entanglement*, Phys. Rev. A 65 (2002), 032314, https://arxiv.org/abs/quant-ph/0102117. Negativity and its LOCC monotonicity are classical. M. B. Plenio, *Logarithmic negativity: a full entanglement monotone that is not convex*, Phys. Rev. Lett. 95 (2005), 090503, https://arxiv.org/abs/quant-ph/0505071, addresses PPT-operation monotonicity. Equations (7),(21) give the direct form used here.

[5] A. Peres, *Separability criterion for density matrices*, Phys. Rev. Lett. 77 (1996), 1413–1415.

[6] M. Horodecki, P. Horodecki, R. Horodecki, *Separability of mixed states: necessary and sufficient conditions*, Phys. Lett. A 223 (1996), 1–8. The two-qubit PPT/separable equivalence is used exactly.

[7] M. Horodecki, P. W. Shor, M. B. Ruskai, *Entanglement breaking channels*, Rev. Math. Phys. 15 (2003), 629–641, https://arxiv.org/abs/quant-ph/0302031. Choi separability and measure-and-prepare characterization.

[8] M. B. Ruskai, S. Szarek, E. Werner, *An analysis of completely-positive trace-preserving maps on M2*, Linear Algebra Appl. 347 (2002), 159–187, https://arxiv.org/abs/quant-ph/0005004. Classical local-unitary Bloch normal forms and qubit-channel structure; no claim of novelty for the unital channel's Pauli reduction.

[9] K. Fang, *Entanglement cost of simulating qubit channels*, arXiv:2612.03467v1 (December 2, 2026), https://arxiv.org/abs/2612.03467. Actual Theorem 1 constructs an exact forward-LOCC simulator for every qubit-to-qubit channel from a specified pure two-qubit resource whose entanglement of formation equals that of the channel's normalized Choi state. It also identifies the parallel and adaptive Bell-pair simulation costs. That resource is generally not the (mixed) normalized Choi state itself. Our exact own-Choi classification and finite-copy negativity bounds do not contradict or duplicate this distinct resource optimization.

[10] V. Singh, M. M. Wilde, *Two-way assisted quantum and secret-key capacities from bipartite state distillation*, arXiv:2612.25102v1 (December 15, 2026), https://arxiv.org/abs/2612.25102. Actual §1.3 and Theorem 3.2 use approximate marginal outputs of joint simulations of many independent runs, with a shared state tailored to the average input. Page 5 also records the universal probabilistic identity-Bell-outcome simulation using one Choi state. These many-run/marginal and capacity results are not an exact deterministic one-copy simulation from a fixed maximally entangled Choi resource; our theorem does not contradict them.

Prior scope: targeted current primary searches for exact own-Choi simulation, the 2015 question, Choi-stretchability of nonunital qubit channels, arbitrary LOCC simulation and negativity located the classical covariance sufficiency, restricted noisy-teleportation models, other-resource simulations and channel-capacity frameworks cited above. Broad title/author/identifier and theorem-synonym searches in the research repository and raw WRS/AIRR registries did not locate an exact matching all-qubit iff classification. The result is restricted to an exact single-own-Choi resource problem or the specified finite-copy and error bounds. It does not identify the best other resource state, determine an unrestricted-dimensional simulation classification, or claim an arbitrary-channel capacity formula.

Proof and falsification audit: three independent cold mathematical reconstructions passed the deterministic classification, normalized filter derivative without a rank assumption, two-qubit negative-eigenvector argument, Pauli cancellation, forward sufficiency, exact witness optimization, heralded monotonicity and exact finite-copy bound. The directly reproducible numerical diagnostic in `diagnostic.py` (recorded output `diagnostic.txt`) evaluates 2,148 NPT Choi witnesses generated by independent random complex Kraus matrices of sizes two, three and four, with trace normalization imposed exactly by matrix square root. The maximum numerical discrepancy in (15) and (18) was (1.11 times 10^-15); all probe normalization and translation-length (22) checks passed. This computation is a falsification aid, not the proof.
