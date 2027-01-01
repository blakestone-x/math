# Universal Perron spectral-radius patterns for positive-semidefinite blocks

## Abstract

In 1988 Roger A. Horn asked when a matrix partitioned into positive-semidefinite square blocks has its spectral radius as an eigenvalue, a question recorded by Xingzhi Zhan in his ICCM 2007 survey. Such matrices interpolate nonnegative scalar matrices and positive-semidefinite matrices, but the property is false for general block arrangements. We give exact classifications of the directed block zero patterns that guarantee this spectral Perron property for every choice of blocks of any fixed size \(m\ge2\), and of the undirected patterns that guarantee it when the whole matrix is Hermitian. In the directed case, every strongly connected component must be either a singleton or a loopless two-cycle. In the globally Hermitian case, the exact condition is bipartiteness of the off-diagonal pattern, with diagonal loops arbitrary. Necessity uses three explicit directed obstructions and an exact Fourier calculation for frustrated odd cycles. Every failing pattern has witnesses with all allowed blocks positive definite, including real rational witnesses in every block size. Thus the classifications depend only on the block support, not on the numerical ranks of its permitted blocks. This solves a universal-support version of Horn's broader question; it does not seek a numerical criterion for all individual block matrices.

## 1. Statement and conventions

Let \(G\) be a finite directed simple graph on \(n\ge1\) vertices, where loops are allowed and parallel arcs are not needed. Fix a block size \(m\ge1\). Consider the family \(\mathcal B_m(G)\) of matrices \(A=(A_{ij})_{i,j=1}^n\) of order \(nm\) over \(\mathbb C\), where every block \(A_{ij}\) is Hermitian positive semidefinite of order \(m\), and \(A_{ij}=0\) unless the arc \(i\to j\) belongs to \(G\). No equality of opposite off-diagonal blocks is required. The reversal of the row-to-column convention does not affect any of the classifications below. Call a permitted matrix *exact positive-definite support* if every allowed block is positive definite and all forbidden blocks are zero.

Here the spectral Perron property means only
\[
 \rho(A)\in\sigma(A),
 \qquad
 \rho(A)=\max_{\lambda\in\sigma(A)}|\lambda|.
\tag{1}
\]
In particular the property holds for a nilpotent matrix because zero is an eigenvalue. We are not imposing an entrywise nonnegative eigenvector, simplicity, or a cone-invariance condition. The terminology matches Horn's property as reproduced by Zhan.

**Theorem A (directed patterns).** Fix \(m\ge2\). The following are equivalent.
1. Every \(A\in\mathcal B_m(G)\) has (1).
2. Every exact-positive-definite-support matrix in \(\mathcal B_m(G)\) has (1).
3. Every strongly connected component of \(G\) is either a singleton (with its loop arbitrary), or has precisely two vertices, both directed arcs between them and no loop.

Moreover the same equivalence holds over real symmetric positive-semidefinite blocks; whenever (3) fails, there is a real rational matrix of exact positive-definite support without (1).

For the Hermitian version, let \(G\) have symmetric off-diagonal arcs and allow arbitrary loops. Consider only those \(A\in\mathcal B_m(G)\) which are globally Hermitian. As the individual blocks are Hermitian, this means \(A_{ji}=A_{ij}\).

**Theorem B (globally Hermitian patterns).** Fix \(m\ge2\). Every such globally Hermitian \(A\) has (1) if and only if the underlying undirected off-diagonal graph of \(G\) is bipartite. The conclusion is unchanged if only exact-positive-definite-support matrices are tested. Every nonbipartite pattern has a counterexample with real rational symmetric positive-definite allowed blocks and a globally real symmetric matrix.

For \(m=1\) all patterns in both theorems have (1) by the ordinary Perron–Frobenius theorem. Thus the threshold between scalar and matrix blocks is exactly two.

## 2. Directed sufficiency and robust exact-support transfer

A permutation of the block indices using a topological order of the strongly connected components puts every permitted matrix in block triangular form, whose diagonal pieces are the restrictions to the components. Its spectrum, with multiplicities, is their spectral union. Therefore it suffices to show each allowed component has (1), because a component attaining the largest component spectral radius supplies that nonnegative real eigenvalue for the whole matrix.

For a singleton, the diagonal piece is a positive-semidefinite matrix or zero. Its largest eigenvalue is equal to its spectral radius. For a loopless two-cycle the piece has the form
\[
 L=\begin{pmatrix}0&B\\ C&0\end{pmatrix},
 \qquad B,C\succeq0.
\]
The characteristic identity
\[
\det(xI-L)=\det(x^2I_m-BC)
\tag{2}
\]
follows by block elimination for \(x\ne0\) and hence by polynomial identity for all \(x\). The matrix \(BC\) has the same characteristic polynomial as \(B^{1/2}CB^{1/2}\): apply \(\det(zI-XY)=\det(zI-YX)\) to \(X=B^{1/2},Y=B^{1/2}C\). The latter matrix is positive semidefinite even when \(B\) is singular. Thus all eigenvalues of \(BC\) are nonnegative real, and (2) shows that the spectrum of \(L\) consists of positive and negative square roots of these values, with zero where appropriate. In particular its spectral radius is an eigenvalue. This proves 3 \(\Rightarrow\) 1 in Theorem A.

The implication 1 \(\Rightarrow\) 2 is immediate. To prove the converse necessity in both theorems, it suffices to construct a real positive-semidefinite-block counterexample using a subpattern of the failing pattern, possibly setting many allowed blocks to zero. Indeed the failure of (1) is open in the entries of a fixed-dimensional matrix. To see this, if \(A_\ell\to A\) and each \(\rho(A_\ell)\) is an eigenvalue of \(A_\ell\), continuity of the spectral radius together with continuity of the determinant yields \(\det(\rho(A)I-A)=0\). Spectral-radius continuity follows, for instance, from continuity of the roots of the characteristic polynomial as a multiset; this is valid also for defective matrices. Thus the set of matrices with (1) is closed.

Every real positive-semidefinite \(2\times2\) block used below can be embedded in the leading \(2\times2\) corner of an \(m\times m\) block with the remaining entries zero. The resulting matrix is permutation-similar to the original \(2n\times2n\) matrix plus a zero block, so a counterexample with positive spectral radius remains a counterexample. If some additional graph vertices or arcs occur, also give them zero blocks at first; this only adjoins further zero spectral components. Now add \(\varepsilon I_m\) to every allowed block, including previously zero ones, and do not alter forbidden blocks. Every allowed block becomes positive definite, and for sufficiently small positive \(\varepsilon\) the failure of (1) persists by openness. If the starting matrix and support are globally symmetric, choosing the same \(\varepsilon\) for opposite blocks preserves global symmetry. Rationality can be enforced as well: where a starting rank-one vector involves real coordinates, approximate it by a rational vector first, retaining positive semidefiniteness and the open failure; then choose rational \(\varepsilon>0\) sufficiently small. The proofs below produce failures already in size \(m=2\). In particular all necessity arguments apply to statement 2 and to exact support, not merely to a relaxed support family.

## 3. Three directed obstructions

### 3.1 Directed simple cycle of length at least three

Suppose \(G\) contains a directed simple cycle with \(k\ge3\) distinct vertices. Assign positive-semidefinite rank-one blocks \(P_i=v_i v_i^T\) around its arcs and all other blocks zero. Take the vectors
\[
 v_1=(1,0)^T,\quad v_2=(1,1)^T,\quad v_3=(-1,2)^T,
 \quad v_i=v_1\ (4\le i\le k).
\]
Their consecutive inner products, including the closing pair, have product \(-1\): the first two inner products are \(1,1\), the third-to-next (or closing, if \(k=3\)) is \(-1\), and the remaining repeated-vector inner products are \(1\). Each cyclic product of the \(P_i\) is rank one with trace \(-1\); indeed
\[
 \operatorname{tr}(P_1\cdots P_k)
   =\prod_{i=1}^k (v_i^T v_{i+1}),\qquad v_{k+1}=v_1,
\]
and cyclic shifts preserve the trace. Each product thus has nonzero eigenvalue \(-1\), with its remaining eigenvalues zero.

Let \(L\) be the block adjacency operator on this directed cycle. Then \(L^k\) is block diagonal with these cyclic products on its diagonal (in one cyclic orientation or a cyclic shift of it). Consequently \(\rho(L^k)=1\), so \(\rho(L)=1\) by spectral mapping. Every nonzero eigenvalue \(\lambda\) of \(L\) satisfies \(\lambda^k=-1\), again by spectral mapping, and hence cannot equal the positive real number \(1\). This proves failure of (1) on the directed cycle.

### 3.2 Bidirected two-edge star

Suppose a center vertex is joined to two distinct neighbors by both directed arcs in each direction. No loops or other arcs are needed. In the corresponding three block coordinates set
\[
 L=\begin{pmatrix}0&B_1&B_2\\C_1&0&0\\C_2&0&0\end{pmatrix},
\]
where for any positive rational \(a\)
\[
\begin{aligned}
 B_1&=(1,0)^T(1,0), &C_1&=(1,a)^T(1,a),\\
 B_2&=(0,1)^T(0,1), &C_2&=(-a,1)^T(-a,1).
\end{aligned}
\]
All four blocks are rank-one positive semidefinite. Their products satisfy
\[
 B_1C_1+B_2C_2=\begin{pmatrix}1&a\\-a&1\end{pmatrix}.
\tag{3}
\]
For a nonzero eigenvalue \(\lambda\), eliminate the two leaf coordinates: \(\lambda^2\) is an eigenvalue of (3), and conversely each square root of either eigenvalue of (3) has a nonzero eigenvector by lifting the center vector into the leaf coordinates. The eigenvalues of (3) are \(1\pm ia\). Thus the nonzero spectrum contains no real eigenvalue and is nonempty. The resulting matrix fails (1).

### 3.3 Two-cycle with a loop at one vertex

Suppose two vertices have both arcs between them, and at least one has a loop. Relabel so this loop is at the first vertex. The following \(2\times2\) blocks give an explicit rational counterexample:
\[
 L=\begin{pmatrix}A&B\\C&0\end{pmatrix},\qquad
 A=\begin{pmatrix}1&-1\\-1&1\end{pmatrix},\
 B=\begin{pmatrix}16&0\\0&0\end{pmatrix},\
 C=\begin{pmatrix}1&4\\4&16\end{pmatrix}.
\tag{4}
\]
Each is rank-one positive semidefinite. As in (2), elimination now gives
\[
 \det(xI_4-L)=\det(x^2I_2-xA-BC)
            =x(x^3-2x^2-16x+80).
\tag{5}
\]
For the last equality, \(BC=\begin{pmatrix}16&64\\0&0\end{pmatrix}\), and the \(2\times2\) determinant is
\[
 (x^2-x-16)(x^2-x)-x(x-64).
\]
Its expansion is (5). The cubic factor has no nonnegative real root. Substitute \(x=4z\) and divide by \(64\). The cubic becomes
\[
 z^3-\tfrac12 z^2-z+\tfrac54
   =(z-1)^2(z+\tfrac32)+z-\tfrac14.
\]
For \(z\ge1/4\) this is strictly positive (the squared term and last term cannot both vanish). For \(0\le z<1/4\), the original polynomial is at least \(5/4-1/4-1/32>0\). On the other hand the cubic has a negative real root by continuity from negative infinity to zero, so the spectral radius of \(L\) is positive. Since there is no positive real eigenvalue, (1) fails. This works if either only one loop is permitted or both loops are permitted; in the latter case set the other loop to zero initially and use the exact-support transfer of §2.

## 4. Directed combinatorial exhaustion

Suppose a strongly connected component of \(G\) has at least two vertices. If that component contains a directed simple cycle of length at least three, §3.1 applies. Otherwise every arc \(i\to j\) between distinct vertices of the component has its reverse arc \(j\to i\). Indeed there exists a directed path from \(j\) to \(i\) inside the component; choose a shortest such path. It has no repeated vertices, so unless it has length one (the reverse arc), concatenating the initial arc with that path gives a directed simple cycle of length at least three.

Deleting loops, the underlying undirected graph of the component is therefore connected, and each undirected edge represents both orientations. If it had an undirected simple cycle of length at least three, choosing its edges consistently oriented would give a forbidden directed simple cycle. Hence this underlying graph is a tree. If the component has at least three vertices, some vertex has at least two distinct neighbors; their bidirected arcs give §3.2. The only remaining possibility is the two-vertex bidirected edge. If any loop is permitted there, §3.3 applies. Otherwise it is exactly the loopless two-cycle permitted in Theorem A.

Thus every violation of condition 3 contains at least one of the three directed obstructions, which yield exact positive-definite-support counterexamples by §2. This establishes 2 \(\Rightarrow\) 3 and proves the first theorem. It also gives a simple linear-time recognition algorithm for the universal condition: compute strongly connected components and inspect their sizes and loops.

## 5. Globally Hermitian patterns

### 5.1 Bipartite sufficiency

Let \(G\) be an undirected bipartite off-diagonal pattern, with diagonal loops arbitrary, and \(A\) a globally Hermitian positive-semidefinite-block matrix of this pattern. Write \(A=D+O\), where \(D\) is the block diagonal (hence \(D\succeq0\)), and \(O\) is the off-diagonal part. For one bipartition put \(J\) equal to \(+I_m\) on one side and \(-I_m\) on the other, with any choices at isolated vertices. Then \(JAJ=D-O\), and
\[
 A+JAJ=2D\succeq0 .
\tag{6}
\]
Let \(v\) be a unit eigenvector of the global Hermitian \(A\) for its smallest eigenvalue. In particular \(\|Jv\|=1\), and using (6),
\[
 \lambda_{\max}(A)\ge (Jv)^*A(Jv)
 =2v^*Dv-\lambda_{\min}(A)\ge-\lambda_{\min}(A).
\]
It follows that the eigenvalue of largest absolute magnitude is attained on the positive side, including the zero case. Thus (1) holds. This elementary sign-switch proof requires only positive-semidefinite diagonal blocks; the positive-semidefinite off-diagonal assumption is not needed for sufficiency beyond symmetry.

### 5.2 A frustrated odd cycle

If the undirected graph is nonbipartite, take an odd simple cycle of length \(k\ge3\) with vertices indexed by \(i\in\mathbb Z/k\mathbb Z\) and set all blocks outside its edges zero. Work in block dimension two. Assign to edge \(i,i+1\) the rank-one real orthogonal projector \(P_i=u_i u_i^T\) in both directions, where
\[
 u_i=(\cos(i\theta_0),\sin(i\theta_0))^T,\qquad
 \theta_0=\pi-\pi/k .
\]
These are periodic because \(k\theta_0=(k-1)\pi\) is an integer multiple of \(2\pi\) when \(k\) is odd. Every pair of consecutive edge vectors (including across the wrap) has inner product
\[
 c=\cos\theta_0=-\cos(\pi/k)\in(-1,0).
\tag{7}
\]
The global block matrix \(L\) is real symmetric, and acts by
\[
 (Lv)_i=u_{i-1}(u_{i-1}^T v_{i-1})+u_i(u_i^T v_{i+1}),
\]
where \(v_i\in\mathbb R^2\). The local transform
\[
 x_i=u_{i-1}^T v_i,\qquad y_i=u_i^T v_i
\]
is invertible at each vertex, since the corresponding Gram matrix is \(\begin{pmatrix}1&c\\c&1\end{pmatrix}\) with \(1-c^2>0\). Applying the transform to the eigenvalue equation gives exactly
\[
 \lambda x_i=y_{i-1}+c x_{i+1},\qquad
 \lambda y_i=c y_{i-1}+x_{i+1}.
\tag{8}
\]
The coefficients are now constant around the cycle. Fourier diagonalization in the cyclic index yields, at angle \(\theta=2\pi j/k\), the \(2\times2\) matrix
\[
 \begin{pmatrix}c e^{i\theta}&e^{-i\theta}\\
                 e^{i\theta}&c e^{-i\theta}\end{pmatrix}.
\]
Its trace is \(2c\cos\theta\), and determinant \(c^2-1\), so its eigenvalues are
\[
 \lambda_\pm(\theta)
 =c\cos\theta\pm\sqrt{1-c^2\sin^2\theta}.
\tag{9}
\]
They are real; the plus eigenvalue is positive and the minus eigenvalue is negative because the determinant is strictly negative. The invertible local transform and full Fourier decomposition give precisely the complete \(2k\)-dimensional spectrum with multiplicity. At \(\theta=0\) the negative eigenvalue is \(c-1=-(1+|c|)\). Every spectral value has magnitude at most \(1+|c|\) by (9) and the triangle inequality. But the positive branch can equal \(1+|c|\) only if \(c\cos\theta=|c|\) and the square root is one; since \(c<0\), this requires \(\cos\theta=-1\), equivalently \(\theta=\pi\) modulo \(2\pi\). Such an angle is excluded by odd \(k\). Thus the positive branch has strictly smaller maximum, while the spectral radius \(1+|c|\) is attained at a negative eigenvalue. This is a globally real symmetric counterexample to (1). Approximate the edge vectors by real rational vectors and use the positive-definite transfer of §2, with symmetric opposite blocks, to obtain the claimed exact rational support.

Every nonbipartite undirected graph contains an odd simple cycle. Thus §5.2 gives necessity, and §5.1 gives sufficiency, proving Theorem B. Its universal pattern condition can be recognized by an ordinary bipartiteness test. Allowed diagonal loops pose no restriction in the globally Hermitian theorem, in contrast with loops within a two-vertex genuinely directed component of Theorem A.

## 6. Historical scope and sources

X. Zhan, *Open problems in matrix theory*, Proceedings of the Fourth International Congress of Chinese Mathematicians (ICCM 2007), published proceedings, §12, Problem 16 (printed author-manuscript page 8), records Roger A. Horn's 1988 unpublished question. The actual typeset author text was inspected via the publicly indexed mirror https://www.scribd.com/document/228531118/matrix-theory ; an older author PDF URL is currently inaccessible in our search. The statement asks for necessary and/or sufficient conditions for the spectral radius of a matrix with positive-semidefinite blocks to be an eigenvalue. It notes prior numerical examples with and without the property, and distinguishes scalar nonnegative matrices and a single positive-semidefinite block. We study exactly the universal support formulation, which is a numerical-condition-independent structural subproblem of this question, not the whole unrestricted individual-matrix problem.

A later direct counterexample to the general two-by-two block question, with all four blocks themselves positive definite of size two, is posted by pancini, July 10, 2025, at https://math.stackexchange.com/questions/5082151/spectral-radius-of-block-matrix-with-positive-semidefinite-blocks (actual answer and numerical spectrum inspected). That example is credited; no first claim is made for failure on a fully occupied \(2\times2\) block pattern. Here the exact single-loop obstruction (4)–(5), together with the directed cycle and bidirected star, identifies all universally safe directed patterns, while the odd-cycle theorem treats the globally Hermitian restriction separately. The elementary positive-semidefinite product spectral fact, Perron–Frobenius for scalar nonnegative matrices, strongly connected component triangularization, and the bipartite sign-switch identity are prior standard tools. The novelty claim is only the combined exact universal classifications and robust witnesses, subject to independent search.

Final source and independent review receipt: both prior and combinatorics reviewers cold-reconstructed the complete 19,092-byte mathematical proof, including closedness and rational exact-PD support, the looped cubic, the SCC tree exhaustion and the odd-cycle local-coordinate Fourier calculation. Both found no gap. The current primary search found the exact Zhan Problem 16 typeset author text in the cited mirror (the original author PDF URL remains unavailable), the distinct 2025 pancini counterexample already credited, and no exact universal block-pattern classification. Fresh live WRS (14,045 entries) and AIRR (5,295 entries) searches for Horn–Zhan, block positive-semidefinite and Perron aliases returned no matching scope. The fresh own repository tree at d707036… likewise returned no corresponding Horn–Zhan or block-Perron pattern result. These are scoped prior and internal proof checks, not an external priority guarantee.
