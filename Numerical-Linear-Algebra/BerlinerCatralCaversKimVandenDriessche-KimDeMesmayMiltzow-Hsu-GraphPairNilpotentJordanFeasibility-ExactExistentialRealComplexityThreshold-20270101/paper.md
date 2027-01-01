# From arbitrary spectra to hard Jordan forms: an exact complexity threshold for graph-pair nilpotent companions

## Abstract

The graph-pair inverse eigenvalue problem of Berliner, Catral, Cavers, Kim and van den Driessche (2024) has an affirmative arbitrary-spectrum solution [1–3]. We show that prescribing geometric multiplicities or Jordan form is nevertheless computationally difficult, even with only the eigenvalue zero. For \(G=K_{r,b}\), let H consist of an arbitrary \(b\)-vertex graph \(\mathcal H\) without isolated vertices and r isolated vertices corresponding to the small bipartition class. With \(b\ge r\), the existence of a nilpotent real symmetric graph-pair companion with geometric multiplicity at least \(n-r\) is equivalent to the real positive semidefinite minimum rank of \(\mathcal H\) being at most r. Exactly the same equivalence holds for the prescribed nilpotent Jordan type \(4^r2^{n-2r}\). For each fixed r=1 or 2 both decision problems are polynomial-time solvable, whereas for every fixed r≥3 both are complete for the existential theory of the reals. In particular hardness already holds with exactly three length-four Jordan chains and every other chain of length two, on \(G=K_{3,b}\). The reduction transfers exact rank-three projective incidence hardness into the constant matrix of a nilpotent companion. The classical real PSD polynomial factorization results are credited; we also give an elementary nilpotent specialization proving all Jordan lengths are doubled from those of a unique nilpotent linear factor, which explains the even-block phenomenon.

## 1. Precise problems and theorem

Let \(\mathcal S(G)\) denote the class of real symmetric matrices with exact off-diagonal pattern G: for i≠j the entry is nonzero if and only if ij is an edge. There are no restrictions on diagonals. A real symmetric graph-pair companion is
\[
 C(A,B)=\begin{pmatrix}A&B\\I&0\end{pmatrix},
 \qquad A\in\mathcal S(G),\quad B\in\mathcal S(H).
                                                               \tag{1}
\]
Its characteristic polynomial equals \(\det(z^2I-zA-B)\), called the pencil determinant. The proof [3] of the graph-pair conjecture from [1,2] implies that **every** pair G,H admits the all-zero spectrum, and if the union is connected it also admits a cyclic realization (one Jordan block of size 2n in this nilpotent case). The question considered here is not whether the eigenvalues can be realized, but whether additional prescribed block multiplicities can occur.

Fix positive integers \(r,b\) with \(b\ge r\) and \(b\ge2\). On n=b+r vertices, take \(G=K_{r,b}\) with bipartition \(L\sqcup V\), \(|L|=r, |V|=b\). Choose a graph \(\mathcal H\) on V with no isolated vertices, and let H have graph \(\mathcal H\) on V and r isolated vertices on L. We write \(\operatorname{mr}_+(\mathcal H)\) for the minimum rank of a real positive semidefinite (PSD) matrix with exact off-diagonal pattern \(\mathcal H\). For this no-isolate class all PSD matrices of this pattern have strictly positive diagonals, so this parameter equals the minimum dimension of a nonzero-vector faithful real Gram representation: assign a nonzero vector \(v_i\) for every vertex i, with \(v_i^Tv_j\ne0\) exactly on edges of \(\mathcal H\), for distinct vertices.

This definition follows the conventional minimum semidefinite rank problem [4]; no unit norms need be prescribed, but vectors can be normalized without changing any zero/nonzero inner product. Orthogonality-edge conventions used in some papers are complementary: there an edge requires a zero dot product. We specify our convention explicitly.

Consider two decision problems for this graph-pair family:

* **Geometric multiplicity:** do some A,B of the stated patterns yield a nilpotent C(A,B) with \(\dim\ker C\ge n-r\)?
* **Jordan type:** do some A,B yield a nilpotent C(A,B) whose Jordan form contains exactly r blocks of size four and n−2r blocks of size two, denoted \(4^r2^{n-2r}\)?

These problems concern unsigned patterns; we do not impose arbitrary independent signs in the Jordan realization. Both patterns in (1) are exact, not containment conditions.

**Theorem 1 (exact transfer).** For every such r,b,\(\mathcal H\), the following are equivalent:
\[
\begin{array}{ll}
 \text{(i)}&\operatorname{mr}_+(\mathcal H)\le r;\\
 \text{(ii)}& \exists A,B:\ C(A,B)\text{ nilpotent and }\dim\ker C\ge n-r;\\
 \text{(iii)}&\exists A,B:\ C(A,B)\text{ has nilpotent Jordan type }4^r2^{n-2r}.
\end{array}                                                     \tag{2}
\]
If (i) holds, the maximum possible geometric multiplicity among nilpotent realizations of the graph pair is exactly \(n-\operatorname{mr}_+(\mathcal H)\). The equivalence also realizes this maximum with a square-zero linear factor, with \(s=\operatorname{mr}_+(\mathcal H)\) length-four blocks and n−2s length-two blocks.

**Theorem 2 (sharp complexity threshold).** For each fixed r≥1, take the explicit graph \(\mathcal H\) without isolated vertices on \(b\ge\max(2,r)\) vertices as input. Both decision problems above are in P for r=1 and r=2 and are \(\exists\mathbb R\)-complete under polynomial-time many-one reductions for every r≥3. For r=3 hardness already occurs when \(\mathcal H\) is the complement of the point–line incidence graph of a simple rank-three matroid; it has two cliques (points and lines), with cross edges exactly the nonincidences.

Here \(\exists\mathbb R\) is the ordinary discrete complexity class of decision problems polynomial-time many-one reducible to feasibility of polynomial equations and strict inequalities with integer/rational coefficients over real variables. This is not a promise of a polynomial-time exact real-root algorithm, and completeness does not assert unconditionally that P is smaller than \(\exists\mathbb R\).

We first prove the graph-pair equivalence by elementary matrix algebra, then give the rank-three source transfer, complexity membership, and sharp low-rank cases. Finally we give a self-contained structural explanation of doubled nilpotent Jordan sizes, explicitly relating it to known PSD polynomial factorization.

## 2. Nilpotent companions and positive semidefinite Gram matrices

For any real A,B in (1) with C nilpotent, its pencil
\[
                    Q(z)=z^2I-zA-B
\]
satisfies \(\det Q(z)=z^{2n}\). One way to see the companion determinant identity is the Schur complement of the lower-right zI block of \(zI-C\) for z≠0, followed by the polynomial identity for all z.

For real z≠0, Q(z) is SPD. Indeed it is SPD for sufficiently large positive or negative z since its leading term is \(z^2I\); it cannot have a zero eigenvalue on either half-line, so its symmetric inertia remains positive definite throughout. Taking the limit z→0 gives
\[
                               -B\succeq0.                 \tag{3}
\]
This elementary observation does not require a spectral factorization theorem.

The eigenspace at zero is
\[
                     \ker C=\{(0,y):By=0\},
               \quad\dim\ker C=n-\operatorname{rank}B.     \tag{4}
\]
It follows directly from the lower and upper block equations. Thus any witness of (ii) has \(-B\succeq0\) of rank at most r. Its principal block on V has exactly the off-diagonal pattern \(\mathcal H\), since the prescribed B has no cross edges to L and has this exact pattern on V. As \(\mathcal H\) has no isolated vertices, all its diagonal entries in \(-B\) are positive: in a PSD matrix \(|M_{ij}|^2\le M_{ii}M_{jj}\), and each vertex participates in a nonzero off-diagonal entry. Therefore this principal Gram block witnesses (i), including the nonzero-vector convention. The same argument shows for any nilpotent graph-pair realization that \(\operatorname{rank}B\ge\operatorname{mr}_+(\mathcal H)\).

A nilpotent of type \(4^r2^{n-2r}\) has r+(n−2r)=n−r Jordan blocks and thus kernel dimension n−r. Hence (iii) implies (ii).

We prove (i) implies (iii) constructively. Let \(s=\operatorname{mr}_+(\mathcal H)\le r\), and choose a rank-s PSD matrix M of pattern \(\mathcal H\). Because \(r\le b\), we can produce a rank-r PSD matrix \(M'\) with the same off-diagonal pattern. If the current rank is t<r, choose a standard basis vector \(e_i\) not in its column space (one exists because t<b). The matrix \(M+\epsilon e_i e_i^T\), for any \(\epsilon>0\), is PSD with rank exactly t+1: the kernel of a sum of two PSD matrices is the intersection of their kernels, or equivalently the range is the span of their ranges. Its off-diagonal entries are unchanged, and all diagonals stay positive. Repeat to rank r. No rank increase beyond b is needed.

Factor \(M'=X^T X\) with X of size r×b and rank r, which is possible by spectral decomposition. All its columns are nonzero because the diagonals of \(M'\) are positive. There is an orthogonal change of row coordinates making **every** entry of X nonzero while preserving its Gram matrix. For r=1 this is automatic. For r≥2, for each fixed nonzero column x and row index i the function \(U\mapsto e_i^T Ux\) on the connected real analytic group \(SO(r)\) is analytic and not identically zero, since a rotation can send x in direction \(e_i\). Its zero set has empty interior by the analytic identity theorem. Avoiding the finitely many zero sets gives one rotation with all entries nonzero. Alternatively choose an orthonormal basis avoiding each of the finitely many column-orthogonality constraints. This gives exactly the complete bipartite support required below; no approximation or entry perturbation of the Gram constraints is made.

With coordinates ordered L,V, put
\[
 N=\begin{pmatrix}0_{r\times r}&X\\0_{b\times r}&0_{b\times b}\end{pmatrix},
 \quad A=N+N^T,\quad B=-N^T N.                              \tag{5}
\]
Then \(N^2=0,\ \operatorname{rank}N=r\). Every cross entry of A is nonzero, and all off-diagonal within-class entries are zero, so A has pattern \(K_{r,b}\). B is block diagonal, with zero block on L and \(-X^TX=-M'\) on V, giving exactly H. The pencil factors as
\[
                    Q(z)=(zI-N^T)(zI-N),                  \tag{6}
\]
so its determinant is \(z^{2n}\). We now check the entire Jordan type, not only the eigenvalues.

In general whenever A,B have the form (5), the invertible block map \((x,y)\mapsto(x-Ny,y)\) conjugates C(A,B) to
\[
                       T=\begin{pmatrix}N^T&0\\I&N\end{pmatrix}.
                                                               \tag{7}
\]
Indeed if \(u=x-Ny\), then after application of C the new u is \(N^T u\) and the new y is \(u+Ny\). When N²=0, the two r-dimensional ranges \(\operatorname{ran}N\) and \(\operatorname{ran}N^T\) are orthogonal, since \(\langle Na,N^Tb\rangle=\langle N^2a,b\rangle=0\). A singular value decomposition therefore provides orthogonal pairs \(e_i,f_i\) for i=1,\dots,r, with \(N f_i=\sigma_i e_i,\ N e_i=0,\ \sigma_i>0\), and N zero on the perpendicular complement of these 2r vectors. These same pairs reduce N^T too. Formula (7) accordingly decomposes into r four-dimensional blocks and n−2r two-dimensional blocks. On each four-dimensional block T is nilpotent and its cube is nonzero: when \(N^2=0\),
\[
 T^2=\begin{pmatrix}0&0\\N+N^T&0\end{pmatrix},\qquad
 T^3=\begin{pmatrix}0&0\\NN^T&0\end{pmatrix},\quad T^4=0.
\]
The corresponding nonzero singular value gives \(NN^T\ne0\) on each pair. Thus each four-dimensional block is a single length-four Jordan block. Each remaining two-dimensional block is \( \begin{pmatrix}0&0\\1&0\end{pmatrix}\), a single length-two block. This proves (iii).

For the attained maximum geometric multiplicity, use the original rank-s Gram M instead of increasing it. Embed a factor of M into r rows by zero padding when s<r, then rotate to all entries nonzero by the same argument (only nonzero columns are required, not full row rank). The N in (5) now has rank s and square zero. The pencil and graph conditions remain exact, and by (4) or the same Jordan decomposition the geometric multiplicity is n−s. No other nilpotent graph-pair realization can exceed it because of the earlier rank lower bound from (3). This completes Theorem 1.

Observe that this equivalence even permits fixed sign choices on B if the input is a signed Gram feasibility problem and the sign of each Gram off-diagonal is reversed; however the rotation does not guarantee arbitrary independent signs on the cross entries of A. We state only the unsigned result.

## 3. Rank-three projective incidence hardness, with exact nonincidences

We use the known result of Kim, de Mesmay and Miltzow [5] that real matroid representability is \(\exists\mathbb R\)-complete already for rank three. Their actual proof, arXiv:2301.03221v4, Theorems 1–2 and Section 6, constructs such rank-three instances, and their Section on input encodings explicitly takes the list of bases. The list of bases in rank three has at most \(\binom m3\) entries, so the input is an explicit polynomial-size combinatorial encoding.

We also credit the directly related December 2026 preprint of Hsu [6], Theorem 1 and Proposition 6, which proves \(\exists\mathbb R\)-completeness of faithful three-dimensional orthogonality embeddings on matroid point–line incidence graphs, and includes the generic point/normal transform. Our graph \(\mathcal H\) is precisely the **complement** of that incidence graph under our nonorthogonality-edge convention. We do not claim new rank-three faithful orthogonality hardness. Instead, (2) transfers it to the graph-pair nilpotent Jordan problem. For self-containment and to check the graph constraints and rank, we spell out the reduction with a simple generic projective argument.

We may start with a simple rank-three matroid M: if the given instance has loops and parallel classes, remove loops and retain one element of every nonloop parallel class. A loop is in no basis, and distinct nonloops are parallel exactly when they never occur together in a basis, so this simplification is polynomial-time computable from the fixed-rank basis table. The simplification retains rank three; replacing elements in a basis by representatives of their parallel classes retains independence. Representability is equivalent before and after: restrict any realization, or extend by zero columns for loops and copies of representative vectors on each parallel class. Hence the hard source restriction to simple rank-three matroids is safe, independently of the fact that the direct source's geometric instances are simple.

Let P be the ground set of this simplified matroid and write m=|P|≥3. For distinct points i,j form
\[
 F_{ij}=\{i,j\}\cup\{k\in P\setminus\{i,j\}:
                                      \{i,j,k\}\text{ is not a basis}\}.
\]
These are exactly the rank-two flats (closures of independent pairs). Deduplicate them to obtain the set L of rank-two flats, at most \(\binom m2\) sets, computed in polynomial time using the basis table. There exist at least three different flats, since the three pairs of a basis have distinct closures. The incidence graph has bipartition P,L with i adjacent to F exactly when i∈F.

Construct \(\mathcal H\) on the disjoint union P⊔L by making each type a clique, and giving i∈P,F∈L an edge exactly when i is **not** in F. Thus \(\mathcal H\) is the complement of the ordinary incidence graph. Its number of vertices \(b=|P|+|L|\) is at least six and polynomial in m. There are no isolated vertices because each of its two cliques has size at least three.

**Lemma 3.** This \(\mathcal H\) has \(\operatorname{mr}_+(\mathcal H)\le3\) if and only if the rank-three matroid M is representable over the reals. Every such Gram realization has rank exactly three.

*Forward implication of matroid representability.* Take nonzero point vectors \(p_i\in\mathbb R^3\) realizing M, so any three are dependent exactly when their indices fail to form a basis and distinct point pairs are independent (simplicity). For each flat F take a nonzero normal \(\ell_F\) to the plane spanned by its point vectors. Thus
\[
                  \ell_F^T p_i=0
                       \quad\Longleftrightarrow\quad i\in F.       \tag{8}
\]
The reverse direction uses that every flat is the closure of a pair, and a true rank-three realization has no unintended dependencies. We want all point-point inner products and all line-line inner products nonzero in the common Euclidean Gram representation, without changing (8).

For an invertible real \(3\times3\) matrix S, replace \(p_i\) by \(S p_i\) and \(\ell_F\) by \(S^{-T}\ell_F\), preserving (8) exactly. For any two nonzero vectors a,b, the polynomial \(S\mapsto a^T S^T S b\) is not identically zero on GL(3): if \(a^T b\ne0\) take S=I; if \(a^T b=0\), the SPD matrix \(R=I+\epsilon(ab^T+ba^T)\) for sufficiently small nonzero ε satisfies \(a^TRb=\epsilon\|a\|^2\|b\|^2\ne0\), and R=S^T S for some invertible S. The same argument with V=S^{-T} shows each line-line inner product function is a nonzero rational function on GL(3); clearing powers of the nonzero determinant makes it a nonzero polynomial condition. A finite union of zero sets of nonzero polynomials cannot contain the open set GL(3), since their product is a nonzero polynomial. Hence choose one projective transform avoiding every unwanted within-type orthogonality. All vectors remain nonzero, the exact cross incidence (8) is preserved, and all within-type pairs become nonorthogonal. Their Gram matrix is PSD of rank three and has precisely the graph \(\mathcal H\). The rank is three because a basis triple of point vectors remains independent.

*Reverse implication.* Suppose a PSD Gram representation of pattern \(\mathcal H\) in dimension at most three exists. Embed its vectors into \(\mathbb R^3\) if necessary (padding coordinates by zero). The point vectors \(p_i\) and flat vectors \(\ell_F\) are all nonzero because both cliques have size at least three. Exact cross pattern gives (8), including the nonincidences. Note that no direction-distinctness assumption was initially imposed on the Gram representation; we recover what is needed using the matroid constraints.

Any two distinct point vectors \(p_i,p_j\) are nonparallel. To prove it, use that \(\{i,j\}\) is independent and extends to a basis \(\{i,j,k\}\). The flat \(F_{ik}\) contains i and k but not j. Its normal vector has zero dot product with \(p_i\) and nonzero dot product with \(p_j\) by (8), impossible for proportional nonzero \(p_i,p_j\).

For any pair i,j their associated flat \(F_{ij}\) contains both. Its nonzero normal \(\ell_{F_{ij}}\) defines a two-dimensional plane in \(\mathbb R^3\). As \(p_i,p_j\) are independent and lie in that plane, they span it. For any third k, membership \(k\in F_{ij}\) is therefore equivalent to \(p_k\in\operatorname{span}(p_i,p_j)\) by (8). This gives exactly the desired dependent triples. In particular if i,j,k form a basis, their vectors are independent and span dimension three. Every singleton and pair is independent, so the point vectors realize the original simple rank-three matroid, including all its bases and independent sets. This also proves any Gram rank≤3 witness actually has rank three. No unwanted coincidences or incidence degeneracies survive. The lemma follows.

We have reproduced the incidence-to-faithful-Gram implication with exact conventions; the corresponding orthogonality hardness is explicitly credited to Hsu [6], and the original matroid representability hardness to [5]. We now use the genuinely additional matrix transformation (2).

For r=3, take the \(\mathcal H\) of Lemma 3 as input to the graph pair with \(G=K_{3,b}\), \(H=\mathcal H\sqcup3K_1\) on the same vertex set. This construction is polynomial in the explicit matroid input. By (2), the matroid is representable if and only if either of the graph-pair decisions has an affirmative answer. Hence both are \(\exists\mathbb R\)-hard for this restricted graph class, even though the nilpotent spectrum itself is unconditionally realizable for every graph pair.

## 4. Full complexity dichotomy, including every fixed r

For r=1, the PSD Gram rank is at most one exactly if \(\mathcal H\) is complete. Every nonzero real one-dimensional vector has nonzero inner product with every other, and conversely all can be assigned the scalar 1 if the graph is complete. No isolated input vertex is allowed, so no zero vectors can be used to evade this test.

For r=2, put K=\(\overline{\mathcal H}\), using the usual complement on distinct vertices. Faithful nonzero Gram vectors in \(\mathbb R^2\) give edges of K exactly for perpendicular directions. In the real plane each direction D has a unique perpendicular direction \(D^\perp\). Vertices on the same direction are nonorthogonal; if both a direction and its perpendicular occur, all pairs across their two vertex classes are orthogonal, giving a complete bipartite connected component of K. There are no K edges to any other direction class. Vertices whose direction has no represented perpendicular are isolates of K. Thus a necessary graph condition is that every nontrivial connected component of K is complete bipartite, and all other components are isolated vertices.

Conversely, for each nontrivial complete bipartite component of K choose one pair of perpendicular real plane directions, assigning one direction to each color class. Choose these unordered pairs of directions distinct across components, avoiding each other's directions; the projective plane of directions in \(\mathbb R^2\) is infinite, so finitely many forbidden directions cause no obstruction. For each isolated vertex of K choose a direction with no perpendicular among those already represented (one may choose the same such direction for all isolates, or choose sequentially avoiding forbidden perpendiculars). This produces exactly the prescribed orthogonality edges of K and hence an exact Gram representation of \(\mathcal H\) of rank≤2. This proves the iff test, checkable in polynomial time by connected-component and bipartiteness checks and testing all cross pairs in a bipartition. Combined with (2), both graph-pair problems lie in P for r=1,2.

For any fixed r>3, reduce the rank-three case by replacing its input graph \(\mathcal H\) by the disjoint union
\[
                    \mathcal H'=\mathcal H\sqcup
                                            (r-3)K_2.
\]
The new graph has no isolated vertices, and \(b'\ge6+2(r-3)=2r\), in particular \(b'\ge r\). Real PSD minimum rank is additive on disjoint unions, because the matrix is exactly block diagonal, PSD iff each block is PSD, and ranks add, with the minimizers in each block freely combinable. The PSD minimum rank of \(K_2\) is one (the all-ones matrix attains it; nonzero edge rules out rank zero). Therefore
\[
      \operatorname{mr}_+(\mathcal H')
                 =\operatorname{mr}_+(\mathcal H)+r-3;
               \qquad\text{hence }
      \operatorname{mr}_+(\mathcal H')\le r
                         \text{ iff }\operatorname{mr}_+(\mathcal H)\le3.
\]
Applying the graph-pair construction with \(G=K_{r,b'}\) yields hardness of both decisions for every fixed r≥3. This also exhibits the sharp fixed-r threshold rather than merely hardness when r is unbounded.

**Membership in the existential theory of the reals.** In the restricted family membership follows already from (2): ask for b vectors in \(\mathbb R^r\), require squared norms positive, prescribe zero inner products on nonedges and positive squared inner products on edges. This is a polynomial-size system of polynomial equations and strict inequalities (degrees at most four), also for r part of input with r≤b. Combining with hardness proves completeness.

For clarity, membership can alternatively be demonstrated directly for the two original companion decisions, even without invoking the restricted equivalence. Use real variables for symmetric A,B with zero off-diagonals on missing edges and positive squared entries on required edges. Encode C as in (1). For nilpotency require \(C^{2n}=0\), e.g. introduce intermediate matrix powers by multiplication (or repeated squaring), keeping polynomial-size quadratic systems. The geometric multiplicity inequality is then \(\operatorname{rank}C\le n+r\), namely a rectangular factorization \(C=XY\) through dimension n+r. Such a factorization exists exactly under the rank bound, with no need to impose full rank. All constraints have polynomial size. For the specific Jordan form, require \(C^4=0\) and
\[
 \operatorname{rank}C=n+r,\qquad \operatorname{rank}C^2=2r,
                         \qquad\operatorname{rank}C^3=r.
\]
These ranks are necessary and sufficient for the stated nilpotent Jordan partition (subtract successive ranks to recover block counts by minimum length). Exact rank k of a matrix Z can be encoded in polynomial size by \(Z=XY\) with X full column rank k and Y full row rank k, enforced by left and right inverse witnesses \(LX=I_k,\ YR=I_k\). For k=0 require Z=0. Introduce C²,C³,C⁴ by multiplication. Thus direct \(\exists\mathbb R\) membership is rigorous as well. This completes Theorem 2 and identifies both problems as tractable at ranks one/two and hard at every fixed larger rank.

## 5. Structural supplement: the even nilpotent Jordan phenomenon

The hardness proof above does not depend on a general square-factor theorem; its reverse is just (3)–(4), and forward is the explicit square-zero construction. We give the following structural result to explain why the concrete Jordan form is natural and to distinguish it from arbitrary Jordan feasibility.

A general real PSD matrix polynomial of degree 2d with square determinant admits a degree-d real square factor \(G(z)^T G(z)\); this is classical and is proved by Hanselka and Sinn [7], with a constructive alternative by Gift and Woerdeman [8, Theorem 4.1]. We explicitly credit them for factorization existence. The following elementary proof specializes to the nilpotent quadratic pencil and provides its exact linear factor and doubled Jordan lengths. It does not claim a new general factorization theorem.

**Proposition 4.** For real symmetric A,B, the companion C(A,B) is nilpotent if and only if there exists a real nilpotent matrix N with
\[
                        A=N+N^T,\qquad B=-N^T N.          \tag{9}
\]
The matrix N is unique. The Jordan block sizes of C(A,B) are exactly twice the Jordan block sizes of N, with multiplicities equal. In particular every nilpotent companion in the graph-pair problem has even Jordan blocks; not every arbitrary nilpotent Jordan form is possible even when every eigenvalue multiset is realizable.

The forward factorization direction will be proved by induction on n. Let \(Q(z)=z^2I-zA+M\) with \(M=-B\succeq0\) from (3), and \(\det Q=z^{2n}\). Let \(K=\ker M\), nonzero because det M=0. The compression of A to K is zero: for \(x\in K\), \(x^T Q(z)x=z^2\|x\|^2-z x^TAx\) is nonnegative for every positive and negative real z, so \(x^TAx=0\), and polarization gives the whole compressed bilinear form zero.

Choose an orthogonal decomposition \(K\oplus K^\perp\); with g=dim K we have
\[
 Q(z)=\begin{pmatrix}
 z^2 I_g &-z A_{12}\\
 -z A_{12}^T &z^2I-z A_{22}+M_{22}
 \end{pmatrix}.
\]
For real z≠0 take the top-left SPD Schur complement,
\[
               Q_2(z)=z^2I-z A_{22}+M_{22}-A_{12}^T A_{12}.
\]
It is again monic symmetric PSD for all real z (at zero by continuity) and \(\det Q_2(z)=z^{2(n-g)}\), by polynomial identity. If g=n, then M=0 and A=0 by the same argument, and N=0. Otherwise induction on the strictly smaller dimension gives a unique nilpotent \(N_2\) with \(A_{22}=N_2+N_2^T\), \(M_{22}-A_{12}^TA_{12}=N_2^TN_2\). Set
\[
                       N=\begin{pmatrix}0&A_{12}\\0&N_2\end{pmatrix}
\]
in this orthogonal basis. Its diagonal blocks are nilpotent, so N is nilpotent; direct multiplication proves (9). Conversely (9) with nilpotent N yields (6) and the monomial determinant, hence nilpotent companion. Uniqueness follows in the same induction directly: any N satisfying (9) has \(\ker N=\ker N^TN=K\), so its blocks in this decomposition have the prescribed zero left column and prescribed upper-right \(A_{12}\) by \(A=N+N^T\). The remaining block must be the unique smaller nilpotent factor. Returning from the orthogonal basis gives a unique real N. This is an elementary monic nilpotent specialization of PSD spectral factorization.

For Jordan sizes, put \(P(z)=zI-N\). Over the local ring of real convergent power series near zero (or the localization of \(\mathbb R[z]\) at the prime ideal \((z)\)) use the z-adic order of vanishing. For k from 1 to n let \(v_k\) be the minimum z-order among nonzero k-minors of P, with \(v_0=0\). These minima are finite since P is nonsingular over the fraction field. Let \(w_k\) be the analogous minima for \(Q=P^TP\). The Cauchy–Binet formula expresses every k-minor of Q as a sum of products of two k-minors of P, each having order at least \(v_k\), so \(w_k\ge2v_k\). Conversely choose column set J of size k on which a P minor attains order \(v_k\). The principal minor \(Q[J,J]\) has determinant
\[
         \det Q[J,J]=\sum_{I:|I|=k}\big(\det P[I,J]\big)^2 .
\]
Each summand has order at least \(2v_k\), and at least one has exactly that order with a strictly positive real leading coefficient. There can be no cancellation at the minimal order, because all contributions there are squared real coefficients. Therefore \(w_k=2v_k\) for every k. The differences \(v_k-v_{k-1}\), \(w_k-w_{k-1}\) are the local Smith exponents by the determinantal-divisor characterization over a discrete valuation ring: after Smith diagonalization the minimal k-minor order is the sum of the k smallest diagonal exponents, invariant under invertible row/column operations. Thus every local Smith exponent of Q is exactly twice the corresponding exponent of P.

For \(P(z)=zI-N\), nonzero local Smith exponents are exactly the nilpotent Jordan block sizes of N: a Jordan block \(zI-J_j(0)\) has unit elementary divisors except for one \(z^j\), using its unit superdiagonal and determinant \(z^j\). For the graph-pair companion, \(zI_{2n}-C\) is polynomially equivalent to \(\operatorname{diag}(I_n,Q(z))\), as one sees by using the lower-left constant \(-I\) block as pivot after interchanging block columns or rows and eliminating the other blocks. Explicitly, swap columns to get \(\begin{pmatrix}-B&zI-A\\zI&-I\end{pmatrix}\), then pivot the lower-right \(-I\) yielding \(-B+(zI-A)z=Q(z)\), and scale the \(-I\) factor. The row and column operations are unimodular polynomial operations and preserve Smith exponents. Thus the nonzero exponents of Q coincide with Jordan block lengths of the nilpotent C. Their doubling is exact. This proves Proposition 4, including the multiplicities.

The same parity restriction extends to every real symmetric monic even-degree matrix polynomial whose entire spectrum is zero, with SPD leading matrix: it is PSD on the real line by the half-line inertia argument, its determinant is a nonzero positive constant times an even power of z, hence admits a real square polynomial factor by the classical theorem [7,8] (for the positive constant-term convention in [8, Theorem 4.1], first shift the variable by any nonzero real number and shift the resulting factor back). The Cauchy–Binet order proof is unchanged, so all local exponents at zero are doubled from those of its polynomial factor. This is an antecedent-based consequence, not a claim of general PSD spectral factorization novelty. The specific graph-pair complexity equivalence is independent of this extension.

## 6. Sources and scope

[1] A. H. Berliner, M. Catral, M. Cavers, S. Kim and P. van den Driessche, *An inverse eigenvalue problem for structured matrices determined by graph pairs*, Linear Algebra and its Applications 699 (2024), 586–603, DOI https://doi.org/10.1016/j.laa.2024.07.007 . Actual publisher abstract states the conjugacy-invariant arbitrary-spectrum conjecture and its earlier partial results; full article body was unavailable in the session.

[2] ILAS 2026, Book of Abstracts p. 65, https://ilas2026.math.vt.edu/docs/ILAS2026-Book-Of-Abstracts.pdf#page=65 ; author contribution May 21, 2026, https://indico.math.vt.edu/event/2/contributions/142/ . Explicit graph-pair spectrum problem statement.

[3] *The graph-pair inverse eigenvalue conjecture: arbitrary mixed trees and prescribed signs*, 2027, immutable repository version https://github.com/blakestone-x/math/blob/db3be27c50234e2e1914ca9b2dc1144528b5ed77/Numerical-Linear-Algebra/BerlinerCatralCaversKimVandenDriessche-GraphPairInverseEigenvalue-FullConjecture-ArbitraryMixedTrees-ScaledCofactorInterpolation-20270101/paper.pdf . Arbitrary conjugacy-invariant spectrum and cyclic realization for connected union. We use it only as context: the hardness transfer proof itself is independent of this existence theorem.

[4] M. Booth et al., *On the Minimum Rank Among Positive Semidefinite Matrices with a Given Graph*, SIAM Journal on Matrix Analysis and Applications 30 (2008), DOI https://doi.org/10.1137/050629793 . Classical PSD minimum-rank parameter; precise no-isolate/real convention specified above.

[5] E. J. Kim, A. de Mesmay, T. Miltzow, *Representing Matroids over the Reals is \(\exists\mathbb R\)-complete*, Discrete Mathematics & Theoretical Computer Science 26 (2024), DOI https://doi.org/10.46298/dmtcs.10810 ; actual final source https://arxiv.org/pdf/2301.03221v4 , Theorems 1–2 and Section 6 (rank-three construction), pp. 11–12 (explicit bases input). The rank-three matroid hardness is fully imported and not claimed anew.

[6] C. C. Hsu, *Three-Dimensional Orthogonal Embeddability Is \(\exists\mathbb R\)-Complete*, December 2, 2026, actual Hexagon manuscript https://hexagonmath.org/pdf/2612.00273v1 , Theorem 1, §§2.1–2.2, Proposition 6. This source explicitly proves faithful orthogonal representation hardness using simple rank-three matroid incidence graphs, even without distinct-direction requirements in the relevant faithful convention. We fully credit that antecedent. Its orthogonality-edge graph is exactly the complement of the Gram-pattern graph used here. The new claim is the matrix transfer to graph-pair geometric multiplicity and nilpotent Jordan feasibility and the sharp all-fixed-r threshold, not this prior geometric recognition result.

[7] C. Hanselka and R. Sinn, *Positive semidefinite univariate matrix polynomials*, Mathematische Zeitschrift 292 (2019), 83–101. The real square factor theorem is directly credited to them in [8, pp. 2, 10].

[8] S. Gift and H. J. Woerdeman, *Real Factorization of Positive Semidefinite Matrix Polynomials*, arXiv:2301.13776v2, https://arxiv.org/abs/2301.13776 ; actual journal theorem https://www.sciencedirect.com/science/article/pii/S002437952300455X , Theorem 4.1 and attribution to [7]. General factorization existence is prior; our elementary nilpotent quadratic specialization, exact Smith-doubling observation and graph-pair complexity implications are explicitly scoped.

This is an exact complexity classification of two Jordan-constrained decision problems on the stated graph-pair family. It does not claim a computational lower bound for merely assigning eigenvalues (that problem is always feasible in the model), arbitrary signed Jordan realizations, a full classification of every Jordan partition on arbitrary graph pairs, or a hardness bound for numerical approximation. The source matroid and faithful orthogonality hardness and classical PSD factorization are imported antecedents; our contribution is the exact graph-pair algebraic transfer, fixed-r dichotomy, and its contrast with spectral arbitrariness. Current source check, January 1, 2027: actual 2024 publisher abstract and ILAS2026 p. 65 verified; recent Hsu faithful orthogonality result [6] explicitly credited. Direct exact searches found no graph-pair prescribed nilpotent Jordan complexity theorem; WRS 14,045 and AIRR 5,282 records at 21:14 showed no matching graph-pair/nilpotent companion/orthogonality rank-three topic. Fresh full own tree f7b097c67d11ed85925be9b459673276e98b6523 at 21:20 returned zero matching GraphPairNilpotentJordan or NilpotentJordanFeasibility paths. Independent cold audits of the mathematical proof (35,598 bytes) by both peers and the root were HARD, including matrix nilpotence, rank parity, exact matroid reduction, fixed-r padding, and complexity. Since then only source attribution, localization notation and display punctuation have been edited.

