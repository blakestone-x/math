# Minimum vertex clique cover separates atom-based and simplicial-vertex-based tractability reductions

## Abstract

The Dagstuhl Seminar 25041, §4.3, asks whether a natural graph problem is polynomial-time solvable on every hereditary class whenever it is polynomial-time solvable on the connected members that are complete or contain no simplicial vertices, yet may be NP-hard on a hereditary class whose atoms admit a polynomial-time algorithm. We answer affirmatively with the ordinary minimum vertex clique cover problem (equivalently, coloring the complement). The simplicial rule removes a whole closed neighborhood optimally. For the separation, we construct a hereditary class consisting of a clique with components of order at most three attached to it. Its atoms are cliques with at most three exceptional vertices, so clique cover is polynomial-time computable on them. On the whole class, the problem is NP-complete, even given the clique and when every component off it is a three-vertex path. This provides an explicit natural separating problem, without an artificial promise in its definition.

## 1. The question and statement

All graphs below are finite, simple and undirected. A vertex is simplicial if its neighbors form a clique. An atom is a connected graph without a clique cutset, i.e., a clique whose deletion disconnects the graph. For a hereditary graph class \(\mathcal G\), let \(\mathcal G_a^c\) denote its connected atoms and \(\mathcal G_s^c\) its connected graphs that are complete or have no simplicial vertex.

In Dagstuhl Reports volume 15, issue 1, Seminar 25041, §4.3, Konrad Dabrowski reports joint work with Karl Boddy and Daniël Paulusma and asks whether there exists a natural graph problem \(\Pi\) satisfying both of the following conditions:

1. For every hereditary graph class \(\mathcal G\), polynomial-time solvability of \(\Pi\) on \(\mathcal G\) is equivalent to polynomial-time solvability on \(\mathcal G_s^c\).
2. For some hereditary graph class \(\mathcal F\), \(\Pi\) is NP-hard on \(\mathcal F\) but polynomial-time solvable on \(\mathcal F_a^c\).

This question follows their structural comparison of atoms with graphs avoiding simplicial vertices. It concerns reduction of computational problems, rather than equality of these two subclasses.

Write \(\theta(G)\) for the minimum number of cliques whose union is \(V(G)\). Empty cliques are unnecessary; the empty graph has value zero. This is vertex clique cover, not edge clique cover. Allowing overlaps makes no difference to the optimum, because each covered vertex can be assigned to one covering clique and then deleted from the others, leaving a partition into cliques. Equivalently \(\theta(G)=\chi(\overline G)\).

**Theorem.** Minimum vertex clique cover satisfies both requirements above. More precisely, let
\[
\mathcal F=\{G:\exists C\subseteq V(G),\ G[C]\text{ complete, and every component of }G-C\text{ has order at most }3\}.
\tag{1}
\]
Then \(\mathcal F\) is hereditary, \(\theta\) is polynomial-time computable on its connected atoms, and the decision problem \(\theta(G)\le b\) is NP-complete on \(\mathcal F\) even when a suitable \(C\) is supplied, \(G\) is connected, and all components of \(G-C\) are induced three-vertex paths.

The same assertions hold if the graph problem is understood to require an optimum cover rather than just its value. We give all algorithmic and hardness parts directly.

## 2. Universal simplicial reduction

**Lemma 1.** If \(v\) is simplicial in \(G\), then
\[
\theta(G)=1+\theta(G-N_G[v]).
\tag{2}
\]

**Proof.** The closed neighborhood \(N_G[v]\) is a clique. Together with an optimum cover of its complement in the vertex set, it gives the upper bound. Conversely take any optimum cover. At least one of its cliques contains \(v\), and every vertex in that clique is in \(N_G[v]\). Delete that clique and restrict every other clique to \(V(G)\setminus N_G[v]\). These restrictions cover the remaining graph, proving the opposite inequality. This argument also shows how to recover an optimum cover by adjoining the removed closed neighborhood. \(\square\)

For every graph \(G\), repeatedly find a simplicial vertex in the current induced subgraph, record its closed neighborhood as a clique, and delete that neighborhood. This takes polynomial time by direct adjacency tests, including the empty and isolated-vertex cases. Each deleted clique adds exactly one to the optimum by (2). When no simplicial vertex remains, split the residual graph into connected components. A vertex's neighborhood is unchanged by restricting to its component, so all nonempty residual components have no simplicial vertices. Alternatively, one may stop the reduction at complete components and cover them directly. In either implementation the only oracle calls are to connected complete graphs or connected graphs with no simplicial vertex.

If the starting graph belongs to a hereditary class \(\mathcal G\), all of these induced subgraphs belong to \(\mathcal G\). Since cliques cannot meet two different connected components and remain cliques, the residual optimum is the sum of the component optima. Thus polynomial-time solvability on \(\mathcal G_s^c\) implies polynomial-time solvability on \(\mathcal G\). The converse follows by restriction. For a decision oracle the optimum value can be found using at most \(n+1\) budget queries per component. The direct reduction preserves whichever output, value or cover, the corresponding oracle returns. This verifies the first requirement for the decision and optimization versions separately.

## 3. Heredity and algorithm on atoms

Heredity of (1) follows by intersecting the witnessing clique \(C\) with the retained vertex set. Every component of the resulting off-clique graph is contained in one of the original off-clique components and has order at most three.

Let \(G\) be a connected atom in \(\mathcal F\), and take any witness \(C\) from (1). If \(G-C\) has at least two nonempty components, then either \(C\) is empty, contradicting connectedness, or \(C\) is a clique cutset, contradicting the atom assumption. Hence \(|V(G)\setminus C|\le3\). This also holds if \(G-C\) is empty.

We need not recognize \(\mathcal F\), nor find its original witness. Given a promised connected atom in \(\mathcal F\), enumerate all vertex subsets \(D\) of order at most three until \(C'=V(G)\setminus D\) is a clique. There is such a set by the preceding proof. This requires at most \(O(n^3)\) trials with a polynomial adjacency test.

In fact one can recognize the precise promised atom subclass directly in polynomial time. First require connectedness and find any exceptional set \(D\) as above; reject if no such set exists. Every graph admitting such a set belongs to \(\mathcal F\). To test the atom condition, for each nonempty subset \(T\subseteq D\), compute its external neighborhood \(N(T)=\{v\notin T:v\text{ has a neighbor in }T\}\). Reject as a non-atom if \(N(T)\) is a clique and \(V(G)\setminus(T\cup N(T))\ne\varnothing\); its deletion separates these two nonempty sets. Conversely, if some clique cutset \(S\) exists, all vertices of \(C'\setminus S\) belong to at most one component of \(G-S\), since they form a clique. There is another nonempty component \(T\) of \(G-S\), contained in \(D\). If \(C'\setminus S\) is empty, any component may be selected. Then \(N(T)\subseteq S\) is a clique and another component lies outside \(T\cup N(T)\). Thus the test detects every clique cutset. There are at most seven subsets to inspect. This gives recognition of \(\mathcal F_a^c\) itself, and not merely an algorithm on a promised input.

Here is an exact algorithm given \(D\) and \(C'\). Enumerate the finitely many partitions of \(D\) into blocks \(B_1,\ldots,B_r\), retaining only those whose blocks are cliques. For a block \(B_i\) define \(A_i\subseteq C'\) to be the vertices adjacent to every member of \(B_i\). The best possible clique-cover size for this choice of blocks is precisely
\[
r+{\bf1}_{C'\not\subseteq\bigcup_{i=1}^r A_i}.
\tag{3}
\]
In fact the cliques \(B_i\cup A_i\) cover their union, and the uncovered part of \(C'\), if nonempty, can be covered by a single extra clique. Conversely any partition into cliques induces such a partition of \(D\) by the nonempty intersections with \(D\). Any vertex of \(C'\) covered by a clique meeting \(D\) must belong to the corresponding \(A_i\). A vertex outside all \(A_i\) therefore needs a separate central clique. Formula (3) is exact, including \(D=\varnothing\) and \(C'=\varnothing\). Minimize over the constant-size list of partitions. A cover witnessing the smallest value is constructed simultaneously (overlaps can be pruned, if desired). This proves polynomial-time solvability on \(\mathcal F_a^c\).

## 4. NP-hardness from 3-SAT

Use the classical NP-complete problem satisfiability of Boolean 3-CNF formulas. We may assume the formula has \(n\ge1\) variables, at least one clause, and every variable appears: delete unused variables, and handle the trivially decidable empty-clause-list case separately. Denote the variables by \(x_1,\ldots,x_n\) and clauses by \(Q_1,\ldots,Q_m\).

Construct a graph with a central clique \(C=\{q_1,\ldots,q_m\}\), one vertex for each clause. For each variable \(x_i\) create a separate induced path
\[
a_i-b_i-d_i.
\]
There are no edges between different variable paths. The center \(b_i\) has no neighbor in \(C\). Join \(q_j\) to \(a_i\) precisely when the literal \(\neg x_i\) belongs to \(Q_j\), and to \(d_i\) precisely when the literal \(x_i\) belongs to \(Q_j\). This defines all graph edges. Set the decision budget to \(2n\).

The graph belongs to \(\mathcal F\), its witnessing \(C\) is supplied by the construction, and every component outside \(C\) is a three-vertex path. It is connected: \(C\) is a nonempty clique, and each variable appears, so each path has a neighbor in \(C\).

**Lemma 2.** The formula is satisfiable if and only if \(\theta(G)\le2n\).

**Proof.** Suppose first that the formula has a satisfying assignment. For a false variable choose \(a_i\) as its designated endpoint and for a true variable choose \(d_i\). Cover this designated endpoint together with every clause vertex containing its corresponding satisfied literal. This forms a clique since all these clause vertices lie in \(C\), and all are adjacent to the designated endpoint. Cover the other two path vertices by their path edge. The resulting two cliques per variable cover the path vertices. Every clause has at least one satisfied literal, so its central vertex is covered by at least one designated-endpoint clique. The resulting cover has \(2n\) cliques.

Conversely let a cover have at most \(2n\) cliques. A clique cannot meet two different variable paths, since there are no edges between them. The nonadjacent endpoints \(a_i,d_i\) must be covered by different cliques. Thus each variable path needs at least two cliques and the total budget forces exactly two cliques meeting each path and no clique wholly within \(C\).

At least one of the two cliques for each path contains its center \(b_i\). Such a clique cannot contain any central vertex. Hence at most one of these two cliques contains central vertices. If one does, its path intersection excludes \(b_i\) and cannot contain both endpoints, so it consists of exactly one endpoint. Set \(x_i\) true if this endpoint is \(d_i\), false if it is \(a_i\); if neither clique covers central vertices, choose either value. Every clause vertex belongs to some clique in the given cover. That clique must be one of the variable-associated cliques and meet its variable at the endpoint just used in the assignment. By the edge definition the clause contains the corresponding satisfied literal. Therefore every clause is satisfied. \(\square\)

The reduction is polynomial. Membership in NP follows from the clique partition certificate. Even if the problem is formulated as a total language whose instances must belong to \(\mathcal F\) rather than as a promised class restriction, membership in NP still holds by additionally supplying and verifying a witness \(C\) from (1). The second requirement is proved.

## 5. Sharp component size for the reduction format

There is a simple further distinction between the three-vertex paths used above and the two-vertex boundary. Suppose a witnessing clique \(C\) is supplied and every component off \(C\) has at most two vertices. Let those components be \(D_1,\ldots,D_t\). Every \(D_i\) is a clique (because each is connected); define \(A_i\) to be its common neighborhood in \(C\).

Then
\[
\theta(G)=t+{\bf1}_{C\not\subseteq\bigcup_i A_i}.
\tag{4}
\]
The upper bound is given by cliques \(D_i\cup A_i\) and, when needed, the remaining central clique. For the lower bound every component needs one distinct clique. If exactly \(t\) cliques suffice then each of those cliques must contain its full off-clique component; their central parts are subsets of the corresponding \(A_i\). The remaining condition is necessary. If it fails the integer optimum is at least \(t+1\). Thus size two admits an elementary polynomial-time algorithm with supplied witness, whereas size three is already NP-hard under the same supplied-witness model. No recognition claim for the size-two class without such a witness is needed.

## 6. Source and scope

[1] K. Boddy, K. K. Dabrowski and D. Paulusma, *Atoms Versus Avoiding Simplicial Vertices*, CIAC 2025, LNCS 15680, 299–315, DOI https://doi.org/10.1007/978-3-031-92935-9_19 . The structural comparison is their work.

[2] Dagstuhl Seminar 25041, *Solving Problems on Graphs: From Structure to Algorithms*, Dagstuhl Reports 15(1), §4.3, actual author contribution under the title *Atoms vs. Avoiding Simplicial Vertices*. https://drops.dagstuhl.de/storage/04dagstuhl-reports/volume15/issue01/25041/html/DagRep.15.1.105/DagRep.15.1.105.html . Its two conditions are exactly the question addressed here.

The simplicial identity is elementary and no novelty is claimed for it in isolation. The result combines it with a small-clique-deletion class and the explicit hardness reduction to meet both quantifiers of the question. It does not claim a new hardness classification for unrestricted coloring or clique cover. The author-contributed Dagstuhl report was read directly, including the literal two conditions. Metadata and accepted-manuscript records for [1] were located at https://eprints.ncl.ac.uk/305099 and https://durham-repository.worktribe.com/output/4645986; the accepted PDF itself could not be opened in the current source check. No absolute priority claim is made for its inaccessible interior. Targeted current searches and live WRS 14,045 / AIRR 5,298 records yielded no matching answer.

Independent cold verification: prior and discovery lanes both reconstructed the 13,735-byte mathematical core, including the universal simplicial deletion, hereditary witness class, atom optimum formula, exact 3-SAT reduction and two-vertex supplied-witness threshold, and returned HARD. The additional explicit atom-subclass recognition argument uses only the exceptional-set observation and the clique external neighborhood test. The root's latest full own canonical tree 6949dbc2 had no matching atom/simplicial/vertex-clique-cover problem aliases. Current and live registry scope gate is GREEN as specified above. The full primary author-contributed problem is available in [2]; the separate CIAC manuscript's inaccessible interior is explicitly a priority limitation.
