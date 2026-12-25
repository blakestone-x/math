# Low-rank matrix signing is fixed-parameter tractable on all inputs, with bounded forbidden submatrices

Internally reviewed research manuscript, 25 December 2026. Two independent skeptical mathematical audits passed the exact predecessor; see Section 7. No external or machine-formal review claimed.

## Abstract

Low-rank matrix signing asks whether the entries of a nonnegative matrix can be independently assigned signs to obtain a real matrix of rank at most \(r\). Gillis, Saha, Sicilia and Vandaele (2026) proved polynomial time at fixed \(r\), and an algorithm fixed-parameter tractable on generic inputs. We remove the genericity restriction completely. The exact problem is solvable deterministically in \(2^{O(r^4)}mn\) rational arithmetic operations, with polynomial bit complexity for rational inputs and fixed-parameter bit complexity in \(r\) for exact entrywise power factorization with each fixed positive integer exponent and rational data. An algorithm either constructs a signing of rank at most \(r\) or extracts an actual submatrix having at most \(2^{O(r^4)}\) rows and columns that admits no such signing. These bounded obstructions are valid also over exact real input in the arithmetic model.

The main step is to choose row quadratic-lift bases adaptively, rather than enumerate all basis index sets. Every failed choice supplies a bounded-size obstructing submatrix. We use this obstruction to enlarge a signed nonsingular anchor by one row and one column, without searching globally over all possible anchor positions. The two bounded-depth searches give the parameterized complexity.

## 1. Scope and prior

Nicolas Gillis, Subhayan Saha, Stefano Sicilia and Arnaud Vandaele, *On the Complexity of Low-Rank Matrix Signing and Entrywise Power Matrix Factorization*, arXiv:2607.04875v2 (2026), is the precise source. In §2 they prove strong NP-hardness when the target rank is part of the input. Their §3.1, Theorem 3.2 and Algorithm 1, prove polynomial-time solvability at fixed rank using signed skeletons and selection of a spanning set of row outer products. In §3.2.3, Theorem 3.8, the fixed-parameter linear bound is proved for generically generated rank-\(r_\star\) matrices, using generic invertibility of signed submatrices and generic linear independence of outer products. Remark 3 explicitly discusses the expense of enumerating smaller ranks. We retain their skeleton and quadratic-lift framework; the advance is an FPT selection mechanism valid for **every** matrix, including degeneracies, zero entries, unequal dimensions, and non-generic signed anchor patterns. This is not a claim that the source asked a separately numbered genericity-removal conjecture; it is the exact unrestricted strengthening of a stated partial parameterized theorem.

Zixuan He, *Binary entrywise power factorisation at variable rank and at rank two*, WRS-P011238-v1 (20 December 2026), https://worldresearchstate.com/research/papers/WRS-P011238/v/1/, answers the source's explicit binary hard-problem variants (§2.2 variable rank, and §4 approximate rank-two binary). Those results are expressly credited; they do not address unrestricted-exact-input FPT in rank and are not contradicted by it. The source's previous strong NP-hardness with rank as part of the input, exact algorithm at fixed rank, and generic-input FPT are all prior. Our theorem addresses exact fitting only, not approximate fitting in any norm.

## 2. Definitions and main theorem

Let \(M\in\mathbb R_{\ge0}^{m\times n}\) with positive integer dimensions (empty matrices are trivial). A signing of \(M\) is a real matrix \(Y\) with \(|Y_{ij}|=M_{ij}\) for all entries. Define \(\operatorname{sr}(M)=\min\{\operatorname{rank}Y:\ |Y|=M\}\). Fix a nonnegative integer rank bound \(r\); if \(r\ge\min(m,n)\) every signing is feasible. Zero input and \(r=0\) are handled separately.

**Theorem 1.** There is a deterministic algorithm that decides \(\operatorname{sr}(M)\le r\) and constructs an attaining signing when one exists (within rank bound \(r\)), using \(2^{O(r^4)}mn\) arithmetic operations and exact comparisons on an ordered field containing the entries of \(M\). On failure it constructs row and column index sets \(R,S\), each of size at most \(2^{O(r^4)}\), with \(\operatorname{sr}(M[R,S])>r\). In particular the property \(\operatorname{sr}(M)\le r\) is characterized by the absence of forbidden submatrices of bounded dimensions depending only on \(r\).

For rational \(M\) of binary input length \(L\), the algorithm uses \(2^{O(r^4)}\operatorname{poly}(L)\) bit operations (a bound \(2^{\operatorname{poly}(r)}\operatorname{poly}(L)\) would already suffice; the explicit dependence follows with rational Gaussian elimination as detailed below). No genericity, rank promise, numerical perturbation, or randomized step is required. For fixed positive integer \(p\) and rational \(X\ge0\), deciding whether \(X=|Y|^{\circ p}\) for a real \(Y\) of rank at most \(r\) is also deterministic FPT in \(r\), with the same arithmetic bound if positive \(p\)-th roots and exact arithmetic are available as operations. The accompanying bit-complexity proof gives \(2^{\operatorname{poly}(r)}\operatorname{poly}(L)\) for each fixed \(p\), accounting for root extraction and exact zero tests without assuming rational roots.

Here "constructs an attaining signing" means a feasible signing at the requested rank bound, not necessarily of minimum rank. Running the procedure for bounds \(0,1,\ldots,r\) returns a minimum-rank signing when its rank is at most \(r\), within the same parameterized asymptotic bound.

The algorithm is based on the following two lemmas. Their obstruction clauses are essential.

## 3. A fixed signed anchor: adaptive row bases

Let \(k\ge1\). A signed anchor consists of ordered sets \(I=(i_1,\ldots,i_k)\), \(J=(j_1,\ldots,j_k)\) and a nonsingular real matrix \(C\in\mathbb R^{k\times k}\) with \(|C|=M[I,J]\). We seek signings satisfying \(Y[I,J]=C\) and \(\operatorname{rank}Y=k\). Let a row vector \(w_i\in\mathbb R^{1\times k}\) stand for \(Y[i,J]\), and a column vector \(h_j\in\mathbb R^{k\times1}\) stand for \(C^{-1}Y[I,j]\). The candidates are finite sets
\[
 W_i=\{(\eta_\ell M_{i j_\ell})_{\ell=1}^k:\eta_\ell\in\{-1,1\}\},
 \quad H_j=\{C^{-1}(\eta_\ell M_{i_\ell j})_{\ell=1}^k:\eta_\ell\in\{-1,1\}\}.
\]
For anchor rows \(i=i_a\), restrict \(W_i\) to the singleton \(\{C[a,:]\}\); for anchor columns \(j=j_b\), restrict \(H_j\) to \(\{e_b\}\). Duplicate candidates caused by zero entries may be kept or discarded. Each set is nonempty with size at most \(2^k\). For a completion the exact conditions are
\[
 (w_i h_j)^2=M_{ij}^2\quad \hbox{for all }i,j.
 \tag{1}
\]
Any solution to (1) forms the signing \(Y_{ij}=w_i h_j\), which has rank at most \(k\) and the given nonsingular anchor, hence rank exactly \(k\). Conversely the skeleton identity from the source holds for every rank-\(k\) completion, giving (1). The square is used only because the entries are real and the targets nonnegative.

Let \(D_k=k(k+1)/2\) be the dimension of real symmetric \(k\times k\) matrices, and \(L(w)=w^\top w\) the quadratic lift. Since
\[
 (wh)^2=h^\top L(w)h,
 \tag{2}
\]
linear dependence among lifted rows is exactly useful. In particular if \(L(w)=\sum_{a\in P} \alpha_a L(w_a)\), the required value for every column is \(\sum_{a\in P}\alpha_a M_{aj}^2\) whenever that column already satisfies the selected rows \(P\). This is a **known input value identity**, not a test depending on which surviving column candidates are chosen.

A partial assignment state consists of a set \(P\) of selected row indices containing \(I\), particular \(w_a\in W_a\) for \(a\in P\), and their quadratic lifts. The selected lifts are linearly independent. At initialization select exactly the anchor rows. Their row vectors are a basis of \(\mathbb R^k\) because \(C\) is invertible, hence their outer products are independent: if a linear combination vanishes, congruence by \(C^{-1}\) transforms it into the corresponding diagonal matrix equal to zero. Thus the initialization satisfies the invariant.

At a state:

1. For every column \(j\), filter \(H_j\) to those \(h\) obeying all selected rows:
\[
 H_j(P)=\{h\in H_j:(w_a h)^2=M_{aj}^2,\ a\in P\}.
\]
If a column has no surviving candidate, return a failure certificate consisting of the selected rows and that column together with all anchor columns.

2. For each unselected row \(i\), call a candidate \(w\in W_i\) **settled** if \(L(w)\) lies in the span of selected lifts and, writing its unique coefficient vector \(\alpha\) in that span basis,
\[
 \sum_{a\in P}\alpha_a M_{aj}^2=M_{ij}^2
 \quad (j=1,\ldots,n).
 \tag{3}
\]
These checks are exact linear algebra and arithmetic. A settled candidate satisfies (1) simultaneously with every surviving candidate in every column, by (2).

3. If each unselected row has a settled candidate, return a solution: take one settled candidate per such row and any \(h_j\in H_j(P)\) per column. Equations (1) hold by separate checking of selected and settled rows. No global compatibility between independently chosen columns remains.

4. Otherwise choose one unselected row \(i\) having no settled candidate. A rank-\(k\) completion extending the chosen row assignments **must** use a candidate whose lift is outside the current span: every candidate inside the span fails (3) at some column, independently of the column choices. Branch over all candidates \(w\in W_i\) whose lifts are outside the span, adding row \(i\) with that candidate to \(P\). If any branch succeeds, return its solution. Every branch preserves independence of selected lifts. If none succeeds, return failure along with the finite witness described below. If no candidate has a lift outside the span, there are zero branches and the state is immediately infeasible.

The number of additional assigned rows on any branch is at most \(D_k-k\). Branching factor is at most \(2^k\), so the tree size is at most \(1+2^k+\cdots+(2^k)^{D_k-k}=2^{O(k^3)}\). At each state, constructing filtered candidate sets, checking span, and checking (3) costs \(2^{O(k)}\operatorname{poly}(k)mn\) arithmetic operations, even using straightforward Gaussian elimination. The anchor rows/columns' candidate sets are fixed across states, so restrictions on other rows/columns never change those domains. Proof of correctness is by induction on the remaining span dimension: steps 1 and 3 are immediate, and step 4 exhausts all possibilities for the one row that no solution can settle in the current span.

### Bounded infeasibility witnesses, including failed internal nodes

The precise witness is a pair \(R,S\) of index sets containing all selected rows \(P\) and the anchor columns \(J\) (hence containing the anchor). Its property is that the restricted submatrix \(M[R,S]\) has **no rank-\(k\) completion with this anchor and these selected row values on the anchor columns**. We construct it inductively for every failed state.

For a step-1 failure, take \(R=P\), \(S=J\cup\{j\}\) for a column with empty \(H_j(P)\). This is already infeasible. For a step-4 failure at row \(i\), retain \(i\) and the selected rows. For every candidate \(w\in W_i\) whose lift is in the span, choose one actual column \(j(w)\) at which (3) fails; such a column exists by the definition of a forced row. Retain these at most \(2^k\) columns, and all anchor columns. Also take the union of all failed child witnesses for the outside-span candidates. This is a finite set of row and column indices drawn from the original matrix. To prove it obstructs the current state, suppose there is a rank-\(k\) completion of the restricted submatrix respecting the selected row values and anchor. By the skeleton identity it determines a candidate \(w\) for row \(i\) using its anchor columns (all retained). If the lift is in the span, the retained mismatch column contradicts (2) or (3). Otherwise it is one of the branched candidates and the restricted signing on that child's witness would be a forbidden completion of that child respecting its selected assignments. Contradiction.

Each state introduces at most \(k+1+D_k+2^k\) new indices before unions. Therefore both witness dimensions are at most \(2^{O(k^3)}\). This bound needs no sparsity or generic assumptions; it also covers an empty outside-span branch set. Exact values of selected anchor and row entries are kept with the search state only, not changed in the submatrix. Restricting to a witness cannot introduce new choices at these anchor entries.

**Lemma 1.** Given an invertible signed \(k\times k\) anchor, either a rank-\(k\) completion can be constructed, or an obstructing submatrix of at most \(2^{O(k^3)}\) rows and columns containing that anchor certifies that no such completion exists on the submatrix. Time \(2^{O(k^3)}mn\) exact arithmetic operations.

## 4. Finding anchors without enumerating all positions

Now consider a nonsingular signed \(k\times k\) anchor \(C\) with \(1\le k\le r\); our subproblem is whether some signing of the full data of rank at most \(r\) respects it. Use Lemma 1.

If it produces a rank-\(k\) completion, the subproblem is solved positively. Otherwise let \(R,S\) be its bounded obstruction. If \(k=r\), the subproblem is infeasible; the same witness certifies it because any signing matching the nonsingular anchor has rank at least \(k\).

For \(k<r\), suppose hypothetically a signing \(Y\) of rank at most \(r\) respects this anchor. Its restriction \(Y[R,S]\) must have rank strictly greater than \(k\), since equality would contradict Lemma 1's obstruction and rank below \(k\) is impossible. Arrange anchor rows and columns first, then write that restriction in blocks
\[
 \begin{pmatrix} C&B\\ D&E\end{pmatrix}.
\]
The rank is \(k+\operatorname{rank}(E-DC^{-1}B)\) by invertible block elimination. Thus some Schur complement entry with row \(i\in R\setminus I\), column \(j\in S\setminus J\), is nonzero. Exactly this means the \((k+1)\times(k+1)\) enlarged anchor with added row \(i\) and column \(j\) is nonsingular, because its determinant is \(\det(C)\) times that entry.

Our deterministic search therefore ranges only over those pairs of indices inside \(R,S\), and over the signs of the \(2k+1\) new entries of each enlarged anchor (the new row on old columns, new column on old rows, and intersection). There are at most \(2^{O(k^3)}\) possibilities including sign choices; only nonsingular anchors are retained. Recurse from each. Every true signing respecting \(C\) induces at least one of the enlarged anchors in this branch set, and every true return from a recursive branch respects \(C\). Hence the search is sound and complete. At depth \(r\), no further extension is needed and Lemma 1 gives an exact answer.

As before a failed full subproblem can return a bounded obstruction: take the union of the Lemma 1 witness and every failed enlarged-anchor child witness. Suppose a signing of rank at most \(r\) on this union respects the original anchor. The Lemma 1 submatrix forces rank greater than \(k\) on that submatrix, so the Schur-complement argument yields an enlarged anchor in the enumerated branch list. Restricting to its retained child witness contradicts that child's failure certificate. This induction is valid even if there are no enlarged-anchor branches; in that case no hypothetical signing can induce one.

Initialize for a nonzero input and \(r\ge1\) with any nonzero entry, chosen deterministically. Its positive sign alone loses no generality since the sign of an entire row can be flipped without changing absolute values or rank. One may instead try both signs and union their witnesses if desired. If no signing exists that respects this positive initial anchor on the final submatrix, then no signing at all of rank at most \(r\) exists on that submatrix: any signing would have the entry nonzero and could have its row flipped to the prescribed sign. For \(r=0\), return the one nonzero entry as a forbidden submatrix; if \(M=0\) return the zero signing. This settles all boundary cases.

The total number of outer recursion nodes is at most
\[
 1+\sum_{\ell=1}^{r}\prod_{k=1}^{\ell}2^{O(k^3)}
   =2^{O(r^4)}.
\]
At each node the Lemma 1 calculation costs \(2^{O(k^3)}mn\), and the enlarged-anchor enumeration and nonsingularity tests are also bounded by \(2^{O(k^3)}\operatorname{poly}(k)\) arithmetic operations. The product/sum is \(2^{O(r^4)}mn\). The union of retained witnesses has both dimensions bounded by the sum of the sizes over visited nodes, hence \(2^{O(r^4)}\). No factor of the form \(m^r,n^r\) or \((mn)^{r^2}\) appears. This proves the arithmetic version of Theorem 1 including the obstruction and construction.

## 5. Exact bit complexity

For rational input, every candidate row is a vector of signed input values; each candidate column uses a linear solve with the original signed \(k\times k\) anchor. The selected outer-product span consists of at most \(D_k\) rational vectors, each formed by multiplying pairs of signed input entries. The linear dependence coefficients are obtained by solving rational systems of size at most \(D_k\) (choose an independent minor, or use standard exact Gaussian elimination). All right-hand sides and entries have polynomial bit length in \(k\) and the input bit length. For example, clearing denominators in each row and using determinant bounds or fraction-free elimination gives bit lengths polynomial in \(k,L\) for every such solve. Computing (3) uses at most \(D_k\) rational products and additions. Candidate columns, signs and anchors are always derived anew from original input entries, not iterated from an earlier solved system; hence there is no accumulated blowup with the number of search nodes. Nonsingularity tests are determinants of order at most \(r\) with signed original input entries. Storing indices and combining witnesses likewise takes fixed-parameter polynomial time. The final matrix entry \(w_i h_j\) has polynomial bit length in \(r,L\) and gives exactly \(M_{ij}\) or \(-M_{ij}\). This establishes the stated \(2^{O(r^4)}\operatorname{poly}(L)\) rational bit bound.

For the corresponding exact entrywise power factorization problem, fix the integer \(p\ge1\) and rational nonnegative data \(X\). Set \(M_{ij}=X_{ij}^{1/p}\), the nonnegative real root; \(|Y|^{\circ p}=X\) if and only if \(|Y|=M\). The roots need not be rational. The above arithmetic algorithm uses only local tests involving a number of entries bounded by a function of \(r\), uniformly in \(m,n\). We give explicit exact arithmetic justification:

* An anchor determinant uses at most \((r+1)^2\) roots. For a fixed row's candidate all coordinates involve at most \(r\) roots. For a fixed column candidate, its computation additionally involves at most \(r\) roots and the anchor. A basis of at most \(D_r\) selected row lifts uses at most \(r D_r\) roots, so even a lift-span linear solve involves only \(O(r^3+r^2)\) roots. A single measurement or (3) check adds at most a further \(D_r+r+1\) input roots. No test accumulates all entries of the matrix, because each full scan applies the individual checks separately.
* Every exact equality comparison or determinant/linear solve can be implemented using a bounded number of rational operations in those roots. To avoid any assumption on divisions or iterative simplification, represent each tested quantity by a ratio of integer polynomials in a bounded list of roots and rational coefficients, using determinant identities or ordinary elimination with denominators already tested nonzero. Polynomial degree and number of arithmetic steps in an individual scalar test are bounded solely by a function of \(r\); coefficient bit size is \(f(r)\operatorname{poly}(L)\), since rational inputs have binary length at most \(L\). For a zero test only the numerator matters. Coefficient expansions may be very expensive in \(r\) but remain fixed-parameter.
* Here is a direct separation bound for that numerator without requiring a factoring algorithm. For each nonzero input root \(u=(a/b)^{1/p}\) with positive integers \(a,b\), the number \(b u\) is an algebraic integer since \((bu)^p=a b^{p-1}\). After substituting \(u=(bu)/b\) and clearing positive integer denominators of coefficients, the numerator becomes an algebraic integer \(\xi\) in a number field of degree at most \(p^t\), where \(t\) is the bounded number of roots in the local test. Every conjugate of a root has modulus \(u\), and every conjugate of \(bu\) has modulus at most \(2^{O(L)}\). Thus all conjugates of \(\xi\) have absolute values at most \(2^{f(r,p)\operatorname{poly}(L)}\) by the polynomial degree and coefficient bounds. If \(\xi\ne0\), its field norm is a nonzero integer, so
\[
 |\xi|\ge2^{-f(r,p)\operatorname{poly}(L)}
\]
after enlarging the function to include the field degree. The bound can be calculated conservatively from the degrees, coefficient heights, and \(t\). The same conclusion holds for zero input roots simply by setting them to zero.
* Compute the positive roots to enough dyadic precision by bisection of the monotone polynomial \(b u^p-a\), and evaluate the cleared polynomial with rational interval error below one-quarter of the explicit positive separation bound. This is possible with \(f(r,p)\operatorname{poly}(L)\) bit operations: a polynomial over a bounded box has an explicit derivative/error bound from its coefficients and degrees; the number of arithmetic operations and precision bits are bounded accordingly. The enclosure either lies within half the separation radius of zero (certifying exact zero) or excludes zero (certifying nonzero, and sign if needed). Thus all span/rank/equality tests are exact despite arbitrary rational radicands. Positive-root bisection needs only integer operations on dyadics and the fixed \(p\); no independent-root or irreducibility assumption is necessary.

Consequently the exact EPMF decision problem is FPT in \(r\) for every fixed positive integer \(p\) in the rational input model. The signing can be returned succinctly as a sign matrix together with the defining positive radicals; no expression for a noncomputable real exponent is claimed. The construction is also valid for already supplied exact real nonnegative input in an arithmetic model that supports field operations and comparisons.

## 6. Consequences and reproducibility

For each fixed \(r\), since the property is hereditary under row/column deletion, Theorem 1 proves a bounded-size local obstruction characterization. This says every NO instance contains an actual NO submatrix of uniformly bounded row and column count, not merely an auxiliary certificate with guessed signs. For binary input this implies finitely many forbidden binary matrices at that rank (up to row and column permutations), and the same statement holds for any fixed finite alphabet. For unbounded rational/real alphabets the number of distinct numerical submatrices need not be finite, so the claim is bounded dimensions, not finitely many numerical patterns. The bound is large and not claimed sharp. This obstruction theorem is a distinct constructive conclusion of the proof, not an implication of arbitrary FPT decision alone.

An exact BigInt rational regression checker accompanies this candidate: Gillis-Saha-Sicilia-Vandaele-LRMS-All-Matrices-FPT-Adaptive-Anchor-Exact-Checker-v2-20261225.js, 5,417 ASCII bytes, SHA-256 ebd1a90f98da1ccd2fffc39722763e6246646509620c045506f54c0d0514ecd7. It implements the adaptive quadratic-lift search and recursive anchor enlargement, returning either a signed factor product or a witness. It compares decisions to brute-force signings with exact rational rank for all 512 binary \(3\times3\) matrices at every rank bound, 250 seeded rational rectangular cases of dimensions 2–3 by 2–4 at every rank bound, and 45 seeded \(4\times4\) nonnegative small-integer cases at rank bounds 1–3. Every returned YES is checked for exact entrywise magnitudes and rank; every returned NO witness is independently brute-forced to verify that it actually has no allowed signing. The run gave 3,017 tests, 5,466 anchor nodes, 10,190 inner nodes and 4,596 empty-column obstruction leaves, all PASS. The checker is a regression, not a substitute for the bounded obstruction and completeness proofs.

## 7. Priority

Direct WRS exact source 2607.04875 returned WRS-P011238-v1 only, which answers the two binary hardness questions with variable rank and approximate rank two, not general exact FPT. Direct WRS query "low rank matrix signing fixed parameter" returned no matches (catalog around 12,447 papers). Internal GitHub exact source ID returned zero. Conventional indexed screening "low rank matrix signing fixed parameter tractable all matrices non generic" and "square root rank parameterized complexity fixed parameter signing algorithm rank all matrices" found the original generic FPT, its implementation and related rank-approximation/matrix rigidity results, not this all-input adaptive obstruction theorem. Indexed Hexagon and EvidencePress phrase searches found no matching record. Direct EvidencePress release-catalog inspection (454 visible releases) showed no title or summary matches for matrix signing, entrywise power, Gillis, or low-rank signing. A direct Hexagon catalog check returned Site Unavailable, HTTP 403; this is an explicit access limitation, not a successful direct negative query. No attempt was made to bypass this denial. The original source's signed-skeleton and lift-span ideas are expressly credited. Priority remains provisional. Two separate cold mathematical audits passed the exact predecessor (25,367 UTF-8 bytes, SHA-256 6364882db09d3bc6e4496c1d762f380d47fcb8e471057abb925edff3001f6fc3): Recovery4 audit, Gillis-Saha-Sicilia-Vandaele-LRMS-Recovery4-Cold-Audit-20261225.md, 8,490 bytes, SHA-256 1604baa465a752f78ab958fdec7e1bdc71b7db60eced35dcc4b29273da511e7e; Director audit, Gillis-Saha-Sicilia-Vandaele-LRMS-Director-Independent-Cold-Audit-20261225.md, 2,577 bytes, SHA-256 c3639f73f2bf8ad494512d46a5eca6c26381731eae323e59ae9cd5470cb84e03. The exact mathematical statement, proof, constructions and checker reference are unchanged in this revision; only audit status and supplementary priority access records changed. No external expert or Lean verification is claimed.

**End of manuscript.**