# Pavlov's Conjecture 3.6: exact dimension of Gibbs varieties for every independent graph sparsity pattern

Status: independently internally audited mathematical theorem. We prove the named published conjecture for every nontrivial connected graph, including both the sparse and the ambient-full regimes. The one-vertex literal case has the trivial corrected dimension 1, consistent with the source's own small-size statement, not with its displayed formula. The proof is a rank induction using an isolated-vertex perturbation and a universal-vertex second-order pivot. It is independent of the separate generic Galois-group program and tied-pencil result.

## 1. Exact source, normalization and prior

Dmitrii Pavlov, *Logarithmically sparse symmetric matrices*, Beiträge zur Algebra und Geometrie, DOI https://doi.org/10.1007/s13366-024-00753-y, arXiv https://arxiv.org/abs/2301.10042 and HTML https://arxiv.org/html/2301.10042. The current journal publisher indexed page explicitly numbers the statement Conjecture 3.6, after Proposition 3.5's upper bound. The earlier arXiv HTML §3 (lines185–197) states the same conjecture unnumbered following Proposition 3.6. Exact statement for a simple connected graph G with n vertices and e edges:

dim GV(L_G) = min(2n+e−2, binom(n+1,2)).

Here L_G is the real space of symmetric n×n matrices with all diagonals independent and offdiagonal entry zero precisely when required by a nonedge. Every allowed entry is an independent variable. GV is the complex Zariski closure of exp(L_G). We include the ordinary coordinate spaces of the source, not arbitrary colored or tied diagonal spaces.

Source Proposition3.4 proves Q-linear independence of eigenvalues by specializing to independent diagonal values. Its centralizer formula (arXiv Theorem2.6, lines94–100; journal same dimension statement) says dim GV(L)=m+d−k, where m is dimension of the Q-linear span of generic eigenvalues, d=dim L, k=dim(C(A)∩L) for generic A. We use this established result, fully credited. In the present full-diagonal setting m=n, d=n+e. The source reduces sparse Conjecture3.6 to linear independence of powers A²,...,A^(n−1) modulo the coordinate space; it proves the tree case separately (journal §4 Theorem4.1), and verifies nontrivial small graphs. Our result is the missing all-graph generic rank, not a new general Gibbs dimension formula or first tree result.

For n=1 the literal displayed expression gives 0 though L consists of the scalar variable and exp(L)=(0,∞), whose complex Zariski closure is C of dimension 1. The source itself says all n≤3 have ambient dimension, correctly covering this degenerate case. We prove the intended formula for every n≥2 and give the exact one-vertex dimension explicitly. No “solution” based solely on that typo.

Priority gate: current exact repo searches “2301.10042 Pavlov dimension”, “Logarithmically sparse symmetric matrices Conjecture 3.6” returned no matching entries (separate PST generic Galois/spectrum project does not address this centralizer problem). Direct title/conjecture/graph Gibbs dimension searches, including current indexed WRS/Hexagon/aiXiv, found Pavlov's original theorem/tree proof and general Gibbs publications but no matching all-connected-graph rank formula. Priority provisional. Standard real analytic perturbation of simple symmetric eigenvectors, elementary graph spanning trees, dimension rank, and prior Gibbs formula are credited as classical, not new mechanisms in themselves.

## 2. Main rank theorem and reduction

Let G be a finite connected simple graph on n≥2 vertices. Let N=n(n+1)/2 and s=binom(n,2)−e be the number of unordered nonedges. For any real symmetric A∈L_G with simple spectrum, choose an orthonormal eigenbasis u_1,...,u_n, with eigenvalues λ_1,...,λ_n. Define the real matrix of nonedge spectral products

R_G(A)_{(i,j),k} = u_k(i) u_k(j),

one row for each unordered nonedge i<j and one column for each eigenvector. The rank is independent of sign choices and column order. Then the theorem is

generic rank R_G(A) = min(s,n−2).

In fact this rank is attained by a real rational A with all allowed entries strictly positive and simple eigenvalues. The corresponding coordinate-power matrix

M_G(A)_{(i,j),ℓ} = (A^ℓ)_{ij},   ℓ=0,...,n−1,

is polynomial in the allowed entries. Since M_G=R_G V where V_{k,ℓ}=λ_k^ℓ is invertible Vandermonde for distinct λ_k, its rank equals that of R_G on the simple-spectrum open set. Thus exhibiting one such maximal-rank real witness is sufficient to prove Zariski-generic rank. Simplicity is also a nonempty Zariski-open condition, by specialization to distinct diagonal entries. Intersection with the open orthant of allowed positive entries is nonempty whenever the rank theorem is established, as a nonzero real polynomial has no open zero set.

Upper bound is immediate: row orthogonality to the two vectors (1,...,1) and (λ_1,...,λ_n) follows respectively from I_{ij}=0 and A_{ij}=0 at every nonedge. These two vectors independent for n≥2, so rank≤n−2, and rank≤s from row count. The main task is the matching lower bound.

For simple symmetric A, every real commuting matrix has the form Σ a_k u_k u_k^T (in eigenbasis it is diagonal). Its membership in L_G is precisely R_G a=0. Therefore

dim(C(A)∩L_G)= n−rank R_G(A)=max(2,n−s)

generically. Combining with the source's m=n and d=n+e in the exact Gibbs dimension formula gives

dim GV(L_G)= n+(n+e)−(n−min(s,n−2))
= n+e+min(s,n−2)
= min(n+e+s,2n+e−2)
= min(N,2n+e−2).

This also supplies the source's claimed linear independence of powers modulo L_G whenever s≥n−2 (only ℓ≥2 columns can be nonzero, rank n−2). In the complementary regime s≤n−2, all s independent nonedge constraints attain full rank, so GV fills the ambient affine space of symmetric matrices, not just an inequality: a proper algebraic subset of irreducible affine N-space has dimension less than N. These conclusions use Pavlov's prior dimension theorem, not a separate unproved algebraic independence theorem.

## 3. A graph deletion lemma

For n≥3, write s(H) for missing pairs of a graph H and let d(v)=number of nonneighbors of v among the other n−1 vertices. Thus s(G−v)=s(G)−d(v). A noncut vertex means its deletion leaves a connected graph.

Lemma. Every connected simple graph G on n≥3 vertices satisfies:
(a) if s<n−2, there is a noncut vertex v with d(v)≤1;
(b) if s≥n−2, there is a noncut vertex v with s(G−v)≥n−3. In case (b), v is either universal (d(v)=0) or has d(v)≥1.

Proof. If a cut vertex c exists, its deletion splits the other n−1 vertices into at least two nonempty components, all cross-component pairs necessarily missing in G. The minimum possible number of cross pairs in such a partition is n−2 (partition sizes 1,n−2). This follows by merging parts until two, and minimizing a(n−1−a) over 1≤a≤n−2. Thus s<n−2 implies no cut vertex. The complement degree average 2s/n<2, so a vertex of degree≤1 in complement exists, proving (a).

In (b) first suppose no cut vertex. Write s=n−2+k, k≥0. Since the average complement degree is 2(n−2+k)/n < k+2 for n≥3, there exists v with integer d(v)≤k+1=s−n+3. Hence s(G−v)≥n−3 and it is noncut.

If a cut vertex c exists, take a largest component of G−c of size b, and let a=n−1−b≥1 be the size of all other components. If b≥2, choose a spanning tree of G consisting of one spanning tree per component and exactly one edge from c into each component. In the b-component there is a leaf of this spanning tree distinct from c (choose a vertex furthest from its attachment, or a nonattachment tree leaf). Call it v. Deleting v preserves connectedness because the spanning tree minus that leaf is connected. All a vertices in the other components are nonneighbors of v, and after deleting it at least a(b−1) other cross pairs remain missing. Since

a(b−1)−(n−3)=(a−1)(b−2)≥0,

the claim follows. If b=1, G is the star centered at c: all other components singletons and each adjacent to c by connectedness. Delete any leaf. Then s(G−v)=binom(n−2,2)≥n−3 for n≥3, including equality at n=3,4. This proves (b). No assertion that every deletion works; the choice above is sufficient.

## 4. Two spectral rank extension lemmas

Let H=G−v be connected with n−1≥2 vertices and assume its rank theorem known. Choose a simple-spectrum real symmetric B∈L_H with the required rank and all allowed entries positive. By the generic polynomial argument in Section2, we may take rational B. Write its orthonormal eigenvectors as p_1,...,p_(n−1). Set d>||B|| (positive rational if desired), and choose a real vector b supported on G-neighbors of v. Consider the one-parameter family

A_ε = [[B, ε b],[ε b^T,d]] ∈ L_G

with v ordered last. At ε=0 spectrum is simple because d not an old eigenvalue. For sufficiently small real ε, all eigenvalues and normalized eigenvectors can be chosen real analytic (standard simple-eigenvalue IFT, or solve eigenvector+normalization equations at each simple eigenpair). The old eigenvalues and old-coordinate portions of their eigenvectors have zero first derivative, while their last coordinates are O(ε). The new eigenvector approaching e_v has old part ε x+O(ε²), last component 1+O(ε²), where x=(dI−B)^−1 b.

For clarity, differentiate eigenpair equations: for an old eigenvector (p_k,0), the derivative of the eigenvalue is its quadratic form against A'_0=(0,b;b^T,0), hence zero. Its old-component derivative solves (B−λ_k I)p'_old=0 and normalization forces p'_old·p_k=0, so p'_old=0. Its new coordinate derivative solves (d−λ_k) p'_v=−b^T p_k, finite. For the new pair (d,e_v), derivative of its eigenvalue is zero, derivative of old coordinates solves (B−dI)x=−b, and new coordinate derivative zero by normalization. These give all estimates claimed. The perturbation stays real symmetric and keeps full simple spectrum. Choose ε>0 small enough; when b has positive coordinates on every permitted neighbor, all allowed entries of A_ε are strictly positive.

For each old nonedge ij of H, the corresponding row of R_G(A_ε) restricted to old columns equals R_H(B)_{ij,*}+O(ε²), and its new column equals ε² x_i x_j+O(ε³). These estimates hold simultaneously for the finite row list. We use them in the following two lemmas.

**Lemma A (adding a vertex with at least one nonneighbor).** If d(v)≥1, the generic rank of G is at least r_H+1, where r_H=rank R_H(B).

Proof. Since H is connected and B has all allowed entries positive, d>||B|| and the Neumann expansion

(dI−B)^−1 = Σ_{k≥0} d^{−k−1} B^k

has strictly positive entries: for any pair i,j, a path in H contributes positive matrix-power entry, all terms nonnegative (B diagonals are positive as chosen). The graph G is connected, so v has a neighbor. Choose b positive on all v-neighbors and zero elsewhere. Consequently every x_w>0. For a fixed nonneighbor w of v, the new row (v,w) has all entries O(ε): in old columns the v-coordinate O(ε) multiplies a bounded w-coordinate; in the new column the two coordinates yield ε x_w+O(ε²). After dividing this row by ε it tends to a finite row with new-column value x_w≠0. Select r_H independent old rows, whose ε→0 limits are the corresponding independent rows of R_H(B) with appended zero. The scaled new row is independent of their limits since its final coordinate nonzero. Hence these r_H+1 rows are independent at small ε>0. If r_H=0 simply retain the nonzero scaled row. This proves Lemma A.

**Lemma B (adding a universal vertex with a dependent old nonedge row).** If v adjacent to every vertex of H and s(H)>r_H, the generic rank of G is at least r_H+1 even though there are NO new nonedge rows.

Proof. Select r_H independent old rows indexed by I, and another old row j outside I. Since existing rank r_H, choose a nonzero real linear combination c of these rows with coefficient 1 at row j and yielding zero in every old column at ε=0. Explicitly solve row j as combination of I; if r_H=0 choose any nonedge row. Extend coefficients c by zero on all other old nonedges. Then the quadratic polynomial

Q(x)=Σ_{i<j nonedge of H} c_{ij} x_i x_j

is not identically zero, because the monomials in distinct unordered pairs are distinct and at least one coefficient is nonzero. As v universal, vector b is arbitrary in R^(n−1), and the map b↦x=(dI−B)^−1 b is invertible. Therefore Q(x) is not identically zero as function of b. Choose b with all positive coordinates and Q(x)≠0; this is possible in the open positive orthant, also with rational coordinates by density.

At ε≠0 apply fixed row combination c to the old nonedge rows. Its old columns are O(ε²), and its new column equals ε² Q(x)+O(ε³). Select r_H old pivot columns J in which the selected independent rows I have invertible submatrix at ε=0. This square pivot submatrix remains invertible for sufficiently small ε. Use the rows I to cancel the combined row's entries in those pivot columns: the required elimination coefficients are all O(ε²) because old combined entries are O(ε²) and inverse pivot submatrix stays bounded. The rows I themselves each have new-column value O(ε²). Therefore elimination changes the combined row's new column by only O(ε⁴), leaving ε² Q(x)+O(ε³)≠0 for sufficiently small ε>0. The eliminated row has all pivot entries zero and a nonzero new entry, so it is independent of rows I. Since its original coefficient at row j was nonzero, all resulting rows lie in the span of original selected rows, and the rank is at least r_H+1.

This second-order argument is essential: the universal vertex adds no missing entry at all, so the rank growth comes from a previously dependent relation being broken by new eigenvector coordinates. It uses arbitrary permitted coupling b, not a tied or scalar diagonal.

Both lemmas exhibit a strictly-positive-entry witness with sufficiently small rational ε; the generic rank assertion follows by the polynomial Vandermonde equivalence. These are only lower bounds; the universal upper from Section2 supplies equality where required.

## 5. Induction giving exact rank for all connected graphs

Base n=2, the only connected simple graph is an edge and s=0, so the rank theorem holds (empty matrix rank0). Choose positive rational distinct diagonal and positive edge; simple spectrum automatically. n=1 is treated directly outside induction.

Assume theorem for all connected graphs on n−1≥2 vertices, and let G connected on n≥3 vertices.

**Sparse complement case s<n−2.** By deletion lemma (a) choose noncut v with d(v)≤1. H=G−v connected. If universal d(v)=0, then s(H)=s≤n−3 and old rank r_H=s by induction. Set new couplings small positive: the old row submatrix has rank at least s by continuity of the nonzero old pivot minor and simple eigenbasis, so full rank exactly s by upper bound. If d(v)=1, then s(H)=s−1≤n−4, old rank r_H=s−1; Lemma A gives rank≥s. In both cases min(s,n−2)=s is attained. The d(v)=1 case only when s≥1; otherwise d=0.

**Complement case s≥n−2.** By deletion lemma (b) choose v with H connected and s(H)≥n−3. Induction gives old rank r_H=n−3. If d(v)≥1, Lemma A adds one rank, giving n−2. If universal d(v)=0, then s(H)=s≥n−2>n−3=r_H, so Lemma B applies and again gives n−2. This matches the upper bound.

Thus the rank theorem holds for every connected simple graph and provides a recursively constructed strictly-positive rational matrix witness. Section2 now gives exactly Conjecture3.6 for every n≥2.

A practical finite certificate can always be extracted without computing algebraic eigenvectors: select the positive rational B and ε inductively or simply enumerate rational permitted entries until the nonzero minor appears; form M_G(A) of rational powers and row-reduce exactly. The proof guarantees termination because the desired-rank minor is a nonzero polynomial. No polynomial-bit complexity or uniform bound on enumeration time is claimed.

## 6. Disconnected graphs and exact dimension threshold

For disconnected G, L_G is a block direct sum of the coordinate spaces of its connected components, and exp preserves block decomposition. Real product of the individual manifolds is Zariski dense in product of their closures (a polynomial vanishing on product restricts vanish successively by each factor's density). Thus

dim GV(L_G)=Σ_{components with size n_j≥2} min(2n_j+e_j−2, binom(n_j+1,2)) + #{isolated vertices}.

This agrees with the source's reduction of disconnected to connected and includes dimension1 for each isolated diagonal block. No cross-block matrix entries appear; this is dimension within the block-diagonal ambient space, not full symmetric space if disconnected.

For connected n≥2, GV fills its ambient symmetric coordinate space iff s≤n−2, equivalently e≥binom(n,2)−n+2. When s>n−2 its codimension is exactly s−n+2. In particular sparse graphs with sufficiently many nonedges have generic L_G-centralizer exactly span{I,A}, while sufficiently dense graphs have the minimum possible larger centralizer n−s. This is the actual Gibbs matrix variety dimension, distinct from the exponent-only toric closure classified in the separate Galois manuscript.

## 7. Scope and attribution

The named published Conjecture3.6 is established for its nontrivial intended range and the n=1 degenerate typo corrected. The prior tree and small-graph cases, existing centralizer/dimension formula and full-diagonal eigenvalue independence from Pavlov are explicitly credited. The new all-graph result comes from vertex deletion combinatorics plus first- and second-order spectral pivots, not an assumption of generic transversality. No claim for tied diagonal variables or colored graphs, noncoordinate linear subspaces, arbitrary prescribed missing diagonal entries, full defining ideals or matrix exponential covariance estimation performance. Independent review and current prior remain required before claiming verified result.
