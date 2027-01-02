# One-copy-undistillable Pauli channels become entanglement breaking after logarithmically many heterogeneous factors

**Status:** complete mathematical proof and independent audits; companion to the published tensor-Pauli PPT hierarchy. Current scoped prior screening complete. The class here includes explicit NPT states but no assertion is made about general NPT or bound entanglement.

## Abstract

Let \(d=2^n\) and consider arbitrary memoryless \(n\)-qubit Pauli channels, all in a common tensor-Pauli frame. We replace PPT in the exact isotropic-flat convolution hierarchy of [H27] by a strictly weaker finite family of linear inequalities: all logical qubit channels obtained by compressing a Pauli map between stabilizer syndrome blocks are PPT. In particular the theorem applies to every Pauli channel whose Choi state is one-copy undistillable, equivalently whose partial transpose is nonnegative on Schmidt-rank-at-most-two vectors. Any heterogeneous chain of \(k\le n\) such channels is a convex mixture of uniform error laws on affine \(k\)-dimensional isotropic subspaces, with Choi Schmidt number at most \(2^{n-k}\). After \(n=\log_2d\) factors the channel is entanglement breaking with an explicit stabilizer-basis decomposition. The enlarged class strictly contains the PPT Pauli maps whenever \(n\ge2\): normalized NPT Werner states throughout the familiar one-copy-undistillable parameter interval give examples. The result is an exact finite index for this covariance class, not an assertion that the input NPT states have zero distillable entanglement.

## 1. Setup and the enlarged linear polytope

Use the notation of [H27]. In particular \(V=\mathbb F_2^{2n}\), with its nondegenerate alternating form \([v,w]\), is the Pauli label group; the Hermitian Pauli representatives \(P_v\) square to identity and commute or anticommute according to \([v,w]\). The channel corresponding to a probability law \(p\) on \(V\) is
\[
                      \Phi_p(X)=\sum_{v\in V}p_vP_vXP_v.                  \tag{1}
\]
Composition corresponds exactly to convolution on \(V\). For an isotropic subspace \(L\) of dimension \(r\), let \(u_{c+L}\) denote the uniform distribution on the affine coset \(c+L\). Put
\[
 \mathsf S_r=\operatorname{conv}\{u_{c+L}:L\text{ isotropic},\
                                   \dim L=r,\ c\in V\}.                   \tag{2}
\]
This is the hierarchy of [H27]. Its final polytope \(\mathsf S_n\) consists of convex mixtures of stabilizer-basis measure-and-prepare Pauli channels, and laws in \(\mathsf S_r\) admit Kraus representations of maximum individual rank \(2^{n-r}\).

For a law \(p\), write \(p(A)=\sum_{v\in A}p_v\). Define the compact convex polytope
\[
 \mathsf C_n=\left\{p\ge0,\ \sum p=1:\quad
          2p(c+L)\le p(c+L^\perp)\quad
          \text{for all }c\in V,\ L\text{ isotropic},\ \dim L=n-1\right\}. \tag{3}
\]
It is invariant under translations of \(V\), and under symplectic coordinate changes. Since these inequalities are linear, mixing translations of any member with any probability preserves membership. Thus \(q*p\in\mathsf C_n\) for every \(p\in\mathsf C_n\) and every probability \(q\), although this ideal property alone does not imply entanglement breaking.

**Theorem 1.** For \(0\le r<n\),
\[
                         \mathsf C_n*\mathsf S_r\subseteq\mathsf S_{r+1}.
                                                                            \tag{4}
\]
Consequently a heterogeneous chain of \(k\le n\) channels (1) with each \(p_i\in\mathsf C_n\) has a probability law in \(\mathsf S_k\), and its Choi Schmidt number is at most \(2^{n-k}\). Every such chain with at least \(n\) factors is entanglement breaking (further arbitrary Pauli factors preserve the stabilizer-output description). The estimate does not require the factors themselves to be PPT.

### Proof of Theorem 1

First (3) implies the same inequality for every isotropic \(L\) of dimension \(r<n\), not only dimension \(n-1\):
\[
                          2p(c+L)\le p(c+L^\perp).                         \tag{5}
\]
Indeed \(L\) extends to an isotropic subspace \(R\) of dimension \(n-1\). To see existence, the ordinary symplectic quotient \(L^\perp/L\) has dimension \(2(n-r)\) and a Lagrangian of dimension \(n-r\); lift a subspace of that Lagrangian of dimension \(n-1-r\). Then \(L\subseteq R\subseteq R^\perp\subseteq L^\perp\). Thus
\[
 2p(c+L)\le 2p(c+R)\le p(c+R^\perp)\le p(c+L^\perp),
\]
by nonnegativity and (3).

Fix \(p\in\mathsf C_n\) and one isotropic \(r\)-space \(L\). In \(q=p*u_L\), each \(L\)-coset has the same total weight as under \(p\), but the weight is spread uniformly within it:
\[
                         q(c)=p(c+L)/|L|.                                 \tag{6}
\]
Condition on any affine \(L^\perp\)-coset \(C=c_0+L^\perp\) of nonzero total mass. The conditional law of its disjoint \(L\)-cosets has entries \(p(c+L)/p(C)\), all at most \(1/2\) by (5). Every probability vector with entries at most \(1/2\) is a convex combination of equal-weight laws on pairs of distinct labels: the scaled polytope \(\{x\in[0,1]^s:\sum_i x_i=2\}\) has only zero-one vertices, since two fractional coordinates allow opposite small perturbations and one alone cannot sum to an integer. If a selected pair of cosets is \(a+L,b+L\subset C\), then \(a+b\in L^\perp\setminus L\); their union is exactly the affine isotropic flat \(a+(L+\mathbb F_2(a+b))\) of dimension \(r+1\). The law in (6) associated with the pair is uniform on that union. Mixing the conditional decompositions using the class masses \(p(C)\) proves \(p*u_L\in\mathsf S_{r+1}\). Translation and linearity give (4).

The identity channel is \(\delta_0\in\mathsf S_0\), so (4) iterates for heterogeneous sequences. For an isotropic \(L\) of dimension \(k\), the Pauli averaging channel with law \(u_L\) projects any input operator onto its block diagonal relative to the joint stabilizer eigenspaces \(\mathcal H_s\). Indeed the conjugations by the commuting Pauli generators multiply each off-diagonal block \(s,t\) by all characters of the sign difference, whose average is zero unless \(s=t\). The projections onto \(\mathcal H_s\) have rank \(d/2^k\); the shifted law \(u_{c+L}\) has Kraus operators \(P_cE_s\) of that rank. Convex mixtures keep the same Kraus rank bound. Vectorization yields the asserted Schmidt-number bound. At \(k=n\) these Kraus operators have rank one, proving entanglement breaking and the stated stabilizer-basis decomposition. Convolution with any later Pauli law mixes translates of each Lagrangian coset, so preserves \(\mathsf S_n\). QED.

## 2. The exact operational meaning of the polytope

The linear conditions in (3) are equivalent to PPT for all logical qubit block maps, not just necessary tests.

Fix an isotropic \(L\) of dimension \(n-1\). Choose joint stabilizer projections \(E_s\) and isometries \(W_s:\mathbb C^2\to\mathcal H_s\) onto their two-dimensional ranges. As constructed explicitly in [H27, §3], one can choose them in a common logical Pauli frame: fix a symplectic basis of \(L^\perp/L\), choose a basis in the syndrome-zero block realizing its lifted Pauli generators, and transport this basis to each syndrome by a physical Pauli \(P_{q_s}\). Every physical Pauli \(P_v\) maps block \(s\) onto block \(s+\delta(v)\), with syndrome \(\delta(v)_j=[v,l_j]\) for a basis \(l_j\) of \(L\). When \(\delta(v)=t+s\), its restriction \(W_t^*P_vW_s\) is a logical Pauli up to a scalar phase, with label \(q_t+v+q_s+L\) in \(L^\perp/L\); otherwise it is zero. These statements follow directly from the Pauli commutator signs and nondegenerate quotient form.

For any \(p\), the compressed map
\[
                     \Phi^L_{t,s}(X)=W_t^*\Phi_p(W_s XW_s^*)W_t            \tag{7}
\]
is CP and its trace is \(b_{t,s}\operatorname{Tr}X\), where \(b_{t,s}=p(q_t+q_s+L^\perp)\). If this scalar is zero, the map is zero. Otherwise its normalization is a trace-preserving qubit Pauli channel with four Bell probabilities given by the conditional coset masses
\[
 \frac{p(q_t+q_s+w+L)}{p(q_t+q_s+L^\perp)},\qquad w+L\in L^\perp/L.         \tag{8}
\]
This derives the exact relation even for logical frames chosen via isometries that are not real. In dimension two, the partial transpose of a Bell-diagonal density with Bell probabilities \(a_j\) has eigenvalues \(1/2-a_j\), up to a permutation: each Bell projector partial transpose is unitarily equivalent to SWAP/2, and in the same Bell basis its negative eigenvalue occurs at a unique label, as expressed by the signed Pauli formula in [H27, (19)]. Therefore a qubit Pauli channel is PPT if and only if its largest Bell probability is at most \(1/2\). As \(s,t\) vary, all syndrome classes occur (take \(s=0\) and use that the syndrome map is onto). The four quotient labels enumerate precisely all \(L\)-cosets of each class. Consequently the condition that all (7) are PPT is exactly (3).

This proves in particular that every PPT Pauli channel lies in \(\mathsf C_n\), since local pre/post compositions with CP maps preserve the property of being both CP and coCP. We next show the more substantial inclusion from one-copy undistillability.

## 3. Every one-copy-undistillable Pauli channel belongs to the polytope

For a bipartite density \(\rho\), call its partial transpose two-block-positive if
\[
             \langle\psi,\rho^\Gamma\psi\rangle\ge0
        \quad\text{whenever }\operatorname{SR}(\psi)\le2.                  \tag{9}
\]
Here Schmidt rank is the matrix rank of the corresponding vectorized coefficient matrix. This is the standard one-copy-undistillability criterion (equivalently, no local projection onto a \(2\otimes2\) system gives an NPT state). We will use only (9), not any assertion about many-copy undistillability.

Let \(\rho=J_d(\Phi_p)\) be the normalized Choi density with the reference factor first and the output factor second. For the encoded block map (7), whose input/output both have dimension two, the normalized-dimension convention gives
\[
 J_2(\Phi^L_{t,s})=\frac d2
      (W_s^{T}\otimes W_t^*)\rho
      (\overline W_s\otimes W_t).                                        \tag{10}
\]
This formula is valid for the unnormalized trace-decreasing map (7); the trace of its right-hand side is \(b_{t,s}\). To check the prefactor and basis conjugation directly, expand \(J_d=d^{-1}\sum_{i,j}|i\rangle\langle j|\otimes\Phi_p(|i\rangle\langle j|)\). The \(x,y\) entry of \(W_s^T|i\rangle\langle j|\overline W_s\) is \((W_s)_{i,x}\overline{(W_s)_{j,y}}\); summing these entries reconstructs \(W_s|x\rangle\langle y|W_s^*\) inside \(\Phi_p\). The output compression is exactly \(W_t^*\cdot W_t\), and the remaining normalization is \(1/2\), proving (10).

Transpose the output factor:
\[
 J_2(\Phi^L_{t,s})^\Gamma=\frac d2
       (W_s^{T}\otimes W_t^{T})\rho^\Gamma
       (\overline W_s\otimes\overline W_t).                                \tag{11}
\]
For every vector \(\phi\in\mathbb C^2\otimes\mathbb C^2\), the locally isometric image \((\overline W_s\otimes\overline W_t)\phi\) has Schmidt rank at most two. Hence (9) implies (11) is positive semidefinite, because its quadratic form is nonnegative on every \(\phi\). Thus every compressed logical qubit map (7) is PPT. By §2, \(p\in\mathsf C_n\), and Theorem 1 gives:

**Corollary 2.** If \(n\ge1\) and each of \(k\) tensor-Pauli channels on \(d=2^n\) has a one-copy-undistillable Choi state, then their heterogeneous composition has Choi Schmidt number at most \(2^{\max(n-k,0)}\), is a convex mixture of isotropic \(k\)-flat dephasings for \(k\le n\), and is entanglement breaking for \(k\ge n\). This is true even if every factor is NPT, and requires no many-copy undistillability assumption.

The corollary does not convert a state result about one-copy-undistillability into a statement about LOCC distillation of arbitrary resource states. It is specifically a statement about compositions of channels with Pauli covariance and their Choi matrices.

## 4. Explicit non-PPT members: the standard Werner family

For every \(d=2^n\), let \(F\) be SWAP on \(\mathbb C^d\otimes\mathbb C^d\), and let \(\Omega=|\Omega_d\rangle\langle\Omega_d|\) be the normalized maximally entangled projector. Consider the trace-one Werner density
\[
                 \rho_t=\frac{1+t}{d^2}I-\frac t d F,\qquad t\ge0.        \tag{12}
\]
Since \(\operatorname{Tr}F=d\) and \(\operatorname{Tr}_2F=I\), its trace is one and its marginal is exactly \(I/d\). The eigenvalues of \(F\) are \(\pm1\); thus (12) is positive precisely for \(t\le1/(d-1)\) (the minimum comes from eigenvalue \(+1\)). It is Bell diagonal in the \(n\)-qubit Pauli Bell basis: \(F|\Omega_v\rangle=e_v|\Omega_v\rangle\) with the transpose sign \(e_v\in\{\pm1\}\), so its Bell probabilities
\[
                            p_t(v)=\frac{1+t}{d^2}-\frac t d e_v           \tag{13}
\]
are the Pauli law of a genuine CPTP channel. They sum to one and give exactly (12) as its normalized Choi density.

Partial transpose gives
\[
                     \rho_t^\Gamma=\frac{1+t}{d^2}I-t\Omega.             \tag{14}
\]
This is NPT exactly when \(t>1/(d^2-1)\). For a unit vector of Schmidt rank at most two, one has
\[
                         |\langle\Omega_d|\psi\rangle|^2\le 2/d.          \tag{15}
\]
Indeed writing \(\psi\) as a vectorization of a rank-two matrix \(A\) with Hilbert–Schmidt norm one, the overlap is \(\operatorname{Tr}A/\sqrt d\), whose absolute value is at most \(\|A\|_1/\sqrt d\le\sqrt{2/d}\). Equality is attained by the normalized diagonal matrix with two equal nonzero entries. Therefore (14) obeys (9) exactly when
\[
                    \frac{1+t}{d^2}-\frac{2t}{d}\ge0
                    \quad\Longleftrightarrow\quad t\le\frac1{2d-1}.       \tag{16}
\]
For every \(n\ge2\), the interval
\[
                           \frac1{d^2-1}<t\le\frac1{2d-1}                 \tag{17}
\]
is nonempty, lies inside the positivity range, and consists entirely of NPT one-copy-undistillable Choi states. Equations (10)–(11) prove that their Pauli laws belong to \(\mathsf C_n\). Thus \(\mathsf C_n\) strictly contains the PPT Pauli class at every \(n\ge2\), including points of strict positivity of the Choi state. For \(n=1\) one-copy undistillability and PPT coincide and so does the qubit compression class.

This is the usual Werner family and usual one-copy-undistillability calculation; there is no priority claim for (12)–(17) themselves. Their use here demonstrates that the stabilizer-compression hypothesis genuinely extends the previously proved PPT hierarchy, rather than merely rephrasing it. Nothing here decides whether a Werner state in (17) is undistillable on all tensor powers.

## References and scope

[H27] *A logarithmic entanglement-breaking index and exact isotropic-flat hierarchy for heterogeneous tensor-Pauli PPT channels*, January 2 2027, immutable repository proof https://github.com/blakestone-x/math/blob/838c640362ae34346015d73d03dd8e3d634675b1/Quantum-Information/Park-MullerHermes-TensorPauliPPTChannels-LogarithmicEntanglementBreakingIndex-ExactSchmidtNumberHalving-20270102/proof.md (proof blob 302f05af389eb683618f840c61476a4917941dda). We use its independently audited logical Pauli and stabilizer block algebra, and restate the short probability proof to make the generalization transparent.

- A. Müller-Hermes, *Decomposable Pauli diagonal maps and tensor squares of qubit maps*, arXiv:2006.14543v1, Theorem 6.3 (ququart PPT-square result), https://arxiv.org/pdf/2006.14543#page=25.
- S.-J. Park, *Every PPT channel has finite entanglement breaking index*, arXiv:2608.13551v2, Question 4.3 and Definition 5.2, https://arxiv.org/html/2608.13551v2. For general later bounds and negative universal fixed-power results, see [H27]; no claim here about unrestricted PPT chains or unrestricted 1-undistillable chains.
- Standard Werner states and one-copy-undistillability criterion: R. F. Werner, *Quantum states with Einstein-Podolsky-Rosen correlations admitting a hidden-variable model*, Phys. Rev. A 40, 4277 (1989), DOI 10.1103/PhysRevA.40.4277; W. Dür, J. I. Cirac, M. Lewenstein, D. Bruß, *Distillability and partial transposition in bipartite systems*, Phys. Rev. A 61, 062313 (2000), https://arxiv.org/abs/quant-ph/9910022, and D. P. DiVincenzo, P. W. Shor, J. A. Smolin, B. M. Terhal, A. V. Thapliyal, *Evidence for bound entangled states with negative partial transpose*, Phys. Rev. A 61, 062312 (2000), https://arxiv.org/abs/quant-ph/9910026. The direct two-block-positive calculation is provided above to avoid importing any unproved many-copy claims.



## 5. Heredity under compression and equivalence to all compressed singlet caps

The polytope (3) has a stronger exact property than the half-cap (5).

**Proposition 3.** Let \(p\) be a probability on \(V=\mathbb F_2^{2n}\). The following are equivalent:
(i) \(p\in\mathsf C_n\);
(ii) for every isotropic \(L\) of dimension \(r<n\) and every \(c\in V\),
\[
                 2^{n-r}\,p(c+L)\le p(c+L^\perp).                         \tag{18}
\]
Moreover if \(p\in\mathsf C_n\), then the normalized logical Pauli law in every nonzero stabilizer-syndrome compression to \(n-r\) logical qubits belongs to \(\mathsf C_{n-r}\), not merely the full probability simplex.

To prove heredity, fix \(L\) of dimension \(r<n\) and a syndrome class \(C=c_0+L^\perp\) with mass \(b=p(C)>0\). Its logical law on the symplectic quotient \(W=L^\perp/L\) is \(\widetilde p(w+L)=p(c_0+w+L)/b\); this is exactly the general-dimensional form of (8), by the parent [H27, §3]. Let \(U\subset W\) be isotropic of dimension \(n-r-1\). Its full inverse image \(R\subset L^\perp\) contains \(L\), has dimension \(n-1\), and is isotropic in \(V\): pairing of its elements is the quotient pairing, which vanishes on \(U\). Furthermore \(R^\perp\subset L^\perp\) and its image in the quotient is \(U^\perp\), again by the definition of the induced pairing. For an arbitrary quotient label \(\bar w=w+L\),
\[
 \widetilde p(\bar w+U)=\frac{p(c_0+w+R)}{b},\qquad
 \widetilde p(\bar w+U^\perp)=\frac{p(c_0+w+R^\perp)}{b}.
\]
The defining inequality (3) for \(R,c_0+w\) yields the defining inequality of \(\mathsf C_{n-r}\) for \(U,\bar w\). This proves heredity, including every syndrome and zero-mass exclusion.

Next suppose \(s\ge1\), \(D=2^s\), \(N=D^2\), and \(q\in\mathsf C_s\). We show that every entry of \(q\) is at most \(1/D\). Fix \(z\in\mathbb F_2^{2s}\), and average
\[
                  2q(z+R)\le q(z+R^\perp)
\]
over all isotropic \((s-1)\)-dimensional linear spaces \(R\), with the uniform finite average. Put \(m=|R|=D/2\); then \(|R^\perp|=N/m=2D\). For any fixed nonzero label \(v\), the fraction of the spaces \(R\) containing \(v\) is \((m-1)/(N-1)\): all nonzero labels are equivalent under symplectic coordinate changes (extend each to a symplectic basis), and summing the incidence counts over the nonzero labels gives \(m-1\) for each space. The same argument for \(R^\perp\) gives fraction \((2D-1)/(N-1)\). These counts are also valid for \(s=1\), when \(R=\{0\}\). Therefore the averaged inequality is
\[
 2\left[q_z+\frac{m-1}{N-1}(1-q_z)\right]
 \le q_z+\frac{2D-1}{N-1}(1-q_z).
\]
Rearranging and using \(m=D/2\),
\[
 q_z\le\frac{D+1}{D^2-1}(1-q_z)=\frac{1-q_z}{D-1},
 \qquad\text{hence }q_z\le1/D.                                              \tag{19}
\]
Apply (19) to the hereditary logical law \(\widetilde p\) with \(s=n-r\); the individual conditional probability of the coset \(c+L\) is \(p(c+L)/p(c+L^\perp)\), so (18) follows for nonzero denominator. If the denominator vanishes, its numerator also vanishes since \(L\subset L^\perp\), so (18) still holds. Conversely, specializing (18) to \(r=n-1\) gives (3) immediately. QED.

Thus requiring only the two-dimensional stabilizer block tests forces the exact reciprocal-logical-dimension singlet-fraction cap in *every* stabilizer block, just as PPT would. It does not assert that the higher-dimensional blocks are PPT; the hereditary property says they remain in the larger finite polytope.


## Final verification receipt

Both discovery and prior-art lanes independently reconstructed the full 16,384-byte mathematical core, including exact conditional Pauli coset theorem, normalized Choi compression factor d/2 and transpose with conjugate local embeddings, rank-two criterion, and explicit Werner thresholds, reporting HARD. Both independently reconstructed the 19,834-byte integrated hereditary-cap delta: inverse-image dimension and orthogonal quotient, exact averaging incidence fractions, singleton bound and converse (including zero denominators and the one-logical-qubit case), reporting HARD. The director independently reconstructed the complete integrated 21,870-byte draft, including subgroup inclusion, logical conditional law, Choi compression normalization and conjugation, Werner thresholds, hereditary quotient and averaged incidence fractions, and reported HARD. Parent proof [H27] is pinned to verified immutable main 838c640362ae34346015d73d03dd8e3d634675b1. The 15:35 UTC January 2 independent dual native source searches (AIRR 5,398 records; WRS 14,045 fallback snapshot, live WRS transient 403) covered one-copy-undistillable/Pauli/composition/EB and NPT/Schmidt-rank-two/convolution/stabilizer compression aliases. No matching all-n theorem was found; closest AIRR two-qubit PPT Pauli geometry and qutrit SWITCH papers addressed different families, and no WRS joint match. Direct focused current searches likewise found no exact one-copy-undistillable Pauli chain or all-stabilizer logical-qubit compression hierarchy; the usual Werner one-copy threshold antecedent is expressly credited. Exact scope: common tensor-Pauli frame, heterogeneous chain, finite qubit compression polytope with hereditary reciprocal-dimension caps, all one-copy-undistillable Choi states included, strict NPT Werner members. No unrestricted NPT or many-copy undistillability assertion, no exact minimal chain length, and no square claim. Independent mathematical reconstruction is not external peer review or full Lean formalization.
