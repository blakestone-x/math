# A logarithmic entanglement-breaking index and exact isotropic-flat hierarchy for heterogeneous tensor-Pauli PPT channels

**Status:** complete mathematical proof, independently reconstructed and exact boundary diagnostic independently replayed; final external prior screening complete for the scoped claim. The general PPT-squared conjecture has negative examples outside the class; no unrestricted conjecture is claimed.

## Abstract

Let \(n\ge1\), \(d=2^n\), and let \(\Phi_1,\ldots,\Phi_k\) be arbitrary, not necessarily identical, completely positive trace-preserving PPT channels on \(M_d(\mathbb C)\) diagonal in the same \(n\)-qubit Pauli operator basis. We prove that after each \(k\le n\) factors the resulting Pauli probability is a convex mixture of uniform distributions on affine \(k\)-dimensional isotropic symplectic flats. Consequently its Choi matrix has Schmidt number at most \(2^{\max(n-k,0)}\); after \(n=\log_2 d\) factors the composition is a mixture of stabilizer-basis measure-and-prepare channels, hence entanglement breaking. A rational three-qubit PPT example excludes a universal two-level jump in this convex hierarchy at the first step; tensor extensions give further exact structural boundaries. The proof recursively compresses each channel to a pair of classical stabilizer-syndrome blocks. Each nonzero normalized compression is a PPT Pauli channel on the remaining logical qubits. Its Bell probabilities are at most the reciprocal of the logical dimension; a convex decomposition into equal-weight pairs of Pauli errors therefore reveals an additional logical Pauli measurement in every branch. The argument is exact and heterogeneous, requires neither spectral convergence nor a uniform quantitative distance from a boundary, and constructs a Kraus representation of the composition with the stated rank bound. It does not assert that two factors always suffice when \(n\ge3\).

## 1. Definitions and theorem

Write \(V=\mathbb F_2^{2n}\), with its nondegenerate alternating bilinear form \([v,w]\). On \(\mathcal H=(\mathbb C^2)^{\otimes n}\), choose Hermitian Pauli operators \(P_v\) of square identity, \(P_0=I\), satisfying
\[
 P_vP_w=\zeta(v,w)P_{v+w},\qquad
 P_vP_w=(-1)^{[v,w]}P_wP_v,\qquad
 \operatorname{Tr}(P_vP_w)=d\,\mathbf1_{v=w}.
\]
Here \(\zeta(v,w)\in\{1,-1,i,-i\}\); its value never affects a conjugation or a measurement. By a Pauli channel we mean
\[
 \Phi(X)=\sum_{v\in V}p_v P_vXP_v,\qquad p_v\ge0,\quad\sum_vp_v=1.                 \tag{1}
\]
This is exactly the class of CPTP maps diagonal in the Pauli basis: conjugations give the full character table of \(V\), and complete positivity of a Pauli-diagonal map is equivalent to nonnegativity of the resulting Bell eigenvalues.

A map \(\Phi\) is PPT if both \(\Phi\) and \(T\circ\Phi\) are completely positive, with \(T\) matrix transpose in the specified basis. This is equivalent to positivity of the partial transpose of its Choi matrix, and independent of choice of local bases. Schmidt number of a positive bipartite operator is the least integer \(s\) for which it is a finite positive sum of projectors onto vectors of Schmidt rank at most \(s\). The normalized Choi state of a channel has Schmidt number at most \(s\) if and only if there exists a Kraus representation whose individual operators have matrix rank at most \(s\): vectorization identifies matrix rank with Schmidt rank, and the Choi correspondence identifies positive decompositions with Kraus representations.

**Theorem 1.** For every \(n\ge1\), every \(k\ge0\), and every sequence of PPT channels of form (1) on the same \(n\)-qubit Pauli system, one has
\[
 \mathrm{SN}\big(J(\Phi_k\circ\cdots\circ\Phi_1)\big)
 \le 2^{\max(n-k,0)}.                                                        \tag{2}
\]
For \(k=0\) the composition is the identity. Thus \(n\) factors suffice for entanglement breaking. The estimate is valid for completely positive, completely copositive Pauli-diagonal maps without a trace-preserving assumption as well, interpreted as a statement about their positive Choi operators (the zero case being trivial).

Before proving this theorem, we establish the needed local algebra and two elementary convex facts.

## 2. Bell probabilities and equal-pair decomposition

Let \(D\ge2\), and let \(\Psi\) be a PPT Pauli channel on \(M_D\) (in this section \(D\) is a power of two). Its normalized Choi matrix is
\[
 \rho_\Psi=\sum_vp_v|\Omega_v\rangle\langle\Omega_v|,\quad
 |\Omega_v\rangle=(I\otimes P_v)|\Omega\rangle,\quad
 |\Omega\rangle=D^{-1/2}\sum_{j=1}^D|j,j\rangle.
\]
The vectors are orthonormal by the Pauli trace identity. For every maximally entangled projector \(B=|\Omega_v\rangle\langle\Omega_v|\), the partial transpose \(B^\Gamma\) is a unitary conjugate of \(\mathrm{SWAP}/D\), hence \(B^\Gamma\le I/D\). Consequently
\[
 p_v=\operatorname{Tr}(\rho_\Psi^\Gamma B^\Gamma)
 \le D^{-1}\operatorname{Tr}\rho_\Psi^\Gamma=D^{-1}.                          \tag{3}
\]
In particular every probability is at most \(1/2\).

**Lemma 2 (equal-pair polytope).** Every probability vector on a finite set \(A\) with \(p_a\le1/2\) is a convex combination of the uniform distributions on two distinct elements of \(A\).

Indeed, after multiplying by two, the polytope is \(\{x\in[0,1]^A:\sum x_a=2\}\). If a vector has a fractional coordinate, there are at least two fractional coordinates (the sum is an integer); perturb one up and the other down by a sufficiently small amount to write the vector as a nontrivial midpoint of two different feasible vectors. Thus all vertices are exactly the zero-one vectors with two ones. A bounded finite-dimensional polytope is the convex hull of its vertices. Equivalently one can iterate the perturbations to remove fractional coordinates in finitely many steps.

For distinct labels \(a,b\), put \(w=a+b\ne0\). Phases cancel in conjugations, so the uniform pair of Pauli errors is exactly
\[
 \frac12(\operatorname{Ad}P_a+\operatorname{Ad}P_b)
 =\operatorname{Ad}P_a\circ\mathcal D_w,\qquad
 \mathcal D_w(X)=\frac12(X+P_wXP_w)
 =E_{w,+}XE_{w,+}+E_{w,-}XE_{w,-},                                          \tag{4}
\]
where \(E_{w,\pm}=(I\pm P_w)/2\). Each projection has rank \(D/2\), since \(P_w\) is traceless and Hermitian unitary. The Pauli unitary \(P_a\) permutes its two eigenspaces. Thus a normalized PPT Pauli channel on a nonzero number of logical qubits is a convex mixture of maps whose individual Kraus operators have ranges in one of two complementary Pauli eigenspaces of half the dimension. The detailed meaning of these eigenspaces inside a larger stabilizer block is the next lemma.

## 3. Stabilizer blocks, logical Pauli operators, and PPT compression

Let \(L\subset V\) be an isotropic linear subspace of dimension \(r\le n\), so \([l,l']=0\) for \(l,l'\in L\). Choose a basis \(l_1,\ldots,l_r\). The commuting involutions \(P_{l_j}\) have joint eigenspace projections
\[
 E_s=2^{-r}\prod_{j=1}^r\big(I+(-1)^{s_j}P_{l_j}\big),
 \qquad s\in\mathbb F_2^r.                                                    \tag{5}
\]
The convention in (5) is a factor \(2^{-r}\) in front of the product. Empty products give \(I\). They sum to \(I\), are pairwise orthogonal, and all have dimension \(D=2^{n-r}\): expanding the product, only the identity term has nonzero trace, since independence of the \(l_j\) implies that no nonempty subset has zero sum.

The Pauli operator \(P_v\) maps \(\mathcal H_s=\operatorname{ran}E_s\) unitarily onto \(\mathcal H_{s+\delta(v)}\), where
\[
 \delta(v)_j=[v,l_j],\qquad \ker\delta=L^\perp.                               \tag{6}
\]
The map \(\delta\) is onto by nondegeneracy of the symplectic form and independence of the basis. The induced alternating form on \(L^\perp/L\) is nondegenerate, and that quotient has dimension \(2(n-r)\). Choose a linear symplectic basis of this quotient and lifts into \(L^\perp\). We recall why these lifts act as the ordinary Pauli operators of \(n-r\) logical qubits on any fixed block \(\mathcal H_s\). The lifted paired generators yield Hermitian involutions \(X_j,Z_j\), with the usual anticommutation for matching indices and commutation otherwise. In particular the \(Z_j\) commute. Their joint eigenspaces have equal dimension, because the \(X_j\) flip the corresponding sign and leave the other signs unchanged. There are \(2^{n-r}=D\) possible signs; any nonzero joint eigenspace therefore forces all to be one-dimensional. Choose a unit vector in the all-plus space and apply products of the commuting \(X_j\) to obtain a basis in which these operators are the usual tensor Pauli generators. Every \(P_w\) with \(w\in L^\perp\) acts, up to a scalar phase, as precisely the corresponding Pauli label in \(L^\perp/L\); the generators from \(L\) act by scalars on this block. No classification theorem about the Clifford group is required.

For each \(s\), fix a Pauli operator \(P_{q_s}\) mapping \(\mathcal H_0\) onto \(\mathcal H_s\) (choose \(q_0=0\)), and fix an isometry \(W_0:\mathbb C^D\to\mathcal H_0\) identifying the logical generators as just described. Put \(W_s=P_{q_s}W_0\). If \(\delta(v)=t+s\), then
\[
 W_t^*P_vW_s=W_0^*P_{q_t}^*P_v P_{q_s}W_0
 \quad\text{is a unit-modulus scalar times a logical Pauli},                \tag{7}
\]
since \(q_t+v+q_s\in L^\perp\). If the syndrome condition fails, the operator is zero, by orthogonality of the joint eigenspaces.

For a channel \(\Phi\) of form (1), define the logical block map
\[
 \Phi_{t,s}^{L}(X)= W_t^*\Phi(W_sXW_s^*)W_t.                                 \tag{8}
\]
This is completely positive. Equations (1), (6), and (7) give
\[
 \Phi_{t,s}^{L}(X)=\sum_{u\in L^\perp/L}b_{t,s,u}\,\widetilde P_uX\widetilde P_u^*,
 \quad b_{t,s,u}\ge0,\quad
 b_{t,s}:=\sum_u b_{t,s,u}=\sum_{\delta(v)=t+s}p_v.                           \tag{9}
\]
In particular \(\operatorname{Tr}\Phi_{t,s}^{L}(X)=b_{t,s}\operatorname{Tr}X\), independent of the logical state. If \(b_{t,s}=0\), the map vanishes. Otherwise dividing by it gives a normalized Pauli channel.

If \(\Phi\) is PPT, then the map (8) is also PPT. To see this explicitly, let \(\iota_s(X)=W_s XW_s^*\) and \(\pi_t(Y)=W_t^*YW_t\). Both are CP. Moreover \(T_D\circ\pi_t\circ T_d\) is CP, with Kraus operator \(\overline W_t^{\,*}\), because conjugation by \(W_t^*\) becomes conjugation by its entrywise complex conjugate. Hence
\[
 T_D\circ\Phi^L_{t,s}
 =(T_D\circ\pi_t\circ T_d)\circ(T_d\circ\Phi)\circ\iota_s
\]
is CP. Positive scalar division preserves PPT. This proof does not assume the encoding isometries are real.

Finally, for any operator \(X\) supported on \(\mathcal H_s\), \(\Phi(X)\) is block diagonal in the spaces \(\mathcal H_t\), because each individual Pauli conjugation of \(X\) is supported on exactly one such block, by (6). Thus (8)–(9) are an *exact* compression and reconstruction:
\[
 \Phi(X)=\sum_t W_t\Phi^L_{t,s}(W_s^*XW_s)W_t^*,
 \qquad E_sXE_s=X.                                                         \tag{10}
\]
No intermediate dephasing is being inserted in (10). It is an equality even on operators that arise from a system entangled with an arbitrary reference, by tensoring the identity on that reference.

## 4. Inductive construction of rank-bounded Kraus operators

We prove a stronger assertion than the Schmidt-number conclusion: after \(k\le n\) factors, the composition admits a finite Kraus representation \(X\mapsto\sum_\alpha K_\alpha X K_\alpha^*\) such that, for every individual \(\alpha\), the range of \(K_\alpha\) lies in one simultaneous eigenspace of an input-independent \(r=k\)-dimensional isotropic Pauli subspace \(L_\alpha\). Both the subspace and syndrome may depend on \(\alpha\); no common choice for all branches is asserted. Such an eigenspace has dimension \(2^{n-k}\).

At \(k=0\), use the single Kraus operator \(I\), with \(L=\{0\}\), \(E=I\). Assume the assertion at some \(k<n\), and write \(K=K_\alpha\), \(L=L_\alpha\), \(s=s_\alpha\) for one branch. Since \(E_sK=K\), every \(KXK^*\) is supported in \(\mathcal H_s\). The next PPT Pauli channel \(\Phi=\Phi_{k+1}\) is decomposed as in (10) on this branch. Write \(\widehat K=W_s^*K\). Equation (10) then gives
\[
 \Phi(KXK^*)=\sum_t W_t\Phi^L_{t,s}(\widehat KX\widehat K^*)W_t^*.           \tag{11}
\]
Here all maps \(\Phi^L_{t,s}\) are PPT, and every nonzero map has the state-independent trace factor \(b_{t,s}>0\). Its normalized version is a PPT Pauli channel on \(n-k\ge1\) logical qubits. Apply (3) and Lemma 2 to it, and write its uniform-pair decomposition with weights \(c_\ell\ge0\), \(\sum_\ell c_\ell=1\), pair \(a_\ell,b_\ell\) of distinct logical labels, \(w_\ell=a_\ell+b_\ell\ne0\). By (4), the term for \(t,\ell,\epsilon\in\{+,-\}\) in (11) is obtained from the Kraus operator
\[
 K'_{t,\ell,\epsilon}
 =\sqrt{b_{t,s}c_\ell}\,
 W_t\widetilde P_{a_\ell}\widetilde E_{w_\ell,\epsilon}\widehat K,
 \qquad
 \widetilde E_{w,\epsilon}=\tfrac12(I+\epsilon\widetilde P_w).                \tag{12}
\]
A zero factor has simply been omitted. Summing (12) over \(t,\ell,\epsilon\) gives exactly (11) for every \(X\). Thus these are true Kraus operators of the composed branch and can replace the earlier ones in the representation of the full map.

Choose any lift \(z_\ell\in L^\perp\) of \(w_\ell\in L^\perp/L\). Since \(w_\ell\ne0\), this lift is not in \(L\). Its span with \(L\),
\[
 L'_{t,\ell,\epsilon}=L+\mathbb F_2 z_\ell,
\]
is isotropic and has dimension \(k+1\). On \(\mathcal H_t\), the action of \(P_{z_\ell}\) is, up to sign, \(W_t\widetilde P_{w_\ell}W_t^*\), by the construction of the logical encoding. The scalar has to be a sign, not a general phase, since both are Hermitian unitaries. The logical Pauli \(\widetilde P_{a_\ell}\) carries either eigenspace of \(\widetilde P_{w_\ell}\) to an eigenspace of that same operator, because Pauli operators commute or anticommute. Therefore the range of (12) lies simultaneously in the old block \(\mathcal H_t\) and in one eigenspace of \(P_{z_\ell}\). This is a joint eigenspace for \(L'\) of dimension \(2^{n-k-1}\). The induction is complete.

At \(k=n\), each range lies in a one-dimensional joint eigenspace. Thus the composition has a rank-one Kraus representation, is measure-and-prepare, and has separable Choi state. Explicitly, write each nonzero rank-one operator as \(K_\alpha=|u_\alpha\rangle\langle v_\alpha|\) with \(u_\alpha\) unit. The trace-preserving identity \(\sum_\alpha K_\alpha^*K_\alpha=I\) becomes the POVM identity \(\sum_\alpha|v_\alpha\rangle\langle v_\alpha|=I\), and
\[
 X\longmapsto \sum_\alpha\langle v_\alpha,Xv_\alpha\rangle
 |u_\alpha\rangle\langle u_\alpha|.
\]
Every \(u_\alpha\) is a stabilizer state because it spans a maximal isotropic joint eigenspace. Further CP channels preserve separability of the Choi state, proving (2) for \(k>n\).

In fact, one can conclude something stronger about the last factors in this particular class: once the output is a stabilizer-state mixture branchwise, every later Pauli conjugation preserves pure stabilizer rays (it changes their syndrome). Thus the composition remains measure-and-prepare with stabilizer-state preparations.

For the non-TP version, any CP Pauli-diagonal map is a nonnegative multiple of a channel of form (1), the multiplier being the sum of its Bell coefficients. If it is zero the conclusion is immediate; otherwise normalize all factors, apply the theorem, and restore the positive scalar without changing the nonzero Schmidt number. QED.

## 5. Consequences and boundaries

1. The uniform heterogeneous chain length is \(n=\log_2 d\), not dependent on the exact input channels or any closeness to the entanglement-breaking boundary. For \(k<n\) the construction provides an explicit rank bound and stabilizer support on every Kraus range.
2. The result applies to products of different channels with arbitrary probabilities on a common Pauli group. It does not allow arbitrary changes of the Pauli operator frame between factors: Clifford changes simply permute the same Pauli labels and are allowed if absorbed into the specification, but a general intermediate non-Clifford unitary need not preserve the conditional block structure.
3. One can insert arbitrary Pauli normalizing Clifford unitaries between factors, because Clifford conjugation carries Pauli channels to Pauli channels, and preserves PPT and entanglement-breaking status under unitary changes of input/output; equivalently it transports the isotropic subspaces in the proof. This assertion is only about such inserted Clifford unitaries, not general gates.
4. The theorem recovers the d=2 PPT implies EB fact and the n=2 (d=4) two-factor result for ququart Pauli channels, already known from Müller-Hermes, arXiv:2006.14543 (actual prior, see bibliography). For n≥3 it does not show that n is optimal, nor that two factors fail or suffice. The claimed general PPT² counterexamples do not occur within the scope merely by virtue of this proof.
5. The dimension bound for an individual channel from the same proof is \(\mathrm{SN}(J(\Phi))\le d/2\), with Kraus ranges in one-Pauli eigenspaces. For n=1 the bound is 1; one should not infer an unrestricted all-PPT Schmidt-number bound.

## 6. Prior-art scope and references

- Christandl's PPT-squared question (BIRS 2012), on general PPT compositions. General negative examples now reported, including in the OpenAI mathematical catalogue; the current theorem is specifically the elementary-2 Pauli covariance family, not a solution to the unrestricted original question.
- Alexander Müller-Hermes, *Decomposable Pauli diagonal maps and tensor squares of qubit maps*, arXiv:2006.14543v1, June 25 2020, §6.2, Theorem 6.3 (printed p. 25): every pair of PPT ququart Pauli-diagonal maps has an entanglement-breaking composition, by the exact box/diagonal/cross classification. https://arxiv.org/pdf/2006.14543#page=25
- M. Kennedy, N. A. Manor, V. I. Paulsen, *Composition of PPT maps and entanglement breaking maps*, Quantum Information and Computation (2018), asymptotic distance-to-EB antecedent. The present result is an exact finite heterogeneous chain.
- S.-J. Park, *Every PPT channel has finite entanglement breaking index*, arXiv:2608.13551v2, August 17 2026, Question 4.3 and Definition 5.2, https://arxiv.org/html/2608.13551v2. The earlier general fixed-dimension index question has later claimed general dimension bounds; no first eventual-EB claim. A.-X. Liu and C.-F. Qiao, *A Qubit Forbids Entanglement Swapping between PPT Links* (2026), actual manuscript equation (indexbound), https://github.com/GLiuax/ppt-composition-conjecture/blob/main/A%20Qubit%20Forbids%20Entanglement%20Swapping%20between%20PPT%20Links.tex, gives general bound \(2(d-1)\). D. Turturean and N. Bao, *Entanglement Breaking after 2(d−1) PPT Maps* (2026), https://github.com/physical-superintelligence/oqp-batch-2026 (result ppt-composition-bound). K. Henry, *Uniform 2d−3 entanglement-breaking bounds for PPT compositions, Riccati spectral factorization, exact grid-state and bent-Bell PPT² certificates, and structural obstructions*, https://doi.org/10.5281/zenodo.24917014, as reported in Correia–Faisal introduction, is not imported here. The contribution here is a logarithmic dimension bound under explicit tensor-Pauli covariance and intermediate exact isotropic-flat convex hierarchy.
- Correia and Faisal, *Disproving the PPT^k Conjecture for Every k: No Fixed Power Breaks Entanglement for All PPT Channels*, arXiv:2612.27195v1, December 16 2026, https://arxiv.org/abs/2612.27195. Increasing-dimension examples outside this restricted result. S. Das, S. Bäuml, K. Horodecki, *The composition of any two PPT channels is key breaking*, arXiv:2612.02372v1, https://arxiv.org/abs/2612.02372; key breaking is not EB.
- Our earlier odd-exponent Weyl composition theorem (immutable proof https://github.com/blakestone-x/math/blob/8bebfd7196070d7988cf5e5c4f462fa69ff9f726/Mathematical-Physics/Park-Haapasalo-OddExponentWeylPPTChannels-UniformEntanglementBreakingComposition-ExponentMinusOne-20270102/proof.md) has an index controlled by odd group exponent; the elementary 2-primary case treated here is outside that theorem. The methods are distinct: there the projective characteristic-function multiplier changes under partial transpose, whereas here the equal-pair simplex and stabilizer block recursion give rank halving.

**No numerical optimizer or finite enumeration is used in the proof.** Exploratory diagnostic: 450 sampled extreme points of the n=3 PPT Pauli polytope and 3,000 tested square/heterogeneous pairs gave membership in the convex hull of 1,080 stabilizer coset distributions, but this is not exhaustive and is not asserted as a square theorem.


## 7. Stronger conclusion: the exact isotropic-flat convex hierarchy

For an affine subspace \(c+L\subset V\) define its uniform law \(u_{c+L}(v)=|L|^{-1}\mathbf1_{v\in c+L}\). Let
\[
 \mathsf S_r=\operatorname{conv}\{u_{c+L}:c\in V,\ L\subset V\text{ isotropic},\ \dim L=r\},
 \qquad 0\le r\le n.                                                        \tag{13}
\]
In particular \(\mathsf S_0\) is the full probability simplex. By splitting any affine \(r+1\)-flat into two parallel \(r\)-flats, these form a descending hierarchy. Its last level \(\mathsf S_n\) is the convex hull of the Pauli probabilities of stabilizer-basis measure-and-prepare channels, with Pauli shifts permitted.

**Theorem 3.** For every PPT tensor-Pauli channel probability \(p\) and every \(0\le r<n\),
\[
                       p*\mathsf S_r\ \subseteq\ \mathsf S_{r+1}.            \tag{14}
\]
Here convolution is addition in \(V=\mathbb F_2^{2n}\). Hence the Pauli probability of any heterogeneous product of \(k\le n\) PPT channels belongs to \(\mathsf S_k\); for \(k\ge n\) it belongs to \(\mathsf S_n\). This is stronger than the entanglement-breaking and Schmidt-number assertions of Theorem 1: every step is a convex mixture of uniform stabilizer dephasing laws, and the final output admits a convex decomposition into Lagrangian-coset channels.

**Proof.** Fix one \(r\)-dimensional isotropic \(L\). Translations commute with convolution and preserve the sets (13), so it is sufficient to show \(p*u_L\in\mathsf S_{r+1}\), where \(u_L=u_{0+L}\). Put \(q=p*u_L\). For any coset \(v+L\) one has
\[
        q(v)=\frac{1}{|L|}\sum_{l\in L}p(v+l)
             =\frac{p(v+L)}{|L|}.                                         \tag{15}
\]
In particular the law \(q\) is constant on each \(L\)-coset and its mass there is exactly the original \(p\)-mass of that coset.

Partition \(V\) into the affine syndrome classes \(C_\eta=\{v:\delta(v)=\eta\}=q_\eta+L^\perp\), with \(\eta\in\mathbb F_2^r\), using the fixed choices of \(q_\eta\) in §3. Each class is itself a disjoint union of \(L\)-cosets because isotropy implies \(L\subset L^\perp\). Its \(p\)- and \(q\)-mass coincide, namely \(b_\eta=\sum_{v\in C_\eta}p_v\). If \(b_\eta=0\) the whole class contributes nothing. If \(b_\eta>0\), define the conditional probability on \(L^\perp/L\) by
\[
        \bar p_\eta(w+L)= b_\eta^{-1}p(q_\eta+w+L),
        \qquad w\in L^\perp.                                               \tag{16}
\]
This is *precisely* the normalized Pauli probability of the logical block map \(\Phi^L_{\eta,0}/b_\eta\) from (8)–(9). Indeed our choice \(q_0=0\) makes the label in (7) equal to \(v+q_\eta+L\), so all \(v\in q_\eta+w+L\) contribute to the same logical Pauli coefficient, and no other \(v\) contributes to it. Sections 2–3 prove this normalized map is PPT and that each entry of (16) is at most \(2^{-(n-r)}\le1/2\).

By Lemma 2, (16) is a convex combination of uniform pairs of distinct quotient labels \(w_1+L,w_2+L\in L^\perp/L\). Lift such a pair back to \(C_\eta\) and distribute each of its two half-masses uniformly within the corresponding \(L\)-coset, as in (15). The resulting distribution is uniform on
\[
 (q_\eta+w_1+L)\,\dot\cup\,(q_\eta+w_2+L)
       =q_\eta+w_1+\big(L+\mathbb F_2(w_1+w_2)\big).                         \tag{17}
\]
The subspace \(L'=L+\mathbb F_2(w_1+w_2)\) has dimension \(r+1\) because the quotient labels differ. It is isotropic because \(w_1+w_2\in L^\perp\), \(L\) is isotropic, and the symplectic form is alternating. Thus each pair contributes a distribution in (13) with index \(r+1\). Multiply the pair weights by the class mass \(b_\eta\), and sum over all nonzero classes. These nonnegative weights sum to one; (15)–(17) reproduce \(q\) exactly. This proves (14) for one uniform \(r\)-flat, hence also for its translates and every convex mixture, by linearity.

For composition, Pauli probabilities convolve because \(\operatorname{Ad}P_v\circ\operatorname{Ad}P_w=\operatorname{Ad}P_{v+w}\). The identity channel has probability \(\delta_0=u_{\{0\}}\in\mathsf S_0\). Repeated use of (14) gives membership in \(\mathsf S_k\) for \(k\le n\). At level \(n\), convolving with *any* probability sends a uniform \(n\)-flat to a convex mixture of its translates, hence preserves \(\mathsf S_n\), so later factors need not even be PPT.

Finally the uniform law \(u_{c+L}\) is exactly the channel
\[
 \operatorname{Ad}P_c\circ \frac1{|L|}\sum_{l\in L}\operatorname{Ad}P_l
   = \operatorname{Ad}P_c\circ\left(X\mapsto\sum_s E_s X E_s\right).          \tag{18}
\]
To justify the equality, each \(E_s X E_t\) block is multiplied by the character \((-1)^{(s+t)\cdot a}\) under conjugation by the product \(P_{l_1}^{a_1}\cdots P_{l_r}^{a_r}\), so the average is one when \(s=t\) and zero otherwise. The product differs only by a phase from the Pauli labelled by \(\sum_j a_jl_j\). Thus each such channel has Kraus operators \(P_c E_s\) of rank \(2^{n-r}\). At \(r=n\) this is a complete rank-one stabilizer-basis measurement followed by a possibly shifted stabilizer preparation. This proves the claimed stronger hierarchy, recovers (2) directly, and supplies an exact separable decomposition. QED.

**Remark on the scope.** The inclusion (14) gives the stated hierarchy without any numerical approximation. Section 8 shows that a stronger universal two-level jump fails at the first step on three qubits. It does *not* assert that every member of \(\mathsf S_k\) is realizable as a product of \(k\) PPT factors, that the inclusion is strict, or that the smallest possible universal length is \(n\). Indeed each member of \(\mathsf S_n\) is already PPT/EB and therefore realizable with one factor. The actual optimal worst-case index for \(n\ge3\) remains to be determined.


## 8. Exact finite obstruction to a universal two-level jump

The one-step inclusion (14) cannot in general be replaced by \(p*\mathsf S_r\subseteq\mathsf S_{r+2}\), even at \(r=0\) on three qubits. The following rational example also extends to a structural obstruction on all larger qubit systems.

Encode \(v=(a,b)\in \mathbb F_2^3\oplus\mathbb F_2^3\) as an integer \(a+8b\), with each of \(a,b\) written using three bits. Define the unnormalized integer weights \(m_0=2\) and \(m_v=1\) at the eighteen labels
\[
 1,2,6,10,11,14,20,25,26,29,34,36,39,43,50,53,55,58,
\]
with all other \(m_v=0\). Let \(p_v=m_v/20\); its support \(A\) has nineteen points and contains the origin. These weights are nonnegative and sum to one.

We check PPT by the exact Bell partial-transpose formula. For the tensor Pauli basis above, put \(e_v=(-1)^{a\cdot b}\), so that \(P_v^T=e_vP_v\). The symplectic pairing is \([v,w]=a\cdot b'+a'\cdot b\). Write \(F\) for SWAP, and let \(\Gamma\) denote transpose on the second tensor factor. If \(B_v=(I\otimes P_v)|\Omega\rangle\langle\Omega|(I\otimes P_v)\), then
\[
 B_v^\Gamma=(P_v\otimes P_v)F/d,\qquad
 F|\Omega_w\rangle=e_w|\Omega_w\rangle,\qquad
 (P_v\otimes P_v)|\Omega_w\rangle
 =e_v(-1)^{[v,w]}|\Omega_w\rangle.
\]
The first identity follows from \((|\Omega\rangle\langle\Omega|)^\Gamma=F/d\) and \(\overline P_v=P_v^T=e_vP_v\); the last follows by moving the first \(P_v\) across \(|\Omega\rangle\) as its transpose. Since \(e_ve_w(-1)^{[v,w]}=e_{v+w}\), the eigenvalues of the partial transpose of the Bell-diagonal state with law \(p\) are
\[
             (1/d)\sum_v e_{v+w}p_v,\qquad w\in V.                           \tag{19}
\]
For the displayed weights the sixty-four integer numerators \(\sum_v e_{v+w}m_v\) take the values \(0,8,16\) with multiplicities \(45,18,1\), respectively. Dividing by \(160\) gives nonnegative eigenvalues, so \(p\) is a valid PPT Pauli law.

No two distinct nonzero elements \(a,b\in A\) have both \(a+b\in A\) and \([a,b]=0\). An affine two-dimensional isotropic flat containing the origin is necessarily a linear subspace \(\{0,a,b,a+b\}\) with such a pair. Hence none of those flats is contained in the support \(A\). If \(p\) were a convex combination of uniform isotropic two-flats, nonnegativity of every summand would imply that each flat with positive weight lies entirely within \(A\). Since \(p_0>0\), at least one flat with positive weight would have to contain \(0\), a contradiction. Thus
\[
                      p\in\mathsf S_1\setminus\mathsf S_2.                  \tag{20}
\]
Membership in \(\mathsf S_1\) follows either from (14) with \(r=0\) or directly from Lemma 2.

The two finite checks just used are completely reproducible with the following standard-library integer code. No numerical linear-programming tolerance is involved in verification.

```python
from collections import Counter
from itertools import combinations

n = 3
mask = (1 << n) - 1
supp = {0, 1, 2, 6, 10, 11, 14, 20, 25, 26, 29,
        34, 36, 39, 43, 50, 53, 55, 58}
m = {v: (2 if v == 0 else 1) for v in supp}
assert len(supp) == 19 and sum(m.values()) == 20

def sign(v):
    a, b = v & mask, v >> n
    return (-1)**((a & b).bit_count() % 2)

def symp(v, w):
    a, b = v & mask, v >> n
    c, d = w & mask, w >> n
    return ((a & d).bit_count() + (b & c).bit_count()) % 2

numerators = [sum(sign(v ^ w) * z for v, z in m.items())
              for w in range(1 << (2*n))]
assert Counter(numerators) == {0: 45, 8: 18, 16: 1}
assert all((v ^ w) not in supp or symp(v, w) == 1
           for v, w in combinations(sorted(supp - {0}), 2))
print("PASS: normalized rational PPT law, no supported isotropic plane through 0")
```

For any \(n\ge3\), write \(V=V_3\oplus V_{n-3}\) as a symplectically orthogonal direct sum, where \(V_3\) is the preceding three-qubit label space. Choose a Lagrangian \(L_{\rm ex}\subset V_{n-3}\), and let \(p^{(n)}=p\otimes u_{L_{\rm ex}}\). This is PPT because it is the tensor product of PPT channels, the extra uniform Lagrangian law being a stabilizer-basis entanglement-breaking channel. Its support is \(A\times L_{\rm ex}\), and its origin has strictly positive mass. Every isotropic linear subspace \(F\) contained in that support projects to an isotropic linear subspace of \(V_3\): the second projections all lie in \(L_{\rm ex}\), so their mutual symplectic pairing vanishes and the vanishing of the total pairing forces vanishing of the first pairing. The first projection is contained in \(A\), so has dimension at most one by the preceding finite check. The kernel of the first projection has dimension at most \(n-3\). Consequently \(\dim F\le n-2\). In particular there is no supported affine isotropic \((n-1)\)-flat through the origin. The same positive-mass argument gives \(p^{(n)}\notin\mathsf S_{n-1}\). On the other hand (20) expresses \(p\) as a mixture of affine isotropic one-flats; taking their products with \(L_{\rm ex}\) expresses \(p^{(n)}\) as a mixture of affine isotropic \((n-2)\)-flats. We have therefore established the exact structural membership
\[
                      p^{(n)}\in\mathsf S_{n-2}\setminus\mathsf S_{n-1}
                      \quad(n\ge3).                                        \tag{21}
\]

This obstruction is to a particular stabilizer-coset convex decomposition. It is *not* a lower bound on Schmidt number, does not establish entanglement for every state outside \(\mathsf S_r\), and says nothing adverse about the square of these channels. Its role is to show that the elementary one-step hierarchy cannot be replaced without new argument by a one-shot collapse of the entire PPT class into the penultimate stabilizer level.


## Final verification receipt

The director independently reconstructed the 24,416-byte core mathematics, including the logical stabilizer-syndrome compression, exact PPT and trace factors, rank-halving Kraus construction and stronger direct isotropic-flat convex hierarchy, and reported HARD. Both the prior-art and discovery lanes independently reconstructed that full core and reported HARD. Both independently reconstructed the integrated §8 boundary proof and separately replayed its exact integer witness (PPT spectrum numerator multiplicities {0:45, 8:18, 16:1}; no supported commuting pair generator through zero; exact product projection dimension), reporting HARD on the integrated 32,136-byte draft. The standalone diagnostic `Park-MullerHermes-TensorPauliPPTChannels-ExactBoundaryDiagnostic.py` is supplied, with these independent exact checks. Source credit: actual Müller-Hermes arXiv:2006.14543v1 Theorem 6.3 printed p. 25 proves the earlier ququart two-factor theorem; actual Park arXiv:2608.13551v2 Question 4.3 and Definition 5.2 and later general dimension-bound/counterexample sources are cited and the own odd-exponent theorem is pinned. The freshly screened two statement-only native rankings (15:26 UTC January 2, AIRR 5,398 records; WRS 14,045-record fallback snapshot) found no exact tensor-Pauli logarithmic heterogeneous index or isotropic-flat rank-halving match. Closest WRS P004323 treats a nonstabilizer-output entanglement-breaking Pauli example, not the PPT composition class; WRS P008642 treats homogeneous grid-state PPT Schmidt numbers/reflected minors, not Pauli chains. Direct focused searches located the cited general index bounds and ququart theorem, not the present all-n hierarchy. A separate direct narrow search for the isotropic support-plane obstruction found only adjacent nonstabilizer-output channel and odd-prime minimum-rank Weyl material, not this structural boundary. OpenAI family272 general PPT² counterexample is explicitly distinguished. Own actual latest repository gate found no elementary-2 tensor-Pauli square/index hierarchy theorem; the odd and mixed exponent parents are distinct. Novelty scope: exact heterogeneous tensor-Pauli PPT convolution hierarchy in all powers of two, rank halving and n-factor EB stabilizer decomposition, plus rational n=3 and tensor structural nonmembership. No claim of optimal universal chain length, of a square counterexample, or of an unrestricted PPT solution. This is an independently reviewed manuscript, not an externally refereed publication or a full Lean formalization.
