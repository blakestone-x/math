# Exact Hadamard decomposition is NP-hard already with one rank fixed to two

**Independently audited mathematical manuscript, 25 December 2026.** Ciaperoni, Gionis and Mannila (2024), Problem 1 and §4.3, formulate the low-rank Hadamard decomposition problem and note that deciding exact zero-error feasibility belongs to the existential theory of the reals. The Schaefer–Cardinal–Miltzow compendium lists the corresponding exact-rank decision as A-Open9. We show NP-hardness even when the first prescribed rank is **two**, the second is variable, the entries are binary, and the ordinary rank of the target is the product of the two prescribed ranks. A second version gives the same hardness for a square symmetric positive semidefinite completely positive integer matrix with a supplied binary Gram factor, even when the two desired factors are also constrained to be completely positive matrices with binary Gram factors. The reduction is from the classical Matching Cut problem. The rank-product bound, tensor-feature representation and identity saturation example are prior: original Ciaperoni–Gionis–Mannila Appendix A.2, Eqs. (9)–(10), Fig. 13 and Proposition 3 give the feature and full-span identities, and Gillis–Saha–Sicilia–Vandaele (2026), Lemmas 2.3–2.4, use the representation for numerical algorithms. We use this representation to enforce combinatorial cut constraints through independent pure tensors. This is a strong NP-hardness result, not a proof of \(\exists\mathbb R\)-completeness for the unrestricted problem. No approximation hardness claim is made.

## 1. Exact decision and statements

For matrices \(D,E\) of the same size, the Hadamard product \(D\odot E\) is entrywise multiplication. Write \(\operatorname{rank}\) for usual matrix rank over the specified field. Given \(M\in\mathbb Q^{m\times n}\) and positive integers \(k_1,k_2\), decide whether there are real matrices \(D,E\) with
\[
 M=D\odot E,\qquad
 \operatorname{rank}D\le k_1,\qquad
 \operatorname{rank}E\le k_2 .
 \tag{1}
\]
This is the exact-feasibility part of Ciaperoni–Gionis–Mannila's Problem 1. Requiring the ranks to equal the prescribed integers gives the formulation A-Open9 in the compendium. The two variants will coincide on our hard inputs.

A matching cut of an undirected simple graph \(G=(V,\mathcal E)\) is a partition \(V=S\sqcup T\) with both parts nonempty such that all the edges crossing the partition form a matching. Equivalently each vertex has at most one neighbor on the other side. Chvátal (1984) proves NP-completeness of recognizing such decomposable graphs, even at maximum degree four. This is the credited starting problem.

**Theorem 1 (rectangular binary input).** For every finite simple graph \(G\) on \(N\ge3\) vertices, define \(k=N-1\), \(r=2k\), and form the binary \((r+|\mathcal E|)\times r\) matrix \(H(G)\) whose first \(r\) rows form \(I_r\), followed by the rows \(e_u^{\mathsf T}+e_v^{\mathsf T}\) for edges \(\{u,v\}\in\mathcal E\) among the first \(N\) indices. Then
\[
   \boxed{\text{\(G\) has a matching cut}
   \quad\Longleftrightarrow\quad
   H(G)=D\odot E,\ 
        \operatorname{rank}D=2,\ \operatorname{rank}E=k.}
 \tag{2}
\]
The equivalence holds over the reals, over the complex numbers, and over any field after the binary matrix is interpreted in that field. Replacing the rank equalities by upper bounds does not change (2). In yes-instances the factors can be chosen binary. The exact Hadamard decomposition decision is consequently strongly NP-hard even with first rank two and binary target entries; on the displayed canonical family the decision is NP-complete.

**Theorem 2 (symmetric completely positive Gram input).** With \(H=H(G)\) as above, use instead
\[
                      M(G)=HH^{\mathsf T}.
 \tag{3}
\]
This is a square symmetric positive semidefinite completely positive matrix with entries in \(\{0,1,2\}\), ordinary rank \(r\), and an explicit supplied binary Gram factor \(H\). The following are equivalent:
- \(G\) has a matching cut.
- \(M(G)=D\odot E\) for arbitrary real matrices \(D,E\) of ranks at most \(2,k\), respectively.
- \(M(G)=D\odot E\) for real symmetric positive semidefinite matrices \(D,E\) of ranks \(2,k\).
- \(M(G)=D\odot E\) for completely positive matrices \(D=XX^{\mathsf T},E=UU^{\mathsf T}\), where \(X,U\) are binary with \(2,k\) columns respectively and of full column rank.

Thus the NP-hardness includes inputs with a supplied binary ordinary Gram certificate, and includes the problem with the two Hadamard factors restricted to be PSD (or even to admit binary Gram factors). Arbitrary complex factors cannot evade the same obstruction; the yes witnesses are already real. The statement does not identify PSD rank or CP rank of the target and must not be confused with those factorization invariants.

Together with the companion polynomial-time result for every fixed pair \((k_1,k_2)\), Theorem 1 locates a sharp change in difficulty as the second dimension becomes variable at fixed first rank two. The elementary first-rank-one case is polynomial-time decidable even if the other prescribed rank is variable, including exact ranks (Section 5).

## 2. Pure feature vectors and the saturated identity block

An ordinary factorization of any matrix \(D\) of rank at most two is \(D=XY^{\mathsf T}\), with rows \(x_i\in F^2\), \(y_j\in F^2\), where \(F\) is the chosen field. Likewise write \(E=UV^{\mathsf T}\), with factor rows \(u_i,v_j\in F^k\). Here and in the field-independent proof transpose means the algebraic transpose, not conjugate transpose. Each matrix may have rank below the bound, with zero-padded ordinary factors. Set
\[
    z_i=x_i\otimes u_i,\qquad w_j=y_j\otimes v_j\in F^{2k},
 \tag{4}
\]
where tensor coordinates are given any one fixed product-basis ordering. Then the elementary tensor pairing identity is
\[
    (D\odot E)_{ij}
      =\langle x_i,y_j\rangle\langle u_i,v_j\rangle
      =\langle z_i,w_j\rangle .
 \tag{5}
\]
The pairings in (5) are ordinary bilinear dot products; there is no complex positivity assumption on the arbitrary factors. This representation and the resulting rank-product upper bound are well known. In particular
\[
     \operatorname{rank}(D\odot E)
          \le\operatorname{rank}D\,\operatorname{rank}E.
 \tag{6}
\]

Suppose a factorization of \(H(G)\) as in (1) with bounds \(2,k\) exists. The first \(r\) rows of the target are exactly \(I_r\). Thus the first \(r\) vectors \(z_i\) and the \(r\) column vectors \(w_j\) satisfy
\[
                      \langle z_i,w_j\rangle=\delta_{ij}
                      \quad (1\le i,j\le r).
 \tag{7}
\]
Both lists therefore are dual bases of the full \(r=2k\) dimensional feature space: linear independence follows by pairing a supposed relation against the opposite vectors, and their number equals the dimension. In particular the first \(N\) vertex vectors \(z_1,\ldots,z_N\) are nonzero independent pure tensors.

For an extra edge row indexed by \(\{u,v\}\), its feature vector is also pure by (4). Pairing its row against each \(w_j\) gives its prescribed two unit entries, exactly the pairing of \(z_u+z_v\). Since the \(w_j\) span all \(F^{2k}\) and its coordinate pairing is nondegenerate,
\[
                         z_{uv}=z_u+z_v .
 \tag{8}
\]
Thus every graph edge enforces that the sum of its two independent pure tensors is again pure. This exact equality is why the full identity block is used; merely imposing rank \(N\) on the target with feature dimension \(2(N-1)\) would not suffice.

We record the elementary tensor fact used next.

**Lemma.** Let \(x,u,x',u'\) be nonzero vectors in two finite-dimensional vector spaces over any field. If \(x\otimes u\) and \(x'\otimes u'\) are independent, then their sum has tensor rank one if and only if \(x,x'\) are proportional or \(u,u'\) are proportional.

**Proof.** If either pair is proportional, factor that common vector; the sum is nonzero by independence. If neither pair is proportional, the two pairs are independently linearly independent. Extend each pair to a basis, or apply linear functionals dual to them. The tensor sum then contains the identity two-by-two block in these coordinates. Its ordinary reshaped matrix has rank two, not one. The argument works in every characteristic. \(\square\)

Each nonzero pure tensor determines its first and second projective lines uniquely: viewed as a rank-one matrix its range and transposed range determine the two lines. Consequently the projective class relations below are well defined regardless of how the rank-one tensors are rescaled.

## 3. Soundness: any Hadamard factorization implies a matching cut

Partition the \(N\) graph vertices by equality of the first factor line \(F x_i\) of \(z_i\). For a fixed line \(L\subseteq F^2\), all associated tensors lie in the \(k\)-dimensional subspace \(L\otimes F^k\). Since the \(N=k+1\) vertex tensors are independent, each class contains at most \(k\) vertices; there are at least two nonempty classes.

Similarly any group of vertices whose second factor line \(F u_i\) is the same has size at most two, since the corresponding subspace \(F^2\otimes F u_i\) has dimension two and the vertex tensors are independent.

Consider any graph edge whose endpoints lie in two different first-line classes. By (8) their independent pure tensors have pure sum, so the lemma forces their second factor lines to agree. Each second-line class has at most two vertices. Therefore every vertex is incident to at most one graph edge crossing between first-line classes. The graph is simple, so there cannot be several edges to one same-line partner. Choose any one of the first-line classes as \(S\) and all remaining vertices as \(T\). Both are nonempty and their crossing edges are a subset of those just described, hence form a matching. This proves the forward implication in (2).

The proof does not require that there be exactly two first-line classes, that the first-line vectors be standard coordinate vectors, that the second-line vectors along different classes form a basis, or that the factors have nonnegative entries. Such assumptions would not be justified for arbitrary decompositions and are unnecessary. The only geometric constraints are (7)–(8) and the dimensions of the two types of pure tensor slices.

Also \(\operatorname{rank}H(G)=r=2k\), since \(H\) contains \(I_r\) and exactly \(r\) columns. Equation (6) shows that any factorization with the bounds \(2,k\) already has ranks exactly \(2,k\). The asserted equivalence between the two rank conventions is therefore proved.

## 4. Completeness: a matching cut gives binary factors, and CP factors for the symmetric version

Suppose \(V=S\sqcup T\) is a matching cut. Let \(a_1,a_2\) be the standard basis of \(F^2\), and \(b_1,\ldots,b_k\) the standard basis of \(F^k\). Each side has size at most \(N-1=k\).

Assign to each crossing edge a different label in \(\{1,\ldots,k\}\), and give both its endpoints that label. Since crossing edges form a matching and have endpoints on the two different sides, no vertex receives two initial labels. Already labeled vertices have distinct labels within each side. Independently in each side, assign to all remaining vertices unused labels on that side, maintaining injectivity there. There are enough labels by the size bound, and the two sides may reuse labels for vertices that are not matched. No condition here requires a nonedge to have non-pure tensor sum.

For a vertex \(i\), put
\[
       z_i=
       \begin{cases}
         a_1\otimes b_{\ell(i)},&i\in S,\\
         a_2\otimes b_{\ell(i)},&i\in T.
       \end{cases}
 \tag{9}
\]
All \(N\) vertex tensors are distinct standard product-basis vectors: within a side the second coordinate labels are injective, and the first basis vector differs between sides. Assign the remaining \(r-N\) indices \(N+1,\ldots,r\) bijectively to all unused product-basis vectors. This completes \(z_1,\ldots,z_r\) to a reordering of the standard product basis, with all row factor vectors binary. Define \(w_j=z_j\) for \(1\le j\le r\); these are the bilinear dual basis in every field.

For an edge within one side, its endpoints have the same first basis vector and different second basis vectors. Hence
\[
                    z_u+z_v=a_h\otimes(b_{\ell(u)}+b_{\ell(v)}),
 \tag{10}
\]
a pure tensor with binary factors. For a crossing edge its two endpoints have the same assigned second label, and
\[
                    z_u+z_v=(a_1+a_2)\otimes b_{\ell(u)},
 \tag{11}
\]
again pure with binary factors. Use these explicit factors as the features for the extra edge rows.

Let \(X,U\) collect the first and second constituent vectors of all the \(r+|\mathcal E|\) row features, and \(Y,V\) those of the first \(r\) column features. Then (5), (7), (10)–(11) give \(H(G)=(XY^{\mathsf T})\odot(UV^{\mathsf T})\). The columns of \(X,Y\) have full rank of dimension two and those of \(U,V\) of dimension \(k\), because the first \(r\) feature rows and columns range over the entire product basis, so each standard basis vector in either factor occurs. Thus these factor matrices indeed have the exact ranks. Every column constituent vector is standard basis, so its dot product with any binary row constituent is always zero or one. Consequently the ordinary rectangular matrices \(D,E\) themselves are binary, proving the reverse implication and binary-certificate statement of Theorem 1.

For Theorem 2, set \(M=HH^{\mathsf T}\). Its top-left \(r\times r\) block is \(I_r\), and the edge rows against the first \(r\) columns have the same entries as before. The soundness argument in Sections 2–3 applies verbatim to any factorization of this larger square target with rank bounds \(2,k\): the first \(r\) row and first \(r\) column features still are dual bases by the identity block, and the extra row relations (8) are still forced against these columns. Thus a factorization implies a matching cut. This includes arbitrary real or complex factors, not just symmetric factors.

Conversely take the preceding construction of all row features of \(H\) and set the column features equal to the corresponding row features, now including the extra edges. The resulting full feature Gram matrix is \(HH^{\mathsf T}\): in the product-basis ordering of the first \(r\) row vectors, the edge coordinates are exactly the two ones in the corresponding edge row of \(H\). As above,
\[
             M=(XX^{\mathsf T})\odot(UU^{\mathsf T}),
 \tag{12}
\]
with \(X,U\) binary and full column ranks two and \(k\). Thus each factor in (12) is a completely positive matrix with its displayed nonnegative Gram certificate, in particular PSD. Note that their Gram entries may be two on an edge-vector diagonal; the promised binary factors here refer to the ordinary Gram factors \(X,U\), not their Gram matrices. This proves all directions in Theorem 2.

Finally \(M\) is CP and PSD by its supplied binary factor \(H\). All entries of \(HH^{\mathsf T}\) are in \(\{0,1,2\}\), since each row of \(H\) has support size one or two. Its rank is \(r\) by full column rank of \(H\), or simply by the \(I_r\) principal block and the \(r\)-column Gram factor. Rank-product saturation again forces the two exact ranks in every bounded factorization.

## 5. Complexity and the trivial first-rank-one boundary

The constructions in (2)–(3) are explicit polynomial-time transformations of the matching cut instance, with \(r=2(N-1)\), and at most \(r+|\mathcal E|\) rows and columns. All matrix entries are at most two and the ranks are linear in \(N\), hence the hardness remains even with unary numeric encodings. The construction applies in particular to the max-degree-four instances in Chvátal's theorem, for which the matrix dimensions are linear in \(N\). The canonical promises in Theorems 1–2 have NP decision certificates, namely the matching cut, or the exhibited binary witnesses. The NP-completeness statement is for the canonical graph-derived matrix decision family (equivalently its graph representation); it does not assert membership in NP for arbitrary real or complex Hadamard decomposition. In the latter case the natural upper bound is \(\exists\mathbb R\) for real factors, credited in [1]; for complex ordinary factors one may similarly encode real and imaginary parts. Exact rank requirements can be expressed by full rank factor witnesses, but no hardness stronger than NP-hardness is asserted here.

For completeness, the case \(k_1=1\) and variable \(k_2\) is elementary over any field. For the upper-bound version
\[
     M=D\odot E,\quad \operatorname{rank}D\le1,\quad
      \operatorname{rank}E\le k_2
 \quad\Longleftrightarrow\quad \operatorname{rank}M\le k_2.
 \tag{13}
\]
Necessity is (6). For sufficiency choose the all-ones matrix \(D\) (rank one in nonempty dimensions), \(E=M\). This is polynomial time.

Here is also an exact-rank formula, so the boundary at one is not an artifact of using upper-bound instead of exact ranks. Assume \(M\ne0\). Let \(m,n\) be its size, \(\rho=\operatorname{rank}M\), and let \(u\) be the number of its identically zero rows, \(v\) the number of its identically zero columns. Then for integer \(k\ge0\),
\[
  \exists D,E:\ M=D\odot E,\ 
       \operatorname{rank}D=1,\ \operatorname{rank}E=k
  \quad\Longleftrightarrow\quad
       \rho\le k\le \min(m,n,\rho+u+v).
 \tag{14}
\]
To prove this, write \(D=ab^{\mathsf T}\). Every nonzero row of \(M\) has nonzero corresponding entry of \(a\), and every nonzero column has nonzero corresponding entry of \(b\). Thus the submatrix of \(E\) on these active rows and columns must be \(M\)'s active submatrix up to invertible row and column scalings, so it has rank \(\rho\). Adding each of the \(u\) remaining rows and \(v\) remaining columns increases rank by at most one. This proves necessity.

Conversely choose \(a,b\) equal to one at active rows and columns and zero elsewhere. Since \(M\ne0\), both vectors are nonzero; \(D\) has rank one. On the active submatrix \(E\) is fixed to equal \(M\); all other entries of \(E\) are free. We claim this partial matrix can be completed to each rank in the indicated interval. Indeed by invertible row operations on its active rows and column operations on its active columns, convert the fixed active block to an identity block \(I_\rho\) and a zero remainder, and extend these operations by identities to all free rows and columns. The unspecified cross and free blocks remain arbitrary because these transformations are invertible separately in the active coordinates. Set any entries adjoining the pivot block in free rows and columns to zero, isolating \(I_\rho\). The residual matrix has an \(a_0\times b_0\) fixed zero top-left block, where \(a_0=m-u-\rho\), \(b_0=n-v-\rho\), and \(u\) free rows and \(v\) free columns. There are no other restrictions. Its maximum possible rank is
\[
          t_{\max}=\min(a_0+u,b_0+v,u+v).
\]
The support consists of all cells except the \(a_0\times b_0\) block. The upper bound follows by dimensions and by covering all allowed cells with the \(u\) free rows and \(v\) free columns. The maximum bipartite matching on this support has exactly that size: a vertex cover either contains every free row and free column (size at least \(u+v\)), or omits a free row, forcing all columns, or omits a free column, forcing all rows. This gives the minimum cover size as the displayed minimum; König's theorem gives the same matching size. Equivalently one can greedily fill the two off-diagonal rectangles and remaining free rectangle to obtain this size. Placing ones on any \(t\le t_{\max}\) edges of such a matching and zeros elsewhere gives exactly rank \(t\), over any field. Undo the invertible active row and column operations. Adding back the identity block shows existence of every rank from \(\rho\) to \(\rho+t_{\max}=\min(m,n,\rho+u+v)\). This proves (14).

If \(M=0\) and exact first rank one is required, take \(D\) supported on a single cell, of value one. Any \(E\) vanishing at that cell satisfies \(D\odot E=0\). For \(m=n=1\), only exact rank zero is possible for \(E\). Otherwise choose a partial permutation matrix of any rank \(0\le k\le\min(m,n)\) avoiding that fixed cell, which is possible because at least one dimension exceeds one (if both exceed one use an appropriate permutation or rectangular matching; if one equals one use a different coordinate). This proves the zero case of the classification. Empty dimensions, if admitted, have maximal rank zero and cannot satisfy an exact rank-one prescription. All these cases are deterministic polynomial time.

## 6. Prior scope

[1] Martino Ciaperoni, Aristides Gionis, Heikki Mannila, *The Hadamard decomposition problem*, Data Mining and Knowledge Discovery 38 (2024), 2306–2347, [DOI 10.1007/s10618-024-01033-y](https://doi.org/10.1007/s10618-024-01033-y), [institutional primary reprint](https://acris.aalto.fi/ws/portalfiles/portal/154627464/The_Hadamard_decomposition_problem.pdf). Problem 1, physical PDF p12, asks best approximation with rank upper bounds. Section 4.3, physical PDF p14, notes exact zero-error membership in the existential theory of the reals; it does not state the present rank-two hardness. Related Boolean semiring observation there is separate, because our proof uses ordinary field multiplication and ordinary ranks even though the input is binary. The elementary rank-product bound is credited. More precisely Appendix A.2, printed p2335, Eqs. (9)–(10) and Fig. 13 already give the row/column Kronecker feature identity; Proposition 3, printed p2336, uses full rank span, and Fig. 1 / Appendix A.1 includes the identity saturation example. We fully credit these ingredients. The graph matching-cut encoding by extra edge-sum rows is distinct from these prior identities.

[2] Marcus Schaefer, Jean Cardinal, Tillmann Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, [arXiv:2407.18006](https://arxiv.org/abs/2407.18006), A-Open9, physical p85, printed p84, states the two-factor exact-rank question and membership in \(\exists\mathbb R\). Our theorem supplies NP-hardness even with first rank two; the general \(\exists\mathbb R\)-hardness question is not settled by this reduction.

[3] Václav Chvátal, *Recognizing decomposable graphs*, Journal of Graph Theory 8(1) (1984), 51–53, [DOI 10.1002/jgt.3190080106](https://doi.org/10.1002/jgt.3190080106). Primary abstract explicitly defines the two-color nontrivial partition with at most one neighbor of opposite color per vertex and proves NP-completeness at maximum degree four. This is exactly the graph decision used here.

[4] Nicolas Gillis, Subhayan Saha, Stefano Sicilia, Arnaud Vandaele, *Manifold-based Algorithms for the Hadamard Decomposition*, [arXiv:2605.28980v1](https://arxiv.org/abs/2605.28980), May 27, 2026. Lemmas 2.3–2.4 use the row-wise product-of-features reformulation into a product of matrices with reshape-rank-one rows, and later sections exploit it for numerical algorithms. These reformulation identities are prior; our contribution uses a saturated identity block and graph edge-sum pure tensor constraints to obtain exact decision hardness. We checked the primary abstract and relevant PDF sections; a full-text search for NP-hard yielded no occurrence.

[5] Alessandro Oneto and Nick Vannieuwenhoven, *Hadamard–Hitchcock decompositions: identifiability and computation*, [arXiv:2308.06597](https://arxiv.org/abs/2308.06597). Related tensor-product decomposition and identifiability methods are prior, not a claim of first use of pure-tensor geometry.

The companion exact-fixed-rank algorithm from this project uses a bounded-dimensional feature-space reduction and is compatible with this hardness: its running time is polynomial only when both ranks (or the full fixed tuple) are bounded. We make no claim of first use of fixed-dimensional real quantifier elimination.

Priority searches, 25 December 2026: direct WRS title/summary catalog (12,447 papers, 12,637 versions), queries "Hadamard decomposition NP hard", "Hadamard decomposition matching cut", "Hadamard decomposition rank two hardness", "Ciaperoni Gionis Mannila", "Hadamard decomposition exact complexity", exact followup source 2605.28980 all returned zero; the earlier exact source DOI 10.1007/s10618-024-01033-y and A-Open9 also returned zero. Conventional targeted NP-hard/matching-cut/Hadamard search found the original [1], the numerical followup [4], and the classical matching cut literature but no matching reduction. Internal exact source and A-Open9 searches found no existing matching problem packet before the companion. As usual these limited searches do not establish definitive priority or independent human verification. The exact original mathematical manuscript (24,244 bytes, SHA-256 `f6f121f7d1f7b7ff54f9a54b91b150312d0db1022d3314ad47a5bd11b0901327`) received two independent internal cold mathematical audits, both passing: `Hadamard-Rank-Two-Matching-Cut-Hardness-Director-Independent-Cold-Audit-20261225.md` and `Ciaperoni-Gionis-Mannila-Hadamard-Rank2-Matching-Cut-Independent-Recovery4-Cold-Audit-20261225.md`. The latter also independently enumerated pure-tensor tuples over the two-element field for N=3,4 and verified all graph outcomes against brute matching-cut classification (7/8 and 57/64 yes graphs respectively); this is supplementary evidence, not a necessary proof. This reviewed edition changes only status and prior attribution. The mathematical proof is unchanged and no external peer review or formal Lean proof is claimed. 
