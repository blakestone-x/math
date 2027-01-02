# Simulating one qubit projective measurement forces antidegradability: an exact no-go theorem for strict transpose degradation with a qubit complement

## Abstract

Finite-dimensional transpose-degradable but nondegradable channels are now known, following the September 2026 strict examples and the December 2026 qutrit-rank classification. One explicit remaining branch asks whether a strict example can have complementary output dimension two. We exclude the entire branch, with no input dimension or Kraus-rank restriction. The underlying result is stronger: if a quantum channel has a qubit output, and its environment can reproduce the outcome probabilities of **one** fixed rank-one projective measurement on that output for every input, then the channel is antidegradable. Equivalently, for any bipartite positive operator with a qubit second system, an extension on an extra qubit that matches just that one diagonal marginal block already guarantees a genuine symmetric extension. The proof factors the positive operator into two rectangular blocks, derives equality of two Gram matrices from the measurement effect, and joins the two factors by a right unitary to build an exactly swap-symmetric purification. Since matrix transposition fixes the computational-basis projectors, transpose-antidegradability on a qubit output supplies precisely this single observable. Thus no support-minimal strict transpose-degradable triple \((d_A,d_B,2)\) exists, including the proposed residual triple \((4,5,2)\). No first strict existence claim is made.

## 1. Statements and source scope

Let \(\mathcal N:\mathcal L(A)\to\mathcal L(B)\) be a finite-dimensional quantum channel and let \(\mathcal N^c:\mathcal L(A)\to\mathcal L(E)\) be a complementary channel, defined by any Stinespring isometry \(V:A\to B\otimes E\). Antidegradability means that some CPTP map \(\mathcal D:E\to B\) satisfies \(\mathcal D\circ\mathcal N^c=\mathcal N\), while transpose-antidegradability requires only
\[
 \mathcal D\circ\mathcal N^c=T_B\circ\mathcal N,                 \tag{1}
\]
with \(T_B\) linear matrix transposition in a fixed orthonormal basis.

The following result contains the full new dimension exclusion.

**Theorem 1 (one-observable criterion for qubit antidegradability).** Suppose \(\dim B=2\) and \(Q\) is any rank-one orthogonal projection on \(B\). Then the following are equivalent:
1. \(\mathcal N\) is antidegradable.
2. There exists an effect \(P\) on \(E\), \(0\le P\le I_E\), such that
\[
  \operatorname{Tr}\!\left(P\,\mathcal N^c(X)\right)
       =\operatorname{Tr}\!\left(Q\,\mathcal N(X)\right)
            \qquad\hbox{for all density operators }X\text{ on }A.  \tag{2}
\]

The necessity follows immediately by pulling \(Q\) back through an antidegrading map. The sufficiency is the main point: simulation of one fixed nontrivial projective measurement, not all measurements, suffices to reproduce the full qubit output channel, possibly by a different channel from the measurement simulator. The proof also gives a constructive Stinespring isometry for an antidegrading map.

**Corollary 2.** Every transpose-antidegradable finite-dimensional channel whose output has dimension at most two is antidegradable. Consequently every transpose-degradable channel with complementary output dimension at most two is degradable. In particular no support-minimal strict transpose-degradable dimension triple \((d_A,d_B,2)\) exists, including the proposed residual triple \((4,5,2)\).

For the precise priority boundary, the original strict-separation question of Brádler [1] and Singh–Datta [2] has been answered affirmatively by Zhu–Wang [3] and independently by Uthirakalyani–Halder–Elkouss [4], both in September 2026, giving strict transpose-degradable dimension triples \((4,8,4)\) and \((4,6,4)\). An OpenRSI review in December explicitly attributed these earlier constructions and identified the componentwise-minimal dimension triples \((2,5,4),(3,4,3),(4,5,2)\) as remaining targets [5]. Eriksson [6], December 2026 version 2, established a strict \((3,5,3)\) example, ruled out \((3,4,3)\) via the UPB structure, and in Theorem 6.1 obtained general lower and lift bounds; Remark 6.2 expressly leaves the two qubit-edge branches open. The present result addresses the entire complementary-qubit branch negatively, not the original existence question, not the already settled rank-four two-qutrit obstruction, and not the remaining input-qubit branch \((2,d_B,d_E)\) with \(d_E\ge4\).

The proof of Theorem 1 is a simple linear-algebra construction. We give both its positive-operator formulation and the corresponding explicit channel realization.

## 2. A Gram-matching lemma

Let \(S,T\) be complex \(m\times r\) matrices. If
\[
                         SS^\dagger=TT^\dagger,                 \tag{3}
\]
then there exists an \(r\times r\) unitary \(U\) with \(S=TU\).

Indeed, \(S,T\) have the same positive singular values counted with multiplicity. Diagonalize the common matrix in (3): let \(w_i\) be orthonormal eigenvectors of its strictly positive eigenvalues \(\lambda_i\). Then \(S^\dagger w_i/\sqrt{\lambda_i}\) and \(T^\dagger w_i/\sqrt{\lambda_i}\) are orthonormal sets of the same cardinality in \(\mathbb C^r\). Choose a unitary taking the former set to the latter, extending arbitrarily on the orthogonal complements. Taking adjoints or expanding in the common \(w_i\)-basis shows that \(S=TU\). For example if \(U(S^\dagger w_i)=T^\dagger w_i\), then \(U^\dagger T^\dagger w_i=S^\dagger w_i\); both adjoints vanish on the common nullspace of (3), so \(U^\dagger T^\dagger=S^\dagger\), as required. This proof also covers rank zero, arbitrary nullspaces and rectangular matrices. No invertibility is required.

## 3. A one-diagonal-block characterization of symmetric extension

We first work with bipartite positive operators without trace normalization or local-rank assumptions. Let \(H\) be any finite-dimensional Hilbert space of dimension \(m\), and let \(B\simeq\mathbb C^2\). Write the space \(H\otimes B\) in block order given by the two qubit basis vectors. Every positive operator \(\rho\) on this space has a factorization
\[
 \rho=
 \begin{pmatrix}L\\R\end{pmatrix}
 \begin{pmatrix}L\\R\end{pmatrix}^{\!\dagger}
 =
 \begin{pmatrix}
 LL^\dagger&LR^\dagger\\
 RL^\dagger&RR^\dagger
 \end{pmatrix}, \qquad L,R\in\mathbb C^{m\times r}.                \tag{4}
\]
We may use the minimal rank \(r=\operatorname{rank}\rho\), or any larger \(r\) by adding zero columns. The case \(\rho=0\) is trivial; assume \(r\ge1\).

**Lemma 3.** The following are equivalent:
(i) \(\rho\) has a positive symmetric extension \(\widetilde\rho\) on \(H\otimes B\otimes B'\), where \(B'\simeq B\), having both marginals \(HB,HB'\) equal to \(\rho\).
(ii) There is a positive operator \(\Sigma\) on \(H\otimes B\otimes B'\) with \(HB\) marginal \(\rho\) such that the \((0,0)\) qubit block of its \(HB'\) marginal is \(LL^\dagger\).
(iii) There is an effect \(P\) on \(\mathbb C^r\) satisfying
\[
           L P L^\dagger+R P R^\dagger=LL^\dagger.               \tag{5}
\]

In fact (ii) does not need the extension to preserve the other diagonal block explicitly: this follows from the shared first marginal, but the off-diagonal block may be arbitrary. We prove all implications.

Clearly (i) implies (ii). For (ii) implies (iii), take the \((0,0)\) block of \(\Sigma\) in the \(B'\) basis, which is a positive operator \(Y\) on \(HB\) satisfying \(0\le Y\le\rho\), since the two diagonal blocks sum to \(\rho\). The hypothesis is
\(\operatorname{Tr}_B Y=LL^\dagger\).
Write \(F=\begin{pmatrix}L\\R\end{pmatrix}\), so \(\rho=FF^\dagger\). Every \(Y\) in the operator interval \(0\le Y\le FF^\dagger\) can be written
\[
                       Y=F P F^\dagger,\qquad 0\le P\le I_r.    \tag{6}
\]
For completeness, positivity of \(FF^\dagger-Y\) implies that \(Y\) is supported on \(\operatorname{ran}F\). Let \(F^+\) be the Moore–Penrose inverse and put \(P=F^+Y(F^+)^\dagger\). It is positive and bounded above by the projection \(F^+ F\le I_r\). The identity \(FPF^\dagger=Y\) follows from the support. This proves (6) also for redundant columns or singular \(\rho\). Taking the \(B\)-partial trace of (6) gives (5).

It remains to prove the nontrivial implication (iii) \(\Rightarrow\) (i). Rearrange (5) as
\[
                  R P R^\dagger=L(I_r-P)L^\dagger.               \tag{7}
\]
By Lemma 2, the two \(m\times r\) matrices \(R\sqrt P\) and \(L\sqrt{I_r-P}\) with equal left Gram matrices can be matched by a right unitary \(U\):
\[
                 R\sqrt P=L\sqrt{I_r-P}\,U.                      \tag{8}
\]
Define
\[
                  X_0=\sqrt P,\qquad
                  X_1=\sqrt{I_r-P}\,U.
\]
These may be singular, but their squared Gram sum is exactly
\[
                  X_0X_0^\dagger+X_1X_1^\dagger=I_r             \tag{9}
\]
and \(R X_0=L X_1\) by (8).

Construct a rectangular factor \(G:\mathbb C^r\to H\otimes B\otimes B'\) with its four qubit-pair blocks given by
\[
 \begin{array}{ll}
 G_{00}=L X_0,&G_{01}=L X_1,\\
 G_{10}=R X_0,&G_{11}=R X_1 .
 \end{array}                                                     \tag{10}
\]
Here indices are in the stated order \(B,B'\). The middle two blocks coincide, so the exchange operator \(F_{BB'}\) on the two qubits obeys \(F_{BB'}G=G\). In particular the positive operator \(\widetilde\rho=GG^\dagger\) is supported on the symmetric qubit-pair subspace, which is stronger than merely commuting with the swap.

For the \(HB\) marginal, trace out \(B'\), equivalently sum the column factors at each fixed \(B'\) label:
\[
 \begin{split}
 \operatorname{Tr}_{B'}GG^\dagger
 &=\begin{pmatrix}L\\R\end{pmatrix}
       X_0X_0^\dagger
       \begin{pmatrix}L\\R\end{pmatrix}^{\!\dagger}
   +\begin{pmatrix}L\\R\end{pmatrix}
       X_1X_1^\dagger
       \begin{pmatrix}L\\R\end{pmatrix}^{\!\dagger}\\
 &=\begin{pmatrix}L\\R\end{pmatrix}
       (X_0X_0^\dagger+X_1X_1^\dagger)
       \begin{pmatrix}L\\R\end{pmatrix}^{\!\dagger}
 =\rho
 \end{split}                                                     \tag{11}
\]
by (9). Swap invariance gives the same \(HB'\) marginal. Positivity, trace and normalization follow from the construction and (11). This proves Lemma 3.

Two features of this lemma are worth recording explicitly. First, in the extension with just one diagonal block matched, no assumption on positivity of the partial transpose of \(\rho\) is made: it is an arbitrary positive state with a qubit second factor. Second, the two factors in (7) are rectangular with equal left Gram matrices, so matching by a right unitary is always possible even for rank-deficient effects. This is the exact step that uses the existence of only two qubit levels; no simultaneous matching of more than one off-diagonal pair is required.

## 4. Deriving the effect equation from channel measurement simulation

Let \(|\Omega\rangle=(\dim A)^{-1/2}\sum_j|j\rangle_H|j\rangle_A\) be a normalized maximally entangled state on a copy \(H\) of the input and the input itself. The vector
\[
                  |\omega\rangle=(I_H\otimes V)|\Omega\rangle
\]
on \(HBE\) purifies the normalized channel Choi operator
\(\rho_{HB}=({\rm id}_H\otimes\mathcal N)(|\Omega\rangle\langle\Omega|)\).

Choose the qubit basis so that \(Q=|0\rangle\langle0|\); embed the factor order \(H,B,E\) accordingly. In bases of \(H,E\), write the coefficients of \(|\omega\rangle\) for the two qubit labels as \(m\times r\) matrices \(L\) and \(R\), where \(m=\dim H\), \(r=\dim E\). Then tracing over \(E\) gives exactly (4). Thus the factorization need not be minimal; it may be taken directly from the given Stinespring isometry.

If the environment effect is \(P_{\rm env}\) from (2), put \(P=P_{\rm env}^T\) in the chosen basis of \(E\). This is again an effect, since ordinary transposition of a Hermitian positive matrix is positive and fixes the identity. The subnormalized \(H\) operator obtained by applying that effect to the \(E\)-factor of \(|\omega\rangle\langle\omega|\) and discarding \(B,E\) equals
\[
       L P L^\dagger+R P R^\dagger.                             \tag{12}
\]
To verify the transpose convention, a vector with coefficients \(L_{ij}\) on \(H\otimes E\) gives, after taking the effect and tracing \(E\), the entries
\(\sum_{j,k}L_{ij}\overline{L_{i'k}}(P_{\rm env})_{kj}\), which are precisely those of \(L P_{\rm env}^T L^\dagger\). Sum the two orthogonal qubit labels to get (12). On the other hand, applying \(Q\) to the \(B\)-factor and tracing \(B,E\) gives \(LL^\dagger\).

Condition (2) for all density matrices is the equality of the two linear measurement functionals on the entire input matrix space: density matrices linearly span its Hermitian part, and complex linearity extends to all matrices. Equivalently, their normalized scalar Choi operators on \(H\) are equal (the Choi representation is injective). Taking the effects in the purification above therefore proves (5).

The equality (5) is now sufficient by Lemma 3 for a symmetric extension of the channel Choi state. Equivalently \(\mathcal N\) is antidegradable. To make explicit that no hidden compatibility theorem is needed, we can give an actual Stinespring isometry for the antidegrading channel.

From (8)–(9) choose \(X_0,X_1\) as above and define
\[
 W:E\longrightarrow B'\otimes F,\qquad
 W=|0\rangle_{B'}\otimes X_0^T
                  +|1\rangle_{B'}\otimes X_1^T,                \tag{13}
\]
where \(F\simeq\mathbb C^r\) is an auxiliary space with a matching basis. Then
\[
 W^\dagger W
   =\overline{X_0}X_0^T+\overline{X_1}X_1^T
   =(X_0X_0^\dagger+X_1X_1^\dagger)^T=I_r,
\]
so this is an isometry on the full given environment. Define the CPTP channel \(\mathcal D(Y)=\operatorname{Tr}_F(W Y W^\dagger)\). In the coefficients of the original Choi purification \(|\omega\rangle\), applying \(W\) to the \(E\)-index multiplies each row block on the right by \(X_0\) or \(X_1\), because the physical isometry block in (13) is \(X_i^T\). The resulting purification on \(HBB'F\) therefore has exactly the four blocks (10) and is symmetric in the two qubits. Its reduced state on \(HB'\) is \(\rho\) by (11) and symmetry. By construction this reduced state is also the normalized Choi operator of \(\mathcal D\circ\mathcal N^c\). Choi injectivity proves
\(\mathcal D\circ\mathcal N^c=\mathcal N\) on all input matrices.

This proves the sufficiency in Theorem 1. Necessity is the simple effect pullback \(P_{\rm env}=\mathcal D^\dagger(Q)\), positive and at most the identity because \(\mathcal D^\dagger\) is unital completely positive. Thus the criterion is exact in both directions.

## 5. Entire complementary-qubit dimension branch is impossible

For \(\dim B=2\), suppose transpose-antidegradability (1) holds. Choose \(Q\) to be either computational basis rank-one projector fixed by \(T_B\). Put \(P_{\rm env}=\mathcal D^\dagger(Q)\). Then for every input \(X\),
\[
 \operatorname{Tr}\!\left(P_{\rm env}\mathcal N^c(X)\right)
  =\operatorname{Tr}\!\left(Q\, T_B(\mathcal N(X))\right)
  =\operatorname{Tr}\!\left(Q\,\mathcal N(X)\right),
\]
where the last equality follows by transposing \(Q\), which fixes it. Thus (2) holds, so Theorem 1 supplies an ordinary antidegrading channel, proving the first assertion of Corollary 2. The one-dimensional output case is automatic (the output channel is the unique trace-to-scalar map).

Now return to any channel \(\Phi:A\to B\) with complementary channel \(\Psi:A\to E\) and \(\dim E\le2\). By swapping the two factors of its Stinespring isometry, \(\Phi\) is a complementary channel of \(\Psi\). If \(\Phi\) is transpose-degradable, precisely the defining equation says that \(\Psi\) is transpose-antidegradable. The already proved qubit-output assertion gives an ordinary antidegrading map of \(\Psi\), which is an ordinary degrading map from \(\Phi\) to \(\Psi\). No special choice of minimal Stinespring environment is necessary. Thus there is no strict transpose-degradable channel with complementary dimension two (or one), regardless of dimensions of its other systems.

In the dimension-minimality terminology used in [5,6], the entire branch \((d_A,d_B,2)\) is ruled out, including \((4,5,2)\) even when \(d_B\) is arbitrarily large. The other remaining branch with input dimension two and complementary dimension at least four is not settled here: the same Gram-matching proof applies to a **qubit duplicated output**, not to a qubit first/reference factor. These are different roles in the symmetric extension.

## 6. An exact SDP-sized reformulation and limitations

The one-observable criterion provides a particularly small semidefinite decision problem for antidegradability of any qubit-output channel:
\[
 \text{find }0\le P_{\rm env}\le I_E
 \quad\text{such that}\quad
 (\mathcal N^c)^\dagger(P_{\rm env})=\mathcal N^\dagger(Q).       \tag{14}
\]
These are simply affine linear equations in a single Hermitian effect, without an unknown channel Choi matrix on the product of environment and output. Equivalently in the bipartite factorization (4) it is (5). Feasibility also yields an explicit antidegrader by a single equal-Gram matching (8) and isometry (13).

Necessity means this test works for **any** choice of qubit rank-one projector \(Q\). Sufficiency says the existence for just one such projector is enough: one need not optimize over a measurement basis, and after proving feasibility for a fixed projector independently chosen beforehand the full result follows. The map constructed by (13) may differ from an initially provided transpose-degrading or measurement-simulating map. Thus the result is a statement about existence of ordinary simulation, not a claim that the given transpose map itself becomes ordinary under a change of basis.

No analogous criterion for a nontrivial but higher-dimensional output measurement is asserted. In (10) the single middle pair matching is sufficient for global symmetry only because the duplicated system is two-dimensional. With three or more levels, several off-diagonal pairs would require simultaneous matrix matching; the present one-unitary argument does not establish that.

## 7. Sources and scope check

[1] K. Brádler, *The Pitfalls of Deciding Whether a Quantum Channel Is (Conjugate) Degradable and How to Avoid Them*, Open Syst. Inf. Dyn. 22, 1550026 (2015), arXiv:1507.06159. https://arxiv.org/abs/1507.06159 .

[2] S. Singh and N. Datta, *Detecting Positive Quantum Capacities of Quantum Channels*, npj Quantum Inf. 8, 50 (2022), arXiv:2105.06327. https://arxiv.org/abs/2105.06327 .

[3] C. Zhu and X. Wang, *Private communication via zero-private-capacity quantum channels*, arXiv:2609.10520, September 2026, Sec.3.1 and App.A explicit transpose-simulator, Theorem 1 private superactivation. https://arxiv.org/html/2609.10520v1 .

[4] Uthirakalyani G., P. Halder and D. Elkouss, *Private communication from Pauli channels with no privacy*, arXiv:2609.20133, September 2026, Sec.2, Eqs.(2)–(8), Sec.4, Eq.(50), Sec.5. https://arxiv.org/html/2609.20133v1 .

[5] OpenRSI Physics Commons, December 17, 2026 review finding explicitly attributing the prior strict examples [3,4] and listing the remaining minimal dimension triples, in *Existence of a transpose-degradable quantum channel that is not degradable*. https://openrsi.foundation/openrsi-physics/commons/review-findings/ . The review is cited to identify the precise remaining problem, not as a mathematical input.

[6] L. Eriksson, *Transpose Degradability Strictly Beyond Degradability: Exact Weyl-Heisenberg Separation at (3,5,3), the (3,4,3) UPB No-Go Theorem, and Tripartite Marginal Geometry*, AIRR ARR-2026-5YTWF76D5B9T68SE, version 2, December 28, 2026. Theorem 6.1 and Remark 6.2 explicitly leave the qubit-edge branches open. https://airr.science/papers/ARR-2026-5YTWF76D5B9T68SE/ARR-2026-5YTWF76D5B9T68SE-v2.pdf . This exact prior also contains the rank-four two-qutrit obstruction and output dimension lower bound five; no priority claim is made for those results. The direct PDF was inspected for both the prior theorem and the stated remaining branch.

Standard antidegradability–two-extendibility equivalence, purification/Choi injectivity, and equal-Gram matrix factorizations are classical; the specific one-projector simulation criterion and symmetric purification construction above constitute the asserted strengthening. No previously established formula for two-qubit symmetric extendibility is used, and our dimension statement holds for arbitrary input, not just qubit input. Independent live/current review of the entire-record WRS/AIRR corpus (14,045 and 5,307 records) and targeted searches for qubit-output transpose-antidegradability, single-projective-measurement simulation and symmetric-extension diagonal blocks found no matching theorem beyond the distinct classical two-qubit criteria. The complete current canonical repository tree at 6bcef1dd6594589429b2f9fc5c92c176b145c8e2 was checked for the broad related aliases; the only close existing work is the distinct higher-dimensional noisy Werner–Holevo observable-shadow result. Two independent cold mathematical reviews and the directing reviewer independently reconstructed the full proof, including the equal left Gram alignment, effect decomposition with redundant columns, symmetric block factor, environment transpose convention and explicit isometry.
