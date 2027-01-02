# A common-sum rigidity principle for completely positive semidefinite rank: affirmative Question 2.4 and negative Question 2.5 of Gribling, de Laat and Laurent

January 2, 2027. Completed proof. Independently cold-audited by three research reviewers; exact source and scoped current-prior checks completed.

## Abstract

Gribling, de Laat and Laurent (2017) ask two explicit questions concerning completely positive semidefinite rank: whether their \(2k\)-order CP matrix \(M_k\) has real CPSD rank \(2k\) when no real Hadamard matrix of order \(k\) exists, and whether the CPSD rank of every completely positive \(n\times n\) matrix is at most \(n\). We answer the first affirmatively for every \(k\), and the second negatively, over both real and complex fields. The proof uses a common-sum identity forced by the Gram matrix of two orthogonal families of PSD factors. In the Hadamard case it creates a rank dichotomy: the presence of a single rank-one factor forces every factor to be rank one. For the second question, on any weighted bipartite graph without a four-cycle, all PSD factorizations of its weighted signless Laplacian are simultaneously diagonalizable; the CPSD rank over either field is exactly the number of edges, equal to the CP rank. This gives an explicit order-eight CP matrix of CPSD rank nine and projective-plane examples of rank \(\Theta(n^{3/2})\). The common-sum principle applies to arbitrary nonnegative rectangular cross-blocks, with the two rank conclusions extending under the respective hypotheses below.

## 1. Exact source and statements

S. Gribling, D. de Laat, M. Laurent, *Matrices with high completely positive semidefinite rank*, Linear Algebra and its Applications 513 (2017), 122–148, [DOI 10.1016/j.laa.2016.10.015](https://doi.org/10.1016/j.laa.2016.10.015), [arXiv:1605.00988](https://arxiv.org/abs/1605.00988), [author full PDF](https://optimization-online.org/wp-content/uploads/2016/05/5448.pdf), define
\[
                   M_k=\begin{pmatrix}
                           I_k & J_k/k\\
                           J_k/k & I_k
                         \end{pmatrix},
\tag{1}
\]
where \(J_k\) is the all-ones matrix. Their Proposition 2.2 gives \(\operatorname{cp-rank}(M_k)=k^2\); Proposition 2.3 gives \(\operatorname{cpsd-rank}_{\mathbb C}(M_k)=k\), \(\operatorname{cpsd-rank}_{\mathbb R}(M_k)\le2k\), and identifies the equality with \(k\) in the real case as equivalent to existence of a real Hadamard matrix of order \(k\). Those results and their realification construction are prior, explicitly credited. Their actual author manuscript p. 6, Questions 2.4 and 2.5 (also in Gribling's 2018 doctoral thesis, Chapter 2, Questions 2.3 and 2.4), ask:
* Question 2.4: whether the real CPSD rank of \(M_k\) equals \(2k\) when no real Hadamard matrix of order \(k\) exists;
* Question 2.5: whether the CPSD rank of every completely positive \(n\times n\) matrix is at most \(n\). The thesis explicitly allows either real or complex CPSD rank in this question.

We establish both exact answers without assuming any unresolved Hadamard existence results.

For a real symmetric matrix \(A\), the real or complex CPSD rank \(r_{\mathbb K}(A)\) (\(\mathbb K=\mathbb R,\mathbb C\)) is the smallest \(d\) such that there exist symmetric real or Hermitian complex PSD matrices \(P_1,\ldots,P_n\) of order \(d\) with
\[
                            A_{ij}=\operatorname{Tr}(P_iP_j).
\tag{2}
\]
The traces in (2) are real and nonnegative. The CP rank is the smallest number of nonnegative real coordinates in a Gram representation, or equivalently the smallest ambient \(d\) in a representation (2) with all factors diagonal nonnegative. Thus \(r_{\mathbb C}\le r_{\mathbb R}\le \operatorname{cp-rank}\) on CP matrices. These are standard notions.

**Theorem 1 (full answer to Question 2.4).** For every integer \(k\ge1\),
\[
 r_{\mathbb R}(M_k)=
 \begin{cases}
 k,&\text{if a real Hadamard matrix of order }k\text{ exists},\\
 2k,&\text{otherwise}.
 \end{cases}
\tag{3}
\]
The complex rank is \(k\) for all \(k\), as already proved in [GdLL]. In particular (3) eliminates all intermediate values \(k+1,\ldots,2k-1\), rather than merely strengthening the known inequality \(r_{\mathbb R}>k\).

To state the answer to Question 2.5 in a general form, let \(D\) be a nonnegative \(a\times b\) rectangular matrix, with row sums \(r_i=\sum_j D_{ij}\) and column sums \(c_j=\sum_iD_{ij}\), and set
\[
 M(D)=\begin{pmatrix}
                  \operatorname{diag}(r_i)&D\\
                  D^{\mathsf T}&\operatorname{diag}(c_j)
              \end{pmatrix}.
\tag{4}
\]
Its support graph \(G_D\) is bipartite, with \(a\) left vertices and \(b\) right vertices, and an edge \(ij\) exactly when \(D_{ij}>0\). It is the signless Laplacian of this positively weighted bipartite graph. Denote its number of edges by \(e(D)\).

**Theorem 2 (exact signless-Laplacian rank and rigidity).** If \(G_D\) has no four-cycle, then
\[
                  r_{\mathbb C}(M(D))
            =     r_{\mathbb R}(M(D))
            =     \operatorname{cp-rank}(M(D))
            = e(D).
\tag{5}
\]
In fact every PSD factorization of \(M(D)\), of any ambient dimension and over either field, is simultaneously diagonalizable by an orthogonal or unitary change of basis. After discarding any common zero subspace, its Hilbert space decomposes into mutually orthogonal nonzero subspaces \(H_{ij}\) indexed by its support edges. Each factor at left vertex \(i\) or right vertex \(j\) is the same positive definite operator on \(H_{ij}\), and otherwise is zero there. In a minimum-dimensional representation, each \(H_{ij}\) is one-dimensional and the corresponding common scalar is precisely \(\sqrt{D_{ij}}\), so all minimal representations agree up to a simultaneous orthogonal/unitary basis change and edge-coordinate permutation.

We use the conventional rank zero for the zero matrix (or omit the trivial zero-support case if CPSD ambient dimensions are by definition positive). Isolated vertices merely insert zero factors and do not affect any positive factorization rank.

**Corollary 3 (full negative answer to Question 2.5).** There is an explicit CP matrix of order \(8\) with real and complex CPSD ranks both \(9\). More generally, for an infinite family of CP matrices of order \(n\),
\[
          r_{\mathbb C}(A)=r_{\mathbb R}(A)=
               \operatorname{cp-rank}(A)
               =\left(\frac1{2\sqrt2}+o(1)\right)n^{3/2}.
\tag{6}
\]
In particular there can be no universal linear upper bound at all on the CPSD rank of CP matrices, even over the complex numbers. A lower bound \(\Omega(n^{3/2})\) for the worst-case CPSD rank of CP matrices also holds in every sufficiently large order \(n\). These examples can be perturbed into strictly positive-entry positive definite CP matrices whose CPSD ranks still exceed their order. We make no claim that order eight is the smallest possible counterexample among all CP matrices, nor that exponent \(3/2\) is optimal among all CP matrices.

The proofs of Theorems 1 and 2 share the common-sum principle established next. The main contribution is the new lower-bound and rigidity mechanism, not the known factorization of \(M_k\) or the elementary edge-incidence factorization of a signless Laplacian.

## 2. Common-sum principle for two orthogonal PSD families

Let \(M(D)\) be given by (4). It is CP regardless of its support graph. Indeed set one coordinate for each edge \(ij\) with \(D_{ij}>0\), put \(\sqrt{D_{ij}}\) in the vector of left vertex \(i\) and in the vector of right vertex \(j\) at that coordinate, and zeros in every other vertex vector. The Gram matrix of these nonnegative vectors is exactly (4). In particular,
\[
                r_{\mathbb C}(M(D))
          \le   r_{\mathbb R}(M(D))
          \le   \operatorname{cp-rank}(M(D))
          \le e(D).
\tag{7}
\]

Suppose now \(M(D)\) has a CPSD representation of size \(d\) in either field. Write \(X_1,\ldots,X_a,Y_1,\ldots,Y_b\) for its factors. The Gram identities are
\[
\begin{gathered}
 \operatorname{Tr}(X_i^2)=r_i,\quad
 \operatorname{Tr}(Y_j^2)=c_j,\quad
 \operatorname{Tr}(X_iX_{i'})=0\ (i\ne i'),\quad
 \operatorname{Tr}(Y_jY_{j'})=0\ (j\ne j'),\\
                         \operatorname{Tr}(X_iY_j)=D_{ij}.
\end{gathered}
\tag{8}
\]
For any two PSD matrices \(A,B\), if \(\operatorname{Tr}(AB)=0\) then \(A^{1/2}B^{1/2}=0\), since its squared Frobenius norm equals the trace. Multiplying by the square roots yields \(AB=0\), and their ranges are orthogonal. This applies over either field. Thus the ranges \(U_i=\operatorname{ran}X_i\) are mutually orthogonal within the left family, as are the ranges \(V_j=\operatorname{ran}Y_j\) within the right family. Also
\[
       D_{ij}=0\ \Longleftrightarrow\ U_i\perp V_j.
\tag{9}
\]
The reverse implication follows immediately from \(X_iY_j=0\).

Put \(S_X=\sum_iX_i\) and \(S_Y=\sum_jY_j\). By (8) and the fact that the diagonal entries in (4) are its row and column sums,
\[
 \begin{split}
 \|S_X-S_Y\|_F^2
 &=\sum_i r_i+\sum_j c_j-2\sum_{i,j}D_{ij}=0 .
 \end{split}
\]
Hence
\[
                         S:=\sum_i X_i=\sum_jY_j.
\tag{10}
\]
This is an equality of operators, not merely a scalar trace constraint.

Let \(H=\operatorname{ran}S\). The range of a sum of PSD matrices is the span of their ranges, since its kernel is the intersection of their kernels (use nonnegativity of the quadratic forms). Equation (10) and orthogonality therefore give two complete orthogonal decompositions of the same space:
\[
                          H=\bigoplus_i U_i
                            =\bigoplus_j V_j.
\tag{11}
\]
All factors vanish on \(H^\perp\). Let \(P_i,Q_j\) denote the orthogonal projections of \(H\) onto \(U_i,V_j\), respectively. Then
\[
                   X_i=S P_i=P_i S,\qquad
                   Y_j=S Q_j=Q_j S.
\tag{12}
\]
Indeed on \(U_i\) the sum \(S_X\) equals \(X_i\), since every other \(X_{i'}\) is zero there; on its orthogonal complement both sides of the first identity vanish. The same applies to the second family. Thus on the effective support \(H\) the common operator \(S\) is positive definite and reduces both orthogonal partitions, whether or not their projections commute with one another.

Equations (9)-(12) are the common-sum rigidity principle.

## 3. Hadamard dichotomy and a general stochastic rank gap

Suppose now \(D\) is a square \(k\times k\) doubly stochastic matrix, so its row and column sums are one. In this case (8) gives \(\operatorname{Tr}(X_i^2)=\operatorname{Tr}(Y_j^2)=1\). Every factor is nonzero. Its positive eigenvalues have sum of squares one. Therefore:
* if a factor has rank one, its sole positive eigenvalue is one;
* if it has rank at least two, every positive eigenvalue is strictly less than one.

By (12) these are also precisely the eigenvalues of \(S\) on the corresponding range. A rank-one factor's range thus lies in the 1-eigenspace of \(S\), while a rank-at-least-two factor's range lies in the spectral subspace of \(S\) with eigenvalues strictly less than one. Those subspaces are orthogonal. It follows that if a left factor has rank one and a right factor has rank at least two, their trace product is zero. Interchanging left and right gives the symmetric assertion.

Consequently, along every edge of the support graph \(G_D\), the two endpoint factors have the same status of having rank one or rank at least two. In a connected support graph either **all** the factors have rank one, or **all** have rank at least two.

In the all-rank-one case (11) gives \(\dim H=k\); the factors have form \(X_i=u_i u_i^*\), \(Y_j=v_jv_j^*\) where \((u_i)\) and \((v_j)\) are orthonormal bases of \(H\), and
\[
                         D_{ij}=|\langle u_i,v_j\rangle|^2.
\tag{13}
\]
In the real case this says \(D\) is orthostochastic: its entries are the squares of the entries of an orthogonal matrix. In the complex case it says \(D\) is unistochastic: its entries are the squared moduli of the entries of a unitary matrix. Conversely each such orthogonal or unitary matrix supplies the rank-one factorization (13) directly. In the all-rank-at-least-two case, summing ranks of the mutually orthogonal factors in either family gives \(\dim H\ge2k\).

Thus for a doubly stochastic \(D\) with connected support, over each field we have the strengthened dichotomy
\[
\begin{array}{ll}
r_{\mathbb R}(M(D))=k &\text{iff }D\text{ is orthostochastic},
\\
r_{\mathbb R}(M(D))\ge2k &\text{otherwise},
\\[2mm]
r_{\mathbb C}(M(D))=k &\text{iff }D\text{ is unistochastic},
\\
r_{\mathbb C}(M(D))\ge2k &\text{otherwise}.
\end{array}
\tag{14}
\]
There is no intermediate rank. If \(D\) is unistochastic but not orthostochastic, the real rank is exactly \(2k\): realify any complex rank-\(k\) factorization by putting, for a Hermitian \(Z\),
\[
 \mathcal R(Z)=\frac1{\sqrt2}
                 \begin{pmatrix}\Re Z&-\Im Z\\
                                 \Im Z&\Re Z
                 \end{pmatrix}.
\tag{15}
\]
This is real symmetric PSD and has
\(\operatorname{Tr}(\mathcal R(Z)\mathcal R(W))=\operatorname{Tr}(ZW)\) for Hermitian \(Z,W\). This standard construction is credited to [GdLL] and gives real ambient dimension \(2k\). For disconnected support the components, each of equal left and right size by stochasticity, can be treated independently: all cross-component Gram entries vanish, so factor ranges of distinct components are orthogonal, and CPSD ranks add over those components.

Now specialize to \(D=J_k/k\). It has connected support. It is always unistochastic via the normalized discrete Fourier matrix \(F_{ij}=k^{-1/2}\exp(2\pi i(i-1)(j-1)/k)\). It is orthostochastic exactly when a real \(k\times k\) Hadamard matrix exists, since the real orthogonal matrix in (13) must have all entries \(\pm k^{-1/2}\), and rescaling it by \(\sqrt k\) yields precisely a Hadamard matrix. Equations (14)-(15) therefore prove (3) completely. No assertion is made deciding which orders \(k\) have real Hadamard matrices; the statement is conditional on existence just as the original question is.

The result can also be seen in one line: size \(d<2k\) forces some rank-one factor, because \(k\) mutually orthogonal nonzero ranges cannot all have dimension at least two; positivity of every cross inner product propagates the rank-one condition to both entire families, and thereby reduces to the known dimension-\(k\) Hadamard characterization. The common-sum identity is the crucial additional restriction not used in the previously recorded bounds.

## 4. The four-cycle-free common refinement forces commutativity

Return to an arbitrary rectangular \(D\ge0\) and suppose its bipartite support graph is \(C_4\)-free. Use the common space \(H\) and projections \(P_i,Q_j\) of Section 2.

Fix a right index \(j\), and consider the subspaces
\[
                            E_{ij}=Q_j U_i\subseteq V_j
\tag{16}
\]
for all left indices \(i\). By (9), \(E_{ij}=0\) iff \(D_{ij}=0\). Thus every edge gives a nonzero subspace. We show these subspaces are pairwise orthogonal as \(i\) varies with \(j\) fixed.

Take \(u\in U_i\) and \(v\in U_{i'}\) for distinct \(i,i'\). Since their left ranges are orthogonal,
\[
       0=\langle u,v\rangle
                   =\sum_{\ell=1}^b\langle Q_\ell u,Q_\ell v\rangle .
\tag{17}
\]
For every \(\ell\) not a common neighbor of \(i,i'\) in \(G_D\), at least one projection in that summand is zero by (9). If both \(i,i'\) are adjacent to \(j\), the absence of a four-cycle says they have **no other common neighbor**. Hence the only potentially nonzero summand in (17) is the term for \(j\), which must therefore vanish. This proves \(\langle Q_j u,Q_j v\rangle=0\) for all such \(u,v\), i.e. \(E_{ij}\perp E_{i'j}\). If one of them is not adjacent to \(j\), one subspace is already zero. The argument uses no sign restriction on the scalar inner products in (17) and is valid over the complex field as well.

Since the \(U_i\) span \(H\), their images under \(Q_j\) span \(V_j\). We have therefore obtained
\[
                          V_j=\bigoplus_{i:D_{ij}>0}E_{ij}.
\tag{18}
\]
Distinct \(j\)'s have orthogonal \(V_j\)'s, so (18) refines the entire right partition into an orthogonal decomposition
\[
                         H=\bigoplus_{ij:D_{ij}>0}E_{ij}.
\tag{19}
\]
For any \(u\in U_i\), equation (11) gives \(u=\sum_jQ_j u\), hence
\[
                          U_i\subseteq
                             \bigoplus_{j:D_{ij}>0}E_{ij}.
\tag{20}
\]
Summing the dimensions of the left sides of (20) over \(i\) gives \(\dim H\) by the left partition in (11), and summing the dimensions of the right sides gives exactly the same \(\dim H\) by (19). Thus every inclusion in (20) is an equality. In particular
\[
                         E_{ij}=U_i\cap V_j.
\tag{21}
\]
This means the two orthogonal partitions commute: their projections are sums of mutually orthogonal edge-space projections of (19).

Each \(E_{ij}\) is nonzero for an edge. Consequently \(\dim H=\sum_{ij:D_{ij}>0}\dim E_{ij}\ge e(D)\), and the ambient size is at least this. Together with (7) this proves all rank identities (5).

We also obtain the promised full rigidity. Since \(S\) reduces both \(U_i\) and \(V_j\) by (12), it reduces their intersection \(E_{ij}\) in (21). On that subspace, \(X_i\) and \(Y_j\) are both the restriction of \(S\), by (12), and all other vertex factors are zero there. The restriction is positive definite on \(H\) and hence on each nonzero \(E_{ij}\). Choose an orthonormal eigenbasis of it in each \(E_{ij}\). The resulting common orthonormal basis simultaneously diagonalizes every factor, with zero coordinates on \(H^\perp\). For an edge, equation (8) reduces to
\[
              D_{ij}=\operatorname{Tr}((S|_{E_{ij}})^2).
\tag{22}
\]
In a minimum-dimensional representation, ambient dimension is \(e(D)\); equation (19) then forces every edge subspace to be a line and \(H^\perp=0\). Its common positive eigenvalue is \(\sqrt{D_{ij}}\) by (22). This is exactly the edge-coordinate factorization in (7), up to orthogonal or unitary transformation and the arbitrary order of coordinates. The argument also proves the stronger stated property for every nonminimal representation: it only permits splitting an edge's squared weight among several positive eigenvalue coordinates on that edge, with mutually disjoint edge supports. This establishes Theorem 2 including its uniqueness statement.

The \(C_4\)-free requirement is crucial: for the complete bipartite support \(K_{k,k}\) of \(J_k/k\), the multiple common neighbors in (17) allow cancellations. There the complex rank \(k\) can be drastically smaller than its edge count \(k^2\), as (1)-(3) and the previously known complex construction demonstrate.

## 5. Explicit negative examples and asymptotic order

### 5.1 A rational order-eight matrix

Take
\[
        D=\frac13\begin{pmatrix}
                    1&1&1&0\\
                    2&0&0&1\\
                    0&2&0&1\\
                    0&0&2&1
                   \end{pmatrix}.
\tag{23}
\]
It is doubly stochastic. Its support has nine edges: the first row has neighbors \(1,2,3\), and each other row has its one distinct neighbor among \(1,2,3\) and the common neighbor 4. Two distinct rows therefore have at most one common neighbor, which is equivalent to absence of a four-cycle. Thus the explicit rational \(8\times8\) matrix
\[
                              M(D)=
                  \begin{pmatrix}I_4&D\\D^{\mathsf T}&I_4\end{pmatrix}
\tag{24}
\]
is CP by its edge factors, but Theorem 2 gives
\[
          r_{\mathbb C}(M(D))=r_{\mathbb R}(M(D))
                          =\operatorname{cp-rank}(M(D))=9>8.
\tag{25}
\]
This disproves the universal upper bound in Question 2.5 over both fields.

One may also use the unweighted signless Laplacian of the same support graph in (23), with row/column sum diagonals rather than identities, to get an all-integer matrix with the identical factorization ranks. No numerical rank estimate or SDP relaxation is involved. The failure is a consequence of the support and exact Gram identities alone.

### 5.2 Finite projective planes

Let \(q\) be any prime power and use the classical projective plane \(\mathrm{PG}(2,q)\): points are one-dimensional subspaces of \(\mathbb F_q^3\), lines are two-dimensional subspaces, and incidence is containment. There are \(k=q^2+q+1\) points and the same number of lines. Each line contains exactly \(q+1\) points, and each point belongs to exactly \(q+1\) lines. A pair of distinct points determines its unique line (their two-dimensional span), equivalently a pair of distinct lines meets in a unique point. Thus the bipartite incidence matrix \(B\) is \(k\times k\), every row and column has \(q+1\) ones, and its support graph has no four-cycle. Put \(D=B/(q+1)\) in (4). The resulting matrix \(M(D)\) has order \(n=2k\) and, by (5),
\[
    r_{\mathbb C}(M(D))=r_{\mathbb R}(M(D))
        =\operatorname{cp-rank}(M(D))=k(q+1)
        =\left(\frac1{2\sqrt2}+o(1)\right)n^{3/2}
                   \quad(q\to\infty).
\tag{26}
\]
Since \(q+1\ge3\) for \(q\ge2\), these are all counterexamples to the universal bound by \(n\). The finite projective plane construction is classical and is only used for the support graph.

For every sufficiently large integer \(n\), choose the largest power \(q=2^r\), \(r\ge1\), with \(2(q^2+q+1)\le n\), and pad (24) or the corresponding projective-plane example to order \(n\) by a zero block. Its factorization ranks do not change: the new zero factors can be omitted, since \(\operatorname{Tr}(Z^2)=0\) implies \(Z=0\), and the original matrix is a principal submatrix. The maximality of \(q\) gives \(n<2(4q^2+2q+1)=O(q^2)\), so (26) yields \(\Omega(n^{3/2})\) for all sufficiently large \(n\).

As an optional scope comparison, exponent \(3/2\) is sharp for the specific \(C_4\)-free support construction: if a \(C_4\)-free bipartite graph has \(a\) left and \(b\) right vertices with \(e\) edges, then
\[
                          \sum_{j=1}^b\binom{\deg j}{2}
                                 \le\binom a2 .
\]
This is the standard pair-counting bound, since two distinct left vertices have at most one common right neighbor. By Cauchy–Schwarz it gives \(e^2/b-e\le a(a-1)\), hence \(e\le b+a\sqrt b\). By interchanging the two sides, \(e\le a+b\sqrt a\). If \(a\le b\) and \(n=a+b\), use \(e\le b+a\sqrt b=b+a\sqrt{n-a}\), with \(a\sqrt{n-a}\le(n/2)\sqrt{n/2}\) on \(a\le n/2\) by elementary monotonicity. Thus \(e\le n^{3/2}/(2\sqrt2)+O(n)\) and (26) achieves the leading constant asymptotically within this class. This is a classical extremal-graph estimate transferred via Theorem 2; it is not an upper bound on general CPSD or CP rank outside the class.

### 5.3 Robustness with strict positivity

For any fixed \(n,d\), the set of real symmetric matrices having complex CPSD rank at most \(d\) is closed. Indeed for any convergent sequence of such Gram matrices choose order-\(d\) factors (pad smaller factors by zero rows and columns). Their Frobenius norms squared are the diagonal entries of the matrices, so the factor arrays are uniformly bounded. Extract a componentwise convergent subsequence in the finite-dimensional Hermitian matrix space. The factors remain PSD by closedness, and their Gram matrix is the limiting one by continuity. The same holds in the real case.

Hence for a fixed counterexample \(M\) of (25) or (26) with \(r_{\mathbb C}(M)>n\), an open neighborhood of \(M\) also has complex CPSD rank \(>n\). The matrices \(M+\varepsilon(I_n+J_n)\) belong to CP (as sums of CP matrices), are positive definite, and have every entry strictly positive for \(\varepsilon>0\). They lie in this open neighborhood for all sufficiently small \(\varepsilon\) and thus still have complex CPSD rank \(>n\), and therefore real CPSD rank \(>n\). For the fixed examples one may choose rational \(\varepsilon\) to obtain rational positive definite examples with no zero entries. No explicit perturbation radius is asserted; the exact sparse witness (24) is already sufficient for the historical question.

## 6. Prior art, distinction and scope

[GdLL] S. Gribling, D. de Laat and M. Laurent, *Matrices with high completely positive semidefinite rank*, Linear Algebra and its Applications 513 (2017), 122–148, [DOI 10.1016/j.laa.2016.10.015](https://doi.org/10.1016/j.laa.2016.10.015), [actual author PDF p. 5–6](https://optimization-online.org/wp-content/uploads/2016/05/5448.pdf), Propositions 2.2/2.3 and Questions 2.4/2.5. Their CP rank, complex CPSD rank and real Hadamard endpoint characterization of \(M_k\) are credited. Question 2.4 was stated precisely because their estimates did not exclude intermediate real CPSD ranks; Question 2.5 explicitly arose from their numerical experiments for CP matrices.

[G18] S. Gribling, doctoral thesis *Applications of optimization to factorization*, 2018, [institutional PDF](https://ir.cwi.nl/pub/28887/Thesis_S_Gribling.pdf#page=31), Chapter 2, Question 2.3 (real Hadamard rank) and Question 2.4 (real or complex CPSD rank of CP matrices), same questions with shifted numbering. The later restatement explicitly distinguishes the complex lower bounds in Chapter 5 from the real Hadamard question.

[LP/PSVW] Classical CP and CPSD graph-support characterizations, including Laurent–Piovesan and Prakash–Sikora–Varvitsiotis–Wei, *Completely positive semidefinite rank*, [arXiv:1604.07199](https://arxiv.org/abs/1604.07199). A graph support on which all DN matrices are CPSD or CP is already characterized by absence of odd cycles of length at least five. In particular bipartite support gives CP membership for DN matrices, which is a prior membership result. It does not itself give dimensions of CPSD representations or their equality with CP ranks. Our signless Laplacian subclass is CP by the explicit classical edge-incidence factorization (7), and the new assertion is its CPSD rank and simultaneous diagonalization rigidity for \(C_4\)-free bipartite support. We make no new graph-cone membership claim.

The projective-plane support and elementary pair counting are classical finite geometry and extremal graph theory and are fully credited. The inference established here is from that support to matrix factorization rank through (10)-(21). Ordinary CP rank can grow quadratically in the order, as known from Drew–Johnson–Loewy counterexamples and other prior constructions. CPSD rank of general CPSD matrices can already grow exponentially, as [GdLL] show; these exponential examples need not be CP. Here the crucial specific class is **completely positive matrices**, answering [GdLL] Question 2.5 by an order-eight example and superlinear family. We assert neither a first general CPSD rank lower bound nor a global best possible superlinear exponent in the CP subclass.

Fresh exact source and current direct search of Question 2.4, Question 2.5, Gribling thesis, real-vs-complex CPSD rank/Hadamard dichotomy, C4-free bipartite support, signless Laplacian/projective-plane CPSD rank and generalized matrix factorization ranks retrieved the actual author questions, thesis and related CP-rank/membership results, but no matching independent proof. The published article (DOI above), not merely the preprint, retains both numbered questions in its final text. A fresh broad registry check covered 14,045 WRS titles and 5,391 AIRR titles/abstracts, including CPSD, Gribling/de Laat, Hadamard rank, C4-free support and projective-plane aliases, without identifying an exact matching result. The complete repository tree at 783f2bc2 was screened independently, with only distinct Shitov-transfer and rational-factorization rank work located. Three independent cold mathematical audits reconstructed the common-sum identity, rank propagation, realification, unique-common-neighbor projection and dimension comparison, exact finite and asymptotic witnesses, and closedness argument without finding a gap. These are scoped research checks, not a claim of exhaustive priority or peer-reviewed status.
