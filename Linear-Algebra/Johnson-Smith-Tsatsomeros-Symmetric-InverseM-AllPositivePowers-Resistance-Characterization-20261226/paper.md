# Symmetric inverse M matrices: all positive Hadamard powers are inverse M exactly for exponential electrical resistance kernels

Mathematical manuscript, 26 December 2026; two independent internal cold mathematical and source audits passed. No first-priority claim. This gives the complete symmetric positive definite subclass of a question stated for all inverse M matrices, not the nonsymmetric case.

## Source and prior scope

Johnson, Smith and Tsatsomeros, Matrix Positivity (Cambridge 2020), Chapter 5, §5.16 after Example 5.16.4, p.128, asks which inverse M matrices have all positive Hadamard powers inverse M. Official chapter metadata: https://www.cambridge.org/core/books/abs/matrix-positivity/inverse-mmatrices/43BDD22F5B60FBA92D3BB464E8C9C892 , DOI 10.1017/9781108778619.006. A searchable copy of the book text confirms the question. The theorem below treats symmetric matrices only, including reducible ones.

The indispensable known power theorem is S. Chen, "Proof of a conjecture concerning the Hadamard powers of inverse M-matrices", Linear Algebra Appl. 422 (2007), 477–481, DOI 10.1016/j.laa.2006.11.005: entrywise powers alpha >= 1 of inverse nonsingular M matrices are again inverse M. Also Dellacherie, Martinez and San Martin, "Hadamard functions of inverse M matrices", SIAM J. Matrix Anal. Appl. 31 (2009), 289–315, DOI 10.1137/060651082, https://arxiv.org/pdf/math/0601688 , Theorem 2.3 (potentials).

The same authors' 2012 paper "Hadamard Functions that Preserve Inverse M-Matrices", DOI 10.1137/11082275X, https://epubs.siam.org/doi/10.1137/11082275X , explicitly studies sufficient conditions for fractional powers and exponentials. Full text not verified in this search; the publisher abstract and a zbMATH review describe sufficient conditions including a log bipotential class. Do not claim that all their sufficient classes are distinct, or that the exact theorem below is first. Their 2016 paper "Potentials of random walks on trees", LAA 501, 123–161, https://repositorio.uchile.cl/bitstream/handle/2250/140575/Potentials-of-random-walks-on-trees.pdf?sequence=1 , Theorem 2.8 already proves every positive power preserves the inverse-M tree class. Thus that subclass is explicit prior. Schoenberg's classical negative-type criterion for positive semidefinite exponential kernels and Laplacian resistance identities are also prior; positive definiteness alone is not the inverse-M condition.

Targeted queries for inverse M resistance distances, logarithmic Hadamard powers, infinitely divisible inverse M, Gaussian MTP2 powering, and block sparsity yielded no exact resistance iff classification in inspected accessible results; indexed specialty searches also showed no exact match. Searches are incomplete, particularly the 2012 full text. Live blakestone-x/math exact source gates repeated immediately before freezing: math/0601688, 10.1017/9781108778619.006, 10.1137/11082275X, and inverse M-matrices resistance Hadamard all zero. No external communication.

## Theorem

Let U be real symmetric positive definite and U^{-1} have nonpositive off-diagonal entries. Write U^{∘t} for entrywise powers, with 0^t=0 for t>0. Decompose its precision graph (edges ij iff (U^{-1})_{ij}<0) into connected components. Within each component, form the normalized correlation R by R_ij=U_ij/sqrt(U_ii U_jj). For a nonsingleton component all R_ij>0. Put D_ij=-log R_ij, H=I-11^T/n and B=-HDH/2.

The following are equivalent:
1. Every U^{∘t}, t>0, is an inverse nonsingular M matrix.
2. There exists a sequence t_k decreasing to zero for which U^{∘t_k} is inverse M.
3. On every nonsingleton component B is positive definite on 1-perp and B^+ has nonpositive off-diagonal entries, where + is Moore–Penrose pseudoinverse.
4. On every nonsingleton component D is the effective resistance matrix of a connected weighted graph on exactly these vertices, with some nonnegative conductances.

In case 4 the unique conductance Laplacian is L=B^+. Moreover t (R^{∘t})^{-1} converges to L/2 as t decreases to zero. Singleton components impose no conditions.

The criterion takes O(n^3) arithmetic operations after logarithm evaluation (exact-real arithmetic; no finite-bit decidability claim for exact zero expressions).

## Preliminary reductions

For a real symmetric positive definite Z matrix K, choose c >= max(diag K) with c also sufficiently large that the eigenvalues of C=I-K/c lie in [0,1). Then C is entrywise nonnegative, and K^{-1}=c^{-1} sum_{m>=0} C^m is entrywise nonnegative. Its entries within each connected component of the precision graph are strictly positive because a path gives a strictly positive term in the sum. Entries between components vanish. Thus one may treat connected blocks separately, with no loss under entrywise powers. Positive diagonal congruence preserves both positive definiteness and off-diagonal inverse sign and satisfies (S U S)^{∘t}=S^t U^{∘t} S^t for positive diagonal S. Normalize each block. Its strict Cauchy–Schwarz inequality gives 0<R_ij<1 for i != j, and D_ij>0.

A real symmetric inverse nonsingular M matrix is SPD: its inverse is symmetric positive-stable and hence SPD. All signs and eigenvalue bounds below thus concern SPD matrices.

1 implies 2. Conversely, 2 implies 1 by Chen's theorem: choose k with t_k <= t and then power U^{∘t_k} to the exponent t/t_k >=1. However, the direct argument below proves the characterization from 2 itself.

## Necessity, including exclusion of a singular contrast matrix

Work in one normalized connected component of order n>=2, write R_t=(exp(-tD_ij)), and take the assumed sequence of inverse M powers. Then in finite dimension
R_t=11^T-tD+O(t^2)
in operator norm. On contrasts, v^T R_t v=2t v^T Bv+O(t^2)||v||^2. Positivity gives B positive semidefinite.

Suppose B is singular on 1-perp. Choose a unit contrast v with Bv=0. Then v^T R_t v=O(t^2), so the least eigenvalue of R_t is at most C t^2. With K_t=R_t^{-1}, its trace is at least c t^{-2}. Normalize L_t=K_t/tr(K_t). These are positive definite Z matrices of trace one. Along a subsequence L_t converges to a PSD Z matrix L_0 of trace one. Since L_t R_t=I/tr(K_t)=O(t^2), taking the limit yields L_0 11^T=0, and hence L_0 1=0.

Right-multiplying the identity by H and dividing by t gives
L_t(-D H+O(t))=O(t).
Therefore L_0 D H=0. A symmetric Z matrix of zero row sums is the conductance Laplacian with edge weights -L_{0,ij}; its quadratic form is the sum over unordered edges w_ij (x_i-x_j)^2. Since trace one, it has some positive conductance edge ij. The contrast e_i-e_j lies in range(L_0), since the kernel consists precisely of vectors constant on each component of this conductance graph. From L_0 D H=0, it follows (by taking left products by range vectors and using symmetry of L_0) that (e_i-e_j)^T D H=0. In particular
0=(e_i-e_j)^T D(e_i-e_j)=-2D_ij,
contradicting D_ij>0. Thus B is strictly positive on 1-perp.

Use the orthonormal splitting span(1/sqrt n) and 1-perp. The R_t blocks are n+O(t), O(t) off-diagonal, and 2t B_|1perp+O(t^2). Its contrast Schur complement is 2t B_|1perp+O(t^2). Block inversion gives the contrast block of tK_t converging to (2B_|1perp)^{-1}, the cross block converging to zero (unscaled O(1)), and constant block converging to zero (unscaled O(1)). Hence
tK_t -> (1/2) B^+.
The off-diagonal sign passes to the limit for the assumed sequence, proving 3.

The singular-exclusion argument matters: a nonnegative-type distance may have a singular contrast Gram matrix despite all distinct points. Mere exponential positive definiteness cannot substitute for inverse signs.

## Resistance equivalence

With condition 3, L=B^+ is symmetric PSD, rank n-1, zero row sums and nonpositive off-diagonals. Its graph is connected by the kernel characterization above. The resistance between vertices ij is (e_i-e_j)^T L^+(e_i-e_j), obtained by solving Lx=e_i-e_j for unit current and taking the voltage drop; this is (e_i-e_j)^T B(e_i-e_j)=D_ij. Here H fixes the contrast and D has zero diagonal.

Conversely if D is an electrical resistance matrix, then D_ij=L^+_ii+L^+_jj-2L^+_ij, so double centering gives B=L^+. This also proves uniqueness of L.

## Sufficiency, including zero conductance entries

Assume 3. To get strict off-diagonal signs initially, use
D_e=D+e(11^T-I), B_e=B+eH/2, e>0.
On contrasts B_e^{-1}=L(I+eL/2)^{-1}, and on the constants B_e^+=0. Thus on the full space
B_e^+=(2/e)[I-(I+eL/2)^{-1}].
The resolvent (I+eL/2)^{-1} has strictly positive entries because it is the inverse of an SPD Z matrix with connected graph (Neumann argument above). Hence B_e^+ has strictly negative off-diagonals. B_e is SPD on contrasts and D_e is its squared Euclidean distance matrix. To see the latter, choose Gram vectors z_i for B_e; double centering gives their squared distances, and the difference between two hollow symmetric matrices with the same double centering is zero: if H E H=0 then E=1a^T+a1^T and E_ii=2a_i=0. The same construction applies for e=0.

For every t>0 the matrix R_{t,e}=(exp(-tD_{e,ij})) is strictly SPD. Elementary proof: up to positive diagonal congruence this is (exp(2t z_i^T z_j)); its power-series quadratic form is a sum of squared tensor combinations with positive coefficients. If the form vanishes, all tensor combinations vanish. Choose w with distinct w^T z_i (the z_i are distinct since D_{e,ij}>0). Projecting powers onto w gives vanishing Vandermonde moments of orders 0,...,n-1, so the coefficients are all zero.

By the block calculation already proved, tR_{t,e}^{-1}->B_e^+/2 as t decreases to zero. Every off-diagonal limit is strictly negative, so R_{t,e} is inverse M for all sufficiently small positive t. Fix any t>0 and choose such a smaller positive t0<=t. Chen's known theorem applied to R_{t0,e}^{∘(t/t0)} gives R_{t,e} inverse M. Now let e decrease to zero. The unperturbed R_t is SPD by the same Gaussian Gram argument, so inversion is continuous and all inverse off-diagonal signs pass to the limit. Hence R_t is inverse M for every t>0.

This proves all implications and the precise normalized precision limit. No nonsymmetric assertion is made. Taking disconnected blocks merely gives independent resistance graphs, not infinite resistance entries in the finite D definition.

## Review checklist

Recheck the Chen theorem's precise nonsingular convention; 2012 DMS full paper may conceivably contain the same symmetric characterization, so source priority remains provisional. Independent reviewers should particularly test the trace-normalization singular exclusion and the factor 1/2 in the limit. Two companion claims about exact support at every t>1 and graph critical exponents are separate and are not asserted here.
