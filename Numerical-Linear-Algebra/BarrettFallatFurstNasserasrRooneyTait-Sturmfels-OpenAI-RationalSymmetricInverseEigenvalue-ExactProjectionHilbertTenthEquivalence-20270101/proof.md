# Exact rational projection completion and polynomial-time equivalence of fixed-multiplicity inverse eigenvalue feasibility with Hilbert's tenth problem over \(\mathbb Q\)

## Abstract

For a simple graph \(H\), let \(\operatorname{mr}_{+,\mathbb Q}(H)\) be the least rank of a rational-entry real positive semidefinite matrix whose off-diagonal nonzero pattern is exactly \(H\). We prove a universal exact completion theorem: if \(H\) has \(b\ge r\) vertices and no isolated vertices, then \(\operatorname{mr}_{+,\mathbb Q}(H)\le r\) if and only if \(H\vee K_{4r}\) admits a rational symmetric orthogonal projection of rank \(r\). Thus even the classical graph inverse eigenvalue problem with spectrum prescribed to be \(0^{n-r},1^r\), for any fixed \(r\ge3\), is polynomial-time many-one equivalent to Hilbert's tenth problem over \(\mathbb Q\). We explicitly combine the already established 2023 ordinary and PSD minimum-rank universality theorem of Grace, Hall, Jensen and Lawrence with the 2026 reported negative answer to Hilbert's tenth problem over the rationals: this immediately answers the ordinary graph-rank decidability question raised at the 2006 AIM workshop and recorded by Berman, Friedland, Hogben, Rothblum and Shader (2008, Section 5), conditional on the arithmetic theorem. The new completion lemma transfers the prior graph-rank universality to the fixed-spectrum classical symmetric inverse eigenvalue problem. The same is true if one requires integer symmetric matrices with spectrum \(0^{n-r},R^r\) for some positive integer \(R\). In particular, these problems are undecidable conditional on the negative answer to Hilbert's tenth problem over \(\mathbb Q\) reported in the October 2026 OpenAI and November 2026 Bhargava–Burungale manuscripts. The reductions are unconditional using the established 2023 graph-rank theorem, and there is no independent claim of proving the arithmetic input. The obstruction persists on connected graphs with a fixed complete universal-vertex join, and excludes any computable upper bound on the required denominator or integer eigenvalue scale under that same arithmetic input.

## 1. Classical graph inverse eigenvalue problem and statement

For a simple graph \(H\), \(\mathcal S_F(H)\) consists of all \(F\)-entry symmetric matrices with \(a_{ij}\ne0\) exactly when \(ij\in E(H)\), for distinct vertices \(i,j\). Diagonals are unrestricted. Here \(F\) denotes \(\mathbb Q\) or \(\mathbb R\) and \(\mathcal S_\mathbb Z(H)\) has the analogous definition. The join \(H\vee K_k\) adds \(k\) vertices adjacent to all original vertices and each other.

The classical inverse eigenvalue problem for graphs asks which spectra occur in \(\mathcal S_\mathbb R(G)\); its two-distinct-eigenvalue and prescribed multiplicity-bipartition cases are discussed by Ahmadi et al. [1], Adm et al. [2] and Barrett et al. [3]. The last work already uses a real positive-definite Gram completion and orthogonal mixing for join constructions, an explicit antecedent to the mechanism here. We do not claim this real completion idea as new. The main point is to preserve the actual coefficient field during completion and obtain an equivalence to arithmetic decision problems even with both eigenvalues fixed to \(0,1\).

For \(F\subseteq\mathbb R\) write
\[
\operatorname{mr}_{+,F}(H)
 =\min\{\operatorname{rank}M:M\in\mathcal S_F(H),\ M\succeq0\}.
\]
This minimum exists for \(F=\mathbb Q,\mathbb R\), for instance by adding a sufficiently large integral multiple of the identity to the adjacency matrix.

**Theorem 1 (universal rational projection completion).** Let \(r\ge1\) and let \(H\) have \(b\ge r\) vertices and no isolated vertices. Then the following are equivalent:

(a) \(\operatorname{mr}_{+,\mathbb Q}(H)\le r\).

(b) \(H\vee K_{4r}\) admits a rational matrix \(P=P^T=P^2\) of rank exactly \(r\).

(c) \(H\vee K_{4r}\) admits an integer symmetric matrix with spectrum \(0^{n-r},R^r\) for some positive integer \(R\), where \(n=b+4r\).

In (b) the spectrum is exactly \(0^{n-r},1^r\). In (c) \(R\) is not fixed in advance. An integer symmetric orthogonal projection with spectrum \(0,1\) is necessarily diagonal, since \(\sum_j P_{ij}^2=P_{ii}\in\{0,1\}\) and every entry is integral. Thus the variable eigenvalue scale in (c) is essential.

**Theorem 2 (arithmetic classification).** For each fixed \(r\ge3\), the following three decision problems are polynomial-time many-one equivalent to \(H_{10}(\mathbb Q)\), the rational zero-existence problem for integer-coefficient polynomials:

(i) Given a graph \(G\), does a rational symmetric matrix with graph \(G\) have spectrum \(0^{n-r},1^r\)?

(ii) Given \(G\), does an integer symmetric matrix with graph \(G\) have spectrum \(0^{n-r},R^r\) for some positive integer \(R\)?

(iii) Given \(H\) satisfying the hypotheses of Theorem 1, does \(H\vee K_{4r}\) have either of the preceding realizations?

Consequently all are undecidable if \(H_{10}(\mathbb Q)\) is undecidable. The many-one equivalence concerns the usual polynomial input encoding with binary integer coefficients and exponents; graph-rank universality is imported from [11], not claimed anew.

**Corollary 3 (2006 AIM rational minimum-rank decision, using the prior theorem [11]).** For every fixed \(r\ge3\), the ordinary symmetric graph decision \(\operatorname{mr}_{\mathbb Q}(H)\le r\), without a positivity requirement, and its positive semidefinite counterpart \(\operatorname{mr}_{+,\mathbb Q}(H)\le r\), are each polynomial-time many-one equivalent to \(H_{10}(\mathbb Q)\). The same holds for the corresponding integer-entry support decisions. In particular the general decidability question for ordinary rational graph minimum rank raised at the 2006 American Institute of Mathematics workshop and explicitly recorded as open in Berman et al. [10, Section 5, p. 18] has a negative answer conditional on the reported \(H_{10}(\mathbb Q)\) theorem. Already rank three and connected graphs whose complements are bipartite suffice for this historical implication.

The rational and integer two-distinct-eigenvalue decisions without the multiplicity restriction are not addressed here. Nor is the rational/integral version of a fixed zero-diagonal graph pattern, which is a different problem.

## 2. Rational PSD completion with exact graph support

### 2.1. Rank augmentation and the field metric

Suppose \(M\in\mathcal S_\mathbb Q(H)\) is real PSD of rank \(t<r\). Since \(r\le b\), there is a coordinate vector \(e_i\) not in its image. The matrix \(M+e_ie_i^T\) is still PSD and lies in the same exact graph pattern. Its kernel is \(\ker M\cap\ker e_i^T\), so its rank is exactly \(t+1\). Repeat to attain exactly \(r\). This procedure is rational and preserves every off-diagonal entry.

Now choose an invertible principal \(r\times r\) block \(K=M[J,J]\succ0\), possible by selecting a linearly independent set in a real Gram factorization. Put \(Z=M[J,:]\). The Schur-complement identity gives
\[
M=Z^TK^{-1}Z,\quad K\in\mathbb Q^{r\times r},\quad Z\in\mathbb Q^{r\times b}.
\tag{1}
\]
Every column \(z_i\) is nonzero: a zero diagonal in a PSD matrix forces its row zero, while \(H\) has no isolated vertices. The positive metric \(K^{-1}\) is crucial: extracting a Euclidean Gram factor of a rational PSD matrix by Cholesky would not, in general, stay over \(\mathbb Q\).

Choose a positive integer \(c\) large enough that
\[
D=cK-ZZ^T\succ0.
\tag{2}
\]
All matrices in (2) are rational. Rational elimination gives \(D=L\operatorname{diag}(d_1,\ldots,d_r)L^T\) with a rational unit lower triangular \(L\) and positive rational diagonal \(d_i\). At every step the leading pivot and residual Schur complement are positive, so no square root is used. Each positive rational \(a/b\) is a sum of four rational squares: express the positive integer \(ab=\sum_{\ell=1}^4 s_\ell^2\) by Lagrange's four-square theorem and divide by \(b^2\).

Construct \(E\in\mathbb Q^{r\times4r}\) with disjoint row supports, the four entries in row \(i\) chosen so that their squared sum is \(d_i\). Set \(Y=LE\). Then \(Y\) has row rank \(r\) and
\[
YY^T=D.
\tag{3}
\]

### 2.2. Exact nonzero entries by rational rotation

We can ensure every entry of \(Z^TK^{-1}Y\) is nonzero and every off-diagonal entry of \(Y^TK^{-1}Y\) is nonzero without changing (3). Let \(O\in SO(4r,\mathbb Q)\) and replace \(Y\) by \(YO\).

For each old column \(z_i\ne0\), the row \(z_i^TK^{-1}Y\) is nonzero because \(K\) is invertible and \(Y\) has row rank \(r\). Consequently its scalar product with the \(j\)-th column of \(O\) is a nontrivial analytic function on \(SO(4r,\mathbb R)\).

Let \(C=Y^TK^{-1}Y\). This is positive semidefinite of rank \(r\) in dimension \(4r>r\), so it is not a scalar multiple of the identity. For any specified pair \(i\ne j\), the analytic function \((O^TCO)_{ij}\) is not identically zero: take eigenvectors with unequal eigenvalues, choose their normalized sum and difference as the designated columns of \(O\), complete these to an oriented orthonormal basis, and the off-diagonal entry is half the eigenvalue difference (possibly with reversed sign). Thus every forbidden zero set is a proper closed analytic subset of the connected real special orthogonal group and has empty interior. The complement of their finite union is nonempty and open.

The rational rotations are dense in this real group. Indeed the Cayley transform \((I-U)(I+U)^{-1}\) sends rational skew-symmetric \(U\) to rational special orthogonal matrices. Its real image comprises the rotations without eigenvalue \(-1\), dense by the real rotation-block decomposition and perturbation of an angle equal to \(\pi\). The transformation is continuous and rational skew-symmetric matrices are dense in all real skew-symmetric matrices. Hence there is a rational \(O\) avoiding every zero above. Fix that \(O\) and continue denoting the rotated matrix by \(Y\).

### 2.3. Orthogonal projection, reverse and integer equivalence

Write \(W=[Z,Y]\). By (2)–(3), \(WW^T=cK\). Hence
\[
 P=\frac1c\,W^TK^{-1}W
 \quad\Longrightarrow\quad
 P^T=P,\qquad
 P^2=\frac1{c^2}W^TK^{-1}(cK)K^{-1}W=P .
\tag{4}
\]
The rank is \(r\), and the entries are rational. Its old principal block is \(M/c\) by (1); its old-to-new and new-to-new off-diagonal entries are all nonzero by the rotation step. Therefore the exact graph is \(H\vee K_{4r}\). This proves (a)\(\Rightarrow\)(b).

Conversely any symmetric projection \(P\) is real PSD since \(x^TPx=\|Px\|^2\), and its old principal block is rational PSD with rank at most \(r\) and exact off-diagonal graph \(H\). This establishes (b)\(\Rightarrow\)(a).

For (b)\(\Rightarrow\)(c), multiply \(P\) by any positive common denominator \(R\) of its entries. The result is integral with the indicated spectrum and unchanged graph. For (c)\(\Rightarrow\)(b), a real symmetric matrix of the indicated spectrum is orthogonally diagonalizable, whence division by \(R\) gives a rational symmetric projection of rank \(r\).

This proves the unconditional structural theorem. Notice that nothing required positive semidefinite rational matrices to admit ordinary rational Euclidean Gram factorizations.

**Remark (real completion antecedent).** Over \(\mathbb R\) one may use \(H\vee K_r\) instead of \(H\vee K_{4r}\): start with a rank-\(r\) real Gram representation \(X\); if \(r\ge2\), rescale a single original nonzero column when necessary so \(XX^T\) is not scalar. Complete \(XX^T+YY^T=cI\) with square real invertible \(Y\). Then \(Y^TY\) is not scalar and the same orthogonal mixing works. For \(r=1\) there is no new-new off-diagonal constraint, and all old columns are nonzero. The reverse principal block argument still holds. This is a direct real completion extension in the spirit of Barrett et al. [3, Theorem 5.3 and Porism 5.4], where an ordinary real square root and rotation are already used. The arithmetic theorem requires the different metric/four-square construction because exact rational coefficients are mandatory.

## 3. Arithmetic universality of the fixed-rank problem

We reproduce the small incidence bridge in order to make this consequence independent of the proof of a larger graph-pair theorem.

Let \(M\) be a finite simple rank-three matroid, with point set \(P_M\) and rank-two flats \(L_M\). Define \(J(M)\) on \(P_M\sqcup L_M\) by making each class a clique, and joining point \(p\) to flat \(\ell\) exactly when \(p\notin\ell\). Both classes have at least three members. Then
\[
\operatorname{mr}_{+,\mathbb Q}(J(M))\le3
  \quad\Longleftrightarrow\quad
M\ \text{is representable over }\mathbb Q.
\tag{5}
\]

For the forward direction in representability, take nonzero point vectors \(p_i\in\mathbb Q^3\) and rational nonzero normal vectors \(q_\ell\) to the planes representing each rank-two flat, so that \(p_i^Tq_\ell=0\) exactly on the incidences. Apply \(p_i\mapsto S p_i\), \(q_\ell\mapsto S^{-T}q_\ell\) for a suitable \(S\in GL_3(\mathbb Q)\). This preserves each incidence. Every condition that a within-class inner product vanish is the zero set of a nonzero polynomial in \(S\) after clearing denominators: if real nonzero vectors \(a,b\) already have nonzero dot product, the identity transform suffices; otherwise the SPD matrix \(I+\epsilon(ab^T+ba^T)\) for sufficiently small nonzero \(\epsilon\) gives a nonzero \(a^T(I+\epsilon(ab^T+ba^T))b\), and has a real square root. This proves nontriviality for the direct transform and, by invertible substitution, for the inverse-transpose transform. A finite product of these nonzero polynomials and \(\det S\) is nonzero; its nonvanishing set contains a rational matrix by density. Thus the resulting rational Gram matrix has exact graph \(J(M)\) and rank three.

Conversely a rational PSD matrix of rank \(t\le3\) and graph \(J(M)\) has every diagonal positive. Take its invertible principal block \(K\) of size \(t\) and column restrictions \(z_i\) as in (1). Interpret the point vertices as nonzero \(z_i\in\mathbb Q^t\) and the flat vertices as nonzero normals \(K^{-1}z_\ell\in\mathbb Q^t\), embedding both in \(\mathbb Q^3\) by adding trailing zeros. Equation (1) gives precisely the required incidences. The vectors for any distinct pair of points are nonproportional: extend that pair to a matroid basis \(i,j,k\); the rank-two flat through \(i,k\) contains \(i\) but not \(j\), contradicting proportionality if it held. The plane of the normal for the flat spanned by \(i,j\) is therefore exactly their span, and their triple dependence with any third point is exactly the prescribed incidence. A matroid basis is then mapped to three independent vectors. Thus \(t=3\), and the point vectors give a faithful rational representation. This proves (5); the same argument works over every subfield of \(\mathbb R\). The matroid incidence mechanism has the direct real antecedent in the recent work of Hsu [5] and our field transfer in the companion [6].

Pad (5) to any fixed \(r\ge3\) using
\[
H=J(M)\sqcup(r-3)K_2 .
\tag{6}
\]
For a disjoint union, PSD minimum ranks add, since exact graph matrices are block diagonal and PSD and rank are blockwise. The minimum PSD rank of \(K_2\) is one, attained over \(\mathbb Q\) by the all-ones matrix. Thus the rank-\(r\) bound for \(H\) is equivalent to (5). All graphs in (6) have no isolated vertices and \(b\ge r\). Theorem 1 gives a rank-\(r\) rational projection on the connected graph \(G=H\vee K_{4r}\) if and only if \(M\) is rationally representable.

The effective finite-list reduction of Sturmfels [4, pp. 122–123] converts any polynomial with integer coefficients to a finite list of rank-three matroids, at least one rationally representable exactly when the polynomial has a rational zero. Remove loops and retain one representative from each parallel class; this preserves rank three and representability over the field, as representations extend by zero vectors and repeated vectors. Then construct (6) and its \(4r\)-vertex join for each of the finitely many simplified matroids. Any oracle for decision (iii) thus decides \(H_{10}(\mathbb Q)\), using only a finite disjunction of oracle answers.

The reverse direction is immediate but explicit. For an arbitrary input graph \(G\), require rational symmetric variables \(p_{ij}\), the polynomial matrix equation \(P^2=P\), and the trace equation \(\operatorname{tr}P=r\). Over \(\mathbb Q\), these assert exactly the desired symmetric orthogonal projection and rank. Impose the graph zeros and introduce an inverse witness \(p_{ij}w_{ij}=1\) for each required nonzero off-diagonal entry. These finitely many integer-coefficient polynomial equations combine into a single equation by summing their squared left sides. Thus the projection decision is computably reducible to \(H_{10}(\mathbb Q)\). In view of scaling, the variable-\(R\) integral decision has exactly the same yes-instances even for arbitrary graphs, and the universal-join restriction includes the constructed instances. These two reductions prove the Turing-equivalence part of Theorem 2. The stronger polynomial-time many-one version is established below using the already known [11] universality theorem.

For completeness, on the restricted universal-join inputs of Theorem 1, the fixed-rank complexity threshold starts at exactly three: for \(r=1\) the no-isolate graph \(H\) must be complete for rank-one PSD (all its Gram vectors nonzero), and for \(r=2\) its complement must be a disjoint union of complete bipartite graphs and isolated vertices. Indeed nonzero vectors in a plane are perpendicular iff their directions are the two mutually perpendicular lines. These line-pair classes yield exactly that complement structure. Conversely assign each nontrivial component a distinct rational line and its perpendicular, avoiding all earlier lines and their perpendiculars; assign an arbitrary new rational nonzero direction to complement isolates, avoiding all unwanted perpendicularities. This is a rational two-dimensional Gram representation. These two graph tests are polynomial time. The restricted rank threshold therefore separates polynomial-time solvability at ranks one and two from equivalence with the arithmetic decision problem at every fixed rank at least three. No polynomial-time assertion for rank two on unrestricted projection graphs is made.

## 3.1. The 2006 AIM ordinary symmetric minimum-rank question

The classical rational graph minimum rank is
\[
 \operatorname{mr}_{\mathbb Q}(H)
   =\min\{\operatorname{rank}M:M\in\mathcal S_\mathbb Q(H)\},
\]
with no positivity requirement. This is precisely the convention in Berman–Friedland–Hogben–Rothblum–Shader [10], Section 3, p. 12. In Section 5 they attribute the decidability question to the 2006 AIM workshop on spectra of matrices described by graphs, digraphs and sign patterns (p. 16), and at the end of p. 18 explicitly leave the rational case open. Their earlier matroid-based construction already distinguishes the rational and real minimum ranks of specified graphs, and is fully credited. Importantly, their ordinary symmetric minimum rank imposes neither a PSD condition nor any prescribed diagonal. Thus a reduction for PSD matrices alone would not answer that original problem. However, the subsequent 2023 thesis of Rachel Lawrence, reporting joint work with Kevin Grace, H. Tracy Hall and Alathea Jensen [11], already proves ordinary rank-three graph universality over every infinite field and all-inertia realizability for co-bipartite graphs with reduced cross patterns over subfields of the complex numbers (Theorems 4.3 and 4.7). This includes the ordinary and PSD cases over the rationals. The conditional negative answer to the 2006 question is therefore an immediate combination of that prior theorem and the reported 2026 arithmetic result. We make no claim of first establishing the ordinary or PSD graph-rank equivalences.

In fact we have the stronger equivalence
\[
 \operatorname{mr}_{\mathbb Q}(J(M))\le3
 \quad\Longleftrightarrow\quad
 \operatorname{mr}_{+,\mathbb Q}(J(M))\le3
 \quad\Longleftrightarrow\quad
 M\text{ is representable over }\mathbb Q.                 \tag{7}
\]
Only the first implication needs proof beyond (5), since every PSD matrix is symmetric.

Let \(A\in\mathcal S_\mathbb Q(J(M))\) be symmetric of rank \(t\le3\); it need not be PSD. It has a nonsingular principal submatrix of order \(t\). To see this without an orthogonal or field extension assumption, take a nonsingular principal block \(K=A[J,J]\) of largest order, allowing the empty block initially. Upon eliminating this block by a symmetric Schur complement, any nonzero symmetric residual would either have a nonzero diagonal entry, giving an invertible one-by-one principal block, or a nonzero off-diagonal entry with both diagonals zero, giving an invertible two-by-two principal block of determinant minus the squared entry. Appending that set of indices to \(J\) would give a larger invertible principal block by the block determinant identity, a contradiction. Thus the entire residual is zero and \(|J|=\operatorname{rank}A=t\).

Consequently \(A=Z^TK^{-1}Z\), \(Z=A[J,:]\), even though \(K\) may now be indefinite. Every \(z_i\) is nonzero since a zero column in \(Z\) forces a zero column in \(A\), contrary to the absence of isolated vertices in \(J(M)\). Use precisely the rational vector extraction of Section 3: point coordinates \(z_i\) and flat normals \(K^{-1}z_\ell\), padding trailing zeros if \(t<3\). The extraction needs only the cross-zero equivalence of the symmetric bilinear form, not its positivity. Every matroid point pair is nonproportional by the distinguishing-flat argument, each of their rank-two closures is the plane annihilated by its nonzero normal, and a matroid basis maps to three independent vectors. We obtain a faithful rational representation of \(M\), and hence a rational Euclidean Gram representation of the graph as before. This proves (7). In fact the same argument works over every subfield of \(\mathbb R\).

On the padded graph \(H=J(M)\sqcup(r-3)K_2\), ordinary symmetric minimum ranks also add by block diagonality and each \(K_2\) has ordinary minimum rank exactly one. Hence
\[
 \operatorname{mr}_{\mathbb Q}(H)\le r
 \ \Longleftrightarrow\
 \operatorname{mr}_{+,\mathbb Q}(H)\le r
 \ \Longleftrightarrow\
 M\text{ is rationally representable}.                    \tag{8}
\]
At \(r=3\) the graph is \(J(M)\) itself, a connected graph: both classes are nonempty cliques and some point-flat nonincidence exists because the matroid has rank three. Its complement is the point-flat bipartite incidence graph.

Equations (7)–(8), combined with the very same Sturmfels finite-list reduction, prove that \(H_{10}(\mathbb Q)\) is computably reducible to either ordinary or PSD rank decision, for each fixed \(r\ge3\). In the reverse direction, the ordinary rank-at-most-\(r\) criterion is polynomial equations for exact pattern and rank, using \(A=UV\) with inner dimension \(r\), or vanishing minors, as also noted in the historical source [10, Section 5]. For the PSD criterion on arbitrary graphs we can simply express \(A=YY^T\) with \(4r\) rational columns in \(Y\), and additionally impose rank at most \(r\). This factorization is equivalent to rational PSD rank-at-most-\(r\): if \(A\) is rational PSD of rank \(t\le r\), choose a positive definite principal \(K\) and rational \(Z\) in (1), factor \(K^{-1}\) by rational \(LDL^T\), then use four squares per pivot to produce \(Y\) with at most \(4t\) columns and pad with zero columns. Conversely such a factor is PSD. As before, use inverse variables for required nonzero entries, and combine all equations by a sum of squares over \(\mathbb Q\). Integer-entry graph minimum rank has exactly the same yes-instances as rational-entry graph minimum rank because multiplying by a positive common denominator preserves rank, graph and (if imposed) PSD. These are the needed reverse reductions.

This provides an alternative finite-list Turing proof of the previously established ordinary and PSD graph-rank equivalences. The older [10] matroid-based field separation and algebraic upper reduction, as well as [11]'s stronger polynomial-time graph-rank reduction and inertia theorem, are credited. The historical undecidability consequence uses the 2026 arithmetic input, and the additional projection mechanism is precisely the rational exact-support completion from Theorem 1. Recent work [12] on partial matrix completion of rank two with fixed numerical entries is a distinct model: the graphs here prescribe only zero versus nonzero off-diagonal entries, every allowed entry is independently unknown, and the matrix is square symmetric with unrestricted diagonal.


### 3.2. Polynomial-time many-one equivalence via the prior rank-three graph theorem

For Theorem 2 and Corollary 3, we import the direct polynomial-time graph reduction in [11], Lawrence's 2023 thesis, Chapter 4, Theorem 4.3, its explicit infinite-field extension, Theorems 4.6–4.7, Sections 4.5 and 4.7. It converts a finite system of integer-coefficient polynomials to a single co-bipartite graph \(J\) with a reduced rectangular cross pattern, so that over \(\mathbb Q\) its ordinary minimum rank is precisely three on yes-instances and greater than three on no-instances; minimum rank below three is excluded by an induced four-vertex path in the base construction. By the same author's inertia theorem (Theorem 4.7), this graph has a rational PSD rank-three realization exactly on the yes-instances. Their construction is polynomial time with binary integer coefficient and exponent encoding, as explained explicitly in Section 4.7. This is not a novel reduction of rational Diophantine feasibility to graph minimum rank.

Use this single graph \(J\), in place of the finitely many graphs \(J(M)\), and define \(H=J\sqcup(r-3)K_2\). The reduced pattern gives no isolates, and the rank addition gives (8) in exactly the same pre-existing ordinary/PSD sense. Theorem 1 now outputs the single graph \(G=H\vee K_{4r}\). The equivalence of rational and integer projection feasibility with the input equation is unconditional; the graph transformation only adds a fixed number of vertices for fixed \(r\) and is polynomial time. This proves the polynomial-time many-one lower reduction of Theorem 2, and in combination with Theorem 1 yields a new application of the prior [11] graph-rank theorem to fixed-spectrum inverse eigenvalue feasibility. The stronger Corollary 3 already follows from [11] by block padding alone.

For the reverse reductions the rational projection identities and inverse witnesses in Section 3 are quadratic equations, polynomially many and each with a polynomial number of terms. Their sum of squares has polynomial encoding length. The ordinary graph-rank factorization and exact pattern constraints, and the rational PSD factorization with at most \(4r\) columns plus rank bound via \(A=UV\), are likewise polynomial-size systems of quadratic equations. Thus all reverse transformations to an integer-coefficient polynomial equation are polynomial time. This completes the polynomial-time many-one equivalences. The undecidability corollaries depend explicitly on the reported negative answer to \(H_{10}(\mathbb Q)\); neither the ordinary/PSD graph-rank universality theorem nor the arithmetic theorem is claimed as new.

## 4. No computable bound on integer eigenvalue scale or rational denominator

Let \(r\ge3\) be fixed and consider the feasible graphs of order \(n\) in (iii). For each such graph let \(D(G)\) be the smallest positive integer \(R\) for which an integer symmetric realization with spectrum \(0^{n-r},R^r\) exists. Equivalently \(D(G)\) is the smallest attainable positive common denominator of a rational projection with the indicated graph. This invariant is well-defined by Theorem 1. Every projection has operator norm one and hence each entry has absolute value at most one. Every integer witness of scale \(R\) therefore has each entry bounded in absolute value by \(R\).

**Corollary.** If \(H_{10}(\mathbb Q)\) is undecidable, then for every total computable function \(f:\mathbb N\to\mathbb N\), infinitely many orders \(n\) admit feasible graphs in the universal-join subclass with \(D(G)>f(n)\).

Indeed, suppose all feasible graphs on sufficiently large \(n\) had \(D(G)\le f(n)\). There would be only finitely many smaller orders, with finitely many graphs each, so an algorithm could hardcode the correct answers for those finite inputs. For each larger order enumerate all positive \(R\le f(n)\) and all integer symmetric matrices of the required exact pattern with entries in \([-R,R]\); test \(A^2=RA\) and \(\operatorname{tr}A=rR\). These tests are exact and characterize the spectrum, by symmetry. The finite search would decide all feasible instances in (iii), against Theorem 2. The same reasoning rules out a uniform computable bound on maximum witness entry: if one could bound it by \(f(n)\), then \(R=\operatorname{tr}A/r\le nf(n)/r\). No quantitative lower bound for individual finite graphs is implied by this computability statement.

The same argument gives the corresponding ordinary and PSD graph-rank versions: if integer witnesses of rank at most a fixed \(r\ge3\) had any computable universal entry-height upper bound depending on the number of vertices, a finite search would decide the relevant rational minimum-rank question in Corollary 3. Even a bound for all sufficiently large orders would suffice, after hardcoding finitely many small orders. Thus every total computable proposed height bound fails at infinitely many feasible graph orders, conditional on the same arithmetic result.

A concrete unconditional example follows from the Perles matroid in [7, Example 3.1], which is realizable over \(\mathbb Q(\sqrt5)\subset\mathbb R\) but not over \(\mathbb Q\). Its associated graph \(G\) from (6) with the \(4r\)-vertex join has a real orthogonal projection of rank \(r\) by the real completion in Section 2, padding the added \(K_r\) clique with further generic mixed real vectors if needed (or simply using a rectangular real Gram completion with \(4r\) columns). It has no rational projection of that rank by (5). Thus fixing just two eigenvalues, themselves rational and as elementary as zero and one, can nonetheless produce an arithmetic obstruction. This is not an assertion about all rational spectra or all realizations at unspecified ranks.

## 5. Sources and exact dependency boundary

[1] B. Ahmadi, F. Alinaghipour, M. Cavers, S. Fallat, K. Meagher and S. Nasserasr, *Minimum number of distinct eigenvalues of graphs*, Electronic Journal of Linear Algebra 26 (2013), https://arxiv.org/abs/1304.1205. Classical \(q(G)\) parameter and symmetric graph pattern.

[2] M. Adm, S. Fallat, K. Meagher, S. Nasserasr, S. Plosker and B. Yang, *Achievable multiplicity partitions in the inverse eigenvalue problem of a graph*, Special Matrices 7 (2019), https://doi.org/10.1515/spma-2019-0022. Explicit minimal multiplicity bipartition parameter.

[3] W. Barrett, S. Fallat, V. Furst, S. Nasserasr, B. Rooney and M. Tait, *Graphs with bipartite complement that admit two distinct eigenvalues*, Electronic Journal of Linear Algebra (2026), DOI https://doi.org/10.13001/ela.2026.9443; actual preprint https://arxiv.org/pdf/2411.12917, Lemma 1.7 and Theorem 5.3, Porism 5.4, pp. 13–14. Prior real Gram completion and orthogonal mixing for graph joins are explicitly credited. This source uses real square roots and, in the rank-three section, spectral simplicity/SSP; it is not the rational exact graph completion of Theorem 1.

[4] B. Sturmfels, *On the decidability of Diophantine problems in combinatorial geometry*, Bulletin of the American Mathematical Society 17 (1987), 121–124, specifically pp. 122–123. https://doi.org/10.1090/S0273-0979-1987-15532-7. Actual author-uploaded text https://www.researchgate.net/publication/239811628_On_the_decidability_of_Diophantine_problems_in_combinatorial_geometry. We use the explicitly established finite-list rank-three matroid reduction.

[5] C. C. Hsu, *Three-Dimensional Orthogonal Embeddability Is \(\exists\mathbb R\)-Complete*, December 2, 2026, actual manuscript https://hexagonmath.org/pdf/2612.00273v1, Proposition 6 and Theorem 1. Prior faithful orthogonal recognition reduction through rank-three matroid incidence. Here the old Gram graph is the complement of the orthogonality graph. We credit that mechanism; our theorem concerns rational projection completion and its arithmetic consequence.

[6] *Rational and integral graph-pair Jordan feasibility is polynomial-time equivalent to Hilbert's tenth problem over \(\mathbb Q\)*, same research companion (January 1, 2027), https://github.com/blakestone-x/math/blob/a708397394278a8e98e54db7031d7c25dab52a37/Numerical-Linear-Algebra/BerlinerCatralCaversKimVandenDriessche-Sturmfels-OpenAI-RationalIntegerGraphPairJordanFeasibility-ExactHilbertTenthEquivalence-20270101/paper.pdf, including field-sensitive matroid Gram extraction. The present result is for a single classical real symmetric graph pattern, with two prescribed eigenvalues, not a quadratic companion or Jordan chain.

[7] Z. Rosen, J. Sidman and L. Theran, *Linearizing Algebraic Matroids*, arXiv:2507.07220v1, Example 3.1, https://arxiv.org/html/2507.07220v1#S3. Perles matroid example.

[8] OpenAI, *Hilbert's tenth problem over the rational numbers*, October 6, 2026, Theorem 1, immutable primary https://github.com/openai/math/blob/4eaee87548250b2682affda7d05d947c05554bae/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf. Exact theorem text https://raw.githubusercontent.com/openai/math/4eaee87548250b2682affda7d05d947c05554bae/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/build/sections/01-introduction.tex. Reports the negative answer and Turing degree \(0'\) of the rational solvability problem.

[9] M. Bhargava and A. Burungale, *A Diophantine definition of \(\mathbb Z\) in \(\mathbb Q\)*, arXiv:2611.16130v2, November 19, 2026, Theorem A, p. 2, https://arxiv.org/pdf/2611.16130v2. Reports a Diophantine definition of \(\mathbb Z\) in \(\mathbb Q\), hence a negative answer to \(H_{10}(\mathbb Q)\), and discusses [8].

[10] A. Berman, S. Friedland, L. Hogben, U. G. Rothblum and B. Shader, *Minimum rank of matrices described by a graph or pattern over the rational, real and complex numbers*, Electron. J. Combin. 15 (2008), R25, DOI https://doi.org/10.37236/749. Actual author-hosted PDF https://homepages.math.uic.edu/~friedlan/bfhrs08.pdf, Section 3 (ordinary symmetric minimum rank), Section 5, pp. 16–18 (2006 AIM decidability question and explicitly open rational case). Their specific matroid-based examples distinguishing minimum ranks over different fields and algebraic upper reduction are prior. The question and prior source are cited directly.

[11] R. S. Lawrence, *Simplicial Reaction Networks and Dynamics on Graphs*, Ph.D. thesis, University of California, Berkeley (2023), Chapter 4, based on joint work with K. Grace, H. T. Hall and A. Jensen. Actual PDF https://escholarship.org/content/qt5tb6c0t8/qt5tb6c0t8.pdf?t=s9nygg , printed pp. 69–108: Theorem 4.3 and infinite-field extension, pp. 72–74; Theorem 4.6, p. 75 (reduced rectangular rank, attributed there to Barioli et al. 2009); Theorem 4.7, p. 76 (all-inertia realization over fields inside \(\mathbb C\)); Sections 4.5.4–4.5.5, pp. 84–90 (exact graph and converse); §4.7, pp. 96–108 (polynomial overhead including binary coefficient/exponent encoding). See also https://rlaw.me/pages/research.html. This prior theorem already gives the ordinary and PSD rank-three universality needed for the conditional historical minimum-rank consequence. We explicitly credit it and only transfer it to the different fixed-spectrum graph model.

[12] D. Ganz, *Rank-Two Matrix Completion: Field Arithmetic from Six-Cycles and NP-Completeness over the Integers*, Hexagon 2612.06308v1 (December 23, 2026), https://hexagonmath.org/2612.06308v1 . Its accessible indexed abstract (https://arxiv.symmetricfunctions.com/hexagon?keyword=np-complete) reports rational undecidability for partial numerical-entry matrix completion. This is a distinct recognition problem, not symmetric graph exact support; the full source body could not be retrieved in this session.

The arithmetic input itself is not independently verified here. The new unconditional contribution is a universal rational exact-pattern projection completion with a constant number of universal vertices at each fixed rank, and the new transfer of prior ordinary and PSD graph-rank universality to fixed-spectrum symmetric inverse eigenvalue feasibility, including the polynomial-time many-one equivalence of the latter with rational Diophantine feasibility. Undecidability and absence of computable bounds are explicit consequences conditional on a negative answer to \(H_{10}(\mathbb Q)\). Under the degree conclusion reported in [8], these recursively enumerable graph decision problems likewise have Turing degree \(0'\). No distinct-eigenvalue problem without prescribed multiplicities and no external proof-priority assertion concerning the arithmetic result is made.

## Final scope and verification receipt (January 1, 2027)

Actual Berman et al. 2008 source Section 5, printed p. 18, identifies the 2006 AIM rational graph minimum-rank decidability problem. The Lawrence 2023 thesis, Chapter 4, was directly inspected for the exact prior ordinary and PSD graph-rank universality (Theorems 4.3, 4.6–4.7, Sections 4.5 and 4.7); the latter explicitly permits standard binary coefficient and exponent encoding with polynomial overhead. The historical conditional undecidability consequence therefore combines this earlier theorem with the externally reported 2026 rational arithmetic result. Barrett et al. 2026 real Gram-completion and orthogonal-mixing antecedents, and the distinct recent partial numerical-entry matrix completion abstract, are credited. Current exact author/source, ordinary minrank and rational fixed-spectrum graph projection searches were negative for the new rational completion and fixed-spectrum transfer; fresh WRS 14,045 and AIRR 5,284 had no relevant exact aliases. Fresh own tree fd57e551e020e6a16492ad231b950d65136aa696 showed no matching rational symmetric IEP or rational graph projection completion result. The full initial rational completion and Turing-transfer proof (23,178 bytes), the indefinite ordinary-rank alternate proof and uncomputable-bound extension (31,343 bytes), and the exact prior-attributed polynomial-time refinement (36,964 bytes) each passed independent cold mathematical verification by both peers. The prior theorem itself was verified directly at the source, not independently reproved in full. The new unconditional contributions are the constant-size rational exact-support projection completion and its transfer of known graph-rank universality to fixed-spectrum inverse eigenvalue feasibility. Undecidability and uncomputable denominator bounds are explicitly conditional on a negative answer to Hilbert's tenth problem over the rationals, whose arithmetic proof is not audited here. The root also independently reconstructed the final 39,341-byte proof. Subsequent changes after the mathematical reviews are editorial only.

