# Complete tensor-product classification of PFE quantum channels: Shirokov–Bulinski Remark 2

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `c1d5e8452ab5d797f275e28f1178ad4300615acf1e17056a0633afa7550e67e0`. No human peer review or settled priority.

Independently internally audited proof, 26 December 2026. Source M. E. Shirokov and A. V. Bulinski, *On quantum channels and operations preserving finiteness of the von Neumann entropy*, Lobachevskii J. Math. 41 (2020), 2383–2396, DOI10.1134/S1995080220120392, arXiv:2004.03582v1. Exact preprint §3.3 Proposition2 (printed p10), Proposition3 and Remark2 (p11). No external claim or publication.

A channel is PFE if it maps every finite-von-Neumann-entropy input state to a finite-entropy output state. The source's Theorem1 (p7, credited to Shirokov arXiv:1704.01905) says this is equivalent to bounded output entropy on pure inputs. For infinite-dimensional input systems, Proposition2 splits PFE channels into class A (bounded output entropy on **all** states), class B (bounded complementary output entropy on all states), and class C (both output and complementary output entropies are infinite for at least one common state, but uniformly finite on pure states). Proposition3 proves tensors of two A channels stay A and two B channels stay B; tensors from different classes are not PFE. Unresolved Remark2 conjectures that a class C channel tensored with another PFE channel is never PFE, in the continuing context that *both input Hilbert spaces are infinite-dimensional*. We prove the assertion in that scope, including C⊗C, without assuming either is a convex mixture of A and B.

## Theorem

Let \(\Phi:\mathfrak T(H_A)\to\mathfrak T(H_B)\) be a class C channel, and let \(\Psi:\mathfrak T(H_C)\to\mathfrak T(H_D)\) be **any** quantum channel with infinite-dimensional input \(H_C\); all Hilbert spaces separable as usual. Then
\[
 \sup_{\|\psi\|=1,\ \psi\in H_A\otimes H_C}
 S\big((\Phi\otimes\Psi)(|\psi\rangle\langle\psi|)\big)=+\infty.
\]
In fact the supremum is already infinite over pure inputs of finite Schmidt rank. Consequently \(\Phi\otimes\Psi\) is not PFE. Together with credited Proposition3 (and the immediate fact that a PFE tensor requires each factor PFE), this completely classifies PFE tensor products of any two channels with infinite-dimensional inputs: they are PFE precisely when both belong to A or both belong to B.

More generally write \(\chi_\perp(\Lambda)\) for the supremum of the Holevo information of a finite ensemble of outputs from mutually orthogonal unit input vectors, allowing an arbitrary finite-dimensional output compression/quantum channel before evaluating that Holevo information. It can take the value \(+\infty\). For arbitrary \(\Phi,\Psi\) with infinite-dimensional input of \(\Psi\), and a chosen Stinespring complement \(\widehat\Phi\), we prove
\[
 \sup_{\psi\ {\rm finite\ Schmidt\ rank},\,\|\psi\|=1}
 S\big((\Phi\otimes\Psi)(|\psi\rangle\langle\psi|)\big)
 \ \ge\ \frac12\min\{\chi_\perp(\Phi),\chi_\perp(\widehat\Phi)\}.
 \tag{1}
\]
The same inequality holds even if input of \(\Phi\) is finite-dimensional; no such restriction is needed in that factor for the lower bound. The class C result follows since both orthogonal-ensemble Holevo suprema are infinite.

The infinite-dimensional input assumption on \(\Psi\) is essential to the source scope. If its input is finite-dimensional, any Stinespring pure input between it and \(A\) has finite Schmidt rank bounded by that dimension; a class C \(\Phi\) tensored with a finite-dimensional identity channel is PFE. Thus unrestricted literal wording without the contextual input-dimension assumption would be false. We claim the precise conjecture in the Proposition3 context, not arbitrary finite ancillas.

## 1. A marginal escape lemma for every infinite-input isometry

Fix a Stinespring isometry \(V:H_C\to H_D\otimes H_F\) of \(\Psi\), so \(\Psi\) and \(\widehat\Psi\) correspond to the respective output systems D and F. Pick an orthonormal sequence \((c_n)\) in \(H_C\), and put \(v_n=Vc_n\). Then the \(v_n\) are orthonormal and weakly converge to zero. Let \(a_n=\operatorname{Tr}_F|v_n\rangle\langle v_n|\) and \(b_n=\operatorname{Tr}_D|v_n\rangle\langle v_n|\). These are density matrices. The trace class on a separable Hilbert space is the Banach dual of the compact operators; the bounded ball is weak-* compact and metrizable (compact operators separable). Pass to a subsequence so that both marginal sequences converge against every compact test operator, to positive trace-class operators \(a,b\), each of trace≤1. This also works if one of the two output spaces is finite-dimensional.

For any finite-rank orthogonal projections \(P\) on D, \(Q\) on F, the projection \(P\otimes Q\) is finite rank. The inequality
\[
 P\otimes I+I\otimes Q\le I+P\otimes Q
\]
follows by expanding \((I-P)\otimes(I-Q)\ge0\). Test against \(v_n\). The expectation of \(P\otimes Q\) tends zero because \(v_n\) is weakly null and this operator is finite rank. Hence \(\operatorname{Tr}Pa+\operatorname{Tr}Qb\le1\). Increasing \(P,Q\) to identity yields \(\operatorname{Tr}a+\operatorname{Tr}b\le1\). In particular one of the two marginal deficits \(1-\operatorname{Tr}a,\ 1-\operatorname{Tr}b\) is at least \(1/2\). Fix a side \(S\in\{D,F\}\) attaining such deficit. Let \(\Lambda\) denote the marginal channel on S (either \(\Psi\) or \(\widehat\Psi\)), and let \(T_n=\Lambda(|c_n\rangle\langle c_n|)\), converging weak-* to \(T\ge0\) of trace≤1/2.

**Gliding-hump statement.** For every integer \(m\ge1\), every \(0<c<1/2\), and every \(\epsilon>0\), one can find \(m\) distinct members \(u_1,\ldots,u_m\) of the subsequence (thus orthonormal) and pairwise orthogonal finite-rank output projections \(Q_1,\ldots,Q_m\) on S satisfying
\[
 q_{ij}:=\operatorname{Tr}Q_i\Lambda(|u_j\rangle\langle u_j|),\qquad
 q_{ii}\ge c,\qquad q_{ij}\le\epsilon\quad (i\ne j).
 \tag{2}
\]
The chosen side S is fixed before \(m,c,\epsilon\) are chosen.

Proof: let \(P_N\uparrow I\) be coordinate finite-rank projections on S (it must be infinite-dimensional because its limit trace deficit is positive). Choose \(N_0\) so \(\operatorname{Tr}(I-P_{N_0})T<\epsilon/2\). Inductively, before step \(i\), choose a lower cutoff \(L_i\ge N_0\) beyond the upper cutoff of every earlier \(Q_j\), large enough that each previous selected marginal state has trace \(<\epsilon\) in \(I-P_{L_i}\). This is possible for finitely many trace-class states. All earlier \(Q_j\) lie beyond \(N_0\), so their expectations under \(T\) are <ε/2. Choose a sufficiently late unused member \(u_i=c_n\) so that \(\operatorname{Tr}Q_j T_n\le\epsilon\) for every previous j, by convergence on finite-rank tests; also
\[
 \operatorname{Tr}(I-P_{L_i})T_n
 =1-\operatorname{Tr}P_{L_i}T_n
 >c
\]
since its limit is at least 1/2. Then choose finite upper cutoff \(U_i>L_i\) with \(Q_i=P_{U_i}-P_{L_i}\) capturing mass at least c of \(T_n\). Earlier states have expectation <ε in \(Q_i\) by cutoff, and all other required bounds and orthogonality follow. This proves (2). It does not assert a positive-capacity quantum code; it is only a classical partial-label measurement extracted from one of the two Stinespring sides.

## 2. Sending an orthogonal ensemble across the product cut

Fix the Stinespring isometry \(W:H_A\to H_B\otimes H_E\) of \(\Phi\), with output \(\Phi\) on B and complement \(\widehat\Phi\) on E. We use the pure global output in \(B\otimes D\otimes E\otimes F\), with bipartition \(BD\,|\,EF\). If the escaping side S from §1 is F, let \(R=B\) and \(\Gamma=\Phi\). If S is D, let \(R=E\) and \(\Gamma=\widehat\Phi\). In either case R is on the opposite side of the bipartition from S.

Fix any finite orthonormal collection \(a_1,\ldots,a_m\in H_A\), positive probabilities \(p_i\) summing to 1, and any finite-dimensional output channel \(L\) on R, with target \(R_f\). Write \(\Gamma_f=L\circ\Gamma\) and \(\rho_i=\Gamma_f(|a_i\rangle\langle a_i|)\), \(\bar\rho=\sum_i p_i\rho_i\). The finite Holevo information is
\[
 X=S(\bar\rho)-\sum_i p_i S(\rho_i)\ge0 .
\]
Choose any \(0<c<1/2\), and for arbitrary ε>0 choose \(u_i,Q_i\) as in (2), with q_{ii}≥c. Form the pure input
\[
 |\psi\rangle=\sum_{j=1}^m\sqrt{p_j}\,a_j\otimes u_j .
\]
It has norm 1 and finite Schmidt rank (indeed its displayed orthonormal families are Schmidt bases). Measure S with the POVM \(M_i=(c/q_{ii})Q_i\), \(1\le i\le m\), and \(M_0=I-\sum_i M_i\). These are positive effects summing to identity since each scale≤1 and the Q_i are orthogonal. Also process R by \(L\). The real resulting classical-quantum state on outcome Y and \(R_f\) has block \(W_i\) for outcome i, namely
\[
 W_i=\sum_{j,l=1}^m \sqrt{p_jp_l}\,
      \Gamma_f(|a_j\rangle\langle a_l|)
      \langle u_l|\Lambda^*(M_i)|u_j\rangle.
 \tag{3}
\]
This is obtained by expanding the pure input density matrix and taking the partial traces through the tensor of channels. For i≥1 the \(j=l=i\) term is exactly \(c p_i\rho_i\).

We bound all other terms. Define \(E_i=\Lambda^*(M_i)\), a positive contraction. For j≠i, \(\langle u_j|E_i|u_j\rangle\le\epsilon\) since \(M_i\le Q_i\); all diagonal entries≤1. Positivity and Cauchy–Schwarz imply
\[
 |\langle u_l|E_i|u_j\rangle|
 \le \sqrt{\langle u_j|E_i|u_j\rangle
                  \langle u_l|E_i|u_l\rangle}
 \le \sqrt\epsilon
\]
unless j=l=i (take ε≤1). For arbitrary trace-class X, a CPTP map is trace-norm contractive: its dual is unital CP, operator-norm contractive by the Schwarz inequality. Thus
\(\|\Gamma_f(|a_j\rangle\langle a_l|)\|_1\le1\).
Using \((\sum_j\sqrt{p_j})^2\le m\), (3) gives
\[
 \|W_i-cp_i\rho_i\|_1\le m\sqrt\epsilon
 \quad(i=1,\ldots,m).
\]
The marginal on \(R_f\) is exactly \(\bar\rho\), since the u_i are orthonormal and the measurement is trace-preserving, whence \(W_0=\bar\rho-\sum_{i\ge1}W_i\). Therefore
\[
 \|W_0-(1-c)\bar\rho\|_1\le m^2\sqrt\epsilon.
\]
The total trace norm between the actual cq state and the ideal cq state with success blocks \(cp_i\rho_i\) and erasure block \((1-c)\bar\rho\) is at most \(2m^2\sqrt\epsilon\), by direct sum of blocks. The ideal cq mutual information between \(R_f\) and Y is exactly \(cX\): the R marginal is \(\bar\rho\); conditioning on a success label gives \(\rho_i\) with probability \(cp_i\); conditioning on erasure gives \(\bar\rho\) with probability \(1-c\). All systems of this approximation are finite-dimensional (m+1 classical outcomes and the fixed target of L). Hence ordinary finite-dimensional entropy continuity implies the actual mutual information tends to \(cX\) as ε→0, even though the chosen pure inputs may vary with ε. No infinite-dimensional entropy continuity is assumed.

## 3. Entropy lower bound from the cross-cut measurement

For each above pure input, write
\[
 |\Omega\rangle=(W\otimes V)|\psi\rangle
\]
as pure on the bipartition \(BD\,|\,EF\) (up to harmless tensor factor permutation). Its two reduced states have the same nonzero eigenvalues by Schmidt decomposition, and the output entropy \(E=S((\Phi\otimes\Psi)(|\psi\rangle\langle\psi|))\) is their common entropy, possibly infinite. Measure S only, leaving the entire opposite side \(U\) (either BD or EF) as quantum system. If E is infinite the desired lower bound for this input is trivial. Otherwise the marginal on U has finite entropy E, so every nonzero-probability conditional state from this finite outcome measurement has finite entropy by entropy concavity, and the resulting cq mutual information is its Holevo quantity
\[
 I(U:Y)= S(\Omega_U)-\sum_y p_y S(\Omega_{U|y})\le E.
\]
The actual cq state on \(R_f,Y\) is obtained from this cq state by discarding the other tensor factors of U and applying L to R. By monotonicity of quantum relative entropy, Holevo information cannot increase under this channel (equivalently cq mutual information data processing). Thus
\[
 I(R_f:Y)\le S((\Phi\otimes\Psi)(|\psi\rangle\langle\psi|)).
\]
Let \(M\) be the supremum of the product output entropy over finite-Schmidt-rank unit inputs. For the arbitrary ensemble and channel L fixed above, the ε→0 construction proves \(M\ge c X\). Since all \(0<c<1/2\) are allowed and the selected side S remains fixed, \(M\ge (1/2)\chi_\perp(\Gamma)\), including the case \(+\infty\). Our choice of \(\Gamma\) was one of \(\Phi,\widehat\Phi\), proving (1).

This is a cross-cut estimate; measuring the escaping side and pairing it with the **same** side of Φ would not bound the entanglement across the product channel cut. The proof explicitly uses the opposite-side choice above.

## 4. Applying the bound to class C

By definition of class C and Theorem1 of the source, the output entropy of \(\Phi\) on pure inputs is uniformly bounded by some \(C_0<\infty\). On pure states the complementary entropy is exactly equal by the Stinespring Schmidt decomposition, hence the same constant works for \(\widehat\Phi\). Both have unbounded output entropy on all states (indeed a common state has infinite output entropy by class C definition).

Let \(\Gamma\) be either branch. Choose an input state \(\rho\) with \(S(\Gamma(\rho))=+\infty\). Spectrally truncate \(\rho\) to normalized finite-rank \(\rho_m\), tending in trace norm to \(\rho\). Since channels contract trace norm, lower semicontinuity gives \(S(\Gamma(\rho_m))\to+\infty\) (liminf is infinite). For each \(\rho_m=\sum_{i=1}^m p_i|a_i\rangle\langle a_i|\), its spectral vectors are orthonormal. Each output entropy in this ensemble is ≤C_0, and the entropy of their finite mixture is finite by the usual upper entropy mixture inequality
\[
 S(\Gamma(\rho_m))\le H(p)+\sum_i p_i S(\Gamma(|a_i\rangle\langle a_i|))\le \log m+C_0.
\]
Thus its Holevo information is finite but grows arbitrarily large as \(m\) varies.

For any fixed finite ensemble with finite entropies, this Holevo information can be approximated by a finite-dimensional compression, as required by our definition of \(\chi_\perp\). Choose finite-rank \(P_N\uparrow I_R\) and the channel
\[
 L_N(X)=P_N X P_N\oplus [\operatorname{Tr}((I-P_N)X)]|*\rangle\langle *|,
\]
mapping to \(\operatorname{Ran}P_N\oplus\mathbb C|*\rangle\). Embed these targets in the common Hilbert space \(H_R\oplus\mathbb C\). For every state \(\tau\), \(L_N(\tau)\to\tau\oplus0\) in trace norm by finite-rank strong compression (for trace class). For the finite ensemble states \(\tau_i\) and average \(\bar\tau\), the Holevo quantity is \(\sum_i p_i D(\tau_i\Vert\bar\tau)\). Under \(L_N\) each relative entropy cannot increase by data processing, while joint lower semicontinuity and the trace norm convergence give liminf ≥ original value. Hence the compressed Holevo quantities converge to the original finite quantity. This step avoids any entropy discontinuity issue. Consequently \(\chi_\perp(\Gamma)=+\infty\) for both branches. Apply (1) and the source's pure-output boundedness characterization to conclude product not PFE.

If desired, the failure can be expressed as an explicit existence of a finite-entropy input with infinite output entropy, rather than solely invoking the characterization: take a sequence of pure product-system inputs whose output entropy is ≥2^j, and their countable mixture with weights 2^{-j}. Its input entropy is at most the finite Shannon entropy of the weights (standard entropy mixture upper bound by approximation or purification), while concavity of output entropy gives infinite output entropy. The pure-input witnesses need not themselves have infinite entropy; only their supremum is proved infinite. This observation exactly matches the PFE definition.

For general PFE tensor classification, if a product is PFE then each factor is PFE (tensor a finite-entropy input with any pure state, and marginal product entropy dominates each factor). Proposition2 categorizes them and Proposition3 deals with all combinations omitting C; our proof completes C and even allows arbitrary infinite-input partner. Finite-dimensional partner caveat: for any finite-dimensional identity ancilla R of dimension q and PFE Φ, finite input entropy of \(\tau_{AR}\) implies \(S(\tau_A)\le S(\tau_{AR})+\log q\) by Araki–Lieb. Therefore \(S((\Phi\otimes I_R)(\tau_{AR}))\le S(\Phi(\tau_A))+\log q<\infty\). No contradiction to the contextual conjecture.

## 5. Prior status and scope

- Exact source arXiv:2004.03582v1 printed pp7,10–11 Theorem1, Corollary2, Proposition2, Proposition3, Remark2 read directly. The pure-input criterion is credited to Shirokov, *Simple characterization of positive linear maps preserving continuity of the von Neumann entropy*, arXiv:1704.01905. Proposition3's same-class tensor closure and different-class obstruction are not claimed new.
- Used standard Stinespring isometry, trace-class duality with compact operators, weak-* sequential compactness for bounded sets over separable predual, positive-effect Cauchy–Schwarz, CPTP trace norm contraction, entropy of pure bipartitions, Holevo data processing, finite-dimensional entropy continuity, and lower semicontinuity of relative entropy. The marginal escape and partial labeling gliding-hump construction combine these into a cross-cut bound.
- Direct current repository source ID 2004.03582 returned zero. Direct conventional exact source/title, Remark2, class-C tensor PFE and current preprint/TrueTuring/aiXiv/Hexagon/WorldResearchState indexed searches located the original and related work but no matching proof; priority provisional, not absolute. The unrelated subsequent source conjecture σ-convex versus closed convex roof in §4.1, and discrete versus continuous entanglement of formation on all infinite-dimensional states in §4.2, are **not** addressed.
- The theorem concerns ideal abstract quantum channels and entropies; no hardware implementation, physical transmission protocol, or operational rate guarantee is made. The weak partial-label measurement is finite for each selected ensemble and is used only for a mathematical lower bound.
