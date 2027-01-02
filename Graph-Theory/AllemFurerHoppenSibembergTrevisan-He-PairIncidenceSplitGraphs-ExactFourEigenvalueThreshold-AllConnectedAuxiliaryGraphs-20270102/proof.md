# Exact four-eigenvalue threshold for connected pair-incidence split graphs

2 January 2027. Independently reconstructed and source-checked.

## Abstract

Let H be an arbitrary simple connected graph on c≥3 vertices. Form a split graph G(H) with a clique core on the c vertices, two private leaves per core, and two independent twins adjacent precisely to the endpoints of each edge of H. We prove that q(G(H))=4 exactly when H is complete, and q(G(H))≥5 otherwise. This gives a structural extension of the earlier He construction of an induced-P5-free graph needing at least five distinct eigenvalues, rather than another claim to the already solved Allem–Fürer–Hoppen–Sibemberg–Trevisan Question 5. The mechanism is an exact decomposition by edge-supported eigenvectors of an inverse Gram matrix. It produces a residual quotient on which only two distinct positive Gram eigenvalues are possible, forcing complete cross-block adjacency; positivity on the exceptional spans forces the remaining within-block adjacency.

## 1. Theorem and scope

For a simple graph G write S(G) for the real symmetric matrices with offdiagonal nonzeros exactly on its edges (diagonal unrestricted), and q(G) for the least number of distinct eigenvalues of a matrix in S(G). Let H be a simple connected graph on c≥3 indices. Define G(H) with c clique-core vertices indexed by H, two private pendant leaves attached to each core, and for each edge {i,j} of H two independent vertices with neighborhoods exactly the two core vertices i,j. All noncore vertices are mutually nonadjacent. In particular G(H) is a split graph on 3c+2|E(H)| vertices and is induced-P5-free (a split graph contains no induced 2K2).

**Theorem.** For every connected H on c≥3 vertices,
q(G(H))=4 if H is complete, and q(G(H))≥5 if H is not complete.
Equivalently q(G(H))≤4 if and only if H is complete. No exact value above four is asserted in this generality.

He [H] resolved the original [A, Question 5] with a 29-vertex triangle-core, path-edge auxiliary graph construction and q≥5. Our smaller companion [T] reduces its twin counts, gives a 13-vertex witness based on H=P3 and computes its exact q=5. We import the local four-eigenvalue projector and twin-count reasoning of [T] (reproduced at the needed level below) and extend its sparse inverse argument to arbitrary connected H. In particular neither the first negative four-eigenvalue example nor the first affirmative answer to [A, Question 5] is claimed here.

## 2. Four-eigenvalue and common spectral diagonal reduction

Assume A∈S(G(H)) has at most four distinct eigenvalues. For a private leaf l at core i and l' at any different core j, their unique length-three shortest path through the clique yields (A³)_{ll'}=w_l C_{ij} w_{l'}≠0, while lower powers I,A,A² have zero entry. Here C is the core principal block of A, and w_l is the nonzero leaf edge weight. The symmetric minimal polynomial has degree equal to distinct-eigenvalue count, hence exactly four eigenvalues λ_1<λ_2<λ_3<λ_4 occur. Set p(z)=∏_k(z−λ_k) and let E_λ be the orthogonal projector onto its λ eigenspace. Polynomial interpolation gives
(E_λ)_{ll'}=w_l C_{ij}w_{l'}/p'(λ)≠0.                 (1)
For a leaf with diagonal d_l,
(λ−d_l)E_λ e_l=w_l E_λ e_i.                           (2)
If neither of the two private leaves at i has diagonal equal to an eigenvalue, (2) puts their coordinate vectors in the invariant space ⊕_λ span(E_λ e_i) of dimension at most four. That space also contains e_i,Ae_i,A²e_i. These five vectors are independent: Ae_i has a nonzero coordinate at a different core j outside the first three coordinate vectors; A²e_i has nonzero coordinate w_{l'} C_{ji} at a private leaf of j, where the previous four vanish. Hence a leaf diagonal d_i is an eigenvalue. Then E_{d_i}e_i=0; (1),(2) force the other private leaf at i to have the same diagonal. It cannot be an extreme eigenvalue, since its Rayleigh quotient would make the leaf coordinate an eigenvector despite its nonzero incident edge. Thus d_i∈{λ_2,λ_3}. Also by (1),(2),
(E_λ)_{i,l'}=(λ−d_i) C_{ij}w_{l'}/p'(λ)               (3)
for l' at a different core j.

For any edge {i,j} of H, its two pair-twins x,x' each have an equation
(λ−f_x)E_λ e_x=b_i E_λ e_i+b_j E_λ e_j,
where both b are nonzero and f_x is the diagonal. If neither diagonal belonged to the spectrum, both coordinates would belong to the invariant space ⊕_λ span(E_λ e_i,E_λ e_j), dimension at most six because each core has one zero spectral projection. The space also contains e_i,e_j,Ae_i,Ae_j,A²e_i. These seven vectors are independent: e_i,e_j,e_x,e_{x'} are distinct coordinates; Ae_i,Ae_j each has its own private pendant coordinate new and disjoint from the other's; A²e_i has nonzero coordinate at a private pendant of a third core k (exists since c≥3), where all previous six vanish. Thus some twin diagonal e equals an eigenvalue, necessarily one of λ_2,λ_3 by the extreme Rayleigh argument. Its projector equation at λ=e, paired with a private leaf of third core k and using (3), gives
b_i(e−d_i)C_{ik}+b_j(e−d_j)C_{jk}=0.
If d_i≠d_j exactly one summand vanishes, contradiction. Hence d_i=d_j on all H edges. Connectedness implies all core private leaf diagonals equal a common interior eigenvalue a and E_a annihilates the entire core coordinate space.

Shift A by −aI. Then all private leaf diagonals are zero, one eigenvalue of A is zero, and g(A) annihilates every core coordinate where
g(z)=z³+α z²+β z+γ,   γ≠0
is the monic polynomial of the other three (nonzero) eigenvalues.

Write A=[C W;Wᵀ F] in core/noncore coordinates, with diagonal F of entries f_x. Write B_x for column x of W. Set
K=WWᵀ, J=Σ_{x:f_x=0} B_x B_xᵀ, L_*=K−J.
The private zero-diagonal leaf weights make J positive definite, hence K positive definite. As in [T, §4], the noncore-by-core block of g(A) supplies
B_xᵀ[C²+K+(f_x+α)C+(f_x²+α f_x+β)I]=0.
For private leaves this gives each row of
K=−C²−α C−β I.                                      (4)
Subtracting when f_x≠0 shows
(C+(f_x+α)I)B_x=0.                                  (5)
The core-by-core block gives
C³+CK+KC+WFWᵀ+α(C²+K)+βC+γ I=0.
Use (4) to cancel C(C²+K+αC+βI), commute C and K by (4), and use (5) on every nonzero-diagonal column. This leaves exactly
(C+αI)J=−γ I.                                       (6)
Thus J is invertible, C=−αI−γ J^{-1}, and J^{-1} has every offdiagonal nonzero (because C is a clique block and γ≠0). Both K and J have all offdiagonal entries zero outside edges of H, by the cross-column supports. In particular J,K,C are symmetric and commute, K being the polynomial (4) in C and C the inverse-affine expression (6) in J.

For a path H, (6) implies J is irreducible tridiagonal, and (5) rules out every f_x≠0 since a pair-supported eigenvector would contradict an external adjacent row. For general H, pair-supported eigenvectors need not be excluded; instead we use the following exact decomposition.

## 3. Exceptional edge-supported eigenspaces

An exceptional column means B_x with f_x≠0. It cannot be a private leaf (all leaf diagonals zero), so it has support exactly two endpoints of an H edge. By (5),(6) every exceptional column is an eigenvector of J, with a positive eigenvalue.

Let H_e be the simple auxiliary graph whose edges are the support pairs of exceptional columns. This may have no edges and is a subgraph of H. Its connected components partition the core into blocks U (including singletons). For each nontrivial component let E_U be the span of all exceptional columns on its edges, viewed as supported on U.

All exceptional columns on a nontrivial component share the same eigenvalue of J. To prove this, first consider two columns with different edge supports sharing just one endpoint. Their inner product equals the nonzero product at that endpoint, so they cannot have different eigenvalues of a real symmetric J. Next consider columns with the same edge support {i,j}. If they had different eigenvalues, they would be orthogonal, nonzero, and hence span the entire two-dimensional coordinate plane on {i,j}. That plane would be J-invariant, as would its orthogonal complement by symmetry. Consequently J^{-1} would have no nonzero cross entries between that pair and the remaining cores, impossible because c≥3 and J^{-1} is dense offdiagonal. This excludes different eigenvalues in the same edge support as well. A connected edge set is linked by a sequence of incident edge supports, hence all exceptional columns in U share an eigenvalue j_U>0. Their span E_U is J-invariant and J acts there as j_U times identity.

Using one exceptional column for each edge in a spanning tree of U yields |U|−1 independent vectors: in a linear dependence, consider a leaf coordinate of the tree, where only its one incident edge column contributes and has a nonzero entry; its coefficient is zero, and repeat. Thus dim E_U≥|U|−1. It cannot equal |U|, because then the entire coordinate subspace on U would have J scalar. If U is proper, symmetry makes its orthogonal complement invariant and J^{-1} has zero cross entries, impossible. If U is the whole core, J and its inverse would both be scalar, also impossible. Therefore
dim E_U=|U|−1.                                      (7)
Choose a real unit vector v_U supported on U spanning its orthogonal complement within that coordinate block. Every entry of v_U on U is nonzero: its inner product with each chosen edge column is zero, a linear relation with two nonzero coefficients between the corresponding entries; a zero at one vertex propagates along connected H_e[U] to all, contrary to its unit norm.

For a singleton U={i}, set E_U={0}, v_U=e_i. The total exceptional span E is the orthogonal direct sum of the E_U because their coordinate supports are disjoint, and its orthogonal complement L=E^⊥ has orthonormal basis the v_U over all components. Both E and L are J-invariant (E consists of J eigenvectors, J symmetric), and C,K preserve these spaces by (4),(6). More strongly the individual E_U are preserved and scalar for J,C,K. The positive semidefinite L_*=K−J is precisely the sum of the outer products of exceptional columns; it vanishes on L and is positive definite on each E_U of positive dimension. Since K and J act as scalars on E_U, so does L_*, with a strictly positive scalar ε_U there. It has no mixing across blocks. Explicitly
J|_{E_U}=j_U I, (K−J)|_{E_U}=ε_U I with ε_U>0 for nontrivial U, and (K−J)|_L=0.                     (8)
No assumption of orthogonality of individual exceptional columns inside a component is needed.

## 4. Residual spectrum and completeness of H

Let y∈L. The vector Wᵀ y in the noncore space has zero entry at every exceptional column, because y is orthogonal to all B_x with f_x≠0. Thus F Wᵀ y=0. On L, K=J by (8); both leave L invariant. The subspace consisting of core L and noncore WᵀL is A-invariant: A maps a core y∈L to (Cy,Wᵀ y), and the noncore vector Wᵀ y to core K y=Jy and noncore F Wᵀ y=0. Since J positive definite, the normalized map Wᵀ(J|_L)^{-1/2} is an isometry from L into the noncore space, because for y,z∈L their inner products after the map are computed by K|_L=J|_L. In these orthonormal coordinates the invariant restriction is
[ C|_L  (J|_L)^{1/2}; (J|_L)^{1/2}  0 ].
Commutation and symmetric diagonalization of C|_L,J|_L split this restriction into two-by-two blocks with determinant −j<0 for each eigenvalue j>0 of J|_L. Their eigenvalues consist of one positive and one negative, and all belong to the three nonzero eigenvalues of A. Among three nonzero real numbers with both signs there are only two choices of an opposite-sign pair. Their products determine the possible positive j. Hence J|_L has at most two distinct eigenvalues.

It follows that on L there are real constants u,v with v≠0 such that
(J|_L)^{-1}=u I_L+v J|_L.                             (9)
If two distinct positive eigenvalues occur, v is the nonzero slope of their reciprocal interpolation, specifically v=−1/(j_1 j_2). If just one occurs, choose v=−1/j² and u=2/j. The space L is nonzero since each component has a residual unit vector.

Represent J|_L by its symmetric matrix Q in the orthonormal block basis v_U. The full J is the orthogonal direct sum of scalar j_U on E_U and Q on L; J^{-1} similarly has scalar j_U^{-1} on E_U and Q^{-1} on L. For distinct components U,V and i∈U,j∈V, the cross entries are
(J^{-1})_{ij}=(Q^{-1})_{UV} v_U(i)v_V(j), 
J_{ij}=Q_{UV} v_U(i)v_V(j).
Both residual vector factors are nonzero. Since J^{-1} has every offdiagonal nonzero, (Q^{-1})_{UV}≠0. From (9) on the offdiagonal, Q_{UV}=v^{-1}(Q^{-1})_{UV}≠0. Therefore J_{ij}≠0 for every such i,j, forcing every cross-component pair to be an edge of H.

For a nontrivial component U the within-block restriction of the full J is
J_{UU}=j_U(I_U−v_U v_Uᵀ)+Q_{UU} v_Uv_Uᵀ.
For i≠j in U, its entry is (Q_{UU}−j_U)v_U(i)v_U(j). If Q_{UU}≠j_U, every offdiagonal there is nonzero, again forcing every pair in U to belong to H. If Q_{UU}=j_U, the block J_{UU}=j_U I_U is diagonal. But by (8) the corresponding within-block part of K−J is ε_U(I_U−v_Uv_Uᵀ) with ε_U>0; its offdiagonal entries are all nonzero because every v_U entry in U is nonzero. Therefore every offdiagonal entry of K_{UU} is nonzero in this case, also forcing every pair in U to belong to H. Singletons have no internal pairs.

We have proved that every pair of distinct cores lies in E(H), either within or across exceptional components. This says H is complete. It includes the case of no exceptional columns, when every block is a singleton and (9) immediately forces full J support. Thus if H is connected and noncomplete, q(G(H))≥5.

## 5. Exact four-eigenvalue realization for complete H

Suppose H=K_c. Choose real a,b,p>0 with a>(c−2)b and set
K=aI+b 11ᵀ,
where 1 is the all-ones vector of length c. The eigenvalues of K are a (multiplicity c−1) and a+bc (multiplicity one), both positive.

Construct W as follows. At each edge {i,j} of H its two independent twins each have equal positive weight sqrt(b/2) at both i,j; these columns supply offdiagonal b and diagonal b per incident edge. At the two private leaves of core i put equal weights sqrt((a−(c−2)b)/2), positive by the chosen inequality. The resulting diagonal is (c−1)b + a−(c−2)b = a+b, so WWᵀ=K exactly. Set F=0 and C=pI−K/p. Its offdiagonal entries all equal −b/p≠0, giving A=[C W;Wᵀ 0]∈S(G(H)).

As before the active block with orthonormal noncore image of Wᵀ K^{-1/2} is [C K^{1/2};K^{1/2} 0]. Its two-by-two modes have eigenvalues p and −k/p for k∈{a,a+bc}, since these have sum p−k/p and product −k. Other noncore vectors in ker W give eigenvalue zero; this kernel is nontrivial since the number of noncore vertices is 2c+2|E(H)|>c. The exact distinct spectrum consists of four values 0,p,−a/p,−(a+bc)/p. The unique shortest leaf-to-leaf length-three path obstruction in §2 gives q≥4, so q(G(H))=4. This proves the theorem.

## 6. Antecedents and verification scope

[A] L. E. Allem, M. Fürer, C. Hoppen, L. S. Sibemberg, V. Trevisan, *On the minimum number of distinct eigenvalues of matrices associated with cographs*, Special Matrices 14(1), 20250070, November 30, 2026, DOI https://doi.org/10.1515/spma-2025-0070 . The actual §4 Question 5 explicitly reduces the remaining open forbidden-induced-subgraph question to an induced-P5-free graph with q≥5.

[H] He, *An induced-P5-free graph forcing at least five distinct eigenvalues*, WRS-P003517 v1, December 5, 2026, https://worldresearchstate.com/research/papers/WRS-P003517/v/1/ . Actual Theorem 1/Corollary 1 supplies a 29-vertex split graph on a triangle core with four private leaves and seven independent twins per core-path edge, q≥5; thus already resolves [A, Question 5]. This paper explicitly credits the affirmative construction and its spectral projection mechanism; no first Q5 answer is claimed.

[T] Our separate smaller exact witness on thirteen vertices, January 2, 2027, immutable main proof https://github.com/blakestone-x/math/blob/43b998ff81ebd0e625d30d3b130b914a37f4de9c/Graph-Theory/AllemFurerHoppenSibembergTrevisan-P5FreeMinimumDistinctEigenvalues-Question5-ExactThirteenVertexSplitGraph-20270102/proof.md . Uses two private leaves/core, two pair-twins per edge of path P3, exact q=5. Its dimension-count and cubic projector arguments are reproduced in §2. The present theorem's additional step is the general exceptional-component analysis and residual spectral classification for any connected auxiliary H.

The result is a characterization of the threshold q≤4 within this connected pair-incidence split family. We make no assertion here that every split graph satisfies q≤5 or that q is unbounded on split graphs, nor a precise value for each noncomplete H, nor a minimal-order counterexample. Independent root, prior and comb cold mathematical reconstructions all reported HARD. Current scoped dual gate over native AIRR 5,394 and WRS 14,045 at 14:40 UTC plus direct/Hexagon searches identified [H] as the exact earlier existence answer, but actual [H] pp.1–5 uses only the 29-vertex triangle with path pair supports, leaves exact q/minimum order open, and gives no connected-auxiliary iff classification. Nearest other retrieved papers concern the fixed adjacency spectrum of split graphs or unrelated twin/forcing parameters. The new exact connected-family threshold is distinct; this is not a global priority claim.
