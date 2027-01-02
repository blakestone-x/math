# Two-eigenvalue realizations of all variable independent blowups of code-quotient cubes over R, C and H

2 January 2027. Complete proof, independently reconstructed.

## 1. Statement and exact prior scope

For a finite graph G and F = R, C or H, let q_F(G) be the least number of distinct eigenvalues of a Hermitian matrix over F whose offdiagonal nonzero pattern is exactly G. Eigenvalues are real, including for quaternionic Hermitian matrices, and the diagonal is unrestricted. For F=R this is the usual q(G) inverse-eigenvalue parameter. A graph having an edge has q_F≥2. By shifting and positively scaling any two-eigenvalue matrix, q_F(G)=2 exactly when G has such a Hermitian realization A with A²=I. We use the usual quaternionic convention of a right H Hilbert space, with matrices acting right-linearly by left matrix multiplication.

Let C≤F_2^n be a binary linear code with no nonzero word of weight at most four; n≥1, and the zero code is permitted. Put X=F_2^n/C. The graph G_C has vertex set X and an edge of direction i between x and x+e_i, where e_i denotes the image of the i-th standard basis vector. By the distance hypothesis it is simple, connected, and n-regular. Write G_C(t) for its variable independent blowup, where each x is replaced by an independent set of t_x≥1 vertices and each base edge by the complete bipartite graph between the corresponding sets. No equality among the t_x is imposed.

For any nonempty subset I⊆{1,...,n}, set
 C_I = C∩F_2^I,   X_I = span{e_i:i∈I}≤X.
A translate Y=x+X_I is one component of the direction-I spanning subgraph. The pair (I,Y) is a labelled object even if two direction subsets generate the same coset. Write
 Q(c)=binom(wt(c),2) mod 2,
 B(c,d)=wt(c)wt(d)−c·d mod 2
on C_I. Here c·d is the ordinary binary dot product; B is alternating and is the polar bilinear form of Q. Define R_I=rad(B|C_I), and 2s_I=rank(B|C_I). If Q|R_I=0, Q descends to a nonsingular quadratic form on C_I/R_I; let a_I∈{0,1} be its Arf invariant (zero for dimension zero). The following integers depend only on the restricted code, not on its coset:
\[
\begin{array}{c|ccc}
 &m_{\mathbb R}(I)&m_{\mathbb C}(I)&m_{\mathbb H}(I)\\
 Q|R_I\ne0&2^{s_I+1}&2^{s_I}&2^{s_I}\\
 Q|R_I=0,\ a_I=0&2^{s_I}&2^{s_I}&2^{s_I}\\
 Q|R_I=0,\ a_I=1&2^{s_I+1}&2^{s_I}&2^{s_I-1}.
\end{array}\tag{1}
\]
The last line has s_I≥1.

**Theorem 1 (arbitrary variable independent blowups, all three fields).** For F=R,C,H one has q_F(G_C(t))=2 if and only if there are integers d_{I,Y}≥0, one for each nonempty I and each coset Y of X_I in X, such that
\[ m_F(I)\mid d_{I,Y},\qquad t_x=\sum_{(I,Y):\,x\in Y}d_{I,Y}\quad(x\in X).\tag{2} \]
and for each base edge of direction i between x and x+e_i there is at least one (I,Y) with
\[ i\in I,\qquad x\in Y,\qquad d_{I,Y}>0.\tag{3} \]
In this statement zero is divisible by every positive integer. This is a finite exact integer feasibility criterion, not a polynomial-time assertion. In particular it includes singular individual inter-fiber edge blocks, not just realizations whose every edge block has full rank.

**Corollary 2 (scalar base, arbitrary edge weights).** For the unblown graph:
\[
\begin{split}
q_{\mathbb R}(G_C)=2 &\iff Q\equiv0\text{ on }C,\\
q_{\mathbb C}(G_C)=2 &\iff B\equiv0\text{ on }C,\\
q_{\mathbb H}(G_C)=2 &\iff B\equiv0\text{ on }C\\
&\quad\text{or }(\operatorname{rank}B=2,\ Q|_{\operatorname{rad}B}=0,\ \operatorname{Arf}Q=1).
\end{split}\tag{4}
\]
Here the final Arf invariant is on the quotient by the radical. If C is even, the real condition is the familiar doubly-even condition, and the complex condition is self-orthogonality of C in the usual binary dot product. No evenness of C is needed in the theorem itself.

The exact real signed scalar antecedent is Yan X. Zhang, *Adinkras for Mathematicians*, DMTCS Proceedings AS (FPSAC 2013), 457–468, actual Proposition 4.1(3), p.461: a colored cube quotient admits an odd dashing exactly when its code has weights 0 or 1 modulo four and the displayed bilinear parity condition (our B=0). The latter follows from Q=0 by polarization. The same source credits the multiplicative Clifford group mechanism to Doran et al. In the bipartite case the classical Doran et al. doubly-even code theorem and the two-eigenvalue signed adjacency results for Adinkras are directly relevant. We do not claim the real odd-dashing classification or Clifford induction itself as new. Our additions are the reduction from completely arbitrary Hermitian weights to Clifford blocks, the exact block-size packing criterion (2)–(3) including variable blowups and singular edges, and the different real/complex/quaternionic admissible dimensions and scalar separations. These are statements about faithful matrix patterns, not the extra height/rank data in physical Adinkras.

## 2. The two-step geometry and scalar diagonals

Every vertex has n distinct neighbors. There are no triangles: a triangle would imply a codeword of weight at most three, using distinct directions along the three-cycle (repeated directions would retrace an edge). For two distinct directions i,j, the point x+e_i+e_j is distinct from x and every neighbor of x. A two-step path from x to this point has direction sequence i,j or j,i, and no other sequence. Indeed another two-step path with distinct directions k,l would imply e_i+e_j+e_k+e_l∈C, of weight at most four. The only possibility is zero in the original F_2^n, hence {i,j}={k,l}. These facts also say that direction-i and direction-j matchings form disjoint four-cycles and have no additional two-step route between opposite corners.

Suppose A²=I is a faithful Hermitian realization of the independent blowup. Group its coordinates into the fibers H_x=F^{t_x}. The diagonal block D_x is diagonal with real entries, because the fiber is independent. Write M_{xy}=A_{xy} for a base edge; every individual entry is nonzero. Triangle-freeness shows that the x,y block of A² is exactly D_x M_{xy}+M_{xy}D_y. For each row/column pair of this dense block, its entry equation is (d_{x,u}+d_{y,v})(M_{xy})_{uv}=0. Because the diagonal entries are real and the other factor nonzero, d_{x,u}+d_{y,v}=0. Thus D_x=d_x I, D_y=−d_x I. Every vertex has a neighbor, and connectivity gives a common absolute magnitude d=|d_x|. If the base graph is not bipartite, necessarily d=0; in the bipartite case d_x alternates signs. In either case D=⊕_xD_x satisfies D²=d²I and anticommutes with O=A−D, the hollow offdiagonal block matrix. Hence O²=(1−d²)I. Every row of O has a nonzero entry because of the complete inter-fiber edge supports, so its diagonal square values are positive. This proves d<1. Replacing A by (1−d²)^(−1/2)O gives a faithful Hermitian involution with zero blocks on all diagonal fibers.

For each i define A_i to be the Hermitian matrix containing exactly direction-i blocks of this new A, and zero elsewhere. The decomposition A=Σ_i A_i is unique. Each A_i maps H_x into H_{x+e_i}. Its square is block diagonal by fiber. The x,x block of A² is therefore Σ_i(A_i²)_{xx}, so
\[ \sum_i A_i^2=I.\tag{5} \]
For i≠j the square entry between x and x+e_i+e_j has exactly the two intermediate base fibers from the preceding geometry. A²=I makes that entire block zero. Thus
\[ A_iA_j+A_jA_i=0\qquad(i\ne j).\tag{6} \]
This is valid also for rectangular inter-fiber blocks and quaternion entries: products are in the indicated order, with no commutativity of entries assumed. For i=j, A_i² is positive semidefinite Hermitian and block diagonal.

Equations (5)–(6) imply that each A_i² commutes with every A_j: for j≠i move A_j twice through A_i using (6), and j=i is automatic. In particular all A_i² commute with one another.

## 3. Canonical joint-square decomposition

Commuting Hermitian matrices over each of the three fields admit simultaneous orthonormal eigenspace decomposition. For completeness one recursively diagonalizes one Hermitian matrix by the spectral theorem, notes all others preserve each of its real-eigenvalue spaces, and diagonalizes the restrictions; the finite iteration is valid on quaternionic right Hilbert spaces as well.

Because all A_i² are block diagonal by fiber, perform this decomposition within each H_x. A joint eigenvalue tuple λ=(λ_1,...,λ_n) has λ_i≥0, Σ_i λ_i=1 by (5), and determines the joint space H_{x,λ} (possibly zero). All A_i commute with all A_j², so map H_{x,λ} into H_{x+e_i,λ}. Put I={i:λ_i>0}, nonempty by the sum. If i∉I, A_i vanishes on each H_{x,λ}: the squared norm of A_i v is ⟨v,A_i² v⟩=0. If i∈I, the restrictions of λ_i^(−1/2) A_i give mutually inverse unitary maps between H_{x,λ} and H_{x+e_i,λ}: their composition is identity, and their adjoint is the reverse restriction because A_i is Hermitian. The fiber dimensions are equal along all active edges. Therefore on each direction-I component Y, either all these spaces vanish or they all have the same positive dimension d_{λ,Y}.

On ⊕_{x∈Y} H_{x,λ} for a nonzero component, put T_i=λ_i^(−1/2)A_i, i∈I. They are unitary Hermitian involutions which move the fiber exactly by the i-th direction and satisfy T_iT_j=−T_jT_i. Conversely these identities imply that the weighted sum Σ_i√λ_i T_i is a Hermitian involution on that component, provided Σ_i λ_i=1.

Thus an arbitrary realization has decomposed into orthogonal systems of this kind on translated coordinate components, with arbitrary real positive directional squared weights. There is no assumption that the directions initially had full rank as blocks. The decomposition produces the invertible maps after passing to their nonzero eigenvalue blocks.

We will next characterize exactly the dimensions d of a unitary anticommuting system on Y. This will prove the divisibility in (2). The existence of every such component is also sufficient, by a constructive induction in §4 and independent generic dense rotations in §6.

## 4. Finite Clifford group and the stabilizer representation

Fix I and relabel it by {1,...,k}, k=|I|. Let 𝒢_I be the group on pairs (epsilon,v)∈{±1}×F_2^I with product
\[ (\epsilon,v)(\eta,w)=(\epsilon\eta(-1)^{\sum_{i>j}v_iw_j},v+w).\tag{7} \]
The exponent is bilinear mod two, so the product is associative; identity and inverses are immediate. Its central element z=(-1,0) has order two. The coordinate elements g_i=(1,e_i^{orig}) have square identity and satisfy g_ig_j=z g_jg_i for i≠j, and every element is uniquely z^e g_1^{v_1}⋯ g_k^{v_k}. The group's permutation action on Y is translation by v modulo C_I. The stabilizer of a chosen base vertex y_0 is the preimage
\[ H_I=\{(\epsilon,c):c\in C_I\}. \]
For codewords c,d and their lifts g_c,g_d,
\[ g_c^2=z^{Q(c)},\qquad g_cg_d=z^{B(c,d)}g_dg_c.\tag{8} \]
Indeed the square exponent counts unordered distinct coordinate pairs in the support of c, and the commutator exponent counts ordered cross pairs from c and d with different indices, exactly as displayed in §1. The polarization identity Q(c+d)=Q(c)+Q(d)+B(c,d) follows either from these squares or direct counting.

The T_i of §3 give a representation of 𝒢_I on the entire component, by g_i↦T_i, z↦−I. Restrict the action of H_I to the fiber at y_0. This is a d-dimensional F-linear unitary representation ρ of H_I with ρ(z)=−I.

Conversely any such representation on F^d gives a colored unitary system over every Y. Pick one coset representative r_y∈𝒢_I for each left coset r_y H_I corresponding to y. For g∈𝒢_I write uniquely g r_y=r_{y'} h with h∈H_I and y'=y+v(g). On the direct sum ⊕_{y∈Y}F^d define the action of g by mapping the y fiber to the y' fiber via ρ(h). The product rule follows from g'g r_y=g'r_{y'}h=r_{y''}h'h; the action is unitary by the unitary blocks and the fiber permutation. For z central it acts by ρ(z)=−I on every fiber. Each g_i is an involution and its representation therefore a Hermitian unitary. It moves exactly along direction i and anticommutes with every other coordinate operator. This is the elementary induced representation construction, stated explicitly to fix left/right and quaternion order conventions.

Any F-linear representation of H_I may be made unitary by averaging the positive definite F-valued Hermitian inner product over its finite group. For F=H this is the same averaging of quaternionic Hermitian forms; positivity remains strict and an orthonormal basis gives a unitary matrix representation. Thus the permissible d are exactly dimensions of F-linear representations of H_I with z↦−I.

## 5. Exact permissible dimensions via the code quadratic form

We prove that the dimensions in §4 are precisely the positive multiples of m_F(I) in (1). Use the real twisted group algebra 𝒜_C with basis u_c, c∈C_I, multiplying
\[ u_cu_d=(-1)^{\sum_{i>j}c_id_j}u_{c+d}. \]
This is the real group algebra of H_I modulo the central relation z=−1, but its explicit basis makes its dimension 2^{dim C_I} immediate. A representation of H_I with z↦−I is the same as a unital real algebra action of 𝒜_C, and an F-linear one means that action commutes with right scalar multiplication by F. On a chosen binary basis of C_I, its generators square and commute as in (8) with z replaced by −1. Their ordered products form, up to signs, the full basis of the algebra, so these generator relations give a presentation with no additional relations: they reduce all words to 2^{dim C_I} normal products, and the explicit algebra proves linear independence.

Choose a basis of the radical R=rad B and symplectic pairs p_j,q_j (j=1,...,s) in a complement, so B(p_j,q_j)=1 and all other cross-pair values vanish, all radical values vanish. Such a basis is obtained by repeatedly choosing an alternating-form pair of value one, splitting off its two-dimensional nonsingular span, and proceeding on its perpendicular complement. The corresponding generator subalgebras commute across radical generators and across distinct pairs. By the normal-product basis their ordinary real tensor product equals 𝒜_C: products span and dimensions multiply to the full algebra dimension.

For each radical generator the algebra is R[t]/(t²−1)≅R⊕R when Q=0, or R[t]/(t²+1)≅C when Q=1. The quadratic form is linear on R, since B=0 there, so if its restriction is nonzero choose the radical basis with exactly one Q-value one, by elementary linear changes. The radical tensor algebra is therefore a product of copies of R if Q|R=0, or a product of copies of C if Q|R≠0.

For a symplectic pair the two generators anti-commute. If both square −1, their four-dimensional algebra is H, by the defining i,j quaternion relations. Otherwise their algebra is M_2(R). To check the latter, if one generator squares +1 represent it by diag(1,−1), and represent the other by [[0,1],[1,0]] if its square is +1, or [[0,1],[−1,0]] if its square is −1. Matrices I, the two generators and their product are linearly independent, so the map is an isomorphism. If only the other generator squares +1 interchange their names. The ordinary real tensor identities H⊗_R H≅M_4(R) and H⊗_R C≅M_2(C) can be seen directly: for the first use left and right (quaternion-conjugate) multiplication on H as a real four-dimensional space; the sixteen maps from basis units are linearly independent (orthogonal in the real Hilbert–Schmidt inner product) and multiply as a tensor algebra. For the second take i↦diag(i,−i), j↦[[0,1],[−1,0]] in M_2(C); the basis and its products span the four complex matrix units. Tensoring matrix algebras multiplies their matrix sizes.

It follows that all simple direct-product factors of 𝒜_C have the same type:
* If Q|R≠0, the factors are M_{2^s}(C), as real algebras (because of the central complex radical factor).
* If Q|R=0 and the number of symplectic pairs with Q(p_j)=Q(q_j)=1 is even, they are M_{2^s}(R).
* If Q|R=0 and that number is odd, they are M_{2^{s−1}}(H).

The parity appearing here is the usual Arf invariant of the nonsingular quadratic form on C_I/R. This may also be taken as its definition: the independence of the symplectic basis follows from the algebra just computed, since the real matrix and quaternion matrix algebras of that fixed real dimension are not isomorphic. For an elementary intrinsic check of independence, the finite Gauss sum Σ_{v∈C_I/R}(-1)^{Q(v)} factors into the pair contributions +2 except when Q(p_j)=Q(q_j)=1, in which case it is −2. Its sign is thus exactly the displayed parity, independent of basis.

For a product of equal-type matrix algebras, a unital finite-dimensional real representation is a direct sum of modules for its simple factors by the central idempotents; each simple matrix algebra M_m(D), D=R,C,H, has real module dimension a multiple of m dim_R D. This last standard module fact follows directly from the m matrix-unit diagonal idempotents: their ranges are isomorphic via the other matrix units and each carries a left D-action, hence has integer dimension over D. Conversely direct sums of the standard column module realize every multiple. Applying this statement to the three simple types gives precisely the R column of (1).

For complex linear actions tensor 𝒜_C over R with C. On any complex vector space, the central tensor factor acts as multiplication by i and commutes with the algebra, so this is equivalent to complex modules for its complexification. M_m(R) complexifies to M_m(C); M_m(C) as a real algebra complexifies to two copies of M_m(C) (use the two scalar-conjugate embeddings); M_m(H) complexifies to M_{2m}(C). Thus every case gives simple complex module dimension 2^s and every positive multiple is possible.

For quaternionic linear actions use 𝒜_C⊗_R H^{op}, identifying the second factor with prescribed right multiplication on vector spaces. More formally a unital real module for this tensor algebra restricts to a left H^{op}-module, equivalently a right H-module, and the first factor acts right-linearly. Conversely a right H-linear 𝒜_C module defines that real tensor action. A right H-space of quaternionic dimension d has real dimension 4d. The opposite algebra H^{op}≅H via quaternion conjugation. Tensoring the three real simple types above gives, respectively: M_{2^{s+1}}(C) when the type is M_{2^s}(C); M_{2^s}(H) when type M_{2^s}(R); and M_{2^{s+1}}(R) when type M_{2^{s−1}}(H). Divide the minimum real column-module dimensions by four, obtaining d=2^s,2^s,2^{s−1} respectively, and all multiples. This is exactly the H column of (1).

All module existence assertions are unital; after averaging as in §4 their group generators are unitary. This completes the dimension classification without assuming that the representations are irreducible.

## 6. Necessity and sufficiency of the packing

For necessity, apply the decomposition §3 to an arbitrary faithful realization. In each nonzero joint-eigenvalue component (I,Y,λ) the dimension d_{λ,Y} is a positive multiple of m_F(I) by §§4–5. For a fixed pair (I,Y), add these dimensions over all actual joint tuples with active I, defining d_{I,Y}. There are only finitely many spectral tuples in a finite matrix. Each fiber H_x is the orthogonal direct sum of the joint spaces, giving precisely the size identities (2). Every original base edge has its inter-fiber matrix block nonzero. If that edge has direction i and neither endpoint lies in any nonzero joint component with active i along that edge, all restrictions of A_i on the corresponding fiber vanish, so the entire block is zero, a contradiction. Thus (3) holds.

For sufficiency, assume (2)–(3) and choose for every d_{I,Y}>0 a representation of H_I of dimension d_{I,Y}, as proved in §5. Induce it on Y by §4, with anticommuting Hermitian unitary operators T_i, i∈I. Form the Hermitian involution
\[ H_{I,Y}=|I|^{-1/2}\sum_{i\in I}T_i. \]
on its direct sum of fibers, by anticommutation and T_i²=I. Each active edge of direction i has a nonzero (indeed full-rank scaled unitary) block in this summand; other blocks, including every diagonal fiber block, are zero.

Take the orthogonal direct sum over all chosen pairs and reorder coordinates by base vertex. The fiber dimensions are t_x by (2). The resulting Hermitian involution has zero blocks on the diagonal and nonbase edges, and every base edge block is nonzero by (3). Some entries within the nonzero edge blocks may vanish due to the chosen decompositions; the following simultaneous rotations remove exactly this issue.

For each vertex x independently choose a unitary U_x on F^{t_x}, and conjugate by the block diagonal matrix U=⊕_xU_x. This preserves Hermitian involution, each zero block, and nonvanishing of each nonzero block. For each specified row a and column b of a given nonzero rectangular block M_{xy}, there exist unit vectors u∈F^{t_x},v∈F^{t_y} with u^* M_{xy}v≠0, by choosing v with M_{xy}v≠0 and u in its direction. Hence the entry function (U_x M_{xy}U_y^*)_{ab} is not identically zero on the product of the unitary groups. For the real field use SO(t_x) and SO(t_y), which act transitively on the real unit sphere when t≥2; for t=1 the only choice is sign +1, and the preceding choice of u or v can always be replaced by its negative without affecting nonvanishing, or if both t=1 the given block is nonzero. SO(1) is the one-point group. In the complex case use connected U(t), and in the quaternionic case connected Sp(t), both transitive on the corresponding unit sphere. These classical connected matrix groups are real analytic, and the squared norm of each entry function is real analytic and nonidentically zero. Its zero set has empty interior by analytic identity on a connected real analytic manifold. The complement is open dense; there are only finitely many entries to check, so their open dense complements intersect. A choice there makes every inter-fiber edge block entry nonzero simultaneously. Thus the conjugated matrix has exactly the required graph support, including the within-fiber independent sets. The eigenvalues of a Hermitian involution are ±1; since the graph has edges, they cannot all be the same (a Hermitian matrix with one eigenvalue is a scalar). This proves q_F=2.

For a convenient exact scalar-field special case, over R the generic rotations can also be taken from rational Cayley charts dense in SO(t); over C/H no rationality is required. The theorem itself makes no arithmetic coefficient restriction.

## 7. Scalar classification, exact strict field separations and an immediate uniform construction

When all t_x=1, every chosen nonzero d_{I,Y} must be one. The sets Y with nonzero contribution partition X, because of the size identities. Every base edge must lie within one of those sets and its direction be in the chosen I by (3). Connectivity forces just one set Y=X, and each of the n directions must then belong to its I, so I contains all coordinates. Hence q_F(G_C)=2 if and only if m_F({1,...,n})=1. Reading (1) gives exactly (4). This is the arbitrary-weight necessity, not simply a classification of equal-magnitude signed matrices.

In fact, every scalar realization after normalization and removal of the alternating diagonal has a common positive absolute magnitude on each direction. This follows from §3, since a scalar fiber has a single joint tuple and every directional edge is nonzero: every A_i² value is positive and equal across every adjacent fiber by commutation. Equivalently, the two opposite-corner equations on each four-cycle force opposite edge magnitudes equal, propagating the common magnitude throughout the quotient. After dividing each color by its own magnitude one obtains a scalar monomial unitary representation of the Clifford group. These normalized systems are determined up to diagonal unitary gauge by the representation of H_I on a fixed fiber: for each y choose a representative r_y, then its action identifies the base fiber with the y fiber by a scalar unitary; using those gauges makes the representation exactly the induced one in §4. In R/C the stabilizer action is a unitary character, and in H a homomorphism to the unit quaternions. Thus the proof also classifies all scalar normalized realizations via this finite stabilizer data, apart from arbitrary positive directional weights with squared sum one and the possible alternating diagonal.

**Example 1 (real/complex strict separation, exact real value).** Let C=span(111111)⊂F_2^6. Its single nonzero word has weight six, Q=1, and B=0; the graph has 32 vertices and is the folded 6-cube. Hence q_C=2 and q_R>2. To give an exact real q_R=3, identify the vertices with F_2^5, the first five directions the coordinate flips, and the sixth direction the simultaneous flip of all five coordinates. On the real coordinate space of F_2^5 define T_i e_x=(-1)^{x_1+...+x_{i-1}}e_{x+e_i}; these are real symmetric involutions and anticommute for i≠j, by the direct sign change in the later-index exponent. Put T=T_1...T_5. It is a real symmetric involution (reversal costs ten sign switches), and commutes with each T_i (moving past the other four costs an even number). Its permutation support is exactly the sixth flip, disjoint from the first five. Take
\[ A=\sum_{i=1}^{5}T_i+\sqrt5\,T. \]
The first sum has square 5I and commutes with T; both are real symmetric, so their joint diagonalization gives eigenvalues contained in {−2√5,0,2√5}. A has the full exact folded-six-cube offdiagonal nonzero support. The previous necessary condition rules out two or fewer eigenvalues in the real field, so q_R=3 exactly. This construction does not assert q_R=3 for all non-realizable codes.

**Example 2 (complex/quaternionic strict separation).** Let n=11 and C be generated by the two words c supported on {1,2,3,4,5,6} and d supported on {6,7,8,9,10,11}. Their three nonzero weights are 6,6,10; all Q-values are one, and B(c,d)=1 because the two words are even and intersect in exactly one coordinate. Thus B is nonsingular rank two and Q is anisotropic (Arf invariant one). Equation (1) gives m_R=4,m_C=2,m_H=1. The 512-vertex quotient has q_H=2 while q_C≥3 and q_R≥3. This is a faithful graph-pattern distinction between complex and quaternionic Hermitian two-eigenvalue realizability, not an orthogonal representation using zeros on graph edges. No exact q_C or q_R beyond their lower bounds is asserted here.

There is also a simple consequence for uniform independent blowups: if every t_x=m_F({1,...,n}), choose the single component (I=X-directions,Y=X) with that multiplicity to get q_F=2. Any positive multiple also works. More generally uniform t=n always works over all three fields, by taking each direction-i edge as its own direction-{i} component with multiplicity one (C has no word of weight one), allocating one slot per incident edge. This latter construction works for every regular graph by assigning one slot per incident edge; no novelty claim for that particular uniform construction. The new criterion decides all intermediate variable sizes by allowing every coordinate component and its field-specific stabilizer multiplicity. It does not assert that the least uniform t must be m_F of the entire code, since multiple different proper active direction subsets can cooperate.

## 7.1. Exact least uniform size and sharp worst-case order

Let \(\tau_F(C)\) be the smallest positive integer t for which the uniform independent blowup \(G_C(t)\) has q_F=2 (all fiber sizes equal to t). The general packing yields a particularly simple closed finite optimization:
\[
 \tau_F(C)=\min_{\mathcal P}\sum_{I\in\mathcal P} m_F(I),                  \tag{9}
\]
where \(\mathcal P\) runs over all partitions of the n coordinate directions into nonempty subsets. In particular every uniform t≥\tau_F(C) is feasible.

To prove (9), let J⊂I be nonempty. The stabilizer Clifford group over C_J embeds into that over C_I using its coordinate order (the same explicit multiplication (7)), and the central element z is the same. Restricting a representation of dimension m_F(I) gives one of that dimension for the smaller group. The dimension theorem of §5 implies
\[
                       m_F(J)\mid m_F(I).
\]
Thus in particular the cost cannot increase upon shrinking a nonempty set of directions. In any feasible packing, fix one base vertex x. The positive pairs (I,Y) containing x cover all n directions by (3); at this vertex there is at most one coset Y for each I. Their total dimension is t. Replace each positive contribution d_{I,Y} by at most that cost m_F(I). Assign every direction to exactly one of the contributing subsets that contains it, and shrink each subset to its assigned directions, discarding empty subsets. They now form a partition and their costs are no larger, so the right side of (9) is ≤t. Conversely for a partition, allocate dimension m_F(I) to every coset Y of X_I for each I in that partition. This gives the same size Σ_I m_F(I) at all x and covers all edges, so (2)–(3) hold. To increase t by one, add dimension one to all components of any fixed singleton direction (if it already occurs, increase their contributions by one instead), using the trivial code restriction and m_F({i})=1. Repeating proves feasibility of every larger uniform size. The same necessity argument at a single vertex shows that every variable-size feasible blowup has t_x≥\tau_F(C), though we do not claim this local inequality alone sufficient in the variable case.

**Theorem 3 (worst-case uniform size).** For F=R,C,H and n→∞ let \(M_F(n)\) be the maximum of \(\tau_F(C)\) over all binary linear codes of length n with no nonzero word of weight ≤4. Then
\[
 \frac{n}{4\log_2 n+O(1)}
 \ \le\ M_F(n)\ \le\ (1+o(1))\,\frac{n}{2\log_2 n}.                       \tag{10}
\]
In particular \(\Theta(n/\log n)\) is the sharp worst-case order over all three fields. The constants in the displayed lower and upper bounds are uniform in F; we make no claim to the exact leading coefficient between them.

For the upper bound take any parity-check matrix H for C, i.e. a binary matrix of kernel C, and let h be the number of columns in a remaining direction set. The vectors consisting of zero, each singleton column, and every sum of two distinct remaining columns are all distinct. If two such vectors agreed, their symmetric difference would be a nonempty subset of at most four columns with zero sum, contradicting the code condition. Thus the span of the h remaining columns has rank at least
\[
              \log_2(1+h+\tbinom h2)\ge2\log_2 h-1.
\]
Remove a basis of that span, as one partition block I of independent columns. Then C_I=0 and m_F(I)=1 in every field. Continue while h≥n/(\log_2 n)^2, for n large enough that this lower threshold exceeds one. Each such step removes at least \(2\log_2 n-4\log_2\log_2 n-1\) columns. There are at most n divided by that quantity many steps. Treat the fewer than n/(\log_2 n)^2 leftover columns as singleton blocks, each cost one. The resulting partition proves the upper bound in (10) by (9).

For the lower bound choose m=ceil(log_2(n+1)), and n distinct nonzero elements a from the finite field \(\mathbb F_{2^m}\). Use the 2m-coordinate binary parity-check columns \((a,a^3)\), writing both field coordinates in any fixed binary basis. This is the familiar double-error-correcting BCH parity-check mechanism; only the elementary distance proof is needed. No single column vanishes and no two distinct columns sum to zero. If three distinct nonzero a,b,c sum to zero in the first coordinate, c=a+b, and the second-coordinate cube sum is a b(a+b)≠0 in characteristic two. If four distinct nonzero a,b,c,d sum to zero in the first coordinate, d=a+b+c, and their cube sum is (a+b)(a+c)(b+c)≠0, again by characteristic-two expansion and pairwise distinctness. Hence the kernel code C has the required minimum distance, and its codimension is at most 2m. Choosing n elements rather than all 2^m−1 simply shortens the usual column construction and works for every n.

For a direction set I with k=|I| the kernel C_I of the restricted check matrix has dimension at least k−2m. On the full coordinate space \(\mathbb F_2^I\) the alternating form B is represented by the identity matrix plus the all-one matrix (minus equals plus in the field); its radical has dimension at most one, since Bv=0 implies v=(Σ_i v_i)1. For a subspace U of this k-dimensional ambient space, the perpendicular U^\perp has dimension at most k−dim U+1: the linear map to the ambient dual space defined by B has kernel of dimension at most one, and U^\perp is the preimage of the annihilator of U. Therefore the radical of B restricted to U has dimension at most k−dim U+1 and
\[
 \operatorname{rank}(B|U)\ge2\dim U-k-1.
\]
Taking U=C_I gives 2s_I≥k−4m−1. From all columns of (1) we have \(m_F(I)\ge\max(1,2^{s_I-1})\), including the smallest quaternionic case. Put L=4m+3. This yields
\[
              m_F(I)\ge\max(1,\,2^{(k-L)/2}).
\]
If k≤L then k≤Lm_F(I). Otherwise k=L+j, j≥0, and \((L+j)2^{-j/2}\le L+2\), using \(j2^{-j/2}\le2\) for nonnegative integers (indeed the real maximum is 2/(e log 2)<2). Thus in all cases \(k\le(4m+5)m_F(I)\). Summing this inequality over any partition of the n coordinates and using (9) proves \(\tau_F(C)\ge n/(4m+5)\), giving the asserted lower bound for every n. The field-specific quadratic types are important for the exact finite optimum; this order bound uses only the bilinear rank lower estimate and is consequently uniform.

## 8. Sources and exact boundaries

[Z] Yan X. Zhang, *Adinkras for Mathematicians*, DMTCS Proceedings AS (FPSAC 2013), 457–468, actual PDF https://dmtcs.episciences.org/articles/12826/download . Proposition 4.1(3) explicitly treats the real odd dashing for general linear codes (including non-even), with weights zero or one modulo four and precisely B=0; its proof idea identifies the same signed monomial Clifford group. Theorem 4.2 gives the doubly-even bipartite result, and §5 gives switching counts. These are exact antecedents to the real scalar signed and gauge statements, fully credited.

[D] C. F. Doran, M. G. Faux, S. J. Gates Jr., T. Hubsch, K. M. Iga, G. D. Landweber (and collaborators), *Adinkras for Clifford Algebras, and Worldline Supermultiplets*, arXiv:0811.3410 https://arxiv.org/abs/0811.3410 , and *Codes and Supersymmetry in One Dimension*, Adv. Theor. Math. Phys. 15 (2011), 1909–1970. Classical code/Clifford construction, as explicitly credited in [Z].

The ordinary real q(G) parameter and symmetric involution equivalence are classical: Ahmadi, Alinaghipour, Cavers, Fallat, Meagher, Nasserasr, *Minimum number of distinct eigenvalues of graphs*, ELA 26 (2013), 673–691, actual https://arxiv.org/abs/1304.1205 . Also the signed Adinkra two-eigenvalue literature, e.g. *Eigenvalues and critical groups of Adinkras*, explicitly computes the two-eigenvalue signed adjacency and weighted colored variants on doubly-even quotients.

The present theorem requires code minimum distance at least five: codewords of weight four create additional two-step routes and invalidate the pairwise anticommution extraction, though some such quotients individually may admit q=2. It applies to independent-set blowups with complete inter-fiber adjacency, and does not claim arbitrary clique/mixed blowups, rectagraphs without this quotient structure, or unrestricted q2 classification. The finite representation and matrix algebra theory is classical; the novelty candidate is the exact reduction and characterization here. Independent proof reconstruction: root, prior and comb HARD on the complete 29,432 B core (including all three fields and the two explicit scalar examples); all three HARD on the exact uniform-size partition and worst-case order §7.1, integrated 35,683 B. No Lean formalization or external peer review is claimed.

Independent current-prior gate: own full tree at 076f858ab8413e9313cb138857243f644e8b439d and direct OpenAI catalogue aliases found no code-quotient/Adinkra/Clifford packing paper. Fresh dual-ranked native AIRR 5,398 and WRS 14,045 (complete cached index when live network was obstructed) and independent direct current queries found no matching variable-blowup classification. Closest Eriksson ARR-2026-122QQ7Z79D8N7R1E v2 (Dec 28) concerns Cartesian-product and torus gain-signing holonomy, not code quotient or independent-fiber packing. WRS P009729 concerns general unitary support existence complexity, not this criterion. Exact older Zhang Proposition 4.1(3) is credited above. Current search is scoped to these exact statements; no absolute priority guarantee.

Supplementary exact diagnostic: CodeQuotientCube-ExactCliffordFieldSeparationDiagnostic-20270102.js (portable Node/V8, 2,551 B). It builds each stabilizer coset representation with signed quaternion-unit arithmetic and checks every direction involution and pairwise anticommutation on all vertices. Replay PASS for folded6 (32 vertices, 96 edges, 192 involution and 480 anticommutation checks) and the length-11 two-word quaternion example (512 vertices, 2816 edges, 5632 involution and 28160 anticommutation checks); the real folded6 product construction also passes its exact symmetry, commuting and support checks. The theorem and all-size construction are proved independently of the diagnostic.