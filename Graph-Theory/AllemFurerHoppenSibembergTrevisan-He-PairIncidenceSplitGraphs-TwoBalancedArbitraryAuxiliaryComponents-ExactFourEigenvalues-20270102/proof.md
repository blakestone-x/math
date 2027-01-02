# Four eigenvalues for two balanced, arbitrary connected auxiliary components

2 January 2027. Candidate for independent reconstruction.

## 1. Exact theorem

For a finite simple graph G, q(G) is the least number of distinct eigenvalues of a real symmetric matrix whose offdiagonal nonzeros are exactly the graph edges and whose diagonal is arbitrary. For an auxiliary simple graph H define G(H) as follows: the vertices of H become a clique core; to each core attach two private pendant leaves; to each edge of H attach two independent vertices with neighborhood exactly its endpoints. All noncore vertices are mutually nonadjacent. Thus G(H) is always split and connected for nonempty H, even if H is disconnected.

**Theorem.** Let H_U,H_V be arbitrary finite simple connected graphs of orders c_U,c_V≥2 with |c_U−c_V|≤1. Then
q(G(H_U⊔H_V))=4.
Neither auxiliary component is required to be complete or isomorphic to the other. In particular an arbitrary connected noncomplete H of order c≥3, whose G(H) has q≥5 by the separate connected-family threshold [C], can be given a second arbitrary connected component of order c−1,c or c+1 and its resulting split graph has q=4 (provided that second order is at least two).

The result generalizes [D], which treats two identical connected auxiliary components. It relies on prescribing a common simple spectrum for entirely different support graphs, while preserving positive offdiagonal entries and full eigenvector support. The first affirmative answer to Allem–Fürer–Hoppen–Sibemberg–Trevisan's induced-P5-free q≥5 question is the earlier He 29-vertex counterexample [H], already credited in [C,D]; we do not claim that answer here. No classification for arbitrary disconnected H or arbitrary size imbalance is asserted.

## 2. A prescribed simple spectrum with full eigenvector support

The nowhere-zero prescribed-simple-spectrum theorem is prior: Monfared–Shader, quoted as Theorem 1.1 of Levene–Oblak–Šmigoc [LOS], and their stronger generic result Theorem 2.4. Their Lemmas 2.1–2.3 use positive prescribed powers and tree path-leading coefficients. We give the following self-contained realization in our required exact positive-sign gauge, using a direct analytic diagonal IFT and superincreasing path expansion; no novelty of the generic-spectrum mechanism is claimed.

**Lemma.** Let H be a finite simple connected graph on c≥2 vertices, and let \(\theta_1>\theta_2>\cdots>\theta_c\) be arbitrary prescribed distinct real numbers. There is a real symmetric matrix M whose offdiagonal entries are strictly positive exactly on the edges of H, zero otherwise, with exactly these simple eigenvalues, and such that every eigenvector at each eigenvalue has every coordinate nonzero. Moreover the eigenvector at the largest eigenvalue may be taken strictly positive.

*Proof.* Index vertices by [c] and choose bijectively indexed distinct nonnegative integers e on its edges. Assign the offdiagonal entry ε^{2^e} on edge e, zero on other pairs, and regard the diagonal entries d_i as variables. At ε=0 and d_i=θ_i the matrix is diagonal with simple eigenvalues. Each eigenvalue near θ_i is real analytic jointly in d and ε by the implicit-function theorem on the characteristic polynomial at its simple root. At the reference matrix the derivative of that eigenvalue with respect to d_j is δ_ij; equivalently near ε=0 with ε=0 the eigenvalue near θ_i remains exactly d_i. The real analytic implicit-function theorem for the c eigenvalue equations therefore gives real analytic diagonals d_i(ε) near ε=0, with d_i(0)=θ_i, such that all prescribed eigenvalues remain fixed. For small positive ε all intended edge entries are strictly positive.

We prove that the eigenvector at θ_j has no zero coordinates for sufficiently small positive ε. Take its j-th coordinate normalized to one. This normalization is legitimate: at ε=0 its unique eigenvector direction is the j-th coordinate and, for small ε, its one-dimensional eigenspace varies continuously (e.g. via the exact polynomial spectral projector with the fixed distinct eigenvalues). In the complement of coordinate j let D_j(ε) be diagonal with entries d_i(ε)−θ_j, i≠j. It is invertible near zero, with nonzero limiting diagonal entries θ_i−θ_j. Let B_j(ε) be the corresponding offdiagonal matrix and b_j(ε) the column of edges to j. The remaining eigenvector coordinates y solve exactly
y=−(D_j+B_j)^{-1} b_j
 = Σ_{k≥0} (−1)^{k+1}(D_j^{-1}B_j)^k D_j^{-1} b_j.
The Neumann series converges for small ε since D_j^{-1} is bounded and B_j→0, and each summand has an analytic expansion at zero. The coordinate y_i is the sum of contributions of walks from i to j whose intermediate vertices avoid j. Each traversal of an edge e contributes ε^{2^e}; each intermediate denominator d_v(ε)−θ_j is analytic and nonzero at zero. Thus each walk has leading order given by the sum of its positive integer edge exponents; its leading coefficient is a nonzero signed product of inverse limiting diagonal differences.

The least total exponent of a walk from i to j is achieved by a simple path, because deleting a cycle decreases the sum of positive exponents. A simple path of minimal exponent exists by connectedness. Its edge set determines the path uniquely for fixed distinct endpoints, and distinct simple edge sets have distinct sums of powers of two by binary uniqueness. Therefore the minimum-exponent path is unique. A walk with repeated vertices cannot tie for the minimum (delete a cycle). Hence there is exactly one walk at the minimum order, and its leading coefficient in y_i is nonzero. Other walks have strictly higher leading order; only finitely many walks can contribute to any fixed Taylor coefficient since each edge exponent is at least one. This last argument justifies extracting the coefficient from the convergent series (or use the analytic Neumann identity in formal power series). Analytic variation of the diagonals cannot cancel the leading coefficient, because each denominator has a nonzero constant term and no negative powers. It follows that y_i is an analytic germ with a nonzero leading coefficient, thus nonzero for all sufficiently small positive ε. There are finitely many i,j, so choose a common such ε. Finally add a sufficiently large scalar multiple of identity to M; it becomes irreducible nonnegative by connectedness and its positive edge weights. Perron–Frobenius gives a strictly positive eigenvector for its top eigenvalue, which is also the prescribed top eigenspace of M. This proves the lemma. □

No uniform bound on the required edge size or numerical conditioning of this realization is asserted; only exact finite existence matters.

## 3. Shared negative modes and unmatched zero mode

Write c=min(c_U,c_V)≥2 and prescribe for M_U and M_V the eigenvalue 1 and the same c−1 distinct negative numbers m_2,...,m_c (for example −2,...,−c). If one side has order c+1, prescribe additionally eigenvalue 0 on that side. No side has more than this one unmatched eigenvalue. Use the lemma on H_U,H_V to realize these exact spectra, with strictly positive entries on their edges and full support of every eigenvector. Write v_U,v_V for normalized positive top eigenvectors. For each shared negative eigenvalue m choose unit real eigenvectors u_m,v_m on the two sides; all their entries are nonzero. They and the respective top eigenvectors, with the unmatched zero eigenvector if present, form orthonormal bases.

Choose a>0 so small that for both M matrices and their corresponding positive unit top eigenvector v_q,
1/a+(M_q)_{ii} > Σ_{j≠i}|(M_q)_{ij}|, 
(1+a)v_q(i)v_q(j)/a > (M_q)_{ij} (i≠j).
This is possible by finite strict positivity of the v_q entries. Put b=1+δ/a for a sufficiently small positive δ. Require Gram blocks
K_U=aI+δM_U,    K_V=(b−1)I+δM_V.
The first is strictly diagonally dominant positive diagonal for δ small; the second by the choice of a. Both are positive definite. Their edge supports offdiagonal coincide exactly with the auxiliary graphs; realize each through the two pair-twin columns per edge with equal positive entry sqrt(δ(M_q)_{ij}/2) at both endpoints and two private leaves per vertex sharing the positive remaining diagonal budget as in [D]. This gives rectangular W_U,W_V with W_q W_qᵀ=K_q and the exact graph support. Put F=0 on all noncore vertices of U and F=I on all noncore vertices of V.

The clique core block is
C=[ C_U  B ; Bᵀ C_V ],
C_U=I−K_U+(b−1)(1+a)v_Uv_Uᵀ,
C_V=K_V−ab v_Vv_Vᵀ.
Both have every offdiagonal nonzero: on U an offdiagonal equals δ[−(M_U)ij+(1+a)v_U(i)v_U(j)/a]>0; on V it equals δ(M_V)ij−ab v_V(i)v_V(j)<0 for small δ.

For each shared negative mode m set k=a+δm and l=b−1+δm, so k,l>0 and k<a,l<b−1. Define the connecting core block
B=Σ_{m<0} sqrt((a−k)(k+b)) u_m v_mᵀ.
It annihilates the V top eigenvector and the V unmatched zero eigenvector, if present; its transpose does the same on U. Every entry of B is nonzero for sufficiently small positive δ. Indeed
B_{ij}/sqrt(δ)=Σ_{m<0}u_m(i)v_m(j) sqrt(−m) sqrt(a+1+δ(m+1/a)).
All eigenvector-coefficient products here are nonzero by the lemma, and the set of shared negative modes is nonempty because c≥2. The functions in δ are real analytic near zero, and linearly independent: their first q Taylor coefficients for q distinct slopes m+1/a form an invertible Vandermonde matrix after dividing each row by the nonzero common factor binomial(1/2,r)(a+1)^{1/2−r}, r=0,...,q−1. Thus no entry's germ is identically zero. By choosing δ small enough for all their first nonzero terms and for the strict clique/Gram inequalities, all cross-core entries are nonzero. This proves that
A=[C W; Wᵀ F],   W=diag(W_U,W_V),
has exactly the graph G(H_U⊔H_V). The construction also shows why full eigenvector support replaces the same-projector identity used in [D].

## 4. Exact spectrum, including the unequal-order case

For each side the isometry W_qᵀ K_q^{-1/2} identifies the active noncore space with its core; the orthogonal complement ker W_q has scalar eigenvalue 0 on U and 1 on V since F is constant on each side. In the active subspace the cross weights are K_q^{1/2}, and the core blocks are C_U,C_V,B. Use the chosen respective eigenbases of M_U and M_V. All within-side blocks are diagonal in their own bases. The cross B connects only the matching shared negative modes m, with weight h=sqrt((a−k)(k+b)); it has no interaction on unmatched or Perron modes. Hence the active space is the orthogonal direct sum of the following explicitly listed blocks.

For every shared negative mode, the real symmetric four-dimensional block in order noncore U,core U,core V,noncore V is
[ 0 √k 0 0;
  √k 1−k h 0;
  0 h l √l;
  0 0 √l 1 ].
Here 1+l=b+k−a. Its characteristic polynomial equals
z(z−1)[(z+k)(z−1−l)−h²]
=z(z−1)(z+a)(z−b),
since h²=(a−k)(k+b). This direct continuant identity can also be obtained by eliminating the two outer coordinates at z≠0,1 and extending polynomially. Thus every such block has exactly the four eigenvalues −a,0,1,b.

The two Perron modes are decoupled. On U the corresponding squared cross weight is k_top=a+δ=ab and core diagonal b−a. The associated two-dimensional block with pendant diagonal 0 has eigenvalues −a,b by its trace and determinant. On V the squared cross weight is l_top=(b−1)+δ=(1+a)(b−1) and core diagonal b−a−1. Its two-dimensional block with pendant diagonal 1 again has trace b−a and determinant −ab, hence eigenvalues −a,b.

If one side is order c+1, its one unmatched mode has M eigenvalue zero. On U that means k=a, core diagonal 1−a and pendant diagonal 0, giving characteristic polynomial (z−1)(z+a), hence eigenvalues 1,−a. On V that means l=b−1, core diagonal b−1 and pendant diagonal 1, giving characteristic polynomial z(z−b), hence eigenvalues 0,b. No unmatched mode elsewhere occurs. These blocks exhaust the active subspace and the kernels already noted only contribute 0 and 1. Since at least one shared negative mode exists, the distinct full spectrum is exactly {−a,0,1,b}. Thus q≤4.

Conversely any two private pendant leaves at different cores of G(H_U⊔H_V) have their unique length-three shortest path through the core clique edge. Every matrix in S(G(H_U⊔H_V)) therefore has nonzero A³ entry at the leaf pair but zero I,A,A² entries. If it had three or fewer distinct eigenvalues, symmetric diagonalizability would express A³ as a linear combination of those lower powers, impossible. Hence q≥4. This proves the theorem.

## 5. Scope and references

[A] Allem, Fürer, Hoppen, Sibemberg, Trevisan, *On the minimum number of distinct eigenvalues of matrices associated with cographs*, Special Matrices 14(1), 20250070, 30 November 2026, DOI https://doi.org/10.1515/spma-2025-0070 . Question 5's induced-P5-free q≥5 case is prior solved by [H].
[H] He, *An induced-P5-free graph forcing at least five distinct eigenvalues*, WRS-P003517 v1, 5 December 2026, https://worldresearchstate.com/research/papers/WRS-P003517/v/1/ . Actual 29-vertex path-pair construction; first affirmative answer credited, exact q/minimality not given there.
[C] Stone, connected auxiliary q≤4 iff complete classification, 2 January 2027, immutable main afff8289efb99f920828d81f612f0a3aea5e9c6b.
[D] Stone, identical auxiliary doubling q=4 construction, immutable main 1ed27e3b11f4e05271830a3e91e63fcb492c2c56, proof blob eafab68429c1fd23f513d67fda4b112312a88741, https://github.com/blakestone-x/math/blob/1ed27e3b11f4e05271830a3e91e63fcb492c2c56/Graph-Theory/AllemFurerHoppenSibembergTrevisan-He-PairIncidenceSplitGraphs-AuxiliaryDoublingRestoresFourEigenvalues-20270102/proof.md . Most block-spectrum arithmetic is already established there; the new extension supplies arbitrary unrelated connected supports by prescribed-spectrum realization with full eigenvector support and handles the one unmatched zero mode.

[LOS] R. H. Levene, P. Oblak, H. Šmigoc, *Distinct eigenvalues are realizable with generic eigenvectors*, Linear and Multilinear Algebra 72(12) (2024), 2054–2068, online July 10, 2023, DOI 10.1080/03081087.2023.2232090; actual earlier author version *Paths are generically realisable*, https://arxiv.org/pdf/2103.04587 , Theorem 1.1 credits Monfared–Shader Theorem 4.3 for prescribed simple spectrum with nowhere-zero eigenbasis, Lemma 2.1 prescribes positive edge powers, Lemma 2.3 gives the weighted shortest-path leading coefficient on trees, and Theorem 2.4 extends generic realizability to arbitrary connected graphs. Their Theorem 3.4 concerns the ordinary graph join, not this split pair-incidence construction. These exact mechanism antecedents are explicitly credited, and the lemma here is a self-contained positive-sign variant.

The spectrum-prescribing implicit-function method at a diagonal matrix is elementary and classical; no first prescribed-spectrum theorem is asserted. The explicit superincreasing path-leading-coefficient argument ensures the needed full eigenvector support for this use, and the comparison of unrelated auxiliary components with exact q=4 is the claim. The scope is two connected components with orders differing by at most one; no exact answer for disconnected auxiliary graphs with greater imbalance or more components is asserted. Independent root, combinatorics and prior lanes reconstructed the prescribed-spectrum positive-sign construction, full eigenvector support, analytic Vandermonde cross-block noncancellation, all shared and unmatched active blocks, and the lower unique length-three path without mathematical gap. Current native WRS14,045/AIRR5,395 dual normalized screens at 14:52 UTC and direct current plus explicit Hexagon searches identified no exact balanced auxiliary-component theorem. The nearest ordinary graph join size-gap prior [LOS] and exact earlier He29 q≥5 are credited; these do not treat the pair-incidence split graph family. Own tree gate was clear beyond the pinned companions.
