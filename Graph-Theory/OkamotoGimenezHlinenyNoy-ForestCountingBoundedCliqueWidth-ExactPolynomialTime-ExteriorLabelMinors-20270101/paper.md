# Polynomial-time counting of unrooted forests on every bounded-clique-width graph class

## 1. The result and its place in the historical problem

Let \(G=(V,E)\) be a finite simple graph with \(n\) vertices. Its unrooted spanning-forest polynomial is
\[
 \mathcal F_G(y)=\sum_{\substack{F\subseteq E\\(V,F)\text{ acyclic}}}
 y^{c(V,F)},
\]
where \(c(V,F)\) counts connected components including isolated vertices. In particular \(\mathcal F_G(1)\) counts all acyclic edge subsets. This is the unrooted count; the matrix-tree and matrix-forest theorems for rooted trees and rooted forests do not directly compute it.

Yoshio Okamoto [1, Dagstuhl 2008, pp.7–8] asks the polynomial-time versus #P classification of unrooted forest counting on cographs (and separately on unit interval graphs). Giménez, Hliněný and Noy [2] provided subexponential forest/signature and Tutte algorithms for cographs and bounded clique-width. Our companion [3] obtains an exact polynomial-time algorithm for cographs via a signed matching and determinant identity, fully answering the cograph part. Here we show that the identity gives a polynomial algorithm for **every class of bounded clique-width**. The unit interval class as a whole has unbounded clique-width, so that separate question is not claimed here. We compute the forest polynomial, equivalently \(T(G;x,1)\), not the full two-variable Tutte polynomial.

**Theorem.** Given an expression of clique-width \(k\) constructing \(G\), of length \(L\), the entire polynomial \(\mathcal F_G(y)\) can be computed exactly in
\[
 2^{O(k\log(k+1))}\, L^{O(1)}\, (n+1)^{2k+O(1)}
\]
bit operations. In particular unrooted forest counting and computation of the forest polynomial are in polynomial time on every fixed bounded-clique-width graph class, even when an expression is not supplied (using the standard fixed-rank-width decomposition algorithm [4]). The exponent is allowed to depend on \(k\); this is an XP algorithm, not a fixed-parameter singly exponential algorithm in clique-width.

The proof has three ingredients: an exact signed forest identity; a compact exterior-minor determinant statistic of order depending only on the labels; and a matching dynamic program that tracks only open-vertex counts per label. It avoids the forest component-size signatures of [2].

## 2. Universal signed determinant–matching identity, with an elementary proof

Write \(A\) for the adjacency matrix of \(G\), \(d_i\) for its ordinary degree at vertex \(i\), and \(w_i=y+d_i\). For a vertex subset \(S\), let \(A[S]\) be the principal submatrix, with empty determinant equal to one. The identity proved via the classical multivariate Lagrange–Good formula in the companion [3] is
\[
 \boxed{\displaystyle
 \mathcal F_G(y)
 =\sum_{S\subseteq V}(-1)^{|S|}\det A[S]
 \sum_{M\text{ matching in }G[V\setminus S]}
        (-y)^{|M|}\prod_{i\in V\setminus(S\cup V(M))}(y+d_i).}             \tag{1}
\]
We give a second elementary proof by sign cancellation, so the present algorithm is self-contained and does not require understanding multivariate formal series. It also clarifies why a signed matching expression computes unrooted, rather than rooted, forests.

Expand the determinant in (1) by permutations of \(S\). A nonzero permutation term is a directed cycle cover of \(S\): every vertex of \(S\) has one outgoing neighbor arrow along its permutation cycle. Fixed points are absent because \(A\) has zero diagonal. Including the external sign \((-1)^{|S|}\), its weight is \((-1)^{\#\text{directed cycles on }S}\), since the sign of a permutation is \((-1)^{|S|-\#\text{cycles}}\). Interpret these cycles as marked directed cycles. A two-cycle uses the two opposite arrows along the same undirected edge and is counted by its single corresponding permutation, as it should be.

Expand each factor \(y+d_i\) on the unmatched complement into either a root choice of weight \(y\) and no outgoing arrow, or one outgoing arrow to any neighbor of \(i\), of weight one each. The latter arrows may point to vertices anywhere in \(V\), including \(S\) or endpoints of \(M\); the degree here is the degree in the final graph, not merely the unmatched induced set. Endpoints of edges of \(M\) have no outgoing arrows, with their edge carrying weight \(-y\).

Ignore the distinction between the marked determinant arrows and the ordinary arrows, retaining the resulting directed partial map, the designated root vertices, and the matching \(M\). Every directed cycle is disjoint from these sinks; any subcollection of its directed cycles may be marked, with precisely those cycle vertices forming \(S\). Conversely marking a subcollection uniquely reconstructs the determinant subset and permutation, ordinary-arrow choices, and the same root and matching data. Thus the signed sum over markings of a fixed directed structure is \((1-1)^c\) where \(c\) is its number of directed cycles. All configurations containing a directed cycle cancel exactly.

The surviving directed structures have no directed cycles. Every vertex not designated as a root or matching endpoint has one outgoing arrow, so repeatedly following arrows reaches a sink and there is exactly one sink in each weak component. The underlying undirected graph of those arrows in each weak component is an inward rooted tree: there is no two-cycle (already canceled), and with one sink the component has exactly its number of vertices minus one arrows, hence the same number of distinct undirected edges and is connected. A matching edge joins two distinct such components, because both its endpoints are sinks and each component has exactly one sink. Since the matching edges have disjoint endpoints, a joined pair cannot be joined again. Each resulting undirected component is therefore a tree, marked either at its single root vertex (weight \(y\)) or at its distinguished matching edge (weight \(-y\)); all other arrows are uniquely oriented toward that vertex, or toward the two endpoints of the distinguished edge in the two trees obtained by deleting it. Conversely every unrooted tree component with either type of mark gives exactly one surviving directed structure. For a component with \(m\) vertices, the sum of its \(m\) vertex-root choices and \(m-1\) edge-root choices is \(my-(m-1)y=y\). Marks are independent across components, giving weight \(y^{c(V,F)}\) to each forest \(F\). This proves (1), including isolated vertices, and is independent of the formal Lagrange proof.

## 3. The determinant state with \(k\) labels

A \(k\)-expression uses creation of an isolated labeled vertex, disjoint union, relabeling all vertices of one label to another, and an operation adding every edge between two distinct labels. Vertices are never deleted or split across labels. We may assume that every such edge-add operation creates only edges not already present, which we call irredundant.

Here is a direct polynomial-time normalization (not requiring any stronger expression theorem). In the original expression tree, for each edge-add operation \(e\) between labels \(a,b\), follow the path from its node to the root, tracking the current images of those two labels through relabelings. These images are fixed for every vertex in each of the original two classes and do not change at disjoint union. Delete operation \(e\) whenever a strictly later edge-add operation on that ancestor path joins the two still-distinct tracked labels. In that case every edge that \(e\) would insert is inserted there, whether or not that later operation is itself subsequently deleted. The resulting graph is unchanged: for any original edge, its last edge-add insertion cannot have been deleted, because if it had a later ancestor joining its tracked labels, that ancestor would insert the same edge. All original edges therefore remain. The retained operations are irredundant: if an edge inserted by an earlier retained operation is also inserted by a later one, the latter must be an ancestor (since their two endpoint vertices co-occur only on the common upward path), and its labels are exactly the earlier tracked pair, contradicting retention of the earlier operation. No non-edge is introduced by removal. This procedure costs polynomial time, for example scanning at most \(L\) ancestors per edge-add operation, and preserves the original number of labels.

At any node with vertex set \(V_0\), let \(C\) be its **current** adjacency matrix. For a determinant subset \(S\subseteq V_0\), let \(U_S\) be the \(|S|\times k\) matrix whose row at vertex \(i\) is the unit row vector of its current label. Introduce a formal generic \(k\times k\) matrix \(X\) of \(k^2\) independent commuting variables. Define
\[
 D_S(X)=\det(C[S]+U_S X U_S^T).                                         \tag{2}
\]
For \(S=\varnothing\) this is the constant one. For any two subsets \(I,J\subseteq[k]\) of equal cardinality, let \(X_{I,J}\) denote the corresponding submatrix with rows and columns in increasing order, and \(\det X_{\varnothing,\varnothing}=1\).

**Lemma 1.** There is a unique expansion
\[
 D_S(X)=\sum_{\substack{I,J\subseteq[k]\\|I|=|J|}} c_{I,J}(C[S],U_S)\,
                      \det X_{I,J}.                                    \tag{3}
\]
The number of coefficients is \(\sum_{j=0}^k\binom{k}{j}^2=\binom{2k}{k}\le4^k\). Each coefficient is the coefficient of the monomial \(\prod_{a=1}^{|I|}X_{i_a,j_a}\) where \(I=\{i_1<\cdots<i_r\}\), \(J=\{j_1<\cdots<j_r\}\), so integer inputs yield integer coefficients. The constant coefficient is \(\det C[S]\). These statements include singular and empty matrices.

**Proof.** For a general invertible matrix \(B=C[S]\), write \(W=U_S^T B^{-1}U_S\). By the matrix determinant lemma and Cauchy–Binet,
\[
 D_S(X)=\det B\det(I_k+XW)
   =\sum_{I,J:|I|=|J|} \det B\,\det W_{J,I}\,\det X_{I,J}.                \tag{4}
\]
In the expansion a determinant of size \(r\) is multilinear in \(r\) distinct rows and columns of \(X\). Its increasing-order diagonal monomial occurs with coefficient \(1\), and cannot occur in any other minor because that monomial determines its row and column sets. Thus the minors are linearly independent and the coefficients have the asserted canonical extraction.

For singular \(B\), apply the identity to \(B+\epsilon I\) for a generic indeterminate \(\epsilon\). The left side is a polynomial in \(\epsilon,X\). Each coefficient on the right is determined by the specified monomial of the left, hence polynomial in \(\epsilon\); evaluate at \(\epsilon=0\). This proves the identity and the coefficient formula without denominators or invertibility assumptions. Empty size is immediate. \(\square\)

We next establish local transformations of the array of coefficients. These are explicit linear or bilinear transformations depending only on \(k\), not on the size or selected subset.

### 3.1. Disjoint union

Take selected subsets \(S_1,S_2\) of the two children and their coefficient arrays \(c^1,c^2\). For \(S=S_1\cup S_2\), the adjacency is block diagonal, and the label matrix is the vertical concatenation of the two child label matrices, with the same \(k\) columns. The union coefficients are
\[
 c_{I,J}
 =\sum_{\substack{P\subseteq J,\ Q\subseteq I\\|P|=|Q|}}
    (-1)^{\,\sum_{a\in P}\operatorname{pos}_J(a)
                +\sum_{b\in Q}\operatorname{pos}_I(b)}
          c^1_{Q,P}\ c^2_{I\setminus Q,J\setminus P}.                   \tag{5}
\]
Here \(\operatorname{pos}\) denotes the one-based position in the ordered set. In particular this also covers empty subsets and the zero-order minor.

To prove (5) when the two adjacency blocks are invertible, their transfer matrices in (4) add:
\[
 W=U_1^TB_1^{-1}U_1+U_2^TB_2^{-1}U_2=W_1+W_2.
\]
Also \(\det B=(\det B_1)(\det B_2)\). Expand the determinant of the minor \((W_1+W_2)_{J,I}\) by choosing the subset \(P\) of rows using the \(W_1\) entries, and then applying Laplace expansion on those rows with column subset \(Q\). This yields the displayed sign and products of the minors \(W_1[P,Q]\) and \(W_2[J\setminus P,I\setminus Q]\); the respective determinant factors are precisely the child coefficients (4). This is (5). For singular blocks, independently perturb \(B_1,B_2\) by scalar diagonal indeterminates. The coefficient extraction in Lemma 1 makes both sides polynomials in these indeterminates, so specialization to zero gives (5) exactly. The same formula holds if a block is empty with its coefficient array given by the constant one. 

### 3.2. Edge addition

For an irredundant edge-add operation between labels \(a,b\), let \(K_{ab}=K_{ba}=1\) and take all other entries of \(K\) zero. The induced adjacency matrix on every fixed \(S\) changes by \(U_S K U_S^T\), because each such cross pair is newly inserted, and \(a\ne b\). Thus its new determinant polynomial is exactly
\[
 D_S^{\rm new}(X)=D_S^{\rm old}(X+K).                                   \tag{6}
\]
This acts linearly on the coefficient vector of (3). It can be computed by expanding each minor into its at most \(k!\) monomials, making the entrywise affine substitution, and reading the canonical diagonal monomial for each output coefficient. By Lemma 1 the new polynomial again has expansion (3); this extraction is exact.

### 3.3. Relabeling

Suppose every old label \(a\) becomes label \(\pi(a)\) under an operation (with \(\pi(a)=a\) on the unchanged labels). Define the \(k\times k\) matrix \(R\) by \(R_{a,\pi(a)}=1\) and its other entries zero. Then \(U_S^{\rm new}=U_S^{\rm old}R\), and the adjacency is unchanged. Thus
\[
 D_S^{\rm new}(X)=D_S^{\rm old}(R X R^T).                               \tag{7}
\]
This is again a fixed linear transformation of the minor coefficients by polynomial substitution/extraction; each old variable \(X_{a,b}\) becomes the new variable \(X_{\pi(a),\pi(b)}\). Even if monomials coincide or a minor vanishes because two labels merge, ordinary exact polynomial expansion and addition handle them. The transformed polynomial has the form (3) by Lemma 1, with the actual new label matrix (possibly with zero columns).

Each linear transformation and the bilinear union map can be applied using \(2^{O(k\log(k+1))}\) arithmetic operations per coefficient vector or pair. For (5) there are at most \(4^k\) terms per output index and at most \(4^k\) output indices. For (6),(7), there are at most \(4^k\) minors with at most \(k!\) monomials each, and at most \(2^k\) monomials per affine expansion; the relabel substitution is even simpler. The resulting coefficient extraction uses the unique monomial specified in Lemma 1 and no polynomial system solving or rank assumption.

## 4. The coupled matching and determinant dynamic program

Fix an integer evaluation \(y\). The monomer weights \(w_i=y+d_i\) are computed using degrees in the **final** graph \(G\). At a node with current graph \(G_0\) on \(V_0\), define a partial configuration \((S,M,O)\) as follows:
* \(S\subseteq V_0\) is the determinant subset;
* \(M\) is any matching in the current graph on \(V_0\setminus S\);
* \(O\) is any subset of the unmatched vertices in \(V_0\setminus S\), called open vertices;
* the remaining unmatched vertices are final monomers, not eligible for future matching.

The scalar signed weight of this configuration is
\[
 W(S,M,O)=(-1)^{|S|}(-y)^{|M|}
           \prod_{i\in V_0\setminus(S\cup V(M)\cup O)}w_i .
\]
Let \(\mathbf p=(p_1,\ldots,p_k)\) count the open vertices in each current label. For every such vector with \(0\le p_a\le n\), keep the minor coefficient vector
\[
 T[\mathbf p]_{I,J}
    =\sum_{\substack{(S,M,O)\\\mathrm{open\ counts}=\mathbf p}}
                      W(S,M,O)c_{I,J}(C[S],U_S).                        \tag{8}
\]
Equivalently each table entry is the polynomial \(\sum W D_S(X)\) encoded in the minor basis (3). The table is finite of size at most \((n+1)^k4^k\). Some entries and coefficients are negative; we do not assume positivity or discard cancellations.

### 4.1. Initial vertex

For a leaf that creates vertex \(i\) with label \(a\), there are just three configurations. If \(i\in S\), then \(C[S]=[0]\), \(D_S(X)=X_{a,a}\), the scalar is \(-1\), and the open vector is zero. If it is a final monomer, \(S=\varnothing\), the polynomial is one, the scalar is \(w_i\), and the open vector is zero. If it is open, the polynomial and scalar are one and the open vector is \(\mathbf e_a\). Thus initialize
\[
 T[\mathbf0](X)=w_i-X_{a,a},\qquad T[\mathbf e_a](X)=1,
\]
all other entries zero.

### 4.2. Disjoint union

For each pair of child open vectors \(\mathbf p,\mathbf q\), take their two aggregate coefficient vectors and apply the bilinear map (5), adding the result to the parent at \(\mathbf p+\mathbf q\). Every parent configuration decomposes uniquely into a child configuration on each disjoint vertex set, because there are no cross edges yet. Scalar factors multiply; determinant polynomials combine by (5). Bilinearity shows the same map on the aggregated vectors gives exactly the sum over all child pairs. Thus (8) is preserved.

### 4.3. Edge addition between labels \(a,b\)

For each old open vector \(\mathbf p\), first transform its aggregate coefficient vector by the linear map (6); this updates the determinant adjacency of each chosen subset by the prescribed edge additions. For every \(0\le j\le \min(p_a,p_b)\), multiply the resulting coefficient vector by
\[
 \binom{p_a}{j}\binom{p_b}{j}j!(-y)^j                                  \tag{9}
\]
and add it to the new table at \(\mathbf p-j\mathbf e_a-j\mathbf e_b\).

Indeed a matching extending an old configuration can select any \(j\) of its \(p_a\) open vertices in label \(a\), any \(j\) of its \(p_b\) open vertices in label \(b\), and any bijective pairing, since the operation adds the complete bipartite set of edges on those labels. These choices can use no determinant-selected or final-monomer or already matched vertex. The selected vertices cease to be open and every new matched edge has factor \(-y\). Counts (9) depend only on \(\mathbf p,j\), not the specific open vertices or determinant subset, justifying multiplication of the aggregate sum. Conversely in a new partial configuration delete every matching edge newly created by this edge-add; its two endpoints are made open in the old configuration, with all other states unchanged. Irredundancy makes the set of newly created edges disjoint from all previously available edges, so this decomposition is unique and the recurrence contains every configuration once. Matching edges selected at earlier operations are never reconsidered. The determinant transform does not alter these choices, and (8) holds.

### 4.4. Relabeling

Map each old open vector to the new one by adding counts over labels with the same image under \(\pi\). Apply the coefficient transformation (7) to each old entry and sum into the corresponding new entry. The underlying vertex subset, matching, and open set of each configuration are unchanged; only their label counts and label matrix change. Even if different old count vectors merge, the disjoint old configuration classes sum without duplication. This proves (8) again.

By induction every table is exact. At the root require \(\mathbf p=\mathbf0\), so every unmatched vertex is a final monomer. Take its constant minor coefficient \(I=J=\varnothing\). Then (3) contributes exactly its induced adjacency determinant, and (8) becomes precisely (1). Hence the computed integer is \(\mathcal F_G(y)\).

## 5. Complexity and no supplied expression

An open-count table has at most \((n+1)^k\) entries; each stores at most \(4^k\) integer coefficients. A disjoint union considers at most \((n+1)^{2k}\) pairs; an edge-add considers at most \(n+1\) choices of \(j\) per state, and a relabel is a linear transformation per state. The coefficient maps from Section 3 have cost \(2^{O(k\log(k+1))}\). Binomial factors in (9) can be precomputed exactly. Thus for fixed \(y\) the arithmetic count is at most
\[
  2^{O(k\log(k+1))} L^{O(1)} (n+1)^{2k+1}.
\]

All integer bit lengths are polynomial for \(0\le y\le n\). A minor coefficient \(c_{I,J}(C[S],U_S)\) is a single monomial coefficient in (2). Each matrix entry in (2) has the form a zero or one plus one variable \(X_{\ell(i),\ell(j)}\), because each vertex has exactly one label. The Leibniz expansion has at most \(|S|!\) permutations and at most \(2^{|S|}\) monomials per permutation, hence the absolute coefficient is at most \(n!2^n\). The number of configurations in (8) is bounded by \(2^{2n}(n+1)^n\): at most \(2^n\) each for \(S,O\), and at most \((n+1)^n\) ways to record a matching by partners, including the unmatched state. Each scalar weight has absolute value at most \((2n)^n n^{n/2}\) for \(n\ge2\), since \(w_i=y+d_i\le2n\). Thus the exact table values have \(O(n\log(n+1))\) bits. Intermediate arithmetic in our maps consists of products of at most two table coefficients with multiplication by binomial factors, and summing at most \(2^{O(k\log(k+1))}(n+1)^{O(k)}\) such terms from the explicit expressions; this introduces only \(O(k\log(k+1)+k\log(n+1))\) bits beyond their individual lengths. Consequently ordinary exact integer arithmetic yields the claimed bit complexity after absorbing polynomial factors in \(n,k,L\). No coefficient of an exponentially large symbolic matrix indexed by vertices is ever expanded in the algorithm: formula (2) is a state definition whose coefficient vector is propagated via (5)–(7).

For the entire polynomial evaluate at \(y=0,1,\ldots,n\) and interpolate exactly as in the companion [3]; its degree is at most \(n\), values and coefficients have polynomial bit length since there are at most \(2^{|E|}\) forests. Rational interpolation denominators are products of at most \(n\) integer differences between \(-n\) and \(n\), so the bit complexity remains polynomial in the indicated bound. The empty graph has polynomial one and can be handled separately.

For the version without a supplied expression, use the standard relations between rank-width and clique-width: a graph of clique-width bounded by a fixed constant has rank-width bounded by that constant, and one can obtain a bounded-width rank decomposition and constructed clique-width expression with a constant larger label bound in polynomial time for each fixed input bound, by Oum–Seymour/Oum's standard decomposition algorithms [4]. The polynomial exponent of our algorithm may grow with that larger constant, which is harmless for a fixed bounded-clique-width class. The main supplied-expression theorem does not rely on this algorithm.

The polynomial identity \(\mathcal F_G(y)=y^{c(G)}T(G;1+y,1)\) follows by the forest specialization of the classical Tutte subgraph expansion. Thus the theorem computes the whole \(y_T=1\) Tutte line in polynomial time on these classes. (We use \(y\) as a component weight, distinct from the second variable \(y_T\) of the Tutte polynomial.) It does not compute the full Tutte polynomial.

## References and scope

[1] F. V. Fomin et al., *Open Problems*, Dagstuhl Seminar Proceedings 08431, Moderately Exponential Time Algorithms (2008), pp.7–8; Yoshio Okamoto, "Forest Counting in Graph Classes", actual PDF https://drops.dagstuhl.de/storage/16dagstuhl-seminar-proceedings/dsp-vol08431/DagSemProc.08431.3/DagSemProc.08431.3.pdf .

[2] O. Giménez, P. Hliněný and M. Noy, *Computing the Tutte Polynomial on Graphs of Bounded Clique-Width*, SIAM J. Discrete Math. 20 (2006), 932–946; actual earlier WG manuscript https://www.fi.muni.cz/~hlineny/papers/cwtutte2-WG.pdf, Theorem 2.7 (cograph \(\exp(O(n^{2/3}))\) forest count), and their subexponential algorithm for full Tutte computation with bounded clique-width. Their unsigned forest component-size and multitype signature tables are prior. We use a different signed encoding for the forest specialization only.

[3] Companion, *Polynomial-time counting of unrooted forests in cographs: a signed Lagrange–Good determinant and matching identity*, 2027. Explicit two-state determinant rank-one cotree algorithm and formal Lagrange–Good derivation of (1). [Immutable published companion](https://github.com/blakestone-x/math/blob/32e061a033e4480b959f26e0722d8a8d44af8c51/Graph-Theory/OkamotoGimenezHlinenyNoy-ForestCountingCographs-ExactPolynomialTime-LagrangeGoodDeterminantMatching-20270101/paper.pdf). The sign-cancellation proof in §2 provides an independent derivation of the same universal identity.

[4] S. Oum and P. Seymour, *Approximating clique-width and branch-width*, J. Combin. Theory Ser. B 96 (2006), 514–528; S. Oum, *Approximating rank-width and clique-width quickly*, ACM Trans. Algorithms 5 (2008), Article 10. Standard rank-decomposition and clique-expression construction for fixed width, imported only for the no-expression consequence.

The determinant identity (1), its elementary sign cancellation, and the compact label-minor propagation combine into a polynomial-time algorithm for unrooted forest enumeration at every fixed clique-width. No first claim is made for rooted forests, ordinary matching counting, cograph recognition, rank-decomposition construction or general subexponential Tutte algorithms. The unrestricted unit interval problem, full Tutte polynomial, and a fixed-parameter (rather than XP) clique-width dependence remain outside the claim.

**Independent diagnostic and primary-source receipt.** The exact Node-compatible BigInt certificate `Okamoto-ForestCountingCliqueWidth-ExactLabelMinorDPCertificate-20270101.js` independently implements the minor transforms with complementary Laplace expansion and permutation signs (rather than the general polynomial substitution in the proof), uses deterministic seeded construction and tests 400 irredundant 3-expressions of orders one through ten at y=0,1,2,3 against direct evaluation of the signed identity. Actual result: PASS all 400. The full journal source [2], DOI https://doi.org/10.1137/050645208, author PDF https://web.mat.upc.edu/marc.noy/uploads/2013/05/Tutte-Clique-width.pdf, was directly inspected: printed p.933 Theorems 1.1–1.2 give subexponential full Tutte algorithms and explicitly state the polynomial full-Tutte question; printed p.937 Theorem 2.8 gives the cograph forest subexponential algorithm (numbered 2.7 in earlier WG version). For [4], Oum's actual author PDF https://mathsci.kaist.ac.kr/~sangil/pdf/2006approxfull.pdf , introduction p.2 Corollary directly provides the O(n^3)-time construction of a (8^k−1)-expression or certificate of clique-width exceeding fixed k, validating the expression-free consequence. This is an imported standard decomposition theorem.

**Cold proof and scoped prior check.** Root, discovery and prior independently cold reconstructed the 25,124-byte mathematical version, including the elementary cancellation, expression normalization, singular minor propagation, matching-state recurrences and bit complexity, with no gap. The 26,430-byte editorial version adds the exact diagnostic and primary-source receipt above; mathematics is unchanged. Fresh raw WRS 14,045 and AIRR 5,274 title/abstract/author records returned only WRS-P012208 (exposed forests in domination games), not this algorithm. Broad own repository aliases and current targeted searches found no matching polynomial-time unrooted forest algorithm on bounded-clique-width graphs; the full Tutte subexponential algorithm and prior matching/linear forest counting algorithms are distinct. These searches are scoped, not a universal priority guarantee.