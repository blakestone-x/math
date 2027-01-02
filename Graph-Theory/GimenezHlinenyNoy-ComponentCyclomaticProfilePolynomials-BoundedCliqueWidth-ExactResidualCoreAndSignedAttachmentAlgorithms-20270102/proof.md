# Exact bounded-cyclomatic component and truncated-degree profile polynomials at bounded clique-width

## Abstract

For a finite simple graph \(G=(V,E)\), let \(c_j(F)\) count the connected components of the spanning subgraph \((V,F)\) with cyclomatic number \(j\), including isolated vertices in \(c_0\). We prove that for every fixed \(h\ge0\) the full multivariate polynomial
\[
 Z_{G,h}(q_0,\ldots,q_h,v)
   =\sum_{F\subseteq E}v^{|F|}\prod_{j=0}^h q_j^{c_j(F)}
\]
is computable in deterministic polynomial bit time on every graph class of bounded clique-width. More precisely its computation from a supplied \(k\)-expression is XP in \((k,h)\), with time \(f(k,h)(n+1)^{f(k,h)}\operatorname{poly}(L)\) for expression length \(L\). No bound is imposed on the cyclomatic numbers of components not tracked in the polynomial.

This is a strict structural extension of the full bicircular Tutte algorithm [B] based on marking tree components. The new ingredient is a finite-state **residual-core** construction: in a partially built connected component destined to be a minimum-degree-two core of cyclomatic number \(j\), guess its final vertex degrees \(d\) and keep the total target excess \(B=\sum(d-2)\). The total remaining incidence capacity is exactly \(B+2-2c\), where \(c\) is its current cyclomatic number. Since \(B\le2j-2\), no more than \(2j\) unsaturated vertices are ever needed in its compressed connected-component state. Their labels, residual degrees, and mutual selected-edge adjacency suffice; saturated vertices never receive further edges. Unbounded subdivisions therefore do not cause an unbounded state type. We combine this with exact determinant cancellation of all directed cycles in the attached trees, extending [B]'s variable-induced-subset role construction.

The output counts, in particular, pseudoforests by the exact number of tree and unicyclic components, bicyclic and higher fixed-excess component profiles, and arbitrary spanning subgraphs by their numbers of all low-cyclomatic components. It also counts subgraphs all of whose connected components have bounded cyclomatic number. The method additionally permits arbitrary vertex-specific weights by each degree below any fixed threshold and the entire unbounded degree tail; in particular it yields the exact full leaf-count polynomial of spanning trees without bounding their maximum degree (Section 6.2 below). As a direct consequence of [B]'s \(h=0\) case and the standard circuit definition of \(k'\)-circular matroids, the entire Tutte polynomial of every \(k'\)-circular matroid presented by a graph of bounded clique-width is polynomial-time computable, even when \(k'\ge1\) is supplied in binary.

No polynomial algorithm for the full **graphic** Tutte polynomial at bounded clique-width is asserted.

## 1. Prior and precise scope

The 2006 full graphic Tutte and U-polynomial algorithms of Giménez, Hliněný and Noy [GHN] give subexponential time at bounded clique-width; their introductory discussion explicitly leaves polynomial time versus #P-hardness open. Their initial special case is unrooted forest counting in cographs. Our previous papers [F1,F2] give exact polynomial-time forest counts in cographs and at every fixed clique-width via a signed determinant/matching identity; [B] extends this to the full two-variable Tutte polynomial of **bicircular** matroids by selecting the union of marked tree components and explicitly choosing outgoing arrows. The present proof uses those antecedents in full, and does not re-claim them separately. The new theorem is the whole finite low-cyclomatic-component distribution, via a finite type space of partial minimum-degree-two cores; it applies to spanning **edge** subsets, not induced vertex subsets.

For comparison, the subgraph component polynomial of Tittmann–Averbouch–Makowsky [TAM] counts the components of vertex-induced subgraphs and is different: its selected edge set is prescribed once its vertices are chosen. Our polynomial sums over all \(2^{|E|}\) actual edge subsets. The broader graph Tutte/U polynomials record different data and their existing general subexponential algorithms are credited. The exact MSOL-Ising polynomial theorem of Kotek (arXiv:1505.06617, Definition 5 and Theorem 6) concerns vertex partitions and edge sets determined by their endpoint parts (Section 2.2), not arbitrary independently chosen spanning edges with the connectivity restrictions of (1). We do not assert a nondefinability theorem in that framework; the present proof is an explicit separate edge-subset algorithm.

All graphs in our theorem are finite simple undirected graphs. The given \(k\)-expression has isolated vertex creation, binary disjoint union, label relabeling, and complete join between two distinct labels. As in [F2,B], normalize it to irredundant joins: for each original join, track its two labels through all ancestor relabelings; remove it if an ancestor join later joins their two trajectory labels. Every edge's last insertion is retained, and all earlier insertions of the same pair are removed. This costs polynomial time in the expression length and adds no labels. Every actual edge thus has a unique insertion operation. All later choices are organized by this operation.

Define \(\beta(C)=|E(C)|-|V(C)|+1\) for each connected graph \(C\), and put
\[
 Z_{G,h}(\mathbf q,v)=\sum_{F\subseteq E}v^{|F|}
                              \prod_{j=0}^h q_j^{c_j(F)},\quad
 c_j(F)=\#\{C\text{ component of }(V,F):\beta(C)=j\}.              \tag{1}
\]
The empty graph contributes one. All labels and edges are actual vertices and edges, not unlabeled isomorphism classes.

## 2. Marking the low-cyclomatic components

Set \(a_j=q_j-1\). For every edge subset \(F\), expand the factor for each component with cyclomatic number \(j\le h\) as \(q_j=1+a_j\). Interpret \(a_j\) as a mark designating that component, and interpret the unmarked term as one. Components with cyclomatic number \(>h\) are always unmarked. The vertex union of the marked components of each type is a set \(U_j\), and every remaining vertex lies in \(W=V\setminus\bigcup_{j=0}^h U_j\). These sets form an ordered partition of \(V\). Every chosen edge lies inside one part; no selected edge joins different parts. On \(W\) every possible edge can independently be included or omitted, giving \((1+v)^{|E(G[W])|}\). For \(j\ge0\) let
\[
 K_j(H;a,v)=\sum_{\substack{J\subseteq E(H)\\
                   \text{every component of }(V(H),J)\text{ has }\beta=j}}
                                a^{c(V(H),J)}v^{|J|}.
\]
The empty-vertex value is one; no nonempty tree-only component qualifies for \(j>0\). The marking bijection gives
\[
 \boxed{\displaystyle
 Z_{G,h}(\mathbf q,v)=
   \sum_{V=W\sqcup U_0\sqcup\cdots\sqcup U_h}
       (1+v)^{|E(G[W])|}\prod_{j=0}^h K_j(G[U_j];a_j,v).}         \tag{2}
\]
Everything here is exact; the seemingly exponential partition sum is not itself the proposed algorithm. For \(j=0\), \(K_0\) is the unrooted forest polynomial of [F1,F2,B] and its signed roles are recalled below. The new task is counting all components with a fixed positive cyclomatic number in each designated class.

## 3. Canonical two-core and a signed attachment identity

Let \(C\) be any finite connected graph with \(\beta(C)\ge1\). Repeatedly delete leaves (degree one); because the connected graph contains a cycle, each deletion leaves a nonempty connected graph still containing a cycle. The final graph \(Q\) is connected, nonempty, has minimum degree at least two, and keeps the same cyclomatic number because each leaf deletion removes one vertex and one edge. This is the unique two-core. To verify uniqueness, no leaf deletion can remove a vertex from any subgraph of minimum degree at least two: all its at least two neighbors within that subgraph remain unless an earlier such vertex was removed, which is excluded by induction. The surviving graph therefore contains every such subgraph and is itself one. The same final vertex set is obtained in any deletion order.

The edges outside the core form trees attached individually at a unique core vertex. One proof reverses the deletion order, adding each removed leaf and its single edge to the already present graph. This constructs one rooted tree at each core vertex, with no connection to another core vertex outside the core edges. Consequently the decomposition of a connected component into its core and one rooted tree (possibly a singleton) attached to every core vertex is canonical.

Conversely choose a nonempty connected core of minimum degree at least two and cyclomatic number \(j\), and attach disjoint rooted trees with one root at each core vertex and no other core vertices in any attached tree. The resulting connected graph has cyclomatic number \(j\) and exactly the given core: it is removed by deleting the noncore leaves, while no core vertex can disappear. These statements apply componentwise for \(j\ge1\).

For a designated part \(U=U_j\) choose its core subset \(D\subseteq U\). On \(D\) choose any edge subgraph \(Q\subseteq E(G[D])\) in which every connected component has minimum degree at least two and cyclomatic number \(j\), with weight \(a_j^{c(D,Q)}v^{|Q|}\). If \(D=\varnothing\), the choice \(Q=\varnothing\) has weight one. The noncore vertices \(U\setminus D\) may each either be a determinant-role vertex in a chosen \(S\subseteq U\setminus D\), or an ordinary arrow-source vertex. Give the determinant-role set the factor \((-1)^{|S|}\det(v A[S])\), using the induced host adjacency. Every ordinary source chooses exactly one neighbor in the whole \(G[U]\) as its arrow target, with weight \(v\). Core vertices have no outgoing arrow in this attachment construction. Their separately chosen undirected core edges are not arrows.

For each fixed choice of the core subset and core edge set, expand the determinant as marked directed cycles, exactly as in [B]. After forgetting which directed cycles are marked, every directed cycle of the resulting partial function is entirely within the noncore vertices, since no core sends an arrow. Any subset of these cycles is the marked determinant set, with the sign \((-1)^{\#\text{marked cycles}}\). The sum cancels unless there is no directed cycle. Opposite arrows on one edge form a two-cycle and are canceled as well. In every survivor each noncore vertex has exactly one outgoing arrow; core vertices are the only sinks. Following arrows therefore yields a unique sink, and along each arrow the sink is unchanged. It follows that each weak component is a distinct tree with one core vertex as root, including isolated roots. In particular if \(D=\varnothing\) and \(U\ne\varnothing\), nothing survives: a finite nonempty partial function with every vertex sending an arrow has a directed cycle. No additional multiplicity remains because the orientation of each attachment tree toward its root is unique. Its contribution is \(v\) to the power of its number of edges.

Adding the chosen core edges to the surviving attachment trees produces exactly the canonical decomposition of every \(j\)-cyclomatic-component subgraph on \(U\), with its weight. Thus the described signed sum equals \(K_j(G[U];a_j,v)\) for every \(j\ge1\), also in the empty case. It is important that an ordinary arrow may target **any** vertex of its own part \(U\), regardless of core, determinant, or other ordinary role. There are no restrictions on incoming arrow counts, and no arrow may target a different marked part or \(W\).

For \(j=0\), use the established signed unrooted forest identity [B]: choose a determinant subset \(S\), single-root vertices (weight \(a_0\)), matching-endpoint vertices paired by edges (each selected matching edge weight \(-a_0v\)), and ordinary arrow sources (exactly one neighbor within \(U_0\), weight \(v\)). Determinant subset weight is again \((-1)^{|S|}\det(v A[S])\). Cycle marking cancels all nonforests; surviving sink trees are either rooted at a single root, or two such trees joined by a distinguished matching edge between their sinks. Each tree on \(m\) vertices is counted \(m\) times with sign positive and \(m-1\) times with sign negative, all with the common weight \(a_0v^{m-1}\); their net is the unrooted forest weight.

Thus all tree/attachment information in (2) is handled by determinant, single-root, matching, and ordinary arrow roles and weights. The only new part is efficient counting of core subgraphs on the chosen \(D_j\).

## 4. Finite residual-degree types for core components

Fix \(j\ge1\). In a final connected core \(Q\) of cyclomatic number \(j\) and minimum degree at least two, its true vertex degrees \(d_x\) satisfy
\[
 \sum_{x\in V(Q)}(d_x-2)=2|E(Q)|-2|V(Q)|=2j-2.                 \tag{3}
\]
In particular \(2\le d_x\le 2j\). We guess these **target degrees** when selecting each vertex into the core-role part \(D_j\). At any partial expression, use selected core edges inserted so far. Every such vertex has a current degree at most its target \(d_x\); its residual degree (remaining capacity) is \(r_x=d_x-\deg(x)\ge0\). No later edge may touch a saturated vertex, namely one with residual zero.

For each connected component \(H\) of this partial core graph, including isolated selected core-role vertices, set
\[
 B_H=\sum_{x\in V(H)}(d_x-2),\qquad
 c_H=|E(H)|-|V(H)|+1 .
\]
A component of the partial core graph contained in a valid final component satisfies \(B_H\le2j-2\) and \(0\le c_H\le j\): its target excess is at most that of its containing final component because each summand is nonnegative; its cycle rank is at most that of any supergraph, for example because adjoining one edge to a connected component or merging components cannot reduce the total cycle rank. We safely reject any partial component violating either bound. Its total remaining capacity is exactly
\[
 \sum_{x\in V(H)}r_x
   =\sum_x d_x-2|E(H)|
   =B_H+2-2c_H
   \le 2j .                                                    \tag{4}
\]
Thus there are at most \(2j\) unsaturated vertices of \(H\), **even when \(H\) has arbitrarily many vertices**.

For a component with nonempty unsaturated set, its type consists of:
1. the two integers \(B_H,c_H\);
2. the graph induced by its unsaturated vertices using only already selected core edges;
3. at every vertex of this small induced graph, its current clique-expression label and its positive residual degree.

The type is considered up to isomorphism preserving the labels and residual degrees; enumerate a canonical representative by brute permutation of at most \(2j\) vertices. We do not need labels or identities of saturated vertices; they can never receive another edge. We do not keep adjacency to any saturated vertex, nor the lengths of paths through such vertices. Their presence is included in the exact integers \(B_H,c_H\). All residuals are at most \(2j\), and \(B_H,c_H\) in finite ranges, so the number of types is at most
\[
 (2j-1)(j+1)\sum_{\ell=1}^{2j}
                  (2jk)^\ell 2^{\binom{\ell}{2}}               \tag{5}
\]
by simply enumerating labeled small graphs and vertex attributes (this is an upper bound; canonical isomorphism only decreases it). Types not satisfying the capacity identity (4) may be omitted.

If a component has no unsaturated vertices, it is finished: its degrees already equal its targets, and it cannot ever acquire another selected edge. Accept it if and only if \(c_H=j\). In this case it has minimum degree at least two, and (4) also gives \(B_H=2j-2\). Multiply by its component weight \(a_j\) exactly once when it becomes finished and remove it from the list of active components. If \(c_H\ne j\), reject permanently: no later valid sequence could remedy it. This check is exact, even when no other active components remain.

Record only the histogram of the finitely many active types. Each multiplicity is at most \(n\). Every concrete partial selected core graph with this histogram has the same number of continuations of each type at the next operation, as follows.

### 4.1. Creation, union, relabeling

A new core vertex of current label \(i\), with chosen target \(d\in\{2,\ldots,2j\}\), gives the active singleton type \(B=d-2,c=0\), residual \(d\), label \(i\), no adjacency. No weights arise at creation. Disjoint union adds the histograms and creates no selected edges. Relabeling maps the active vertex labels, preserves all residuals, adjacencies and \(B,c\), canonicalizes, and merges identical types. No saturated vertices need relabeling in the state since no future edge can touch them.

### 4.2. One-edge update within a complete join

Suppose the current host operation inserts all edges between distinct labels \(i,i'\). Consider adding **one** selected core edge of this \(j\)-part. Choose an unsaturated vertex of label \(i\) and an unsaturated vertex of label \(i'\).

* If they lie in different active components, merge the types by disjoint union of their small active graphs and the newly added edge. The new target excess is \(B=B_1+B_2\) and the cyclomatic number is \(c=c_1+c_2\). These are exact because the single joining edge connects two components without adding a cycle. Decrease the residual at both endpoints by one, remove the newly saturated vertices and all their incident edges from the stored active graph, and canonicalize. If a bound \(B\le 2j-2\), \(c\le j\) fails, reject. If all residuals vanish, apply the finished-component test above and remove an accepted core with factor \(a_j\).
* If they lie in the same active component, require that they are not adjacent in its stored active graph. Thus the edge has not already been selected. Add that edge, increase \(c\) by one, leave \(B\) unchanged, decrease endpoint residuals and discard newly saturated vertices from the active graph. Again apply the same bounds and completion test.

Both choices multiply by edge weight \(v\). No edge between two different active components could be an existing selected edge, because it would connect them. In the same component, both endpoints are unsaturated and their actual selected-edge adjacency is stored; this is precisely the information needed to avoid repeating an edge. No other adjacency matters: the current host join offers **all** pairs of these labels, and by irredundancy none were host edges before this operation. In its sequential internal implementation, the only now forbidden offered edges are those already selected in earlier steps of this same operation. Existing selected edges are detected by the above adjacency rule; an edge with a saturated endpoint is unavailable automatically.

Here are exact multiplicities of choices. Enumerate ordered pairs of active-component types \((T,T')\), in the convention that the first component supplies the endpoint labeled \(i\), the second supplies the endpoint labeled \(i'\). For distinct components the number of choices of actual components is \(m_Tm_{T'}\) when the two types differ and \(m_T(m_T-1)\) when they are equal; enumerate the vertices with the required labels in the two canonical type representatives. Every such ordered component/vertex pair is one actual offered edge. Because labels \(i,i'\) are distinct, the endpoint order is determined by the edge, so no factor two is needed. For a single actual component of type \(T\), use multiplicity \(m_T\) and enumerate ordered pairs of representative vertices with the given labels and no existing adjacency. Isomorphic or automorphic choices can produce the same new canonical type, but they correspond to different actual edges and must all contribute; summing them is correct. The resulting histogram updates use only the stored types and multiplicities, and not the identities of suppressed saturated vertices. This gives a fixed, finite description of every one-edge transition with exact multiplicities.

### 4.3. From ordered additions to unordered edge subsets

A host join may choose an arbitrary subset of the offered core edges. Starting from its incoming histogram table, form table \(D_b\) by performing exactly \(b\) consecutive one-edge updates of Section 4.2, including the scalar weights and type multiplicities; \(D_0\) is the incoming table. Use \(0\le b\le jn\), which suffices because each selected core vertex's degree is at most \(2j\), so at most \(jn\) core edges can ever be chosen in the entire graph. A larger \(b\) cannot occur. Then the correct output table of the join is
\[
                       \sum_{b=0}^{jn}\frac{D_b}{b!}.           \tag{6}
\]
We justify exact division in the coefficient ring, not just a formal rational computation. Fix a concrete incoming partial structure and an unordered subset of the new core edges that is compatible with the target degrees, has every still-active resulting component satisfying the bounds, and every newly saturated resulting component having \(c=j\). It can be added in **all** \(b!\) orders. Each interim degree cannot exceed its final resulting degree. Each interim component is a subgraph of some resulting component, so its target excess is bounded by the latter's nonnegative excess and its cycle rank by that component's cycle rank. Hence it cannot fail the two bounds prematurely. If an interim component becomes saturated, no later edge of this compatible subset can touch it since its endpoint degrees already equal their prescribed targets. It is then exactly the corresponding finished resulting component and has \(c=j\). Thus no intermediate finished-component test rejects a valid final subset. Nor is any edge repeated, since the subset has distinct edges. All these orders give the same final histogram, scalar \(v^b\), and the same factor \(a_j\) for every core component completed in the join, once each. Conversely, every sequence of \(b\) permitted updates chooses \(b\) distinct offered edges satisfying all target-degree and resulting component constraints. Thus each compatible concrete unordered subset is counted exactly \(b!\) times, with identical polynomial weight in its final histogram.

Aggregating over concrete incoming structures preserves this exact divisibility even when their weights have signs or include determinant coefficient vectors from another role. It follows that \(D_b/b!\) has integer polynomial entries, and (6) counts each unordered subset exactly once. The number of transition types and the number of possible histogram states are independent of \(n\) except for the integer multiplicities. Repeating one-edge transitions at most \(jn\) times therefore takes polynomial time at fixed \(j,k\).

At the end of the full graph expression, retain only the empty active histogram. Every selected core vertex is then saturated with its guessed target degree, and every connected core component has been accepted with cyclomatic number \(j\). For a resulting valid selected core graph, the target degree assignments are **unique**, namely its actual degrees. Thus no multiplicity from the initial guesses remains. Conversely every valid selected core graph survives by using its actual degree guesses, since every interim component is contained in a final component satisfying (3), all its degrees and capacity bounds are retained, and the completion tests hold. Irredundant host joins and (6) count its actual selected edges exactly once.

This proves the finite-state core enumeration for any designated core-role vertex subset, jointly with any other bookkeeping that only records vertex labels and scalar weights of permanent vertex roles.

## 5. Combining core, tree, and attachment roles in one dynamic program

We now implement (2) and (3) simultaneously, recalling the determinant coefficient mechanism of [F2,B] with the necessary role-label refinement.

For each created vertex choose exactly one part \(W,U_0,\ldots,U_h\). If it is in \(W\), it has the outside role. If in \(U_0\), choose one of the determinant, single-root, matching endpoint, ordinary arrow-source roles of Section 3. If in \(U_j\) for \(j\ge1\), choose a determinant, ordinary arrow-source, or core role; for the last, additionally choose target degree \(2,\ldots,2j\) and create the corresponding active singleton of Section 4.1. Ordinary sources and matching endpoints begin open; each must be completed once. Core vertices send no ordinary arrow. Determinant vertices have no scalar root weight, and contribute a scalar sign \(-1\) each.

For each host label \(i\), keep:
* the count \(w_i\) of outside vertices;
* for each \(0\le j\le h\), the count \(u_{j,i}\) of all vertices of marked part \(U_j\), and the count \(o_{j,i}\) of open ordinary sources of that part;
* the count \(m_i\) of open matching endpoints in \(U_0\).

Also keep one histogram of Section 4 for each \(1\le j\le h\). The counters are \(O(k(h+1))\) integers, each at most \(n\); the number of histogram coordinates depends only on \(k,h\) by (5). Notice that once a core vertex becomes saturated, it remains counted in its permanent \(u_{j,i}\), because it can be an incoming target of an ordinary arrow. At relabeling those counts include all vertices, even the suppressed saturated ones. The histogram alone would not suffice for arrow targets; this is why \(u_{j,i}\) is independently stored.

### 5.1. Simultaneous determinant compression

Let \(S_j\) be the set of determinant-role vertices in \(U_j\), and \(S=\bigsqcup_j S_j\). The determinant matrix is block diagonal by part, with blocks \(v A[S_j]\) of currently inserted edges. Give its row indicators the refined label \((j,i)\) for marked part \(j\) and current host label \(i\), so there are \(K=k(h+1)\) refined labels. The unmarked outside vertices, ordinary sources, roots, matching endpoints, and core vertices do not occur in this matrix.

For exact coefficient compression use the generic auxiliary \(K\)-by-\(K\) matrix \(X\) and row indicator matrix \(L_S\), and represent
\[
 P_S(X)=\det(A+L_S X L_S^T)
   =\sum_{I,J\subseteq[K],\,|I|=|J|} p_{I,J}(S)\det X[I,J].      \tag{7}
\]
Here \(A\) is the currently inserted block adjacency weighted by \(v\). The full generic \(X\), including possible cross-part entries, is only auxiliary. At evaluation \(X=0\) the determinant is exactly the product of part determinants. The coefficient vectors have \(\binom{2K}{K}\) entries, and the signs for determinant vertices are applied in their scalar role weights.

For completeness the maps are those of [F2,B]. Each minor has monomials with its exact row and column set, so the increasing diagonal monomial retrieves its coefficient uniquely. For invertible \(A\), the determinant lemma yields \(p_{I,J}=\det A\det(L_S^TA^{-1}L_S)[J,I]\); all polynomial identities extend to singular \(A\) by replacing it by \(A+zI\), then extracting the polynomial coefficients and specializing. At disjoint union the matrix is block diagonal and the inner \(K\)-by-\(K\) matrix is a sum of the two child inner matrices. The minor expansion by column and row splitting gives the fixed bilinear map
\[
 p_{I,J}^{\rm union}
 =\sum_{\substack{I_1\subseteq I,\ J_1\subseteq J\\|I_1|=|J_1|}}
 (-1)^{\operatorname{pos}_I(I_1)+\operatorname{pos}_J(J_1)}
 p^{(1)}_{I_1,J_1} p^{(2)}_{I\setminus I_1,J\setminus J_1}.
                                                                    \tag{8}
\]
Relabeling uses the fixed substitution \(X\mapsto M X M^T\) on refined labels. An irredundant host join \(i,i'\) updates the determinant by
\[
  X\mapsto X+v\sum_{j=0}^h
   (E_{(j,i),(j,i')}+E_{(j,i'),(j,i)}).                            \tag{9}
\]
There is no actual determinant adjacency between different parts, consistent with this update. All these operations are fixed linear or bilinear maps of the determinant coefficient vectors; minor-basis coefficients are retrieved by the unique diagonal monomial rule after substitution. They can be implemented in time depending only on \(K\) and the polynomial coefficient sizes.

### 5.2. Invariant and host operations

At each expression node, for each tuple of counters and histograms, store the **sum** of the determinant vectors over all concrete compatible partial structures, multiplied by:
* one \(-1\) per determinant vertex;
* \(a_0\) per single root, \(-a_0v\) per chosen matching edge, and \(v\) per ordinary arrow chosen in any part;
* \(v\) per chosen core edge, and \(a_j\) per finished component of the chosen \(j\)-core;
* \((1+v)\) per already inserted outside-outside host edge.

No ordinary arrows or matching edges between different parts are ever chosen. All core edges are inside their core-role set. All core component restrictions are exactly the residual invariant of Section 4. All permanent vertex roles and target-degree guesses are part of the concrete structures but only their relevant counters and histograms are retained.

At leaf creation, outside and nondeterminant roles start with determinant vector representing the constant one. The determinant role of refined label \((j,i)\) starts with \(-X_{(j,i),(j,i)}\), inclusive of its sign. Single root has factor \(a_0\), and matching/ordinary source roles have their open counters set to one. Core-role leaves use Section 4.1; their permanent counts \(u_{j,i}\) begin one as for all marked-part roles. Sum over collisions.

At disjoint union sum counters and histograms, multiply scalar weights, and apply bilinear determinant map (8) to each pair of incoming state vectors. This is exact by unique restriction of each concrete structure to the child vertex sets and bilinearity. Relabel by merging counters, relabeling all active small graphs, and applying the determinant substitution; sum over collisions.

At an irredundant host join \(i,i'\), multiply the state vector by \((1+v)^{w_iw_{i'}}\) and apply determinant shift (9). Next choose matching edges between open \(U_0\) endpoints exactly as [B]: for \(b\le\min(m_i,m_{i'})\), multiply by
\[
 \binom{m_i}{b}\binom{m_{i'}}b b!(-a_0v)^b
\]
and decrease both matching counters by \(b\). The choices are independent of any arrow or core-edge choices because matching endpoints are a separate permanent role.

For every \(j\), independently choose \(c\le o_{j,i}\), \(d\le o_{j,i'}\) new ordinary arrows from label \(i\) to label \(i'\), and vice versa, with unit exponent weight \(v\). The exact factor is
\[
 \binom{o_{j,i}}c\binom{o_{j,i'}}d
       u_{j,i'}^{\,c}u_{j,i}^{\,d}v^{c+d};                       \tag{10}
\]
decrease the corresponding open counters. Use \(0^0=1\). Every open source has exactly the same \(u_{j,i'}\) or \(u_{j,i}\) newly offered target vertices, with no incoming capacity or identity restrictions. In particular a saturated or active core vertex is a permitted target, and its incoming arrow does not alter its degree in the **chosen core** graph. It is possible that several ordinary arrows target the same vertex; these are independent arrow choices and must not be ruled out. Cycles are canceled only by the determinant at finalization. The number (10) is independent of which actual labeled vertices are open, and of which individual vertices are core or determinant roles.

Finally for each \(1\le j\le h\), apply the sequential core-edge update (6) for the join on its \(j\)-core histogram, leaving all other counters and roles unchanged. Distinct core parts use disjoint vertices. Their choices are independent of the ordinary-arrow targets (which have no capacity restriction), matching choices (which occur only in \(U_0\)), and determinant updates (which involve only determinant-role vertices). This permits sequential product of the scalar transitions, and the linear determinant operation distributes over every aggregated vector. At each stage all underlying actual partial structures with the recorded state have the same number and weight of extensions going to any given successor state; Section 4 precisely proves this for the only new nontrivial core choices. The induction invariant follows.

At finalization retain only states with all ordinary and matching counters zero and every active core histogram empty. Evaluate \(X=0\), selecting the empty-index determinant coefficient and hence the product of the part determinants. The role and edge choices in each marked part are exactly those in Section 3, with each selected core edge subset counted exactly once by Section 4 and its unique final target degrees. The cycle cancellation and canonical attachment identity then give \(K_j\) for each part, with the full outside factor from (2). Summing over all states proves that the result is (1).

## 6. Exact polynomial bit complexity, consequences, and boundary

Let \(A(k,h)\) be the total number of possible active core types, at most the sum of the finite upper bounds (5). The number of states is at most \((n+1)^{A(k,h)+k(2h+4)}\). This count is independent of degree bounds of the host graph. Each vector has \(\binom{2K}{K}\) entries. A pair of child states in union is processed by fixed bilinear operations and a polynomial counter/histogram addition. For a join, the matching transition has at most \(n+1\) choices and each ordinary part at most \((n+1)^2\) choices, processed one part at a time. Each core's one-edge table iteration has only a bounded number of type-pair and representative-vertex choices per state, with exact integer multiplicities at most \(O(n^2)\) times a constant depending on \(j\); repeat at most \(jn\) iterations within (6). The determinant substitutions operate in the finite minor space. Thus total arithmetic complexity is of the asserted XP form. The case \(h=0\) has no core histograms and is exactly the previous bicircular algorithm.

Keep the multivariate polynomials in \(a_0,\ldots,a_h,v\) with ordinary integer coefficients. The degree of each \(a_j\) is at most \(n\) since factors arise from roots/matching edges or accepted cores; the total number of these components or auxiliary marks is also at most \(n\). In \(v\), complement-edge factors contribute at most \(|E(G)|\), all ordinary arrows and matching edges contribute at most \(n\), determinant coefficients at most \(n\), and core edges at most \(hn\). This conservative bound holds throughout all partial operations. Therefore at fixed \(h\) the number of polynomial monomials is polynomial in \(n\). Substituting \(a_j=q_j-1\) after finalization gives (1).

Intermediate integer coefficient sizes are polynomial in \(n,L\) for fixed \(k,h\). For an invariant table, one crude bound counts at most \(f(h)^n\) role/target choices, at most \((n+1)^n\) partial ordinary arrows, at most \((n+1)^n\) partial matchings, at most \(2^{|E(G)|}\) chosen core-edge and outside-edge configurations combined (or the looser square of that factor), and at most \(n!2^n\) terms per determinant coefficient expansion. Each distinct core edge subset appears once after division (6). During its \(D_b\) iterations the order multiplicity is at most \(b!\), with \(b\le hn\), adding only \(O_h(n\log(n+1))\) bits; integer division is exact as proved. This bounds invariant table coefficients and these core-update scratch coefficients by \(O_h(n^2+n\log(n+1))\) bits up to fixed factors, while the fixed-size determinant maps and polynomial numbers of operations per node give polynomial scratch bit bounds as well. Exact integer polynomial arithmetic and all divisions by factorials therefore take polynomial bit time at fixed \(k,h\). Under the promise that the host has fixed clique-width \(k\) but no expression is supplied, use the actual Oum–Seymour Corollary 6.5 to construct a bounded-width expression in polynomial time, as in [B]. No FPT exponent independent of \(h,k\) is claimed.

**Component-bound extraction.** Let \([q_0^{s_0}\cdots q_h^{s_h} v^m]Z\) be the count of spanning edge subsets with this edge count and component-count vector. Every connected component with cyclomatic number \(j\) has \(|E|-|V|=j-1\); summing gives
\[
 m-n-\sum_{j=0}^h(j-1)s_j
     = \sum_{\substack{C\ {\rm component}\\\beta(C)>h}}(\beta(C)-1).
                                                                    \tag{11}
\]
For \(h\ge1\), every right-hand summand is at least one, so the omitted-type components are absent if and only if (11) equals zero. Thus the coefficients satisfying that equality give exactly the counts of all \(h\)-bounded-cyclomatic-component subgraphs with each tracked component profile and edge count. For \(h=0\), forests can be extracted by the direct forest algorithm [F2]; alternatively \(h=1\) in this theorem and impose \(s_1=0\) together with (11). In particular at \(h=1\) this yields the full joint unrooted pseudoforest tree/unicycle profile, not merely its total number as in the full bicircular Tutte polynomial.

**More than one edge weight.** As in [B], if a fixed number of edge colors is constant per irredundant join, weight every selected edge by its color variable instead of \(v\). In the cycle cancellation, marking never changes the chosen arrows/weights, and each distinguished-root or matching-edge representation of a tree has the same product of undirected edge weights. Core transitions multiply by the actual new edge variable, and all orders of an edge subset have the same product. Thus the full polynomial of low-cyclomatic counts and fixed finite colored edge count vector is computable with the same type space and polynomial-size multivariate coefficient ring at fixed number of colors.

### 6.1. All positive-index circular matroids as a direct corollary of the previous bicircular algorithm

This additional consequence needs no new core states. De Jesús and Kelmans [DK], actual Definition 4.1.6 and Claim 4.1.7, define the \(b\)-circular matroid \(M_b(G)\) for integer \(b\ge1\) by its circuits as the inclusion-minimal nonempty edge sets \(C\) with \(|C|-|V(C)|=b\), where \(V(C)\) means the endpoint set of the selected edges. Their Theorem 4.1.8 identifies these circuits as graphs without leaves, tree or unicycle components and this excess exactly \(b\). In particular \(b=1\) is the bicircular matroid. Our next observation is only an elementary consequence of that standard definition; we do not claim a new matroid structural characterization.

For an arbitrary edge subset \(F\), let \(r_B(F)=n-c_0(F)\) be its bicircular rank (proved in [B]), and define its bicircular nullity \(p(F)=|F|-r_B(F)\). From the component edge counts,
\[
 p(F)=\sum_{C\text{ component of }(V,F)}\max(0,\beta(C)-1).
\]
It is monotone under edge inclusion, because adding one matroid element increases size by one and its rank by zero or one. A \(b\)-circular circuit \(C\) has \(p(C)\ge |C|-|V(C)|=b\). Hence if \(p(F)<b\), no such circuit is contained in \(F\), so it is independent in \(M_b\). Conversely if \(p(F)\ge b\), choose a bicircular basis of \(F\) and add exactly \(b\) other edges from \(F\); possible because \(p(F)\ge b\). The resulting subset \(J\) has bicircular rank equal to that of \(F\) since it contains that basis, hence \(p(J)=b\). Delete entire tree and unicycle components of \((V,J)\). Their contributions to \(p\) are zero. The union of the remaining positive-excess components is a nonempty edge set \(J'\) with \(|J'|-|V(J')|=b\). By [DK]'s circuit definition \(J'\) contains an inclusion-minimal edge subset attaining exactly this excess, i.e. a circuit. Thus \(F\) is dependent.

As a result the rank formula is
\[
                r_{M_b}(F)=\min\{|F|,\ r_B(F)+b-1\}.             \tag{12}
\]
Indeed for \(p(F)<b\) use independence just established. Otherwise one can add \(b-1\) arbitrary other edges to a bicircular basis of \(F\), giving exactly that many independent elements by its bicircular nullity \(b-1\). Conversely every independent subset \(I\subseteq F\) satisfies \(|I|\le r_B(I)+b-1\le r_B(F)+b-1\). This proves (12) for every subset, including isolated vertices, empty edge subsets, and graph components that are trees. No assumption of connectedness of the matroid or graph is made.

The earlier bicircular algorithm computes the coefficient counts of every \((c_0(F),|F|)\) simultaneously. Formula (12) and the Tutte definition reindex them to the entire Tutte polynomial of \(M_b(G)\):
\[
 T_{M_b}(x,y)=
  \sum_{s,m}[q_0^s v^m]Z_{G,0}\,
    (x-1)^{r_{M_b}(E)-\min(m,n-s+b-1)}
    (y-1)^{m-\min(m,n-s+b-1)}.
\]
Here \(r_{M_b}(E)\) is obtained by (12) on the full graph. These operations cost polynomial bit time in \(\log(b+1)\), since any relevant rank is at most \(|E|\). Thus the full \(b\)-circular Tutte polynomial has an exact deterministic polynomial algorithm on promised bounded-clique-width graph classes even for unrestricted positive binary \(b\). This does **not** apply to index zero, which in [DK] is the graphic cycle matroid and has a different independence criterion. It is a direct reindexing corollary of [B], included here because it yields a broader matroid counting family without additional computational assumptions.

## 6.2. Exact joint truncated-degree weights, including the full spanning-tree leaf distribution

We prove a stronger uniform version of (1). Fix also an integer threshold \(D\ge1\), and at each vertex \(x\) supply arbitrary weights \(w_{x,0},\ldots,w_{x,D}\) (nonnegative integers for counting, or rationals if desired). The last weight is for the entire degree range \(D,D+1,\ldots\), with no upper bound. The polynomial
\[
 Z_{G,h,D}(\mathbf q,v)
 =\sum_{F\subseteq E(G)}v^{|F|}
       \prod_{j=0}^h q_j^{c_j(F)}
       \prod_{x\in V}w_{x,\min(\deg_F(x),D)}                    \tag{13}
\]
is computable deterministically in polynomial bit time for all fixed \(k,h,D\) from a supplied \(k\)-expression of polynomial length. The \(w\)'s may themselves be a fixed number of formal indeterminates or monomials of polynomial degree, giving a joint low-cyclomatic and truncated-degree histogram. No bound on the degrees of the selected subgraph or of the host is assumed.

Taking weights zero or one imposes arbitrary vertex-specific restrictions formed from singleton degrees below \(D\) and the whole unbounded tail \(D,\ldots\), and multiplying by indeterminates tracks the count of vertices of each degree bucket. Bounded-degree constraints (even vertex-dependent exact lists) are the case of a threshold larger than the allowed degrees and forbidden tail. In particular, setting \(D=2\), \(w_{x,1}=z\), \(w_{x,0}=w_{x,2}=1\) for every vertex tracks all leaves of any edge-selected subgraph, including arbitrary higher degrees. For a nonempty graph use \(h=1\) in (13). The coefficient
\[
   [q_0^1q_1^0v^{n-1}]Z_{G,1,2}(q_0,q_1,v)
               =\sum_{T\text{ spanning tree}}z^{\#\mathrm{leaves}(T)} \tag{14}
\]
is exact: equation (11) shows that no higher-cyclomatic component remains, and the prescribed \(c_0=1,c_1=0\) then gives exactly one tree. In particular merely using the \(h=0\) bicircular profile and \(c_0=1\) would not suffice, since it could include unicycle components. We emphasize this distinction to avoid conflating bicircular rank with connectivity. Alternatively in the standalone unrooted forest count, the coefficient of a single tree-component mark is the spanning-tree polynomial, and the degree modification below applies directly there too. A single-vertex tree contributes \(z^0=1\) under the degree-one leaf convention. This proves polynomial bit time for the full exact leaf-count distribution of spanning trees on bounded-clique-width graphs, not merely the decision whether a prescribed leaf count is attainable.

The recent primary *Fine-Grained Complexity of Computing Degree-Constrained Spanning Trees*, ICALP 2026, DOI 10.4230/LIPIcs.ICALP.2026.38 [DCS], Theorem 3.1 proves \(n^{O(k)}\) deterministic **decision** for arbitrary degree-list spanning trees on unweighted NLC-width \(k\), and Theorem 3.2 proves such decision for exact leaf count; the actual text also describes a basic uncompressed pattern count. This is prior, with a better width dependence for decision and without our fixed threshold assumption. We do not re-claim its decision result. The new extension is exact polynomial-bit-time counting of the entire degree/cyclomatic profile at every fixed threshold, including the unbounded-degree full leaf-count polynomial.

### Degree bookkeeping compatible with signed cycle marking

At each vertex-creation operation additionally choose its intended degree bucket \(b\in\{0,\ldots,D\}\) and multiply the partial structure's weight by \(w_{x,b}\). A bucket below \(D\) means exactly \(b\) incident selected edges; the tail bucket \(D\) means at least \(D\). The choice will be unique for every surviving undirected subgraph. For intermediate directed structures we count edge incidences with multiplicity: if both opposite arrows on one undirected edge occur, these are two directed arrows and each endpoint has two incidences from them. Both arrows cancel as a directed two-cycle before interpreting survivors as actual simple undirected subgraphs. This incidence convention makes the following reservation exact.

In any marked part \(U_j\), reserve immediately the incidences that are intrinsic to the vertex's chosen permanent role:
* determinant vertex: reserve two incidences, one outgoing arrow and one incoming arrow on its formal marked directed cycle;
* ordinary arrow source: reserve one incidence for its own outgoing arrow;
* single root (only \(U_0\)): reserve zero;
* matching endpoint (only \(U_0\)): reserve one incidence for its eventual distinguished matching edge;
* core vertex of \(U_j\), \(j\ge1\): reserve its selected core target degree \(d_x\) from Section 4, all of which must be realized by the core histogram completion.

At an outside vertex \(W\), reserve zero. If the reserved count is \(s\) and the degree bucket is exact \(b<D\), reject when \(s>b\); otherwise initialize a remaining count \(r=b-s\) and mark it as an exact capacity. If the bucket is the tail, initialize \(r=\max(0,D-s)\) and mark it as a tail deficit. An additional ordinary incoming arrow in a marked part or a chosen outside-outside edge incidence in \(W\) changes residual \(r\) to \(r-1\) for an exact capacity (permitted only for \(r>0\)), and to \(\max(0,r-1)\) for a tail deficit (always permitted, even \(r=0\)). At the end require every residual to be zero in either kind. Thus the exact buckets are neither exceeded nor undershot, while the tail has its required lower bound and no upper bound. Every stored residual is at most \(D\), regardless of the host degree. For core vertices the guessed core degree is always realized independently, so the reservation is exact even if it already exceeds the tail threshold.

Why does the determinant cancellation remain valid with these additional degree tests? Fix a complete directed partial function in one marked part, including its chosen roots/matching edges or chosen core graph, forgetting which directed cycles were marked. In each directed cycle, every vertex has one outgoing and one incoming arrow on that cycle. If the cycle is marked, both incidences are reserved for every vertex on it and its incoming cycle arrow is supplied by the determinant. If unmarked, the vertex instead has ordinary-source role, reserves its outgoing incidence, and its incoming cycle arrow is explicitly supplied as one ordinary incoming choice. Therefore both versions impose **exactly the same total degree-incidence test at every vertex**, including the opposite-arrow two-cycle. If the intended exact degree is smaller than two then neither version can pass; the tail case is equally invariant. All other incoming arrows, root/matching/core incidences and outside edges are unchanged. The bucket weight \(w_{x,b}\) and the scalar edge weights are thus identical under changing any subset of cycle marks. The sign sum \((1-1)^u\) still cancels every function having a directed cycle even after the degree restrictions and weights. For a survivor the underlying selected arrows are distinct undirected edges, and the reserved plus incoming incidences are its actual degree. The signed vertex-root versus edge-root choice on a tree changes no undirected degree or bucket, so its \(m-(m-1)=1\) factor is also unchanged. The canonical core and tree attachment bijection is unchanged. This proves the marked expansion (2) with the additional per-vertex weights.

### Finite capacity histograms and exact joins

Replace the scalar vertex counters of Section 5 by their finer integer histograms per host label, marked part, permanent role, open or closed status of an ordinary source or matching endpoint, residual kind (exact capacity or tail deficit), and current residual \(0,\ldots,D\). Outside vertices need just label and residual kind/count. Core vertices also occur in these permanent-role histograms with their *ordinary incoming* residuals; in parallel they have the independent active-core histograms of Section 4. All vertices contribute exactly one permanent-role histogram entry. This increases the number of counters only by a factor depending on \(h,D\). The determinant maps still see only refined role labels and actual determinant-role membership; their coefficient vectors are aggregated over the finer counter states as before. At a leaf, the chosen bucket has its exact vertex-specific weight, and initializes the indicated residual by the reservation rule. Disjoint union adds histograms, relabeling merges them, and determinant maps are unchanged.

For a join between distinct host labels \(i,i'\), choose matching edges of \(U_0\) first. Specify how many open matching endpoints come from each residual category on either side; choose them by the product of binomial coefficients; the total chosen numbers on the two sides must be equal, say \(b\), and then pair them in \(b!\) ways. Move all the chosen endpoints into their corresponding closed category, multiply by \((-a_0v)^b\), and leave their incoming residuals unchanged, since their matching edge degree incidence was already reserved. The number of categories is fixed and there are only polynomially many count choices.

For ordinary arrows in a fixed part \(U_j\), process one new arrow at a time in either allowed direction across the join. Choose an open ordinary source in the corresponding source-label category, and a target in the opposite label and same part, of any permanent role and any open/closed status whose residual permits one incoming incidence. These vertices are distinct because the labels differ. The number of actual source–target choices is the product of the two category counts. Move the source to the closed category without altering its incoming residual, and decrement the target residual by its exact/tail rule; its own open/closed status and role are unchanged. Each transition has factor \(v\). In particular it is possible to choose opposite ordinary arrows, and we deliberately permit this, as required by the marked-cycle cancellation. Choosing the two directions sequentially accounts exactly for their shared endpoint residual and open-status effects. Every fixed compatible subset of \(b\) new ordinary arrows arises in all \(b!\) orders: each source occurs at most once, so it is still open when its arrow is processed; incoming residuals only decrease until exact capacity is exhausted (and tail deficits never block), so compatibility of the whole subset implies compatibility of every intermediate prefix. No directed arrow repeats because its source closes. Every order produces the same final category counts and weight. Thus generate the table of \(b\) one-arrow transitions, divide exactly by \(b!\), and sum \(0\le b\le n\), exactly as in the core factor (6). The number of iterations is polynomial.

There is no need to correlate the ordinary incoming residual of a core vertex with its individual active-core entry: ordinary arrow choice uses only its permanent part, label, role and remaining incoming residual; its capacity reserved for the core is independent and does not change when a core edge is added. Conversely a core-edge transition uses only core activity, label, core residual degree and active adjacency, and never consumes ordinary incoming capacity. Therefore for every concrete structure giving a pair of such histograms, the number of choices into each pair of successor histograms depends on those counts alone. Even if arrows are processed after matching or before core edges, no hidden correlation is lost: the ordinary and core budgets are disjoint on each vertex, and the final test requires every residual of each kind to be zero. This is the same linear aggregation argument as Section 5 and applies equally to determinant-role vertices, whose marked incidences were reserved separately.

It remains to count arbitrary selected outside-outside edges subject to the new degree buckets. The unconstrained factor \((1+v)^{w_iw_{i'}}\) is replaced by an exact histogram **row-processing** operation. Process every outside vertex of label \(i\) once, in an arbitrary order. Before this operation all are unprocessed; keep temporary separate processed and unprocessed categories on the \(i\) side, with their residual kind and value, while the \(i'\) side maintains its usual target residual categories. At a single row step choose one unprocessed \(i\)-vertex category with residual \(r\), with multiplicity equal to the category count. Choose a subset of distinct outside vertices of label \(i'\) as its new neighbors: specify for each eligible residual category on the \(i'\) side how many vertices from that category to choose, and multiply by the corresponding product of binomial coefficients. Eligibility is positive exact capacity or any tail deficit. If the total is \(c\), the row source must permit \(c\) incidences (exact \(r\ge c\), or any \(c\) for its tail). Every selected target consumes one residual unit, and the row consumes \(c\); move the row to its processed category and multiply the weight by \(v^c\). The right categories have simultaneous decrements for the selected distinct vertices; unselected vertices remain, so the new counts are uniquely determined. This is a polynomial number of successor choices because the category number depends only on \(D\), even for the unbounded tail where \(c\) may be as large as \(n\).

After processing all \(w_i\) outside rows, forget their processed marker and divide by \(w_i!\). Each actual selected subset of the newly offered outside-outside edges arises in exactly those \(w_i!\) row orders: each row's neighbor set is chosen once, from distinct actual vertices, and all row orders are permissible if the final incoming residual capacities allow the subset. Tail deficits never prevent any row order; exact capacities are monotone consumed. No edge repeats because its \(i\)-endpoint row is used only once and each selected row subset has distinct targets. Host irredundancy excludes any previously inserted cross pair. Every row order gives the same final degree-residual histogram and total edge weight. Thus the factorial division is exact in the integer coefficient ring, including \(w_i=0\), and counts each newly selected outside edge subset precisely once. This replaces the unconstrained optional-edge factor without any connectivity state on \(W\).

These matching, ordinary-arrow, outside-edge and core-edge transitions can be performed successively at each host join. Their permanent roles and reserved incidence budgets show that the scalar weights and determinant translation aggregate exactly as in Section 5. At the end, all matching and ordinary sources must have been completed, all core histograms must be empty, and every exact or tail residual must be zero. For each surviving simple subgraph the true degree bucket choice is unique, so the resulting weight is exactly the product in (13) without multiplicity. This proves the degree-weighted extension.

### Complexity and input weights

The refined histograms have a fixed number \(f(k,h,D)\) of categories; each state count is at most \(n\). Matching count choices have at most \((n+1)^{f(k,h,D)}\) possibilities. Ordinary arrow updates require at most \(n\) successive batches, and outside row processing at most \(n\) steps with \((n+1)^{O(D)}\) distinct category-count choices per row. Core histograms and determinant coefficient operations are unchanged. Thus the overall algorithm remains XP in the fixed parameters, polynomial bit time at each fixed \(k,h,D\). Each completed concrete structure has one vertex bucket weight per vertex, so if weights are fixed integer/rational inputs of bit length at most \(B\), the total extra bit length in a product is \(O(nB)\). A common denominator per vertex can be cleared once and restored at the end, keeping exact integer arithmetic; if weights are a fixed number of formal variables tracking buckets their total degree grows only polynomially. All new ordered-arrow and row-order intermediate multiplicities are at most \(n!\) per operation, and exact factorial divisions keep the same invariant coefficient bit bound, with an added \(O(nB+n\log n)\) term in scratch space. No arbitrary degree list with threshold growing with \(n\), no arbitrary edge weights within a host join, and no FPT runtime in the three parameters is claimed.

[DCS] Narek Bojikian, Alexander Firbas, Robert Ganian, Hung P. Hoang and Krisztina Szilágyi, *Fine-Grained Complexity of Computing Degree-Constrained Spanning Trees*, ICALP 2026, DOI https://doi.org/10.4230/LIPIcs.ICALP.2026.38, actual HTML https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.38/LIPIcs.ICALP.2026.38.html, Theorems 3.1–3.2. The actual decision algorithms and basic pattern-count discussion are fully credited; the exact joint counting theorem (13) and leaf-count polynomial (14) are the claimed extension, not their decision theorem.

The standalone exact BigInt regression CyclomaticDegreeProfile-ExactCapacitatedJoinsAndSignedWeightsCheck-20270102.js (12,879 bytes) passed 312 full successor-histogram comparisons for both the outside row and ordinary-arrow joins, against independent explicit edge-subset or arrow-function enumeration. The test includes zero capacities, unbounded tail categories, and negative edge weight. The second independent enumeration passed 300 full degree-weighted signed marked-component profile evaluations on all simple graphs of orders 0–4 and 24 generated graphs of order five, at thresholds \(D=1,2,3\) with integer bucket weights including negative and zero values. All exact comparisons passed; no numerical tolerance was used. This tests the new core-degree reservation and determinant-marked two-cycle counting convention as well as the weighted attachment and outside factors. The finite checks are only diagnostics, not the proof.


## 7. References and proof boundaries

[F1] Our prior unrooted forest cograph algorithm, immutable 32e061a033e4480b959f26e0722d8a8d44af8c51, https://github.com/blakestone-x/math/blob/32e061a033e4480b959f26e0722d8a8d44af8c51/Graph-Theory/OkamotoGimenezHlinenyNoy-ForestCountingCographs-ExactPolynomialTime-LagrangeGoodDeterminantMatching-20270101/paper.pdf .

[F2] Our prior bounded-clique-width forest algorithm, immutable b66d2640da20c9a704a542eda245767a7fa975ec, https://github.com/blakestone-x/math/blob/b66d2640da20c9a704a542eda245767a7fa975ec/Graph-Theory/OkamotoGimenezHlinenyNoy-ForestCountingBoundedCliqueWidth-ExactPolynomialTime-ExteriorLabelMinors-20270101/paper.pdf .

[B] Companion *Full Tutte polynomial of bicircular matroids presented by bounded-clique-width graphs*, frozen independently audited January 2, 2027, exact 30,400-byte source; published immutable 30be1ff2f8c41ef8b124f82bf957bb06bd544efb, https://github.com/blakestone-x/math/blob/30be1ff2f8c41ef8b124f82bf957bb06bd544efb/Graph-Theory/GimenezNoyHlineny-BicircularMatroidTuttePolynomial-BoundedCliqueWidth-ExactSignedForestMarkedComponentAlgorithm-20270102/paper.pdf . This is the entire \(h=0\) marked-component transfer, including the explicit outgoing-arrow weights, determinant maps, irredundant join proof and rank reindexing. The present new extension is the canonical minimum-degree-two core and the finite residual type dynamics (4)–(6), and its combination across any fixed number \(h\) of component excess levels.

[GHN] Omer Giménez, Petr Hliněný and Marc Noy, *Computing the Tutte Polynomial on Graphs of Bounded Clique-Width*, SIAM J. Discrete Math. 20(4) (2006), 932–946, actual author final PDF https://www.fi.muni.cz/~hlineny/papers/cwtutte-final.pdf . Their full **graphic** Tutte/U computation runs in subexponential time; no such full graphic polynomial algorithm is proved here.

[TAM] P. Tittmann, I. Averbouch and J. A. Makowsky, *The enumeration of vertex induced subgraphs with respect to the number of components*, European J. Combin. 32 (2011), 954–974, DOI https://doi.org/10.1016/j.ejc.2011.03.017 , actual author preprint https://arxiv.org/abs/0812.4147 . Their polynomial counts induced vertex subsets, not arbitrary spanning edge subsets as in (1); the bounded-clique-width computability of that different polynomial is prior.

[DK] José F. De Jesús and Alexander Kelmans, *k-circular matroids of graphs*, actual primary arXiv:1508.05364 https://arxiv.org/pdf/1508.05364 , Claims 4.1.5, 4.1.7, Definition 4.1.6, Theorem 4.1.8. All positive \(b\) circuit definitions are used directly in Section 6.1; their rank and structural graph theory are prior.

[OS] Sang-il Oum and Paul Seymour, *Approximating clique-width and branch-width*, J. Combin. Theory B 96 (2006), 514–528, actual author PDF https://web.math.princeton.edu/~pds/papers/rankwidth/paper.pdf , Corollary 6.5 produces a bounded expression under a fixed-width promise.

The result is exact at every fixed \(h\) but does not replace it by a growing function of \(n\) in the polynomial runtime; arbitrary high-cycle components remain unmarked, and their number is not asserted to be recoverable. Our graph presentations are simple; multiple edges and loops need appropriate distinct incidence/edge-weight modifications and are not part of this theorem.

## 8. Exact regression and current gate

The standalone BigInt JavaScript companion CyclomaticProfile-ExactResidualCoreAndSignedAttachmentCheck-20270102.js (8,288 bytes) implements the new residual active-type enumeration and ordered insertion/factorial division on concrete histograms, independently compared with brute selected-edge enumeration. It separately checks the signed attachment and marked-union identity against full spanning-edge-subset component profiles. The first actual test passed 162 core-DP instances of cyclomatic numbers 1,2,3, including 19 nonzero cases, 38,421 independently enumerated edge subsets, and 9,140 compressed canonical input types. In addition to generated expressions and complete graphs, it includes disjoint triangles, a barbell, figure-eight, theta and denser explicit hosts. The second test passed 216 exact joint profile evaluations on all simple graphs with at most four vertices plus 32 generated five-vertex graphs, including zero and negative polynomial weights. Use Node.js for standalone reproduction. These diagnostics supplement but do not replace the general proof.

Fresh current direct search finds [GHN] graphic full Tutte subexponential, [TAM] induced-vertex polynomial, general small-pattern counting and bounded matroid branch-width algorithms, none matching the marked spanning-edge component profile. The actual [DK] circuit definition and exact graph characterizations were inspected. Live WRS14,045 and AIRR5,303 full-record scope aliases at 00:50 UTC (cyclomatic/marked-component polynomial and clique-width/cograph) yielded zero exact hits. Fresh full own repository dc57fd010c6b799f433e891d342599ca8e333725 broad CyclomaticProfile/Component/Polynomial, ResidualCore, KCircular and Tricircular aliases zero. Independent discovery cold HARD the exact 44,879-byte general-profile proof: canonical rooted attachment, residual-incidence type compression, factorial join update, all coordinate/determinant and b-circular rank reindexing reconstructed. The degree-weighted extension has a separate live raw gate at 00:55 UTC (WRS14,045/AIRR5,303 exact degree-profile/clique-width/spanning-tree aliases zero), and actual Bojikian–Firbas–Ganian–Hoang–Szilágyi 2026 decision antecedent fully credited. Independent prior worker cold HARD its exact 17,817-byte degree proof: target bucket uniqueness, marked cycle incidences, root/match degree preservation, exact arrow and outside-row factorial division, separate core and ordinary residual budgets, and full leaf-count extraction all reconstructed. Independent discovery additionally cold HARD the entire 17,817-byte degree delta, including invariant two-cycle incidences, tail capacities, separate core/ordinary state independence, matching and row/arrow factorial counts, leaf extraction and rational bit bounds. Fresh own repository 34f0d64cdb15f852e2bf1b255395a6e61304eeb2 broad DegreeConstrained/ExactLeafSpanningTree/LeafCountPolynomial/TruncatedDegreeProfile zero. Director cold audit independently reconstructed the signed cancellation, finite residual type and active-adjacency invariants, ordered join multiplicities, and disjoint reserved degree budgets; the exact diagnostics were replayed. Preceding bicircular paper and its independently replayed 173 expression/346 exact evaluation certificate are published at the [B] pin above.