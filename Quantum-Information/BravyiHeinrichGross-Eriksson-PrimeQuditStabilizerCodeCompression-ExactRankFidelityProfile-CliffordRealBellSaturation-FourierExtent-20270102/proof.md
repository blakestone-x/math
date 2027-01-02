# Prime-qudit stabilizer-code compression, exact rank-overlap profiles, and Clifford-conjugate saturation

**Scope and antecedents.** Stabilizer fidelity and the normalized higher-rank stabilizer projector overlaps are central in the stabilizer-alignment theory of Bravyi, Browne, Calpin, Campbell, Gosset and Howard [BBC+19], where the original alignment arguments are for qubits. We give an operator-valued compression estimate and an exact rank-by-rank overlap formula for tensor powers of a single prime-qudit state, in the high-fidelity or Clifford-conjugate-real regimes. The exact qutrit Strange-state formula, including odd powers and stabilizer extent, and the qutrit Norrell multiplicativity and certain balanced two-level families are **already in Eriksson [E26], Theorems 3.1, 5.1 and 6.1**; we do not claim priority for these cases. The new scope sought here is all prime dimensions, all high-fidelity single-qudit states, all Clifford-conjugate-real states in the low-fidelity range, all stabilizer projector ranks, and the even-copy pure-saturation classification for heterogeneous strictly low-fidelity inputs. A further explicit dimension-seven Fourier eigenstate gives an exact asymptotic extent if it clears the separate current prior gate. No general claim for arbitrary non-Clifford-real low-fidelity states at odd copies is made. All-current and own gate plus independent audits required before publication.

The qubit all-code normalized Hilbert–Schmidt compression used in the Hadamard magic manuscript [H27] motivates the present prime extension; this proof is self-contained and does not require [H27] for a logical step.

## 1. Notation and statements

Let p be an odd prime and \(\omega=e^{2\pi i/p}\). On a single p-level qudit set \(X|j\rangle=|j+1\rangle,\ Z|j\rangle=\omega^j|j\rangle\) for \(j\in\mathbb F_p\), so \(ZX=\omega XZ\). The generalized Pauli group on n sites consists of the Weyl products \(X(a)Z(b)\) with scalar powers of ω. Labels form the symplectic vector space \(\mathbb F_p^{2n}\), with commutation factor the nondegenerate alternating form. A stabilizer group has no nonidentity scalar element and consists of commuting Pauli operators, all order dividing p. Its binary analogue here is its \(\mathbb F_p\)-label subspace. If the group has \(n-k\) independent labels, the joint +1 eigenspace is a stabilizer code of dimension \(p^k\); its orthogonal projection is the group average (its trace is \(p^k\) because all nonidentity Pauli labels have trace zero). The dimension formula also covers the full space and the one-dimensional pure stabilizer states. These are the standard pure stabilizer projectors in prime dimension; their bases can equivalently be described by Clifford encoding. We write Clifford for the normalizer of the Pauli group with arbitrary irrelevant global phase.

For a complex p×p matrix A define
\[
 m(A)=\max_{\mathcal B,\ i,j}|\langle b_i|A|b_j\rangle|,\qquad
 h(A)=\|A\|_2/\sqrt p ,
 \tag{1}
\]
where \(\mathcal B=(b_0,\ldots,b_{p-1})\) ranges over the p+1 single-qudit Pauli eigenbases (one per nonzero Weyl label line), and phases of basis vectors do not affect the maximum. The Hilbert–Schmidt norm is unnormalized. No Hermiticity is required.

**Theorem 1 (dimension-sensitive product compression).** For all such matrices \(A_i\), and any isometry V onto a stabilizer code of dimension \(p^k\) in n sites, we have
\[
 \frac{\|V^\dagger(\bigotimes_{i=1}^n A_i)V\|_2}{p^{k/2}}
 \le
 \max_{\substack{J\subseteq\{1,\ldots,n\}\\ |J|\ge k,\ |J|\equiv k\;(\mathrm{mod}\ 2)}}
       \prod_{i\in J}h(A_i)\prod_{i\notin J}m(A_i).
 \tag{2}
\]
In particular this is bounded by \(\prod_i\max\{m(A_i),h(A_i)\}\). The stronger parity condition is useful for fidelity. The result is independent of the code basis, since only the Hilbert–Schmidt norm appears.

For a normalized single-qudit pure state ψ write
\[
 f=F(\psi)=\max_{b\text{ single-qudit pure stabilizer}}
                    |\langle b|\psi\rangle|^2>0 ,
\]
and for its n-fold power handle all stabilizer ranks at once:
\[
 F_{n,k}(\psi)=p^{-k/2}
  \max_{\Pi\text{ stabilizer code projector},\ \operatorname{rank}\Pi=p^k}
       \langle\psi^{\otimes n}|\Pi|\psi^{\otimes n}\rangle .
 \tag{3}
\]
Here \(F_{n,0}\) is the ordinary n-copy stabilizer fidelity, and the normalization in (3) agrees with the stabilization-alignment philosophy of [BBC+19, §6.2] with p in place of 2.

Call ψ **Clifford-conjugate-real** when there is a single-site Clifford C with \(C|\overline\psi\rangle=e^{it}|\psi\rangle\) in the computational basis (real vectors up to phase are included). The choice of computational basis fixes conjugation; Clifford equivalence preserves this condition because complex conjugation sends Pauli operators, hence Clifford unitaries, into the same group up to phase.

**Theorem 2 (exact rank profile).** For all n≥0 and 0≤k≤n:
* If \(f\ge p^{-1/2}\), for arbitrary complex ψ,
\[
        F_{n,k}(\psi)=p^{-k/2} f^{n-k}. \tag{4}
\]
* If \(f\le p^{-1/2}\) and ψ is Clifford-conjugate-real, put \(\epsilon=(n-k)\bmod2\in\{0,1\}\). Then
\[
        F_{n,k}(\psi)=p^{-(n-\epsilon)/2} f^\epsilon. \tag{5}
\]
The right hand side of (5) is always an upper bound for arbitrary ψ in the low-fidelity range, even without Clifford-conjugate-realness; exact attainment for all n,k is claimed only under that condition. The two formulas agree at the boundary f=p^{-1/2}. At k=0, the ordinary fidelity is therefore exact for every power in the stated regimes. In particular all real single-qudit states have completely determined tensor-power rank overlap profiles from their single-copy f.

**Theorem 3 (strict low-fidelity even-copy equality criterion).** Let n=2m and suppose the single-site pure factors \(\psi_i\) satisfy \(F(\psi_i)<p^{-1/2}\) for every i. Their tensor product has stabilizer fidelity at most \(p^{-m}\). Equality holds if and only if there is some balanced partition \(A\sqcup B=\{1,\ldots,2m\}\), \(|A|=|B|=m\), and an m-qudit Clifford U from the A space to the B space satisfying
\[
       U\!\left(\bigotimes_{i\in A}\overline{\psi_i}\right)
       =e^{it}\bigotimes_{j\in B}\psi_j
 \tag{6}
\]
in consistent coordinate orders. Thus for homogeneous ψ strictly below the threshold the even-copy upper bound is attained exactly when the m-copy product is Clifford-equivalent to its complex conjugate (not necessarily by a single-site Clifford). No assertion is made that every complex low-fidelity ψ has such a Clifford; this is a criterion, not a presumption of general conjugate-realness.

**Corollary 4 (character-eigenstate extent).** In addition to the hypotheses for (5), suppose \(P_\psi=|\psi\rangle\langle\psi|\) is the rank-one projector onto a one-dimensional character subspace of a finite unitary group consisting of Clifford unitaries (up to phases), so it has a character average
\[
       P_\psi=\frac1{|G|}\sum_{g\in G}\overline{\chi(g)}U_g ,
       \quad|\chi(g)|=1 . \tag{7}
\]
Here U is an honest finite unitary representation (or choose the actual finite lift of the projective group) and χ an ordinary one-dimensional character of it. Then in the low-fidelity range the stabilizer extent of every even power is exactly
\(\xi(\psi^{\otimes 2m})=p^m\), and its regularized per-copy factor equals \(\sqrt p\). The already known qutrit Strange example is a special case, not a fresh claim. Section 6 gives the dimension-seven Fourier −i eigenvector as another example, using an exact interval certificate on all 56 stabilizer overlap squares, conditional on the prior-art scope of that example.

## 2. Logical deletion and compression proof

We prove (2) for an arbitrary order of deleting physical qudits, using only stabilizer linear algebra and matrix block norms. For any code, changing its basis does not change the normalized norm. On one selected physical qudit write the product A⊗B with B the remaining factors. Restrict the stabilizer labels to the selected local \(\mathbb F_p^2\); the image has dimension 0,1 or2. Its kernel comprises stabilizers acting trivially on that qudit, and acts on the remaining sites as an ordinary stabilizer group (there is no nonidentity scalar in the original group). We consider all cases, with the logical dimension change explicitly recorded.

If a nontrivial stabilizer is supported solely on the selected qudit, its local Pauli eigenvalue fixes a one-dimensional pure stabilizer vector there: any nonzero Weyl direction on a prime-dimensional single site has p distinct eigenvalues, and the +1 equation with its phase selects exactly one. All other local labels commute with this one and lie on its line. Multiply by powers of this local generator to make the other generators act trivially there. The code is therefore that fixed single stabilizer vector tensored with a rest stabilizer code of unchanged logical k. Compression of A gives a scalar matrix element in a Pauli basis of magnitude at most m(A); this is a *flat* step.

Suppose henceforth no stabilizer is locally supported there.

**Local image dimension zero.** All generators act trivially there. The code is the full selected qudit tensored with a rest stabilizer code of dimension \(p^{k-1}\) (so k≥1), since there are \(n-k\) rest generators. If M is the compression of B on that rest code, the new compression is A⊗M. Dividing the Hilbert–Schmidt norm by the square root of the dimension gives exactly
\[
       h(A)\,\frac{\|M\|_2}{p^{(k-1)/2}} .
\]
This is a *down* step \(k\mapsto k-1\) as we pass to the rest.

**Local image dimension one without local generator.** The kernel on the remaining n−1 sites has rank \(n-k-1\), defining a rest code \(\mathcal C_0\) of dimension \(p^k\). Choose an additional generator \(Q\otimes L\) with nontrivial local Weyl Q; assign any phase to L, so Q and L have order dividing p and the local eigenvalues of Q can be ordered as \(\omega^j,j\in\mathbb F_p\). The rest Pauli L commutes with the kernel. Its restriction to \(\mathcal C_0\) is a nontrivial logical Weyl direction: if its centralizer label lay in the kernel label space, multiplication by an appropriate kernel element would yield a nontrivial local generator, which was excluded. For a nonzero class in the logical alternating quotient \(W^\perp/W\), nondegeneracy gives another centralizer Pauli with nontrivial commutation root. Thus all p eigenspaces of L within the code have equal dimension (the other logical Pauli cycles them), but the following block estimate would hold even without equal multiplicities. Signs are absorbed in L. Let \(P_j\) be the spectral projection of logical L onto eigenvalue \(\omega^{-j}\) acting within \(\mathcal C_0\). If \(|b_j\rangle\) is the corresponding Q eigenvector for \(\omega^j\), the full code is isometric to \(\mathcal C_0\) by
\[
            w\ \mapsto\ \sum_j |b_j\rangle P_j w.
\]
This is an isometry since the \(P_j\) are orthogonal and sum to the identity; its range is precisely the additional-generator +1 space. With M the rest code compression, the new compression has blocks \(A_{ij}P_i M P_j\) in this orthogonal decomposition, with \(A_{ij}=\langle b_i|A|b_j\rangle\). Therefore
\[
     \sum_{i,j}|A_{ij}|^2\|P_iMP_j\|_2^2
          \le m(A)^2\sum_{i,j}\|P_iMP_j\|_2^2
          =m(A)^2\|M\|_2^2 .
\]
These are squared Hilbert–Schmidt norms. The code dimension is unchanged, so the normalized bound has factor m(A), again a flat step.

**Local image dimension two.** The kernel on the remaining n−1 sites has rank \(n-k-2\), hence defines a rest code \(\mathcal C_0\) of dimension \(p^{k+1}\). Choose stabilizer generators \(X\otimes L_X\) and \(Z\otimes L_Z\); these local labels occur because the image is full. All phases are absorbed into the rest Pauli operators. Both rest operators commute with the kernel and preserve the code. As the full stabilizers commute and \(ZX=\omega XZ\), their logical restrictions obey
\[
      L_Z L_X=\omega^{-1} L_X L_Z,\qquad
      L_X^p=L_Z^p=I .
\]
There is an explicit unitary identification \(\mathcal C_0\simeq\mathbb C^p\otimes\mathbb C^{p^k}\) in which \(L_X=X\otimes I\), \(L_Z=Z^{-1}\otimes I\): choose a basis of the eigenvalue-one subspace of L_Z and transport it by powers of L_X, using the inverse commutator and \(L_X^p=I\). The eigenspaces cycle and have equal dimension. Consequently the original code is the span of
\[
             |\Phi_p\rangle=\frac1{\sqrt p}\sum_{j=0}^{p-1}|j,j\rangle
\]
on the selected physical and first logical rest qudit, tensored with the remaining \(p^k\)-dimensional space. This follows directly from the joint +1 conditions \(X\otimes X\) and \(Z\otimes Z^{-1}\). No Clifford assumption on the rest basis identification is needed; Hilbert–Schmidt norms are basis invariant.

Write the compression M of B to \(\mathcal C_0\) in p×p logical-qudit blocks \(M_{ij}\) of size \(p^k\). Compression onto the fixed Bell vector gives
\[
             N=\frac1p\sum_{i,j} A_{ij}M_{ij}.
\]
The formula follows by expanding the bra and ket of \(\Phi_p\). Hilbert–Schmidt Cauchy–Schwarz yields
\[
 \|N\|_2\le\frac1p
   \left(\sum_{i,j}|A_{ij}|^2\right)^{1/2}
   \left(\sum_{i,j}\|M_{ij}\|_2^2\right)^{1/2}
       =\frac1p\|A\|_2\|M\|_2 .
\]
Dividing by \(p^{k/2}\) gives exactly the factor \(h(A)\) times the rest normalized norm \(\|M\|_2/p^{(k+1)/2}\). This is an *up* step \(k\mapsto k+1\). All cases have been exhausted.

For reference, the logical quotient fact used in the dimension-one case follows immediately from finite-dimensional nondegenerate symplectic linear algebra. If W is the isotropic label space of the rest group, then \(W\subset W^\perp\) and the alternating form on \(W^\perp/W\) is nondegenerate since \((W^\perp)^\perp=W\). A nonzero logical class therefore has an anticommuting direction in the generalized sense (nontrivial pth-root commutator), giving the cyclic eigenvalue action used above. All odd-prime Weyl products with scalar powers of ω have order dividing p because \(p(p-1)/2\) is divisible by p; assigning phases to the rest factors is therefore consistent. The rank formula used in the deletion follows from the independent label counts and the group-average projector. This verifies phase and dimension details without any assumption that the logical basis be supplied as a Clifford encoding.

Starting with n physical sites and k logical qudits, follow these deletions until no sites remain, so the terminal code dimension is1 and terminal logical k is0. Suppose there are u up steps, d down steps and the remaining steps flat. The logical walk identity \(0=k+u-d\) gives \(d-u=k\), hence the number of h factors is \(u+d=k+2u\ge k\) and has parity k. Each physical factor is deleted exactly once; the product of its local estimates is therefore one of the terms in the maximum (2). At the terminal scalar system the normalized norm is1 for the empty tensor. This proves (2) for every choice of deletion order, including adaptive choices depending on the stabilizer labels.

## 3. Exact stabilizer projector overlap profiles

Take \(A_i=|\psi\rangle\langle\psi|\) for all i. In any Pauli eigenbasis, each entry has modulus \(|\langle b_i|\psi\rangle|\,|\langle b_j|\psi\rangle|\le f\); the diagonal entry of a maximizing single stabilizer achieves f, hence \(m(A)=f\). Also \(h(A)=p^{-1/2}\). Compression by V is a rank-at-most-one positive operator; its Hilbert–Schmidt norm is its sole nonzero eigenvalue \(\|V^\dagger\psi^{\otimes n}\|^2=\langle\psi^n|\Pi|\psi^n\rangle\), where \(\Pi=VV^\dagger\) is the code projector. Thus the left side of (2) is exactly the normalized overlap of (3).

If \(f\ge p^{-1/2}\), the product on the right of (2) is maximized by the smallest admissible number of h factors, k. Its value is \(p^{-k/2}f^{n-k}\). It is attained by the product code using k completely free qudits and the best one-qudit pure stabilizer on each of the remaining n−k. This code has rank \(p^k\) and overlap \(f^{n-k}\). This proves (4) for every normalized complex ψ in that regime.

If \(f\le p^{-1/2}\), the product is maximized by the largest admissible number \(n-\epsilon\), \(\epsilon=(n-k)\bmod2\). Its value is \(p^{-(n-\epsilon)/2}f^\epsilon\); this upper bound holds for every ψ in the regime. If ψ is Clifford-conjugate-real, choose a single-qudit Clifford C with \(C\bar\psi=e^{it}\psi\). The maximally entangled stabilizer \(|\Omega_C\rangle=(I\otimes C)|\Phi_p\rangle\) has squared overlap with \(\psi\otimes\psi\) equal to 1/p, by the identity
\[
       \langle \psi\otimes\psi|(I\otimes C)|\Phi_p\rangle
          =p^{-1/2}\langle\psi|C|\bar\psi\rangle .
\]
Take a product code of k free logical sites, \((n-k-\epsilon)/2\) such pure Bell stabilizer pairs, and \(\epsilon\) best one-qudit pure stabilizers. It has rank \(p^k\), overlap \(p^{-(n-k-\epsilon)/2} f^\epsilon\), and normalized overlap exactly (5). This proves the low-fidelity attainment. Our formula does not extrapolate saturation to complex ψ not known to satisfy the stated condition.

At \(k=0\), equation (4) says ordinary stabilizer fidelity is multiplicative all n in the high-fidelity range, and (5) yields the exact low-fidelity staircase in real/Clifford-conjugate-real cases. The normalized higher rank profile also gives the prime-dimensional version of the alignment condition explicitly: any such high-fidelity ψ and its tensor powers obey \(F_{n,k}\le F_{n,0}\), since \(p^{-1/2}/f\le1\). Conversely a single-copy f below the threshold has \(F_{1,1}=p^{-1/2}>F_{1,0}\) and so fails that alignment condition. This last threshold is an immediate consequence of the definition (3), not a first historical qubit alignment claim.

For heterogeneous single-qudit pure inputs, the same argument with \(m(A_i)=F(\psi_i)\) and \(h(A_i)=p^{-1/2}\) gives (2) with these scalars; in particular high-fidelity inputs all multiplicative by the product-stabilizer lower bound.

## 4. Equality classification for strictly low-fidelity even products

Take n=2m and all \(f_i=F(\psi_i)<p^{-1/2}\). By (2) for a pure stabilizer projector k=0, every compression has value at most \(p^{-m}\), because each h factor is \(p^{-1/2}\) and every possible flat m factor is strictly smaller. Suppose some pure stabilizer state attains this bound. **Then for every allowed physical deletion order the proof above can contain no flat step**: a single flat factor would force a strict inequality below \(p^{-m}\) in that order's product bound, regardless of any other Cauchy–Schwarz equality.

We now choose the deletion order adaptively using only its stabilizer group. Initially it has rank 2m. While the current kernel group on the remaining coordinates is nontrivial, choose a remaining qudit where some labels act nontrivially (such a qudit exists because a nonidentity scalar is excluded). Its image has dimension1 or2, and a local generator is also possible a priori. But the dimension-one or locally fixed cases would be flat, which we have just ruled out for any order. Thus the image is necessarily dimension two, without local generator, and the kernel rank drops by exactly two. Continue until the group is trivial after precisely m such removals. Call the m selected coordinates A and the other m B. The resulting group is exactly the original label group restricted to elements with zero labels on all selected A coordinates: each deletion takes the kernel of that coordinate's projection. Hence the original stabilizer had no nonidentity element supported entirely on B.

For a pure stabilizer state \(|s\rangle\) with label group of size \(p^{2m}\), its projector is the group average. Taking the partial trace over A kills all terms with any nonidentity Pauli label on A; the only remaining one is now identity. Thus its reduced state on B is maximally mixed \(I_B/p^m\). Since the pure state has equal bipartite dimensions, it is maximally entangled across A:B.

Every maximally entangled stabilizer state of this balanced cut has form \((I\otimes U)|\Phi_{p^m}\rangle\) with U an m-qudit Clifford. Here \(\Phi_{p^m}\) is the product Bell vector in the chosen coordinate orders; to verify the Clifford assertion, first maximal entanglement gives some unitary U. The stabilizer label projection onto A is injective because there is no nontrivial element supported on B (as above), hence bijective by the equal label dimensions \(2m\). For each A Pauli label choose the corresponding stabilizer element \(Q\otimes R\), with phases included. Stabilization and \((Q\otimes I)|\Phi\rangle=(I\otimes Q^T)|\Phi\rangle\) imply \(R U Q^T=U\), hence \(U Q^T U^\dagger=R^\dagger\). The transpose maps generalized Paulis to generalized Paulis including a phase (for example X^T=X^{-1}, Z^T=Z), and every label occurs. Thus U normalizes the Pauli group, as claimed. Conversely any such Clifford U on the B halves of Bell pairs gives a pure stabilizer state.

Finally the squared overlap of \((I\otimes U)|\Phi_{p^m}\rangle\) with the product candidate \(\psi_A\otimes\psi_B\) is
\[
           p^{-m} |\langle\psi_B|U|\overline{\psi_A}\rangle|^2
             \le p^{-m}.
\]
Equality here holds exactly when the Clifford relation (6) holds, by equality in the ordinary unit-vector Cauchy–Schwarz inequality. This proves necessity. For sufficiency, any balanced A,B and Clifford satisfying (6) give the corresponding stabilizer Bell state with that overlap, which attains the proven upper bound. No factorization assumption on this Clifford is required; it may act jointly on all m factors. This proves the claimed classification for strictly low-fidelity even products, including homogeneous complex states. The strict f threshold is important; at boundary or with high-fidelity factors the inference excluding flat steps is not made.

## 5. Exact extent for some low-fidelity Clifford character eigenstates

The stabilizer extent of a normalized vector is
\[
 \xi(\psi)=\min\left\{\Big(\sum_j|c_j|\Big)^2:
        |\psi\rangle=\sum_j c_j|s_j\rangle,\ |s_j\rangle
                     \text{ normalized pure stabilizer}\right\},
\]
with complex coefficients and arbitrary phase conventions. It is submultiplicative by tensoring decompositions. Its elementary lower bound \(\xi(\psi)\ge1/F(\psi)\) follows directly by taking the overlap of a decomposition with ψ and using \(|\langle\psi|s_j\rangle|\le\sqrt{F(\psi)}\). Apply it to even tensor powers under the hypotheses of (5); then \(\xi(\psi^{\otimes2m})\ge p^m\).

If (7) holds, vectorize the projector in the computational product basis. With the convention \((I\otimes M)|\Phi_p\rangle\) for normalized vectorization of M, the identity
\[
  (I\otimes P_\psi)|\Phi_p\rangle=p^{-1/2}|\bar\psi\rangle\otimes|\psi\rangle
\]
gives the exact expansion
\[
 |\bar\psi\rangle\otimes|\psi\rangle
    =\frac{\sqrt p}{|G|}\sum_{g\in G}\overline{\chi(g)}
                          (I\otimes U_g)|\Phi_p\rangle .
\]
Every summand is a normalized pure stabilizer state because U_g is Clifford. The l¹ coefficient cost is \(\sqrt p\). A Clifford sending \(\bar\psi\) to ψ on the first half converts this into the same-cost decomposition of \(\psi^{\otimes2}\), up to a common irrelevant scalar phase. Thus its extent is at most p, which matches the lower bound. Tensoring gives the upper \(p^m\) on even powers. For all n, \(1/F_{n,0}(\psi)\) has per-copy factor \(\sqrt p\) by (5), and submultiplicativity of extent gives existence of its per-copy limit and upper bound from n=2. Hence the regularized factor is exactly \(\sqrt p\).

For the qutrit Strange state \((0,1,-1)/\sqrt2\), the parity involution is a Clifford, its odd −1 subspace is one-dimensional and its projector is \((I-A_0)/2\); the preceding two-copy group-average construction is the familiar Bell decomposition. Its f=1/2 and the exact all-n formula and extent were **already proved in [E26, Theorem 5.1]**. This is an illustration of the general mechanism, not a separate result claim. The Norrell state and certain two-level odd-prime families treated in [E26, Theorem 6.1] are likewise antecedents for special cases of (4). We deliberately do not claim a first named-orbit calculation already in that source.

## 6. A dimension-seven Fourier eigenstate: exact certificate

Let p=7 with \(\omega=e^{2\pi i/7}\), \(\mathcal F|j\rangle=7^{-1/2}\sum_k\omega^{kj}|k\rangle\) the one-qudit Fourier Clifford, so \(\mathcal F^2\) is parity \(j\mapsto -j\) and \(\mathcal F^4=I\). Consider the character \(-i\) of its cyclic order-four representation and the projector
\[
       P=\tfrac14(I+i\mathcal F-\mathcal F^2-i\mathcal F^3).
 \tag{8}
\]
By finite spectral decomposition of the unitary of order four, this is exactly the orthogonal projection onto its −i eigenspace. It is real symmetric because \(\mathcal F^3=\mathcal F^\dagger\) and the Fourier matrix is symmetric. More explicitly,
\[
       P_{jk}=\frac14\left(
          \delta_{jk}-\delta_{j,-k}
             -\frac2{\sqrt7}\sin(2\pi jk/7)\right).
 \tag{9}
\]
The attached exact rational interval checker proves its trace lies strictly between 1/2 and3/2, so since P is an orthogonal projection, its rank is exactly one. Its unit real eigenvector ψ is therefore fixed up to sign and is Clifford-conjugate-real.

The p(p+1)=56 one-qudit stabilizer rays comprise computational basis states and the quadratic chirps
\[
          |\phi_{a,b}\rangle=\frac1{\sqrt7}\sum_{j=0}^6
                    \omega^{a j^2+b j}|j\rangle,\quad
          a,b\in\mathbb F_7 .
 \tag{10}
\]
These are distinct single-qudit Weyl eigenbasis states (eigenvectors of X times powers of Z for the seven noncomputational lines, after a linear-phase relabeling). The computational line and those seven lines are all \(p+1\) lines in \(\mathbb F_7^2\), and no others can define a rank-one stabilizer on one site.

The checker evaluates rigorous interval upper bounds on the overlaps. The computational overlaps are \(P_{jj}\). For (10) use reality and symmetry of P to write
\[
 \langle\phi_{a,b}|P|\phi_{a,b}\rangle=
  \frac17\sum_{j,k=0}^6 P_{jk}\,
     \cos\!\left(\frac{2\pi}{7}
        [a(k^2-j^2)+b(k-j)]\right).
 \tag{11}
\]
The omitted imaginary sine terms cancel upon j↔k because P is symmetric. All cosine and sine arguments reduce modulo7. The certificate uses only Python integer fractions, interval addition/multiplication, the rigorous interval for \(\sqrt7\) by squaring endpoints, and for π the alternating arctangent bounds in Machin's identity \(\pi=16\arctan(1/5)-4\arctan(1/239)\). Then sine/cosine Taylor remainders use the derivative norm ≤1 and interval width via Lipschitz bound. There are exactly 56 overlap intervals, each upper endpoint certified below \(17/50=0.34<1/\sqrt7\) by exact rational comparisons. The maximum numerical upper display is about 0.33199631949, but only the rational bound 17/50 enters the proof. No floating point feasibility is used.

Apply the low-fidelity exact formula (5) and Corollary 4 with the cyclic Fourier representation in (8). This provides an explicit real, nonstabilizer prime-seven state with exact every-rank tensor-power fidelity profile in terms of its single-copy f determined by the finite overlap maximum (not evaluated in radicals here), and exact even-power extent
\[
       \xi(\psi^{\otimes2m})=7^m,\qquad
       \lim_{n\to\infty}\xi(\psi^{\otimes n})^{1/n}=\sqrt7 .
\]
The example is confined to the single specified Fourier eigenstate; no claim about every Fourier eigenstate or all low-fidelity states' extents is made. In particular the stabilizer extent statement uses the one-dimensional character projector, not merely the fidelity computation.

## 7. Attribution and audit status

* [BBC+19] S. Bravyi, D. Browne, P. Calpin, E. Campbell, D. Gosset and M. Howard, *Simulation of quantum circuits by low-rank stabilizer decompositions*, Quantum 3, 181 (2019), https://arxiv.org/abs/1808.00128. In particular the qubit stabilizer-alignment definition and tensor results in §6.2–6.4 and their extent duality are antecedents. Standard stabilizer linear algebra, Clifford Bell states, and the elementary extent–fidelity bound are not claimed as new.
* [E26] Lluis Eriksson, *Exact Stabilizer Extent and Fidelity Geometry: Multi-Phase Weight-1 Diagrams, Affine-Fiber Multiplicativity, Dicke-State Quadratic-Phase Separation, and the Complete Qudit Strange–Norrell Dichotomy*, AIRR ARR-2026-1QCYDHC8HD83JB5A v1, 6 December 2026, actual https://airr.science/papers/ARR-2026-1QCYDHC8HD83JB5A/ARR-2026-1QCYDHC8HD83JB5A-v1.pdf. Theorem 3.1 weight-one block multiplicativity family, Theorem 5.1 exact all-n Strange fidelity and reciprocal extent, Theorem 6.1 Norrell and balanced two-level odd-prime examples. All these explicit prior cases are credited as such. The present target is the general all-prime arbitrary-operator code compression with exact all-rank parity profile, and arbitrary Clifford-conjugate-real/ high-F classification, not a first named Strange solution.
* Standard prime-qudit symplectic stabilizer formalism, e.g. D. Gross, S. Nezami and M. Walter, *Schur–Weyl duality for the Clifford group with applications*, Commun. Math. Phys. 385 (2021), §2.4, https://doi.org/10.1007/s00220-021-04118-7.
* [H27] The companion qubit product-witness and Hadamard regularized robustness theorem uses an n/k-uniform compression estimate for qubit Hermitian matrices; it does not assert the general odd-prime rank-profile result. The present proof is self-contained. Immutable actual primary proof https://github.com/blakestone-x/math/blob/7a3de98058328bb097eb39c89fe3ba7ab94c56dd/Quantum-Information/HowardCampbell-HeinrichGross-HadamardRegularizedMagicRobustness-SharpProductWitness-BanachSpectralRadius-ExactBellBlockUpper-20270102/proof.md (proof blob ee7f906ae4176dc2431b192cd60557aeb01a806d).
* Current external preliminary prior specialist 18:31 AIRR 5,413/WRS 14,045 native dual: specific Eriksson source adverse for named Strange/Norrell and some weight-one/two-level cases (credited), no matching general all-real / high-fidelity all-prime profile, all-rank operator theorem or Clifford-conjugate saturation characterization surfaced. Independent actual Eriksson PDF printed Theorems 3.1, 5.1, 6.1 checked. Dimension-seven specific native dual 18:35 AIRR 5,413/WRS 14,045 and fresh direct Fourier–stabilizer extent queries no exact; nearest AIRR-0B654X0GPP90M9T1 restricted Clifford stabilizers/MUB-balanced states, not tensor extent. Independent prior and discovery cold HARD entire 29,828-byte proof, reconstructing all logical deletion ranks and phases, parity path, adaptive no-flat equality balanced cut, transpose Pauli graph Clifford, group-average vectorization, and p7 exact interval overlap. Prior independently replayed attached checker PASS, author replay PASS (all56 scores<17/50, rank-one Fourier projector). Final equality, character and heterogeneous-focused native dual prior at 18:39 UTC WRS 14,045/AIRR 5,415 scoped GREEN; no matching arbitrary-prime operator compression or equality criterion. Root cold HARD entire mathematical proof independently, including all label projection/rank cases, parity, saturation and equality, normalized vectorization and Fourier overlap certificate mechanism. Root exact own repository tree-only audit at immutable aca9cf2e (107,728 paths, Quantum-Information 799, Mathematical-Physics 3,790) GREEN: adjacent Rajvardhan–Liu–Zhou localization/projective universality and Zurel–Davis stabilizer polytope geometry checked and distinct.
