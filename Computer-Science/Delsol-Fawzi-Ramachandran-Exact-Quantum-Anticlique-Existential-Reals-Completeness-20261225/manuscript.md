# Exact perfect transmission of a single qubit is complete for the existential theory of the reals

Mathematical research note, 25 December 2026. This revision preserves the original proof and records two independent internal mathematical audits, both of which passed the exact previous manuscript (25,480 UTF-8 bytes, SHA-256 `06988bba640279381c28e2220ba5b746a426fdb460aab12ff38a040109173e87`). More generally, deciding whether a single use of a finite-dimensional quantum channel can transmit a fixed logical dimension \(k\ge2\) perfectly is \(\exists\mathbb R\)-complete in the ordinary explicit rational-input bit model. Hardness holds for flagged channels with a classical complementary channel, full-rank Kraus effects, and rational complex Kraus entries. The proof uses bounded real arithmetic feasibility and an exact tensor product rigidity lemma for quantum anticliques. It strengthens the **exact, unpromised** hardness classification beyond recent NP-hardness, without contradicting the inverse-polynomial-gap promise NP-completeness of Delsol, Fawzi and Ramachandran [1, arXiv:2612.35413v1, 21 December 2026, Theorem 1 and Proposition 2]. Their flagged-channel construction and prior operator-system mechanism are credited below. No inverse-polynomial gap, approximate-optimization result, hardware demonstration, or asymptotic quantum-capacity hardness is asserted.

## 1. Problems and theorem

Throughout, matrices are complex unless explicitly real. The adjoint is denoted \(^{*}\). The input channel is given by a dense explicit list of Kraus matrices \(K_a:\mathbb C^{d_A}\to\mathbb C^{d_B}\), with coefficients in \(\mathbb Q(i)\) (real and imaginary parts are ordinary binary rationals), satisfying
\[
 \sum_a K_a^*K_a=I_{d_A}.
\]
It acts by \(\mathcal N(X)=\sum_a K_a X K_a^*\). This validity condition can be checked exactly in polynomial time in this rational model. Fix a logical dimension \(k\ge2\). The exact question is whether there are completely positive trace-preserving encoding and decoding maps \(\mathcal E:\mathcal L(\mathbb C^k)\to\mathcal L(\mathbb C^{d_A})\) and \(\mathcal D:\mathcal L(\mathbb C^{d_B})\to\mathcal L(\mathbb C^k)\) with \(\mathcal D\mathcal N\mathcal E=\mathrm{id}\). Their coefficients need not be rational. Equivalently, one may require an isometric encoder \(X\mapsto VXV^*\), \(V^*V=I_k\). We verify that equivalence below. This is a one-use, unassisted problem, with no preshared entanglement or additional use of \(\mathcal N\).

The corresponding operator-system question has as input a finite explicitly listed rational complex Hermitian generating family of a complex-linear, adjoint-closed subspace \(\mathcal S\) of \(d_A\)-square matrices containing \(I_{d_A}\) (a quantum graph or operator system). One asks if there is a rank-\(k\) orthogonal projection \(P\) with
\[
 P\mathcal S P=\mathbb C P .
 \tag{1}
\]
The latter \(P\) is called a quantum anticlique. This is equivalent to deciding whether its quantum independence number \(\alpha_q(\mathcal S)\ge k\), since a subspace of an anticlique is also an anticlique. For a quantum channel its confusability graph is
\[
 \mathcal S_{\mathcal N}=\operatorname{span}_{\mathbb C}\{K_a^*K_b:a,b\}.
 \tag{2}
\]
The Knill–Laflamme error-correction criterion [2] is the equivalence of (1) for \(\mathcal S_{\mathcal N}\) and exact correctability of the code \(\operatorname{ran}P\).

**Theorem.** For every fixed integer \(k\ge2\), exact quantum anticlique existence of rank at least \(k\), and exact perfect logical-\(k\)-dimensional transmission through a single use of a rational explicitly specified quantum channel, are both \(\exists\mathbb R\)-complete under deterministic polynomial-time many-one reductions. When \(k=2\), this is exact qubit preservation. The latter result holds also when the channel is restricted to the flagged form
\[
 \mathcal N(X)=\bigoplus_{\nu=1}^{r} R_\nu X R_\nu^*,
 \qquad \sum_\nu R_\nu^*R_\nu=I_{d_A},
 \tag{3}
\]
where all \(R_\nu\) are rational complex rectangular matrices with full column rank. They may have a common row count by zero padding; the block \(\nu\) is an orthogonal output flag. In particular the complementary channel (with the Kraus list arising from the flags) has only classical output distributions. The input and output dimensions and the full dense list of rational Kraus coefficients are polynomially bounded in the source instance size. The claim is for rectangular input/output dimensions, as in [1]; there is no claim that input and output dimensions must coincide.

The exact language, without a promise gap, is consequently in NP if and only if \(\mathrm{NP}=\exists\mathbb R\), an open complexity-class equality. This assertion is conditional; it neither proves that the two classes differ nor questions [1]'s NP-completeness theorem for an inverse-polynomial-gap promise.

## 2. Membership and exact encoder equivalence

For the operator-system problem introduce a complex matrix \(V\) with \(d_A\) rows and \(k\) columns, split every variable entry into real and imaginary parts, and impose \(V^*V=I_k\). For each generator \(H_j=H_j^*\) impose
\[
 V^*H_j V=\lambda_j I_k,\qquad \lambda_j\in\mathbb R.
 \tag{4}
\]
These are polynomial equalities of constant degree and polynomial total description length. They are equivalent to (1) for \(P=VV^*\). For channel input one can either compute the generating products in (2) exactly or replace \(H_j\) in (4) by the Hermitian real and imaginary parts of those products. Checking given rational Kraus matrices form a channel, and rejecting malformed descriptions, is polynomial time. This proves \(\exists\mathbb R\) membership in the ordinary bit model. The fact that witness coefficients can be arbitrary real or complex numbers makes ETR, not a finite-precision witness claim, the appropriate upper bound.

For clarity, perfect transmission with an arbitrary CPTP encoder really does imply the existence of an isometric one, not merely approximate equivalence. Suppose \(A_t\) are Kraus matrices of \(\mathcal E\) and \(D_\ell\) Kraus matrices of \(\mathcal D\). Then all \(D_\ell K_a A_t\) are Kraus matrices of the identity channel on \(\mathbb C^k\). Its Choi matrix has rank one, so each \(D_\ell K_a A_t=c_{\ell at} I_k\) for scalars \(c_{\ell at}\) (vectorizing the Kraus matrices gives a positive sum of rank-one matrices with one-dimensional range). Choose nonzero \(A_t\), which exists. Since \(\mathcal D\) and \(\mathcal N\) are trace preserving,
\[
 A_t^*A_t=\sum_{\ell,a}(D_\ell K_a A_t)^*(D_\ell K_a A_t)
          =c_t I_k,\qquad c_t=\sum_{\ell,a}|c_{\ell at}|^2>0.
\]
Consequently \(V=A_t/\sqrt{c_t}\) is an isometry, and \(\mathcal D\mathcal N(V X V^*)=X\) by the same proportional-identity Kraus formulas. The converse is immediate. This is the exact case of the encoder equivalence cited in [1, discussion after Theorem 1]; it is included to make the scope explicit. The use of arbitrary decoder and encoder here is not an extra mathematical promise.

The squared entanglement fidelity formulation of [1] is equivalent in the perfect case: the overlap of the normalized Choi state of \(\mathcal D\mathcal N\mathcal E\) with the pure maximally entangled state is one iff the Choi state is exactly that pure state, i.e., the composition is the identity. All channel spaces are compact finite-dimensional sets of Choi matrices, so the optimum is attained. Thus our exact decision is precisely max fidelity equal to one, with no constraint on the gap to one in no-instances.

## 3. Algebraic source: homogeneous real quadratic feasibility with no point at infinity

We use ETR-INV, complete for the existential theory of the reals by Abrahamsen–Adamaszek–Miltzow [3, arXiv:1704.06969, Definition 5 and Theorem 7, §3]. One is given variables \(x_1,\ldots,x_n\) restricted to \([1/2,2]\) and a finite conjunction of equations
\[
 x_a=1,\qquad x_a+x_b=x_c,\qquad x_a x_b=1.
 \tag{5}
\]
Assume \(n\ge1\) (one may add a fresh unconstrained variable with equation \(x=1\) if necessary). Introduce a homogeneous coordinate \(t\), real coordinates \(u_i\), and real slacks \(s_i\), \(i=1,\ldots,n\). Replace every domain restriction by the homogeneous quadratic equation
\[
 (u_i-t/2)(2t-u_i)=s_i^2 .
 \tag{6}
\]
Replace the three types of (5) respectively by
\[
 t(u_a-t)=0,\qquad t(u_a+u_b-u_c)=0,\qquad u_a u_b-t^2=0 .
 \tag{7}
\]
Let \(z=(t,u_1,\ldots,u_n,s_1,\ldots,s_n)\in\mathbb R^N\), \(N=2n+1\). All equations are homogeneous degree two, with rational coefficients of constant bit size before repetitions of indices are collected. They can be written as
\[
 z^{\mathsf T}Q_j z=0,\qquad Q_j\in\mathbb Q^{N\times N},\quad Q_j=Q_j^{\mathsf T},
 \quad j=1,\ldots,q.
 \tag{8}
\]

If (5) has a solution set \(t=1,u_i=x_i,s_i=\sqrt{(x_i-1/2)(2-x_i)}\). Then (6) and (7) hold and \(z\ne0\). Conversely if (8) has a nonzero real solution, it has \(t\ne0\): for \(t=0\), (6) says \(-u_i^2=s_i^2\), forcing both \(u_i=s_i=0\) for every \(i\). All coordinates would vanish. Therefore division by \(t^2\) in (6) gives \(u_i/t\in[1/2,2]\), and (7) gives exactly (5) for \(x_i=u_i/t\). This remains valid for negative \(t\). The construction is linear in the number of variables and equations, with explicit polynomial-size matrices. This step avoids spurious homogeneous solutions on the hyperplane \(t=0\).

The system (8) is homogeneous, so requiring a unit real solution (rather than a nonzero one) is equivalent. We will encode the existence of such a unit vector, not an arbitrary mixed state.

## 4. Erasure rigidity on an exact-size auxiliary register

We need the following elementary exact lemma.

**Lemma 1 (product-code rigidity).** Let \(\mathcal H=\mathbb C^N\otimes\mathbb C^k\) with \(k\ge2\), and let a \(k\)-dimensional subspace \(\mathcal C\subseteq\mathcal H\) satisfy scalar compression of every \(A\otimes I_k\) with \(A\in\mathcal L(\mathbb C^N)\). Then
\[
 \mathcal C=\operatorname{span}\{z\}\otimes \mathbb C^k
 \tag{9}
\]
for some unit \(z\in\mathbb C^N\).

*Proof.* Choose an orthonormal basis \(v_1,\ldots,v_k\) of \(\mathcal C\), and express \(v_j=\sum_{a,b}(X_j)_{ab}e_a\otimes f_b\) as an \(N\times k\) coefficient matrix \(X_j\). Scalar compression of \(A\otimes I_k\) gives
\[
 \operatorname{tr}(A X_j X_i^*)=\langle v_i,(A\otimes I_k)v_j\rangle
 =\lambda_A\delta_{ij}.
 \tag{10}
\]
As this holds for all complex matrices \(A\), nondegeneracy of the matrix trace pairing gives \(X_iX_i^*=\rho\) independent of \(i\), and \(X_jX_i^*=0\) whenever \(i\ne j\). The common \(\rho\succeq0\) has trace one because all code vectors are normalized. Every \(X_i\) therefore has the same positive rank \(d_0=\operatorname{rank}\rho\). The subspaces \(\operatorname{ran}X_i^*\subseteq\mathbb C^k\) are pairwise orthogonal because \(X_j X_i^*=0\). It follows that \(k d_0\le k\); hence \(d_0=1\). Thus \(\rho=zz^*\) for a unit \(z\), and \(\operatorname{ran}X_i=\operatorname{ran}\rho=\operatorname{span}\{z\}\) for every \(i\). Each \(v_i\) lies in \(\operatorname{span}\{z\}\otimes\mathbb C^k\); both this subspace and \(\mathcal C\) have dimension \(k\), proving (9). \(\square\)

The matching dimension of the auxiliary register is essential: using a larger second factor would allow mixed-rank codes. For the fixed target \(k\), we use its exact dimension. The lemma also shows that no anticlique of dimension greater than \(k\) exists for an operator system containing \(\mathcal L(\mathbb C^N)\otimes I_k\); the same argument for dimension \(k+1\) would force \((k+1)d_0\le k\). We need only the rank-\(k\) assertion.

## 5. Operator system encoding a real solution

Let \(Z=\operatorname{diag}(1,-1,0,\ldots,0)\in\mathbb Q^{k\times k}\), a nonzero traceless Hermitian matrix not proportional to \(I_k\). In addition to \(Q_j\) from (8), let
\[
 T_{ab}=i(E_{ab}-E_{ba}),\qquad 1\le a<b\le N.
 \tag{11}
\]
These are Hermitian and rational complex. Form the complex-linear operator system
\[
 \mathcal S=
 \operatorname{span}_{\mathbb C}
 \bigl\{
 A\otimes I_k \ (A\in\mathcal L(\mathbb C^N)),\
 Q_j\otimes Z \ (1\le j\le q),\
 T_{ab}\otimes Z \ (1\le a<b\le N)
 \bigr\}.
 \tag{12}
\]
To list it explicitly, use \(E_{aa}, E_{ab}+E_{ba}, i(E_{ab}-E_{ba})\) for the Hermitian basis of \(\mathcal L(\mathbb C^N)\) over its complex span. The total list size, including each \(Nk\)-square matrix, is polynomial in the source dimensions and equations; linear independence is unnecessary. All generators are Hermitian, so \(\mathcal S\) is adjoint closed, and it contains the identity.

We claim an exact iff:
\[
 \exists z\in\mathbb R^N,\quad \|z\|=1,\quad z^{\mathsf T}Q_jz=0\ \forall j
 \quad\Longleftrightarrow\quad
 \alpha_q(\mathcal S)\ge k .
 \tag{13}
\]
In the forward direction let \(V:y\mapsto z\otimes y\). Then \(V^*(A\otimes I_k)V=(z^*Az)I_k\), and \(V^*(Q_j\otimes Z)V=(z^*Q_j z)Z=0\). Since \(z\) is real, \(z^*T_{ab}z=0\), so the other generators in (12) also have scalar compression. Thus \(VV^*\) is a rank-\(k\) anticlique.

Conversely, restrict an anticlique of dimension at least \(k\) to any \(k\)-dimensional subspace if necessary. By Lemma 1 its range is \(\operatorname{span}\{z\}\otimes\mathbb C^k\) for a complex unit vector \(z\). Compressing on this range each \(B\otimes Z\) is equivalent under its natural isometry to \((z^*Bz)Z\). It can be scalar only if \(z^*Bz=0\) (for \(B\) Hermitian, the scalar is real; tracing \(Z\) also forces it zero). Hence
\[
 z^* Q_j z=0,\qquad z^*T_{ab}z=-2\operatorname{Im}(\overline{z_a}z_b)=0
 \quad\text{for all }j,a<b .
 \tag{14}
\]
Choose any nonzero coordinate \(z_c\) and multiply \(z\) by \(\overline{z_c}/|z_c|\). For each \(b\), its new coordinate equals \(\overline{z_c}z_b/|z_c|\), which is real by (14), including \(b=c\). The common phase change preserves all Hermitian quadratic evaluations and the norm. Thus the resulting vector is a real unit solution of (8). In particular it has nonzero \(t\) by (6). This proves (13). The phase-reality constraints are indispensable for using real, rather than complex projective, arithmetic feasibility; they prevent any additional complex solutions from generating false positive codes.

## 6. Exact rational Kraus realization

We show how to turn the just-constructed operator system into a rational quantum channel with exactly that confusability graph. This is a flagged-effect realization as in [1, Definition 6 and Lemma 7], but we give a rational construction that does not rely on the efficient extraction of algebraic square roots. It also applies to any finite Hermitian generating family \(H_1,\ldots,H_m\) of a rational operator system containing the identity. Here \(m\ge1\).

Let \(d=Nk\). Choose a positive rational \(c\) small enough that
\[
 c\, \max_{j,a}\left(\,|(H_j)_{aa}|+
       \sum_{b\ne a} (|\operatorname{Re}(H_j)_{ab}|+|\operatorname{Im}(H_j)_{ab}|)\right)\le1/2 .
 \tag{15}
\]
For example choose \(c=1/[2(1+M)]\), where \(M\) is the displayed maximum. Rational row sums and this bound are computable exactly in polynomial time and carry polynomial bit size. Define
\[
 F_{j,\pm}=\frac{I_d\pm cH_j}{2m}.
 \tag{16}
\]
These matrices are Hermitian; moreover their diagonal entry exceeds the sum of absolute real and imaginary parts of off-diagonal entries by at least \(1/(4m)\). In particular \(F_{j,\pm}\) are positive definite, as follows either from the explicit Gram decomposition below or Hermitian diagonal dominance. Their sum over \(j,\pm\) equals \(I_d\). Since \(\mathcal S\) contains \(I_d\), each \(F_{j,\pm}\in\mathcal S\), and their differences are \((c/m)H_j\), so their complex span is exactly \(\mathcal S\).

**Lemma 2 (rational Gram factors).** A rational complex Hermitian matrix \(F\) satisfying
\[
 F_{aa}\ge\sum_{b\ne a}(|\operatorname{Re}F_{ab}|+|\operatorname{Im}F_{ab}|)
 \tag{17}
\]
has a rectangular factor \(R\in\mathbb Q(i)^{D\times d}\), \(R^*R=F\), constructible in deterministic polynomial time and of polynomial output size. If the inequalities are strict then \(R\) has full column rank.

*Proof.* For each \(a<b\), write \(F_{ab}=u_{ab}+iv_{ab}\) with rationals \(u_{ab},v_{ab}\). For nonzero \(u_{ab}\) use the vector \(w=e_a+\operatorname{sgn}(u_{ab})e_b\) with weight \(|u_{ab}|\); for nonzero \(v_{ab}\) use \(w=e_a-i\operatorname{sgn}(v_{ab})e_b\) with weight \(|v_{ab}|\). Their nonnegative weighted outer products \(ww^*\) put precisely the desired value in the \((a,b)\) entry, its conjugate in the \((b,a)\) entry, and spend \(|u_{ab}|+|v_{ab}|\) of each involved diagonal. For each diagonal \(a\) add \(e_a e_a^*\) with the nonnegative residual weight from (17). This yields exactly \(F=\sum_h q_h w_hw_h^*\), with \(O(d^2)\) weights \(q_h\in\mathbb Q_{\ge0}\) of polynomial bit length, vectors \(w_h\) with coefficients \(0,\pm1,\pm i\).

For positive rational \(q=A/B\) (\(A,B\) positive integers), write the integer \(AB=\sum_{j=0}^J d_j4^j\) in base four, \(d_j\in\{0,1,2,3\}\). Then
\[
 q=\sum_{j=0}^J\sum_{\ell=1}^{d_j}(2^j/B)^2.
 \tag{18}
\]
This is an explicit sum of \(O(\log(AB))\) squares of polynomial-bit rationals, with zeros omitted. Apply (18) to each weight \(q_h\). Stack the rows \((2^j/B) w_h^*\) with their indicated repetitions. The result has \(R^*R=\sum_h q_hw_hw_h^*=F\). Its row count and bit-size bounds are polynomial; all arithmetic consists of rational sums, comparisons, and integer base-four expansion, so no integer factorization or irrational square-root computation is required. If every diagonal residual is strictly positive then the positive multiple of every \(e_ae_a^*\) in this decomposition already has positive definite sum, so \(F\) is positive definite and \(R\) has full column rank. \(\square\)

Apply Lemma 2 to each \(F_\nu\) from (16), where \(\nu=(j,\pm)\). Denote the resulting rational rectangular factors by \(R_\nu\). Pad their row counts to a common \(D\) with zero rows. Form the Kraus matrices \(K_\nu:\mathbb C^d\to\bigoplus_{\mu=1}^{2m}\mathbb C^D\) placing \(R_\nu\) in the \(\nu\)-th output block and zero in all others. These are rational complex, full column rank, and satisfy
\[
 K_\nu^*K_\mu=
 \begin{cases}
 F_\nu,&\nu=\mu,\\
 0,&\nu\ne\mu.
 \end{cases}
 \tag{19}
\]
Consequently the map with this Kraus list is trace preserving and completely positive, has precisely (3), and its confusability graph in (2) is exactly \(\mathcal S\). There are no spurious overlap constraints from different branches. Its complementary channel is diagonal in the Kraus-index basis: the \((\nu,\mu)\) matrix coefficient is \(\operatorname{tr}(K_\nu X K_\mu^*)=\operatorname{tr}(K_\mu^*K_\nu X)\), zero for unequal indices, and \(\operatorname{tr}(F_\nu X)\) for equal ones. For a density matrix this is a probability distribution. This says the complementary channel is classical; it does not say the main channel is entanglement breaking.

The total dense list has \(2m\) Kraus matrices of size \((2mD)\times d\). All of \(m,D,d\) and the bit length of every entry are polynomial in the source instance size for fixed \(k\). By (19) the exact channel is constructed deterministically in polynomial time in the ordinary bit model. Together with (13), Lemma 1 and membership from §2 this completes the theorem.

## 7. Comparison with original results and scope

Delsol–Fawzi–Ramachandran [1, Theorem 1] explicitly prove NP-hardness of distinguishing perfect fidelity from optimum fidelity at most \(1-\kappa/d_A^3\) for an absolute \(\kappa>0\), and establish NP-completeness **under that promise** in Proposition 2. Their Definition 22 specifies explicit dense lists of algebraic Kraus coefficients of degree at most eight with isolating intervals, and validity of those inputs is promised; our rational coefficients are a subclass. They also show their hardness holds for channels given by flagged effects, each factor square invertible. Our factors are rectangular full column rank; we do not claim the stronger square-invertible restriction or their quantitative promise gap. The two statements concern distinct languages: the present exact decision has no lower bound on the distance to infeasibility, and ETR-hardness here makes no complexity-class separation. Thus [1]'s promised NP-completeness is entirely consistent with this exact result.

The architecture based on operator systems and the flagged effect matrices (16)–(19) is already present in [1, §3, Definition 6 and Lemma 7]. Their Lemma 8 lifts rank-one projectors in a constraint subspace to quantum anticliques and derives a quantitative converse involving distance to arbitrary rank-one matrices; their lifted operator system includes the full family of block-diagonal repeated matrices corresponding here to \(A\otimes I_2\) (see Appendix A.1). This is closely adjacent to our construction and is credited explicitly. Our contribution is not first hardness of optimal qubit coding, first flagged realization, or first quantum-graph lift of rank-one witnesses. The new ingredient is the exact rigidity of a \(k\)-dimensional code under the full erasure family, which forces *one common rank-one projector*; adding all imaginary antisymmetric quadratic constraints lets this same vector represent real arithmetic feasibility. Combined with the homogeneous no-point-at-infinity guard, it yields the full exact \(\exists\mathbb R\) classification rather than the established NP-hardness promise. The explicit rational rectangular Kraus factor construction is an elementary alternative for this exact bit model. No claim is made about their robustness statements or hierarchy results.

The earlier Delsol–Fawzi–Kochanowski–Ramachandran [4, arXiv:2507.16737] established NP-hardness for exact perfect transmission of one **classical bit**, distinct from preserving quantum coherence of one qubit. We make no claim that this earlier exact classical-bit problem is \(\exists\mathbb R\)-complete. The related recent Hexagon preprint, *Approximating classical and quantum zero-error capacity at every block length*, 2612.04449v1, concerns approximation and multiple block lengths; it is adjacent prior, not the exact ETR classification. We also found the Agentic Information Theory problem page titled *Computational Complexity and SDP Tightness for Zero-Error Quantum Qubit Preservation*, which notes the exact ETR upper bound and poses classification rather than proving hardness. The primary mathematical source for the hardness comparison is [1], not that problem-page summary.

This theorem answers a precise finite-dimensional complexity question; it proposes no physical encoding circuit or fault-tolerance hardware, makes no assertion about efficient circuits giving succinct instances, and is not a result about repeated-channel asymptotic capacities, approximate decoding with prescribed nonzero tolerance, or entanglement-assisted communication.

## 8. Prior-art search record

Primary sources [1], [2], [3] and the adjacent [4] were screened. In particular the current arXiv HTML for [1] was read at Theorem 1, Proposition 2, Knill–Laflamme characterization, Lemmas 7 and 8, and Appendix A, Definition 22 and Proposition 23. Searching that primary document for "existential" yielded no occurrence; this is not by itself a proof of novelty. Conventional exact-term searches combining quantum anticliques or zero-error qubit preservation with existential theory of the reals, Knill–Laflamme, operator systems and the Delsol–Fawzi–Ramachandran paper located the cited adjacent works but found no exact matching complexity classification. Direct WRS catalog (12,447 works) queries for 2612.35413, quantum anticlique existential theory reals, Delsol Fawzi Ramachandran yielded zero; broader quantum qubit perfect preservation yielded three unrelated works P007173, P006784, P001477. Direct EvidencePress release index search for anticlique and quantum error correction yielded zero; broader qubit matches were unrelated. Indexed independent-catalog searches (EvidencePress, aiXiv, Hexagon, ReductionResearch) did not locate an exact matching theorem; prior direct Hexagon HTTP403 limitation was not circumvented. Internal research repository searches for 2612.35413 and quantum anticlique returned no hits. Priority remains provisional. The Director's independent direct mathematical review and the Taranenko3 independent cold audit (4,951 bytes, SHA-256 `6bd6869af8f9e394b9c7640bb4fa9a9230704428d0089bbc21783674ede0e6c5`) both passed the exact original manuscript. The reviews covered the homogeneous guard, erasure rigidity, complex phase-reality constraints, rational rectangular Gram realization, zero cross-flag overlaps, and encoder equivalence. This revision changes status text only; mathematical content and bibliography are unchanged. No human expert acceptance, external peer review or Lean verification is asserted.

## References

[1] I. Delsol, O. Fawzi, A. Ramachandran, *Computational Complexity of Optimally Encoding a Qubit*, arXiv:2612.35413v1, 21 December 2026, https://arxiv.org/html/2612.35413v1 . Particularly Theorem 1 (promise-gap NP-hardness), Proposition 2 (promise-gap NP-completeness), §2 exact anticlique characterization, Definition 6 and Lemmas 7–8 (flagged channel and prior projector-lift method), Appendix A Definition 22 and Proposition 23 (bounded-degree algebraic Kraus bit model). Supersedes short IEEE ISIT 2026 article, DOI10.1109/ISIT62367.2026.11654117.

[2] E. Knill, R. Laflamme, *Theory of quantum error-correcting codes*, Physical Review A 55 (1997), 900–911, DOI10.1103/PhysRevA.55.900, https://arxiv.org/abs/quant-ph/9604034 . Exact error-correction criterion credited.

[3] M. Abrahamsen, A. Adamaszek, T. Miltzow, *The Art Gallery Problem is \(\exists\mathbb R\)-complete*, https://arxiv.org/pdf/1704.06969 , §3 Definition 5 and Theorem 7 (physical p11), ETR-INV completeness.

[4] I. Delsol, O. Fawzi, J. Kochanowski, A. Ramachandran, *Computational aspects of the trace norm contraction coefficient*, https://arxiv.org/abs/2507.16737 , v3 14 October 2026, IEEE Transactions on Information Theory DOI10.1109/TIT.2026.3743741. Prior exact and approximate classical bit preservation hardness.

**End of research note.**
