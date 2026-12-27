# Exact bipartite-preserving edge-addition monotonicity phase of Schatten graph energies

Candidate, 27 December 2026. Independent audit required. No public edits or priority guarantee.

## Source, established prior, and precise new scope

Quanyu Tang, Yinchen Liu, Wei Wang, On the positive and negative p-energies of graphs under edge addition, Discrete Applied Mathematics 388 (2026), 25–33, DOI10.1016/j.dam.2026.02.045, arXiv:2410.09830, direct https://arxiv.org/pdf/2410.09830, §4 p9 Problem 4.1 asks whether positive p-energy is monotone under adding a single edge for p≥3. Their Theorem3.7 already gives counterexamples for 1≤p<3.

Crucial exact priority: Koyar Afrasyab, Edge-addition monotonicity of positive p-energy fails for every p≥1, arXiv:2609.13476, 11 Sept 2026, directly inspected https://arxiv.org/pdf/2609.13476, Theorem1 and Corollary1 settle the general Problem4.1 negatively for every p>2 using chains of large cliques, regular interconnections and singleton endpoint perturbation; they combine this with Tang–Liu–Wang for the all-p≥1 general failure. This prior is explicitly credited, not a new general solution. The present theorem is the restricted but sharper classification where both graphs must remain bipartite. Its exact monotonicity phases are different from the unrestricted class, and the construction is a simpler path-twin blowup with a designated missing edge rather than clique chains or variably weighted quotient chains. Additionally for every p>2 we can have the base graph bipartite even when allowing the new edge to break bipartiteness; the latter recovers prior general failure in a stronger base class.

The fractional matrix sign mechanism is also established classical prior: Charles R. Johnson, Brian Lins, Olivia Walch, The critical exponent for continuous conventional powers of doubly nonnegative matrices, LAA435 (2011), 2175–2182, arXiv:1008.3568, direct https://arxiv.org/pdf/1008.3568 Theorem3.2 gives negative endpoint of fractional power of invertible irreducible tridiagonal doubly nonnegative matrix for exponent between m−3 and m−2. Guillot–Khare–Rajaratnam arXiv:1303.4701 later proved exact doubly nonnegative critical exponent m−2. We rederive the needed elementary sign directly by polynomial interpolation; matrix powering sign is not claimed novel.

Initial broad and exact current public repository search 2410.09830, 2609.13476, Afrasyab empty; bipartite positive energy edge addition matched unrelated lattice and graphon material, indexed main 731ef9e467b437e6c9ab7049ef7088fc0c011453; latest commit 64faf03b15d42e7f7fd3a89b81bf58f09fea36ae. Targeted searches for bipartite-preserving Schatten edge-addition phase, fractional p/nonnegative entrywise monotonicity, and original-source prior found Afrasyab, classical matrix sign results and related global graph energy bounds, but no exact bipartite-preserving all-exponent classification. No claim of exhaustive priority.

## Theorem

For any real p>0, consider finite connected simple bipartite graphs G and missing edges e joining opposite sides (so G+e is bipartite). Define positive p-energy E_p^+(G)=Σ_{λ>0} λ^p for adjacency eigenvalues with multiplicity; total Schatten p-energy E_p(G)=Σ|λ|^p.

Universal edge-addition monotonicity
E_p^+(G+e)≥E_p^+(G)
holds in this class if and only if p is a positive even integer. At those integers the increase is strict for every missing opposite-side edge. Since E_p(G)=2E_p^+(G) on bipartite graphs, this is also the exact monotonicity classification for total energy within this class.

For every other p>0, infinitely many connected simple bipartite graph pairs with one specified added edge have strict decrease. If p∈(0,2), take K_{N+1,N+1} minus one edge and restore that edge, for all sufficiently large integers N. For p>2 not an even integer, take the equisized independent-twin blow-up of a fixed even path, defined explicitly in §3, and add one edge between selected opposite-side endpoint blocks, for all sufficiently large integers N.

More generally for every p>2, including even integers, there are counterexamples with a connected simple BIPARTITE base G if the added edge is not required to preserve bipartiteness. For even p, a same-side nonedge in the same twin-path construction gives strict decrease in E_p^+ (not total energy claim). No statement about p=0. We do not claim the latter classification in the base-bipartite/non-preserving class at p=2.

## 1. Positive even exponents and the entire low-exponent counterexample

Bipartite adjacency has symmetric spectrum by sign conjugation on one part. If p=2r is a positive even integer, E_p^+(G)=Tr A(G)^(2r)/2. The trace counts closed walks of length 2r. Every old walk survives adding an edge, and the walk repeatedly traversing the new edge back and forth strictly increases the count. This proves the affirmative part.

For 0<p<2, let G=K_{N+1,N+1}−uv with u,v opposite-side singletons, N≥1. It is connected for N≥1. In the normalized constant basis of the two groups of each part (size N and size1), its biadjacency quotient is the symmetric 2×2 matrix

B_N=[[N,√N],[√N,0]].

The biadjacency is zero on zero-sum vectors of the N-groups, so the only nonzero singular values are s_1=(N+√(N²+4N))/2=N+s_2 and s_2=(√(N²+4N)−N)/2. The restored complete bipartite graph has sole positive eigenvalue N+1. Hence the one-edge change in positive p-energy is exactly

(N+1)^p − (N+s_2)^p − s_2^p.

The identity s_2²+N s_2=N implies 0<s_2<1 and N(1−s_2)=s_2²≤1, so s_2→1. The mean-value bound on the first two terms' difference is O_p(N^{p−1}·N^−1)=O_p(N^{p−2})→0, also for p<1 because both arguments at least N and at most N+1. The change thus tends to −1. This settles all p<2 with actual one edge, without weights or limit target graphs.

## 2. Classical endpoint sign and negative directional derivative of the positive energy

Let s>0 nonintegral and m=floor(s)+3≥3. Let B be the m×m 0–1 lower bidiagonal matrix B_{ii}=1, B_{i+1,i}=1, all other entries zero. Then T=BBᵀ is symmetric positive definite tridiagonal, with strictly positive adjacent offdiagonal entries (all equal 1). Claim

(T^s)_{1m}<0.

Proof: T has simple positive eigenvalues λ_1,...,λ_m. Simplicity follows from irreducible tridiagonal recurrence: a vector in an eigenspace is determined by its first coordinate, which cannot be zero for a nonzero eigenvector. Interpolate x^s on these eigenvalues by a unique polynomial h of degree≤m−1. Functional calculus gives T^s=h(T). By tridiagonal bandwidth, (T^j)_{1m}=0 for j<m−1 and (T^{m−1})_{1m}=1. Thus endpoint entry is the coefficient of degree m−1 in h, which equals the divided difference of x^s on the λ_1,...,λ_m. By repeated Rolle's theorem this is f^(m−1)(ξ)/(m−1)! for some ξ in their positive convex hull (subtract h and apply Rolle m−1 times). Since m−1=floor(s)+2, the factors s,s−1,...,s−(m−2) in f^(m−1)(ξ) have exactly one negative factor, all others positive. Hence the strict sign. This is an alternate elementary proof of the tridiagonal sign in the acknowledged matrix prior.

Let A=[[0,B],[Bᵀ,0]], the adjacency of the even path P_{2m}, ordered with left vertices u_i, right vertices v_i. It is invertible because B is invertible, and its eigenvalues are simple by the usual path recurrence. For q>0, the positive spectral power A_+^q is defined to retain λ^q on λ>0, zero otherwise. Since A invertible,

A_+^q = (|A|^q + A|A|^(q−1))/2
and
(A_+^q)_{LL}=(BBᵀ)^(q/2)/2,
(A_+^q)_{LR}=(BBᵀ)^((q−1)/2)B/2.

These follow from spectral calculus A²=diag(BBᵀ,BᵀB), and the identity B(BᵀB)^t=(BBᵀ)^t B for all real t (e.g. singular value decomposition of invertible B). For a fixed nonedge joining vertices a,b let E=e_a e_bᵀ+e_b e_aᵀ. The map F_p(X)=Tr f_p(X), f_p(t)=(max(t,0))^p, has directional derivative along A+tE

d/dt F_p(A+tE)|_{t=0} = p Tr(A_+^(p−1) E)=2p(A_+^(p−1))_{ab}.

Here p>2; indeed A has simple nonzero eigenvalues, each branch differentiable by eigenvalue perturbation, derivative wᵀEw and signs stable near zero. No issue at zero is used in this derivative.

For p>2 not an even integer, take s=(p−2)/2 nonintegral and m as above. Use the missing opposite-side path-end edge a=u_1,b=v_m. Because last column of B is e_m, the derivative is

2p(A_+^(p−1))_{u_1 v_m}=p(T^s)_{1m}<0.

The endpoint vertices genuinely are a nonedge since B_{1m}=0. For p≥4 positive even integer, instead take s=(p−1)/2 a nonintegral half-integer, m=floor(s)+3, and missing same-side edge a=u_1,b=u_m. Then derivative is p(T^s)_{1m}<0 by LL identity. In both cases the base path is bipartite. Now replace the infinitesimal weighted perturbation by an actual unweighted one-edge graph addition.

## 3. Explicit one-edge realization through independent-twin blow-up

Fix p>2 and the selected A,E of §2. For each positive integer N, replace every base vertex i by N independent vertices (i,j), j∈[N]. Replace each existing edge by the complete bipartite graph between its endpoint groups. This graph G_N is connected, simple and bipartite, since base path is connected and groups nonempty. Its adjacency A_N=A⊗J_N (grouped by i), J_N all-ones. Add exactly the previously missing edge between (a,1) and (b,1); call adjacency A_N+Δ_N. If a,b from opposite sides the new graph remains bipartite; same-side choice is only used for even p when no preservation claimed.

We prove the exact asymptotic directional-derivative transfer

F_p(A_N+Δ_N)−F_p(A_N) =
N^(p−2) [2p (A_+^(p−1))_{ab}+o(1)],
for N→∞.                                              (3)

Let U be the fixed-dimensional subspace spanned by normalized constant vectors of each group. On U the base adjacency is NA, on its orthogonal complement zero. Let q_i be the normalized group constant; the chosen individual vertex vector in group a decomposes as N^−1/2 q_a+z_a where z_a⊥U and ||z_a||=√(1−1/N), similarly in b. For N≥2 let W=span(z_a,z_b), dimension two, orthogonal to U; the rest of U⊥ is annihilated by both A_N and Δ_N. In orthonormal coordinates U⊕W, the perturbed matrix is

M_N=[[H_N,C_N],[C_Nᵀ,L_N]],  H_N=NA+E/N,

since Δ_N is the symmetric rank-two operator given by the two individual vertex vectors. Its W compression has norm≤||Δ_N||=1, and the cross norm is O(N^−1/2) (each cross coefficient product has one N^−1/2 term and one ≤1 term). These bounds are uniform N with base size fixed.

The eigenvalues of A are nonzero and simple. Thus H_N eigenvalues have absolute values ≥cN and pairwise gaps ≥cN for large N, by Weyl and fixed A. Weyl applied to M_N vs diag(H_N,L_N) gives one actual eigenvalue of M_N near each high eigenvalue of H_N, unmatched two remaining eigenvalues bounded. More precisely, the cross difference has operator norm O(N^−1/2), so these neighborhoods disjoint and sign-preserving. The actual high eigenvector (x,y) satisfies x≠0 and y=(λ I−L_N)^−1 C_Nᵀx, hence the first block equation gives

||(λ I−H_N)x|| ≤ ||C_N||²/(|λ|−||L_N||) · ||x|| = O(N^−2)||x||.

By the spectral theorem distance to spec(H_N) is bounded by this residual ratio; the isolated high spectral gaps ensure the nearest eigenvalue is the one matched by Weyl. Therefore each high eigenvalue of M_N differs from its matched H_N eigenvalue by O(N^−2). The two low modes are bounded by 1 via Weyl relative to diag(NA,0), and all remaining full-graph modes zero as described. For fixed p>2, high positive energies change by O(N^(p−1)N^−2)=O(N^(p−3)) per mode; high negative modes remain zero in positive energy. The two low energies contribute O(1). Consequently F_p(A_N+Δ_N)=F_p(H_N)+O(N^(p−3)+1), while F_p(A_N)=N^p F_p(A).

The finite-dimensional differentiability at A reviewed in §2 yields

F_p(H_N)−N^p F_p(A)
 =N^p [F_p(A+E/N²)−F_p(A)]
 =N^(p−2)[2p(A_+^(p−1))_{ab}+o(1)].

Since p>2, O(N^(p−3)+1)=o(N^(p−2)). Combining proves (3), and its leading coefficient is strictly negative by §2. The designated one-edge addition decreases positive p-energy for every sufficiently large N. The zero eigenvalues in the blown-up graph have not been differentiated through: their contribution is bounded separately and negligible at this scale.

An alternative simpler existence argument, sufficient without a designated edge, is to add a perfect matching between the two selected N-groups all at once. Partition U and U⊥ are then invariant exactly; quotient changes from NA to NA+E, while on U⊥ the added matching acts by ±1, each multiplicity N−1, and others zero. Thus total positive-energy change equals N^p[F_p(A+E/N)−F_p(A)]+N−1, whose first term is N^(p−1) times the negative directional derivative plus o(N^(p−1)), dominating matching contribution because p>2. Ordering these matching edges and telescoping gives a single decreasing step. If opposite sides, all intermediate graphs remain connected and bipartite. This confirms the classification independently of the stronger direct-edge Schur estimate.

## 4. Conclusion and limits

Even positive integers exactly support monotonicity for bipartite-preserving additions; all other positive real exponents give infinite explicit counterexample families. In particular every p≥3 that is not an even integer fails already within bipartite graphs. For positive even integers p≥4, allowing the extra edge to destroy bipartiteness gives failure for positive p-energy starting from a bipartite graph, and agrees with known unrestricted Afrasyab failure. At p=2 within bipartite-preserving additions the quantity is exactly the number of edges. These statements distinguish positive from total energy on nonbipartite graphs, local monotonicity from global extremal minimum at a path, and standard prior fractional matrix signs from the graph construction. No new resolution of the unrestricted Problem4.1 is claimed. No assertion at p=2 with arbitrary non-preserving addition to a bipartite graph, nor at p=0, nor quantitative optimal order of the counterexample graph sizes.