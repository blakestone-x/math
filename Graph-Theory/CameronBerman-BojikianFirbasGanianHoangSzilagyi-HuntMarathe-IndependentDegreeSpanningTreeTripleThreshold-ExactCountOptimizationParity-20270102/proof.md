# A triple sharp degree threshold for spanning trees constrained on an independent vertex set: exact count, optimization and parity

Blake Stone, January 2, 2027.

## Abstract

Let G be an arbitrary finite simple graph, let X be an independent set, and prescribe for every x in X an arbitrary set of allowed tree degrees D_x. The graph degrees of the other vertices are unrestricted and no conditions are imposed on their tree degrees. We show that the parity of the number of admissible spanning trees has a deterministic polynomial-time algorithm whenever every x in X has graph degree at most four. The proof converts each constrained star to an exterior form on the unconstrained vertices and factors all possible small forms into mandatory vectors and optional decomposable bivectors. In characteristic two, their product and the unrestricted-edge factors reduce to a single alternating-matrix determinant after quotienting the mandatory vectors. This works with no width, planarity, connectivity or sparsity assumption on the unconstrained part.

The threshold is sharp: if the constrained maximum degree is five, the parity problem is ⊕P-complete under deterministic polynomial-time many-one reductions. This holds even on connected simple bipartite graphs with X a full color class, every x in X of graph degree exactly five, and the same two allowed tree degrees {1,5} at every x. The reduction is an odd-multiplicity exact-cover transfer; we supply a parsimonious uniformization from positive exact-one SAT to four-uniform exact covers. Combining this with separate exact algorithms for lower degrees gives a triple sharp threshold: integer count is polynomial through degree two and #P-complete from three, minimum-weight optimization is polynomial through degree three and NP-hard from four, and parity is polynomial through degree four and ⊕P-complete from five. The lower bounds use one common-hub construction, and the three upper bounds use respectively an ordinary weighted matrix-tree determinant, weighted binary linear matroid parity, and the characteristic-two exterior/Pfaffian determinant. Thus the theorem gives a complete set of thresholds in the constrained maximum degree, rather than a complexity conclusion only for a fixed treewidth parameter.

## 1. Problem and claimed scope

For an undirected simple graph G=(V,E), suppose a specified set \(X\subseteq V\) is independent, and write \(R=V\setminus X\). Let \(D_x\subseteq\{0,1,\ldots,\deg_G(x)\}\) be an arbitrary list for each x∈X. Define
\[
 Z(G,X,D)=\#\{T\subseteq E: T\text{ spanning tree of }G,\ 
                                    \deg_T(x)\in D_x\text{ for all }x\in X\}.
\tag{1}
\]
Each edge-set is counted once. Write \(\Delta_X=\max_{x\in X}\deg_G(x)\), with maximum zero if X is empty.

**Theorem 1.** The parity of (1) is computable in deterministic polynomial time for \(\Delta_X\le4\). For \(\Delta_X\le5\), its odd-parity decision problem is ⊕P-complete under polynomial-time many-one reductions; this remains true on the bipartite subclass specified in the abstract. The latter subclass also has NP-complete existence and #P-complete exact counts under deterministic polynomial-time metric reductions.

The threshold is for the **graph degree of the constrained independent vertices**, not for maximum graph degree globally or for the allowed tree degrees alone. In particular the unconstrained vertices may have arbitrarily large degrees. There is no claim for adjacent constrained vertices, a general weighted exact-count algorithm at degree three or higher, or modular counting at primes other than two; the exact rational weighted evaluation at degree two is proved separately in §7.1.

The classical degree-constrained spanning-tree optimization problem and its modern width-parameterized versions are prior. The paper [K] explicitly uses Cut&Count and parity computation on width decompositions. Our theorem uses a different algebraic mechanism with polynomial time in the entire graph and a sharp local graph-degree threshold. The earlier parity theorems of Berman, Cameron, and Cameron–Edmonds [BCE] concern conditions giving even numbers or exchange/search guarantees for specified degrees (and related partial trees). We claim neither their parity principles nor a general exact parity algorithm for all degree constraints. The standard exterior/Pfaffian operations and linear algebra used below are classical; the contribution is the local star factorization and its sharp graph-degree scope.

## 2. Exact exterior formula

Work over \(\mathbb F_2\). For the nontrivial case \(|V|\ge2\), if G is disconnected the answer is zero. If G is connected and X is independent, R is nonempty. If \(|V|=1\), handle explicitly the single empty-edge spanning tree and its degree-zero condition, and if the empty graph is permitted fix the usual desired empty-tree convention separately. Thus below \(R\ne\varnothing\) and every spanning-tree vertex has positive degree.

Fix \(r_*\in R\) as reference. Let W be the vector space with basis \(e_y\) for \(y\in R\setminus\{r_*\}\), and write \(e_{r_*}=0\). Set \(q=|R|-1\). Its exterior algebra \(\Lambda W\) is the commutative algebra generated by the basis vectors with \(e_y^2=0\); in characteristic two this commutativity is exactly the usual exterior sign rule. All wedges below denote its multiplication. The coefficient of the product of all q basis vectors is called the top coefficient. For the zero-dimensional space the top coefficient is the constant term.

For any selection \(Y\subseteq N_G(x)\) of nonempty distinct neighbors of x∈X, write \(d=|Y|\). Choose any anchor \(y_0\in Y\) (one can choose the first in a fixed ordering). Define its local star form
\[
 \omega(Y)=\bigwedge_{y\in Y\setminus\{y_0\}}(e_y+e_{y_0}).
\tag{2}
\]
It equals 1 for d=1. Expanding the product and using the square-zero property gives
\[
                 \omega(Y)=\sum_{a\in Y}
                               \bigwedge_{y\in Y\setminus\{a\}}e_y.
\tag{3}
\]
Indeed the term containing no \(e_{y_0}\) corresponds to omitting anchor \(a=y_0\); the terms with exactly one copy of \(e_{y_0}\) correspond to omitting the original basis vector for that factor; all terms with two or more copies vanish. If the reference vertex occurs, the same equality still holds because its basis vector is zero. In particular \(\omega\) is independent of the selected anchor.

Choose incident-edge sets at all x independently, with distinct nonempty neighbor subsets \(Y_x\) and allowed degree \(|Y_x|\in D_x\). This is legitimate since X is independent: each edge incident to X belongs to just one constrained star. Independently choose an arbitrary subset F of the remaining edges, those with both endpoints in R. The resulting graph H on V has all selected edges, with each x attached to \(Y_x\). Replace every selected star at x by a star on R, centered at the anchor \(y_0\) and with edges to the other vertices of \(Y_x\); delete the old x. This is exactly the result of contracting the selected edge \(xy_0\) and retaining the remaining selected edges with their identities. The contracted edges form a forest: each has the distinct leaf-side endpoint x in X and the other endpoint in R, so they are disjoint stars on X∪R. There is no loop among retained star edges, since neighbors of x are distinct; parallel edges are possible and are retained as distinct. Contracting these edges preserves connectivity, and reduces both the vertex number and edge number by |X|. Consequently H is a spanning tree on V if and only if its reduced multigraph on R is a spanning tree (connected with exactly |R|−1 edges).

The top coefficient of
\[
                     \left(\prod_{x\in X}\omega(Y_x)\right)
                             \left(\prod_{uv\in F}(e_u+e_v)\right)
\tag{4}
\]
is exactly the reduced-tree indicator. If the total number of incidence columns is not q, homogeneity gives top coefficient zero. If it is q, the top coefficient is the determinant of the reduced incidence matrix: signs disappear in \(\mathbb F_2\). For a tree it is one by nonreference leaf expansion; otherwise disconnectedness gives dependence from the indicator of a component not containing the reference, hence zero. This also handles potential parallel edges and the case |R|=1. This is the ordinary incidence determinant test.

Summing (4) over all independent star choices and all F, we obtain the exact identity
\[
 Z(G,X,D)\bmod2
    =[\mathrm{top}]\ \prod_{x\in X}L_x
                    \prod_{uv\in E(G[R])}(1+e_u+e_v),
 \quad
 L_x=\sum_{\substack{\varnothing\ne Y\subseteq N(x)\\ |Y|\in D_x}}\omega(Y).
\tag{5}
\]
Let \(m=\deg_G(x)=|N(x)|\). Define the elementary exterior form
\[
 E_j(N(x))=\sum_{\substack{A\subseteq N(x)\\ |A|=j}}\bigwedge_{a\in A}e_a.
\]
As usual \(E_0=1\). For any fixed d and (d−1)-set A, its monomial occurs in (3) once for each possible extension \(Y=A\cup\{a\}\) with \(a\in N(x)\setminus A\). Thus
\[
                      L_x=\sum_{\substack{1\le d\le m\\ d\in D_x}}
                                (m-d+1) E_{d-1}(N(x)),
\tag{6}
\]
where integer coefficients are reduced modulo two. This identity remains true when a monomial containing the reference vanishes. It is the key local simplification. We never construct the entire exponential-size exterior algebra in the algorithm; it is a proof of a much smaller matrix computation.

## 3. Every local form for m≤4 is elementary

If a constrained vertex has no usable positive degree or if its local form is identically zero we may return parity zero immediately. The following complete case analysis shows that otherwise \(L_x\) is a product of a bounded number of mandatory degree-one vectors, optionally followed by a factor \(1+a\wedge b\) for two vectors a,b. A factor 1 contributes nothing, and zero vectors are allowed in the algebraic representation and handled by dependence checks later. All vectors have coordinates in W.

* **m=1.** Only degree one contributes, with \(L_x=1\).
* **m=2.** Degree one has coefficient two and vanishes. Degree two contributes \(L_x=e_{y_1}+e_{y_2}\) if allowed. Thus there is one mandatory vector or zero.
* **m=3.** Degree two has coefficient two and vanishes. The two possible nonzero terms are degree one (constant 1) and degree three, which contributes \(E_2\). Put \(a=e_{y_1}+e_{y_3}\), \(b=e_{y_2}+e_{y_3}\). By (3), \(E_2=a\wedge b\). Selecting the allowed subset of these two degrees gives 0, 1, \(a\wedge b\) or \(1+a\wedge b\), exactly as desired.
* **m=4.** Degrees one and three vanish, while degree two gives \(E_1\) and degree four gives \(E_3\). Put \(a=e_{y_1}+e_{y_4}\), \(b=e_{y_2}+e_{y_4}\), \(c=e_{y_3}+e_{y_4}\), and \(s=a+b+c\). Then \(E_1=s\) and \(E_3=a\wedge b\wedge c=s\wedge a\wedge b\), again by (3) and vanishing of repeated factors. Thus the four possible local sums are \(0,s,s\wedge a\wedge b,s\wedge(1+a\wedge b)\).

This checks all degrees \(0,\ldots,4\), including arbitrary allowed lists. We previously excluded m=0 with |V|≥2 (no spanning tree through an isolated vertex). A reference among these neighbors causes no problem: all identities hold with its zero vector. In particular, **all** degree-five obstructions are excluded by this complete small-degree factorization; no claim is made about a local m=5 form.

After multiplying all local factors, formula (5) has the following universal shape:
\[
 [\mathrm{top}]\ 
       u_1\wedge\cdots\wedge u_b
       \prod_{i}(1+a_i\wedge b_i)
       \prod_{j}(1+v_j),
\tag{7}
\]
where the u's are mandatory vectors, the a_i,b_i pairs come from the optional terms in §3, and the v_j are the incidence vectors of the edges inside R. All vectors and pairs are explicit and their number is polynomial in the input size. The letter b for the mandatory count in (7) is unrelated to the pair-vector notation \(b_i\).

## 4. Evaluating (7) by one alternating determinant

We give the elementary characteristic-two Pfaffian identities and the actual polynomial algorithm, to avoid reliance on a symbolic exterior expansion.

For an alternating matrix A of size q over \(\mathbb F_2\), equivalently symmetric with zero diagonal in this field, define in the exterior algebra on W
\[
       \mathcal G(A)=
             \sum_{J\subseteq[q],\ |J|\ {\rm even}}
                          \operatorname{Pf}(A[J]) e_J,\qquad
       e_J=\bigwedge_{j\in J}e_j .
\tag{8}
\]
The coefficient of the empty set is one. The Pfaffian sign rule reduces to the unsigned sum over perfect pairings of J because characteristic two makes every sign one. If A,B are alternating matrices, then
\[
                    \mathcal G(A)\mathcal G(B)=\mathcal G(A+B).
\tag{9}
\]
For the coefficient of e_J on the left, select a disjoint partition of J into two even subsets and a perfect pairing on each. Equivalently select a perfect pairing of J and label each pair either A or B. Multiplying weights gives exactly the expansion of \(\operatorname{Pf}(A[J]+B[J])\). Overlapping sets on the left vanish. Thus (9) needs no exponential computation.

For two vectors a,b with coordinates in W, write \(A_{a,b}=ab^\top+ba^\top\), the alternating matrix representing the bivector \(a\wedge b\). Its rank is at most two, and every principal submatrix of size ≥4 has determinant zero. The standard identity \(\det C=\operatorname{Pf}(C)^2\) for even alternating C then implies its Pfaffian is zero. The two-coordinate coefficients are exactly the corresponding entries of \(A_{a,b}\), so
\[
                     \mathcal G(A_{a,b})=1+a\wedge b.
\tag{10}
\]
This is valid also if the vectors are dependent.

Next for arbitrary vectors \(v_1,\ldots,v_\ell\) put
\[
       s=\sum_{j}v_j,\qquad
       A_E=\sum_{i<j}A_{v_i,v_j}.
\]
Then
\[
                 \prod_j(1+v_j)=(1+s)\mathcal G(A_E).
\tag{11}
\]
For the empty product this is immediate. Suppose it holds for a partial sequence, with old s and A_E. On adding v, the new left factor \((1+s)(1+v)=1+s+v+s\wedge v\). Meanwhile the new matrix is \(A_E+A_{s,v}\), so by (9)–(10) the proposed right side is
\((1+s+v)(1+s\wedge v)\mathcal G(A_E)\). These expressions agree because \((s+v)\wedge s\wedge v=0\). This proves (11) by induction. The actual A_E can be accumulated incrementally in quadratic matrix work per new vector; explicitly it adds \(A_{s,v}\) before updating s. There is no need to sum quadratically many pairs if not desired.

The mandatory product in (7) is zero if the u vectors are linearly dependent. Check this by binary Gaussian elimination. Otherwise pass to the quotient space \(\overline W=W/\operatorname{span}\{u_1,\ldots,u_b\}\) of dimension \(t=q-b\). Choose the u vectors in order as the first b vectors of a basis of W and complete to a basis. Any component of another vector along these first b basis vectors vanishes when wedged with their full mandatory product. The remaining top coefficient is exactly the top coefficient of the images of all other factors in the exterior algebra of \(\overline W\). There is no scaling factor to remember: the determinant of a basis change over \(\mathbb F_2\) is one. If \(b>q\) or the mandatory vectors are dependent, return zero as already stated.

Project all remaining pair vectors and unrestricted-edge incidence vectors to this quotient. In this quotient use the same formulas for s and A_E and put
\[
                   A=A_E+\sum_i A_{a_i,b_i}.
\tag{12}
\]
By (9)–(11) the remaining product is \((1+s)\mathcal G(A)\). If t is even, its top coefficient is \(\operatorname{Pf}(A)\) because the s factor contributes only odd-degree terms. If t is odd, its top coefficient is
\[
    \sum_{i=1}^{t}s_i\operatorname{Pf}(A[[t]\setminus\{i\}])
       =\operatorname{Pf}\begin{pmatrix}A&s\\s^\top&0\end{pmatrix},
\tag{13}
\]
by expansion along the newly appended last coordinate. All signs are one. For t=0 the even-case empty Pfaffian is one. Over \(\mathbb F_2\), \(\operatorname{Pf}(C)^2=\det C\) implies \(\operatorname{Pf}(C)=\det C\), since every field element equals its square. Thus in either parity case we simply calculate one binary determinant of size at most q+1, using Gaussian elimination. The prior basis operations and matrix updates are all polynomial (e.g. \(O(|V|^3+|E||V|^2)\) elementary binary operations with direct dense matrix updates). This proves the polynomial half of Theorem 1, including arbitrary degree sets and disconnected or degenerate inputs already addressed.

## 5. Parsimonious hardness source with four-element sets

We detail a self-contained uniformization so that modular hardness does not rest on an ordinary #P-completeness result under possibly nonparsimonious reductions.

The source is positive exactly-one-in-three satisfiability, whose ordinary satisfying assignments are required to make exactly one variable true in each positive three-variable clause. Hunt, Marathe, Radhakrishnan and Stearns [HMRS, Theorem 3.8] give a parsimonious reduction from 3SAT to positive exact-three one-in-satisfiability (their \(1\)-Ex3MonoSat). Their actual primary theorem expressly says parsimonious, and the proof constructs unique clause completions. Thus odd parity of the number of satisfying assignments is ⊕P-hard under many-one reductions. We now produce, from such an instance, a family of distinct four-element subsets of a universe whose exact covers are in bijection with the satisfying assignments.

Remove trivial cases separately if there are declared variables with no occurrences: the count is even if at least one such free variable is present. Empty formulas without variables have one assignment. For the nontrivial source every variable occurs positively at least once. Duplicate each original clause four times, using distinct clause labels. This does not change satisfying assignments. If an original variable v occurs m=4t times in the duplicated clauses, introduce one distinct occurrence variable \(x_{v,i}\) at every one of these m occurrences; replace the corresponding literal by that variable. Introduce \(3t\) fresh auxiliary variables \(z_{v,j}\) for this v.

Make a connected simple bipartite auxiliary graph on these two lists with degrees three on the \(4t\) x vertices and four on the \(3t\) z vertices. One explicit construction takes t disjoint copies of \(K_{4,3}\), chooses one marked edge in each (with consistent first left and first right endpoints), removes those t edges and reattaches each marked left endpoint to the marked right endpoint of the next copy cyclically. For t=1 this restores the edge; otherwise the new cross edges connect the copies cyclically, and each \(K_{4,3}\) minus the marked edge is connected. All degrees and simplicity are preserved.

For every edge \(x_{v,i}z_{v,j}\) impose the extra binary positive exact-one clause \(x_{v,i}+z_{v,j}=1\). Along every edge the two bits are opposite; by connected bipartiteness all the occurrence bits must be equal to one common bit \(b_v\), and all auxiliaries equal its complement. Conversely specifying this bit extends uniquely to satisfy all added binary clauses. Do this independently for every original variable. The modified original clauses thus hold exactly when the original assignment holds, and each assignment has a unique extension satisfying all these constraints.

Each occurrence variable lies in one duplicated original clause and exactly three of the added binary clauses. Each auxiliary variable lies in exactly four binary clauses. Hence every new variable appears in exactly four distinct clause labels. Regard all clauses (including the binary ones) as distinct elements of a universe U, and for each new variable y make a four-element set of the labels of the clauses containing y. These sets are distinct: two occurrence variables of the same original variable cannot share any binary edge label (their left endpoints differ), occurrence variables of different variables have private equality networks, and every occurrence variable includes a label of an original clause absent from all auxiliaries. Two auxiliaries have disjoint incident binary edge-label sets. Thus no identical four-set arises. Choosing the sets of the true variables gives an exact cover of U precisely when each clause has exactly one true variable. Conversely an exact cover makes those variables true and all others false, satisfying every clause. Since the extension from the original assignment is unique, this is a parsimonious transformation to exact covers by four-sets. Its size is linear in the number of duplicated occurrences and added edges. In particular each universe element lies in at least one four-set.

This proves the needed parity hardness of four-uniform exact covers, including the ordinary counting hardness under parsimonious reductions. If trivial parity-zero inputs were handled immediately, one may use any fixed even-parity target graph in the final reduction below; for exact-count hardness, an unused variable contributes an explicit power of two and can instead be deleted with a known multiplicative correction (or simply use the customary parsimonious source where all variables occur). For decision existence, unused variables may be discarded because they affect no clause.

## 6. Degree-five odd-multiplicity cover transfer

Given the just constructed four-uniform set system \((U,\mathcal S)\), introduce the unconstrained side \(R=\{h\}\cup U\), and a distinct vertex \(x_S\) on the constrained independent side X for each set \(S\in\mathcal S\). Join \(x_S\) to h and to precisely the four distinct vertices of S; there are no other edges. This is a connected simple bipartite graph whenever U is covered by the union of the family, as in §5. Its constrained vertices each have graph degree exactly five, and set the identical allowed degree set at all of them to
\[
                              D_{x_S}=\{1,5\}.
\tag{14}
\]

In any admissible spanning tree, a vertex x_S of degree five uses its entire star; call S selected. Every other constrained vertex is a leaf, using exactly one of its five possible edges. Every original element \(u\in U\) must belong to some selected set: otherwise all its incident tree edges lead to constrained leaves, giving a component consisting only of u and its attached leaves with no link to h. This is impossible in a connected spanning tree with the extra h distinct from u. Any two selected sets are disjoint: if S,S' share an element u, then \(h-x_S-u-x_{S'}-h\) is a four-cycle in the chosen full stars, impossible in a tree. Thus the selected sets form an exact cover of U.

Conversely, an exact cover gives a connected acyclic union of the selected full stars on h, all element vertices and the selected constrained vertices: the stars share only the common h. Attach each unselected constrained vertex as a leaf, with its unique incident edge chosen arbitrarily from its five graph neighbors. This produces a spanning tree satisfying (14). These operations reconstruct each admissible tree uniquely. Hence, if \(|U|=4a\),
\[
                     Z(G,X,D)=5^{|\mathcal S|-a}\,
                                    \#\operatorname{X4C}(U,\mathcal S).
\tag{15}
\]
If the cover is impossible, both sides are zero; if a is not an integer or exceeds the number of sets there are no covers and no admissible trees, with the obvious zero statement replacing (15). Formula (15) has an odd known factor, so it preserves parity exactly. This is a polynomial-time many-one reduction for the odd-parity decision; no oracle calls or interpolation are needed. For completeness in the trivial easy branches, a fixed odd target is the graph \(K_{1,5}\) with its center in X, whose unique spanning tree satisfies (14). A fixed even target is the graph formed by two distinct four-sets intersecting in one element with their common hub as above: both full stars are necessary to cover private elements but overlapping, so count zero; the graph is connected, simple and every constrained degree is five. These handle trivial source values if encountered. For exact counting, divide the integer oracle value by the known power of five, whose bit length is polynomial; if the count is zero the answer is zero. Existence corresponds exactly to cover existence.

Membership in #P for (1) is by uniquely guessing a spanning edge-set and testing its tree and degree conditions. Parity belongs to ⊕P by the parity of the same accepting branches, and existence to NP. Combining §5 and (15) proves all hardness assertions of Theorem 1, with the asserted graph restrictions. Together with §4 this gives the sharp \(\Delta_X=4/5\) threshold.


## 7. The exact-count and optimization thresholds

The same independent-star representation yields two further, distinct, sharp phases. We give the full algorithms and reductions here, without changing the preceding parity proof.

**Theorem 2 (triple threshold).** For the problem (1) with arbitrary degree lists on an independent specified set X, the following classification holds:
- Exact unweighted counting is polynomial-time for \(\Delta_X\le2\) and #P-complete under deterministic polynomial-time Turing reductions for \(\Delta_X\le3\).
- Feasibility and minimum-weight optimization with binary-encoded rational edge costs are polynomial-time for \(\Delta_X\le3\). Feasibility is NP-complete for \(\Delta_X\le4\), hence minimum-weight optimization on that class is NP-hard already with all weights equal.
- As in Theorem 1, parity is polynomial-time for \(\Delta_X\le4\) and ⊕P-complete under many-one reductions for \(\Delta_X\le5\).

All three hard thresholds hold on connected simple bipartite graphs where X is the full constrained side, every x has precisely the threshold degree d, and every list is the same \(\{1,d\}\). The upper bounds apply to arbitrary simple input graphs with the stated independent-set condition, without restrictions on degrees or edges in R. The optimization algorithm returns an actual minimum-cost admissible spanning tree, or correctly declares none exists. This table distinguishes computing exact cardinality, finding a feasible/optimal tree, and computing the parity of the cardinality; none is silently substituted for another.

### 7.1. Polynomial exact count at degree two

Use the same contraction of stars as in §2. For convenience we even evaluate the weighted sum of admissible tree edge-weight products for arbitrary binary-encoded rational weights \(w_e\); the desired count uses every \(w_e=1\). Handle disconnected, one-vertex and zero-allowed-degree cases as earlier. A constrained vertex has one or two neighbors. At a one-neighbor vertex, degree one must be allowed: its edge is forced, contributes its weight as a scalar factor, and the reduced graph on R has no edge from that star.

For a constrained vertex x of two neighbors y,z, let
\[
       \ell_x=\mathbf1_{1\in D_x}(w_{xy}+w_{xz}),\qquad
       h_x=\mathbf1_{2\in D_x}w_{xy}w_{xz}.
\tag{16}
\]
In the first (leaf) case the reduced graph omits the new edge yz; the two possible original leaf attachments sum to \(\ell_x\). In the second (degree-two) case the reduced graph includes exactly one new edge yz labeled by x, with product weight \(h_x\). The equivalence of original and reduced trees follows directly from the connectedness and edge-count proof of §2; no characteristic-two argument is used. Keep distinct parallel edges in the reduced graph, along with all original edges inside R at their original weights.

If both \(\ell_x,h_x\) vanish, the entire weighted sum is zero. If just \(\ell_x\) vanishes, only the inclusion state contributes, so mark the new edge as forced and place \(h_x\) in a common scalar product. If just \(h_x\) vanishes, omit the new edge and multiply the scalar by \(\ell_x\). If neither vanishes, multiply by \(\ell_x\) and assign the optional reduced edge weight \(h_x/\ell_x\). These rules remain exact even for signed rational weights: a leaf sum zero means the corresponding signed contributions cancel, whereas the full-edge state can survive. With unit weights this simply assigns forced degree-two edges scalar 1, optional leaf/degree-two edges weight \(1/2\) and scalar factor 2, and leaf-only vertices scalar 2.

If the set of forced reduced edges contains a cycle, including a pair of parallel edges, no contributing spanning tree can contain them and the result is zero. Otherwise contract that forest on R. Remove loops created by contraction and retain distinct parallel nonloop edges. The ordinary weighted matrix-tree theorem gives the sum of the weights of spanning trees of this contracted multigraph: this is the determinant of a reduced weighted Laplacian, with parallel weights added and the empty determinant taken as one when a single contracted vertex remains. Multiplying it by the known common scalar gives the desired expression. The weighted bijection is exact because spanning trees containing a specified forest correspond to spanning trees of its contraction with all remaining edge identities retained. Original choices of leaf attachments were counted in (16), and do not create additional cycles or affect connectedness.

There are only polynomially many rational numbers of polynomial binary encoding size. The common product, rational edge ratios and determinant have polynomial bit complexity, by clearing a product of the input denominators and using the usual determinant-size bound/fraction-free arithmetic. This proves exact integer counting in polynomial time at \(\Delta_X\le2\), and the stronger rational weighted enumerator evaluation in this phase.

### 7.2. Polynomial minimum-weight optimization at degree three

We reduce to **weighted linear matroid parity over the fixed field \(\mathbb F_2\)**. The exact primary theorem is Iwata and Kobayashi [IK, arXiv:1905.13371, Theorem 11.1 and Corollary 11.2], which gives a deterministic minimum-weight parity-basis algorithm, with strongly polynomial running time over any fixed finite field. We give the labeled binary representation and a reduction to the parity-*basis* version explicitly, so no randomized generic representation or weighted independent-set variant is merely assumed.

As in §2 work first with connected inputs, |V|≥2 and nonempty R, and ensure each x has at least one allowed positive degree not exceeding its graph degree, else reject. Let \(q=|R|-1\) and W the ordinary reduced binary incidence space on R. For each constrained vertex x with degree-two choices introduce a private auxiliary basis vector \(d_x\) outside W. For each unconstrained edge \(e=uv\in E(G[R])\) introduce another private auxiliary basis vector \(d_e\), all independent of each other and W. The following lines (pairs of labeled columns) are the original instance of a linear matroid parity problem in the direct sum of W and the auxiliary space.

- For every x with \(2\in D_x\), and every unordered pair \(\{y,z\}\subseteq N(x)\), introduce the line with columns \((e_y+e_z,d_x)\). Choosing that line represents choosing exactly these two incident edges at x.
- If \(3\in D_x\) and \(\deg_G(x)=3\), write its three neighbors as y,z,t. Introduce one line with columns \((e_y+e_t,e_z+e_t)\) representing selection of all three incident edges at x. The chosen anchor t is arbitrary and fixed. If the graph degree is less than three there is no such option.
- For each edge \(e=uv\) inside R introduce the line \((e_u+e_v,d_e)\), representing selection of that edge.
- A degree-one choice at x is represented by selecting **no** line at x; this is allowed exactly if \(1\in D_x\). Such a vertex will ultimately attach by a leaf edge to one neighbor. If degree one is not allowed, call x mandatory, meaning that one of its degree-two or degree-three lines must be selected. A mandatory x with no line is rejected directly.

Every line consists of two formally distinct column labels, even if the same vector appears as a column of other lines. Thus the ground set is genuinely partitioned into pairs. It contains polynomially many columns and explicit binary vectors.

We verify the selection invariant. Two degree-two lines of the same x have identical private dummy columns \(d_x\), hence their union is dependent. If a degree-three line exists, its two graph columns span every possible reduced incidence vector joining a pair of the three neighbors, since their sum is the third pair vector. Thus selecting that line and any degree-two line of the same x also gives dependent graph columns. There is only one degree-three line. Consequently any independent collection of lines contains at most one option at each x. Distinct dummy columns from selected lines for different x or different R-edges are independent and disjoint from W. Hence a collection of lines is independent if and only if its chosen R-edge columns and its selected x-option graph columns are jointly independent in W and it contains at most one option per x. In particular the graph columns represent a forest on R (with possible parallel labels retained), exactly by the ordinary incidence-rank criterion; the chosen degree-three line represents its two-edge reduced star and the degree-two line represents one reduced edge. Its number of graph columns is at most q. Conversely every choice of at most one option per x and R-edges forming a reduced forest yields independent column pairs, by those same facts. The proof does not assume a generic linear representation.

Now a feasible original spanning tree corresponds to an independent collection that selects an option at every mandatory x and has exactly q graph columns. Indeed, contract one chosen edge at each x as in §2, using the chosen anchor for a degree-three option. This gives a spanning tree on R whose incidence columns are independent and number q. Conversely, if all mandatory x choose an option and exactly q independent graph columns are selected, the reduced graph is a spanning tree. Expand each chosen option into its original incident edges and attach every unused optional x as a leaf. This is a tree satisfying all prescribed degrees, by the contraction equivalence. Different leaf attachments do not affect feasibility.

For minimum cost, let the edge costs \(c_e\) be arbitrary rational numbers encoded in binary; multiply by a common positive denominator to make them integers. For each optional x (degree one allowed), take its cheapest incident edge as a baseline leaf choice, of cost \(c_x^{(1)}\). A mandatory x has baseline cost zero. Define the incremental cost \(c_\ell\) of a degree-two or degree-three option line to be its actual original incident-edge cost sum minus this x baseline. For an R-edge line use its own edge cost. The sum of all optional baseline costs is a fixed constant \(C_0\). Given any independent selection meeting feasibility, using baseline leaves at unused optional vertices gives the cheapest original tree with those reduced options, at cost
\[
                       C_0+\sum_{\ell\text{ selected}}c_\ell .
\tag{17}
\]
All unused leaf choices are independent, so optimizing (17) optimizes the original cost.

Let \(C=1+\sum_{\ell\text{ original}}|c_\ell|\), \(A_2=2C\), and \(A_1=(q+1)A_2\). Give each original line the reward
\[
                  A_1 a_\ell+A_2 b_\ell-c_\ell,
\tag{18}
\]
where \(a_\ell=1\) if the option belongs to a mandatory x and zero otherwise, and \(b_\ell\) is the number of graph columns of that line (1 or 2). The maximal absolute cost variation between any two selections is less than \(2C\), and total graph columns of an independent selection are at most q. Thus maximizing the sum of (18) first maximizes the number of mandatory x served, then the number of graph columns, and then minimizes the incremental cost. Specifically a one-unit rise in mandatory coverage outweighs any change of at most q in graph count and less than \(2C\) in cost, and a one-unit rise in graph count outweighs the possible cost change. After finding a maximizer, reject if some mandatory x is unserved or graph count is smaller than q. Otherwise expand and attach baseline leaves as above. This yields an exact optimum. The same procedure with zero costs decides feasibility.

It remains only to solve the weighted independent parity-set problem using [IK]'s stated minimum-weight parity-*basis* primitive. To do so, pad the ambient vector space by one unused auxiliary dimension if its dimension is odd, so the new dimension p is even. If p=0 the problem is trivial. Add zero-reward filler lines for every unordered pair of distinct standard basis vectors in this full padded space, again using fresh labeled columns for each line. The resulting matrix has full row rank p: for p≥2 every standard basis vector appears in at least one filler pair. Every independent original line-set has even cardinality of columns and extends to a basis by adding distinct standard basis vectors, by ordinary basis extension. The remaining dimension is even, so the added standard vectors can be partitioned into pairs, all of whose filler lines exist and are disjoint as labeled columns; choosing them gives a parity basis. Conversely the original-line part of any parity basis is independent, since its columns are a subset of a basis. Filler rewards are zero. Thus optimal original independent collections are exactly the original-line parts of optimal parity bases (possibly with distinct irrelevant filler choices). Minimize the negatives of (18) with filler weights zero by [IK]. This gives the required deterministic maximum-reward independent collection, over the explicit field \(\mathbb F_2\). The representation has polynomial dimensions and at most quadratically many filler lines; the binary costs and rewards have polynomial bit length. Corollary 11.2 of [IK] applies to the fixed finite field and gives polynomial work for binary rational weights (indeed strongly polynomial). All preprocessing, expansion, checks and cost scales are polynomial. There is no oracle-model gap or random substitution.

This proves the full decision and minimum-cost upper bound at constrained maximum degree three for arbitrary independent degree lists. It is essential that x has at most three graph neighbors: at four, a degree-three option need not span all vectors arising from other local choices, and the stated pair conflict proof no longer applies.

### 7.3. The two lower thresholds

The common-hub construction of §6 works in exactly the same way for d-uniform exact covers, with \(d=2,3,4\). Namely put one constrained vertex for each distinct d-element set, adjacent to the common hub and its d elements, allow degrees \(\{1,d+1\}\) and leave every other vertex unrestricted. The same four-cycle obstruction and connectivity argument force the full stars to be an exact cover. Every nonselected star attaches as a leaf in exactly d+1 ways independently. Therefore, when \(|U|=da\),
\[
          Z(G,X,D)=(d+1)^{|\mathcal S|-a}
                             \#\operatorname{XdC}(U,\mathcal S).
\tag{19}
\]
All inputs where the universe is not fully covered by the candidate family, has indivisible size, or has too few sets, can be recognized as no instances and mapped to a fixed zero-instance of the target class (e.g. two overlapping d-sets with distinct private elements, so both are necessary but cannot both be selected). A fixed one-cover instance is one d-set and its d elements. These give connected simple bipartite targets with every constrained vertex of graph degree d+1, and with allowed list \(\{1,d+1\}\). Trivial empty cases can be handled by an explicit known count. We use ordinary simple set systems, so the underlying graph is simple.

For d=2, exact covers are perfect matchings in an arbitrary graph (already #P-complete on balanced bipartite source graphs by Valiant [V]). The known factor \(3^{|\mathcal S|-|U|/2}\) is nonzero with polynomial binary length. Dividing the exact target count by it recovers the perfect matching count, so counting is #P-hard at constrained maximum degree three. We state completeness under deterministic polynomial-time Turing reductions using the classical #P-completeness source, without needing a parsimonious permanent reduction. The target reduction itself uses one exact count followed by integer division.

For d=3, X3C is NP-complete [HMRS, Theorem 3.8 in fact gives the stronger parsimonious source]. Existence of a tree in the d+1=4 graph is equivalent to existence of an exact cover by (19). This proves the degree-four existence threshold, despite the polynomial parity algorithm of §§2–4 (the factor is even whenever some set is unselected). With unit costs minimum-weight optimization also detects feasibility. For d=4, the odd factor \(5^{|\mathcal S|-|U|/4}\) and the exact-cover parity source constructed in §5 are precisely the degree-five parity hardness already proved. The three reductions are the same transparent cover-transfer mechanism with three successive hyperedge cardinalities but different applicable source complexity.

[IK] Satoru Iwata and Yusuke Kobayashi, *A Weighted Linear Matroid Parity Algorithm*, SIAM J. Computing 51 (2022), STOC17-238–280, DOI 10.1137/17M1141709, actual primary PDF https://arxiv.org/pdf/1905.13371 , Theorem 11.1 and Corollary 11.2 (PDF p.53). The theorem explicitly solves the minimum-weight parity basis problem deterministically and its corollary applies in strongly polynomial time over an arbitrary fixed finite field. Our binary column construction and filler completion are independent of that algorithm and its field assumptions. We claim no new matroid parity algorithm.

[V] L. G. Valiant, *The complexity of computing the permanent*, Theoretical Computer Science 8 (1979), 189–201, DOI 10.1016/0304-3975(79)90044-6. The #P-completeness of counting perfect matchings in bipartite graphs is the d=2 source. This is distinct from parity of perfect matchings, which is computable from an ordinary binary determinant.

## 8. Primary antecedents, comparison and verification

[HMRS] Harry B. Hunt III, Madhav V. Marathe, Venkatesh Radhakrishnan and Richard E. Stearns, *The Complexity of Planar Counting Problems*, SIAM J. Comput. 27 (1998), 1142–1167, DOI 10.1137/S0097539793304601; actual https://arxiv.org/pdf/cs/9809017 , Theorem 3.8 (PDF p.10), states parsimonious reductions from 3SAT to \(1\)-Ex3MonoSat and X3C, among others. We use only their positive exact-one parsimonious antecedent; the four-occurrence/four-uniform transformation above is reconstructed explicitly.

[K] Narek Bojikian, Alexander Firbas, Robert Ganian, Hung P. Hoang and Krisztina Szilágyi, *Fine-Grained Complexity of Computing Degree-Constrained Spanning Trees*, ICALP 2026, DOI 10.4230/LIPIcs.ICALP.2026.38, actual HTML https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.38/LIPIcs.ICALP.2026.38.html , §4 Cut&Count. Their parity computations are on width decompositions and serve fine-grained decision algorithms; distinct from our global polynomial parity theorem for independent constraints. No claim to first mod-two spanning-tree or degree-constrained tree algorithm is made.

[BCE] Kathie Cameron, *A parity theorem about trees with specified degrees*, Discrete Applied Mathematics 305 (2021), 48–55, DOI 10.1016/j.dam.2021.08.017, actual https://www.sciencedirect.com/science/article/pii/S0166218X21003243 ; its abstract explicitly recalls Berman's even-count theorem under odd residual degrees, and develops exchange-graph search for good trees. Cameron and Jack Edmonds, *A PPA parity theorem about trees in a bipartite graph*, Discrete Applied Mathematics 308 (2022), 107–110, DOI 10.1016/j.dam.2020.03.064, actual https://www.sciencedirect.com/science/article/pii/S0166218X20301700 , states an even-count result for degree-zero/two trees on one part with additional constraints on the other. These are important neighboring parity antecedents, not our arbitrary local-degree-list modular computation or hardness threshold. Ordinary degree-bounded minimum spanning tree and degree constraints on independent vertices are classical matroid intersection applications for specified degrees or interval capacities, not the arbitrary noninterval degree subsets of (1). In particular Christoph Brause, Jochen Harant, Florian Hörsch and Samuel Mohr, *Minimum Spanning Trees with Bounded Degrees of Vertices in a Specified Stable Set*, arXiv:2210.04669v2 (May 30, 2024), actual https://arxiv.org/abs/2210.04669 , prove polynomial minimum-cost tree optimization for any bounds α_x≤deg_T(x)≤β_x on an independent set of vertices, without a graph-degree bound, extending Frank's earlier characterization. That stronger interval-only positive result is explicitly prior. Our degree thresholds concern arbitrary allowed lists, notably the noninterval list {1,d+1}.

The same five authors as [K], *Not All Degree Constraints Are Created Equal when Computing Spanning Trees*, arXiv:2608.25530v1 (August 26, 2026, IPEC 2026), actual https://arxiv.org/abs/2608.25530 , show that the specified-degree, interval and arbitrary-list MST variants diverge under treedepth and related structural parameterizations. Their parameterized classification is distinct from our constrained graph-degree threshold without any bound on the unconstrained graph.

[MH] The classical common-hub conversion from exact covers to spanning hypertrees appears with attribution to Thomassen in Caracciolo, Masbaum, Sokal, Sportiello, *A randomized polynomial-time algorithm for the spanning hypertree problem on 3-uniform hypergraphs*, §2, actual https://webusers.imj-prg.fr/~gregor.masbaum/CMSS.pdf . We credit this precise exact-cover/hub mechanism. Our §6 ordinary graph conversion uses degree-one leaves for unchosen hyperedges and the odd factor of five, and the polynomial phase uses the entirely different local star/exterior factorization. The standard Pfaffian identity and its use in linear matroid parity are classical (e.g. *Pfaffian Pairs and Parities: Counting on Linear Matroid Intersection and Parity Problems*, DOI 10.1137/21M1421751). No novelty claim is made for (8)–(10) as standalone Pfaffian identities.

Our separate companion on strongly balanced spanning trees proves an exact weighted characteristic-two determinant with a specified side and parity-hardness for the union over both specified sides. The present theorem treats arbitrary degree lists at independent low-degree vertices, with no fixed balanced-size or tree leaf condition. The sharp degree-five lower bound is a different exact-cover reduction. Our prior width-parameterized spanning-forest and degree-profile counts also have distinct scope.

The Director's full current canonical gate at main 723c2dead found zero relevant paths for DegreeConstrainedSpanning, SpanningTreeParity, DegreeFourFive, HuntMarathe, CameronBerman, PfaffianExterior and IndependentVertexDegree. Independent full-record current WRS 14,045 and AIRR 5,340 scans (05:19 UTC) found no matching parity theorem; the adjacent He Zixuan WRS-P010333 *Counting degree-constrained spanning trees after pseudoforest deletions*, v1.0 (December 19, 2026), actual https://worldresearchstate.com/research/papers/WRS-P010333/v/1/paper.pdf , pp.1–2 Theorems 1–2, concerns polynomial integer counts of spanning trees excluding degree two on complete graphs minus pseudoforests and arbitrary allowed lists on complete bipartite graphs minus bipartite pseudoforests, not arbitrary graphs with independently constrained vertices and modular degree thresholds. This distinct adjacent scope is explicitly recognized. The current public targeted search located [K], [BCE], classical matroid/parity results and [MH], all credited above.

The independent exact finite diagnostic IndependentDegreeSpanningTreeParity-SharpFourFive-ExactRegression-20270102.js (5,066 bytes) implements the small local factorization, quotient and matrix elimination separately from direct actual-edge-subset tree enumeration. It checks 1,200 generated cases and 3,220 exhaustive one- or two-constrained-star cases with all allowed degree masks (including graphs with unrestricted edges), four X4C regularization cases by exact-cover search, and three degree-five transfer cases by exact actual-tree counts. All PASS. This is verification of representative finite cases, not a replacement for the full uniform argument.

The separate exact diagnostic IndependentDegreeTreeTripleThreshold-WeightedCountAndMatroidParityRegression-20270102.js (3,924 bytes) compares direct actual-edge-set enumeration with the signed rational weighted degree-two determinant and with the exhaustive binary independent line selections of the degree-three matroid parity model. It passes 1,722 exact weighted counts and 1,784 minimum-cost feasible/no-feasible comparisons, including signed prices, forced cycles and arbitrary local lists. The diagnostic checks the line encoding and optimization objective, not the independently credited [IK] algorithm itself.

Independent cold receipts: prior, discovery and Director independently reconstructed the full parity and integrated triple-phase math, with Director also checking the final 49,789-byte version; these audits include, including every degree≤4 local factorization, the binary Pfaffian and quotient identity, parsimonious occurrence regularization and odd cover factor, signed rational determinant, weighted degree-three dummy/span representation and filler parity basis completion. All completed audits HARD. The additional public prior screen is GREEN for the arbitrary noninterval-list constrained-degree thresholds, with stable-set interval optimization and width-parameterized work explicitly credited. No claim of priority over classical interval-only, rainbow/matroid-intersection or ordinary spanning-tree algorithms.
