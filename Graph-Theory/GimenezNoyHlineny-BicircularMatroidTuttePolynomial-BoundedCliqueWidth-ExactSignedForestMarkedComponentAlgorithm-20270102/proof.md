# Full Tutte polynomial of bicircular matroids presented by bounded-clique-width graphs

## Abstract and exact scope

Let \(B(G)\) be the bicircular matroid of a finite simple undirected graph \(G\), whose independent edge sets are pseudoforests (every connected component is either a tree or unicyclic). We give a deterministic polynomial-bit-time algorithm for its **entire two-variable Tutte polynomial** on every bounded-clique-width graph class. With a supplied \(k\)-expression of length \(L\), the algorithm runs in \(f(k)(n+1)^{O(k)}\operatorname{poly}(L)\) bit time. It computes, in particular, exact pseudoforest counts, basis counts, rank distributions and the full bicircular reliability specialization. This is the bicircular, not the graphic, matroid: the full two-variable graphic Tutte polynomial at bounded clique-width is not claimed.

The mechanism combines two exact signed transformations. The rank deficit of an edge set in the bicircular matroid counts its tree components, so a binomial expansion marks an arbitrary subset of those components. Their vertex union carries an unrooted forest, while every edge within the complementary vertices can independently be included or excluded. To count these marked induced-subgraph forests without knowing their vertex degrees in advance, we extend our earlier bounded-clique-width forest determinant/matching method by treating each degree contribution as an actual chosen outgoing arrow. Its possible targets are all selected vertices, independent of other arrows. Matching endpoints, outgoing-arrow sources, and selected/complementary vertex counts need only a finite number of integer counters per label. A small exterior-coefficient determinant state cancels all ordinary directed cycles. This gives polynomially many states at fixed width despite the unrestricted size of each tree component.

**Context and novelty scope.** O. Giménez and M. Noy, *On the Complexity of Computing the Tutte Polynomial of Bicircular Matroids*, Combinatorics, Probability and Computing 15 (2006), 385–395, DOI 10.1017/S0963548305007327 [GN], give broad #P-hardness for evaluations on general bicircular matroids. O. Giménez, P. Hliněný and M. Noy, *Computing the Tutte Polynomial on Graphs of Bounded Clique-Width*, SIAM J. Discrete Math. 20(4) (2006), 932–946 [GHN], give subexponential-time full **graphic** Tutte computation at bounded clique-width, including a component-size algorithm for forests on cographs. The longstanding question of polynomial forest counting on cographs (Okamoto, 2008) was answered by our earlier signed Lagrange–Good determinant/matching result [F1] and extended to bounded clique-width by [F2]. We explicitly use those algorithms as antecedents; the present new mathematical point is the induced-subset dynamic program with explicit outgoing-arrow choices and its full bicircular Tutte application. This is a restricted structural algorithm, not a first general bicircular complexity theorem. Standard vertex-set monadic second-order counting theorems for clique-width do not directly quantify arbitrary selected edges or arbitrary arrow-target functions; no such meta-theorem is assumed in the proof below.

## 1. The rank-generating transformation

For \(F\subseteq E(G)\), always retain all \(n\) vertices, and let \(t(F)\) denote the number of connected components of \((V,F)\) which are trees, including isolated vertices. The bicircular rank is
\[
 r_B(F)=n-t(F).
\]
Indeed, on a tree component with \(a\) vertices all \(a-1\) edges can be taken and no more exist. On a connected non-tree component with \(a\) vertices, choose a spanning tree and one additional edge. The resulting unicyclic spanning subgraph has \(a\) edges and is independent in \(B(G)\); no pseudoforest on \(a\) vertices can have more than \(a\) edges. Sum over components. This also covers the empty graph and all isolated vertices.

It suffices to compute the polynomial
\[
 Z_G(q,v)=\sum_{F\subseteq E(G)}q^{t(F)}v^{|F|}.                    \tag{1}
\]
In fact, if \(a_{s,j}=[q^s v^j]Z_G\) and \(t_0=t(E)\), the Tutte definition gives
\[
 T_{B(G)}(x,y)=\sum_{s,j}a_{s,j}(x-1)^{s-t_0}(y-1)^{j-n+s}.       \tag{2}
\]
All exponents are nonnegative when the coefficient is nonzero: \(t(F)\ge t(E)\) by rank monotonicity (or directly by deleting edges), and \(j\ge n-t(F)\) by the component edge counts. The standard conversions between the shifted and ordinary polynomial coefficient bases are finite binomial transformations of polynomial size. Independent sets are exactly those terms with \(j=n-s\), and bases additionally have \(s=t_0\).

For an induced graph \(H\), define its edge-weighted unrooted forest polynomial
\[
 {\cal F}_H(a,v)=\sum_{J\subseteq E(H)\text{ forest}}a^{c(H,J)}v^{|J|}.
\]
The empty-vertex forest has weight one. Expand \(q^{t(F)}=(1+(q-1))^{t(F)}\) by choosing an arbitrary subset of the tree components of \(F\) as marked. Write \(U\) for the vertex union of the marked components and \(W=V\setminus U\). There are no chosen edges between \(U\) and \(W\); the chosen edges inside \(U\) form an arbitrary forest, with all its components marked. The chosen edges inside \(W\) form an arbitrary spanning subgraph, with none of its components marked. Conversely every such triple \(U,J\subseteq E(G[U]),K\subseteq E(G[W])\), with \(J\) a forest, corresponds to exactly one edge set with a marked set of its tree components. Therefore
\[
 \boxed{\displaystyle
 Z_G(q,v)=\sum_{U\subseteq V}(1+v)^{|E(G[V\setminus U])|}
                          {\cal F}_{G[U]}(q-1,v).}                 \tag{3}
\]
The exponential number of choices of \(U\) in (3) is an identity, not an algorithm. We now evaluate all of them together using the expression.

## 2. Signed unrooted-forest identity with explicit arrows

Here we recall and edge-weight the elementary cycle cancellation of [F1,F2]; the extra explicit-arrow interpretation is necessary for variable induced subsets. Let \(H=G[U]\) have adjacency matrix \(A_H\), and \(d_H(i)\) its degrees. Then
\[
 {\cal F}_H(a,v)=
 \sum_{S\subseteq U}(-1)^{|S|}\det(v A_H[S])
     \sum_{M\text{ matching in }H[U\setminus S]}
           (-av)^{|M|}
           \prod_{i\in U\setminus(S\cup V(M))}(a+v d_H(i)).        \tag{4}
\]
The determinant of the empty matrix is one. To prove this, expand the principal determinant by permutations of \(S\). Every nonzero term is a directed cycle cover of \(S\), each directed edge of weight \(v\). The factor \((-1)^{|S|}\) times the permutation sign equals \((-1)^{\#\text{cycles}}\). Mark these directed cycles. A two-cycle is allowed at this algebraic stage and consists of the two opposite arrows on one edge, each carrying factor \(v\). The diagonal is zero, so no one-cycle occurs.

Every matching endpoint sends no arrow, and a selected matching edge has weight \(-av\). Expand each remaining factor \(a+vd_H(i)\) into either a root (no outgoing arrow, weight \(a\)) or one chosen outgoing arrow to **any** neighbor in \(H\), with weight \(v\). Several vertices may choose the same target; arrows can target determinant vertices, matching endpoints, roots, and other ordinary arrow sources. Each vertex of \(U\) has thus at most one outgoing arrow. Fix the entire directed partial function, the roots, and the matching edges, while forgetting which directed cycles were marked. Any subset of the directed cycles can be the marked set \(S\), since a directed cycle contains only arrow-sending vertices and is vertex-disjoint from the others. The terms cancel by \((1-1)^h\) unless the directed graph has zero cycles. This includes cancellation of the two opposite arrows that would otherwise repeat an undirected edge. In a surviving term every weak component of the arrows is a tree directed to its unique no-outgoing-arrow sink. One way to see uniqueness is that each trajectory reaches a sink, and along every selected arrow its endpoints reach the same sink, so throughout a weak component it is the same sink. Such a weak component has \(m-1\) distinct underlying edges on \(m\) vertices.

Every selected matching edge joins **two distinct** sink trees: its endpoints are distinct sinks, and each sink belongs to exactly one weak component. Each matching endpoint occurs in exactly one such edge. Thus joining the sink trees by the selected matching edges gives an undirected forest. Conversely for a fixed undirected tree component on \(m\) vertices, the surviving structures are precisely its \(m\) choices of one distinguished vertex root (all edges oriented toward it) and its \(m-1\) choices of one distinguished matching edge (delete it, orient each side toward its endpoint). There are no other possibilities because each resulting component contains either one root or exactly two matched sinks. The first choices have weight \(av^{m-1}\), the second choices weight \(-av^{m-1}\). Their signed sum is \(av^{m-1}\), also when \(m=1\). Multiply over components to obtain (4).

Notice why it is useful to regard \(d_H(i)\) as a choice of arrow, rather than computing it from the final graph: \(U\) varies inside the sum (3). No final induced degree or per-vertex future neighbor count will need to be stored in the algorithm.

## 3. Normal form and determinant exterior coefficients

The supplied \(k\)-expression consists of isolated labeled vertex creation, disjoint union, relabel all vertices of one label to another, and joining all pairs of vertices of two different labels \(i,j\). We may assume joins are irredundant: every pair receives its edge precisely once. For completeness use the following polynomial normalization, also used in [F2]. For each join operation, the current two labels follow deterministic trajectories through every subsequent ancestor relabeling. If some later ancestor join targets the two distinct trajectory labels, delete the earlier join operation; otherwise keep it. At disjoint union labels retain their current values. For every pair of vertices ever joined, its last original insertion is retained, and any earlier insertion involving that pair is deleted because the later insertion targets the corresponding trajectory labels. Hence the final graph is unchanged and each edge inserted once. This test depends only on the expression and labels, not edges; testing all ancestor pairs costs polynomial time in \(L\). A join with a currently empty side causes no edge and is harmless. No labels are added.

For a subset \(S\) of determinant-role vertices at a subexpression, let \(A=v\,A_{G_{\rm partial}[S]}\), a weighted adjacency matrix of currently inserted edges, and let \(L_S\) be its \(|S|\)-by-\(k\) indicator matrix with row \(e_i^T\) at a vertex of current label \(i\). To keep its effect of future joins we store the polynomial
\[
 P_S(X)=\det(A+L_S X L_S^T),                                      \tag{5}
\]
where \(X\) is a generic, not necessarily symmetric, \(k\)-by-\(k\) matrix of independent formal variables. This is conveniently represented in the basis of minors
\[
 P_S(X)=\sum_{\substack{I,J\subseteq[k]\\|I|=|J|}}
                         p_{I,J}(S)\det X[I,J].                  \tag{6}
\]
Here the empty minor is one. The minors are linearly independent as polynomials: in a given size, each monomial of a minor uses exactly its own row set and column set, so minors with different index sets have disjoint monomial supports. In particular its diagonal monomial with increasing row and column lists has coefficient \(+1\) and occurs in no other indexed minor. There are \(\sum_h\binom{k}{h}^2=\binom{2k}{k}\) entries.

For invertible \(A\), the determinant lemma and Cauchy–Binet give
\[
 p_{I,J}(S)=\det A\,\det\bigl(L_S^T A^{-1}L_S\bigr)[J,I].         \tag{7}
\]
This follows by expanding \(\det(I_k+X L_S^TA^{-1}L_S)\) in principal minors and then by Cauchy–Binet within each. The polynomial statement (6) is valid also for singular \(A\): replace \(A\) by \(A+zI\) over the rational function field, compare monomial coefficients, and specialize \(z=0\). In (6) each \(p_{I,J}\) is already an ordinary polynomial coefficient of (5), hence there is no singular denominator to specialize. This argument also makes (6)–(7) valid for an empty determinant set by the usual empty determinant convention.

The important point is that all expression operations update these coefficient vectors with fixed algebraic operations.

**Join \(i,j\).** Write \(E_{ij}\) for the matrix unit. Since the join is irredundant, the new weighted adjacency is \(A+vL_S(E_{ij}+E_{ji})L_S^T\), and the updated polynomial is
\[
 P_S(X+v(E_{ij}+E_{ji})).                                        \tag{8}
\]
Extract the new minor-basis coefficients by the diagonal monomial rule. This substitution is a fixed linear map on the coefficient vectors, with polynomial weights in \(v\) of degree bounded by \(k\).

**Relabel.** Let \(M\) be the \(k\)-by-\(k\) matrix whose row \(i\) is the new label indicator for old label \(i\). Then \(L'_S=L_SM\). The updated polynomial is \(P_S(MXM^T)\), another fixed linear map. Repeated label rows are allowed.

**Disjoint union.** Suppose the determinant-vertex sets in the two children are \(S_1,S_2\). For invertible child matrices, the matrix \(L_S^TA^{-1}L_S\) is the sum of the two child matrices because \(A\) is block diagonal. If \(I,J\) are the desired index sets, expand the corresponding minor of that sum by selecting the columns belonging to the first summand and then performing the Laplace row split. Explicitly,
\[
 p_{I,J}(S_1\sqcup S_2)=
 \sum_{\substack{I_1\subseteq I,\ J_1\subseteq J\\|I_1|=|J_1|}}
   (-1)^{\operatorname{pos}_I(I_1)+\operatorname{pos}_J(J_1)}
   p_{I_1,J_1}(S_1)\,p_{I\setminus I_1,J\setminus J_1}(S_2),      \tag{9}
\]
where \(\operatorname{pos}_I(I_1)\) is the sum of the one-based positions of \(I_1\) in increasing \(I\), and similarly for \(J\). Indeed the row list of the minor in (7) is \(J\), its column list is \(I\). Expanding a minor of a sum by column multilinearity and then the Laplace split over selected first-summand columns gives exactly (9). The factors \(\det A_1\det A_2=\det A\) distribute to the two coefficients. The same identity holds without invertibility by applying the above independent diagonal indeterminates to both children and then specializing polynomial coefficients to zero. Thus union is a fixed bilinear operation. A permutation reordering the vertices of the combined set simultaneously permutes rows and columns and does not change the principal determinant.

These are precisely the determinant compression operations used in [F2], recalled explicitly so the new state below is independently checkable.

## 4. Joint dynamic program over all selected induced subgraphs

Set \(a=q-1\). At a subexpression, each vertex has exactly one of five roles:
* an outside vertex in \(W\), not in the marked union \(U\);
* a determinant-role vertex in \(S\subseteq U\);
* a single root in \(U\setminus S\);
* a matching endpoint in \(U\setminus S\), initially open, to be matched exactly once;
* an ordinary arrow-source vertex in \(U\setminus S\), initially open, to choose its outgoing arrow exactly once.

An arrow target may have any role within \(U\), including itself as an eligible type but never the same actual vertex (joins use distinct labels). Targets need not be open, and no limit is imposed on how many arrows arrive at a vertex. This is essential: the identity (4) independently chooses one neighbor per ordinary arrow source, not a matching of arrows.

For each label \(i\in[k]\), record four nonnegative counters:
\[
 w_i=\#W_i,\quad u_i=\#U_i,\quad m_i=\#\text{open matching endpoints of label }i,
 \quad o_i=\#\text{open ordinary arrow sources of label }i.
\]
Each is at most \(n\), and there are at most \((n+1)^{4k}\) counter states. For a given counter state, store the **sum** of the determinant vectors (6) over all partial structures realizing that state, multiplied by the scalar weight
\[
 (-1)^{|S|}\,
 a^{\#\text{single roots}}\,
 (-av)^{\#\text{chosen matching edges}}\,
 v^{\#\text{chosen ordinary arrows}}\,
 (1+v)^{\#\text{already inserted }W\text{-}W\text{ edges}}.        \tag{10}
\]
The determinant part already assigns weight \(v\) to every determinant-cycle arrow in its expansion. No determinant arrows need actually be fixed in the partial structures. W-W edge factors count independently their optional inclusion, and U-W edges never appear in the forest or the arbitrary complement subgraph. Counter states do not record the identity of individual open vertices: we will prove that all updates depend only on their counts.

**Leaf creation.** For a vertex of label \(i\), the five possible roles give, respectively:
\[
\begin{array}{c|c|c}
\text{role}&\text{nonzero counters}&\text{weight times }P_S(X)\\
 W &w_i=1 &1\\
 S &u_i=1 &-X_{ii}\\
 \text{single root}&u_i=1&a\\
 \text{matching open}&u_i=m_i=1&1\\
 \text{arrow open}&u_i=o_i=1&1 .
\end{array}
\]
If two contributions ever share a state, add their vectors. For the empty graph begin with zero counters and vector representing the constant one.

**Disjoint union.** Add all four sets of counters coordinatewise. Distinct children have no inserted edge between them, so neither matching edges, ordinary arrows, nor W-W factors occur across the union. Multiply scalar weights, and apply the bilinear determinant map (9) to each pair of child state vectors, adding to the sum state. Bilinearity distributes correctly over all partial structures represented. Every combined partial structure arises uniquely by its restriction to the two child vertex sets.

**Relabel.** Merge the affected counters by addition and apply the fixed determinant map of Section 3. Sum over collisions. The actual partial edges and roles do not change.

**Irredundant join of distinct labels \(i,j\).** Keep \(u,w\) unchanged. Multiply every state vector by \((1+v)^{w_i w_j}\) for all newly inserted edges between its outside vertices. Apply the linear determinant shift (8). Then independently choose the newly realized matching edges and the newly realized ordinary outgoing arrows.

For each \(b=0,\ldots,\min(m_i,m_j)\), choose \(b\) open matching endpoints from each label and pair them bijectively. There are exactly
\[
  \binom{m_i}{b}\binom{m_j}{b}b!
\]
ways for each underlying partial structure. Each pair is an actual newly available distinct edge, and any selected matching subset of this join is obtained uniquely this way. Update \(m_i,m_j\) by subtracting \(b\) and multiply by \((-av)^b\) and the displayed number. No other matching status changes.

For each \(c=0,\ldots,o_i\) and \(d=0,\ldots,o_j\), choose \(c\) open ordinary sources of label \(i\) to point to any of the \(u_j\) selected vertices of label \(j\), and \(d\) open ordinary sources of label \(j\) to point to any of the \(u_i\) selected vertices of label \(i\). The number of choices is exactly
\[
 \binom{o_i}{c}\binom{o_j}{d}\,u_j^c u_i^d.                        \tag{11}
\]
Use \(0^0=1\) so that when a target label has no selected vertex only zero arrows may be chosen. Update \(o_i,o_j\) by subtracting \(c,d\), and multiply by \(v^{c+d}\) times (11). Choices of targets are independent, and all such arrows are available at this join. In particular opposite arrows may both be selected; the determinant cancellation removes them later if they form a directed cycle. The matching and ordinary arrow-source vertex sets are disjoint by their roles, so selecting matching edges and arrows independently is exact even if an ordinary arrow targets a matched endpoint. No vertex changes its permanent role.

Thus each concrete partial structure in this counter state has exactly the same number and weights of continuations of each given \(b,c,d\), regardless of which individual labeled vertices are open. Although the determinant vector may depend on the actual determinant-role set \(S\), the determinant shift is identical on all structures and is linear. Therefore applying (8) and the displayed scalar factors to the aggregated vector is exactly the same as summing the updates of every individual structure. Irredundancy guarantees each chosen edge or arrow is first offered at one unique operation; consequently there is no overcount by different operation histories. This proves the invariant (10) in full by induction over the expression.

**Finalization.** At the root keep exactly the states \(m_i=o_i=0\) for every label. All matching endpoints have now been paired, and each ordinary arrow-role vertex has chosen exactly one outgoing arrow. Evaluate the determinant polynomial at \(X=0\), which selects its empty-index coefficient. Sum these coefficients over all remaining counters. For each fixed \(U\), the resulting terms are exactly (4) multiplied by \((1+v)^{|E(G[W])|}\). The role "root" and role "arrow" independently expand the linear factors, the matching choices exhaust matchings on the complement of \(S\), and the determinant term includes all edges of the induced determinant subgraph. Summing over \(U\) is therefore precisely (3), hence yields \(Z_G(q,v)\).

This is the new variable-induced-subset transfer: it would be incorrect simply to reuse the fixed degree weights \(a+v d_G(i)\) for an induced marked union \(U\). Equation (11) is what keeps those degree contributions exact while avoiding an exponential table of chosen subsets.

## 5. Bit complexity and graph-class consequences

The vectors have \(\binom{2k}{k}\) entries, and at most \((n+1)^{4k}\) counter states occur at a node of the normalized expression. Unions use at most \((n+1)^{8k}\) state pairs and the fixed bilinear coefficient operation (9). Joins use at most \((n+1)^3\) triples \(b,c,d\) per state, plus the fixed determinant shift; all binomial, factorial and power weights are computable exactly. Relabeling and leaf operations are cheaper. Thus the arithmetic operation count is \(f(k)(n+1)^{O(k)}\operatorname{poly}(L)\) with a deterministic algorithm.

We can keep exact bivariate polynomials in \(a,v\) throughout, then substitute \(a=q-1\) only at the end. The degree in \(a\) is at most \(n\) because there is one such factor for every root or chosen matching edge. The degree in \(v\) is at most \(\binom n2+2n\): complement-edge factors contribute at most the number of inserted outside edges, ordinary arrows and matching edges together at most \(n\), and a determinant coefficient in (5) has at most \(|S|\le n\) adjacency-entry factors, each of degree one in \(v\). This conservative upper bound remains valid at every partial expression. The determinant entries are ordinary coefficients of a polynomial with \(k^2\) variables but degree at most \(k\) in \(X\), and all the fixed shift/relabel/union operations can be computed by enumerating the finitely many minor monomials.

All intermediate polynomial coefficients have polynomial bit length. One direct certificate is the invariant: at most \(5^n\) role assignments, at most \((n+1)^n\) choices of partial ordinary arrows, at most \((n+1)^n\) partial matching configurations (encode partner or open status), and at most \(2^{\binom n2}\) expansions of the outside-edge factors. For any fixed role assignment the determinant expansion has at most \(n!\) terms, each expanded over at most \(2^n\) choices of an adjacency or an \(X\) entry; this bounds the absolute sum of coefficients before aggregation. Hence an \(O(n^2+n\log(n+1))\) bit bound suffices for final state entries in the \(a,v\) basis, with a factor depending on \(k\) in fixed algebraic operation scratch space. The same reasoning, or elementary operand-size bounds and the polynomial number of terms per update, bounds scratch bit sizes by \(\operatorname{poly}(n,L)\) for fixed \(k\). Substitution \(a=q-1\) and conversion (2) multiply coefficient bounds by at most powers of two with polynomial exponent. All full-output sizes and exact integer polynomial operations are therefore polynomial in \(n\) for fixed \(k\).

No bound on maximum degree, number of components, or edge density is imposed. For a graph class of fixed clique-width even without an expression provided as input, the classical Oum–Seymour approximation [OS, abstract and Corollary 6.5] gives, for promised clique-width at most \(k\), a bounded-width expression (at most \(2^{3k+2}-1\) labels) in polynomial time at fixed \(k\). This proves the polynomial-time theorem on the entire promised class. For the explicit XP bound in parameter \(k\), we use the supplied expression as input, and do not claim fixed-parameter time in \(k\).

The algorithm extends immediately to a fixed number \(b\) of edge weight colors constant on each irredundant join: replace \(v\) in that join by the appropriate indeterminate, including the adjacency shift, matching and ordinary arrow weights, and outside-edge factor. The cancellation (4) uses one edge weight per directed occurrence; marking a directed cycle does not change those weights, and the distinguished root versus edge counts all multiply the same product of undirected tree-edge weights. Thus the colored multivariate rank-generating polynomial \(\sum_F q^{t(F)}\prod_{e\in F}v_{\mathrm{color}(e)}\) is computable with polynomial bit complexity at fixed \(b,k\). Arbitrary individual edge weights not constant across a complete join are not covered by this extension.

## 6. Sources and exact boundaries

[GN] Omer Giménez and Marc Noy, *On the Complexity of Computing the Tutte Polynomial of Bicircular Matroids*, CPC 15 (2006), 385–395, DOI https://doi.org/10.1017/S0963548305007327 . Their actual abstract states broad #P-hardness (except the trivial hyperbola and possibly two vertical lines); the unrestricted problem is not claimed here.

[GHN] Omer Giménez, Petr Hliněný and Marc Noy, *Computing the Tutte Polynomial on Graphs of Bounded Clique-Width*, SIAM J. Discrete Math. 20(4) (2006), 932–946, actual final author PDF https://www.fi.muni.cz/~hlineny/papers/cwtutte-final.pdf . Their full graph Tutte and U polynomial algorithm is subexponential, and their introduction explicitly credits [GN] for bicircular matroid complexity. The present bicircular polynomial is a different invariant.

[OS] Sang-il Oum and Paul Seymour, *Approximating clique-width and branch-width*, J. Combin. Theory B 96 (2006), 514–528, actual author PDF https://web.math.princeton.edu/~pds/papers/rankwidth/paper.pdf .

[F1] Our earlier *Polynomial-time counting of unrooted forests in cographs: a signed Lagrange–Good determinant and matching identity*, published immutable 32e061a033e4480b959f26e0722d8a8d44af8c51, https://github.com/blakestone-x/math/blob/32e061a033e4480b959f26e0722d8a8d44af8c51/Graph-Theory/OkamotoGimenezHlinenyNoy-ForestCountingCographs-ExactPolynomialTime-LagrangeGoodDeterminantMatching-20270101/paper.pdf .

[F2] Our published follow-on *Counting unrooted forests at bounded clique-width*, determinant exterior coefficients and signed matching dynamic program. Immutable repository pin b66d2640da20c9a704a542eda245767a7fa975ec, https://github.com/blakestone-x/math/blob/b66d2640da20c9a704a542eda245767a7fa975ec/Graph-Theory/OkamotoGimenezHlinenyNoy-ForestCountingBoundedCliqueWidth-ExactPolynomialTime-ExteriorLabelMinors-20270101/paper.pdf . Equations (5)–(9) above are recalled antecedent; the variable-induced-choice roles (10)–(11), marked-tree transformation (3), and full bicircular Tutte algorithm are the claimed new extension.

We assert no polynomial-time algorithm for the general graphic Tutte polynomial at bounded clique-width, no arbitrary assignment of independent edge variables, and no FPT rather than XP runtime at variable clique-width. The related internal Dec. 27 results *Chan–Pak Conjecture 6.1: bicircular basis counts are concise, already for forests of looped paths* and *Bicircular Stanley–Yan equality: small rooted ratio witnesses and the full conditional complexity conjecture*, both inspected at immutable repository b66d2640da20c9a704a542eda245767a7fa975ec (paths Combinatorics/Chan-Pak-Bicircular-Bases-Concise-Conjecture6-1-20261227/paper.md and Matroid-Theory/Chan-Pak-Bicircular-Stanley-Yan-Equality-Complexity-Conjecture14-1-20261227/paper.md), prove concise realizations and conditional equality complexity using two-state rooted basis counts of looped paths. They do not compute the entire bicircular Tutte polynomial of general bounded-clique-width graphs; the present theorem is distinct, and is stated for simple graph presentations.

## 7. Exact finite regression and gate

The standalone BigInt JavaScript companion BicircularTutte-ExactJointRoleDeterminantDPCheck-20270102.js (5,392 bytes) implements the actual four-counter determinant-minor dynamic program at width three, including generic minor coefficient transformations through joins and relabelings, bilinear disjoint union, and matching and directed arrow choices. It compares exact evaluations of the resulting \(Z_G(q,v)\) with independently enumerated spanning edge subsets, counting tree components by union-find and component edge/vertex totals. It tests 168 generated irredundant expression graphs of orders 1–7 at \((q,v)=(3,2),(-1,-2)\), and five complete graphs of orders 2–6 at \((0,1),(4,-1)\), stressing cancellation, zero outside factor, and negative weights. The run passed 173 expression instances and all 346 exact evaluations, with 453 generated joins, 521 generated relabelings, and up to 13 edges in the random-expression instances. Use Node.js for the command-line replay. This is a finite regression, not the proof of the algorithm.

Fresh scoped current and raw prior check January 2 00:40 UTC: WRS 14,045 and AIRR 5,302 full records, bicircular + clique-width/cograph/Tutte/polytime aliases zero exact. Current primary searches found [GN] general bicircular hardness, [GHN] full graphic Tutte subexponential, and Hliněný bounded **matroid branch-width** algorithms (different structural parameter); no exact matching theorem retrieved. Fresh full repository b66d2640 broad Bicircular and TreeComponentPolynomial aliases yielded only the two Dec. 27 antecedents inspected above and no matching full bicircular Tutte algorithm. Independent discovery cold HARD the exact 27,500-byte mathematical baseline, all identities and counter-state updates reconstructed. Remaining changes are source-pin, diagnostic and gate receipts, not mathematical edits. Independent prior worker cold HARD the integrated proof, including the marked tree-rank expansion, signed sink-tree cancellation, exact exterior minor maps, irredundant joins and four joint role counts. Independent root cold HARD the integrated proof, including the variable induced-target arrow update, output reindexing and polynomial bit size. All three cold audits reconstruct the proof; scope-limited current/raw/own prior gate passed. This establishes an internally audited proof, not external refereeing or unrestricted first-priority claims.