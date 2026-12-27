# Exact-order semimonotone matrices: the Z-matrix conjecture and the two general-order questions

Candidate source-specific theorem packet, requiring independent review. The affirmative part for Z∩E0₂ is explicitly prior-derived from the authors' own theorem, not a new inversion theorem.

## 1. Source and current priority

Bharat Pratap Chauhan and Dipti Dubey, On semimonotone matrices of exact order two, arXiv:2603.00639, published Linear and Multilinear Algebra 74(5) (2026), DOI10.1080/03081087.2026.2636706. Direct primary https://arxiv.org/pdf/2603.00639 (Definition3.1 p2–3, Theorem3.9 p6–7, Conjectures3.11 and3.12 p7, Remark4.1 p8, Proposition4.4 p8–9). Conjecture3.11 asks if the leading principal block of A^{-1} in their Schur representation is Z and whether A has exactly one negative eigenvalue when A∈Z∩E0₂. Conjecture3.12 extends determinant/inverse statement to unrestricted A∈E0₂. Remark4.1 asks, for n≥3 and 1≤k<n: (i) whether each row and column of A∈E0_k or E_k has at least k negative entries, (ii) whether every E0_k matrix has negative determinant and is invertible with Z inverse. We establish all of 3.11 and both questions in Remark4.1 (negative for (ii), in fact for every k≥3). We do not establish 3.12 for unrestricted non-Z E0₂.

Current exact public repo source ID query zero, LTS exact issue/PR zero. Current conventional and indexed specialty exact searches found source and MathDB open entry for Conj3.12 https://mathdb.com/p/373375/the-determinant-and-inverse-conjecture-for-e0-2-matrices, not a competing proof. Full priority coverage not certified. For Conj3.11, note first clause is already a direct logical consequence of their proof; second is a Descartes consequence of their theorem. These are prior-derived clarifications, not new inverse properties claimed first discovered here. Similarly row/column theorem extends their k=2 Proposition3.8 by an elementary full-support witness and deletion argument, consistent with their cited almost-semimonotone negative-entry theorem. Elementary construction for all k≥3 is separately a literal counterexample to the stated general question; priority provisional.

## 2. Definitions

A real matrix A is semimonotone (E0) if for each nonzero x≥0 there exists i in its support with (Ax)_i≥0; strictly semimonotone (E) uses >0. For E0_k / E_k exactly order k, all principal submatrices of dimension n−k are E0 / E but no larger principal matrix has that property. Both semimonotonicity properties are inherited by principal submatrices, by extending a smaller x by zeros. So every (n−k+1)-principal submatrix is almost (strictly) semimonotone, namely fails the property but all proper principal submatrices have it. A Z-matrix has nonpositive off-diagonal entries. Source cited Theorem2.3 states every almost (strictly) semimonotone matrix has a negative entry in each row and column, and Theorem2.2 states almost semimonotone matrices have inverse≤0. These known theorems are credited. The printed almost-semimonotone and almost-strict witness signs should not be used to infer failure: below we work directly from the source E0/E definitions and exact-order principal-submatrix condition.

## 3. Conjecture3.11 affirmative for the full stated Z class (prior-derived)

Let A∈Z∩E0₂, n≥3. Source Theorem3.9 already establishes:
- each principal minor of order ≤n−2 nonnegative,
- each principal minor of order n−1 strictly negative,
- det A<0, hence invertibility,
- positive diagonal of B=A^{-1}.

In the proof of Theorem3.9(d), choose α=[n] minus singleton {j}; since A_{αα} almost semimonotone, C=A_{αα}^{−1}≤0. Let b=A_{αj}≤0, c^T=A_{jα}≤0, d=A_{jj}≥0. Schur complement σ=d−c^T Cb>0 by Theorem3.9 and Remark3.10. The off-diagonal blocks of the inverse are
B_{αj}=−C b/σ, B_{jα}=−c^T C/σ.
Both nonpositive because each factor before leading minus has nonnegative product. This is exactly the source's computation. Crucial observation: j was arbitrary by permutation similarity (or by Remark3.10). Given any i≠j, choose that j as omitted singleton, obtaining B_{ij}≤0. Hence entire B is Z. In particular any proposed principal leading block in Conjecture3.11 is Z, even though the source writes it separately as C+Cb σ^{−1}c^TC. No new sign estimate on the sum is needed.

To count negative real eigenvalues with algebraic multiplicity, consider
P(t)=det(tI+A)=t^n+e_1 t^{n−1}+...+e_{n−1}t+e_n,
where e_r is the sum of all principal minors of order r (standard characteristic-coefficient identity). By Theorem3.9, e_1,...,e_{n−2}≥0, e_{n−1}<0, e_n<0. The descending sequence of nonzero coefficients has exactly one sign change (ignore zeros). Descartes' rule of signs therefore gives exactly one positive real zero of P counted with multiplicity; existence also follows P(0)<0 and P(t)→+∞. Positive real roots t correspond exactly to negative real eigenvalues −t of A, preserving algebraic multiplicity. Thus A has exactly one negative real eigenvalue, simple. No assertion that remaining complex eigenvalues have positive real part. This proves all clauses of Conjecture3.11 under its literal negative-real-eigenvalue reading.

## 4. Every exact order k has at least k negatives in each row and column

Suppose A∈E0_k (respectively E_k), 1≤k<n. If row i had at most k−1 negative entries, they must lie off-diagonal (singletons are principal submatrices of semimonotone n−k blocks, so A_{ii}≥0 respectively >0). Choose a set R of k−1 distinct indices excluding i that includes every negative-entry column of row i. This is possible since k−1≤n−2. Retain the complementary n−k+1 principal matrix. Call this retained matrix B. It fails E0 (respectively E) while all proper principal submatrices satisfy E0 (respectively E). Failure supplies nonzero x≥0 with (Bx)_j<0 (respectively ≤0) on its support. In fact x>0: otherwise restriction to its proper support contradicts the appropriate property of the proper principal submatrix. A nonnegative row makes its supported product ≥0 in E0; in E the diagonal is strictly positive and x_i>0, making the product >0. Both contradict failure, so all rows have a negative entry. To handle columns, suppose B has a nonnegative column j. Removing row and column j and restricting x to y gives nonzero y>0 with B' y=(Bx)_{-j}−B_{-j,j}x_j<0 (respectively ≤0), contradicting B'∈E0 (respectively E). B' is nonempty since n−k+1≥2. Now for a column of A with at most k−1 negative entries, delete k−1 indices other than its diagonal index containing all negative rows, so the retained B has a nonnegative column, impossible. Thus every row and column has at least k negative entries. This proves first Remark4.1 question for both classes, all k, without relying on the printed almost-class witness signs. It is a direct extension of the k=2 argument in source Proposition3.8, fully attributed.

## 5. Counterexamples to determinant and inverse-Z claims in Remark4.1 for every k≥3

Fix n=k+1≥4, partition indices into two nonempty groups of sizes a=2 and b=n−2≥2. Define real symmetric A with diagonal zero, all offdiagonal entries within each group equal to −M, and all cross-group entries equal to −1. Take M=3. Singletons [0] are semimonotone. Any principal matrix on at least two indices is not semimonotone: take x supported on any two retained distinct indices with both coordinates 1, and both supported components of Ax equal their strictly negative connecting entry. Thus A∈E0_{n−1}=E0_k exactly.

The subspace of vectors summing to zero on each group has dimension n−2 and A acts on it as M I. On the two-dimensional group-constant subspace, with values per vertex as coordinates, A acts as
H=[[-M(a−1), −b], [−a, −M(b−1)]].
Its determinant Δ=M²(a−1)(b−1)−ab=9(b−1)−2b=7b−9>0, and trace strictly negative. The eigenvalues of this H are real because the original A is symmetric (equivalently conjugate via sqrt group sizes), hence both negative. Therefore det A=M^{n−2} Δ>0.

The inverse exists; H^{-1}_{12}= b/Δ>0, H^{-1}_{21}=a/Δ>0. For an individual standard basis vector in group R, its projection to group-constant subspace has group-R value 1/b, group-L value0. The remaining within-group zero-sum component stays in group R under A^{-1}, so all inverse entries from L to this coordinate equal H^{-1}_{12}/b=1/Δ>0. Similarly every opposite-direction cross entry positive. Hence A^{-1} is not Z. This disproves both determinant sign and inverse-Z conclusions in Remark4.1 for each k≥3, even within symmetric Z input. At n=4,k=3 the explicit matrix has eigenvalues 3,3,−5,−1 and determinant45, with each cross inverse entry1/5.

The same construction can be made strictly semimonotone exact order E_k, although the determinant question specifically concerns E0_k: replace zero diagonal by ε∈(0,1), preserving failure on any chosen pair since diagonal plus cross ≤ε−1<0, and by continuity of determinant/inverse retaining strict signs for sufficiently small ε. No need this strengthening for the question.

## 6. Exact limitations

The source's separate Conjecture3.12 for general non-Z E0₂ is not disproved by §5 (there k≥3) or established by §3 (that requires Z input). No claim full classification. The prior-derived Z case, negative-entry consequence, and general-order counterexample are logically precise separate answers within one source program. No external acceptance, formal verification or public edits.