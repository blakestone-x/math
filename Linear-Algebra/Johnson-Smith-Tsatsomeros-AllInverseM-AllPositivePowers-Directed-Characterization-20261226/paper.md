# All inverse M matrices under every positive Hadamard power: exact finite sign criterion and a cubic-time balanced directed Laplacian characterization in the irreducible case

Mathematical manuscript, 26 December 2026; two independent internal cold mathematical and source audits passed. This extends the separate symmetric result to nonsymmetric matrices, in particular giving an exact finite test even for reducible matrices with zeros. No claim of first discovery or computational bit complexity. The irreducible theorem is structural; the general finite test is a finite exponential-size sign criterion (with exact real comparison assumptions), not a comparable sparsity characterization.

## Source and priority

Johnson, Smith and Tsatsomeros, Matrix Positivity, Cambridge 2020 §5.16 after Example 5.16.4, p128 asks which inverse M matrices have every positive Hadamard power inverse M. Official chapter DOI10.1017/9781108778619.006, https://www.cambridge.org/core/books/abs/matrix-positivity/inverse-mmatrices/43BDD22F5B60FBA92D3BB464E8C9C892 . Source exact text identified in searchable book copy. Our symmetric companion [symmetric effective-resistance theorem](../Johnson-Smith-Tsatsomeros-Symmetric-InverseM-AllPositivePowers-Resistance-Characterization-20261226/README.md) gives electrical resistance interpretation. The present theorem applies all real inverse nonsingular M matrices, and gives a considerably simpler structural criterion in the irreducible case.

Prior central power theorem: S. Chen, Proof of a conjecture concerning the Hadamard powers of inverse M-matrices, LAA422 (2007) 477–481, DOI10.1016/j.laa.2006.11.005, https://www.sciencedirect.com/science/article/pii/S0024379506005064 . The theorem is stated for r>1; r=1 tautological. Also Dellacherie, Martinez and San Martin, Hadamard functions of inverse M matrices, https://arxiv.org/pdf/math/0601688 , DOI10.1137/060651082.

The latter authors' 2012 Hadamard Functions that Preserve Inverse M-Matrices, DOI10.1137/11082275X, https://epubs.siam.org/doi/10.1137/11082275X , studies sufficient conditions for fractional powers and exponentials, including log bipotential classes per the zbMATH summary at https://portal.mardi4nfdi.de/wiki/Hadamard_functions_that_preserve_inverse_%5C%28M%5C%29-matrices . Full text not inspected, hence exact overlap unverified, and their 2014 monograph Inverse M-Matrices and Ultrametric Matrices, DOI10.1007/978-3-319-10298-6, Chapter Hadamard Functions pp165–213 also not inspected in full. Their 2016 tree all-power class is prior; Johnson–Smith 2007 path-product eventual-power characterization is prior. Searches for nonsymmetric inverse M Hadamard powers, directed resistance/logarithm, infinitesimal/divisibility, and related primary literature gave no exact balanced contrast inverse characterization in accessible results. The finite sign test is an elementary consequence of the known Chen theorem and exponential-polynomial properties; do not claim a new general mechanism for exponential sums. Publication priority remains provisional. Exact live repo source gates for 2020 chapter DOI, 2012 DMS DOI, math/0601688 and inverse M-matrices resistance Hadamard all zero before companion preparation.

## Definitions

A nonsingular M matrix is sI−Q with Q entrywise nonnegative and s>rho(Q); equivalently a Z matrix with nonnegative inverse, or a Z matrix K for which Kx>0 for some x>0. The latter equivalence follows by positive diagonal similarity to a strictly row-diagonally-dominant Z with positive diagonal, hence nonsingular M by the Neumann representation. An inverse M matrix U is the inverse of one. In particular U>=0, positive diagonal, all principal minors positive; the latter property follows by Schur complement or Jacobi's complementary minors identity and positivity of principal minors of a nonsingular M. A strongly connected off-diagonal graph of K=U^{-1} is equivalent to U>0 by the standard Neumann series on directed paths.

For nonnegative U, write U_t=U^{∘t} (zero stays zero for t>0). The known Chen theorem implies that U_t is inverse M for every t>0 iff it is inverse M along a sequence of t decreasing to zero, iff it is inverse M for every sufficiently small t>0. Indeed choose t0<=t from the condition and apply exponent t/t0>=1.

## Theorem 1 (finite exact general criterion)

Let U be any n by n inverse nonsingular M matrix, with no symmetry or strict positivity assumption. For the following finite list of exponential sums:
F_0(t)=det U_t,
F_ij(t)=adj(U_t)_ij (i!=j),
expand the determinant, omitting every permutation term involving any zero entry. A nonzero term has coefficient +1 or −1 (cofactor sign included) times exp(t lambda), where lambda is the sum of the logarithms of its positive entries. Combine equal lambda. For each sum F, let m be the number of distinct exponents with nonzero combined coefficient; if m=0 the sum is identically zero. Otherwise define its moments M_r= sum_lambda c_lambda lambda^r for r=0,...,m−1. At least one of these moments is nonzero, and define sign(F) to be the sign of the first nonzero one. For identically zero F define sign(F)=0.

Then every positive Hadamard power of U is inverse M if and only if sign(F_0)=+1 and sign(F_ij)<=0 for all i!=j. This is a finite necessary and sufficient condition involving only the entries of U. The determinant list has at most n! terms and each adjugate entry at most (n−1)! terms. This is an exact-real sign characterization, not an efficient ordinary bit-model algorithm.

Proof: Every listed sum extends analytically to t=0 by the displayed exponential sum, even if U has some zero entries. Nonzero moments among orders 0,...,m−1 follow from invertibility of the Vandermonde matrix on the distinct real exponents. Taylor expansion gives exactly the prescribed sign throughout some interval (0,delta). Since U is nonsingular at t=1, F_0 cannot be identically zero. The matrix U_t is entrywise nonnegative, so a positive determinant and nonpositive off-diagonal adjugate imply that its inverse is a Z matrix with nonnegative inverse U_t, hence nonsingular M. Conversely inverse M implies positive determinant (the eigenvalues of its inverse have strictly positive real parts and real determinant is positive) and nonpositive off-diagonal adjugate. Thus the finite signs are precisely the small-t condition; Chen then gives all t.

## Theorem 2 (irreducible structural criterion)

Let U be an inverse nonsingular M matrix with every entry positive. Normalize on the left by its diagonal so that R_ij=U_ij/U_ii, R_ii=1 (this does not affect power preservation, because (SU)^{∘t}=S^t U^{∘t} for positive diagonal S, and multiplication by a positive diagonal preserves nonsingular M). Put D_ij=−log R_ij (real, hollow, not necessarily nonnegative or symmetric), H=I−11^T/n and B=−HDH. Thus B1=0 and 1^T B=0. For n>=2, let B_H be its linear restriction to the contrast space H R^n. Define L to be the inverse of B_H on this contrast space extended to annihilate constants, whenever B_H is invertible (this extension agrees with the Moore–Penrose pseudoinverse since B is block diagonal in the orthonormal constant/contrast splitting).

The following conditions are equivalent:
(i) every U_t, t>0, is inverse M;
(ii) inverse M along arbitrarily small positive powers;
(iii) B_H is invertible and L has nonpositive off-diagonal entries.
Here L has zero row and column sums, rank n−1, and nonpositive off-diagonal entries. Equivalently it is a strongly connected balanced directed conductance Laplacian: out-degree equals in-degree at every vertex. It need not be symmetric. Moreover
t (R_t)^{-1} -> L
as t decreases to zero.

For symmetric normalized R, B is twice the resistance Gram matrix used in the symmetric companion, so this L is half the unique electrical conductance Laplacian; factors match. A different initial positive diagonal left/right normalization with diagonal fixed to one changes D by a potential difference a_i−a_j, which is killed by double-centering and does not change B. The criterion uses O(n³) arithmetic operations after logarithm evaluations (exact-real arithmetic). Singleton positive matrices are trivial.

### Lemma 1 (balanced Laplacian components)

For a real Z matrix A with A1=0 and 1^T A=0, write w_ij=−A_ij>=0 for i!=j; diagonals are row sums of w. Both balance identities give
x^T A x=(1/2)sum_{i!=j} w_ij (x_i−x_j)^2
for real x. Consequently kernel(A)=kernel(A^T) is precisely the vectors constant on each weakly connected component of the weighted graph: a kernel vector has zero energy and is constant along each edge; conversely such a vector is annihilated by A and A^T. Each weak component also is strongly connected: its directed SCC condensation is acyclic; if a source SCC had an outgoing edge, the sum of balance equations over it would imply equally positive incoming edge weight, contradicting source status. Thus no inter-SCC edge. In particular for any edge ij, e_i−e_j is in range(A^T).

### Lemma 2 (nonsingular closure on positive matrices with strict pair minors)

Let A_m be entrywise positive inverse M matrices converging to an entrywise positive matrix A for which A_ii A_jj > A_ij A_ji for i!=j. Then A is inverse M.

Suppose A singular. The inverses K_m have diverging norm, positive diagonals and nonpositive off-diagonal entries. For any row i pick any column j!=i (n>=2; the singleton case is immediate). The identity K_m A_m=I gives
sum_{k!=i} |(K_m)_ik| (A_m)_kj=(K_m)_ii (A_m)_ij .
Because all entries of A_m are bounded above and away from zero uniformly for large m, the absolute row offsum is at most C (K_m)_ii. Hence norm(K_m)<=C' tr K_m, and tr K_m->infty. Normalize T_m=K_m/tr K_m and extract a limit T with trace1 and nonpositive off-diagonals. The identities K_m A_m=A_m K_m=I yield TA=AT=0. Set x=A1>0, y=A^T1>0. Thus Tx=0, y^T T=0. With positive diagonal matrices X=diag x, Y=diag y, the matrix Y T X is a balanced Z Laplacian (nonzero since trace T=1). Pick its positive weight edge ij. For each column k of A, the vector X^{-1} A_.k is annihilated by Y T X since TA=0. By Lemma 1, (A)_ik/x_i=(A)_jk/x_j for all k. In particular columns i,j give A_ii A_jj=A_ij A_ji, contradicting strictness. Thus A is nonsingular. Its inverse is a Z matrix by continuity and A>=0, so it is inverse M. 

The row bounds in this lemma rely on actual positivity; no claim for arbitrary limits with zeros.

### Necessity of the directed criterion, including singular contrasts

By normalization, work with R_t=(exp(−tD_ij)). Since U inverse M and all principal minors positive, its normalized R has R_ij R_ji<1 for i!=j. Thus D_ij+D_ji>0. In operator norm
R_t=11^T−tD+O(t²).
Assume a sequence of t tending to zero on which R_t inverse M, write K_t=R_t^{-1}. If B_H singular, pick nonzero v in 1-perp with HDv=0, so Dv=c1. Then
R_t(v+tc/n *1)=O(t²)
while v+tc/n *1 has norm bounded below. Hence norm(K_t)>=c_0 t^{-2}. Row bounds exactly as in Lemma 2 apply uniformly since R_t→11^T, so trace(K_t)>=c_1 t^{-2}. Normalize T_t=K_t/tr K_t. Extract a subsequential limit T of trace1 with nonpositive off-diagonals. From T_t R_t=R_t T_t=I/tr K_t=O(t²) and R_t→11^T we have T1=0 and 1^T T=0. Then right-multiplying T_t R_t=(I/tr K_t) by H, dividing by t and passing to the limit yields T D H=0.

The nonzero balanced Z Laplacian T has an edge ij, and e_i−e_j in range(T^T) by Lemma 1. Therefore
0=(e_i−e_j)^T D H(e_i−e_j)=−D_ij−D_ji<0,
contradiction. Thus B_H invertible.

In the orthonormal constant/contrast splitting, R_t has blocks n+O(t), off-diagonal O(t), contrast t B_H+O(t²). Its contrast Schur complement is t B_H+O(t²), irrespective of symmetry. Ordinary block inversion gives t K_t->L, since unscaled cross and constant blocks are O(1). The off-diagonal sign passes to the limit; hence (iii). Balance and rank ensure strong connectivity as in Lemma 1.

### Sufficiency, including nonstrict signs

Assume (iii). For e>0 perturb D_e=D+e(11^T−I), so B_e=B+eH. On contrasts its inverse extended by zero equals
L_e=L(I+e L)^{-1}=(1/e)[I−(I+eL)^{-1}].
The resolvent is strictly positive entrywise: I+eL is a row-strictly-diagonally-dominant nonsingular M matrix with strongly connected graph, so its inverse is positive by the Neumann path expansion. Consequently L_e has strictly negative off-diagonals. This also proves B_e invertible on contrasts (I+eL invertible on the full space).

Define R_{t,e}=exp(−tD_e) entrywise. The same block inverse expansion at t down to zero proves invertibility for all sufficiently small t>0 and t R_{t,e}^{-1}->L_e. Thus the inverses have strictly negative off-diagonals for small t. Since R_{t,e}>0, their inverses are nonsingular M by the Z plus inverse-nonnegative characterization. Chen's power theorem now gives every R_{t,e} inverse M for every t>0.

Fix t>0 and pass e down to zero. R_{t,e}→R_t positive. Its strict pair minors hold because (R_t)_ii(R_t)_jj=1 and (R_t)_ij(R_t)_ji=(R_ij R_ji)^t<1, inherited from the given U. Lemma 2 applies, so R_t inverse M for each t>0. Thus (iii) implies (i), and (i) implies (ii) trivially.

This proof never assumes ordinary SPD kernels or uses Schoenberg's symmetric theorem. The pairwise strictness needed is exactly the given inverse M principal 2x2 condition.

## Scope and open refinements

Theorem 1 formally gives a complete finite test for all inverse M matrices (including reducible cases with zero and asymmetric reachability entries), leveraging a prior power theorem. Theorem 2 is much stronger computationally and conceptually when U is positive, i.e. precision irreducible. No cubic-time structural classification for arbitrary reducible nonsymmetric matrices with asymmetric zero patterns is claimed. No claim that B's entries themselves must have nonnegative symmetric part before necessity, nor that L equals an ordinary symmetric electrical resistance Laplacian outside the symmetric case.

Priority unresolved with the DMS 2012 article and 2014 monograph. In particular their sufficient log-potential conditions may imply portions of sufficiency; our direct proof invokes only Chen's theorem. Two internal cold reviewers independently checked the singular trace argument, balanced-Laplacian identity and positive-limit closure; external review and exact priority remain open. The separate symmetric support theorem is not assumed here. 
