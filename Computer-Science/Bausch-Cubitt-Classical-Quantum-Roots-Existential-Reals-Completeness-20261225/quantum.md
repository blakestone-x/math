# Quantum channel divisibility is complete for the existential theory of the reals, even for entanglement-breaking channels that reset in three steps

Mathematical research note, 25 December 2026. This revision preserves the original proof and records two independent internal mathematical audits, both of which passed the exact previous manuscript (30,857 UTF-8 bytes, SHA-256 `65b9889f57375e5603015d10e5e4b6832d03757433e9b3729d971a9b4cd3eb26`). We prove a complete classification of exact real-bit-input quantum channel root existence for every fixed order \(p\ge2\), by a direct reduction from **complex Hermitian positive-semidefinite rank**. The construction is a coherent-channel adaptation of the companion nonnegative/stochastic matrix root proof but it does not assume that a quantum root of a classical channel is classical. It treats arbitrary completely positive trace-preserving roots, including those that create coherences. The result strengthens the earlier NP-hardness in J. Bausch and T. Cubitt, *The Complexity of Divisibility*, Linear Algebra Appl. 504 (2016),64–107, arXiv:1411.7380v2, Theorem 2. The previous unrestricted NP-completeness statement in the ordinary bit model would now imply the open equality \(\mathrm{NP}=\exists\mathbb R\), not an unconditional contradiction. No quantum device or hardware claim, continuous-time Markovian embedding result, external review, or formal verification is asserted.

## 1. Statements and definitions

All vector spaces below are finite-dimensional complex Hilbert spaces with a specified orthonormal basis. A quantum channel is a complex-linear completely positive trace-preserving (CPTP) map on square complex matrices, acting on density matrices in the Schrödinger picture. Complete positivity (CP) means positivity after tensoring with every identity map; equivalently a map has a Kraus representation \(X\mapsto\sum_\alpha L_\alpha X L_\alpha^*\), or a positive semidefinite Choi matrix. Trace preservation is \(\sum_\alpha L_\alpha^*L_\alpha=I\). A completely positive trace-nonincreasing (CPTNI) map instead satisfies \(\sum_\alpha L_\alpha^*L_\alpha\preceq I\), equivalently \(\operatorname{tr}\mathcal E(X)\le\operatorname{tr}X\) for all \(X\succeq0\). We use \(^{*}\) for conjugate transpose and composition powers \(p\) of maps, not entrywise powers.

The exact decision problem has a CPTP map \(\mathcal Q\) specified by the rational real and imaginary parts of its superoperator in the matrix-unit basis (equivalently rational Choi matrix), and asks if there exists any CPTP map \(\mathcal T\) of the same dimension with \(\mathcal T^p=\mathcal Q\). Entries of the unknown \(\mathcal T\) are arbitrary complex numbers (subject to complete positivity and Hermiticity constraints), not restricted to rational entries or an independently supplied finite list of roots.

**Theorem 1.** For every fixed integer \(p\ge2\), the exact quantum channel root-existence problem is \(\exists\mathbb R\)-complete under deterministic polynomial-time many-one reductions in the usual bit model. Hardness holds on rational **entanglement-breaking measure-and-prepare channels** \(\mathcal Q\) which are classical in a specified basis, with
\[
 \mathcal Q^3(X)=\operatorname{tr}(X)\,P_a,\qquad
 \mathcal Q^2\ne\mathcal Q^3,                         \tag{1}
\]
where \(P_a=|a\rangle\langle a|\) projects onto a distinguished basis vector. In particular these input channels reset to one pure state after exactly three steps. The variable-order problem with \(p\ge2\) encoded in binary is likewise \(\exists\mathbb R\)-complete. The roots in all these statements are **unrestricted CPTP maps**, not required to be entanglement-breaking. Relatedly, CP and CPTNI root existence are \(\exists\mathbb R\)-complete on rational nilpotent inputs \(\mathcal A\) with \(\mathcal A^3=0\) and \(\mathcal A^2\ne0\).

The source problem is complex PSD rank. For \(M\in\mathbb Q_{\ge0}^{m\times n}\) and a positive integer \(r\), decide whether there are Hermitian PSD matrices
\[
 X_i,Y_k\in\mathbb C^{r\times r},\qquad
 M_{ik}=\operatorname{tr}(X_iY_k),                   \tag{2}
\]
for \(1\le i\le m,1\le k\le n\). The size-\(r\) formulation also includes smaller dimension by zero padding. This is \(\exists\mathbb R\)-complete by Shitov [2], *Further \(\exists\mathbb R\)-Complete Problems with PSD Matrix Factorizations*, Foundations of Computational Mathematics 24 (2024),1225–1248 (online 2023), DOI10.1007/s10208-023-09610-1. The published abstract directly states (2) with Hermitian factors and the exact complexity classification; the full text is subscription-controlled and we did not access it, but the Schaefer–Cardinal–Miltzow compendium [3, A22 p45–46] identifies Theorem 3.4 as the complex PSD rank completeness result. This is not the earlier real-symmetric-only PSD rank theorem. Using the complex Hermitian case is essential when the target root can be complex.

As usual we may remove any zero rows and columns of \(M\): restriction preserves PSD factorizations and one can append zero matrices to restore removed entries. If the remaining matrix is empty, answer yes directly; if \(r=0\) and \(M\ne0\), answer no directly. If \(r\ge\min(m,n)\), a diagonal PSD factorization always exists (for example if \(m\le n\), \(X_i=|i\rangle\langle i|\) and \(Y_k\) is the diagonal with entries \(M_{ik}\)). Thus for hardness we may use matrices \(M\ne0\) with every row and column containing a positive entry and \(1\le r<\min(m,n)\). Trivial decided cases map to the fixed yes/no gadgets in §6.

## 2. A rational transient CP gadget

Let the Hilbert space \(\mathcal V\) have the following disjoint orthogonal coordinate subspaces:
\[
 \mathbb C o,\quad \mathbb C d_1,\ldots,\mathbb C d_{p-1},
 \quad \mathcal I=\operatorname{span}\{i_1,\ldots,i_m\},
 \quad \mathcal H_1,\ldots,\mathcal H_{p-1},
 \quad \mathcal K=\operatorname{span}\{k_1,\ldots,k_n\},               \tag{3}
\]
where each \(\mathcal H_j\) has dimension \(r\), with specified orthonormal basis; let \(\mathcal H=\bigoplus_{j=1}^{p-1}\mathcal H_j\). The dimension is \(N=p+m+n+(p-1)r\). Denote by \(P_{\mathcal S}\) the orthogonal projection onto a subspace \(\mathcal S\), and \(P_v\) the rank-one projection onto a specified basis vector \(v\).

Define the CP map \(\Phi\) on matrices over \(\mathcal V\) by
\[
 \Phi(Z)=
 \operatorname{tr}(P_oZ)P_{\mathcal I}
 +\sum_{j=1}^{p-1}\operatorname{tr}(P_{d_j}Z)P_{\mathcal H_j}
 +\sum_{i=1}^{m}\sum_{k=1}^{n}
    M_{ik}\operatorname{tr}(P_{i_i}Z)P_{k_k}.                        \tag{4}
\]
Here \(P_{i_i}\) denotes the projector onto the \(i\)-th basis vector of \(\mathcal I\); the analogous notation holds in \(\mathcal K\). All coefficients of the superoperator in the matrix-unit basis are rational. Every term is CP by the elementary fact that \(Z\mapsto\operatorname{tr}(EZ)S\) is CP when both \(E,S\) are PSD (its Choi matrix is a tensor product of a PSD transpose and a PSD matrix). In particular the map annihilates offdiagonal basis matrix units. It is the unnormalized version of a classical measure-and-prepare transition map, with basis-element transition weights matching (1) of the classical companion.

Define
\[
 D_{\mathcal K}=\sum_{k=1}^n\left(\sum_{i=1}^m M_{ik}\right)P_{k_k}.
\]
This PSD matrix has full support \(\mathcal K\) because there is no zero column of \(M\), and is zero on its orthogonal complement. Inspecting (4) gives
\[
 \Phi^2(Z)=\operatorname{tr}(P_oZ)D_{\mathcal K},\qquad
 \Phi^3=0,\qquad \Phi^2\ne0.                                       \tag{5}
\]
Indeed only the output from \(o\) reaches a nonterminal subspace after one application; applying again sends its \(\mathcal I\) identity to \(D_{\mathcal K}\), annihilated by \(\Phi\) thereafter.

We claim
\[
 \operatorname{rank}_{\rm psd,\mathbb C}(M)\le r
 \quad\Longleftrightarrow\quad
 \exists\ \text{CP map }\Psi\text{ on }\mathcal V:
             \quad \Psi^p=\Phi.                                   \tag{6}
\]
The candidate root in (6) is completely arbitrary; neither trace preservation nor any block structural promise is used in its reverse implication. The constructive forward implication will also bound its maximum trace amplification by a known rational number.

## 3. Forward implication: insert a quantum factorization

Suppose (2) holds. Normalize the PSD factors to satisfy
\[
 \sum_{i=1}^{m}X_i=I_r.                                             \tag{7}
\]
This can always be done. Put \(S_X=\sum_i X_i\succeq0\), and let its support dimension be \(s\le r\), \(s\ge1\) since \(M\ne0\). Every \(X_i\) vanishes on \(\ker S_X\), by positivity of the summands. Restrict the \(X_i\) and compress the \(Y_k\) to the support. On that support \(S_X\) is invertible, so replace
\[
 X_i\mapsto S_X^{-1/2}X_iS_X^{-1/2},\qquad
 Y_k\mapsto S_X^{1/2}Y_kS_X^{1/2}.
\]
These new matrices remain PSD, leave every trace product in (2) unchanged by cyclicity of trace, and sum to \(I_s\) on the \(X\) side. If \(s<r\), extend the \(Y\)'s by zeros on an orthogonal \(r-s\) dimensional block and extend the \(X\)'s by zeros there except for one chosen \(X_i\) which receives \(I_{r-s}\). All trace products remain unchanged, and (7) holds. No rationality of these unknown factors is required. It follows that \(X_i\preceq I_r\), \(\operatorname{tr}X_i\le r\), and
\[
 \sum_k\operatorname{tr}Y_k=
 \sum_{i,k}\operatorname{tr}(X_iY_k)=S,\qquad
 S:=\sum_{i,k}M_{ik}.                                               \tag{8}
\]
In particular \(\big\|\sum_kY_k\big\|\le S\).

Specify a CP map \(\Psi\) on the consecutive levels
\[
 o\to d_1\to\cdots\to d_{p-1}\to\mathcal I
  \to\mathcal H_1\to\cdots\to\mathcal H_{p-1}\to\mathcal K,           \tag{9}
\]
as follows. Each arrow denotes a CP block-to-block map, with the input compressed to its block and the output included in the next block. Sum these CP maps, setting all other transitions zero. In particular all coherences between distinct source blocks in (9) are annihilated.

- Each initial singleton arrow maps its scalar input to the same scalar multiple of the next singleton's rank-one projector, and \(d_{p-1}\to\mathcal I\) sends the scalar to the identity \(P_{\mathcal I}\) times that scalar.
- From \(\mathcal I\) to \(\mathcal H_1\) use the measure-and-prepare map \(Z\mapsto\sum_i\operatorname{tr}(P_{i_i}Z)\,X_i\), identifying \(r\times r\) matrices with operators on \(\mathcal H_1\).
- Each \(\mathcal H_j\to\mathcal H_{j+1}\), \(1\le j<p-1\), transfers the entire operator by the basis-preserving isometry between these equal-dimensional subspaces. Unlike the classical arrows this preserves intrablock coherence.
- From \(\mathcal H_{p-1}\) to \(\mathcal K\) use \(Z\mapsto\sum_k\operatorname{tr}(Y_k Z)\,P_{k_k}\). All \(Y_k\succeq0\), so no normalization \(\sum_kY_k=I\) is needed for CP.

For \(p=2\), there are no intermediate isometric arrows. Every arrow is CP, either by the outer-product trace formula or by a single isometric Kraus operator, and compression and inclusion preserve CP.

The \(p\)-fold composition moves exactly \(p\) levels. Its only possible nonzero transitions are from \(o\) to \(\mathcal I\), from each \(d_j\) to \(\mathcal H_j\), and from \(\mathcal I\) to \(\mathcal K\). For the first the output equals the first term of (4); for the second the output equals the second term, because \(\sum_i X_i=I_r\) and the isometries preserve the operator; for the third, composing the PSD outputs and effects gives (2). Any input inside an \(H\)-level or \(\mathcal K\) has fewer than \(p\) outgoing levels and its \(p\)-fold iterate is zero. Any input coherence between blocks is annihilated by the first map; any coherence within \(\mathcal I\) is annihilated at its measurement. Thus these formulas establish equality on **all** complex matrices, not just diagonal states: \(\Psi^p=\Phi\).

The map's trace amplification on arbitrary \(Z\succeq0\) is bounded by \(\max\{1,m,r,S\}\): within singleton blocks it is at most \(m\); on \(\mathcal I\) traces \(\operatorname{tr}X_i\le r\); on isometric levels it is one; on the final \(H\)-level it is at most \(\|\sum_kY_k\|\le S\); and \(\mathcal K\) maps to zero. Compressing into the mutually orthogonal source blocks adds their input traces to \(\operatorname{tr}Z\). Consequently
\[
 \operatorname{tr}\Psi(Z)\le \max\{1,m,r,S\}\operatorname{tr}Z
 \quad(Z\succeq0).                                                 \tag{10}
\]

## 4. Reverse implication: arbitrary quantum roots and their kernel filtration

Suppose \(\Psi\) is any CP map on the full matrix space of \(\mathcal V\) satisfying \(\Psi^p=\Phi\); it may create coherence or mix the named levels. Equation (5) implies \(\Psi^{3p}=0\). We first derive a stronger nilpotency bound that replaces path counting from the classical proof.

### 4.1. Pure functional rank of the reset precursor

As powers of the same linear map, \(\Psi\) and \(\Phi^2=\Psi^{2p}\) commute. Apply their commutation to \(P_o\). Since \(\Phi^2(P_o)=D_{\mathcal K}\), formula (5) gives
\[
 \Psi(D_{\mathcal K})=\Phi^2(\Psi(P_o))
        =cD_{\mathcal K},\qquad
 c=\operatorname{tr}(P_o\Psi(P_o))\ge0 .
\]
If \(c\ne0\), then \(\Psi^t(D_{\mathcal K})=c^tD_{\mathcal K}\ne0\) for every \(t\), contrary to nilpotency. Thus \(c=0\), \(\Psi(D_{\mathcal K})=0\), and applying \(\Psi\) after the explicit rank-one map (5) yields
\[
 \Psi^{2p+1}=\Psi\Phi^2=0.                                          \tag{11}
\]
In fact \(2p\) is the last nonzero power since \(\Phi^2\ne0\). No representation of the superoperator as a classical nonnegative matrix, and no cancellative path analysis of quantum amplitudes, is needed.

### 4.2. The common-kernel filtration

Choose any Kraus representation \(\Psi(Z)=\sum_\alpha L_\alpha ZL_\alpha^*\). For integers \(\ell\ge1\), let \(F_\ell\subseteq\mathcal V\) be the common kernel of all \(\ell\)-fold products of its Kraus operators. Then
\[
 F_\ell=\{v:\Psi^\ell(|v\rangle\langle v|)=0\}                       \tag{12}
\]
is a linear subspace. Indeed \(\Psi^\ell(P_v)\) is a sum of PSD outer products of those Kraus words applied to \(v\); its trace vanishes iff every such word kills \(v\). The subspaces are nested \(F_\ell\subseteq F_{\ell+1}\), because annihilation by all products of length \(\ell\) implies annihilation by every longer product. More generally if \(Z\succeq0\), then
\[
 \Psi^\ell(Z)=0
 \quad\Longleftrightarrow\quad \operatorname{supp}Z\subseteq F_\ell ,
 \tag{13}
\]
as follows by summing over a positive spectral decomposition of \(Z\) and using (12); here \(\operatorname{supp}Z\) means its range. These statements are independent of the chosen Kraus representation.

By \(\Psi(D_{\mathcal K})=0\) and full support of \(D_{\mathcal K}\), we have \(\mathcal K\subseteq F_1\). On the other hand \(\Psi^p=\Phi\). From (4), \(\Phi(|v\rangle\langle v|)\) is a sum of nonnegative terms with coefficient magnitudes squared of the coordinates of \(v\) in the groups \(o,d_j,\mathcal I\). The terms associated to each such coordinate are nonzero PSD output matrices, since all rows of \(M\) contain a positive entry. They cannot cancel. Therefore
\[
 F_p=\mathcal H\oplus\mathcal K.                                   \tag{14}
\]
These are *exact* subspace identities for the arbitrary root; they use the source no-zero-column and no-zero-row conditions separately. In particular \(F_1,\ldots,F_p\) are all contained in \(\mathcal H\oplus\mathcal K\).

Now there are \(p-1\) nonnegative increments of dimension, and by (14)
\[
 \sum_{\ell=1}^{p-1}(\dim F_{\ell+1}-\dim F_\ell)
   =\dim F_p-\dim F_1
   \le ((p-1)r+n)-n=(p-1)r.
 \tag{15}
\]
Choose one \(\ell\in\{1,\ldots,p-1\}\) with increment
\(q_\ell:=\dim F_{\ell+1}-\dim F_\ell\le r\). Let \(j=p-\ell\), so \(1\le j\le p-1\), and let
\[
 \mathcal W=F_{\ell+1}\cap F_\ell^\perp .
 \tag{16}
\]
Its dimension is \(q_\ell\le r\). The dimension estimate does not assert that any \(F_\ell\) coincides with a named classical group, only that this increment subspace is small.

### 4.3. Extract a PSD factorization through the increment

For each basis vector \(i_i\) in \(\mathcal I\), put \(Z_i=\Psi^j(P_{i_i})\succeq0\). Since \(P_{i_i}\preceq P_{\mathcal I}=\Phi(P_o)=\Psi^p(P_o)\), positivity and (11) imply
\[
 0\preceq \Psi^{\ell+1}(Z_i)
 =\Psi^{p+1}(P_{i_i})
 \preceq \Psi^{p+1}(\Psi^p(P_o))
 =\Psi^{2p+1}(P_o)=0 .                                              \tag{17}
\]
By (13), every \(Z_i\) is supported on \(F_{\ell+1}\).

Every Kraus product \(L\) of length \(\ell\) kills \(F_\ell\) by definition. For a matrix \(Z\) supported on \(F_{\ell+1}\), write the orthogonal direct sum \(F_{\ell+1}=F_\ell\oplus\mathcal W\). Then \(LZL^*=L P_\mathcal W Z P_\mathcal W L^*\), because \(L P_{F_\ell}=0\) and \(Z=P_{F_{\ell+1}} ZP_{F_{\ell+1}}\). This equality holds including offdiagonal cross-block components of \(Z\); they disappear with their zero Kraus-side factor. Summing over products gives
\[
 \Psi^\ell(Z_i)
   =\Psi^\ell(P_\mathcal W Z_i P_\mathcal W).
 \tag{18}
\]
Define operators on \(\mathcal W\)
\[
 \widetilde X_i=P_\mathcal W Z_i P_\mathcal W|_{\mathcal W},
 \qquad
 \widetilde Y_k=P_\mathcal W(\Psi^\ell)^*(P_{k_k})P_\mathcal W|_{\mathcal W},
 \tag{19}
\]
where the star on a map denotes its Hilbert–Schmidt adjoint. Both are Hermitian PSD: the \(X\)'s by positivity and compression, the \(Y\)'s since the adjoint of CP with Kraus products \(L\) has \(E\mapsto\sum L^*EL\), a CP map. In any orthonormal basis of \(\mathcal W\), their matrix size is \(q_\ell\).

Using \(\Psi^\ell\Psi^j=\Phi\), (4), (18), and the adjoint trace identity,
\[
 \begin{aligned}
 M_{ik}
 &=\operatorname{tr}(P_{k_k}\Phi(P_{i_i}))\\
 &=\operatorname{tr}(P_{k_k}\Psi^\ell(Z_i))\\
 &=\operatorname{tr}\left(P_\mathcal W(\Psi^\ell)^*(P_{k_k})
                              P_\mathcal W Z_iP_\mathcal W\right)
 =\operatorname{tr}_{\mathcal W}(\widetilde X_i\widetilde Y_k).
 \end{aligned}                                                     \tag{20}
\]
The final equality uses cyclicity and the fact that the compressed matrices vanish on the orthogonal complement. All entries are real nonnegative as expected. Because \(M\ne0\), this increment \(\mathcal W\) cannot have dimension zero: (20) would then give zero for all entries. Thus (19) are PSD factors of size \(1\le q_\ell\le r\); pad by zeros if necessary. This proves the reverse implication in (6).

Notice the key difference from a classical argument: no entrywise positivity of a Kraus matrix is needed, and no assumption that the root acts invariantly on the diagonal subalgebra has been made. The common kernel subspaces arise from positivity of sums of quantum states rather than from cancellation-sensitive paths of complex amplitudes. The target's rank-one map \(\Phi^2\) forces exact nilpotency and hence the filtration bound (15).

## 5. Trace constraint and exact absorbing-channel lift

Set
\[
 R=2+m+r+S\in\mathbb Q_{>0},\qquad \mathcal P=\Phi/R^p.              \tag{21}
\]
The row-amplification estimate for \(\Phi\) is immediate from (4): on the three types of nonterminal basis vectors the output traces are respectively \(m,r,\sum_k M_{ik}\), all at most \(\max(m,r,S)\). Thus \(\mathcal P\) is rational CPTNI, with \(\mathcal P^3=0\), \(\mathcal P^2\ne0\). If the factorization exists, (10) makes \(\mathcal C=\Psi/R\) a CPTNI map satisfying \(\mathcal C^p=\mathcal P\). Conversely any CP root \(\mathcal C^p=\mathcal P\) rescales to a CP root of \(\Phi\). This proves the corresponding exact CP/CPTNI-root hardness with nilpotent rational inputs, even allowing roots not constrained by trace in the former case.

Now enlarge the space to \(\mathcal V\oplus\mathbb C a\), with \(a\) a new orthonormal basis vector. Let \(J\) be the isometric inclusion of \(\mathcal V\); \(J^* Z J\) is compression to the transient subspace. For an arbitrary CPTNI map \(\mathcal E\) on \(\mathcal V\), define
\[
 \widehat{\mathcal E}(Z)
 =J\mathcal E(J^*ZJ)J^*
 +\left(\operatorname{tr}Z-\operatorname{tr}\mathcal E(J^*ZJ)\right)P_a.
 \tag{22}
\]
This is CPTP: the first summand is CP by inclusion/compression; the scalar functional in the second equals \(\operatorname{tr}((I-J\mathcal E^*(I)J^*)Z)\), and the effect matrix is PSD because \(\mathcal E^*(I)\preceq I\) (CPTNI). A PSD functional preparing a PSD projector is CP. The two output traces add exactly to \(\operatorname{tr}Z\). This map annihilates coherences between \(\mathcal V\) and \(a\), and fixes \(P_a\). Direct composition in (22) shows that for every \(k\ge1\),
\[
 (\widehat{\mathcal E})^k=\widehat{\mathcal E^k}.                   \tag{23}
\]
Indeed the transient block evolves by \(\mathcal E^k\); all cross coherences are zero after the first step and the absorbing scalar is determined by trace preservation.

Our rational input quantum channel is \(\mathcal Q=\widehat{\mathcal P}\). Since (4) is diagonal measure-and-prepare, (21)–(22) describe an entanglement-breaking channel that measures in the specified basis and prepares a diagonal output mixture depending on the outcome: the output probabilities for each transient basis vector are the corresponding weights of \(A/R^p\) and the missing probability goes to \(a\); the basis vector \(a\) prepares itself. Equation (23), \(\mathcal P^3=0,\mathcal P^2\ne0\), give exactly (1).

If (2) is feasible, the CPTNI root \(\mathcal C\) constructed above lifts to CPTP \(\widehat{\mathcal C}\) and (23) implies \((\widehat{\mathcal C})^p=\mathcal Q\).

Conversely suppose \(\mathcal T\) is any CPTP map with \(\mathcal T^p=\mathcal Q\). It commutes with \(\mathcal Q\), so \(\mathcal T(P_a)\) is stationary for \(\mathcal Q\), because \(\mathcal Q(P_a)=P_a\). Every density matrix stationary for \(\mathcal Q\) is \(P_a\) by (1): applying \(\mathcal Q^3\) yields \(P_a\). Since \(\mathcal T(P_a)\) is a density matrix, we conclude \(\mathcal T(P_a)=P_a\).

Choose a Kraus representation \(\mathcal T(Z)=\sum_\alpha L_\alpha Z L_\alpha^*\). From \(\sum_\alpha |L_\alpha a\rangle\langle L_\alpha a|=P_a\), positivity and rank one ensure \(L_\alpha a\in\mathbb C a\) for **every** \(\alpha\). For instance projecting to the orthogonal complement of \(a\) yields a zero sum of squared norms. Thus \(J^*L_\alpha P_a=0\). Define the transient compression CP map \(\mathcal C(Z)=\sum_\alpha C_\alpha Z C_\alpha^*\) with \(C_\alpha=J^*L_\alpha J\). For any matrix \(Z\) on the enlarged space,
\[
 J^*\mathcal T(Z)J=\mathcal C(J^*ZJ).                               \tag{24}
\]
This follows by inserting \(I=P_a+JJ^*\) on both sides of \(Z\): all terms involving an absorbing input factor vanish against the transient output compression, due to \(J^*L_\alpha P_a=0\). In particular no transient→absorbing→transient feedback or coherence-induced return can occur. The map \(\mathcal C\) is CPTNI because for PSD input on \(\mathcal V\) its output trace is the transient trace of a trace-preserving positive output, bounded by the total trace. Iterating (24),
\(J^*\mathcal T^p(Z)J=\mathcal C^p(J^*ZJ)\). Since \(\mathcal T^p=\mathcal Q=\widehat{\mathcal P}\), the left-hand side equals \(\mathcal P(J^*ZJ)\). By taking \(Z=JYJ^*\) for arbitrary \(Y\), we obtain \(\mathcal C^p=\mathcal P\). Consequently \((R\mathcal C)^p=\Phi\) is a CP root in (6), and its reverse proof produces a PSD factorization of \(M\) in dimension at most \(r\).

This completes the exact equivalence between PSD-rank feasibility and unrestricted CPTP divisibility of the stated rational entanglement-breaking \(\mathcal Q\). The absorbing-state argument works for arbitrary coherences and arbitrary Kraus decompositions of the witness root. The entanglement-breaking property is imposed only on the input, not on \(\mathcal T\).

## 6. Bit complexity, boundary instances and ETR membership

For fixed \(p\) the Hilbert dimension \(N+1=p+m+n+(p-1)r+1\) is polynomial in the source input size after preprocessing. A superoperator is a linear operator on a space of dimension \((N+1)^2\); the potentially dense rational description has \((N+1)^4\) scalar entries, still polynomial. The only scalar coefficients in (4) are \(0,1,M_{ik}\); scaled by the explicit rational \(R^p\), and completed by trace deficits in (22), all entries are rational with polynomial bit length. No actual unknown PSD factors, normalized matrices, or square roots of them are required to build the instance. Every operation to output (21)–(22) is polynomial time in the ordinary rational-input bit model. For trivial source cases, the gadget with \(M=(1)\), \(r=1\) is fixed yes; the gadget \(M=I_2,r=1\) is fixed no since dimension-one PSD factors are nonnegative scalars and their products have ordinary rank at most one. Both have (5), and their absorbing lifts both meet (1). Thus preprocessing preserves many-one reductions even to the promised classes. If \(r=0\) was allowed it is handled before building the gadget.

For membership in \(\exists\mathbb R\), quantify the real and imaginary entries of an unknown superoperator. Its Choi matrix is a specified linear rearrangement of its entries. Impose positive semidefiniteness by another existential Hermitian Gram factorization:
\[
 J_{\mathcal T}=LL^*,\qquad L\in\mathbb C^{d^2\times d^2},
\]
which is equivalent to Choi positivity by the finite-dimensional PSD spectral theorem (a singular Choi matrix just gives a singular Gram factor). Splitting real and imaginary components yields polynomial equations with rational coefficients. Trace preservation is a linear partial-trace condition; for CPTNI use an additional Gram variable for the PSD partial-trace deficit. For CP there is no trace constraint. Encode the composition power equality by repeated matrix multiplications on the \(d^2\times d^2\) superoperator (multiplication agrees with composition). For fixed \(p\) this is a polynomial-size existential system; for binary-encoded \(p\) repeated squaring and multiplication according to bits uses \(O(\log p)\) intermediate matrices, so all constraints remain polynomial in the input bit length. Fixed \(p=2\) already proves hardness of the variable-order problem. This establishes the \(\exists\mathbb R\)-complete claims in Theorem 1.

We emphasize that this is an ordinary rational-input exact decision problem. It does not identify any pragmatic approximation threshold, compute a generator logarithm, or assert a hardness result about continuous-time CP-divisibility (which is a different question about inhomogeneous intermediate propagators). Nor do we claim all feasible arbitrary channels admit rational roots.

## 7. Source comparison and priority

Bausch–Cubitt [1], Theorem 2 physical p4 states NP-completeness of existence of a CPTP square root of a given CPTP map. Its Definition 15 physical p10 explicitly asks for such existence at rational-input map \(B\), with no promise that the unknown map has rational entries or that its roots form a given finite list. Definition 16 is instead a distinct finite-family root test. Their proof in Lemma 21 physical pp11–12 declares a matrix root a polynomial-sized witness on the grounds it can be squared and tested; that argument does not provide a general finite bit encoding of a real root. Lemma 33 subsequently uses unrestricted containment in NP to restrict to a nondegenerate/non-derogatory finite-root case. The preceding reductions and established NP-hardness are prior and not contested. Our result independently supplies \(\exists\mathbb R\)-hardness on highly singular rational input and membership by real polynomial constraints. Since \(\mathrm{NP}\subseteq\exists\mathbb R\), this exact unrestricted language belongs to NP iff \(\mathrm{NP}=\exists\mathbb R\); we do not assert that equality false or prove an unconditional separation. The finite-list and non-derogatory prior scopes remain separate. Crucially, the new reduction depends on **complex** PSD rank completeness [2], not merely prior real-symmetric PSD rank or prior stochastic-to-quantum reduction. The argument handles arbitrary coherent roots using the kernel filtration, not a claim that a classical channel's root is itself classical.

The classical companion manuscript, *Nonnegative and stochastic matrix root existence is complete for the existential theory of the reals in every fixed root order*, frozen 22542 bytes, SHA-256 \(\texttt{9f5c2ee9cb26ca3c7dc51e65b41b26181493d49a10a88770e79bfbe9b9ec6510}\), established the analogous classical result via nonnegative rank and a DAG path-length obstruction. The present quantum companion adapts the same level construction but its reverse argument is new and genuinely operator-valued; unlike that classical theorem, it cannot infer a classical factorization from a quantum root. We do not count the two as two separate original open questions beyond the three distinct map types of [1].

Direct prior screening of arXiv and related literature exact1411.7380 (including Bausch–Cubitt original) and terms combining quantum channel or CPTP root/divisibility, existential theory of reals and PSD rank returned the original NP-hardness article and unrelated PSD-rank or Markovian channel divisibility. Direct WRS catalog (12,447 works) exact1411.7380 returned zero (classical companion gate); direct supplement 'quantum channel root existential theory reals', 'CPTP divisibility PSD rank' both returned zero, broad 'quantum channel divisibility' returned five unrelated records about compatibility, spectral or continuous-time Markovian tests. Direct EvidencePress release catalog, queried for channel divisibility and Bausch, returned no match; indexed independent-catalog queries no matching result, prior Hexagon direct HTTP403 limitation not circumvented. The user's research repository exact source ID returned zero at the earlier classical gate. Priority checks are provisional, not an exhaustive proof of absence. The exact original proof passed two independent internal mathematical audits: the Director's direct mathematical review and the Taranenko3 audit (5,663 bytes, SHA-256 `8b15f08fc884e4eb7b7be2d94d34865865e5fb6aede589a724d27d44b6fb3f59`). The review covered the unrestricted coherent reverse, kernel filtration, complete-positive absorbing lift, and polynomial-bit ETR membership. No human expert acceptance, external peer review or formal verification is claimed. This revision changes status text only; mathematical content and bibliography are unchanged.

[1] J. Bausch and T. Cubitt, *The Complexity of Divisibility*, Linear Algebra Appl. 504 (2016),64–107, DOI10.1016/j.laa.2016.03.041, https://arxiv.org/pdf/1411.7380v2, especially Theorem 2, §2.3 Definitions 15,16, Lemma 21, Lemma 33.

[2] Y. Shitov, *Further \(\exists\mathbb R\)-Complete Problems with PSD Matrix Factorizations*, Foundations of Computational Mathematics 24 (2024),1225–1248, published online 22 June 2023, DOI10.1007/s10208-023-09610-1, https://link.springer.com/article/10.1007/s10208-023-09610-1 . Published abstract directly confirms Hermitian (complex) PSD rank definition and \(\exists\mathbb R\)-completeness; theorem number 3.4 corroborated by [3].

[3] M. Schaefer, J. Cardinal, T. Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, https://arxiv.org/pdf/2407.18006 , A22 physical pp45–46. Complex and real PSD rank completeness distinguished explicitly.

Classical Kraus/Choi characterization, trace-defect channels, PSD congruence normalization and finite-dimensional matrix algebra are standard ingredients, not claimed novel.

**End of research note.**
