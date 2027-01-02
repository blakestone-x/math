# A sharp dimension boundary for min-Rains tightness on tensor-Pauli Bell supports

## Abstract
For bipartite states whose support is spanned by an arbitrary subset of the tensor-Pauli maximally entangled basis on two local systems of dimension 2^m, we determine the first local dimension in this family admitting a strict regularized zero-error PPT distillation/min-Rains gap. In dimension four, every one of the 65,535 nonempty supports has equal min-Rains and zero-error SDP values. We classify all 68 affine symplectic orbits by seven exact values, prove tensor multiplicativity, and identify the unique zero-rate orbit that contains no affine Lagrangian plane. Its rank-six uniform state is PPT entangled, with completely entangled support. In dimension eight an explicit 20-element support has min-Rains SDP value 7/8, but its zero-error SDP value is exactly 10/11 and remains multiplicative for every tensor power. Its exact regularized rate is therefore log₂(11/10), strictly smaller than the min-Rains bound log₂(8/7). The separation persists at every higher power-of-two local dimension. The dimension-four classification is established by an exhaustive finite, rational certificate, and the dimension-eight proof uses explicit primal, dual, and signed range-witness vectors. No claim is made for arbitrary supports, arbitrary qutrit states, or the unrestricted min-Rains question.

## 1. Operational setting and earlier results

Let H_A and H_B be finite-dimensional complex Hilbert spaces and Γ partial transpose on B in a fixed computational basis. Let P be a nonzero orthogonal projection, the support of a density operator. Define

$$
 W_0(P)=\min_{P\le E\le I}\|E^\Gamma\|_\infty,\qquad
 M(P)=\min_{R\ge P}\|R^\Gamma\|_\infty.                 \tag{1}
$$

All optimization variables are Hermitian. The operational one-shot PPT-preserving zero-error distillation rank is floor(1/W₀(P)), and the asymptotic rate is

$$
 E_{0,\mathrm{PPT}}^\infty(P)=\lim_{n\to\infty}
 -\frac1n\log_2 W_0(P^{\otimes n}).                         \tag{2}
$$

These are the standard support-dependent SDPs of Wang–Duan [1,2]; the floor in the one-shot rank does not alter the regularized rate. The min-Rains upper bound is −log₂ M(P). The distinction between the box E≤I and the unrestricted positive R in (1) is essential.

For completeness, duality for M gives

$$
 M(P)=\max\{\operatorname{Tr}(PT):T\ge0,\ \|T^\Gamma\|_1\le1\}.       \tag{3}
$$

Indeed the dual of the operator norm is trace norm; the constraint R−P≥0 forces the dual matrix after partial transpose to be positive. Strict primal feasibility follows by choosing a sufficiently large scalar multiple of I and a still larger norm epigraph variable. Equation (3) implies multiplicativity of M, since tensor products of positive dual witnesses remain feasible by trace-norm multiplicativity, and the primal tensor product is feasible because R_i≥P_i≥0. The latter also proves submultiplicativity of W₀. Consequently

$$
 M(P)\le W_0(P),\quad
 M(P_1)M(P_2)\le W_0(P_1\otimes P_2)\le W_0(P_1)W_0(P_2).           \tag{4}
$$

In particular, equality M=W₀ is inherited by arbitrary products of projections for which equality holds.

We also use the following signed range witness, as in Zhu–Wang [3, Theorem 2.2]. If W is Hermitian, PW=W, and Tr W=1, then

$$
 W_0(P^{\otimes n})\ge\|(W^\Gamma)\|_1^{-n}.                    \tag{5}
$$

To check this directly, let E be feasible. The positive operator I−E has zero compression to ran(P^⊗n), hence its square root annihilates that range and EP^⊗n=P^⊗n. Thus Tr(EW^⊗n)=1. Partial transpose preserves the trace pairing, so Hölder gives 1≤||E^Γ||∞||W^Γ||₁^n. Unlike the witness in (3), W in (5) need not be positive.

The general question whether regularization can make min-Rains tight is discussed in [3,4]. In particular Zhu–Wang [3, Theorem 3.1] already exhibits a non-Weyl qutrit support for which min-Rains is not tight after regularization. We do not claim the first gap in arbitrary local dimension. Our result identifies a sharp dimension threshold and exact rates within the tensor-Pauli Bell-support family. Earlier PPT entanglement of rank-six lattice states is also well known [5,7]; the new geometric statement here is the classification of every zero-rate support orbit, not the existence of lattice PPT entanglement.

## 2. Pauli lattice and exact linear programs

Put d=2^m. On m qubits identify labels j=(x₁,z₁,…,x_m,z_m) in F₂^{2m} with integers Σ_k (x_k 2^{2(k−1)}+z_k 2^{2(k−1)+1}). Let

$$
 D_j=\bigotimes_{k=1}^m X^{x_k}Z^{z_k},\qquad
 |\Phi_j\rangle=(I\otimes D_j)d^{-1/2}\sum_{r=0}^{d-1}|r,r\rangle,\qquad
 P_j=|\Phi_j\rangle\langle\Phi_j|.
$$

Here the standard real Pauli matrices X,Z satisfy XZ=−ZX. A tensor permutation merely changes the ordering of local qubits and has no effect on (1). For any nonempty S of labels write P_S=Σ_{j∈S}P_j. Bell dephasing is an average of local product unitary conjugations: the joint commuting X_k⊗X_k and Z_k⊗Z_k have distinct joint characters on the Bell vectors. It therefore preserves P_S and the operator inequalities in (1), and cannot increase the partial-transpose operator norm. We can restrict both SDPs to Bell-diagonal variables.

**Lemma 1.** The partial transpose of a Bell-diagonal Hermitian matrix with eigenvalue vector e has eigenvalue vector T_m e in the same Bell basis, with

$$
 (T_m)_{ij}=2^{-m}(-1)^{\#\{k:(i\oplus j)_{k}=11\}}.               \tag{6}
$$

Here the subscript k denotes the two bits of the k-th qubit label.

Proof. For one Bell pair P₀^Γ is half the swap F, whose eigenvalue on Φ_j is (−1)^{x_jz_j}/2, because D_j^t=(−1)^{x_jz_j}D_j. Conjugation by the real I⊗D_i permutes Bell projectors by xor i; the partial transpose of this conjugation is the same conjugation because D_i is real orthogonal. Thus the one-pair matrix is K=(J₄−2Q)/2, where J₄ is the all-ones matrix and Q is permutation by xor 3. For m pairs the matrix is K^⊗m. This is (6), and also T_m^t=T_m, T_m²=I because Q²=I and J₄Q=QJ₄=J₄. ∎

It follows that

$$
 \begin{aligned}
 M(P_S)&=\min_{r_i\ge0,\ r_i\ge1~(i\in S)}\|T_mr\|_\infty,\\
 W_0(P_S)&=\min_{0\le e_i\le1,\ e_i=1~(i\in S)}\|T_me\|_\infty.
 \end{aligned}                                                       \tag{7}
$$

We will give two types of certificates. If e is box feasible, v=||T_me||∞, and y is a real vector satisfying

$$
 \|y\|_1\le1,\quad z=T_my\ge0,\quad \sum_{i\in S}z_i=v,              \tag{8}
$$

then every r feasible for M has ||T_mr||∞≥y^tT_mr=z^tr≥v. Hence both SDPs equal v. For strict separation, it is enough instead to supply a feasible r and a matching witness (8) for its value, then an independent signed range witness w supported on S with Σw_i=1 and a feasible e attaining ||T_me||∞=1/||T_mw||₁. Equation (5) then certifies all tensor powers.

### 2.1 Affine symplectic covariance

Write the Pauli commutation form as [j,k]=Σ(x_j z_k+z_j x_k) in F₂. Every affine symplectic label permutation is physically realized up to Bell-vector phases by local unitary conjugation. Translation is realized by I⊗D_a. To see the linear part directly, suppose L preserves the form. Choose Hermitian Pauli representatives X'_i,Z'_i for L of the standard generators. They have the same commutation and anticommutation relations, square to I, and their respective X' and Z' sets commute. The simultaneous +1 eigenspace of the independent Z'_i has dimension one: the product of the projectors (I+Z'_i)/2 has trace one, since every nonempty product has nonzero label and trace zero. Choose a unit vector there; applying all products of X'_i gives an orthonormal joint Z'-eigenbasis. The unitary U mapping the computational basis to it conjugates the original generators to X'_i,Z'_i. Therefore \bar U⊗U maps Φ_j to Φ_{Lj} up to phase, since (\bar U⊗U)Φ₀=Φ₀. Local unitaries preserve both SDPs, and also tensor-power values. This proves affine symplectic covariance without assuming arbitrary invertible label permutations are implementable.

## 3. Complete results in local dimensions 2 and 4

**Theorem 2.** For every nonempty Pauli Bell support S in local dimension 2 or 4, M(P_S)=W₀(P_S). This equality persists multiplicatively across all tensor powers and heterogeneous products of these supports.

For d=2 a singleton has v=1/2, since its partial transpose has norm 1/2 and directly the positive dual witness T=P/2 has trace-norm of T^Γ equal to one and Tr(PT)=1/2. Any larger support contains a pair. All distinct pairs are affine symplectically equivalent to {0,Z}. Their equally weighted mixture is the diagonal product-basis state (|00⟩⟨00|+|11⟩⟨11|)/2; it is separable and supported in P, so is dual feasible in (3) with value one. The identity is primal feasible in (1), establishing M=W₀=1.

For d=4, the classification below is an exhaustive finite proof with rational certificates. Its independent replay file is supplied with this manuscript; it uses Python standard-library integers and fractions only. It constructs all 11,520 affine symplectic maps, partitions all 65,535 nonempty supports, and verifies (8) and the primal box constraints for every orbit. No numerical solver, external data, approximation, or unchecked floating-point result occurs in the replay.

The 720 linear symplectic maps are generated by the four images (a,b,c,d) of the standard symplectic basis. There are 15 choices for a≠0, 8 choices for b with [a,b]=1, then 3 nonzero choices for c in the symplectic perpendicular to span(a,b), and 2 choices for d there with [c,d]=1. A basis of this form uniquely determines a symplectic isomorphism, and every such isomorphism has exactly this form. Adding the 16 translations gives 11,520. The replay checks the group size, each permutation, and the form preservation. For a subset encoded by its mask s=Σ_{i∈S}2^i, it takes the orbit representative to be the least mask. Starting from all 68 listed representatives, it explicitly constructs their orbits, checks all orbit sizes and pairwise disjointness, and verifies that their union is exactly {1,…,65535}. Each certificate contains the integer numerators and denominator of the primal e and the dual y, and is validated directly by (6) and (8).

Here are the 17 positive-rate orbits (hexadecimal masks, size of orbit, cardinality of support, common value):

| mask | orbit size | support size | M=W₀ |
|---|---:|---:|---:|
| 0x1 | 16 | 1 | 1/4 |
| 0x3 | 120 | 2 | 1/2 |
| 0x7 | 320 | 3 | 1/2 |
| 0xf | 80 | 4 | 1/2 |
| 0x13 | 240 | 3 | 3/4 |
| 0x17 | 1440 | 4 | 3/4 |
| 0x1e | 240 | 4 | 2/3 |
| 0x1f | 960 | 5 | 3/4 |
| 0x117 | 1440 | 5 | 3/4 |
| 0x11e | 96 | 5 | 2/3 |
| 0x11f | 960 | 6 | 3/4 |
| 0x127 | 1152 | 5 | 5/6 |
| 0x12f | 2880 | 6 | 5/6 |
| 0x356 | 240 | 6 | 3/4 |
| 0x35e | 1440 | 7 | 5/6 |
| 0x111e | 16 | 6 | 2/3 |
| 0x111f | 160 | 7 | 4/5 |

Every other orbit has common value one. Equivalently the counts are

| common value | affine orbits | individual supports |
|---:|---:|---:|
| 1/4 | 1 | 16 |
| 1/2 | 3 | 520 |
| 2/3 | 3 | 352 |
| 3/4 | 6 | 5280 |
| 4/5 | 1 | 160 |
| 5/6 | 3 | 5472 |
| 1 | 51 | 53735 |

For every such S, (4) immediately establishes the multiplicative statement of Theorem 2. In particular the exact rate is −log₂ v, and the exact n-copy zero-error Schmidt rank is floor(v^{-n}). The classification is independent of eigenvalues of the density matrix within its fixed support.

### 3.1 An exceptional zero-rate geometry

**Theorem 3.** In dimension four exactly 50 of the 51 zero-rate affine symplectic orbits contain an affine Lagrangian plane. The remaining orbit consists of 192 six-element supports, represented by S={0,3,4,6,8,9} (mask 0x359). Its normalized uniform Bell mixture is PPT entangled and its support contains no product vector.

For a Lagrangian plane L+a, where L is a two-dimensional totally isotropic linear subspace of F₂⁴, the uniform Bell mixture is separable: use a symplectic basis extending a basis of L to send L to the commuting phase-only labels, then translate. Averaging the four phase characters of the standard maximally entangled state produces the uniform mixture of |r,r⟩⟨r,r|, r=0,…,3. Hence a support containing one such plane has v=1. There are 15 linear Lagrangian planes: choose an ordered basis a,b with a≠0,b independent and [a,b]=0, giving 15·6 choices, and divide by the six ordered bases of a fixed two-dimensional plane. Each has four affine translates. The replay independently constructs all 60 planes and checks for each of the 68 orbit representatives whether any plane is contained in it. Exactly one zero-rate representative is plane-free, mask 0x359, and no positive-rate representative contains a plane.

For this S, substituting its indicator into (6) yields

$$
 T_2\mathbf 1_S=\mathbf 1_{\{0,1,2,6,9,12\}}.                  \tag{9}
$$

Thus P_S/6 is a PPT state of rank six whose partial transpose also has rank six. To prove no product vector in its support, identify a bipartite vector with a matrix by vectorization, so product vectors correspond exactly to rank-one matrices. With the first Pauli label pair as the leading tensor factor, the indicated subspace is the span of I⊗I, (XZ)⊗I, I⊗X, Z⊗X, I⊗Z, X⊗Z. A general element with arbitrary complex coefficients a,b,c,d,e,f is

$$
 \begin{pmatrix}
 aI+(c+d)X+eZ & -b I+fZ\\
 b I+fZ & aI+(c-d)X+eZ
 \end{pmatrix}.                                                  \tag{10}
$$

If the matrix has rank one, both off-diagonal block determinants vanish, so f²=b². For b≠0 the two off-diagonal blocks are nonzero and supported on complementary diagonal coordinates, since f=b or f=−b. Factor the global matrix as uv^t. Writing upper and lower two-coordinate components u₁,u₂ and v₁,v₂, the block u₁v₂^t then has only one nonzero diagonal entry and u₂v₁^t the other. Consequently u₁v₁^t and u₂v₂^t are each nonzero with exactly one off-diagonal entry. This contradicts the symmetry of both diagonal blocks in (10). For b=0, f=0, the matrix is block diagonal. Rank one would require one diagonal block to vanish, whence a=e=0 and c+d=0 or c−d=0. The other block is a scalar multiple of X, hence rank two or zero. Again impossible. This proves complete entanglement, and a separable positive state cannot have completely entangled support because its positive product terms must be supported there. All labels in the same orbit are local-unitarily equivalent, so all conclusions transfer.

The classification distinguishes the presence of a stabilizer Lagrangian affine subspace from the more subtle condition v=1. The exceptional orbit actually contains the previously published rank-six entangled lattice state of Benatti–Floreanini–Piani [7, Example 17 right-hand rank-six diagram, Proposition 20 and its discussion]. In their I, X, Y, Z lattice convention, convert indices to our I, X, Z, XZ order. With the column as the first tensor factor, their plotted support becomes {0,3,4,5,12,14}; exchanging row and column if their tensor ordering is reversed is itself symplectic. The linear map with column images 1,2,8,12 for the four standard bit generators takes this set to {0,3,4,6,8,9} and preserves the commutation form. Thus the rank-six PPT entangled example is credited precisely to [7]; our direct rank-one exclusion and unique plane-free zero-rate orbit criterion give an independent support-geometric account.

## 4. Exact regularized separation in local dimension eight

**Theorem 4.** Let
$$
 S=\{1,3,5,6,10,11,12,21,24,33,43,44,49,51,54,57,60,61,62,63\}.
$$
For the corresponding three-Pauli-pair support,
$$
 M(P_S)=7/8,\qquad W_0(P_S^{\otimes n})=(10/11)^n
 \quad(n\ge1).                                                \tag{11}
$$
Consequently its exact regularized zero-error PPT-distillable entanglement is log₂(11/10), strictly below its min-Rains bound log₂(8/7).

Proof. All vectors below are indexed by 0,…,63 in the bit convention of Section 2; line breaks every 16 entries are only for readability.

A feasible min-Rains vector r is one quarter times

```
4,4,0,4,4,4,4,0,0,0,4,4,4,0,0,2,
0,3,1,0,1,4,1,0,4,1,0,5,3,0,0,3,
0,4,0,0,1,1,0,0,3,1,0,4,4,0,0,0,
0,4,2,4,0,0,4,2,0,4,2,0,4,4,8,4
```

All entries are nonnegative and r_i≥1 on S. Direct substitution in (6) gives ||T₃r||∞=7/8. The dual y has entries 1/8 at {3,4,9,14,35,36,41,46}, zero elsewhere. Its l¹ norm is one, and T₃y has entries 1/8 at {1,6,11,12,33,38,43,44}, zero elsewhere. Seven of these eight indices are in S, proving the exact lower bound 7/8 by (8), with no box requirement on r.

A feasible zero-error vector e is one thirty-third times

```
29,33,0,33,33,33,33,0,8,0,33,33,33,0,1,0,
6,33,11,0,0,33,12,2,33,1,0,27,18,0,0,18,
0,33,0,0,13,0,0,5,16,7,0,33,33,0,2,0,
0,33,19,33,23,0,33,15,2,33,5,0,33,33,33,33
```

It belongs to [0,1]^64 and equals one on S. Formula (6) gives ||T₃e||∞=10/11.

Now choose w supported on S, with entry 1/20 for each i∈S except w₁=w₄₃=1/10 and w₆₂=−1/20. Its entries sum to one. Direct (6) gives for T₃w: 1/20 on {1,3,4,10,14,16,19,21,23,25,28,36,37,43,46,57,61}, −1/20 at 6, 1/10 at 35 and 41, and zero elsewhere. Thus ||T₃w||₁=11/10. Define W=Σ_i w_iP_i, a Hermitian trace-one operator supported on P_S. Lemma 1 gives ||W^Γ||₁=11/10, so (5) establishes the lower bound (10/11)^n. Tensoring the feasible e gives the reverse bound. This proves (11). Every arithmetic identity is independently replayed by the attached exact checker. ∎

The witness W is signed, notably w₆₂<0. It is not a positive dual witness for min-Rains. Its ability to certify W₀ arises specifically from the exact support identity E P_S=P_S and the box constraint E≤I. This distinction is what permits strict separation in (11) while still proving tensor multiplicativity of W₀.

**Corollary 5.** The smallest power-of-two local dimension admitting non-tight regularized min-Rains on a tensor-Pauli Bell support is exactly eight. Such strict gaps occur at all higher power-of-two local dimensions.

For d=2^m with m>3, tensor the support of Theorem 4 with the complete Bell basis support on the remaining m−3 pairs, whose projection is I. Its M and W₀ equal one (a normalized identity state is a feasible positive PPT dual witness, and I is box feasible). Multiplicativity of M and the primal E⊗I give the two upper values in (11) for the enlarged support. Tensor W with the normalized identity density on the added pairs to get the exact signed range witness with unchanged partial-transpose trace norm. Equation (5) proves the unchanged exact lower bound for every power. Theorem 2 rules out smaller power-of-two dimensions. This does not imply a smallest dimension over arbitrary bipartite supports or a threshold over arbitrary cyclic Weyl bases.

## 5. Exact reproducibility and limitations

The companion exact replay includes the full 68-row certificate table. Each rational primal and dual vector is specified by its integer numerator vector and one positive integer denominator. The checker computes the partial transpose matrix by the signs in (6), not by a separately stored matrix; it checks every primal and dual inequality and equality, complete affine orbit coverage, all Lagrangian planes and (9), and all dimension-eight identities. Both finite modules can be invoked independently through check_ququart() and check_octit(). Running the script executes both, with no dependencies outside Python's standard library. All assertions must be enabled. The classification is a finite certificate-backed theorem, not an assertion that arbitrary 2^m-dimensional LPs have been solved.

The complete support-dependent classifications of m=1 and m=2 and exact gap of m=3 are the precise scope. No general proof of equality or inequality for arbitrary S in m≥3, arbitrary non-Bell supports, or the general QIQCOP is claimed. The signed-witness approach is imported from [3], while the complete finite orbit proof and explicit Pauli-lattice certificate establish the sharp threshold within this family.

## References
[1] X. Wang and R. Duan, Improved semidefinite programming upper bound on distillable entanglement, Phys. Rev. A 94, 050301(R) (2016), https://doi.org/10.1103/PhysRevA.94.050301.
[2] X. Wang and R. Duan, Nonadditivity of Rains’ bound for distillable entanglement, Phys. Rev. A 95, 062322 (2017), https://doi.org/10.1103/PhysRevA.95.062322.
[3] C. Zhu and X. Wang, arXiv:2608.12135v1, https://arxiv.org/abs/2608.12135, Theorems 2.2 and 3.1.
[4] QIQCOP, problem op_75b91a20dd384110, https://qiqc-op.com/problem/op_75b91a20dd384110/.
[5] F. Benatti, R. Floreanini and A. M. Liguori, Extended Reduction Criterion and Lattice States, https://arxiv.org/abs/0803.1778, DOI 10.1063/1.2734867. Earlier lattice PPT entanglement geometry, not the present zero-error SDP classification.
[6] Lluis Eriksson, Strict Superadditivity of Regularized Zero-Error PPT Distillable Entanglement, Exact Two-Copy Non-Multiplicativity, and Pure-State Rigidity, ARR-2026-0AVY100ME29JYSW1-v1. Adjacent non-Weyl heterogeneous support-cycle and hierarchy results; no claimed priority over them.

[7] F. Benatti, R. Floreanini and M. Piani, Non-decomposable Quantum Dynamical Semigroups and Bound Entangled States, arXiv:quant-ph/0411095v1, https://arxiv.org/pdf/quant-ph/0411095, Example 17 p. 10 and Proposition 20 discussion p. 13. The right-hand rank-six diagram is exactly in our exceptional orbit as shown above.
[8] Companion qutrit Weyl Bell-support complete affine classification, immutable repository version https://github.com/blakestone-x/math/blob/dfc75b5917fea3a9be22cd54e5d3872189d77d55/Mathematical-Physics/WangDuan-ZhuWang-QutritWeylBellSupport-ZeroErrorPPTDistillation-CompleteAffineClassification-ExactTensorMultiplicativity-20270102/proof.md. This concerns the odd cyclic Weyl basis, not the two-qubit tensor-Pauli family here.

### Verification record
The exact standard-library checker was independently executed by discovery, returning PASS for all 68 disjoint affine orbits and all 65,535 supports, with every rational primal/dual certificate, 192 exceptional supports in orbit 0x359, and both d=8 exact values and signed witness norm. Discovery independently reconstructed the SDP proof, physical affine symplectic covariance, completely entangled support and tensor separation. Director independently reconstructed the same theorem, including exact signed-witness tensorization and the rank-one exclusion. Fresh own-repository broad path check at main 83a4dfe5 found no prior Pauli-lattice/min-Rains ququart/octit result; the exact qutrit parent is cited in [8]. Fresh direct 08:57 UTC WRS (14,045 records), AIRR (5,368 records) broad Bell-diagonal/Pauli lattice/lattice Bell/zero-error PPT/min-Rains screen and separate current exact 8×8 Pauli-lattice targeted search found no matching complete classification or exact structured separation. The nearest AIRR primary [6] was read and concerns non-Weyl heterogeneous support cycles. The known rank-six lattice PPT example is explicitly identified in [7] and is not a novelty claim. All results remain scoped as stated in Section 5.
Prior reviewer independently reconstructed the same theorem and independently executed the exact standard-library checker with PASS for the complete classification and dimension-eight tensor separation. All three independent cold reconstructions agree. The editorial identification of the previously published exceptional rank-six state is checked against actual [7] and the explicit physical symplectic map; it does not change the proofs or certificate.
