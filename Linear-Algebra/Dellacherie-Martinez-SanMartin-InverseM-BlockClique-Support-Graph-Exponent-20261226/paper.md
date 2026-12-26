# Symmetric inverse M matrices: exact precision support under Hadamard powering and the sharp graph-dependent critical exponent

Mathematical manuscript, 26 December 2026; independently cold-audited twice internally. No first-priority assertion.

## Source and known results

Dellacherie, Martinez and San Martin, Hadamard functions of inverse M matrices, SIAM JMAA 31 (2009) 289–315, DOI10.1137/060651082, https://arxiv.org/pdf/math/0601688, the discussion immediately preceding Theorem 2.3: for U inverse of I-P with substochastic P, the Hadamard power U^{∘alpha}, alpha>=1, is inverse of I-Q(alpha) with substochastic Q(alpha); a question asks how Q relates to P. Here we completely determine qualitative off-diagonal support for the reversible/symmetric case, not numerical entries or the nonsymmetric case. Chen, LAA 422 (2007), 477–481, DOI10.1016/j.laa.2006.11.005 already proved the unconditional alpha>=1 theorem. Johnson–Smith–Tsatsomeros, Matrix Positivity, Cambridge 2020, §5.16 p128 after Example 5.16.4 asks which IM have all positive powers IM (general nonsymmetric question). The graph theorem below and the separate complete individual symmetric resistance characterization address different aspects of the symmetric subclass. See companion [symmetric electrical-resistance characterization](../Johnson-Smith-Tsatsomeros-Symmetric-InverseM-AllPositivePowers-Resistance-Characterization-20261226/README.md).

Earlier tree result: Dellacherie–Martinez–San Martin, Potentials of random walks on trees, LAA501 (2016) 123–161, https://repositorio.uchile.cl/bitstream/handle/2250/140575/Potentials-of-random-walks-on-trees.pdf?sequence=1 , Theorem 2.8, preserves the precision tree under all positive powers. This is prior. Their 2012 Hadamard Functions that Preserve Inverse M-Matrices (DOI10.1137/11082275X) studies sufficient fractional-power conditions; full text unavailable in this search. Johnson and Smith, *Path Product Matrices and Eventually Inverse M-Matrices*, SIAM JMAA 29 (2007), 370–376, DOI 10.1137/050636048, Lemma 1 and proof of Theorem 4 on p.375 using Eq. (7), already imply eventual precision support from path-product equalities, hence eventual clique completion of biconnected blocks in the symmetric case. The candidate contribution here is exact equality for **every real t>1**, via the mutual-information derivative and finite-time non-extinction of existing edges. Their earlier n≤3 SPP/IM equivalence is also credited. [Author-uploaded primary paper](https://www.researchgate.net/publication/220656522_Path_Product_Matrices_and_Eventually_Inverse_Mmatrices). Conventional indexed and specialty queries for inverse M Hadamard powers and biconnected/block graph inverse sparsity, resistance, MTP2 and graph-dependent critical exponents did not return an exact match to the all-t>1 support identity or the below-one graph classification. This is not conclusive priority. Live exact repo gates just before manuscript preparation for 10.1017/9781108778619.006, math/0601688, 10.1137/11082275X and inverse M-matrices resistance Hadamard all zero.

## Notation and preliminaries

A symmetric inverse M matrix U means that U is SPD and K=U^{-1} has nonpositive off-diagonal entries. Its undirected precision graph G has edge ij if K_ij<0. Isolated vertices are allowed. A block means a maximal biconnected subgraph, allowing bridges as two-vertex blocks. Let BC(G) be the graph obtained by making each block a clique, leaving distinct components separate. Standard graph block decomposition and Menger's theorem: for nonadjacent vertices of a connected graph, absence of a common block is equivalent to existence of a single separating vertex. A symmetric SPD Z matrix has entrywise nonnegative inverse, strictly positive within each connected component of its off-diagonal support; see the elementary scaled Neumann series argument in the companion or write K=c(I-C), where C>=0 and its spectral radius is less than one. In particular U decomposes by connected precision components and is strictly positive entrywise within each component.

Schur complement facts: for A=K^{-1}, restricting A to a subset gives an inverse M since its inverse is the Schur complement of the complementary principal K block (SPD, and off-diagonal sign because the eliminated inverse is nonnegative). Also the Schur complement of A with respect to scalar A_aa equals (K_{V\{a}})^{-1}; its off-diagonal entries are strictly positive precisely on the connected components of the precision graph after deleting vertex a.

## Theorem 1, exact graph support

For every real symmetric inverse M matrix U with precision graph G, at t>1 the precision graph of U^{∘t} is exactly BC(G). Every original edge persists at every t>=1. The graph equality applies without genericity, in every dimension, and for every real t>1, not merely sufficiently large t. Connected components remain unchanged.

It also applies to inverse matrices of reversible substochastic kernels in the DMS formulation after positive diagonal similarity: if D U D^{-1} is symmetric with D positive diagonal, then (D U D^{-1})^{∘t}=D^t U^{∘t}D^{-t}. Off-diagonal inverse support is unaffected. No self-loop or magnitude statement.

### Proof: local entropy production at a missing edge

Work in a connected block of the precision components, so U>0 entrywise. For t>=1, A=U^{∘t} is SPD and K=A^{-1} a Z matrix by the known Chen theorem. Both depend smoothly on t and
K'=-K(A∘log A)K/t.
Here the logarithm and circle product are entrywise. Fix i!=j with K_ij=0. For k!=i and l!=j put p_k=-K_ik/K_ii and q_l=-K_lj/K_jj, respectively; these are nonnegative, p_j=q_i=0. The row-i identity KA=I and column-j identity AK=I give
A_ij=sum_k p_k A_kj=sum_l q_l A_il=sum_{kl}p_kq_l A_kl.
Indeed the second application of the column-j identity is legitimate since p_j=0. For the same reason A_kj=sum_l q_l A_kl on support(p), and A_il=sum_k p_k A_kl on support(q).

The probability masses w_kl=p_k q_l A_kl/A_ij have marginals w_k=p_k A_kj/A_ij and w_l=q_l A_il/A_ij. All are positive on the Cartesian product of these supports (the sums equal A_ij>0). Direct substitution shows
K'_ij = -K_ii K_jj A_ij/t * I(w),
I(w)=sum_{kl} w_kl log(w_kl/(w_k w_l)).
For clarity, dividing the middle matrix product at ij by K_ii K_jj A_ij produces
log A_ij -sum_k w_k log A_kj -sum_l w_l log A_il +sum_{kl}w_kl log A_kl,
which equals the displayed mutual information. Gibbs inequality gives I>=0, with equality exactly for independence of w. Independence implies the matrix (A_kl) on support(p) x support(q) is rank one; conversely a positive rank-one matrix makes w factor. This derivative identity holds for ANY connected SPD Z precision K with the missing edge, when the vector field is evaluated there; it is not a genericity argument.

### Edge persistence

A strict negative K_ij at any t0>=1 cannot first reach zero at finite t*>t0. If it did, in a neighborhood of t* modify K(t) by replacing the symmetric ij and ji entries with zero, obtaining K^0(t). It is still SPD by openness near K(t*), still Z, and its inverse is strictly positive entrywise by continuity near A(t*)>0. The smooth vector field
F(K,t)=-K[(K^{-1})∘log(K^{-1})]K/t
is uniformly Lipschitz in K on a sufficiently small compact neighborhood of (K(t*),t*), since t*>0 and all inverse entries are positive there. The preceding identity gives F_ij(K^0(t),t)<=0. Therefore K'_ij(t)<= C |K_ij(t)| in this neighborhood. Writing m(t)=-K_ij(t)>0 to the left of t*, one has m'>=-Cm, so m cannot vanish at t*. Contradiction. This also applies to any positive t interval on which the inverse M condition holds throughout. No norm bound away from the hypothetical touching time is required.

### Strict fill and its exact boundary

Suppose missing i,j have common current neighbor a and a path from i to j avoiding a. Choose b,c the first and last interior vertices of that path, respectively; they can coincide. These vertices and a are in the row or column supports as appropriate: a,b in support(p), a,c in support(q). The Schur complement formula gives
A_aa A_bc - A_ba A_ac > 0,
because b,c are connected after deleting a (or b=c, positive diagonal). Thus the support submatrix of A contains a nonzero 2x2 minor, I(w)>0 and K'_ij<0. Its new edge appears immediately after this time and persists.

For the upper inclusion, if a separates i,j in original G, partition V\{a}=X union Y with i in X, j in Y, no precision edges across. Then
U_XY=U_Xa U_aY / U_aa.
This is a scalar rank-one identity, preserved exactly by every positive entrywise power. Whenever A=U^{∘t} is SPD, the Schur complement with respect to A_aa is block diagonal across X,Y, so precision K(t)_XY=0. Hence every edge lies within an original block.

Conversely consider any original biconnected block B of at least three vertices. Original edges survive, and whenever two currently nonadjacent vertices i,j in B have a common neighbor a in B there is an alternate i-j path in original B minus a by biconnectivity. The strict fill result applies. For a given target t>1 choose a finite increasing list of times t0=1<t1<...<tm<t, with m at least the graph diameter (n suffices). The graph within B at time t_{r+1} contains the square of the graph at t_r by strict fill and persistence; there are only finitely many pairs, and each one is present at all later times. Iterated squaring makes B a clique. Bridge edges already survive. This proves the exact equality, and componentwise decomposition handles reducible case.

### Consequence for a single matrix below one

If U's precision graph is not a block graph (some block noncomplete), then no positive exponent t<1 can make U^{∘t} inverse M. Otherwise apply Theorem 1 to U^{∘t} with exponent 1/t>1, obtaining U's precision graph as a block clique closure, necessarily a block graph. This is a stronger individual obstruction than an existence counterexample for the graph class.

## Theorem 2, graph-class critical exponent

Fix any finite undirected simple graph G and consider all real symmetric inverse M matrices whose precision graph is exactly G. Then:
- If every block has at most 3 vertices (equivalently no simple cycle of length >=4), every exponent t>0 preserves inverse M for EVERY such matrix.
- Otherwise for every fixed t in (0,1) there is such a matrix (with every prescribed precision edge strictly negative) whose t-th Hadamard power is not inverse M.
- For all G, t>=1 works by the known theorem.

Thus the sharp graph-dependent critical exponent is 0 or 1, with all positive powers precisely for trees of edges and triangles, including disconnected cases. This class statement does not say all individual matrices on a larger clique fail.

The equivalence of the graph conditions follows from standard block structure: every simple cycle lies in a block; a 2-connected block of order >=4 contains a >=4 cycle. Indeed if all cycles were triangles, take a triangle and a vertex outside it; by two-connectivity an ear from distinct triangle vertices through at least one outside vertex exists (two vertex-disjoint connecting paths by Menger, truncated at first triangle hits). Together with the longer path around the triangle this gives a cycle of length >=4.

### Positive result for the small blocks

By positive diagonal normalization it suffices to work with correlation matrices. A 2x2 correlation matrix with off-diagonal in (0,1) remains inverse M under every positive power.

For 3x3, let off-diagonals a,b,c>0 and <1, with SPD inverse M. The inverse sign is equivalent to a>=bc, b>=ac, c>=ab by cofactor formulas. These inequalities survive a common positive power. To check SPD for any triple satisfying these inequalities, swap a,b as needed so a<=b. Then c>=ab and c<=a/b. If a<b, a/b-ab=a(1-b²)/b <sqrt((1-a²)(1-b²)) by squaring, equivalent to a²<b². If a=b, then c<1=ab+sqrt((1-a²)(1-b²)). In both cases |c-ab|<sqrt((1-a²)(1-b²)) and the determinant (1-a²)(1-b²)-(c-ab)²>0. Its principal leading 2x2 minor is positive as well, so SPD and all off-diagonal inverse signs hold. 

Now decompose a connected graph with small blocks by the block-cut tree. Principally restricted U to each block is inverse M by the Schur argument above. For two pieces sharing an articulation vertex a and no original cross precision edges, correlation cross entries satisfy R_XY=R_Xa R_aY (R_aa=1). Raising to t preserves this relation. If both pieces are SPD inverse M after powering, eliminate the scalar a in the full covariance: its Schur complement is block diagonal with SPD blocks, hence full SPD. Its inverse quadratic form is the sum of the two embedded inverse quadratic forms minus x_a². This follows from the standard partition quadratic form x_a² + (x_X−R_Xa x_a)^T S_X^{-1}(x_X−R_Xa x_a) + analogous Y. All off-diagonal signs follow from those of the pieces; cross entries vanish. Induction glues all blocks and proves the first assertion. Singletons are immediate.

### Necessity of the graph condition, explicit small-weight cycle construction

Suppose G contains a simple cycle of length m>=4. Choose four distinct vertices in cyclic order a,b,c,d, and let the four consecutive arcs have lengths ell_j>=1. For 0<epsilon<1 define precision K_e with diagonal1, with off-diagonal −epsilon^{1/ell_j} on each edge of arc j, and with −epsilon^M on every other edge of G, where M>4 is fixed; all nonedges zero. Thus the support is exactly G. For fixed G and small epsilon, SPD follows from strict diagonal dominance. Let U_e=K_e^{-1} and restrict covariance to the four marked vertices. Its precision W_e is the Schur complement over all other vertices.

First ignore the suppressed edges. Internal vertices of each arc form an independent chain; others are isolated. Eliminating an arc of length ell>=2 creates the adjacent marked precision entry −delta² times the endpoint-to-endpoint inverse of the interior chain, delta=epsilon^{1/ell}. That inverse entry equals delta^{ell−2}(1+o(1)): expand (I−delta C_path)^{-1}, whose first nonzero entry between those endpoints is the unique shortest path, and the finite graph operator norm bounds the remaining series by O(delta^{ell−1}). For ell=2 the endpoints coincide and the same statement follows from the diagonal 1. Length 1 contributes −epsilon directly. Consequently each consecutive marked pair has precision −epsilon(1+o(1)), every opposite pair zero, and diagonal 1+o(1) (the eliminated correction tends to zero). Restoring the suppressed edges changes the Schur complement by O(epsilon^M), by local smoothness of the Schur map near the identity, so opposite entries remain o(epsilon²). All inverse-M signs are also preserved by the Schur property.

Write W_e=D_e^{1/2}(I−N_e)D_e^{1/2} with D_e its positive diagonal, N_e diagonal zero, consecutive entries epsilon(1+o(1)) and opposite entries o(epsilon²). Its inverse after diagonal congruence is I+N_e+N_e²+..., with consecutive entries epsilon(1+o(1)), opposite entries 2epsilon²(1+o(1)) (exactly two length-two cycle routes), and diagonal 1+O(epsilon²). Normalizing the four covariance entries to correlation R_e has the same leading terms.

For fixed t in (0,1), R_e^{∘t}=I+E_e, consecutive E entries epsilon^t(1+o(1)), opposite entries 2^t epsilon^{2t}(1+o(1)), and diagonal zero. This is SPD near I. Expand its precision I−E_e+E_e²−...; for an opposite pair the coefficient is
(2−2^t)epsilon^{2t}+o(epsilon^{2t}) > 0.
The higher powers have norm O(epsilon^{3t}), negligible. Hence R_e^{∘t} is not inverse M. If the full U_e^{∘t} were inverse M, its four-vertex principal submatrix would be inverse M by the Schur property, as would its normalization R_e^{∘t}. Contradiction. This works on every graph containing any simple cycle of length >=4, including large cliques with all extra edges present, and gives an explicit family for every fixed subunit exponent.

## Scope and review

No claim about ordinary matrix powers, nonsymmetric kernels, exact values of the new entries, or an optimal graph-dependent exponent beyond the stated symmetric class. The weak diagram result for graph classes and exact support are both distinct from the known >=1 preservation result and tree result; priority remains provisional. In particular direct inspection of the 2012 DMS full text and the 2007 path-product paper would be useful before external claims. Independent review should test the zero-edge mutual-information calculation and persistence argument rather than numerical examples alone.
