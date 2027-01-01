# Mildly superexponential clique-width algorithm and Bell-rank barrier for the subgraph component polynomial

Blake Stone — January 1, 2027

## Abstract

Tittmann, Averbouch and Makowsky asked in 2009/2011 whether the subgraph component polynomial can be computed with singly exponential dependence on the width of a supplied clique expression, improving the doubly exponential dependence then known. We give a deterministic exact algorithm for its entire coefficient table in time \(2^{O(k\log(k+1))}\operatorname{poly}(N)\), where \(k\) is the clique-expression width and \(N\) is its input length. The algorithm stores a partition on a chosen set of active labels after virtually gluing all selected vertices sharing each active label. This eliminates the need to retain an arbitrary family of label sets of connected components. We also prove an unconditional Bell-number rank obstruction to smaller exact linear-state representations and a width-preserving reduction from variable-color chromatic counting, even for simple bipartite graphs with supplied linear clique expressions and supplied path decompositions. In particular a strict \(C^k\operatorname{poly}(N)\) algorithm for the full table would yield an exact \(2^{O(r/\log r)}\operatorname{poly}(N)\) algorithm for counting 3-SAT on \(r\) variables. This is a quantitative speed-transfer statement, not an unconditional lower bound for arbitrary algorithms: October 2026 manuscripts of OpenAI and Anthropic report refutations of the traditional Exponential Time Hypothesis.

## 1. Historical problem and theorem

For a finite simple graph \(G\), the subgraph component polynomial of Tittmann–Averbouch–Makowsky (TAM) [1] is
\[
 Q(G;x,y)=\sum_{S\subseteq V(G)} x^{|S|}y^{c(G[S])},
 \qquad c(G[\varnothing])=0 .
\]
The entire coefficient table is requested, not only the evaluation at a fixed pair of numbers. In §9.2 of the actual arXiv v2 (February 2009, printed p.20, PDF p.21) and the 2011 journal article, TAM give general FPT conclusions on supplied tree and clique decompositions; they describe a doubly exponential dependence on the clique-width parameter and explicitly ask whether it can be made simply exponential. We use *single exponential* in the standard strict sense \(2^{O(k)}\), distinguishing it from \(2^{O(k\log k)}\). Our algorithm improves doubly exponential to mildly superexponential. The matching rank lower bound below is for a precisely specified linear-state model, not for arbitrary algorithms.

A \(k\)-expression uses vertex creation with a label in \([k]\), disjoint union, edge insertion between all vertices of two distinct labels, and relabeling one label to another. The labeled graph at each expression node is well defined; parallel insertions are ignored, so the evaluated graph is simple. A linear expression introduces one vertex at a time using disjoint union with a single vertex. Let \(N\) be the bit length of the supplied expression (or its length plus graph encoding). The number of vertices is at most \(N\).

**Theorem 1.** The entire exact integer coefficient table of \(Q(G;x,y)\) is computable from a supplied \(k\)-expression in \(2^{O(k\log(k+1))}\operatorname{poly}(N)\) bit operations. The same bound holds on a supplied tree decomposition of width \(k\) by the standard subset-and-partition dynamic program.

**Theorem 2 (unconditional speed transfer).** Suppose the full table can be computed in \(f(k)\operatorname{poly}(N)\) deterministic time from a supplied linear \(k\)-expression, even on simple bipartite graphs. Then there is an exact algorithm for counting the satisfying assignments of a 3-CNF with \(r\) variables taking \(f(O(r/\log r))\operatorname{poly}(|I|)\) time (interpreting the bound using the nondecreasing envelope of \(f\)). The same implication holds for an algorithm given supplied path or tree decompositions. In particular \(f(k)=2^{O(k)}\) gives time \(2^{O(r/\log r)}\operatorname{poly}(|I|)\).

**Theorem 3 (unconditional linear-state obstruction).** For generic indeterminates \(x,y\), the exact evaluation \(Q(G;x,y)\) on clique expressions has a connection matrix of rank at least \(B_{k-3}\) at width \(k\ge4\), where \(B_j\) is the \(j\)-th Bell number. In particular every representation of this evaluation by a fixed vector of linear states, with every fixed unary expression context inducing a linear functional of the vector, needs \(2^{\Omega(k\log k)}\) coordinates. The same lower bound applies to such a uniform representation of dimension \(2^{O(k)}\operatorname{poly}(N)\) when the context and base expressions in the matrix have polynomial length in \(k\). This result matches the order of the algorithm in Theorem 1 within this model. It gives no general computational lower bound for nonlinear methods.

The traditional ETH conditional consequence of Theorem 2 would have been that \(2^{o(k\log k)}\operatorname{poly}(N)\) was impossible, including a strict \(2^{O(k)}\) algorithm, even for supplied path decompositions. However, the October 2026 OpenAI [5] and Anthropic [6] manuscripts report subexponential algorithms even for counting fixed-width CNF, together with machine-checked statements. We explicitly do not rely on the traditional ETH or #ETH as a currently credible hardness premise and do not independently certify those external manuscripts here. Theorem 2 instead gives an unconditional speed transfer: a single-exponential full-table algorithm would yield the indicated faster, exact SAT bound (compare the reported \(2^{O(r\log\log r/\sqrt{\log r})}\operatorname{poly}(|I|)\) scale). Neither this implication nor the rank obstruction settles the unrestricted single-exponential algorithm question in the new setting.

The exact source question concerns the entire coefficient table and is not a fixed numerical evaluation problem: for example, \(y=1\) is trivial, and fixed nonnegative integer \(y\) has a different, single-exponential algorithm recorded in Section 6.

## 2. The active-label partition algorithm

For a node of the expression, let \(H\) be its current labeled graph. For any selected vertex set \(S\subseteq V(H)\), let \(P=P(S)\subseteq[k]\) denote the set of labels occupied by vertices of \(S\). An auxiliary set \(F\subseteq P\) is called active. Form an auxiliary graph \(H[S,F]\) by adding all edges between selected vertices of each single label in \(F\), separately for each such label. These virtual edges are used solely in the state definition; they are not changes to the input expression. In this graph, all vertices of every active label lie in the same connected component. Therefore its components touching active labels determine a partition \(\pi\) of \(F\): two active labels are in the same block iff their selected vertices belong to the same connected component. Let
\[
 d(S,F)=\#\{\text{components of }H[S,F]\text{ meeting no active label}\}.
\]
For each state \((P,F,\pi)\) store the bivariate polynomial
\[
 W_H(P,F,\pi)=\sum_{\substack{S\subseteq V(H):\,P(S)=P\\
                  \pi(H[S,F])=\pi}}
                         x^{|S|}y^{d(S,F)} .                 \tag{1}
\]
The set \(F\) is a query parameter, not an additional choice to sum over in the final answer. In particular the empty active set gives exactly
\[
                   Q(H;x,y)=\sum_{P\subseteq[k]}
                           W_H(P,\varnothing,\varnothing).   \tag{2}
\]
States with inconsistent occupations or partitions are zero.

There are at most \(3^k B_k\) states, where \(B_k\) is the Bell number of partitions of \([k]\): each label is absent, occupied and inactive, or active, and the latter labels are partitioned. Since \(B_k\le k^k\) for \(k\ge1\), this is \(2^{O(k\log(k+1))}\). We prove that these states suffice at every operation. We use the elementary operation of joining equivalence relations (take transitive closure of their union). Whenever a set of active labels is retired, restrict the partition to the remaining active labels and count one newly closed component for every previous block disjoint from the remaining labels. This is a partition restriction, not deletion of vertices or virtual edges of the actual represented augmented graph. In each use below we prove it correctly reflects that particular parent augmented graph.

### 2.1 Vertex creation

For a single vertex of label \(\ell\), the empty selection contributes 1 to state \((\varnothing,\varnothing,\varnothing)\). Selecting the vertex contributes \(xy\) to \((\{\ell\},\varnothing,\varnothing)\) and \(x\) to \((\{\ell\},\{\ell\},\{\{\ell\}\})\). There are no other states.

### 2.2 Disjoint union

Let \(H=H_1\sqcup H_2\). For fixed parent occupation \(P\) and active set \(F\subseteq P\), take all child occupations \(P_1,P_2\) with \(P_1\cup P_2=P\), and put \(F_i=F\cap P_i\). For child partitions \(\pi_1\) of \(F_1\) and \(\pi_2\) of \(F_2\), let \(\pi\) be the equivalence relation on \(F\) generated by their two relations. Add
\[
                 W_{H_1}(P_1,F_1,\pi_1)
                 W_{H_2}(P_2,F_2,\pi_2)                     \tag{3}
\]
to the parent state \((P,F,\pi)\).

To see this, an arbitrary selection \(S\) splits uniquely into its two portions \(S_i\); virtual gluing in \(H[S,F]\) identifies the active-label components of the children that share an active label. These are exactly the identifications described by the generated relation. Components touching no active label in either child are untouched by every such gluing, so their counts add. No new closed component appears at the union, as every merged component still touches some active label. This proves (3) including occupations that overlap or are empty.

### 2.3 Complete join between two different labels

Let \(H\) be obtained from \(H'\) by inserting all edges between labels \(i\ne j\). Occupation \(P\) does not change. If at least one of these labels is absent, the induced selected graph does not change under the operation; simply copy the corresponding states.

If both are occupied, for each parent active set \(F\subseteq P\) use the child active set
\[
                              F'=F\cup\{i,j\}.
\]
For each child partition \(\pi'\) of \(F'\), form \(\widetilde\pi\) by identifying the blocks containing \(i\) and \(j\) (if distinct). Let \(\pi\) be its restriction to \(F\), with empty intersections removed. Define
\[
                  h=\#\{C\in\widetilde\pi:C\cap F=\varnothing\}.
\]
Add
\[
                       y^h W_{H'}(P,F',\pi')                 \tag{4}
\]
to state \((P,F,\pi)\).

This is the essential compression. In the parent graph \(H[S,F]\), all vertices of labels \(i\) and \(j\) form one connected set, because both classes are nonempty and the inserted edges form their complete bipartite graph. We may virtually glue each of these two labels in the child without adding any connectivity that will not exist in the parent. After joining them, the connectivity equivalence on individual selected vertices is exactly that in the parent augmented graph: every child virtual connection using \(i\) or \(j\) can be replaced by a path of length at most two through the other nonempty class, and every new actual edge is included in the merging. Thus previously closed components, which by definition meet neither \(i\) nor \(j\) nor any label of \(F\), never change; every active partition block that no longer meets \(F\) becomes a closed component. The weight \(y^h\) accounts for exactly these blocks. It is important that we do not merely record whether label \(i\) or \(j\) itself belonged to \(F\); the block restriction records whether it was connected to another active label. Duplicate edge insertions cause no difficulty because connectivity, not edge count, is being tracked.

### 2.4 Relabeling

Let \(H\) be obtained from \(H'\) by changing label \(i\) into label \(j\). Denote the map on labels by \(f\); it fixes every other label and sends \(i\) to \(j\). For each child occupation \(P'\), the parent occupation is \(P=f(P')\). For every parent active set \(F\subseteq P\), the required child query is
\[
                           F'=P'\cap f^{-1}(F).
\]
For a partition \(\pi'\) on \(F'\), take the partition \(\pi\) on \(F\) generated by the images of all its blocks. Add
\[
                            W_{H'}(P',F',\pi')                \tag{5}
\]
to \((P,F,\pi)\).

Indeed the parent active gluing may additionally identify selected vertices bearing old labels \(i,j\) iff their common new label \(j\) is active. Both are queried as active in the child in that case, and their images now identify these components exactly. Other active label gluing is unchanged. If \(j\) is not active, neither old label is active, and relabeling alone adds no edges. In either case every old active component continues to meet an active label after relabeling, and every closed component remains closed. This proves (5), with no multiplicative \(y\) factor. Multiple child occupations may have the same parent occupation; their selected subsets are disjoint classes, so summing them is correct.

### 2.5 Completion and bit complexity

The four proofs establish (1) inductively, operation by operation. Equation (2) at the root returns exactly the entire table. A direct implementation enumerating states and pairs of states, and parent active sets where necessary, uses \(2^{O(k\log(k+1))}\) elementary transition operations per expression node: squaring the state count or multiplying it by \(2^k\) only changes the constant in the exponent. Merging and restricting partitions costs polynomial time in \(k\).

The coefficients in every resulting table are nonnegative integers at most \(2^n\), where \(n=|V(G)|\). Each selected vertex set contributes once to its particular occupation and partition for fixed \(F\). Products in (3) are exact counts of pairs of disjoint-side choices. Degrees of both variables are at most \(n\). Dense arrays of \((n+1)^2\) coefficients, polynomial-time integer arithmetic, and ordinary polynomial multiplication are sufficient. Intermediate partial sums are no larger than the final counts because all recurrence coefficients are nonnegative. Hence the polynomial overhead is a bit-complexity overhead, not just arithmetic-operation complexity.

For completeness, on a supplied tree decomposition use a nice rooted version with empty root bag. Store the subset of selected vertices in each bag, and their connectivity partition in the already processed selected graph, with a weight \(x\) for each selected vertex forgotten and a weight \(y\) for each component no longer meeting the bag. At introduction choose selected/unselected and create a singleton if selected; introducing an edge merges its endpoints if selected. Forgetting a selected vertex multiplies \(x\), and multiplies \(y\) exactly if it removes the last bag vertex of its component. At a join of two children with the same selected subset, take the generated equivalence relation and multiply the child polynomials; all counted forgotten vertices and closed components are disjoint. This has the same \(2^{O(k\log(k+1))}\) state scale. The empty root accounts for all selected vertices and components. This is the standard tree-decomposition subset/partition method (classical antecedent acknowledged); the active-label device above enables the same asymptotic dependence for arbitrary clique expressions.

## 3. An exact polynomial-time chromatic recovery with preserved width

Let \(G=(V,E)\) be any simple graph with \(n\) vertices and \(m\) edges, and let \(q\ge2\) be a positive integer. Write
\[
 Z_G(q,z)=\sum_{A\subseteq E}q^{c(V,A)}z^{|A|},
\]
with all vertices retained, including isolates. The number of proper \(q\)-colorings is \(Z_G(q,-1)\): use inclusion-exclusion over edges whose endpoints are assigned equal colors, then each component of the equality graph has \(q\) possible colors.

For a positive integer \(t\), form a simple bipartite graph \(H_t\) with the original vertices independent, a private pendant neighbor for each original vertex, and \(t\) mutually nonadjacent new vertices for each edge \(uv\) of \(G\), each adjacent exactly to \(u,v\). All private or edge vertices belong to the other bipartition class. For \(x=-1/q\), we have the exact identity
\[
         Q(H_t;x,q)=x^n(1+x)^n
                       Z_G\big(q,(1+x)^t-1\big).              \tag{6}
\]
To prove it, hold fixed the selection of original vertices and edge vertices and sum first over every private leaf. If an original vertex is not selected, its leaf can be omitted or selected as an isolated component, so the corresponding factor is \(1+xq=0\). All such selections cancel in the sum. If the original vertex is selected, its pendant leaf adds no component when selected, giving factor \(1+x\). Thus only the choice of all original vertices survives, producing the scalar prefactor \(x^n(1+x)^n\). With all original vertices selected, a nonempty subset of the \(t\) new edge vertices for \(uv\) connects \(u,v\); it does not create any component not containing original vertices. The total weight of its nonempty choices is \((1+x)^t-1\). The empty choice has weight 1. Choosing which edges have nonempty subsets yields exactly the right side of (6). This is an identity of signed finite sums, not an oracle that must handle additional vertex weights.

The scalar prefactor is nonzero. Since \(1+x=1-1/q\in(0,1)\), the \(m+1\) activity values \(z_t=(1-1/q)^t-1,\ 1\le t\le m+1\), are distinct rational numbers. From the entire table of \(Q(H_t;x,y)\) we can evaluate (6) at those exact rational points, and univariate interpolation of degree at most \(m\) recovers \(Z_G(q,-1)\). The construction and recovery have polynomial bit complexity: the graphs have \(2n+tm\) vertices, all rational denominators and numerators in the evaluations have polynomial bit length in \(n,m,\log q\), and the Vandermonde system at distinct arguments can be solved by exact rational arithmetic in polynomial time. For example, the products of all \(m\) denominators used in an individual Lagrange term have polynomial total bit length. Zero edges need only the single \(t=1\) evaluation or direct computation.

The key point is width preservation. Suppose \(G\) comes with a vertex cover \(C\) of size \(k\). Give every original vertex in \(C\) a separate permanent label. Use one more label for a currently processed original vertex outside \(C\), one temporary label for a single leaf or an edge-vertex group, and one inert label that receives retired vertices but is never involved in joins.

- First create all original cover vertices, with no edges. Process their private leaves and the edge groups for edges with both ends in \(C\) individually. Create the leaf or the \(t\) group vertices using the temporary label, join to the intended cover endpoint label or both endpoint labels, then relabel all temporary vertices to the inert label.
- For each original vertex \(u\notin C\) in turn, create it with the additional outside-original label. Create its private leaf and every edge group for an edge from \(u\) to the cover, using the same temporary label, the necessary one or two joins, and retirement to the inert label. Finally retire \(u\) itself to the inert label.

There are no edges of \(G\) with both ends outside its vertex cover, so this constructs every part of \(H_t\) exactly once. No label ambiguity or unintended join occurs: the permanent labels hold one original vertex each; the outside label has exactly one current vertex; the temporary label is empty before a fresh group; the inert label is never joined. This is a linear clique expression with at most \(k+3\) labels and polynomial length. The same schedule yields a path decomposition of width at most \(k+1\): keep all vertices of \(C\) in each bag, add the currently processed \(u\) when applicable, add one new leaf or edge vertex at a time, and forget it before continuing. Each edge is covered and bags containing each vertex are consecutive. The largest bag has size \(k+2\). Thus the resulting graphs satisfy both supplied-width promises with a linear bound on \(k\).

## 4. Unconditional quantitative reduction from exact SAT

Lokshtanov–Marx–Saurabh [2, Theorem 6.1] gave the classical ETH lower bound for Chromatic Number parameterized by a supplied vertex cover using a permutation-clique reduction. We instead give a grouped-SAT construction with the necessary stronger exact-count transfer. The construction and its width estimate are unconditional, and the conclusion is a time-bound implication, not a use of ETH.

Start from a 3-CNF with \(r\) variables (remove repeated clauses so the size is polynomial in \(r\)). Partition the variables into \(s=\lceil r/b\rceil\) blocks, where \(b=\lfloor\tfrac12\log_2 r\rfloor\) for sufficiently large \(r\), and let \(d=2^b\). Pad the last block with irrelevant dummy variables if necessary, and enumerate its possible assignments with labels in \([d]\) as for every other block. Thus \(s=O(r/\log r)\), \(d\le\sqrt r=O(r/\log r)\).

We construct a graph with a palette clique of \(q=3d\) vertices, identifying its colors with pairs \((a,\ell)\), \(a\in\{1,2,3\}, \ell\in[d]\). In a proper \(q\)-coloring of the graph every palette vertex has a distinct color, so this identification is forced up to a harmless global permutation. For each block \(i\), introduce three vertices \(v_{i,a}\) (one per palette type \(a\)). To require its color to be one of type \(a\), make it adjacent to every palette vertex of type other than \(a\).

All remaining vertices will be independent of one another. For any such new vertex we can force an allowed list of palette colors \(L\subseteq\{1,2,3\}\times[d]\) by joining it to every palette vertex outside \(L\). Its additional adjacencies to selected block vertices then precisely prohibit the simultaneous assignments that exhaust this list.

First synchronize the three copies of each block. For each \(i\), each \(a=2,3\), and each pair \(\ell\ne h\), create a vertex with allowed list \(\{(1,\ell),(a,h)\}\), adjacent to \(v_{i,1}\) and \(v_{i,a}\). Its list is exhausted precisely when these respective block copies use assignment \(\ell\) and \(h\). Because the two palette types are disjoint, there is no unintended reversed assignment. These constraints for all unequal pairs force all three copies of each block to describe the same assignment. Conversely if the copies agree, all these vertices have a color available.

Next consider a clause. It involves \(j\le3\) distinct blocks; assign these blocks distinct types \(a\in\{1,\ldots,j\}\) for this clause only. For every tuple of assignments to these \(j\) blocks that makes this clause false, make a vertex adjacent to the corresponding \(j\) block-copy vertices \(v_{i,a}\), with allowed list consisting exactly of the \(j\) colors \((a,\ell)\) of that forbidden tuple. Each neighbor has its own distinct palette type, so it excludes only the corresponding single list entry if its assignment matches. The list is exhausted exactly for the tuple that falsifies the clause. A clause involving several literals in the same block is tested on that block's one assignment, so this construction also handles repeated block occurrence or a clause involving only one block. The constraints therefore forbid precisely every false clause assignment.

The resulting graph is \(q\)-colorable iff the original 3-CNF is satisfiable. Every edge meets the set of all palette vertices and all \(3s\) block-copy vertices; all other vertices are independent. The given vertex cover has size \(k=q+3s=O(r/\log r)\). The number of synchronization vertices is \(O(sd^2)\), and the clause witnesses number at most \(d^3\) per clause; all edges and vertices are polynomial in \(r\). The color count is \(q\ge2\).

We now recover the exact number of satisfying assignments, despite the fact that a valid block assignment can have several ways of coloring its auxiliary vertices. With the palette coloring fixed, a choice of all block-copy colors has, for each constraint vertex, between zero and three allowed colors remaining. Write \(M\) for the number of constraint vertices. The product \(w\) of these numbers is zero exactly if some synchronization or clause condition fails. Otherwise it is a positive integer of the form
\[
                  w=2^a3^b,\qquad a,b\ge0,\quad a+b\le M.
\tag{7}
\]
The constraint vertices are independent, so \(w\) is the exact number of extensions to them for that block-color choice. In particular their possible positive products belong to the set of \(D=\binom{M+2}{2}\) distinct integers in (7), by unique factorization.

For \(1\le h\le D\), replace *each* constraint vertex by \(h\) independent false twins with the same neighbors. All constraints on the core are unchanged, the vertex-cover bound is unchanged, and the extension count for a block-color choice becomes \(w^h\). Let \(C_h\) be the resulting number of proper \(q\)-colorings divided by \(q!\); the factor \(q!\) counts the bijections of the palette clique to its fixed color names, and every such choice gives the same extension count. Then
\[
                          C_h=\sum_{w>0} n_w w^h,            \tag{8}
\]
where \(n_w\) is the number of block-color choices with product \(w\), and the sum is over exactly the \(D\) candidate distinct products, allowing zero counts. The \(D\) equations with exponents \(1,\ldots,D\) have nonsingular matrix: this is the usual Vandermonde matrix with exponents \(0,\ldots,D-1\) followed by multiplication of each column by its nonzero \(w\). Hence they recover all \(n_w\) by exact rational arithmetic, including the case \(D=1\). Summing \(n_w\) counts precisely the synchronized block-copy choices that satisfy all clauses, each now counted once. Dividing by \(2^{sb-r}\) removes the choices of irrelevant dummy variables in the last block. All counts, powers \(w^h\), and graphs have polynomial size/bit length in the source length because \(M,D,d,s\) are polynomial in \(r\); exact Vandermonde interpolation is polynomial time. This yields an exact counting reduction with no multiplicity ambiguity.

Apply Section 3 to each cloned instance to recover the proper \(q\)-coloring count from the full tables on its incidence graphs. The supplied linear clique expressions have width at most \(k+3=O(r/\log r)\), the supplied path decompositions width at most \(k+1\), and the overall number and encoding length of all query graphs are polynomial. The resulting time bound is exactly Theorem 2's implication. It applies to variable numerical evaluation at \((-1/q,q)\) as well. This proof uses no lower-bound hypothesis. Historically, under traditional ETH the decision consequence would imply the familiar \(2^{o(k\log k)}\) conditional impossibility. In view of the reported [5] and [6] refutations, we retain that only as the logical implication and emphasize the new quantitative speed-transfer consequence.

## 5. An unconditional Bell-number obstruction to linear-state compression

Let \(j\ge1\). For each set partition \(\pi\) of \([j]\), make a base graph \(G_\pi\) with \(j\) original vertices carrying distinct labels \(1,\ldots,j\), with edges joining every pair in each block of \(\pi\) and no other edges. It has a width-\(j\) expression of length \(O(j^2)\): create the vertices independently and join the appropriate pairs of distinct singleton labels. Work in expressions with \(j+3\) labels, reserving three empty labels for the context.

For each partition \(\tau\) of \([j]\), construct a unary expression context \(C_\tau\) as follows; every step appends vertices by disjoint union, adds edges by complete joins, and if needed relabels. First append one private pendant leaf to each original vertex. For every block \(B\in\tau\), append one center vertex adjacent to exactly the original vertices whose labels belong to \(B\), and one private pendant leaf adjacent only to that center. Use two temporary labels and a third inert label: create each private leaf alone with a fresh temporary label, join it to its required singleton original or center label, and retire that leaf to the inert label. A center also has a temporary singleton label until its neighbors and pendant leaf have been joined, after which it is retired to the inert label. The inert label is never joined. Thus \(C_\tau\) is fixed independently of \(\pi\), uses \(j+3\) labels, and has length \(O(j^2)\); it is unary in the input expression and creates no unintended edges. Its core vertices are the \(j\) original vertices and the \(|\tau|\) centers; each has a single private leaf.

Write \(\mathbb K=\mathbb Q(x,y)\). Consider the \(B_j\times B_j\) connection matrix with entries
\[
                           M_{\pi,\tau}=Q(C_\tau(G_\pi);x,y).
\]
At the formal substitution \(x=-1/y\) in \(\mathbb Q(y)\), the signed pendant cancellation from Section 3 kills every selection missing any core vertex. If all core vertices are selected, the graph of core vertices has exactly \(|\pi\vee\tau|\) connected components: original clique edges impose the equivalence relation \(\pi\), and centers impose the relation \(\tau\); every center is attached to at least one original vertex, so no extra components occur. The symbol \(\vee\) denotes the join in the lattice of set partitions ordered by refinement. Therefore
\[
                M_{\pi,\tau}\big|_{x=-1/y}
                   =[x(1+x)]^{j+|\tau|}\,y^{|\pi\vee\tau|}.
\tag{9}
\]
The nonzero multiplier depends only on the column \(\tau\).

For partitions on \([j]\), define \(Z_{\pi,\rho}=1_{\pi\le\rho}\), the zeta matrix for refinement. For an integer \(y\ge j\), the number of functions from the blocks of \(\pi\vee\tau\) to \(y\) colors is \(y^{|\pi\vee\tau|}\). Group these functions by the exact partition \(\rho\) into common-color classes, which is coarser than both \(\pi\) and \(\tau\); the number for that exact partition is the falling factorial \((y)_{\underline{|\rho|}}\). Thus by polynomial identity for all formal \(y\),
\[
             (y^{|\pi\vee\tau|})_{\pi,\tau}
               = Z\,\mathrm{diag}((y)_{\underline{|\rho|}})_\rho\, Z^{T}.
\tag{10}
\]
An ordering extending refinement makes \(Z\) triangular with diagonal 1. Every displayed diagonal polynomial is nonzero. It follows that (10) has rank \(B_j\) over \(\mathbb Q(y)\). By (9) the determinant of \(M\) at \(x=-1/y\) is nonzero. Since its original entries are polynomials in \(x,y\), its determinant could not have been identically zero in two variables. This proves full rank of the original matrix over \(\mathbb K\) as well. In particular no issue of specializing internal rational state formulas at a potential pole is needed.

To make the state-model consequence precise, suppose a representation assigns to a labeled expression a vector \(v\in\mathbb K^{D(k)}\), and for each fixed unary context the final exact polynomial is given by a linear functional of \(v\) over \(\mathbb K\), with the functional depending on the context but not on its inserted base expression. This includes usual linear propagation of states under unary operations and bilinear combination under disjoint union with a fixed other graph. If affine maps are allowed, adjoining a coordinate 1 converts them into linear maps and changes \(D(k)\) by only one. Then the rows of the connection matrix factor through the base vectors, so its rank is at most \(D(j+3)\). This proves \(D(j+3)\ge B_j\). The same proof applies to a common state representation of dimension \(D(k,N)\) for polynomially bounded input lengths, by using all the displayed bases and contexts at one common polynomial upper length bound; the base expressions can even be padded to the same length with harmless joins on empty reserved labels. A Bell number grows as \(2^{\Omega(j\log j)}\), already by partitions into pairs (and one singleton if \(j\) is odd). Thus a uniform \(2^{O(k)}\operatorname{poly}(N)\) linear-state dimension is impossible. This is a rank lower bound on exact representations, not a lower bound on arbitrary nonlinear algorithms, arbitrary bit complexity, approximation, or particular fixed numerical points. It is unconditional and does not appeal to ETH.

## 6. Fixed integer component weights and scope

There is a useful distinction between the full polynomial and its fixed nonnegative integer \(y\)-specializations. For fixed \(q\ge1\),
\[
                  Q(G;x,q)=
  \sum_{\substack{S\subseteq V(G),\quad \sigma:S\to[q]\\
          \sigma\text{ constant on every edge in }G[S]}}
                    x^{|S|}.
\]
Equivalently each vertex is either absent (state zero) or selected with one of \(q\) colors, and adjacent nonzero states must agree. This is a fixed finite-state graph-homomorphism weight sum. On a supplied clique expression one can store for each label the subset of nonzero colors currently present; an empty subset means it has no selected vertices. At disjoint union combine the per-label subsets by union and multiply weights. At relabeling unite the two relevant subsets; at a complete join between two labels, discard the state unless one subset is empty or both subsets consist of the same single color. This exactly enforces all cross-edge constraints, including repeated joins. Vertex creation has the obvious absent/selected choices. Summing all root states gives the polynomial in \(x\). There are \(2^{qk}\) states, making the implementation singly exponential in \(k\) for every fixed \(q\), and bit complexity polynomial in the expression size and coefficient output size. The case \(q=0\) is the constant 1. This elementary fixed-state computation is an antecedent type of algorithm, included to distinguish the problem of exact *full* coefficient computation and variable numerical evaluation. The speed-transfer construction uses variable \(q\) and does not imply the same conclusion at fixed \(y\).

The proof actually gives the same quantitative speed transfer for exact rational point evaluation with both coordinates supplied as part of the input, even restricted to \((x,y)=(-1/q,q)\): the queries in (6) all use the same supplied \(q\) and same \(x\), varying only the graph. The full polynomial is one way to answer these evaluations. We do not classify the best dependence at all individual fixed algebraic points; that is a distinct parameterized problem.

## References and scope

[1] P. Tittmann, I. Averbouch and J. A. Makowsky, *The enumeration of vertex induced subgraphs with respect to the number of components*, European Journal of Combinatorics **32** (2011), 954–974, DOI [10.1016/j.ejc.2011.03.017](https://doi.org/10.1016/j.ejc.2011.03.017). [Actual arXiv:0812.4147v2](https://arxiv.org/pdf/0812.4147v2), §9.2, printed p.20/PDF p.21, Propositions 31–32 (journal 32–33) and the immediately following explicit clique-width question. Their general FPT statements and doubly exponential bound are credited.

[2] D. Lokshtanov, D. Marx, S. Saurabh, *Slightly superexponential parameterized problems*, SIAM J. Comput. **47** (2018), 675–702, DOI [10.1137/16M1104834](https://doi.org/10.1137/16M1104834), [arXiv:1902.08723](https://arxiv.org/abs/1902.08723), Theorem 6.1 and §7. This is the classical conditional vertex-cover-parameterized chromatic decision lower bound. The direct 3-SAT grouping and multiplicity interpolation in Section 4 give the unconditional exact-count speed transfer, without relying on traditional ETH.

[3] B. Courcelle, J. A. Makowsky, U. Rotics, *On the fixed parameter complexity of graph enumeration problems definable in monadic second-order logic*, Discrete Applied Mathematics **108** (2001), 23–52. The general logical FPT antecedent explicitly invoked by [1].

[4] H. L. Bodlaender, M. Cygan, S. Kratsch, J. Nederlof, *Deterministic single exponential time algorithms for connectivity problems parameterized by treewidth*, Information and Computation **243** (2015), 86–111. Standard partition and rank-based dynamic programming for connectivity tasks; the exact full component-count coefficient table differs from decision/single-connectivity problems.

[5] OpenAI, *The Exponential Time Hypothesis is False*, October 25, 2026, family 378, [primary paper and repository](https://github.com/openai/math/tree/main/preprints/The-Exponential-Time-Hypothesis-is-False-October-25-2026), [Lean scope record](https://github.com/openai/math/blob/main/lean/docs/378.md). Reported subexponential deterministic exact counting for fixed-width CNF, with the October 25 manuscript's general bound \(2^{O_k(r\log\log r/\sqrt{\log r})}\operatorname{poly}(|I|)\) and a slightly weaker documented machine-checked bound. We do not independently certify these proofs.

[6] Anthropic, *A 2^{o(n)} time algorithm for 3-SAT*, October 26, 2026, [primary formal-math repository](https://github.com/anthropics/formal-math/tree/main/eth). Independently reports both a refutation of traditional ETH and exact fixed-width counting in subexponential time. Both recent claims are directly relevant to the status of old ETH-based conditional hardness arguments.

The exact source question concerns the full bivariate polynomial. Earlier fixed-point dichotomies and ordinary #P-hardness, and generic logical FPT theorems, are not claimed as new. The new algorithm stores only a selected set of glued labels and its partition. The width-preserving signed identity gives an unconditional quantitative speed transfer for exact SAT, and the Bell-rank proof establishes a matching obstruction for linear-state representations, not arbitrary algorithms. Current scoped prior search found the above antecedents and related connectivity-state algorithms, not the exact full coefficient theorem described here. Independent cold mathematical audits reconstructed the original algorithm, signed recovery, grouped decision reduction, and the new exact-count amplification and Bell-rank proof. The latter two were freshly checked after the explicit ETH caveat. Scoped screening of the actual historical source, recent literature, own repository, WRS (14,045 entries) and AIRR (5,205 entries) found no matching full-coefficient clique-width complexity result. The fixed-point classification is separate. No exhaustive priority assertion is made.

Exact diagnostic: `SubgraphComponentCliqueWidthActiveLabelChecks.py` (8296 bytes) compares every auxiliary DP state against independent exhaustive subsets on randomly generated clique expressions, including multiple joins/relabels and overlapping label occupations. Additional exact rational arithmetic checks test (6), signed connection entries (9), and grouped-count interpolation (8); the finite rank checks use arithmetic modulo 1009. Replayed output:

```
PASS 7748 exact comparisons of complete auxiliary state tables
PASS 99 exact incidence/leaf-cancellation evaluations
PASS 30 exact signed connection entries; ranks [1, 2, 5, 15, 52]
PASS 5 exact grouped-count multiplicity inversions
```
These finite checks supplement the exact proof; neither the algorithmic upper bound nor the rank obstruction or speed transfer is inferred from a diagnostic.
