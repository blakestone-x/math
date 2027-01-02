# Counting spanning trees with independent degree lists modulo a prime: the sharp prime-dependent degree thresholds

## Abstract

For a simple undirected graph \(G\), a specified independent vertex set \(X\), and arbitrary allowed tree-degree sets \(D_x\) for \(x\in X\), let \(N(G,X,D)\) be the number of spanning trees satisfying all the lists. Put \(\Delta_X=\max_{x\in X}d_G(x)\). For every fixed prime \(p\) the sharp threshold for computing \(N\bmod p\) is as follows: polynomial time through \(\Delta_X=4,3,2\) respectively for \(p=2,3,p\ge5\), and \(\mathrm{Mod}_p\mathrm P\)-complete (for the nonzero-residue decision form) at the next degree. The binary and exact-integer endpoints are explicitly imported from our preceding triple-phase theorem [T]. The new step is a characteristic-three paired exterior determinant: a degree-three constrained star contributes either forced paired vectors, one determinant-compatible optional vector, or zero. It yields an exact polynomial-time residue algorithm without randomized algebra. The ternary hardness and all larger-prime hardness follow from exact-cover and perfect-matching count transfers with invertible multiplicities. No claim is made for weighted ternary counts or prime powers.

## 1. Model and theorem

Input graphs are finite, simple, undirected. The set \(X\) is independent, and there are no degree constraints on the remaining vertices \(R=V(G)\setminus X\). Lists are arbitrary sets of integers. For a one-vertex graph use its unique empty-edge tree, subject to any degree-zero constraint; empty or disconnected inputs can be dealt with conventionally in polynomial time. For a connected graph with at least two vertices, discard degree zero and degrees exceeding the actual degree. If any resulting list is empty, the answer is zero. Let \(\mathrm{Mod}_p\mathrm P\) denote languages having a polynomial-time nondeterministic verifier whose number of accepting paths is nonzero modulo \(p\). All hardness below uses deterministic polynomial-time many-one reductions of this nonzero decision question; the exact residue is recovered from the reduction by multiplication with a known invertible scalar whenever the source has the displayed exact count transfer.

**Theorem 1.** For each fixed prime \(p\), the following table holds.
\[
\begin{array}{c|c|c}
 p&\text{polynomial-time residue computation}&
 \mathrm{Mod}_p\mathrm P\text{-complete nonzero-residue decision}\\\hline
 2&\Delta_X\le4&\Delta_X\le5\\
 3&\Delta_X\le3&\Delta_X\le4\\
 p\ge5&\Delta_X\le2&\Delta_X\le3
\end{array}
\]
All upper bounds allow arbitrary lists. All lower bounds hold for connected simple bipartite graphs with a specified independent constrained side, and a common two-element constraint list on that side. As usual a hardness statement does not establish unconditional separation of P from the indicated modular class.

The binary row and the exact integer algorithm at degree at most two are the preceding result [T]. We recall their scope in §5. Sections 2–3 prove the new characteristic-three result. Section 4 proves the odd-prime reductions independently.

## 2. Exact paired exterior expansion

Assume a connected graph with at least two vertices and nonempty reduced degree lists. Then \(R\ne\varnothing\), since \(X\) is independent. Fix a distinguished \(r\in R\), set \(q=|R|-1\), choose an order on \(R\setminus\{r\}\), and work over \(\mathbb F_3\). Let \(W\) have basis \(e_y\) for \(y\in R\setminus\{r\}\), with \(e_r=0\). For an edge \(yz\) in \(R\), put \(v_{yz}=e_y-e_z\) in either orientation.

We use the **ordinary** tensor product of exterior algebras, \(\mathcal A=\Lambda W\otimes_{\mathbb F_3}\Lambda W\), with multiplication
\[
(a\otimes b)(c\otimes d)=(a\wedge c)\otimes(b\wedge d).
\]
There is no additional Koszul sign between the two tensor factors. Its equal-bidegree part is commutative: switching homogeneous terms of degrees \((i,i),(j,j)\) yields the sign \((-1)^{2ij}=1\). Write \(V(v)=v\otimes v\), so \(V(v)V(w)=(v\wedge w)\otimes(v\wedge w)\). The coefficient of the standard top element \(\Omega\otimes\Omega\), where \(\Omega\) is the ordered basis wedge of \(W\), will be denoted \([\mathrm{top}]\).

For a nonempty set \(Y\) of neighbors of \(x\in X\), choose any anchor \(a\in Y\) and order its other vertices. Define
\[
 \omega(Y)=\bigwedge_{y\in Y\setminus\{a\}}(e_y-e_a).
\]
A different anchor and order changes at most the sign: the difference vectors are incidence columns of two spanning stars on \(Y\), and the unimodular change follows by subtracting one old difference from each of the others and changing the sign of the vector joining the two anchors. Thus \(\omega(Y)\otimes\omega(Y)\) is canonical, including \(Y=\{a\}\) where it equals \(1\otimes1\).

Define the local factor
\[
L_x=\sum_{\varnothing\ne Y\subseteq N_G(x),\ |Y|\in D_x}
             \omega(Y)\otimes\omega(Y).
\]
Then
\[
 N(G,X,D)\equiv
 [\mathrm{top}]\left(
 \prod_{yz\in E(G[R])}(1+V(v_{yz}))\prod_{x\in X}L_x
 \right)\pmod3.                                               \tag{1}
\]

**Proof.** Every term of the expansion corresponds to one actual edge subset \(F\) satisfying the local degree lists, with distinct original edges even if their contracted incidence columns coincide. The chosen anchor edges \(xa\) constitute a forest (each \(x\) contributes exactly one, and \(X\) is independent). Contract all these edges. The remaining chosen edges form a multigraph on \(R\), with one column \(v_{yz}\) per chosen unconstrained edge and one star difference \(e_y-e_a\) per additional chosen edge at \(x\). Its number of edges is \(|F|-|X|\). A selected term contributes to the top coefficient exactly if \(|F|-|X|=q\). In that event, its coefficient equals the square of the reduced oriented incidence determinant of the contracted multigraph. This determinant is \(+1\) or \(-1\) for a tree and zero otherwise: a cycle gives dependent columns, including parallel cycles, and an acyclic \(q\)-edge graph on \(q+1\) vertices is a tree whose determinant is computed by successive leaf expansion. The contraction of a prescribed forest preserves being a tree in both directions. Hence the squared determinant is exactly the indicator of the originally selected spanning tree, even over \(\mathbb F_3\). Summing over the original selected edge subsets proves (1). In particular we do not count different anchor choices. \(\square\)

## 3. Characteristic-three star factorization

We now assume \(\Delta_X\le3\). Each local factor reduces to a scalar, mandatory paired vectors, and optional factors \(1+\lambda V(v)\).

If an \(x\) has one neighbor, its factor is \(1\) or zero. For two neighbors \(y,z\), the degree-one term is \(2\) and the degree-two term is \(V(e_y-e_z)\). If degree one is allowed, factor out the nonzero scalar \(2\) and retain the optional factor \(1+2^{-1}V(e_y-e_z)\) if degree two is also allowed. Otherwise degree two is mandatory, or the answer is zero.

For three neighbors \(y_1,y_2,y_3\), put \(u_i=e_{y_i}\), \(a=u_1-u_3\), \(b=u_2-u_3\), and \(s=u_1+u_2+u_3=a+b\) in \(\mathbb F_3\). The possible degree-one term is \(3=0\). The degree-two term is
\[
 \sum_{i<j}(u_i-u_j)\otimes(u_i-u_j)
 =3\sum_i u_i\otimes u_i-s\otimes s=-V(s).                   \tag{2}
\]
The degree-three term is
\[
 (a\wedge b)\otimes(a\wedge b)=V(s)V(a),                       \tag{3}
\]
because \(s\wedge a=b\wedge a=-a\wedge b\) and the sign cancels in the two factors. Thus if only degree two among \(\{2,3\}\) is listed, the factor is \(-V(s)\); if only degree three is listed, it is \(V(s)V(a)\); if both are listed, it is
\[
 -V(s)(1-V(a)).
\]
If neither is listed the count is zero modulo three. These identities also hold when one neighbor is \(r\), as they are polynomial vector identities and \(e_r=0\). Consequently the entire expression (1) has a representation
\[
 C\prod_{i=1}^t V(w_i)\prod_{j=1}^m (1+\lambda_jV(v_j))        \tag{4}
\]
over \(\mathbb F_3\), with polynomially many vectors explicitly listed in dimension \(q\). The scalar \(C\) is computed from the local cases. The unrestricted edges simply give optional vectors of coefficient one.

If \(C=0\) or the mandatory \(w_i\) are dependent, the top coefficient vanishes. In the latter case their wedge is zero in both factors. Otherwise take the quotient \(U=W/\operatorname{span}(w_1,\ldots,w_t)\), of dimension \(d=q-t\), using Gaussian elimination. Choose any ordered quotient basis and lift it to a basis of \(W\) following \(w_1,\ldots,w_t\). The corresponding change of basis matrix has determinant in \(\mathbb F_3^\times=\{1,-1\}\), whose square is one. Hence no unrecorded scalar arises from the change of top basis. Wedging with all mandatory vectors kills every component along their span, so (4) is evaluated in the quotient by
\[
 N\bmod3=C\, [\mathrm{top}_U]\prod_{j=1}^m
       (1+\lambda_j V(\bar v_j)).
\]
Let \(B\) be the \(d\times m\) matrix with columns the quotient coordinates \(\bar v_j\). The ordinary Cauchy–Binet identity gives
\[
\begin{split}
 \det(B\,\mathrm{diag}(\lambda_j)\,B^\top)
 &=\sum_{\substack{J\subseteq[m]\\|J|=d}}
      \det(B_J)^2\prod_{j\in J}\lambda_j\\
 &= [\mathrm{top}_U]\prod_j(1+\lambda_j V(\bar v_j)).
\end{split}                                                   \tag{5}
\]
This also covers \(d=0\), with empty determinant one. It counts each subset once; no factorial from exterior expansion is divided out, which is important in characteristic three. The first equality is Cauchy–Binet over the field, and the second is the equal-bidegree exterior expansion with no Koszul cross signs. Thus a single determinant after mandatory-vector elimination computes the residue. All matrices have dimensions polynomial in \(|V|+|E|\), and all field arithmetic is constant size. This proves the middle upper bound in Theorem 1.

## 4. Exact-cover transfer and odd-prime hardness

For a \(d\)-uniform exact-cover instance \((U,\mathcal S)\) of distinct subsets (or labeled subsets, with distinct element incidences within each), construct a graph with unconstrained vertices \(R=U\cup\{h\}\) and a constrained vertex \(x_S\) for each set. Join \(x_S\) to \(h\) and precisely the elements of \(S\), and give every constrained vertex the list \(\{1,d+1\}\). This is simple and bipartite. If an element belongs to no set, the instance has zero covers and can be mapped to a fixed connected zero-answer graph of the required degree cap, for example a three-vertex path constrained at its middle to the same list \(\{1,d+1\}\) for \(d\ge2\). Otherwise the constructed graph is connected (with trivial empty cases handled directly).

A tree satisfying the lists chooses a set fully (all \(d+1\) corresponding edges) or leaves that vertex attached by exactly one edge. Two distinct fully chosen sets cannot share an element: the two stars then give a four-cycle through that element and \(h\). Every element must occur in some fully chosen set: if none of its adjacent vertices is fully chosen, the element and all its adjacent chosen leaves have no path to \(h\). Thus the fully chosen sets are an exact cover. Conversely every exact cover gives a connected acyclic union of the fully chosen stars, and every other constrained vertex can be attached to any of its \(d+1\) neighbors as a leaf, independently. In particular when \(|U|/d\) is an integer and \(|\mathcal S|\ge |U|/d\),
\[
 N(G,X,D)=(d+1)^{|\mathcal S|-|U|/d}\,\#\mathrm{XdC}(U,\mathcal S).       \tag{6}
\]
If these cardinality conditions fail the source count is zero, so use the fixed zero instance instead. This is the same transparent count transfer of [T]; it is repeated to establish the exact invertible scalar, not claimed anew.

### 4.1. Ternary lower bound

Take \(d=3\). Hunt, Marathe, Radhakrishnan and Stearns [HMRS, Thm.3.8] give a parsimonious reduction from 3SAT to X3C. Their theorem states parsimonious reductions, not merely NP-hardness. Consequently the nonzero count modulo \(3\) is \(\mathrm{Mod}_3\mathrm P\)-hard by the parsimonious verifier-to-3SAT reduction. Since \(4=1\bmod3\), (6) preserves the residue exactly. The graph degree of every normal constrained vertex is four; the common list is \(\{1,4\}\). For a known zero input, a fixed connected zero instance with this same list can instead be a path \(u-x-v\) constrained only at \(x\), whose degree two is forbidden. This proves the ternary lower bound. Membership follows by guessing a subset of actual edge labels exactly once, checking that it forms a spanning tree satisfying the lists, and accepting precisely those guesses.

### 4.2. All larger fixed primes

For every odd prime \(p\), the permanent of a matrix over \(\mathbb F_p\) is \(\mathrm{Mod}_p\mathrm P\)-hard in its nonzero-residue decision form, by Valiant's classical reduction [V], explicitly stated as Theorem 8 of [GS]. To avoid invoking any additional restriction of that theorem, here is an explicit conversion to a simple bipartite perfect-matching count. Given the \(n\times n\) matrix \(A\), make left/right original vertices \(a_i,b_j\); for entry residue represented by integer \(r_{ij}\in\{0,\ldots,p-1\}\), add \(r_{ij}\) internally disjoint length-three paths from \(a_i\) to \(b_j\), with all internal vertices fresh. There is no direct edge. In a perfect matching, each path either uses its middle edge (both endpoints not covered by this path) or its two outer edges (both endpoints covered by it); the two internal vertices force precisely these choices. The active paths therefore choose a permutation and one of the \(r_{ij}\) paths for each entry. Conversely each such choice uniquely fixes a perfect matching by filling the other paths with their middle edge. The perfect-matching count is exactly the ordinary integer permanent of \((r_{ij})\), hence the desired field permanent modulo \(p\). The graph is simple and bipartite, and since \(p\) is fixed, has polynomial size. No weighted or parallel-edge matching primitive is needed.

The two-element sets given by the edges of this graph form an X2C instance, with exact-cover count equal to perfect-matching count. Apply (6) with \(d=2\). If \(p\ge5\), the multiplicity \(3^{|\mathcal S|-|U|/2}\) is a unit. Hence the constrained spanning-tree count is nonzero modulo \(p\) exactly when the source permanent is nonzero. A known zero input can be mapped to the path with middle constrained list \(\{1,3\}\). Normal graphs have \(\Delta_X=3\), common list \(\{1,3\}\), and are connected simple bipartite. Membership is as before.

## 5. Relation to the exact and binary thresholds

The previously established exact-integer result [T, §7.1] counts spanning trees with arbitrary allowed lists and independent constrained vertices of degree at most two in polynomial time, substantially stronger than just a fixed-prime count. It suppresses each degree-two constrained star into a scalar leaf term and an optional reduced edge, handles vanishing scalars by forced-edge contraction, and evaluates a weighted Laplacian determinant. Thus reducing its ordinary integer output modulo any fixed prime gives the last-row upper bound.

The binary upper bound [T, §§2–4] likewise uses incidence exterior products, but in characteristic two one determinant, rather than its square, suffices because \(1=-1\). Local factors at degree four decompose into mandatory vectors and rank-two alternating factors; a Pfaffian (equivalently the appropriate characteristic-two determinant) gives the residue. Its binary \(\mathrm{Mod}_2\mathrm P\)-hardness already follows from a parsimonious X4C construction and (6) with \(d=4\), the factor \(5^a\) being odd. For a known zero source instance, the same fixed path with middle list \(\{1,5\}\) suffices. These two previously proved results are explicitly used here, not advertised as newly established again. The present ternary determinant and odd-prime consequences yield a single exact prime-dependent classification. 

The decisive contrast is that at degree three, the unweighted leaf term vanishes in characteristic three, and (2) is a single paired vector despite summing all three punctured stars. At degree three and larger primes that cancellation does not occur, and the exact-cover multiplicity makes the perfect-matching reduction invertible. At degree four the odd-prime cover multiplicity also becomes invertible modulo three, whereas binary parity retains a further local factorization. The classification is for unweighted counts and fixed primes; the degree-three factorization may fail with arbitrary individual edge weights, and its use over \(\mathbb F_3\) does not establish anything over \(\mathbb Z/3^t\mathbb Z\). 

## References and attribution

[T] Earlier team manuscript, *Sharp independent-vertex degree thresholds for exact counting, minimum-cost feasibility and parity of spanning trees* (January 2, 2027). Immutable parent https://github.com/blakestone-x/math/blob/aa6c40ce48a2c137ee6265f64e41d6e8144df8ae/Graph-Theory/CameronBerman-BojikianFirbasGanianHoangSzilagyi-HuntMarathe-IndependentDegreeSpanningTreeTripleThreshold-ExactCountOptimizationParity-20270102/proof.md ; relevant proof §§2–5, 7.1.

[HMRS] Harry B. Hunt III, Madhav V. Marathe, Venkatesh Radhakrishnan and Richard E. Stearns, *The Complexity of Planar Counting Problems*, SIAM J. Comput. 27 (1998), 1142–1167, DOI 10.1137/S0097539793304601; actual https://arxiv.org/pdf/cs/9809017 , Theorem 3.8 (PDF p.10), expressly includes a parsimonious 3SAT-to-X3C reduction.

[V] Leslie G. Valiant, *The complexity of computing the permanent*, Theoretical Computer Science 8 (1979), 189–201, DOI 10.1016/0304-3975(79)90044-6; actual https://www.cs.bu.edu/faculty/gacs/courses/cs535/papers/Valiant_permanent.pdf . For the fixed odd-characteristic modular hardness, see also Valiant, *Completeness classes in algebra*, STOC 1979, 249–261, DOI 10.1145/800135.804419, as explicitly cited in [GS, Theorem 8].

[GS] Daniel Grier and Luke Schaeffer, *Permanent Hardness from Linear Optics*, CCC 2018, LIPIcs 102, article 19; actual https://drops.dagstuhl.de/storage/00lipics/lipics-vol102-ccc2018/LIPIcs.CCC.2018.19/LIPIcs.CCC.2018.19.pdf , §4 Theorem 8 (PDF p.12) states Valiant's fixed-prime modular completeness for every prime other than two over precisely the prime field. 

The paired exterior tensor expansion is the elementary reduced-incidence determinant-square indicator and ordinary Cauchy–Binet, both classical; the new algebraic step is the specific characteristic-three three-neighbor star factorization and its induced sharp threshold. The earlier independent low-degree constrained spanning-tree work and stable-set interval optimization are credited in [T]. Independent prior and discovery cold HARD audits of the 18,155-byte mathematical source independently verified the degree-three tensor signs, quotient determinant normalization, exact Cauchy–Binet extraction and all exact-cover/odd-path reductions. Current exact public-source screening found no matching arbitrary-list modular theorem. Live full-record WRS 14,045 (05:43 UTC HTTP 200) and AIRR 5,340 (05:42 UTC HTTP 200) showed only the unrelated He integer complete/pseudoforest count already credited in [T]. Director independent current canonical gate also found no matching prime-dependent path beyond the credited triple-phase antecedent. Director cold HARD of the 19,618-byte version verified the ordinary tensor signs, ternary cancellation, quotient normalization, Cauchy–Binet and all exact-cover and odd-path reductions. All three independent audits complete.

Exact regression IndependentDegreeSpanningTreeMod3-PairedExteriorDeterminant-ExactRegression-20270102.js (2,853 bytes) compares direct enumeration of actual spanning-tree edge subsets with the local factorization and quotient determinant over F3. It passes 5,722 cases, including exhaustive one-star cases with all independently allowed lists and unrestricted edges up to four vertices on the other side, plus 1,400 varied generated cases with several constrained stars. This diagnostic supplements the proof and is not a substitute for it.
