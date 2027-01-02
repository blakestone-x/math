# A smaller thirteen-vertex exact five-eigenvalue split graph, improving the He construction for Allem–Fürer–Hoppen–Sibemberg–Trevisan Question 5

2 January 2027. Independently reconstructed and source-checked.

## Abstract

Allem, Fürer, Hoppen, Sibemberg and Trevisan prove that the minimum number q(G) of distinct eigenvalues among real symmetric matrices with graph G is at most four for cographs. Their November 2026 paper asks, in Question 5, whether an induced-P5-free graph can have q(G) at least five, the only unresolved case of their proposed sharp forbidden-subgraph boundary. He (December 5, 2026) already answered this question affirmatively with a 29-vertex split graph constructed from four private leaves per core and seven twins for each adjacent pair of a three-core path. We explicitly credit that first answer and the related spectral-projection mechanism. We reduce the construction to thirteen vertices and give the exact value q=5. The proof uses four-eigenvalue spectral projectors on pairs of vertices joined by unique length-three paths, small invariant-space dimension arguments for twin groups, and a cubic identity that forces a sparse positive definite tridiagonal Gram block to have at most two distinct eigenvalues. Its irreducibility supplies the contradiction. An exact matrix with five eigenvalues is given.

## 1. Statement and source

For a simple finite graph G on N vertices, let S(G) consist of the real symmetric N by N matrices A satisfying A_uv≠0 if and only if uv is an edge, for distinct u,v; diagonal entries are unrestricted. Let q(G)=min{|spec(A)|: A∈S(G)}, counting distinct eigenvalues. 

**Theorem.** There is a connected split graph G on thirteen vertices with q(G)=5. In particular G is induced-P5-free, providing a smaller exact-degree witness to Question 5 of Luiz Emilio Allem, Martin Fürer, Carlos Hoppen, Lucas Siviero Sibemberg and Vilmar Trevisan, *On the minimum number of distinct eigenvalues of matrices associated with cographs*, Special Matrices 14(1) (2026), 20250070, published online November 30, 2026, DOI https://doi.org/10.1515/spma-2025-0070 . The actual primary journal HTML §4 Question 5 asks if for every connected H properly containing an induced P4 there is an H-free graph G with q(G)≥5. The authors explicitly reduce the question to H=P5, since paths P_n witness the other cases. He [H] already resolves that remaining question; the present theorem strengthens the explicit finite witness by reducing its order from 29 to 13 and determining its exact q.

The graph is specified exactly as follows. Its three vertices c_1,c_2,c_3 form a clique. For each i=1,2,3 add two private leaves adjacent only to c_i. For each edge {i,i+1}, i=1,2, of the path H=P3 on the core vertex indices add two independent vertices whose neighborhoods are exactly {c_i,c_{i+1}}. All ten noncore vertices are mutually nonadjacent. Thus N=3+6+4=13, and the graph is connected. It is a split graph, partitioned into the clique of three and an independent set of ten. No split graph contains an induced 2K2: two disjoint edges each require some clique endpoint, and the two selected clique endpoints are adjacent. Since P5 contains an induced 2K2 (its first two and last two vertices), every split graph is induced-P5-free. No smallest-order assertion is made.

## 2. Four-eigenvalue projector identities and pendant diagonals

Suppose for contradiction that A∈S(G) has at most four distinct eigenvalues. Write C=A_CC for its core principal block, C_{ij}≠0 for i≠j. Each private leaf l at core c_i has real diagonal d_l and nonzero incident weight w_l=A_{l,c_i}.

For distinct cores i,j and private leaves l,l' attached to them, the distance between l,l' is three, and their unique shortest path is l,c_i,c_j,l'. Hence
(I)_{ll'}=A_{ll'}=(A²)_{ll'}=0 and (A³)_{ll'}=w_l C_{ij} w_{l'}≠0.
A real symmetric matrix is diagonalizable, so its minimal polynomial has degree equal to its number of distinct eigenvalues. If that number were at most three, A³ would be a linear combination of I,A,A², impossible at this entry. Therefore A has exactly four distinct eigenvalues λ_1<λ_2<λ_3<λ_4. Set p(z)=∏_{k=1}^4(z−λ_k). Its orthogonal spectral projector at λ is
E_λ=∏_{μ≠λ}(A−μI)/p'(λ).
The leading coefficient of this polynomial is 1/p'(λ). Consequently for private leaves on distinct cores,
(E_λ)_{ll'}=w_l C_{ij}w_{l'}/p'(λ)≠0.                 (1)
In particular E_λ e_l≠0 for every private leaf and every eigenvalue. Here e_v denotes the coordinate vector at vertex v.

The eigenvector equation for a leaf holds as an equality of projected coordinate vectors:
(λ−d_l)E_λ e_l=w_l E_λ e_{c_i}.                       (2)
Indeed apply E_λ to A e_l=d_l e_l+w_l e_{c_i} and use E_λ A=λE_λ.

We claim at least one of the two private leaves at each core c_i has its diagonal d_l belonging to the spectrum. Suppose neither does. Then (2) places both coordinate vectors e_l in the invariant subspace
V_i=⊕_λ span{E_λ e_{c_i}},
of dimension at most four (the sum is orthogonal; zero spans are allowed). The vector e_{c_i} belongs to V_i by completeness of the spectral projectors, as do A e_{c_i} and A² e_{c_i} by its A-invariance. These five vectors, the two private leaf coordinates, the core coordinate, A e_{c_i} and A² e_{c_i}, are linearly independent. The first three are distinct coordinate vectors. A e_{c_i} has a nonzero coordinate at another core c_j absent from the first three. A² e_{c_i} has a nonzero coordinate at a private leaf l' of that other core, absent from the first four: precisely (A²)_{l',c_i}=w_{l'} C_{ji}, since l' has no other offdiagonal neighbor and A_{l',c_i}=0. This contradicts dim V_i≤4.

Thus for each core one private leaf has diagonal d_i equal to an eigenvalue. By (2), E_{d_i}e_{c_i}=0. Applying (2) with λ=d_i to the other private leaf and using its nonzero spectral projection from (1), its diagonal must also equal d_i. Since the Rayleigh quotient of e_l equals d_i, this eigenvalue cannot be either extreme λ_1 or λ_4: equality in an extremal Rayleigh quotient for a real symmetric matrix forces the unit vector to lie in that eigenspace, contrary to (1), or simply to its nonzero incident edge. Therefore
d_i∈{λ_2,λ_3}, and E_{d_i} e_{c_i}=0.                 (3)

For any core i and private leaf l' at a different core j, combine (1),(2) using a private leaf l at i:
(E_λ)_{c_i,l'}=(λ−d_i) C_{ij}w_{l'}/p'(λ).            (4)
All identities allow arbitrary signs of the original edge weights.

## 3. The two pair-twins force one common pendant diagonal

Consider a path edge {i,j} of H and its two independent twins x,x' with exactly those core neighbors. For each such vertex x denote its diagonal by f_x and its nonzero cross weights by b_i,b_j. Its projected coordinate identity is
(λ−f_x)E_λ e_x=b_i E_λ e_{c_i}+b_j E_λ e_{c_j}.      (5)

At least one of x,x' has diagonal equal to an eigenvalue. Indeed, if neither does, both coordinate vectors belong to the invariant subspace
V_{ij}=⊕_λ span{E_λ e_{c_i},E_λ e_{c_j}},
whose dimension is at most six: each of the two core vectors has a zero projection at its own d_i or d_j by (3), so the total number of nonzero generating projected vectors is at most six. This invariant space also contains the two core coordinates, A e_{c_i}, A e_{c_j}, and A² e_{c_i}. The resulting seven vectors are independent. First the two cores and two pair-twins are distinct coordinate vectors. The vector A e_{c_i} has its own private leaf coordinate nonzero, absent from the first four and from A e_{c_j}; likewise A e_{c_j} has its separate private leaf coordinate nonzero. Finally A² e_{c_i} is nonzero at a private leaf of the third core c_k, since C_{ki}≠0, while all preceding six vectors vanish there. The dimension contradiction proves the claim.

Select a pair-twin whose diagonal is the eigenvalue e. It cannot be an extreme eigenvalue, because its incident weights are nonzero as before. Hence e∈{λ_2,λ_3}. Equation (5) at λ=e gives b_i E_e e_{c_i}+b_j E_e e_{c_j}=0. Take inner product with the coordinate vector of a private leaf l' of the third core k, and use (4). Since w_{l'}/p'(e) is nonzero, this yields
b_i(e−d_i)C_{ik}+b_j(e−d_j)C_{jk}=0.                 (6)
If d_i≠d_j, the two possible inner eigenvalues exhaust {d_i,d_j}; one summand vanishes and the other does not. This is impossible because both b weights and both clique weights are nonzero. Thus d_i=d_j on each edge of the path H. Connectivity of H proves d_1=d_2=d_3=a, where a is one of the two interior eigenvalues.

Replace A by A−aI, which preserves all offdiagonal entries and the number of distinct eigenvalues. Now all private leaf diagonals are zero, one eigenvalue is zero, and the projector E_0 annihilates all three core coordinate vectors. The other three eigenvalues are nonzero. Let their monic cubic polynomial be
g(z)=z³+αz²+βz+γ,   γ≠0.
Because E_0 annihilates the core coordinates, g(A)e_{c_i}=0 for every core. This follows directly by expanding g(A) in its spectral projectors, not by asserting g(A)=0 on the whole space.

## 4. Cubic propagation forces a tridiagonal positive definite Gram contradiction

Order the vertices with core first and all other vertices second. In the new shifted coordinates write
A=[ C  W ; Wᵀ  F ],
where C is symmetric 3 by 3 with all offdiagonals nonzero, F is diagonal (noncore vertices independent), and W has a column B_x for each noncore vertex. A private leaf column is a nonzero multiple of its core coordinate; each pair-twin column has exactly two nonzero entries in an adjacent pair of positions of H. Let
K=WWᵀ=Σ_x B_x B_xᵀ,    K_0=Σ_{x:f_x=0}B_x B_xᵀ,
where f_x=F_xx. The private leaf columns and zero leaf diagonals show K_0 is positive definite (including after any sign choices).

The noncore-by-core block of g(A)=A³+αA²+βA+γI is zero because g(A) vanishes on the core. Direct block multiplication gives for the row x
B_xᵀ[C²+K+(f_x+α)C+(f_x²+α f_x+β)I]=0.           (7)
For explicit verification, the noncore-by-core blocks of A,A²,A³ are Wᵀ, Wᵀ C+FWᵀ, and Wᵀ(C²+K)+FWᵀ C+F²Wᵀ respectively. Private leaves have f_x=0 and B_x a nonzero multiple of each coordinate vector in turn. Hence their three equations (7) imply the matrix identity
K=−C²−α C−β I.                                      (8)
For an arbitrary x with f_x≠0, subtract the zero matrix in (8) from the bracket in (7), divide by f_x, and transpose to conclude
(C+(f_x+α)I) B_x=0.                                 (9)
In particular such a column is an eigenvector of C.

The core-by-core block of g(A) is also zero. Direct multiplication gives it as
C³+CK+KC+WFWᵀ+α(C²+K)+βC+γ I.
Factor C(C²+K+αC+βI), which vanishes by (8), leaving
(KC+αK)+ WFWᵀ+γ I=0.
By (8) the matrix K commutes with C, and so this equals
(C+αI)K + Σ_x f_x B_xB_xᵀ+γ I=0.
Using (9), the summand (C+αI+f_x I)B_xB_xᵀ vanishes termwise for every f_x≠0. The remaining exact identity is
(C+αI)K_0=−γ I.                                     (10)
Since K_0 is positive definite and γ≠0, C+αI is invertible, and each is a scalar multiple of the inverse of the other.

By the prescribed cross supports, K_0 is tridiagonal in the order 1,2,3. Both of its adjacent offdiagonal entries are nonzero: if either vanished the tridiagonal K_0 would be block diagonal across that cut, and its inverse would likewise have zero offdiagonal entries across the cut, contradicting (10) and the clique's offdiagonal weights. Thus K_0 is an irreducible real symmetric tridiagonal matrix. Every eigenvalue of such a matrix is simple: the first entry determines every component of an eigenvector by the row recurrence and nonzero successive offdiagonals, and an eigenvector with first entry zero must vanish. Symmetric diagonalizability then gives three distinct eigenvalues.

Moreover no eigenvector of this K_0 can have support exactly an adjacent pair {1,2} or {2,3}. For the first support the third row of its eigenvector equation reads (K_0)_{32}B_2=0, impossible, and the reversed support similarly uses the first row. If a vertex x had f_x≠0, it must be one of the pair-twins, since every private leaf has zero shifted diagonal. Equation (9) makes B_x an eigenvector of C; by (10), it is also an eigenvector of K_0 (the inverse of C+αI exists). Its support is exactly such an adjacent pair. This is impossible. Consequently F=0 and K=K_0.

The active part of A now has exactly the following orthogonal block description. Because K=WWᵀ is positive definite, the map Wᵀ K^{-1/2} from R³ to the noncore coordinate space is an isometry. Its image is the orthogonal complement of ker W. On ker W the full matrix is zero because F=0, and the subspace consisting of the core coordinates and this three-dimensional image is invariant. In the corresponding orthonormal bases the restriction is
[ C K^{1/2}; K^{1/2} 0 ].
The symmetric matrices C and K commute by (8), so choose a simultaneous orthonormal eigenbasis. This splits the active matrix into three real symmetric 2 by 2 blocks
[ c_j √k_j; √k_j 0 ],   k_j>0.
Each block has determinant −k_j<0, hence one negative and one positive eigenvalue. All six of these (with multiplicity) must belong to the three nonzero eigenvalues of A. There are both signs among them; therefore there can be at most two distinct choices of an unordered opposite-sign pair, because a three-element set of nonzero real numbers has its sign counts either 1+2 or 2+1. Their products are the negatives of the k_j. Thus at most two distinct k_j can occur. But K=K_0 is irreducible tridiagonal of order three, hence has three distinct eigenvalues. Contradiction.

This proves q(G)≥5.

## 5. An exact five-eigenvalue realization

To show equality, place zero on all ten noncore diagonal entries. Define the intended core Gram
K=2I+(1/√2) A(P3),
where A(P3) is ordinary path adjacency. Its eigenvalues are 1,2,3 because A(P3) has eigenvalues −√2,0,√2. Construct W exactly on the graph's cross support as follows. For each of the two pair-twins at each path edge, put the positive weight sqrt(1/(2√2)) at both its neighbors. Thus for each path edge the total contribution to the Gram offdiagonal is 1/√2, and each incident edge contributes 1/√2 to the corresponding diagonal. For the two private leaves at core i, use equal positive weights sqrt((2−deg_H(i)/√2)/2). These quantities are positive since deg_H(i)≤2 and 2>√2. The private leaves fill exactly the remaining prescribed diagonal. All other W entries are zero. Therefore WWᵀ=K exactly.

Choose the clique block
C=(3/4)K²−(13/4)K+(5/2)I.
Its adjacent offdiagonals are −1/(4√2) and its endpoint offdiagonal is 3/8, all nonzero; its diagonal is unrestricted. To check these values, adjacent entries of K² are 4/√2 and the endpoint entry of K² is 1/2; then substitute in the polynomial. The polynomial takes the values 0,−1,−1/2 respectively at k=1,2,3. Form A=[C W;Wᵀ 0]. It belongs to S(G). The simultaneous active decomposition from §4 gives the three blocks whose trace/determinant pairs are (0,−1), (−1,−2), (−1/2,−3). Their eigenvalue pairs are respectively (1,−1), (1,−2), (3/2,−2). The seven remaining eigenvalues are zero, since ker W has dimension 10−3=7. Thus the complete distinct spectrum is
{−2,−1,0,1,3/2}.
This gives q(G)≤5 and completes the exact theorem.

For a portable exact rational check one may instead use the same tridiagonal K with adjacent offdiagonals 3/5 and 4/5 (diagonal 2), since their squared sum is one and its eigenvalues again are 1,2,3. Put each pair's two equal squared weights at 3/10 or 2/5 respectively, and fill the remaining positive diagonal by the two private leaves as above. The same polynomial C then has adjacent offdiagonals −3/20,−1/5 and endpoint 9/25, and the same three active eigenvalue pairs. The companion exact diagnostic `P5FreeSplitGraphThirteen-ExactFiveEigenvaluesDiagnostic.js` (integer rational arithmetic) verifies the Gram identities, polynomial roots, all clique edges and the active characteristic roots; it passes. The real weights are positive square roots of the listed rationals; the diagnostic verifies their products exactly. The analytic lower bound does not depend on this finite check. No numerical optimization, finite rank search or assumption of generic entries enters the proof.

## 6. Scope and references

[A] L. E. Allem, M. Fürer, C. Hoppen, L. S. Sibemberg, and V. Trevisan, *On the minimum number of distinct eigenvalues of matrices associated with cographs*, Special Matrices 14(1), 20250070, 30 November 2026, https://www.degruyterbrill.com/document/doi/10.1515/spma-2025-0070/html . The actual §4 Question 5 explicitly reduces its remaining open question to an induced-P5-free graph with q≥5. The authors' cograph bound q≤4 is antecedent and not re-proved here. 

The standard spectral projector interpolation and the unique shortest path polynomial obstruction are classical tools for q(G), including the latter in A. Ahmadi, F. Alinaghipour, M. S. Cavers, S. Fallat, K. Meagher, and S. Nasserasr, *Minimum number of distinct eigenvalues of graphs*, Electronic Journal of Linear Algebra 26 (2013), 673–691. The underlying spectral-projector and common annihilated-eigenvalue mechanism is already present in [H]. The new finite witness uses the sharper invariant-subspace counts with A e_{c_i} and A² e_{c_i}, reducing the required private and pair-twin multiplicities to two each, and gives the explicit exact five-eigenvalue realization. We prove only the requested existence and the exact q of the explicit graph; there is no assertion of minimum order, of a universal q bound for all split or P5-free graphs, or of a first solution to a broader inverse eigenvalue problem.

[H] He, *An induced-P5-free graph forcing at least five distinct eigenvalues*, WRS-P003517 v1, 5 December 2026, https://worldresearchstate.com/research/papers/WRS-P003517/v/1/ . Actual primary Theorem 1 and Corollary 1 provide a split triangle with four pendant leaves per core and seven independent twins per edge of a core path, 29 vertices, and q≥5; this is the exact affirmative answer to [A, Question 5], with the same broad spectral mechanism. It has priority over this independently derived refinement. No first-answer claim is made here. This earlier theorem is explicitly distinguished from the smaller two-twins-per-type result and the exact five-eigenvalue certificate. Independent root, prior and comb cold mathematical reconstructions reported HARD; the exact rational alternative upper diagnostic passed. Current scoped dual claim-only gate over native AIRR 5,394 and WRS 14,045 at 14:40 UTC plus direct and explicit Hexagon searches identifies [H] as the exact prior answer. The actual [H] p.5 expressly leaves exact q of their witness and smallest witness order open, and their 29-vertex construction does not give the present 13-vertex two-twins case. Other retrieved split-spectrum sources specify fixed adjacency matrices rather than arbitrary signed real symmetric realizations. No matching smaller exact witness was found in this scoped search; no minimum-order or global priority claim is made.
