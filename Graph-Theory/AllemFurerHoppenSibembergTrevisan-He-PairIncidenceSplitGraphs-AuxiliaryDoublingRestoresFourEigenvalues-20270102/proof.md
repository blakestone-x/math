# Auxiliary doubling restores four eigenvalues in every pair-incidence split graph

2 January 2027. Candidate for independent mathematical reconstruction.

## 1. Statement

For a finite graph G let q(G) be the minimum number of distinct eigenvalues of a real symmetric matrix with unrestricted diagonal and offdiagonal nonzeros precisely on its edges. Let H be any finite simple graph. Define G(H) by taking a clique core with one vertex for each vertex of H, adding two private pendant leaves at each core, and adding two independent vertices for each edge {i,j} of H, each adjacent exactly to core vertices i,j. All noncore vertices are mutually nonadjacent. This is the split pair-incidence family of our two earlier companions. In particular even if H is disconnected, G(H) is connected whenever H has at least one vertex.

**Theorem.** For every finite simple connected graph H of order c≥2, let H⊔H denote the disjoint union of two copies of H. Then
q(G(H⊔H))=4.
In particular for every connected noncomplete H of order c≥3 our connected-family theorem [C] gives q(G(H))≥5, while q(G(H⊔H))=4. The connectedness hypothesis in that threshold theorem is therefore essential, even though the actual split graphs G(H) and G(H⊔H) are both connected.

The earlier He counterexample [H] to [A, Question 5] on induced-P5-free graphs with q≥5 is fully credited; this theorem is an exact doubling construction in the related pair-incidence family, not a new answer to that already solved question. No assertion of a classification of arbitrary disconnected H is made.

## 2. Spectral parameters and the desired Gram matrices

Write A_H for the ordinary adjacency matrix of H on c vertices. By Perron–Frobenius for irreducible nonnegative matrices, since H is connected, its largest eigenvalue θ_1 is simple and has a normalized eigenvector v with every entry positive. Let θ_2 be its second largest eigenvalue (counting multiplicity), so θ_2<θ_1. Choose a fixed t with θ_2<t<θ_1 and set
M=(A_H−t I)/(θ_1−t).
Then M is real symmetric, has top eigenvalue 1 with normalized positive v, and all other eigenvalues m are strictly negative. Its offdiagonal nonzeros are positive and precisely the edges of H. Let P_m denote the orthogonal projector onto each distinct negative eigenvalue, so
I=vvᵀ+Σ_{m<0} P_m.
Choose a fixed a>0 so small that
  1/a+M_{ii} > Σ_{j≠i}|M_{ij}|  for every i;
  (1+a)v_i v_j/a > M_{ij} for every i≠j.
This is possible because the number of entries is finite and every v_i is positive. The second condition also holds for M_{ij}=0 automatically. In particular the first condition on each row makes 1/a+M_{ii}>0.

Choose a sufficiently small δ>0 (further finite avoidance below), and define b=1+δ/a>1. On the first and second copies of H, respectively, require the cross-Gram blocks
K_U=a I+δ M,       K_V=(b−1)I+δ M.
Both are strictly diagonally dominant with positive diagonal: for K_V this follows by multiplying the first displayed strict inequality by δ and using b−1=δ/a; for K_U it follows for small δ from the positive fixed a. Thus they are positive definite, either by the elementary quadratic-form diagonal-dominance bound or by their eigenvalues. At a common negative eigenvalue m of M put
k=a+δm>0,    l=b−1+δm>0.
Then k<a and l<b−1. At the Perron eigenvector v, the Gram eigenvalues are
k_top=a+δ=ab,   l_top=b−1+δ=(1+a)(b−1).
The exact identity
1+l=b+k−a
holds on every negative eigenspace.

For each copy, realize the prescribed Gram matrix by the cross columns of G(H⊔H). For an edge ij of H the two associated independent twins have equal positive weight sqrt(δ M_{ij}/2) at both neighbors; their total Gram contribution is offdiagonal δ M_{ij} and diagonal δ M_{ij} at each endpoint. The two private leaves at each i share the remaining positive diagonal budget, each with weight sqrt((K_{ii}−Σ_{j≠i}δ M_{ij})/2). All these weights are strictly positive by diagonal dominance. Put zero elsewhere. This produces real rectangular matrices W_U,W_V with W_U W_Uᵀ=K_U, W_V W_Vᵀ=K_V and exactly the required offdiagonal cross support. In the full core/noncore matrix form, W=diag(W_U,W_V). Choose diagonal 0 for every noncore vertex of copy U and diagonal 1 for every noncore vertex of copy V. Write their union diagonal as F.

## 3. Construct the clique block and verify every edge

The clique block C on the 2c cores is
C=[ C_U  B ; Bᵀ  C_V ],
where the two diagonal blocks are
C_U=I−K_U+(b−1)(1+a) vvᵀ,
C_V=K_V−ab vvᵀ,
and the offdiagonal block, using the common labeling of the copies, is the symmetric matrix
B=Σ_{m<0} h_m P_m,
h_m=sqrt((a−k)(k+b)) with k=a+δm.
Each scalar h_m is positive and real. It is zero on the omitted Perron mode (equivalently Bv=0). 

On copy U, for i≠j,
(C_U)_{ij}=δ[-M_{ij}+(1+a)v_i v_j/a]>0
by the fixed choice of a. On copy V,
(C_V)_{ij}=δ M_{ij}−ab v_i v_j<0
for sufficiently small δ, since ab=a+δ→a>0 and each v_i v_j>0. Thus both diagonal blocks have all required core clique edges, even where H has nonedges.

It remains to check every entry of the cross-core block B is nonzero, including B_{ii} which represents an edge between distinct core vertices in the two copies. By the definition b=1+δ/a,
B_{ij}/sqrt(δ)=
  Σ_{m<0} (P_m)_{ij} sqrt(−m) sqrt(a+1+δ(m+1/a)).     (1)
For δ in an open interval around zero the square roots in this expression have a real analytic choice with positive value at zero. These analytic functions of δ are linearly independent as m runs over the distinct negative eigenvalues: their Taylor coefficients of orders r=0,...,q−1 (where q is their number) are a common nonzero factor in each row times (m+1/a)^r. The common factor is binomial(1/2,r)(a+1)^{1/2−r}, which is nonzero for every nonnegative integer r. The slopes m+1/a are distinct, and the resulting Vandermonde matrix is invertible. This proof also covers a slope zero, because the constant term is retained and the usual Vandermonde determinant need only distinct slopes. Repeated eigenvalues have already been grouped as a single projector P_m.

For fixed i,j not all of the coefficients (P_m)_{ij} can vanish: their sum is (I−vvᵀ)_{ij}, which is −v_i v_j≠0 if i≠j, and 1−v_i²>0 if i=j (c≥2 and every entry of the unit v positive). Multiplication by sqrt(−m) preserves nonzero coefficients. Thus the analytic expression (1) is not identically zero. There are finitely many i,j; for each nonzero analytic germ some Taylor coefficient is first nonzero, so the germ is nonzero for all sufficiently small positive δ. Choosing δ sufficiently small for all these entries simultaneously yields B_{ij}≠0 everywhere. This is a full existence argument with strict analytic inequalities, not a numerical genericity assertion.

With this choice, the complete real symmetric matrix
A=[ C W; Wᵀ F ]
belongs exactly to S(G(H⊔H)): all offdiagonal clique entries are nonzero, W has exactly the private/pair incidence support, and the noncore block is diagonal.

## 4. Exact four-eigenvalue spectrum

For each copy, W_qᵀ K_q^{-1/2} from its core space to its noncore space is an isometry, because W_q W_qᵀ=K_q. The orthogonal complement of its range is ker W_q, invariant under the noncore diagonal F, which is a scalar on that copy. There the full A acts as 0 on copy U and as 1 on copy V. Both these kernel dimensions are positive, since each copy has at least 2c noncore vertices and W_q has rank c. On the complementary active subspace, ordered as (core U, core V, active noncore U, active noncore V), A is represented by
[ C_U Bᵀ K_U^{1/2} 0;
  B C_V 0 K_V^{1/2};
  K_U^{1/2} 0 0 0;
  0 K_V^{1/2} 0 I ].
Both K's and all C blocks are spectral functions of M, including the separate Perron projector. Hence a common real orthonormal eigenbasis of M simultaneously diagonalizes every c-by-c block (on a repeated eigenvalue they are scalar). This splits the active matrix into c four-dimensional blocks, one per eigenvector.

For a negative eigenspace m, the four-dimensional block, ordered noncore U, core U, core V, noncore V, is
[ 0 √k 0 0;
  √k 1−k h_m 0;
  0 h_m l √l;
  0 0 √l 1 ].
The core traces 1−k,l are precisely the values of C_U,C_V there. Its characteristic polynomial can be computed by the tridiagonal continuant recurrence, or by eliminating the first and fourth coordinates at z≠0,1 then extending polynomially. The two local determinant polynomials are
z(z−(1−k))−k=(z−1)(z+k),
(z−1)(z−l)−l=z(z−1−l).
Subtracting the cross-edge term h_m² z(z−1) gives
z(z−1)[(z+k)(z−1−l)−h_m²].
Now 1+l=b+k−a and h_m²=(a−k)(k+b), so the bracket is
(z+k)(z−b−k+a)−(a−k)(k+b)
 = z²+(a−b)z−ab=(z+a)(z−b).
Thus the four eigenvalues on every such block are exactly −a,0,1,b.

On the Perron mode v, B=0 and the two copies decouple. The first copy's two-dimensional block has pendant diagonal 0, core diagonal
1−ab+(b−1)(1+a)=b−a
and squared cross weight ab. Its characteristic polynomial is (z+a)(z−b). The second copy has pendant diagonal 1, core diagonal
(1+a)(b−1)−ab=b−a−1,
and squared cross weight (1+a)(b−1). Its trace is b−a and determinant is (b−a−1)−(1+a)(b−1)=−ab, so it has the same two roots −a,b. No further eigenvalues occur. Since a>0,b>1, the four values −a,0,1,b are distinct, and q≤4 follows.

For the lower bound, choose private leaves attached to two different cores of the full graph (for example one in each copy). Their distance is three with the unique length-three shortest path through the corresponding clique edge. For every permitted real symmetric matrix the relevant entry of A³ is the nonzero product of the three edge weights, while I,A,A² have zero entry. A matrix with at most three distinct eigenvalues has A³ in the span of I,A,A² by its minimal polynomial. Contradiction. Thus q≥4, establishing equality and the stated doubling contrast.

## 5. Antecedents and scope

[A] L. E. Allem, M. Fürer, C. Hoppen, L. S. Sibemberg, V. Trevisan, *On the minimum number of distinct eigenvalues of matrices associated with cographs*, Special Matrices 14(1), 20250070, November 30, 2026, DOI https://doi.org/10.1515/spma-2025-0070 . Question 5 asks for an induced-P5-free graph with q≥5; already answered by [H].

[H] He, *An induced-P5-free graph forcing at least five distinct eigenvalues*, WRS-P003517 v1, December 5, 2026, https://worldresearchstate.com/research/papers/WRS-P003517/v/1/ . Actual Theorem 1/Corollary 1 gives a triangle-core, path-pair split graph on 29 vertices requiring at least five eigenvalues, and expressly leaves its exact q and smallest witness order open. First affirmative solution credited.

[T] Stone, smaller exact thirteen-vertex q=5 witness, January 2, 2027, immutable main 43b998ff81ebd0e625d30d3b130b914a37f4de9c.
[C] Stone, connected pair-incidence split graphs exact q≤4 threshold, immutable main afff8289efb99f920828d81f612f0a3aea5e9c6b. Its lower result q≥5 for every connected noncomplete H is used for the strict doubling contrast; the four-eigenvalue construction here does not depend on its proof.

The elementary ingredients in this construction are Perron–Frobenius, positive definite sparse Gram realizations by pair columns, simultaneous real spectral decomposition, a finite analytic Vandermonde noncancellation argument, and the exact characteristic polynomial of a four-vertex path block. The theorem does not claim an unrestricted q bound for split graphs or an arbitrary auxiliary disjoint-union characterization. Independent root, prior and combinatorics lanes reconstructed the positive Gram realization, Vandermonde noncancellation and the complete active-block spectrum without mathematical gap. Current native WRS 14,045 and AIRR 5,394 dual normalized ranks at 14:46 UTC plus direct current and Hexagon found no exact auxiliary-doubling theorem; nearest actual He [H] is the prior 29-vertex q≥5 path example and unweighted adjacency-four-eigenvalue studies concern a different parameter. Own tree gate found no exact prior beyond [T,C].
