# Exact rational PSD-to-CPSD rank transfer on positive definite matrices with supplied rational completely positive factorizations

Blake Stone — January 1, 2027

## Abstract

We extend the preceding linear-size PSD-to-CPSD rank transfer to the rational field, while keeping the output positive definite and supplying an explicit rational nonnegative Gram factorization. For a nonnegative rational p-by-q matrix A, let \(s=p+q\). A common rational construction produces a symmetric matrix Z(A) of order \(9s\) such that

\[
 \operatorname{cpsdrank}_F Z(A)=8s+\operatorname{psdrank}_F A
\]

simultaneously over the rationals, reals, Gaussian-rational Hermitian factors and complex Hermitian factors. The target is rational, positive definite and completely positive, with a supplied rational nonnegative Gram factor of width \(16s+\min(p,q)\). An approximate *rational* congruence provides uniformly bounded exact optimal PSD factors without adjoining a square root of a normalizing matrix. Four rational squares per residual rank direction yield an exact rational Gram completion inside two-dimensional CPSD marker blocks. The matching lower bound uses rational range compression rather than an orthonormal rational basis. In conjunction with the rational PSD threshold theorem, the rational CPSD rank threshold is polynomial-time many-one equivalent to Hilbert's tenth problem over the rationals, even for positive definite inputs supplied with a rational CP certificate and with the corresponding real CPSD rank threshold promised feasible. No claim about unbounded CPSD membership or first real/complex rank hardness is made.

## 1. Definitions and statement

For a real entrywise-nonnegative matrix A of size p-by-q, and a field \(F\in\{\mathbb Q,\mathbb R,\mathbb Q(i),\mathbb C\}\), let

\[
 r_F(A)=\operatorname{psdrank}_F(A)
 =\min\{k:A_{ij}=\operatorname{Tr}(P_iQ_j),\
          P_i,Q_j\in\mathcal H_+^k(F)\}.
\tag{1}
\]

Here \(\mathcal H_+^k(F)\) denotes real symmetric PSD matrices with entries in F for the first two fields, and Hermitian PSD matrices with entries in F for the latter two. Positive semidefiniteness is interpreted in the ambient real or complex field, respectively. For rational factors, membership of the entries in F is required; it does not demand a Cholesky decomposition of the same dimension over F. If A is zero use the convention r_F(A)=0; other inputs have positive rank. Define, for a real symmetric matrix Z,

\[
 c_F(Z)=\operatorname{cpsdrank}_F(Z)
 =\min\{k:Z_{a,b}=\operatorname{Tr}(X_aX_b),\
             X_a\in\mathcal H_+^k(F)\},
\tag{2}
\]

and set the value to infinity if no such representation exists. The trace inner products in (1) and (2) are real and nonnegative. A completely positive (CP) real matrix is a matrix \(BB^T\) with B entrywise nonnegative, and hence is CPSD by viewing each row of B as a diagonal PSD factor. CP rank counts the needed columns of B and is not the same as CPSD rank.

**Theorem 1 (common four-field transfer).** Let A be a p-by-q nonnegative rational matrix with p,q≥1 and \(s=p+q\). There is an explicit polynomial-bit-time construction of a rational symmetric positive definite completely positive matrix \(Z_4(A)\) of order \(9s\), and an entrywise nonnegative rational matrix B of width \(16s+\min(p,q)\) satisfying \(BB^T=Z_4(A)\). The common construction satisfies

\[
 \boxed{c_F(Z_4(A))=8s+r_F(A)}
 \qquad\big(F=\mathbb Q,\mathbb R,\mathbb Q(i),\mathbb C\big).
\tag{3}
\]

In particular it preserves exactly the differences of any two of these field-specific ranks. If A has bounded nonnegative integer entries then \(Z_4(A)\) has nonnegative integer entries bounded by a polynomial in s, and the supplied B has denominators dividing 5. The construction itself never requires finding an optimal factorization or solving a rational four-square problem.

**Corollary 2 (rational CPSD rank on CP-certified inputs).** The rational CPSD-rank threshold decision problem on inputs consisting of a rational symmetric positive definite matrix Z, a supplied entrywise nonnegative rational Gram factor B with \(BB^T=Z\), and an integer threshold k, is polynomial-time many-one equivalent to \({\rm H10}_{\mathbb Q}\). It is hard even under the additional promise \(c_{\mathbb R}(Z)\le k\). All outputs of the hardness reduction may be nonnegative integer matrices with polynomially bounded entries and supplied rational nonnegative Gram certificates of denominator dividing 5. Invalid supplied certificates can be rejected by deterministic rational verification without changing the result.

Consequently the announced negative answer to H10 over Q transfers, if accepted, to exact rational CPSD rank under these promises, including Turing degree \(0'\) as stated in [O, Corollary 7.1]. The equivalence itself is unconditional. If the independently announced Diophantine definition of the integers in Q [BB] is accepted, the standard computable many-one recursively enumerable completeness consequence also transfers. We do not prove those arithmetic antecedents here.

The real and complex general CPSD-rank hardness theorems are due to Shitov [S2, Theorem 3.10], with the real and complex PSD-rank antecedents [S1,S2]. The preceding own manuscript [L] supplies a real/complex exact linear transfer \(c_F(Z(A))=2s+r_F(A)\), with a positive definite CP output and supplied rational nonnegative Gram factor, using two-dimensional anchor pairs. It explicitly does **not** claim the rational transfer, because both its normalization and its Gram residual construction may require square roots outside Q. We retain its anchor mechanism and enlarge the number of pairs to construct a common field-preserving transfer; the prior real/complex map has a smaller dimension shift and is not superseded for those two fields alone. The earlier own rational CP-width transfer [CP] is for nonnegative rank/ordinary nonnegative Gram width, not PSD factors in the trace inner product. The rational PSD threshold theorem [P] supplies the distinct arithmetic hardness antecedent for this CPSD reduction.

## 2. Rational-safe normalization and Gram residuals

We first give a uniform bound on some exact optimal PSD factors, with no requirement of a rational square-root normalization.

### 2.1. Range compression over all four fields

If \(L\) is a d-by-h basis matrix for a subspace defined over F, then \(D=(L^*L)^{-1}L^*\) is a left inverse over F. For any PSD P whose range lies in the span of L, one has

\[
 P=L(DPD^*)L^*.
\tag{4}
\]

Indeed \(LD\) is identity on the range of P, and P is Hermitian. For any PSD Q, the compressed factors

\[
 P'=DPD^*,\qquad Q'=L^*QL
\tag{5}
\]

are PSD of order h over F and satisfy \(\operatorname{Tr}(P'Q')=\operatorname{Tr}(PQ)\) by cyclicity of trace. This is valid over either rational field without finding an orthonormal basis over that field. A rational PSD range subspace has a rational basis, and a Gaussian-rational Hermitian PSD range a Gaussian-rational basis, by elimination on columns; their orthogonal complements and orthogonal projections are also defined over the same field via L and \(D\).

For PSD matrices P,Q, the usual real/complex property \(\operatorname{Tr}(PQ)=0\iff\operatorname{im}P\perp\operatorname{im}Q\) follows from the squared Frobenius norm of the product of their ambient PSD square roots. We use this only as a geometric identity. It does not introduce an irrational matrix entry into any rational output or certificate.

### 2.2. An approximate rational congruence preserving all exact cross traces

Put \(k_0=\min(p,q)\), \(L_0=\max(1,\max_{ij}A_{ij})\). All four PSD ranks are bounded by \(k_0\), using the elementary diagonal nonnegative factorization. Suppose \(k=r_F(A)>0\), take an optimal family \(P_i,Q_j\) of dimension k, and let \(T=\sum_i P_i\). T is positive definite. Otherwise every \(P_i\) has range in the range of T (the kernel of the sum of nonnegative quadratic forms is the intersection of their kernels), and compression (5) to its smaller F-defined range gives a contradiction to minimality.

In the ambient real or complex space choose the positive definite inverse square root \(T^{-1/2}\). Since F is dense in its relevant ambient field, there exists an invertible k-by-k matrix \(B_0\) over F sufficiently close to \(T^{-1/2}\) that

\[
 \tfrac12 I\preceq T'=B_0TB_0^*\preceq2I .
\tag{6}
\]

The strict neighborhood exists by ordinary matrix continuity and invertibility at \(T^{-1/2}\). Rational and Gaussian-rational density is enough. Notably no algorithm to compute this bound-witness B_0 is needed in the output reduction, and we do not claim that \(T^{-1/2}\) itself belongs to F.

Now apply the **exact** congruences

\[
 P_i'=B_0P_iB_0^*,\qquad
 Q_j'=B_0^{-*}Q_jB_0^{-1}.
\tag{7}
\]

They preserve positive semidefiniteness, entries in F, factor dimension, and every specified cross trace exactly:

\[
 \operatorname{Tr}(P_i'Q_j')
 =\operatorname{Tr}(B_0P_iQ_j B_0^{-1})
 =A_{ij}.
\]

The approximation was used only to obtain an inequality (6); the algebraic trace preservation is exact for every invertible B_0. Relabel these factors P_i,Q_j.

We have \(0\preceq P_i\preceq T'\preceq2I\), \(\sum_iP_i=T'\), and \(T'\succeq I/2\). For PSD Q_j,

\[
 \operatorname{Tr}(Q_j)
 \le2\operatorname{Tr}(T'Q_j)
 =2\sum_i A_{ij}\le2pL_0 .
\tag{8}
\]

The inequality uses \(\operatorname{Tr}((T'-I/2)Q_j)\ge0\). Denote the within-side trace Gram matrices by

\[
 H_L=(\operatorname{Tr}(P_iP_{i'}))_{i,i'=1}^p,
 \qquad
 H_R=(\operatorname{Tr}(Q_jQ_{j'}))_{j,j'=1}^q .
\tag{9}
\]

They are real symmetric PSD Gram matrices, even for Hermitian factors. In the rational fields they have real rational entries: for Q this is immediate; for Q(i) each trace is Gaussian-rational and its conjugate equals itself by Hermiticity and cyclicity. Their operator norms satisfy

\[
 \|H_L\|_{\rm op}\le\sum_i\operatorname{Tr}(P_i^2)
 \le2\sum_i\operatorname{Tr}(P_i)
 \le4k,
 \quad
 \|H_R\|_{\rm op}\le\sum_j\operatorname{Tr}(Q_j^2)
 \le4q p^2 L_0^2\le4s^3L_0^2 .
\tag{10}
\]

The first estimate uses \(P_i\preceq2I\); the second uses that for PSD Q one has \(\operatorname{Tr}Q^2\le(\operatorname{Tr}Q)^2\). For A=0 take empty common factors and \(H_L=H_R=0\); the same residual construction applies.

### 2.3. A four-column rational Gram lemma

If R is any positive definite rational real symmetric matrix of order d, then there is a rational real matrix Y of dimension d-by-4d with

\[
 R=2YY^T.
\tag{11}
\]

Indeed rational elimination of R/2 gives a congruence \((R/2)=LDL^T\) with unit lower-triangular rational L and strictly positive rational diagonal entries \(D_{\ell\ell}\), since every pivot is positive. Write each \(D_{\ell\ell}\) as a sum of four rational squares by Lagrange's four-square theorem: for a positive rational a/b, write ab as a sum of four integer squares and divide the four integers by b. Use those four scalars times the \(\ell\)-th column of L as the corresponding four columns of Y. Their Gram sum is exactly R/2. No rational square root of R is required. Moreover each entry obeys \(|Y_{ij}|^2\le R_{ii}/2\) by the diagonal identity (11).

If R is real positive definite, the ordinary real Gram factor of R/2 can likewise be padded by zero columns to width 4d. We use real Y even when the common factor matrices are Hermitian, since (9) is real symmetric. In particular the same construction works over the four claimed fields, using rational Y for both Q and Q(i).

## 3. Common explicit target and supplied CP certificate

Set \(r_0=\min(p,q)=k_0\), and take a deterministic rational nonnegative factorization \(A=U_0V_0^T\) of width r_0: if \(q\le p\) use \(U_0=A,V_0=I_q\); otherwise use \(U_0=I_p,V_0=A^T\). Define

\[
 G_L=U_0U_0^T,\quad G_R=V_0V_0^T,\qquad
 m_0=1+2s^2L_0,\quad M_0=2m_0^2,\quad c=M_0+sL_0^2+1 .
\tag{12}
\]

These are explicit rationals, \(M_0>4s^3L_0^2\), \(M_0>4r_0\) since s≥2 and L_0≥1, and \(c>2m_0\). They are deliberately generous bounds.

The target has p left and q right base indices. On a side of size d (d=p or q), add \(4d\) private **marker pairs**, two anchor indices per pair. There are \(8s\) anchor indices total, and the full order of Z is \(9s\).

The anchor-to-anchor principal block is the identity \(I_{8s}\). Each left base index has entry c with every left anchor and zero with every right anchor. Each right base index has entry c with every right anchor and zero with every left anchor. The base blocks are

\[
 \begin{split}
 Z_{LL}&=8p c^2J_p+M_0I_p+G_L,\\
 Z_{RR}&=8q c^2J_q+M_0I_q+G_R,\\
 Z_{LR}&=A,\qquad Z_{RL}=A^T .
 \end{split}
\tag{13}
\]

All entries are nonnegative rational; denote this common target \(Z_4(A)\). If E is the s-by-8s base–anchor block, the Gram term \(EE^T\) is exactly the two baseline blocks \(8pc^2J_p,8qc^2J_q\), with zero cross. The Schur complement of the anchor identity is consequently

\[
 M_0 I_s+
 \begin{pmatrix}U_0\\ V_0\end{pmatrix}
 \begin{pmatrix}U_0\\V_0\end{pmatrix}^T
 \succ0 ,
\tag{14}
\]

since \(U_0V_0^T=A\). This proves \(Z_4(A)\) positive definite independently of any optimum.

### 3.1. Explicit rational nonnegative Gram factor

We give a CP certificate as part of the reduction. Let

\[
 a=(3/5,4/5),\qquad b=(-4/5,3/5),
\]

an orthonormal rational pair in \(\mathbb R^2\). Allocate two private ordinary Gram coordinates to each of the \(8s\) anchor indices and \(r_0\) common coordinates, for total width \(16s+r_0\). Each anchor row is a in its own two coordinates and zero elsewhere. Their Gram matrix is \(I_{8s}\).

For each marker pair j on a side of size d, \(1\le j\le4d\), place in each of its two anchors' private coordinates the vector

\[
 c a+m_0\,\mathbf1_{\{i=j\}} b
\tag{15}
\]

for base row i on that side (the indicator is automatically zero when j>d). Put zero in those coordinates in every base row on the opposite side. The ordinary anchor–base inner product on the same side is c. The two entries of (15) are nonnegative, indeed strictly positive on their used coordinates, since \(3c-4m_0>0\) and \(4c+3m_0\mathbf1_{\{i=j\}}>0\). Across all marker pairs on this side the total contribution to the Gram entry of base rows i,i' is

\[
 \sum_{j=1}^{4d}2(c^2+m_0^2\mathbf1_{\{i=j\}}\mathbf1_{\{i'=j\}})
 =8dc^2+M_0\mathbf1_{\{i=i'\}}.
\tag{16}
\]

Finally put the rows of \(U_0,V_0\) in the r_0 common coordinates for the left and right bases, and zero there for anchors. These common coordinates supply \(G_L,G_R,A\) and its transpose; the private coordinates supply (16) and all anchor entries. Thus the resulting explicitly known matrix B is nonnegative rational and satisfies \(BB^T=Z_4(A)\) exactly.

The construction uses only rational arithmetic and polynomially many entries, so takes polynomial bit time. It does not need a solution of the four-square decomposition used in Section 2.3; that lemma will be used only to prove that a smaller hidden PSD factorization exists when the original rank bound is true. If A has bounded nonnegative integer entries, \(L_0,m_0,M_0,c,G_L,G_R\) are integers; \(L_0=O(1)\), \(m_0=O(s^2)\), \(M_0,c=O(s^4)\), and target entries in (13) are \(O(s^9)\). The supplied B then has entries of denominator dividing 5, directly from (15) and the integral U_0,V_0. No unary-size blowup beyond a polynomial occurs.

## 4. Upper bound on CPSD rank simultaneously over all fields

Take any of the four fields F, and an optimal PSD factorization of A of dimension \(k=r_F(A)\) with the field-valid bounded normalization from Section 2.2. Form the exact real symmetric residuals

\[
 R_L=M_0I_p+G_L-H_L,\qquad
 R_R=M_0I_q+G_R-H_R .
\tag{17}
\]

They are positive definite by (10),(12) and the fact that G_L,G_R are nonnegative Gram matrices. In the two rational fields both residuals are rational real matrices by Section 2.2. The diagonal entries of a side residual are at most \(M_0+r_0 L_0^2\le M_0+sL_0^2\), since its subtracted Gram diagonal is nonnegative, and all U_0,V_0 entries are at most \(L_0\) with width r_0.

For a side of size d choose Y of dimension d-by-4d such that \(R=2YY^T\), by Section 2.3. This Y is rational real in the cases \(F=\mathbb Q,\mathbb Q(i)\) and real in the other two cases, consistently belonging to F. Its entries satisfy the strict uniform bound

\[
 |Y_{ij}|\le\sqrt{(M_0+sL_0^2)/2}<c .
\tag{18}
\]

Here the square root is only a real numerical upper bound on the already existing F-valued entries, not an algebraic operation in the factorization.

Use a PSD factor space of dimension \(k+8s\). It consists of the k-dimensional original common block and \(4d\) two-dimensional marker blocks per side, for total marker dimension \(2(4p+4q)=8s\). In each marker block use its two coordinate rank-one projections as the two anchor factors, extended by zero on all other blocks. Their mutual trace Gram matrix is exactly \(I_{8s}\).

For base row i on its side of size d, insert in each of its side's marker blocks j the real symmetric matrix

\[
 C_{ij}=\begin{pmatrix}c&Y_{ij}\\Y_{ij}&c\end{pmatrix},
 \qquad j=1,\ldots,4d .
\tag{19}
\]

It is positive definite by (18), belongs to F, and has trace inner product c with each of the two coordinate anchor projections. On opposite-side marker blocks put zero. On the common block put the original P_i for left base factors, and Q_j for right base factors. The anchors vanish on the common block.

For two base indices i,i' on the same side the total marker contribution is

\[
 \sum_{j=1}^{4d}\operatorname{Tr}(C_{ij}C_{i'j})
 =8dc^2+2(YY^T)_{ii'}
 =8dc^2+R_{ii'} .
\tag{20}
\]

The common block supplies H_L,H_R and the cross traces A. Together (17),(20) precisely give (13), and the private blocks supply all anchor constraints. The construction is an exact CPSD factorization over the chosen F with dimension \(8s+k\). Thus

\[
 c_F(Z_4(A))\le8s+r_F(A) .
\tag{21}
\]

The key arithmetic point is that both potentially irrational steps of the earlier real transfer have been replaced: (7) is an exact rational congruence satisfying an approximate *normalizing inequality*, and (11) uses four F-valued square directions per residual rank, encoded in the already allotted 4d marker pairs. Neither step assumes an optimal factor family over Q to be a rational Gram-square family of its own dimension.

## 5. Lower bound over all four fields

Let an arbitrary CPSD factorization of \(Z_4(A)\) over F have dimension r. Its anchor PSD matrices \(D_a\) are nonzero with \(\operatorname{Tr}(D_a^2)=1\), and \(\operatorname{Tr}(D_aD_{a'})=0\) for distinct anchors, by the identity block. Therefore their ranges are pairwise orthogonal nonzero subspaces. Let \(V_L,V_R\) be the sums of the left and right anchor ranges, and \(V_0=(V_L\oplus V_R)^\perp\). All are F-defined subspaces, with

\[
 \dim V_L\ge8p,\quad \dim V_R\ge8q,\quad
 \dim V_0\le r-8s .
\tag{22}
\]

If \(P_i'\) denotes a left base factor in this unknown factorization, its zero trace against every right anchor forces it to vanish on \(V_R\) and have range in \(V_L\oplus V_0\). Similarly a right base factor \(Q_j'\) has range in \(V_R\oplus V_0\), vanishing on \(V_L\). These factors need not be block diagonal: they can contain arbitrary cross terms between their own anchor ranges and V_0. The lower bound does not assume a special witness decomposition.

Let E_0 be the orthogonal projector onto V_0. Its entries lie in F: choose an F-basis matrix L of V_0 and use \(E_0=L(L^*L)^{-1}L^*\) (if V_0=0, use the zero projector). In any ambient orthonormal basis adapted to \(V_L,V_R,V_0\), the two factor matrices have support block forms

\[
 P_i'=\begin{pmatrix}P_{LL}&0&P_{L0}\\0&0&0\\P_{0L}&0&P_{00}\end{pmatrix},
 \qquad
 Q_j'=\begin{pmatrix}0&0&0\\0&Q_{RR}&Q_{R0}\\0&Q_{0R}&Q_{00}\end{pmatrix}.
\tag{23}
\]

This displayed ambient basis is used only to check the trace identity; it need not be F-valued. Their only common nonzero block index pair is \((0,0)\). Hence

\[
 A_{ij}
 =\operatorname{Tr}(P_i'Q_j')
 =\operatorname{Tr}((E_0P_i'E_0)(E_0Q_j'E_0)).
\tag{24}
\]

The latter factors are PSD matrices of order r over F with ranges in V_0. Apply the field-preserving compression (5) using its F-basis L: use \(D=(L^*L)^{-1}L^*\) and compress the first family by D, the second by \(L^*\). This yields an exact PSD factorization of A over F in dimension \(\dim V_0\), without a rational orthonormal basis. Consequently (22),(24) prove

\[
 r\ge8s+r_F(A).
\tag{25}
\]

This includes dimension-zero edge cases, where a zero-dimensional common block implies all cross entries zero. Combining (21),(25) proves (3). The lower bound is valid for all PSD factor witnesses, regardless of any noncommuting cross blocks or assignment of higher-rank matrices to anchors. In particular the exact same Z and B construction transfers the rank differences across the four fields simultaneously.

## 6. Arithmetic decision corollaries and exact promise scope

The previous rational PSD-threshold work [P, Theorem 1] gives an unconditional polynomial-time reduction from arbitrary integer-polynomial rational feasibility to deciding \(\operatorname{psdrank}_{\mathbb Q}(A)\le k\) such that A has entries in the fixed integer palette \(\{0,1,2304\}\) and \(\operatorname{psdrank}_{\mathbb R}(A)\le k\) for every output. This is distinct from the general real ETR theorem and from rational nonnegative rank.

Apply the present construction to its A and set the new threshold \(K=8s+k\). By (3) the rational answers agree exactly. The supplied nonnegative rational B certifies that the output is CP, and (14) proves it positive definite. The same equality for F=R gives

\[
 c_{\mathbb R}(Z_4(A))=8s+r_{\mathbb R}(A)\le K
\tag{26}
\]

regardless of the original rational answer. The target entries satisfy the polynomial-magnitude integer bound and the explicit denominator-5 certificate property of Section 3.1 because the parent PSD input palette is fixed. This is the claimed promised forward hardness, including the integer/unary-sized matrix strengthening.

For the reverse decision reduction, take any rational symmetric Z with supplied B≥0 rational and claimed Gram identity \(BB^T=Z\), and a threshold K. Verify that certificate exactly by multiplication, and verify positive definiteness by rational Schur complement elimination (or equivalently positive pivots for the rational Cholesky-free \(LDL^T\) decomposition). These are deterministic polynomial-bit-time operations, so invalid instances can be rejected, or can simply be excluded under the promise. The explicit Gram width w of B already supplies a rational CPSD factorization of dimension w via diagonal PSD factors. Thus if \(K\ge w\) the answer is yes, and otherwise K is bounded by the explicit matrix certificate size even if encoded in binary.

Every rational PSD matrix of order K has a rational rectangular Gram factor \(YY^T\) with Y of shape K-by-4K. For a singular PSD matrix this follows by first permuting a positive diagonal pivot if there is a nonzero block, performing rational Schur complement elimination and repeating until only a zero block remains. A PSD matrix with all zero diagonal entries is zero by its 2-by-2 principal minor inequalities. This gives rational \(LDL^T\) with nonnegative rational diagonal D and possible permutation; represent each positive pivot as a sum of four rational squares as in Section 2.3, and use zero columns for zero pivots. Lifting them through L and the permutation gives the asserted rectangular factorization. Importantly the **PSD dimension remains K**: the extra witness columns certify its rational PSD property, not a larger CPSD factor dimension.

The unknown CPSD factors can therefore be expressed as \(X_a=Y_aY_a^T\) with rational Y_a of size K-by-4K. The trace equalities \(Z_{ab}=\operatorname{Tr}(X_aX_b)\) become the polynomial system

\[
 Z_{ab}
 =\sum_{\alpha,\beta=1}^{4K}
                     (Y_{a,\alpha}^T Y_{b,\beta})^2,
 \qquad 1\le a,b\le |Z|,
\tag{27}
\]

where \(Y_{a,\alpha}\) denotes a column of Y_a. Any rational solution yields the required rational PSD factors of order K, and any rational CPSD factorization of order at most K yields such variables by zero-padding and the rational Gram lemma. The system has polynomial size in the certificate input for K<w. Clear denominators and combine its equalities into a single integer polynomial by summing squared left-minus-right sides; over Q this vanishes exactly when every equality holds. Its degree is at most eight and its expanded binary size is polynomial. This gives the reverse polynomial-time reduction to \({\rm H10}_{\mathbb Q}\) and completes Corollary 2.

Both the forward and reverse implications preserve exact rank feasibility rather than approximate factorization. The decision problem is recursively enumerable by exhaustive rational witness enumeration; under [O] its negative answer instances cannot be certified by an everywhere-terminating decision algorithm. Under [O, Corollary 7.1] its Turing degree is \(0'\); under the stronger separate announced Diophantine integer-definition theorem [BB], the computable many-one reduction from the classical integer Hilbert-tenth problem also yields recursively enumerable completeness. Neither is claimed independently of its corresponding arithmetic antecedent. The additional promise (26) does not make those rational decisions easier: real feasibility is certified by the reduction itself.

The argument concerns width thresholds for rational symmetric CPSD factors, even though the **input** is in the narrower ordinary CP cone and supplied with a rational nonnegative factorization. It does not assert anything about the rational CP-membership problem without a width bound, the unrestricted CPSD cone membership problem with no width parameter, or rational rank of phaseless factors. When a CP certificate is supplied, every input already has a rational CPSD factorization at some larger width; the hardness lies in the specified small width.

## 7. Source boundaries and references

[P] B. Stone, *Rational positive-semidefinite rank is equivalent to Hilbert's tenth problem, even on a fixed three-value integer palette with guaranteed real feasibility*, January 1, 2027, companion manuscript. Theorem 1 gives the rational PSD arithmetic equivalence with palette and real-feasibility promise. [Immutable published proof](https://github.com/blakestone-x/math/blob/9b361ebbeab03f0a3d55400b228972aedf997139/Linear-Algebra/Shitov-FawziGouveiaRobinson-RationalPSDRank-HilbertTenth-ConstantPaletteRealFeasiblePromise-20270101/paper.md). The matrix transfer (3) itself is independent of that result.

[L] Earlier repository paper, *Exact linear-order transfer from PSD rank to completely positive semidefinite rank on positive definite completely positive matrices*, December 25, 2026, [immutable manuscript](https://github.com/blakestone-x/math/blob/20fba3be8c004692eb1a5e1acdc64ac1478209c2/Computer-Science/Shitov-Linear-PSD-CPSD-Transfer-PD-CP-Certified-20261225/manuscript.md). Theorem and §§3–6 use two-dimensional marker pairs for the real and complex transfer of shift \(2s\), with rational supplied CP certificate. Section 7 expressly says the analogous rational field reduction is not claimed because its normalization and residual square roots may be irrational. The present paper preserves that mechanism and solves the stated rational obstacle with larger common marker allocations, rational congruence and four-square residual factorization. We do not claim its original real/complex transfer or its lower shift anew.

[CP] Earlier repository paper, *Linear-order exact reduction from nonnegative rank to completely positive rank excess: positive definite inputs with supplied rational Gram factors, and real/rational rank transfer*, December 25, 2026, [immutable manuscript](https://github.com/blakestone-x/math/blob/20fba3be8c004692eb1a5e1acdc64ac1478209c2/Computer-Science/Shitov-Linear-Positive-Definite-CP-Rank-Excess-Field-Transfer-20261225/manuscript.md). Theorem C transfers rational nonnegative rank to ordinary CP-width with rational factors, using four-square residuals. That is a separate matrix invariant; we credit both its arithmetic Gram technique and the existing CP undecidability-equivalence.

[S1] Yaroslav Shitov, *The complexity of positive semidefinite matrix factorization*, SIAM J. Optim. 27(3) (2017), 1898–1909, [DOI 10.1137/16M1080616](https://doi.org/10.1137/16M1080616), [arXiv:1606.09065v1](https://arxiv.org/abs/1606.09065v1). General real PSD rank ETR hardness and prior field-separation comparison.

[S2] Yaroslav Shitov, *Further \(\exists\mathbb R\)-complete problems with PSD matrix factorizations*, Foundations of Computational Mathematics 24 (2024), 1225–1248, [DOI 10.1007/s10208-023-09610-1](https://doi.org/10.1007/s10208-023-09610-1). Prior general real and complex PSD, CPSD and phaseless rank hardness. The actual primary public abstract and the indexed theorem descriptions (Theorems 3.4, 3.10) were checked; no claim of first real/complex general threshold theorem or a claim that the inaccessible full text proves no stronger real restriction is made.

[S3] Yaroslav Shitov, *A universality theorem for nonnegative matrix factorizations*, expanded [viXra:2101.0167v1](https://vixra.org/pdf/2101.0167v1.pdf), Theorem 17 on rational nonnegative rank versus rational Diophantine solvability, and the earlier CP-rank transfer with support-separated markers. These are credited for the distinct nonnegative/CP problems.

[O] OpenAI, *Hilbert's tenth problem over the rational numbers*, family 004, October 6, 2026, [immutable manuscript](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf), Theorem 1.1 and Corollary 7.1. Reported negative decidability and degree \(0'\) used solely for the explicit conditional consequences.

[BB] Manjul Bhargava and Ashay Burungale, *Hilbert's tenth problem over number fields*, [arXiv:2612.08971v2](https://arxiv.org/abs/2612.08971v2), Theorem A, Corollary 1.1(2); reported Diophantine integer definition used solely for the separately attributed computable many-one completeness consequence.

The exact mathematical advance is the rational and Gaussian-rational common transfer, preserving PSD/CPSD dimension exactly up to the known linear shift, while the output has explicit CP rational feasibility. General real/complex hardness, classical four-square arithmetic, the real anchor-marker construction and rational nonnegative/CP-width undecidability connections have the stated antecedents. Two independent cold mathematical reconstructions checked the field-specific congruence normalization, marker-pair residual and lower compression, common rational CP certificate and reverse Gram encoding. Current/raw/own scope notes distinguish the credited prior real/complex shift and ordinary CP-width results; no exhaustive external-priority assertion.

