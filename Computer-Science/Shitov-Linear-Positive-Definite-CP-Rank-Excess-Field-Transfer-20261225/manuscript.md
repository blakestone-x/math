# Linear-order exact reduction from nonnegative rank to completely positive rank excess: positive definite inputs with supplied rational Gram factors, and real/rational rank transfer

**Independently audited mathematical manuscript, 25 December 2026.** This is a strengthening of an existing hardness theorem, not a first proof of complete positivity rank complexity. Yaroslav Shitov's explicit prior reduction in §4 of *A universality theorem for nonnegative matrix factorizations*, [viXra:2101.0167v1](https://vixra.org/pdf/2101.0167v1.pdf) (January 2021), especially Example 21, Lemma 22 and Theorem 24, already establishes \(\exists\mathbb R\)-completeness of CP-rank (Theorem 10) and uses a four-cycle marker. We credit that marker and support separation. Our refinement uses a single collective positive-semidefinite residual factorization to replace the quadratic number of prior markers by a linear number, and a full-rank weighted \(K_{2,3}\) marker to obtain **positive definite** output with the rank-excess parameter exactly preserved. We also provide a common rational/real rank-transfer reduction, leading to a precise conditional equivalence with Hilbert's tenth problem over \(\mathbb Q\). No unconditional undecidability or separation of complexity classes is claimed.

**Review record.** The mathematical construction and its real/rational bounded-width consequences were checked independently against the exact frozen 30,252-byte manuscript (SHA-256 `633eff7af2bf39b2f32d6594c562557853a3b677d1f5a654f74468387c65f962`) by two independent internal reviewers outside the writing thread. The review-status revision removes the optional ETH fine-grained corollary rather than importing an additional rationalization argument into the cited hard family, adds the contemporary Hilbert-tenth citation and repository screen, and does not change the main construction or its other conclusions. Independence here means distinct internal mathematical reviews, not external human review or a formal Lean proof. Literature priority is provisional.

- [Director independent cold audit](audit-director.md) (2,326 bytes, SHA-256 `5b49cbaa27e6e401b070c347751295f0fefe6424b046be70feaf092efd8b8c72`).
- [Predual2 independent cold audit](audit-predual2.md).

## 1. Statements and definitions

For an entrywise nonnegative real \(p\times q\) matrix \(A\), let \(\operatorname{rank}_+(A)\) be the smallest \(k\) such that \(A=UV^{\mathsf T}\) for entrywise nonnegative \(p\times k\) and \(q\times k\) matrices. Let \(\operatorname{cp}(S)\) be the completely positive rank of a real symmetric matrix \(S\): the smallest \(r\) such that \(S=XX^{\mathsf T}\) for entrywise nonnegative \(X\) with \(r\) columns, with value \(+\infty\) if none exists. Empty factorizations have rank zero. Ordinary rank is denoted by \(\operatorname{rank}\), and completely positive rank is distinct from positive semidefinite rank and completely positive *semidefinite* rank. With a subscript \(F\in\{\mathbb Q,\mathbb R\}\), all entries of factors belong to \(F\). Use \(s=p+q\), with \(p,q\ge1\).

**Theorem A (positive definite linear reduction).** From every rational \(A\ge0\) construct in polynomial bit time a rational symmetric positive definite matrix \(S_1(A)\) of order \(6s\) with an explicit nonnegative rational Gram factor of width \(6s+\min(p,q)\), also constructible in polynomial bit time. Then
\[
 \boxed{\operatorname{cp}_{\mathbb R}(S_1(A))-
       \operatorname{rank}(S_1(A))
       = \operatorname{rank}_{+,\mathbb R}(A).}
 \tag{1}
\]
Here the ordinary rank is exactly \(6s\), and \(\operatorname{cp}(S_1(A))=6s+\operatorname{rank}_+(A)\). In particular deciding whether the CP rank of a positive definite rational completely positive matrix exceeds its ordinary rank by at most a supplied integer \(k\) is \(\exists\mathbb R\)-complete, **even when a valid rational CP factorization is supplied as part of the input**. The reduction preserves \(k\) exactly.

**Theorem B (compact common CP and nonnegative rank).** There is also a rational completely positive matrix \(T_1(A)\) of order \(5s\), with a supplied rational nonnegative Gram factor of width \(4s+\min(p,q)\), such that
\[
 \operatorname{cp}_{\mathbb R}(T_1(A))
 =\operatorname{rank}_{+,\mathbb R}(T_1(A))
 =4s+\operatorname{rank}_{+,\mathbb R}(A),
 \qquad \operatorname{rank}(T_1(A))=4s.
 \tag{2}
\]
This variant is singular, and uses the credited prior four-cycle marker. For square input \(p=q=n\), it yields order \(10n\) and rank shift \(8n\) instead of the prior Theorem 24's \(n(n+1)\) markers of size four and shift \(4n(n+1)\) (order \(2n+4n(n+1)\)).

**Theorem C (field-preserving common reduction).** A polynomial-time rational positive definite construction \(S_4(A)\) of order \(21s\) with a supplied rational CP factor satisfies simultaneously for \(F=\mathbb Q,\mathbb R\)
\[
 \boxed{\operatorname{cp}_F(S_4(A))=24s+\operatorname{rank}_{+,F}(A).}
 \tag{3}
\]
A compact singular version \(T_4(A)\) of order \(17s\) satisfies for both fields
\[
 \operatorname{cp}_F(T_4(A))
 =\operatorname{rank}_{+,F}(T_4(A))
 =16s+\operatorname{rank}_{+,F}(A),
 \qquad \operatorname{rank}(T_4(A))=13s.
 \tag{4}
\]
Thus the decision problem with input rational positive definite matrix \(S\), supplied explicit rational CP factor and integer \(r\), asking whether \(S\) admits a **rational** nonnegative Gram factor of width at most \(r\), is decidable if and only if Hilbert's tenth problem over \(\mathbb Q\) is decidable. The field transfer also preserves the *size* of the real-versus-rational factorization rank gap on these explicit rationally CP matrices. This is not a claim about the separate rational CP *membership* question without a rank bound, nor a resolution of rational Diophantine decidability.


## 2. Two small markers and collective Gram flexibility

Let \(B_1\) be the \(5\times6\) rational matrix
\[
 B_1=
 \begin{pmatrix}
 2&1&1&0&0&0\\
 0&0&0&1&1&1\\
 1&0&0&1&0&0\\
 0&1&0&0&1&0\\
 0&0&1&0&0&1
 \end{pmatrix},
 \quad
 w_1=(0,1,-1,0,-1,1)^{\mathsf T}.
 \tag{5}
\]
Its columns are the six weighted edge incidences of \(K_{2,3}\), all weights one except the first endpoint weight two. Solving \(B_1v=0\) gives \(v_{3+j}=-v_j\) for \(j=1,2,3\), then \(v_1+v_2+v_3=0\) and \(2v_1+v_2+v_3=0\), hence \(v_1=0,v_3=-v_2\). The kernel is exactly the line of \(w_1\), so \(B_1\) has rank five. Also \(w_1\cdot\mathbf1_6=0,\|w_1\|^2=4\), and each entry lies in \([-1,1]\). Put \(H_1=B_1B_1^{\mathsf T}\). It is positive definite, and its positive off-diagonal entries have graph \(K_{2,3}\). In any CP factorization, the support restricted to marker rows of any one column is a clique in this graph: otherwise its positive entries would induce a positive product on a prescribed zero. Since \(K_{2,3}\) is triangle-free, such a column can cover at most one edge. All six edges need coverage, so every CP factorization has at least six columns nonzero on this marker. The displayed \(B_1\) supplies six; the exact CP rank of \(H_1\) is six over either \(\mathbb R\) or \(\mathbb Q\). This argument needs no uniqueness of the marker factor.

The credited four-cycle marker is
\[
 B_0=
 \begin{pmatrix}
 1&0&0&1\\
 1&1&0&0\\
 0&1&1&0\\
 0&0&1&1
 \end{pmatrix},
 \quad
 w_0=(1,-1,1,-1)^{\mathsf T},
 \quad H_0=B_0B_0^{\mathsf T}.
 \tag{6}
\]
Here \(\ker B_0=\operatorname{span}(w_0)\), rank three, and \(w_0\cdot\mathbf1_4=0,\|w_0\|^2=4\). The same triangle-free edge argument gives exact CP rank four. Its nonnegative rank is four too. Indeed \(H_0=2I_4+\operatorname{Adj}(C_4)\) has positive entries precisely except opposite-vertex positions. Permuting columns by the opposite-vertex permutation yields support exactly \(J_4-I_4\). In any nonnegative factorization of that support with \(r\) rank-one columns, let \(L_i\subset[r]\) and \(R_i\subset[r]\) be the supports of the two corresponding factor rows (or column-factor columns), indexed by the four labels. Then \(L_i\cap R_i=\varnothing\) and \(L_i\cap R_j\ne\varnothing\) whenever \(i\ne j\); consequently no \(L_i\) is contained in another \(L_j\). Four pairwise inclusion-incomparable subsets of a three-element set are impossible (Sperner's theorem, or direct enumeration: neither empty nor full can participate; three singleton or three doubleton sets are maximal; if both sizes occur, each singleton excludes the two doubletons containing it). Thus \(r\ge4\); the trivial order bound gives equality. The same proof holds over \(\mathbb Q\).

Denote the number of columns of a marker by \(h\) (6 or 4), and its matrix and null vector by \(B,w\). Fix a positive rational number \(c\). Given arbitrarily many base rows indexed by \(i\in[d]\), attach to these rows in the marker's \(h\) columns the entrywise nonnegative coefficient row
\[
 X_i=c\mathbf1_h^{\mathsf T}+t_i w^{\mathsf T},
 \qquad |t_i|\le c.
 \tag{7}
\]
Then its inner products with the \(B\)-marker rows are fixed, independent of every \(t_i\):
\[
 BX_i^{\mathsf T}=cB\mathbf1_h.
 \tag{8}
\]
The contribution of the entire marker to the base Gram block is
\[
 XX^{\mathsf T}=h c^2J_d+4tt^{\mathsf T},
 \qquad t=(t_1,\ldots,t_d)^{\mathsf T}.
 \tag{9}
\]
Here the cross terms vanish by \(w\cdot\mathbf1_h=0\), and its quadratic coefficient is exactly four. Crucially, the different base rows do not need to use the same scalar \(t_i\), unlike the prior application of the four-cycle gadget to equal entries of a specified \(1\times1\) or \(2\times2\) principal block. Taking \(d\) independent marker blocks therefore allows a **collective arbitrary bounded positive-semidefinite Gram residual** of order \(d\) to be filled at once via its ordinary Gram square root, with independent coordinates in the \(d\) marker null lines. This is the linear-size refinement.

## 3. Explicit target construction

Let \(A\in\mathbb Q_+^{p\times q}\), \(r_0=\min(p,q)\), \(s=p+q\), and \(L_0=\max(1,\max_{ij}A_{ij})\). A known rational nonnegative factorization of width \(r_0\) is
\[
 (U_0,V_0)=
 \begin{cases}
  (A,I_q),&q\le p,\\
  (I_p,A^{\mathsf T}),&p<q.
 \end{cases}
\]
Every entry is at most \(L_0\). Set
\[
 W_0=\binom{U_0}{V_0},\quad
 m_0=1+sL_0,\quad M=m_0^2,\quad
 c=M+r_0L_0^2+1>0 .
 \tag{10}
\]
The number \(M\) is a rational square strictly larger than \(s^2 L_0^2\); this will dominate norms of arbitrary normalized optimal factorizations and permit a supplied rational certificate.

We define a target \(Z=Z_{B,\ell}(A)\) where \(B=B_1\) or \(B_0\) and \(\ell\) is a positive integer (we will use \(\ell=1\) or 4). There are the following blocks of rows, with the same blocks of columns:
- \(p\) left base rows and \(q\) right base rows.
- \(\ell p\) separate left marker groups, each of the row order \(g\) of \(B\) (5 or 4).
- \(\ell q\) separate right marker groups of the same marker size.

On the base block, specify
\[
 Z_{LL}=h\ell p c^2J_p + M I_p+ U_0U_0^{\mathsf T},\qquad
 Z_{RR}=h\ell q c^2J_q + M I_q+ V_0V_0^{\mathsf T},\qquad
 Z_{LR}=A,\quad Z_{RL}=A^{\mathsf T}.
 \tag{11}
\]
Each marker diagonal block is \(H=BB^{\mathsf T}\). All distinct marker-to-marker blocks are zero. Every left base row has the row-vector of inner products \(c(B\mathbf1_h)^{\mathsf T}\) with every left marker; similarly right base rows with their right markers. All opposite base/marker blocks are identically zero. This defines a symmetric rational entrywise nonnegative matrix of order \(D=(1+g\ell)s\); the entries of each chosen \(B\) and \(w\) are explicit small integers from (5), (6). The size and bit length are polynomial in those of \(A\): \(s,r_0\) are integers of input-order size, \(L_0\) is one input entry or one, the operations in (10) are a fixed number of rational multiplications and additions and the base Gram entries are sums of at most \(r_0\) products of input entries. No optimal factors are needed to form \(Z\).

For every such input we can supply an explicit rational CP certificate of width \(h\ell s+r_0\). Use \(W_0\) in \(r_0\) columns that vanish on all marker rows. For each marker group, use its own \(h\) columns \(B\) on that marker, zero on all other markers and opposite base side. On the corresponding base side, use (7) with
\[
 t=\frac{m_0}{2}e_j\quad\text{for its first }d
 \text{ marker groups, indexed }j=1,\ldots,d
\]
where \(d=p\) on the left and \(q\) on the right; for the remaining \((\ell-1)d\) groups set \(t=0\). These coefficients are rational and \(|t_i|\le m_0/2\le c\), so all entries are nonnegative. Their Gram contributions in the base block sum to the baseline \(h\ell d c^2 J_d+M I_d\) by (9); those of \(W_0\) give exactly the remaining entries of (11). Equation (8) gives the marker/base constraints. This certificate has size polynomial in the input and requires no square-root extraction or search.

## 4. Exact CP-rank identity, over the reals and the rationals

We first show the lower bound
\[
 \operatorname{cp}_F(Z)\ge h\ell s+\operatorname{rank}_{+,F}(A)
 \tag{12}
\]
over either field \(F=\mathbb Q,\mathbb R\), without any assumption how the markers are factored. In any nonnegative Gram factorization of \(Z\), each of the \(\ell s\) marker groups must meet at least \(h\) columns positively, by its exact CP rank. A column cannot meet two distinct markers positively, since all corresponding cross entries of \(Z\) are zero. Also, if a column meets a given left marker positively, all its entries on right base rows must vanish, by the zero opposite base/marker block; similarly for a column meeting a right marker. Hence at least \(h\ell s\) distinct columns are unable to contribute any nonzero entry to the left–right base block \(A\). The remaining columns have left and right parts giving a nonnegative factorization of \(A\). There must be at least \(\operatorname{rank}_{+,F}(A)\) such remaining columns, which proves (12), also when \(A=0\).

For the upper bound, take an optimal nonnegative factorization \(A=UV^{\mathsf T}\) over \(F\), of width \(k=\operatorname{rank}_{+,F}(A)\le r_0\). If \(A=0\), take the empty factorization. Otherwise no column has one factor zero in a minimal factorization. Normalize each column of \(U\) by its positive maximal entry, and multiply the corresponding column of \(V\) by that same entry; this preserves both \(F\) and nonnegativity. Every entry of \(U\) is now at most one, and every entry of \(V\) at most \(\max A_{ij}\le L_0\), because in the row where that normalized \(U\) column equals one its product contribution with any \(V\) entry is at most the corresponding entry of \(A\). Thus the spectral norm squared of both \(U,V\) is at most their Frobenius norm squared, bounded respectively by \(pk\) and \(qkL_0^2\), both strictly less than \(M\) from (10). The two residual matrices
\[
 P_L=M I_p+U_0U_0^{\mathsf T}-UU^{\mathsf T},
 \qquad
 P_R=M I_q+V_0V_0^{\mathsf T}-VV^{\mathsf T}
 \tag{13}
\]
are positive definite. Each diagonal entry is at most \(M+r_0L_0^2\). They belong to \(F\).

Over \(\mathbb R\), use an ordinary Gram square root factorization \(P_L=4TT^{\mathsf T}\) with \(p\) columns and \(P_R=4\widetilde T\widetilde T^{\mathsf T}\) with \(q\) columns. Each entry of these factors has absolute value at most \(\sqrt{M+r_0L_0^2}/2\), less than \(c\) by (10). Over \(\mathbb Q\), we can instead factor each order-\(d\) positive definite rational matrix \(P\) as \(4TT^{\mathsf T}\) using at most \(4d\) rational columns: the ordinary elimination \(LDL^{\mathsf T}\) for a positive definite rational matrix has rational unit-triangular \(L\) and positive rational diagonal entries of \(D\); no pivot is zero or negative. Each positive rational \(D_{ii}/4\) is a sum of four rational squares, by applying Lagrange's four-square theorem to the product of the positive integer numerator and denominator and dividing by the denominator squared. Multiply the resulting four scalars by the corresponding column of \(L\); collecting them yields \(T\) as required. Every entry bound again follows from the diagonal identity \(P_{ii}=4\sum_j T_{ij}^2\). This is an existence argument for optimal rational CP factors; constructing the target itself and the supplied nonoptimal certificate in §3 does not require finding these squares. Pad the factors with zero columns if needed.

Thus, if \(F=\mathbb R,\ell\ge1\), or \(F=\mathbb Q,\ell\ge4\), we use one column of \(T\) or \(\widetilde T\) as the vector \(t\) in (7) at each respective marker. Equations (8)–(9) show that their aggregate base-block contribution is the baseline \(h\ell d c^2J_d\) plus \(P_L\) or \(P_R\). Then use \(k\) unmarked columns \(\binom UV\), zero on all marker rows, to add back \(UU^{\mathsf T},VV^{\mathsf T}\) and the prescribed \(A\) blocks exactly. All columns are nonnegative, including the marker columns by the uniform bound \(|t_i|\le c\). No unintended nonzero entries occur because columns of different marker groups are disjoint and each is zero on the opposite base rows. This factors \(Z\) over \(F\) with \(h\ell s+k\) columns. Together with (12),
\[
 \boxed{\operatorname{cp}_F(Z_{B,\ell}(A))
       =h\ell s+\operatorname{rank}_{+,F}(A)}
 \tag{14}
\]
in the two regimes above.

## 5. Ordinary rank and the compact symmetric nonnegative rank identity

For \(B=B_1\), the diagonal matrix of all marker blocks is positive definite, by (5). Eliminate these rows and columns using the Schur complement. Each left marker subtracts exactly \(h c^2 J_p\) from its base side: its base cross matrix has every row equal to \(c(B\mathbf1_h)^{\mathsf T}\), so the coefficient per entry is
\[
 c^2 \mathbf1_h^{\mathsf T} B^{\mathsf T}
       (BB^{\mathsf T})^{-1} B\mathbf1_h
 =h c^2 .
\]
The middle matrix is the orthogonal projection onto the row space of \(B\), which contains \(\mathbf1_h\) because it is orthogonal to the one-dimensional kernel of \(B\). Opposite base and marker blocks are zero, so no left–right Schur term arises. Consequently the Schur complement of the full block diagonal marker matrix is
\[
 \begin{pmatrix}
 M I_p+U_0U_0^{\mathsf T}&A\\
 A^{\mathsf T}&M I_q+V_0V_0^{\mathsf T}
 \end{pmatrix}
 =M I_s+W_0W_0^{\mathsf T}\succ0.
 \tag{15}
\]
Both diagonal marker block and its Schur complement are positive definite, hence \(Z_{B_1,\ell}(A)\) is positive definite of full ordinary rank \((1+5\ell)s\). Setting \(\ell=1,4\) proves the rank/dimension claims for \(S_\ell(A):=Z_{B_1,\ell}(A)\) in Theorems A and C from (14).

For the C4 variant \(B=B_0\), the marker diagonal blocks have rank three, not four. The same Schur calculation on their ranges is valid: the cross vector \(B\mathbf1_4\) lies in \(\operatorname{range}(BB^{\mathsf T})\); select an orthonormal basis of this three-dimensional range and its orthogonal null line. Every null-coordinate row and column of the full matrix then vanishes, and the remaining strictly positive definite marker blocks subtract exactly \(h c^2J_d\) as before, since \(B^{\mathsf T}(BB^{\mathsf T})^+B\) is the orthogonal row-space projection and \(\mathbf1_4\) lies in that row space. Here the superscript \(+\) denotes Moore–Penrose inverse; it can equivalently be avoided by performing the elimination in the stated range basis. Equation (15) gives full rank \(s\) of the residual block. Thus \(T_\ell(A):=Z_{B_0,\ell}(A)\) has ordinary rank \((1+3\ell)s\), of total order \((1+4\ell)s\).

Furthermore in this singular variant,
\[
 \operatorname{rank}_{+,F}(Z_{B_0,\ell}(A))
 \ge4\ell s+\operatorname{rank}_{+,F}(A).
 \tag{16}
\]
To see this, in any rank-one nonnegative decomposition of the full matrix take the rectangular submatrix with rows left base, all left markers, all right markers, and columns right base, all left markers, all right markers. In this submatrix the top-left block is \(A\); the marker diagonal blocks are individually copies of \(H_0\) and all off-marker-diagonal blocks vanish. A rank-one term that contributes a nonzero entry to one marker diagonal block cannot contribute any to another marker diagonal block (or it would place a positive entry off marker diagonal). It also cannot contribute to \(A\): a term touching the left marker block and \(A\) would include positive left-marker-row/right-base-column entry, which is prescribed zero. A term touching the right marker block and \(A\) would analogously include positive left-base-row/right-marker-column entry, prescribed zero. Thus the marker blocks require \(4\ell s\) mutually disjoint sets of at least one-column contributions in the aggregate (each marker has nonnegative rank four as shown in §2), and the \(A\) block requires a further \(\operatorname{rank}_{+,F}(A)\) terms. This proves (16). Because \(\operatorname{rank}_{+,F}(Z)\le\operatorname{cp}_F(Z)\) (any nonnegative Gram factor is a nonnegative factorization), the identity (14) proves exact equality (2) and (4). No analogous equality with nonnegative rank is asserted for the positive definite marker variant, where CP rank can exceed the matrix order.

## 6. Computational consequences and exact prior boundary

### 6.1 Real rank-excess

Real CP-rank decision is in \(\exists\mathbb R\): for a rational square symmetric size-\(D\) matrix \(Z\), a width-\(r\) factor is exactly the feasibility of polynomial equalities \(\sum_{t=1}^r X_{it}X_{jt}=Z_{ij}\), inequalities \(X_{it}\ge0\). Large binary thresholds may be capped by \(D(D+1)/2\) by the conic Carathéodory bound for CP matrices (and padding with zero columns is harmless). The computed ordinary rank is a polynomial-time rational linear algebra quantity, so the excess threshold translates to a width bound. Positive definiteness and the supplied rational-factor certificate can be checked in polynomial bit time. The decision restriction with this certificate as part of the input is therefore expressible in the same class, rejecting invalid certificates or nonpositive definite inputs if a total language is desired.

Real NMF decision is \(\exists\mathbb R\)-complete by Shitov's universality theorem, original [arXiv:1606.09068](https://arxiv.org/abs/1606.09068) and extended preprint [viXra:2101.0167v1](https://vixra.org/pdf/2101.0167v1), Theorem 7. Our direct map \(A\mapsto S_1(A)\), with the explicit certificate independent of any solution, transforms NMF width at most \(k\) exactly into CP rank-excess at most \(k\) by (1). The matrix order grows only linearly in the sum of input dimensions, and bit input length grows polynomially; this proves the stated positive definite and certificate-constrained \(\exists\mathbb R\)-hardness, and preserves the parameter width without an additive overhead.

Compare Shitov's exact original CP reduction in the 2021 extended preprint §4: his Theorem 24 already proves exact \(\operatorname{cp}(R)=\operatorname{rank}_+(B)+4n(n+1)\) for square NMF input \(B\) of order \(n\), using \(n(n+1)\) distinct C4 markers (size4 per marker), each attached to a selected pair or singleton within one of the two base sides. Thus it already produces completely positive outputs and generic CP-rank completeness; its rectangle-support lower bound in fact proves the same shifted nonnegative rank. Example 21 gives the identical C4 marker of (6), and Lemma 22 uses it to subtract a scalar constant in all entries of a chosen principal submatrix. None of these ideas or complexity classifications is claimed new. The collective residual in (9), (13) uses only one null direction per base dimension rather than one marker per pair plus each diagonal. The full-rank weighted \(K_{2,3}\) variant yields full positive definiteness and exact preservation of the **excess above ordinary rank**; the earlier construction has marker nullities from a quadratic number of separate rank-deficient C4 blocks. The supplied rational certificate is a further explicit feature of the modified baseline (11) involving the known trivial factor \(W_0\). Theorem B sharpens the cited reduction's output order and rank shift; Theorem A yields the parameter and stronger positive definite/certificate promise.

### 6.2 Rational CP rank and Hilbert's tenth problem over \(\mathbb Q\)

The real/rational distinction concerns factor dimensions rather than entries alone. The rational construction \(S_4(A)\) has an explicit rational CP certificate of width \(24s+r_0\), even when its minimal real and rational widths differ. Equation (3) holds on this same input over both fields, so
\[
 \operatorname{cp}_{\mathbb Q}(S_4(A))-\operatorname{cp}_{\mathbb R}(S_4(A))
 =\operatorname{rank}_{+,\mathbb Q}(A)-\operatorname{rank}_{+,\mathbb R}(A).
\]
In particular any known rational-versus-real NMF width gap (e.g. Shitov's general field-dependence results, credited below) transfers to rationally completely positive **positive definite** rational Gram matrices.

Shitov's extended NMF universality preprint §3.3, Theorem 17, establishes exact equivalence of computing rational nonnegative rank (his Question 15), and decidability of rational Diophantine equations (Problem 16, a single integer-coefficient polynomial with rational unknowns). Rational NMF threshold decisions are equivalent to computing its rank by finitely many such decisions, since a rational nonnegative input always has the rational trivial factorization. Thus any algorithm for rational CP width decision on our supplied-certificate positive definite matrix class would, via (3), decide rational NMF width and then rational Diophantine solvability by the credited theorem.

Conversely, a rational CP width query is a finite system of polynomial equalities \(XX^{\mathsf T}=S\) and inequalities \(X_{it}\ge0\) with rational variables. Over \(\mathbb Q\) the nonnegativity of a rational scalar is equivalent to representability as a sum of four rational squares, again by Lagrange's theorem (and zero is included). The existential system with these square variables is a finite conjunction of rational polynomial equations; clear denominators and replace the conjunction by the sum of their squares equal to zero. This is one integer-coefficient polynomial equation in rational unknowns, so any decision algorithm for rational Diophantine solvability decides the original bounded-width rational CP query. The positive definiteness and supplied-certificate conditions themselves are finite rational tests. This proves the stated equivalence of decidability, independently of the present status of rational Diophantine undecidability. For contemporary context, OpenAI’s [October 6, 2026 preprint](https://github.com/openai/math/tree/main/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026) claims a negative solution of Hilbert’s tenth problem over the rationals, and [arXiv:2610.20691](https://arxiv.org/abs/2610.20691) builds on that claim. We have not independently verified these number-theoretic proofs or surveyed their external referee status; consequently we report the unconditional equivalence of decision problems, without asserting unconditional undecidability here. The rational reduction of (14) requires four marker groups per base dimension to avoid implicitly adjoining square roots; an unqualified Cholesky square root over rational matrices would not suffice.

The separate question of whether every rational CP matrix admits *some* nonnegative rational Gram factorization, irrespective of width, is not our target. The recent negative result reported in clopen.solutions OP-00114 credits Shitov, *Constructing a rational cp-matrix whose every cp-factorization is irrational, with GPT-6 Astra*, ResearchGate September 2026, DOI [10.13140/RG.2.2.14795.14889](https://doi.org/10.13140/RG.2.2.14795.14889), [Zenodo 24126592](https://zenodo.org/records/24126592), on a boundary-matrix case. Our inputs all have a supplied rational factor, so that existence question is neither asked nor affected. The original distinction of rational NMF rank and its relation to Diophantine decisions is already Shitov's Theorems 13 and 17. The new assertion here is the common rational/real compact CP-width rank-transfer and its bounded-rank, supplied-certificate consequence, subject to the provisional priority check.

## 7. Source and prior screening receipt

Primary sources:
- Y. Shitov, *A universality theorem for nonnegative matrix factorizations*, [arXiv:1606.09068](https://arxiv.org/abs/1606.09068), and extended author's version [viXra:2101.0167v1](https://vixra.org/pdf/2101.0167v1.pdf), §§3.1–3.3 (Theorems 7, 10, 13, 17) and §4 (Example 21, Lemma 22, Theorem 24). The extended version was directly read, and contains the exact general CP-rank complexity theorem and the prior four-cycle marker; no first-CP-rank-completeness claim.
- Lagrange's four-square theorem, ordinary positive-definite rational \(LDL^{\mathsf T}\) elimination, standard conic Carathéodory bound for CP rank. These classical tools are not claimed new.

Direct World Research State catalog 25 December 2026 (12,447 papers / 12,637 versions): exact 1606.09068, “CP rank linear reduction Shitov”, “CP rank nonnegative rank excess parameter”, “rational CP rank Hilbert tenth”, “completely positive rank NMF linear size”, “CP rank positive definite rank excess”, “completely positive factorization rank excess hardness”, “cp rank K2 3 reduction” returned zero. Conventional searches directly identified the essential prior Shitov quadratic-order reduction, standard CP-rank algorithms, and separately the rational CP membership counterexample. No matching linear-order, positive definite exact rank-excess reduction or common-field width identity was found in these searches. An additional search of the existing research repository found no match for `cp-rank` or `2101.0167` and only unrelated results for the broader `completely positive rank`. This is provisional literature screening only, not external peer review or definitive priority.

All results use the ordinary symmetric nonnegative Gram rank. The matrix \(S_1(A)\) is positive definite as an ordinary symmetric matrix and rationally completely positive, but has many prescribed zero offdiagonal entries; it is not asserted to be in the interior of the completely positive cone. No strictly entrywise-positive CP rank-excess hardness is claimed.
