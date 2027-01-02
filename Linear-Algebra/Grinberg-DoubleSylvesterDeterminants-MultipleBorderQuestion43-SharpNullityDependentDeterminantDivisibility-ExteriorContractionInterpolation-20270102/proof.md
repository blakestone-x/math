# Multiple-border double Sylvester determinants: sharp nullity-dependent determinant divisibility

2 January 2027. Independently checked mathematical manuscript. An answer to the multiple-shared-border question of Grinberg, with exact generic multiplicity, not a formula for the general residual quotient.

## 1. Actual question and main result

Darij Grinberg, *A double Sylvester determinant*, Ars Math. Contemp. 20 (2021), 255–270, arXiv:1901.11109, proves that if two \((n+1)\times(n+1)\) matrices \(A,B\) are given, and \(W\) has its entries indexed by \(k\)-subsets of \([n]\), with entries the products of corresponding bordered \((k+1)\times(k+1)\) minors, then \(\det A\) divides \(\det W\) if the bottom-right entry of \(B\) is zero (Theorem 2.1); if both bottom-right entries vanish, the product \(\det A\det B\) divides \(\det W\) (Theorem 2.2). The primary author version [arXiv:1901.11109v3](https://arxiv.org/abs/1901.11109v3), revised April 2026, retains these statements and in Question 4.3 explicitly asks about arbitrary common border size \(m\), including what the right analogues of the vanishing corner hypotheses should be. Question 4.1 also asks for formulas for the remaining quotients; we do not claim to solve that distinct formula question in complete generality.

Let \(n,m\ge1\), \(0\le k\le n\), and \(I,J\) range over all \(k\)-subsets of \([n]\). Put \(E=\{n+1,\ldots,n+m\}\). For two \((n+m)\times(n+m)\) matrices \(A,B\), define
\[
 W_{I,J}=\det A[I\cup E,J\cup E]\ \det B[I\cup E,J\cup E].       \tag{1}
\]
Both index sets in a minor are taken increasingly; the resulting square \(W\) has the same ordering on rows and columns. Let \(B_0=B[E,E]\) be its common \(m\times m\) border block.

**Theorem 1.** Over any characteristic-zero field, suppose \(\operatorname{rank}B_0=m-h\) with \(1\le h\le m\).
- If \(h>k\), every \(B\)-minor in (1) is zero.
- If \(h\le k\), then, as a polynomial in the unrestricted entries of \(A\) with \(B\) fixed,
\[
            (\det A)^{D_h}\mid \det W,\qquad
 D_h=\binom{n-k+h-1}{h-1}.                                     \tag{2}
\]
The exponent is exactly the generic one: no strictly greater power of \(\det A\) divides \(\det W\) universally for \(B\) with border nullity \(h\). More precisely, on the generic rank-corank-one locus of \(A\) with invertible \(A\)-border, and generic \(B\) with this fixed border nullity, the nullity of \(W\) is exactly \(D_h\), and an explicit symmetric real specialization has order of vanishing exactly \(D_h\) on a transverse line.

There is also a universal integral polynomial identity version: impose \(B_0=UV\) for rectangular matrices of sizes \(m\times(m-h)\) and \((m-h)\times m\). In the polynomial ring over the integers on all independent remaining entries and on \(U,V\), (2) holds. Thus it holds by substitution over every commutative ring for which such a factorization of the border is given. No intrinsic numerical rank on arbitrary nonfields is assumed.

**Corollary 2.** If the two borders have rank deficits at least \(h_A,h_B\ge1\), respectively, with \(h_A,h_B\le k\), then the universal polynomial identity with rank factorizations of the two borders has the divisibility
\[
 (\det A)^{D_{h_B}}(\det B)^{D_{h_A}}\mid \det W.                \tag{3}
\]
In particular it specializes to any two matrices over a field with the indicated border ranks. We do not claim that both powers in (3) are always simultaneously the exact maximal powers on both deficient-border strata. If a border deficit exceeds \(k\), every corresponding minor vanishes as above.

The case \(m=1,h=1\) gives exactly the original determinants and exponents. Unlike only introducing a sufficient singularity condition, (2) gives its sharp generic power for every nullity \(h\). For comparison, when \(h=0\) (invertible border), this forcing mechanism disappears entirely: taking both matrices equal to the identity gives \(W=I\), and taking \(B=I\) makes \(W\) diagonal with entries the principal bordered minors of \(A\). In Section 6 we show that no universal positive power of \(\det A\) is then forced for \(k<n\).

## 2. Exact border reduction and contraction

All arguments first take place in a field of characteristic zero (or its algebraic closure). Denote the vector space of the first \(n\) coordinates by \(V=\mathbb F^n\).

If \(A_0=A[E,E]\) is invertible, let \(M\) be its Schur complement. Then the bordered minor of \(A\) for \(I,J\) is
\[
                    \det A_0\ \det M[I,J].                     \tag{4}
\]
This follows by eliminating from the selected first \(k\) rows their entries in the common last \(m\) columns, using \(A_0^{-1}\). The determinant of \(A\) is \(\det A_0\det M\). Thus the local vanishing question on the open set \(\det A_0\ne0\) reduces to the generic \(n\times n\) matrix \(M\).

For \(B\), choose invertible row and column changes supported only on the border to put \(B_0\) in the form \(\operatorname{diag}(I_{m-h},0_h)\). Every relevant \(B\)-minor is multiplied by the same nonzero scalar, namely the determinants of those two changes, because all border indices are present. Permute the border internally if needed, which also changes every relevant minor by a common scalar. Subtract suitable multiples of the \(m-h\) pivot rows and columns from the outer rows and columns to eliminate their cross entries with the pivot block. Such operations preserve every relevant bordered minor: every row or column subtracted is a common border row or column, which is present in the selected submatrix. Delete the pivot identity block. We are left with exact bordered minors of the smaller matrix
\[
              \begin{pmatrix}H&C\\R&0_h\end{pmatrix},             \tag{5}
\]
where \(H\) is \(n\times n\), \(C\) is \(n\times h\), and \(R\) is \(h\times n\). If \(h>k\), the last \(h\) rows in any \((k+h)\times(k+h)\) selected matrix have entries only in its first \(k\) columns, so its determinant is zero. If \(h\le k\), set \(p=k-h\). Treat each of the \(h\) rows of \(R\) as a covector on \(V\), and set
\[
         \iota_R=\iota_{r_h}\cdots\iota_{r_1}:
                     \Lambda^kV\longrightarrow\Lambda^pV,
\]
where \(\iota_\ell\) is exterior contraction by a covector \(\ell\): on a decomposable wedge of length \(s\),
\[
 \iota_\ell(v_1\wedge\cdots\wedge v_s)
  =\sum_{a=1}^s(-1)^{a-1}\ell(v_a)
             v_1\wedge\cdots\wedge\widehat v_a\wedge\cdots\wedge v_s .
\]
Let \(\iota_{C^T}\) similarly use the \(h\) rows of \(C^T\). Equip exterior powers with the standard coordinate bilinear pairing in which increasing exterior basis vectors \(e_I\) are orthonormal (ordinary bilinear, without conjugation, for the algebraic identity). Double Laplace expansion gives
\[
 \det\begin{pmatrix}H[I,J]&C[I,:]\\R[:,J]&0_h\end{pmatrix}
   =(-1)^h
       (\iota_{C^T}e_I)^T(\Lambda^p H)(\iota_R e_J).              \tag{6}
\]
To check the signs, choose the \(h\) rows paired to the last \(h\) columns and the \(h\) columns paired to the last \(h\) rows. Move the chosen row and column positions to the front using the signs of the corresponding unshuffles. In the reordered matrix the two \(h\)-blocks \(C,R\) pair to the opposite border, whose transposition past each other contributes \((-1)^{h^2}=(-1)^h\); the remaining \(p\times p\) minor of \(H\) supplies the rest. The two unshuffle signs are exactly those in the coefficients of the repeated contractions. Equivalently (6) follows directly by expanding the exterior contraction definition, without any assumption on \(H\) or the border covectors.

Define two fixed linear maps from the coordinate \(k\)-subset space \(\mathbb F^{\binom nk}\) to \(\Lambda^kV\otimes\Lambda^pV\) by
\[
 Q_R e_I = e_I\otimes\iota_Re_I,\qquad
 Q_{C^T} e_I=e_I\otimes\iota_{C^T}e_I.                            \tag{7}
\]
Here \(e_I\) on the left denotes its abstract coordinate basis and on the right denotes the indicated wedge. From (4),(6),
\[
 W=\text{(nonzero common scalar)}\
    Q_{C^T}^{\,T}
    [(\Lambda^k M)\otimes(\Lambda^p H)]
    Q_R .                                                       \tag{8}
\]
This representation retains the order of rows/columns exactly. No diagonality or symmetry of \(M,H\) has been assumed.

## 3. The forced kernel at generic corank one

Suppose \(M\) has rank \(n-1\) and its one-dimensional kernel is \(\mathbb F u\), with all coordinates \(u_i\ne0\). This is generic on the hypersurface \(\det M=0\). The kernel of \(\Lambda^k M\) consists exactly of wedges lying in \(u\wedge\Lambda^{k-1}V\). To see this, extend \(u\) to a basis of \(V\); the restriction of \(M\) to the complementary span is injective, so wedges that avoid \(u\) map to independent wedges. Equivalently the kernel is that of the map \(v\mapsto u\wedge v\) on \(\Lambda^kV\). In tensor products, the kernel of this map tensored with the identity consists of the same subspace tensored with \(\Lambda^pV\).

We characterize exactly the kernel of the right-hand composition
\[
 \mathcal L=(u\wedge\,\cdot\,\otimes I)Q_R.
\]
For a coefficient tuple \(z=(z_I)\), expand by each \((k+1)\)-subset \(J\), with sign \((-1)^{a-1}\) when \(i\) has position \(a\) in \(J\). The \(J\)-coefficient of \(\mathcal L z\) is
\[
           \sum_{i\in J}(-1)^{\operatorname{pos}(i)-1}
                 u_i z_{J\setminus i}\ \iota_R e_{J\setminus i}.
                                                                  \tag{9}
\]
Write \(w_I=z_I/\prod_{i\in I}u_i\). After extracting the nonzero common factor \(\prod_{i\in J}u_i\), (9) is \(\iota_R\iota_{c_J} e_J\), where the covector \(c_J\) on the coordinate subspace \(\mathbb F^J\) has values \(c_J(e_i)=w_{J\setminus i}\).

We may first assume the rows of \(R\) have the full-spark property: any \(h\) of its \(n\) columns are linearly independent. Such matrices exist over an infinite field, for example columns \((1,t_i,\ldots,t_i^{h-1})^T\) with distinct \(t_i\). This is a nonempty Zariski-open condition. In particular the \(h\) row covectors restricted to each \(J\) are independent. Their wedge with \(c_J\) is zero if and only if \(c_J\) lies in their span. Contraction of an exterior \((h+1)\)-covector into the nonzero top wedge \(e_J\) is a linear isomorphism onto the remaining exterior power, with a harmless sign ordering; thus (9) vanishes exactly when
\[
  (w_{J\setminus i})_{i\in J}\in
             \operatorname{rowspan}(R|_J).                      \tag{10}
\]

We compute the solution-space dimension of (10) exactly. Let \(l=n-k\). For \(l=0\), the \(k\)-subset space has one coordinate and \(u\wedge\Lambda^n V=0\), so the dimension is one, equal to \(D_h\). For \(l\ge1\), define \(T_K=w_{[n]\setminus K}\) for \(l\)-subsets \(K\). Let \(v_i\in\mathbb F^h\) denote column \(i\) of \(R\). Then (10) says:
for each \((l-1)\)-subset \(L\), there is a linear functional \(\ell_L\) on \(\mathbb F^h\) such that
\[
                    T_{L\cup\{i\}}=\ell_L(v_i)
                       \quad(i\notin L).                        \tag{11}
\]
Indeed \(L\) is the complement of \(J\), and the \(v_i\) restricted to \(J\) span. Any symmetric multilinear form \(\Psi\) of \(l\) arguments in \(\mathbb F^h\) gives such an array:
\[
            T_K=\Psi(v_{i_1},\ldots,v_{i_l})\quad(K=\{i_1,\ldots,i_l\}).
                                                                  \tag{12}
\]
The dimension of the space of these forms is
\(\dim(\operatorname{Sym}^l(\mathbb F^h))^*=\binom{l+h-1}{h-1}\).
The following direct interpolation shows that (12) is not merely a subspace but gives all solutions, uniquely.

Take the first \(n_0=l+h-1\) nodes. We have \(n_0\le n-1\) since \(h\le k\). The \(\binom{n_0}{l}=D_h\) vectors \(\prod_{i\in K} v_i\) in the symmetric power \(\operatorname{Sym}^l(\mathbb F^h)\), indexed by all \(l\)-subsets of those \(n_0\) nodes, form a basis. To prove independence, fix such \(K\). Its complement among those nodes contains \(h-1\) vectors; choose a nonzero linear functional \(q_K\) annihilating them. Full-spark implies that \(q_K\) is nonzero on every vector indexed by \(K\), since adding any one gives an independent \(h\)-tuple. Evaluation on the \(l\)-fold product with \(q_K\) in each argument annihilates the symmetric product indexed by every other \(l\)-subset, but not the one indexed by \(K\). Thus the product vectors are independent, and their count is the full dimension. This proof also works when \(h=1\) (the complement is empty and every node is nonzero).

Consequently an arbitrary array \(T_K\) on the initial \(n_0\) nodes has a unique representing symmetric form \(\Psi\). Now take any solution of (11), subtract its form (12) matching that initial array, and prove its difference is zero by induction on the number of indices of \(K\) beyond the initial \(n_0\). If a subset \(K\) has a new node \(i_*\), put \(L=K\setminus\{i_*\}\). There are at least \(n_0-(l-1)=h\) old nodes outside \(L\), and replacing \(i_*\) with any of them gives an \(l\)-subset with fewer new indices. By induction the values there vanish. Equation (11) makes them evaluations of one linear functional \(\ell_L\); \(h\) of these old nodes are independent, so \(\ell_L=0\), and the value at the new node vanishes as well. This proves the induction.

We have established the exact equality
\[
              \dim\ker\mathcal L=D_h.                             \tag{13}
\]
By (8), this subspace lies in \(\ker W\) for every \(H,C\) whenever the generic corank-one and full-spark hypotheses hold. In particular the nullity of \(W\) is at least \(D_h\) on the generic irreducible determinant hypersurface.

## 4. From generic nullity to exact polynomial divisibility

We detail the algebraic step to distinguish multiplicity from mere vanishing. In the polynomial ring over a field on all \(n^2\) entries of \(M\), the generic determinant is irreducible (for \(n=1\), the single coordinate). Its localization at the prime generated by \(\det M\) is a discrete valuation ring, with \(\det M\) as uniformizer. A square matrix over a DVR whose reduction modulo its maximal ideal has nullity at least \(D\) has determinant of valuation at least \(D\). For example, row and column elimination by invertible operations reduces a unit-pivot block to an identity and leaves a lower remaining square block of order at least \(D\) with every entry in the maximal ideal; factor out the uniformizer from each remaining row. The same assertion holds if the original determinant is identically zero.

Work initially over the rational function field of the independent variables in (5). The generic reduction of \(M\) at its determinant prime has rank \(n-1\) and a kernel vector with every coordinate nonzero; for the latter, one may specialize to the real matrix \(I-\mathbf1\mathbf1^T/n\) and note that the corresponding cofactors are all nonzero, so these minors are nonzero functions on the irreducible hypersurface. Use the full-spark generic \(R\). Then (13) and (8) apply over this residue field, and the DVR argument forces \((\det M)^{D_h}\mid\det W\). Via (4), in the original unrestricted \(A\)-variables with \(\det A_0\) inverted, the same prime is \(\det A\) up to an invertible factor. The original generic determinant \(\det A\) is relatively prime to \(\det A_0\), since it is irreducible and the latter involves only a proper block. Clearing this localization does not change the required valuation, and proves (2) for generic parameters.

We can now remove all generic conditions on \(B\) and establish the universal integral identity stated in Theorem 1. Let \(P\) be the polynomial ring over \(\mathbb Z\) on all independent entries of \(B\) except its border, and on rectangular factorization variables \(U,V\) of sizes \(m\times(m-h),(m-h)\times m\), imposing \(B_0=UV\). If \(m-h=0\), use no variables there and take \(B_0=0\). In the fraction field of \(P\), the border has rank exactly \(m-h\); choosing its pivot and reducing as in Section 2 leaves generic effective \(R\), because the outer-to-border and border-to-outer entries were independent free variables and the invertible transformations on the border do not constrain them. Thus the preceding argument applies over \(\operatorname{Frac}P\). Since \(\det A\) is a primitive polynomial in the independent \(A\)-variables over the UFD \(P\), the divisibility lifts to \(P[A]\) by Gauss's lemma (the quotient has its coefficients in \(P\)). In more elementary terms, fix a monomial ordering for \(A\)-variables under which the leading coefficient of the generic determinant is \(1\) or \(-1\); polynomial long division by this single polynomial to its power introduces no denominators in \(P\), and the remainder already vanishes over the fraction field. This gives the claimed integer polynomial identity.

Over any field, a numerical matrix whose rank is at most \(m-h\) factors as such a product \(UV\) by choosing a basis of its column range and padding with zero columns if necessary. Thus every specialization of \(B\) of the stated rank is covered, even if its effective \(R\) is not full-spark, and (2) holds polynomially for unrestricted \(A\) with that fixed \(B\). The universal identity also applies over any commutative ring with the displayed border factorization; this is a consequence of the integer identity, not of a numerical rank argument over a ring. (The lower divisibility in positive characteristic follows as well under such substitution; sharpness below is proved in characteristic zero.)

For (3), introduce independent rank-factorization variables for both borders and all other independent entries. Specialize the preceding polynomial identity in \(A\) to its own border factorization, and separately derive the identity with the roles exchanged and specialize \(B\). Over the field of rational numbers on these independent variable sets, their polynomial determinants are coprime in the total polynomial ring over \(\mathbb Q\): neither uses any variable of the other, both are nonzero polynomials, and both have no nonconstant common factor. Nonzero follows by completing the rank-deficient borders to an invertible matrix when \(h_A,h_B\le k\le n\). Thus the two required powers divide jointly. The same conclusion over the integer polynomial ring follows from primitivity: each determinant has a monomial with coefficient \(1\) or \(-1\). To verify that assertion after rank factorization, choose the rank \(m-h\) pivot in the lower right block, complete the remaining \(h\) rows and columns by pairing with \(h\) outer rows/columns, and pair the remaining \(n-h\) outer rows and columns diagonally. For each of the pivot rows/columns the specific product of distinct factorization variables \(U_{i,t}V_{t,i}\), with distinct \(t\), occurs from one permutation and one product expansion only. All other selected entries are distinct free variables, so no competing determinant term can produce that monomial. The determinant has content one. This proves (3) as an integer identity and hence by substitution.

## 5. Exact generic sharpness and nullity

For each allowable \(n,k,h,m\) with \(1\le h\le\min(k,m)\), we construct a real specialization with exact exponent \(D_h\). Fix \(u=\mathbf1\in\mathbb R^n\), let \(P_u=uu^T/(u^Tu)\) be the Euclidean orthogonal projection onto its span, and put
\[
           M(t)=I-P_u+tP_u,\qquad A(t)=M(t)\oplus I_m.            \tag{14}
\]
Then \(\det A(t)=t\). Choose the \(B\)-border \(\operatorname{diag}(I_{m-h},0_h)\), decouple its pivot block entirely, and choose the effective (5) to be
\[
                            \begin{pmatrix}I_n&R^T\\ R&0_h\end{pmatrix},
                                                                  \tag{15}
\]
where \(R\) is any real full-spark matrix, e.g. Vandermonde columns with distinct integer parameters. In this case (8) becomes exactly
\[
       (-1)^h W(t)=Q_R^T[(\Lambda^k M(t))\otimes I] Q_R .
                                                                  \tag{16}
\]
Here \(Q_R\) is injective: its coordinate images have distinct first factors \(e_I\), and \(\iota_R e_I\ne0\) for each \(k\)-subset, as some \(h\times h\) subminor on that \(I\) is nonzero. This includes \(k=h\) where the contraction is a nonzero scalar. It follows that (16) is positive definite for \(t>0\), since \(M(t)\) is.

The space \(\Lambda^kV\) splits orthogonally into the part avoiding \(u\) and the part containing \(u\), upon choosing an orthonormal basis with first vector \(u/\|u\|\). Thus
\[
                          \Lambda^k M(t)=E_0+tE_1,
\]
where \(E_0,E_1\) are complementary orthogonal projections. Write (16) as \(K_0+tK_1\) with \(K_i=Q_R^T(E_i\otimes I)Q_R\succeq0\). Its nullspace at \(t=0\) is exactly \(\ker\mathcal L\) from Section 3: vanishing of the quadratic form is equivalent to \((E_0\otimes I)Q_R z=0\), which is the same as exterior multiplication by \(u\) in the first factor being zero. Hence \(\dim\ker K_0=D_h\). Moreover \(K_1\) is strictly positive on this kernel, since \(Q_R\) is injective and \(K_0+K_1=Q_R^TQ_R\succ0\).

In an orthogonal splitting into \(\ker K_0\) and its complement, the latter block of \(K_0+tK_1\) remains invertible at \(t=0\), and the Schur complement on the former is \(t K_{1,00}+O(t^2)\), with \(K_{1,00}\succ0\). Consequently
\[
                   \det(K_0+tK_1)=c\,t^{D_h}+O(t^{D_h+1}),
                   \qquad c>0.                                  \tag{17}
\]
For \(k=n\), \(K_0=0\) and the one-by-one calculation is the same with empty complement. Formula (17) shows that the coefficient of the lowest possible power is nonzero in this actual specialization, so no greater universal power of \(\det A\) can divide \(\det W\). In a generic algebraic sense the fixed-nullity \(B\) parameter space is irreducible by its rank factorization, and the determinant hypersurface for \(A\) is irreducible; the specialization shows the generic residual factor is not zero along it and the generic rank deficiency is not greater than \(D_h\). Together with the lower bound of (13) this proves both exact generic assertions of Theorem 1.

## 6. The nonsingular-border boundary

Finally, if \(B_0\) is invertible there is no universal factor \(\det A\) for \(0\le k<n\). Take \(B=I_{n+m}\). Then (1) is diagonal, since corresponding \(B\)-minor is 1 if \(I=J\) and zero otherwise, and the diagonal entries of \(W\) are the principal bordered minors of \(A\). Choose
\[
              A=(I_n-P_u)\oplus I_m,\qquad u=\mathbf1 .
\]
This matrix is singular, but every principal \(k\times k\) submatrix of \(I_n-P_u\) is positive definite when \(k<n\): it equals \(I_k-\mathbf1_k\mathbf1_k^T/n\), with eigenvalues \(1\) on the orthogonal complement of \(\mathbf1_k\) and \(1-k/n>0\) on that vector. The \(k=0\) empty principal determinant is one. Thus \(\det W>0\) although \(\det A=0\). For \(k=n\), \(W\) is the single product \((\det A)(\det B)\) regardless of borders, and that case is trivially exceptional.

This establishes the sharp nullity threshold for the existence of an extra universal determinant factor, and the exact power in the one-sided arbitrary-\(A\) polynomial setting. It does not give the entire irreducible factorization of \(\det W\), a general formula for the residual quotient, or assert exact simultaneous powers for two singular borders beyond the guaranteed product.

## References and scope

- D. Grinberg, *A double Sylvester determinant*, Ars Math. Contemp. 20 (2021), 255–270; author-updated [arXiv:1901.11109v3](https://arxiv.org/abs/1901.11109v3), April 2026. Actual primary PDF [here](https://amc-journal.eu/index.php/amc/article/download/2248/1747): Theorems 2.1–2.2 and §4, Question 4.3 on arbitrary common border sizes and their appropriate vanishing conditions. The original one-border divisibility is fully credited; the general residual quotient question 4.1 is explicitly outside our full claim.
- D. Grinberg and P. J. Olver, *The n body matrix and its determinant*, SIAM J. Appl. Algebra Geom. 3 (2019), 67–86, DOI 10.1137/18M1175410. Original \(m=1,k=2\) edge-pair determinant motivating the double Sylvester problem.
- Classical Sylvester determinant identity and Schur complement, exterior powers, and ordinary full-spark interpolation. The specific nullity formula arises from the forced symmetry of the punctured tensor evaluations in (11); the first-order sharpness calculation uses a single generic rank defect in \(A\).

Independent audits and scoped current-prior screen completed below.


## Verification record

- Independent combinatorial cold audit (January 2): HARD on exact 24,436-byte mathematical draft. Reconstructed border changes, contraction signs, punctured complement interpolation, annihilator basis and induction, DVR rank valuation, primitive universal integer identities and product powers, real positive Gram specialization and exact transverse exponent. No gap.
- Independent mathematical/prior audit (January 2): HARD on same version. Independently reconstructed each kernel and determinant step, including generic full-spark interpolation and singularity boundary. Fresh raw WRS 14,045/AIRR 5,383 title/abstract records scanned for double Sylvester and related determinant aliases, zero direct matching records; current direct primary Grinberg 1901.11109v3 April 2026 §4.3 confirmed exact question. No matching new multiple-border nullity-dependent exponent found in a focused current search. Existing general single-matrix Sylvester and own n-body-specific factor formula (December 26) are distinct and already treated; neither is claimed here. Scoped GREEN, not exhaustive priority assurance.
- Independent director cold audit: HARD on same 24,436-byte mathematical text, including integer Gauss primitive quotient, two-border coprimality and h=0/k=n boundary. Exact complete repository tree gate has no DoubleSylvester/Grinberg–Sylvester result except the separate n-body-specific December 26 package. The mathematical proof here is unchanged after audits.
- Standalone exact diagnostic `DoubleSylvesterMultipleBorder-SharpNullityExactDiagnostic-20270102.js` (3,030 bytes). Replay in V8 returned PASS: prime 1,000,003, 84 cases covering all 1≤k≤n≤7 and 1≤h≤k, 15,591 raw bordered-minor entries, maximal W order 35, exact forced nullity and nonsingular first derivative on its radical. The diagnostic constructs actual larger shared-border matrices with m=h+1, rather than using the contraction formula to compute W. This is supplementary to the symbolic all-size proof; no formal Lean verification or external peer review is claimed.
