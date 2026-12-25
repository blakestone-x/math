# Pure-state equal antidistinguishability in every unrestricted finite-dimensional GPT and exact complex PSD rank of nonequality matrices

**Internally reviewed mathematical result, consolidated v3, 25 December 2026.** The explicit tensor proof (v1, 15,100 bytes; SHA-256 `6d24c004d24d78de197fd2fb4dada6dcaabe71951aa4699a9af93ab79c7c3b6d`) passed two independent internal mathematical audits (director and Predual2). The stronger GPT all-size pure-state theorem added in consolidated v2 (21,918 bytes; SHA-256 `1fa1bcdc18885545afb1eda27c72cbe7ed1c3e3ce4cc3f92ece679a1c5304b7d`) also passed separate independent delta mathematical audits by both reviewers. V3 changes review status only, preserving the mathematics and prior scope. No Lean formalization, external expert acceptance, peer review or definitive priority is claimed.

## 1. Statement and exact relationship to the literature

For \(n\ge2\) let
\[
 D_n=J_n-I_n,
 \qquad A_n=\frac{D_n}{n-1}.
 \tag{1}
\]
The complex positive semidefinite rank \(\operatorname{rank}_{\mathrm{psd},\mathbb C}(D_n)\) is the least \(d\) for which there are Hermitian positive semidefinite matrices \(P_i,Q_j\in\mathbb C^{d\times d}\) such that \(\operatorname{tr}(P_iQ_j)=(D_n)_{ij}\). Real positive semidefinite rank uses real symmetric matrices and is a different notion.

**Theorem 1.** For every integer \(n\ge2\),
\[
 \boxed{\operatorname{rank}_{\mathrm{psd},\mathbb C}(J_n-I_n)
 =\lceil\sqrt n\rceil.}
 \tag{2}
\]
Equivalently, the largest number of uniformly antidistinguishable states using one fixed measurement, with no shared randomness or auxiliary communication, in a complex dimension \(d\ge2\), is exactly \(d^2\). All \(2\le n\le d^2\) are attainable.

**Theorem 2 (stronger bounded dual realization).** For each \(d\ge2\) there exist \(d^2\) density matrices \(\rho_i\) and Hermitian operators \(T_j\) on \(\mathbb C^d\) such that
\[
 -I_d\preceq T_j\preceq I_d,\qquad
 \sum_{j=1}^{d^2} T_j=I_d,\qquad
 \operatorname{tr}(\rho_iT_j)=\delta_{ij}.
 \tag{3}
\]
In particular
\[
 M_j=\frac{I_d-T_j}{d^2-1}
 \tag{4}
\]
is a POVM attaining \(A_{d^2}\), and each scaled effect \((d^2-1)M_j\) has spectrum in \([0,2]\). The construction is explicit in roots of unity and the usual qubit tetrahedron.

This closes the even-dimension perfect-square gap in the cited line of work. The known real formula is
\(\operatorname{rank}_{\mathrm{psd},\mathbb R}(D_n)
=\min\{k:n\le k(k+1)/2\}\) (Fawzi et al. [3], Example 5.1), not a new result here.

**Precise prior credit.**

- T. Lee, Z. Wei and R. de Wolf, *Some upper and lower bounds on PSD-rank*, Mathematical Programming 162 (2017), 495–521, DOI [10.1007/s10107-016-1052-0](https://doi.org/10.1007/s10107-016-1052-0), [arXiv:1407.4308v1](https://arxiv.org/pdf/1407.4308v1), §6.1, prove the \(d^2\) construction when \(d\) is odd and the \(d^2-1\) construction when \(d\) is even (preprint Lemmas 37, 39 and Theorems 38, 40, published Lemmas 6, 7 and Theorems 12, 13). Their odd-dimensional trace-orthogonal Hermitian involution basis is used below. Both their odd-dimensional result and all non-perfect-square values following from their bounds are prior.
- T. Heinosaari and O. Kerppo, *Communication of partial ignorance with qubits*, J. Phys. A 52 (2019), 395301, DOI [10.1088/1751-8121/ab3ae4](https://doi.org/10.1088/1751-8121/ab3ae4), [arXiv:1903.04899v2](https://arxiv.org/pdf/1903.04899v2), §3 Proposition 1 proves the \(d^2\) upper bound, gives the construction when a SIC exists (Example 3), and Theorem 1 handles qubits. We reuse their tetrahedron example, with an explicit dual normalization.
- T. Heinosaari, O. Kerppo and L. Leppäjärvi, *Communication tasks in operational theories*, J. Phys. A 53 (2020), 435302, DOI [10.1088/1751-8121/abb5dc](https://doi.org/10.1088/1751-8121/abb5dc), [arXiv:2003.05264](https://arxiv.org/pdf/2003.05264), §5 Example 4, discusses exactly the odd versus even perfect-square gap, the known SIC cases, and the submatrix normalization principle. O. Kerppo's doctoral thesis *Quantum communication tasks* (2022), printed p46 (PDF p62), directly [states the unresolved general even-dimensional \(d^2\) case](https://www.utupub.fi/server/api/core/bitstreams/2edbf335-6e82-4a9a-b086-1d7d542ebda3/content#page=62). The gap concerns positive semidefinite factors with arbitrary ranks, not rank-one SIC measurements.

The new argument is a tensor-product closure for the contractive dual realization (3), and the observation that the credited odd-dimensional involution construction admits exactly this normalization while the credited qubit tetrahedron does too. Together these establish the unrestricted even-dimensional perfect-square case without a SIC existence hypothesis. This distinction also gives the operational normalization directly.


## 1A. Pure states and all sizes in every unrestricted GPT

The following independent geometric argument gives a stronger, more general realization than Theorem 1, while the explicit tensor construction in the subsequent sections remains useful for its closed formulas.

**Theorem 3.** Let \(K\) be a nonempty compact convex set of affine dimension \(D<\infty\). Allow all affine effects \(f:K\to[0,1]\), with any finite list summing identically to one as a measurement. For every integer \(n\ge2\), the table \(A_n\) is realizable if and only if \(n\le D+1\). Whenever it is realizable it can be realized by pure states (extreme points of \(K\)). Moreover its realization can be chosen in the form
\[
 e_i=(1-\lambda_i)/(n-1),\qquad
 |\lambda_i(x)|\le1,\quad \sum_i\lambda_i=1,\quad
 \lambda_i(x_j)=\delta_{ij}.
\]
Here the \(\lambda_i\) are real affine functions on \(K\).

**Proof.** For necessity, the space of restrictions to \(K\) of real affine functions on its affine hull has dimension \(D+1\). Evaluation at any \(n\) points is a linear map from that space into \(\mathbb R^n\), so any table of affine measurement effects has rank at most \(D+1\). But \(A_n\) has eigenvalues \(1\) and \(-1/(n-1)\), hence rank \(n\).

For sufficiency choose a surjective affine map \(P:\operatorname{aff}(K)\to\mathbb R^{n-1}\). The image of \(K\) is compact and has affine dimension \(n-1\). Maximize
\[
 \left|\det\big[(1,Px_1)^\top,\ldots,(1,Px_n)^\top\big]\right|
 \quad\text{over }(x_1,\ldots,x_n)\in K^n.
\]
A maximizer exists by compactness and the maximum is positive by full affine dimension. Let \(\lambda_i(x)\) be the barycentric coordinate of \(Px\) corresponding to \(Px_i\). By the determinant replacement formula, replacing \(x_i\) by any \(x\in K\) multiplies the signed determinant by \(\lambda_i(x)\). Maximality therefore gives \(|\lambda_i(x)|\le1\) everywhere. The other coordinate identities follow from the barycentric expansion.

To obtain pure states, for each \(i\) in turn take an extreme point of the nonempty compact exposed face \(\{x\in K:\lambda_i(x)=1\}\), with the coordinates computed at the current maximizing tuple. An extreme point of this face is an extreme point of \(K\). Replacing \(x_i\) by it preserves the positive absolute maximal determinant, because the replacement factor equals one. Previously chosen points are unchanged. After \(n\) replacements the resulting tuple is still maximizing and all its points are extreme. Recompute its barycentric coordinates; they satisfy all the same bounds and identities. The effects \(e_i\) are nonnegative, sum to one, and hence individually take values at most one. Their evaluations are exactly \(A_n\). This proves the theorem, including the case \(D=0\) in which no \(n\ge2\) is possible.

For complex quantum states on \(\mathbb C^d\), \(K\) is the compact convex set of density matrices, whose affine dimension is \(d^2-1\); it is full-dimensional in the trace-one Hermitian affine space because \(I/d\) is relatively interior. Every real affine function on this hyperplane has a unique real linear extension to the real vector space of Hermitian matrices, and consequently is \(\operatorname{tr}(T\rho)\) for a Hermitian matrix \(T\). Indeed the trace-one hyperplane spans that vector space, and its constant affine component is represented by a multiple of the identity. Its absolute value is bounded by one on \(K\) if and only if \(-I\preceq T\preceq I\) (test every eigenvector projector). The sum of the \(T_i\) is \(I\) by uniqueness. The extreme points of \(K\) are the rank-one projectors, by spectral decomposition and positivity. Thus Theorem 3 strengthens Theorem 2 to **pure** states, and gives pure-state realizations for *every* \(2\le n\le d^2\), without submatrix renormalization or a SIC hypothesis. take \(P_i=\rho_i\) and \(Q_j=I-T_j\) to factor \(D_n\). The ordinary rank bound remains as in §5. The identical argument for real symmetric densities, whose affine dimension is \(d(d+1)/2-1\), yields pure real state realizations and rederives the credited exact real formula. Effects need not have rank one.

**Exact source and prior scope.** Manna and Anandamay Das Bhowmik, *Antidistinguishability of states in General Probabilistic Theories*, [arXiv:2609.17498v1](https://arxiv.org/pdf/2609.17498v1), §II.1 distinguishes unrestricted (dual) effects from restricted effects and identifies pure states as extreme points. Definition 5 specifies equal antidistinguishability in exactly the uniform exclusion sense; Theorem 1 proves the necessary dimension bound, and §VII discusses this bound. Theorem 3 provides its unrestricted-effect converse, simultaneously for all smaller sizes and pure states. It does not assert sufficiency with restricted effects. The geometric maximum-volume-simplex argument itself is classical: see M. Lassak, *Simplices of maximum volume contained in the unit ball of a normed space*, DOI [10.5486/PMD.2010.4581](https://doi.org/10.5486/PMD.2010.4581), Lemma 3; also D. V. Feldman, *Elementary equivalence of convex bodies in affine and projective languages*, [arXiv:2607.25064v2](https://arxiv.org/pdf/2607.25064v2), the criterion for locally volume-maximal simplices via bounded absolute barycentric coordinates. No novelty of that geometric criterion is claimed; its short determinant proof is included for self-containment. The proposed additional result is its application to exact operational tables and the pure-state all-size converse.

Direct World Research State searches for exact arXiv:2609.17498 identify He WRS-P000309-v1 (30 November 2026, DOI [10.5281/zenodo.24666568](https://doi.org/10.5281/zenodo.24666568)), on random exclusion decoding; inspected text does not contain the general affine-dimension converse or maximal simplex construction of Theorem 3. Searches for “Manna Bhowmik antidistinguishability”, “equal antidistinguishable affine dimension”, “maximum volume simplex antidistinguishability”, and “Auerbach simplex quantum states” returned zero; “pure uniformly antidistinguishable states” returned one unrelated nonlocality Schmidt-threshold work. These checks are provisional and do not establish external priority.


## 2. Tensor-product closure

More generally, say that a list of \(m\ge2\) labels has a contractive dual realization on a complex Hilbert space \(H\) if it has densities \(\rho_i\) and Hermitian contractions \(T_i\) with the three properties of (3), where the number of labels can be any \(m\) rather than \((\dim H)^2\). Let another list of \(n\ge2\) labels have such a realization \(\sigma_j,S_j\) on \(K\). Define product-index objects
\[
 \widetilde\rho_{(i,j)}=\rho_i\otimes\sigma_j,\qquad
 \widetilde T_{(k,\ell)}=T_k\otimes S_\ell.
 \tag{5}
\]
They are Hermitian contractions because the eigenvalues of a tensor product of Hermitian matrices are all pairwise products of their eigenvalues, hence lie in \([-1,1]\). The product states are PSD trace one. Moreover
\[
 \sum_{k,\ell}\widetilde T_{(k,\ell)}
   =\left(\sum_kT_k\right)\otimes\left(\sum_\ell S_\ell\right)
   =I_H\otimes I_K,
\]
and by the tensor trace identity
\[
 \operatorname{tr}(\widetilde\rho_{(i,j)}\widetilde T_{(k,\ell)})
   =\delta_{ik}\delta_{j\ell}
   =\delta_{(i,j),(k,\ell)}.
 \tag{6}
\]
Thus the property is closed under tensor products, multiplying simultaneously the number of labels and Hilbert dimension.

For an equivalent formulation directly in terms of scaled effects, put \(X_i=I_H-T_i\), \(Y_j=I_K-S_j\). They satisfy \(0\preceq X_i\preceq2I_H\), \(0\preceq Y_j\preceq2I_K\); their sums are \((m-1)I_H\), \((n-1)I_K\); and the state expectations are \(1-\delta\). The tensor construction produces the scaled effect
\[
 Z_{ij}=I_{H\otimes K}-T_i\otimes S_j
       =X_i\otimes I_K+I_H\otimes Y_j-X_i\otimes Y_j .
 \tag{7}
\]
It again lies in \([0,2I]\) because for eigenvalues \(x,y\in[0,2]\), \(x+y-xy=1-(1-x)(1-y)\in[0,2]\). Its sum is \((mn-1)I_{H\otimes K}\). On product states it has expectation one whenever at least one of the two labels differs, and zero precisely when both agree. This implements nonequality of tuples, not the ordinary Kronecker product of the nonequality probability matrices. The preservation of the operator interval is what makes the induction possible.

## 3. Odd dimensions: a contractive normalization of the known involutions

Let \(d\ge3\) be odd, with indices \(a,b,j\in\mathbb Z/d\mathbb Z\), and set \(\omega=e^{2\pi i/d}\). Define \(d^2\) linear operators \(G_{a,b}\) on the standard basis by
\[
 G_{a,b} e_j=\omega^{b(j-a)}e_{2a-j}.
 \tag{8}
\]
This is one explicit Fourier/reflection form of the odd-dimensional Hermitian involution basis of Lee–Wei–de Wolf §6.1 (equivalent phase conventions are immaterial).

Each \(G_{a,b}\) maps an orthonormal basis to a permuted basis with unit phases. Its square is the identity because the two phases are \(\omega^{b(j-a)}\) and \(\omega^{-b(j-a)}\). Thus it is a Hermitian involution (unitary with inverse itself). The unique fixed basis index of \(j\mapsto2a-j\) is \(j=a\) since \(d\) is odd, where the phase is one. Hence
\[
 \operatorname{tr}G_{a,b}=1.
 \tag{9}
\]
In particular its spectrum consists of \((d+1)/2\) copies of \(+1\) and \((d-1)/2\) copies of \(-1\).

For \(a\ne c\) the composition of these reflections shifts basis indices by \(2(a-c)\ne0\bmod d\), so its trace is zero. For \(a=c\) the composition is diagonal with phases \(\omega^{(e-b)(j-a)}\) for \(G_{a,b}G_{a,e}\), whose sum is \(d\) if \(b=e\) and zero otherwise. Therefore
\[
 \operatorname{tr}(G_{a,b}G_{c,e})=d\,\delta_{ac}\delta_{be}.
 \tag{10}
\]
Also
\[
 \sum_{a,b}G_{a,b}=d I_d.
 \tag{11}
\]
Indeed on \(e_j\), summing over \(b\) cancels every term with \(a\ne j\), while \(a=j\) contributes \(d e_j\). This proof applies to composite odd \(d\), not merely prime fields.

Define
\[
 \rho_{a,b}=\frac{I_d-G_{a,b}}{d-1},
 \qquad
 T_{a,b}=\frac1d I_d-\frac{d-1}{d}G_{a,b}.
 \tag{12}
\]
The first is PSD and trace one, since (9) gives numerator trace \(d-1\). The second is Hermitian, with eigenvalues \(1\) on the negative eigenspace of \(G_{a,b}\) and \((2-d)/d\) on the positive eigenspace. These lie in \([-1,1]\). There is no claim that \(T\) itself is positive semidefinite.

Summing the second equation in (12), using (11), gives \(d I_d-(d-1)I_d=I_d\). For any labels \(i,j\), using (9)–(10),
\[
 \begin{split}
 \operatorname{tr}(\rho_iT_j)
  &=\frac1d-\frac1d\,\operatorname{tr}[(I-G_i)G_j]\\
  &=\frac1d-\frac{1-d\delta_{ij}}d
   =\delta_{ij}.
 \end{split}
 \tag{13}
\]
Thus the credited odd-dimensional involution basis has precisely a contractive dual realization. Equivalently, its measurement uses \((I+G_j)/(d(d+1))\), with the **plus** sign on the measurement and the minus sign on the state. The choice of which factor is the measurement matters for the contraction bound: here \(I-T_j=(d-1)(I+G_j)/d\preceq2I\).

## 4. Dimension two: a contractive tetrahedron

Let \(\sigma=(\sigma_x,\sigma_y,\sigma_z)\) be the Pauli matrices, and take the four unit vectors
\[
 u_1=(1,1,1)/\sqrt3,\quad
 u_2=(1,-1,-1)/\sqrt3,\quad
 u_3=(-1,1,-1)/\sqrt3,\quad
 u_4=(-1,-1,1)/\sqrt3 .
\]
They sum to zero, and distinct vectors have dot product \(-1/3\). The standard qubit tetrahedron gives
\[
 \rho_i=\frac{I_2-u_i\cdot\sigma}{2},\qquad
 T_i=\frac14I_2-\frac34 u_i\cdot\sigma.
 \tag{14}
\]
Because \(u_i\) is unit, \(u_i\cdot\sigma\) has eigenvalues \(\pm1\). The states are rank-one positive trace-one matrices; \(T_i\) has eigenvalues \(1,-1/2\), hence is a Hermitian contraction. The sum of the four \(T_i\) is \(I_2\). Using the usual Pauli trace identities,
\[
 \operatorname{tr}(\rho_iT_j)
   =\frac14+\frac34 u_i\cdot u_j
   =\delta_{ij}.
\]
This is exactly the contractive dual realization. Its associated POVM is \((I_2+u_i\cdot\sigma)/4\), the established tetrahedral SIC measurement. No new qubit realization or SIC result is claimed.

## 5. All dimensions and exact PSD rank

For any \(d\ge2\), write its prime-two factorization as \(d=2^a q\) with odd \(q\). If \(q\ge3\), use the \(q\)-dimensional realization of Section 3 together with \(a\) copies of the two-dimensional realization of Section 4. If \(q=1\), use only the \(a\) qubit copies (\(a\ge1\)); if \(a=0\), use only the odd-dimensional construction. There is no division by \(q-1\) at \(q=1\). Tensoring by (5) produces dimension \(d\) and exactly \(q^2 4^a=d^2\) labels (or \(4^a=d^2\) in the \(q=1\) case), with all the properties (3).

Equation (4) now gives the operational table, since \(I-T_j\succeq0\), the effects sum to identity, and
\[
 \operatorname{tr}(\rho_iM_j)=\frac{1-\delta_{ij}}{d^2-1}.
\]
It also directly produces a PSD factorization of \(D_{d^2}\) using factors \(\rho_i\) and \(I-T_j\), without needing probability normalization. Given \(n\le d^2\), retain any \(n\) pairs of factors to obtain exactly \(D_n\). This proves \(\operatorname{rank}_{\mathrm{psd},\mathbb C}(D_n)\le\lceil\sqrt n\rceil\).

For the reverse, \(D_n=J_n-I_n\) is invertible for \(n\ge2\) (its eigenvalues are \(n-1\) and \(-1\) with multiplicity \(n-1\)). The bilinear trace pairing of Hermitian \(h\times h\) matrices factors through a real vector space of dimension \(h^2\). Hence any such factorization has ordinary real matrix rank at most \(h^2\), so \(n\le h^2\), giving (2).

For smaller operational tables \(A_n\), one can normalize the retained factors explicitly. Let \(J\) be the retained label set and \(E=\sum_{j\in J}(I-T_j)\). For each retained state, \(\operatorname{tr}(\rho_iE)=n-1>0\). On the support of \(E\) put
\[
 F_j=E^{-1/2}(I-T_j)E^{-1/2},\qquad
 \rho_i'=E^{1/2}\rho_i E^{1/2}/(n-1).
\]
The effects sum to the identity of the support, and the states are trace one. Each \(I-T_j\preceq E\) for \(j\in J\) so its kernel contains \(\ker E\). Cyclicity of trace therefore gives \(\operatorname{tr}(\rho_i'F_j)=(1-\delta_{ij})/(n-1)\) even if \(E\) is singular. If the support dimension is smaller than \(d\), pad the states with zeros and give unused identity to one effect. This is the standard subfactorization normalization credited to [2]; it is not an extra assumption.

As a useful distinction from SICs, in the displayed realization both local bases can have \(+1\) and negative eigenvalues for the relevant dual contractions. When \(d=2^a q\), \(q\ge3\) odd, the product state rank is \((q-1)/2\) because every qubit factor has pure states. For \(q=1\) states remain pure but the resulting effects may have high rank. The construction never requires rank-one effects in general; in particular it does **not** imply a SIC-POVM in every dimension.

## 6. Prior screening and limits

[1] Lee–Wei–de Wolf exact arXiv:1407.4308v1, §6.1 and published copy directly inspected. The odd basis and nonequality theorem and the weaker even bound are exact prior. Their 2017 version explicitly gives Theorem 13 for \(d\) even, order \(d^2-1\). [2] Heinosaari–Kerppo–Leppäjärvi 2020, Example 4, directly checked; it identifies the missing general even perfect-square case, acknowledges known SIC cases and gives exact normalization for smaller matrices. Kerppo's 2022 doctoral thesis p46 explicitly restates the missing even case. [3] H. Fawzi, J. Gouveia, P. A. Parrilo, R. Z. Robinson and R. R. Thomas, *Positive semidefinite rank*, Math. Program. 153 (2015), 133–177, [arXiv:1407.4095](https://arxiv.org/pdf/1407.4095), Example 5.1 gives the known exact real formula for comparison. The real formula is unaffected and not claimed here.

Conventional primary-literature searches for “nonequality matrix PSD rank even dimension tensor product”, “derangement complex PSD rank even dimension”, and “uniform antidistinguishability tensor all dimensions” returned precisely these prior odd/even and SIC works or unrelated material, not a general even-dimensional tensor closure. Direct World Research State catalog at 12,447 works / 12,637 versions (25 December 2026) returned zero for exact 1407.4308, “nonequality matrix psd rank”, “derangement matrix complex psd rank”, “uniform antidistinguishability all dimensions”, “nonequality psd rank tensor”, “Lee Wei de Wolf rank”; the three hits for “psd rank even dimension” are unrelated spectral inequalities, gate numerical ranges, and a tripartite PSD/border-rank separation. Exact internal repository searches for the source ID and nonequality/derangement/antidistinguishability tensor phrases yielded no results. Indexed alternative catalog queries on EvidencePress, Hexagon, AIRR and LeftToSolve found no relevant match; these are not exhaustive direct-catalog clearance. No external priority or peer review is established.

The explicit tensor argument and the stronger geometric theorem address the missing complex perfect-square family and hence every finite nonequality matrix; the geometric theorem additionally supplies the all-size pure-state dimension converse for unrestricted GPTs. It neither solves the SIC existence problem nor addresses analogous higher-exclusion tables \(C(n,t)\) with \(t>1\) except where separate results apply.


## Internal review record

- Original explicit tensor proof, director independently reconstructed and checked; receipt 1,587 bytes, `Lee-Wei-de-Wolf-Nonequality-PSD-Rank-All-Dimensions-Director-Independent-Cold-Audit-20261225.md`.
- Original proof, Predual2 independent cold audit, 4,489 bytes, SHA-256 `434fad39ffae57c01d8d8e8fe7b600ca05ce43f7cfa730e8619ae5435fc86eed`, `Lee-Wei-de-Wolf-Complex-Nonequality-PSD-Rank-All-Dimensions-Independent-Cold-Audit-Predual2-20261225.md`.
- Theorem 3 (pure-state unrestricted GPT converse, all sizes) director independent delta audit, 1,603 bytes, `Lee-Wei-de-Wolf-Manna-Bhowmik-All-GPT-Pure-Antidistinguishability-Director-Delta-Audit-20261225.md`.
- Theorem 3, Predual2 independent delta cold audit, 3,169 bytes, SHA-256 `40fce08bda531733f434b6e39631c4d7735cffa774691b352ed9ee56fb96d33a`, `Lee-Wei-de-Wolf-Manna-Bhowmik-Unrestricted-GPT-Pure-State-Delta-Cold-Audit-Predual2-20261225.md`.
