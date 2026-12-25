# Tree decompositions indexed by graph minors: bounded connected treewidth and fixed high connectivity do not suffice

Reviewed mathematical candidate, 25 December 2026. Two independent internal mathematical audits passed; exact source f2c7829349eca46cfc2fe8ef6c8f090f0c745a89eacec708b5f3a9f7cd4ae955, reviewed by Geometry2 and the director. No external peer review or settled priority. We answer the two remaining questions explicitly stated in the introduction of Blanco–Cook–Hatzel–Hilaire–Illingworth–McCarty (2024), concerning connected treewidth and 2-connectivity, in the negative, in fact simultaneously for arbitrary fixed connectivity. The original Dvořák treewidth-only negative theorem is established prior and is the input to our short general deletion-transfer lemma. The separate bounded-pathwidth question has since been answered affirmatively by Bourneuf–Joret–Micek–Milanič–Pilipczuk (2026), and is not claimed here.

## 1. Definitions and exact statement

All graphs are finite, simple and undirected. Let \(G\) be connected and nonempty. Let \(\tau(G)\) be the minimum width of a tree decomposition \((T,(B_t)_{t\in V(T)})\) of \(G\) such that the indexing tree \(T\) is a minor of \(G\). The bags cover all vertices and edges of \(G\), and the indices whose bags contain a given vertex form a nonempty connected subtree of \(T\). Width is \(\max_t |B_t|-1\).

Equivalently \(\tau(G)\) minimizes width when the indexing tree is a subgraph of \(G\), or when it is a spanning tree of \(G\). This is exactly the established equivalence from the original paper's Lemma 2.5, credited there to Robert Hickingbotham's thesis Lemma 7.2.1. We use connected treewidth \(\operatorname{ctw}(G)\) to mean the same ordinary minimum over tree decompositions in which \(G[B_t]\) is connected for each bag \(B_t\). This is the bag-connectivity formulation explicitly described by the original article (not a condition on prefix unions of bags or on the decomposition index tree).

**Theorem 1 (deletion transfer).** If \(H\) is connected, \(S\subset V(H)\) has size \(s\), and \(G=H-S\) is connected and nonempty, then
\[
       \tau(G)+1 \;\le\; (s+1)(\tau(H)+1).
       \tag{1}
\]
More specifically, from any width-\(k\) spanning-tree-indexed decomposition of \(H\), one can explicitly construct a spanning-tree-indexed decomposition of \(G\) of width at most \(k+|\bigcup_{u\in S}(B_u\cap V(G))|\), hence at most \((s+1)(k+1)-1\).

**Theorem 2 (negative answers at fixed connectivity and bounded connected treewidth).** For every fixed integer \(s\ge1\) and every \(k\ge1\) there is an \((s+1)\)-vertex-connected graph \(H\) with
\[
   \operatorname{tw}(H)=\operatorname{ctw}(H)=s+2,\qquad
   \tau(H)\ge k .
       \tag{2}
\]
The graph has at least \(s\) universal vertices, hence radius one. In particular there are 2-connected graphs with ordinary and connected treewidth exactly 3 and radius one for which every tree decomposition indexed by a subgraph, even by a minor, of the input graph has arbitrarily large width.

Thus no function (and in particular no polynomial) of the connected treewidth gives the desired bound in Question 1 of the original paper. Likewise requiring the input to be 2-connected, or any fixed higher connectivity, cannot salvage that question. Both conclusions hold in the same family.

## 2. Converting a minor-indexed decomposition to spanning-tree indexed

We recall the short known argument for completeness; it is precisely Lemma 2.5 of Blanco et al. If \(T\) is a minor of a connected graph \(H\), choose pairwise disjoint nonempty connected branch sets \(Q_t\subseteq V(H)\), one per index \(t\in V(T)\), joined by an edge for each pair adjacent in \(T\). Since \(H\) is connected, enlarge branch sets until they partition \(V(H)\): while vertices remain outside, add one neighboring vertex to a current branch set. Choose a spanning tree in each branch set and one joining edge per edge of \(T\). Their union is a spanning tree \(T'\) of \(H\) (contraction gives the tree \(T\); equivalently the graph is connected and has \(|V(H)|-1\) edges). Assign to every index in \(Q_t\) the original bag \(B_t\). For each original vertex, its new index set is the union of branch sets corresponding to its original connected occurrence subtree, connected in \(T'\). Every original edge remains covered, and bag size has not increased. Thus any minor-index decomposition can be replaced by a spanning-tree-index decomposition of the same width. The converse follows immediately from a spanning tree being a subgraph and a minor.

## 3. Deletion transfer proof

Choose a spanning tree \(T\subseteq H\) indexing a width-\(k\) tree decomposition of \(H\). Index bags by the actual vertices of this spanning tree, so \(B_t\subseteq V(H)\) and \(t\in V(H)\). There is no assumption that \(t\in B_t\).

Delete the \(s\) indices in \(S\) from \(T\), retaining every remaining tree edge. The result \(F=T-S\) is a spanning forest of the *induced* connected graph \(G=H-S\). Extend \(F\) to a spanning tree \(T_G\) of \(G\) by repeatedly adding a graph edge between two distinct components. Such an edge always exists by connectivity of \(G\); adding it cannot create a cycle. No edge of \(F\) is lost, and vertices of \(G\) are the indices of \(T_G\).

Put
\[
        C=\bigcup_{u\in S}(B_u\cap V(G)).
\]
For every \(t\in V(G)\) define the new bag
\[
        B'_t=(B_t\cap V(G))\cup C.
        \tag{3}
\]
We check every tree-decomposition condition, not appealing to any relation between graph vertices and their own bags.

- Any vertex \(v\in C\) is now in every bag, so its occurrence set is the whole nonempty tree \(T_G\).
- If \(v\in V(G)\setminus C\), none of the deleted index bags contained \(v\). Its original nonempty connected occurrence subtree of \(T\) therefore avoids all of \(S\). All its indices and connecting edges survive in \(F\), and hence in \(T_G\). Its new occurrence set is exactly the old one, because it was not added through \(C\); it is connected and nonempty.
- For every edge \(vw\in E(G)\), there was an index \(u\in V(T)\) with \(v,w\in B_u\). If \(u\notin S\), both endpoints remain in \(B'_u\); if \(u\in S\), both lie in \(C\) and hence in every new bag.

Thus \((T_G,B')\) is a tree decomposition. Every new bag has size at most \(k+1+|C|\le (s+1)(k+1)\), proving the sharpened bound and inequality (1) by taking \(k=\tau(H)\). This is an induced-connected-subgraph statement, not an unrestricted minor-monotonicity assertion. It works for arbitrary deleted vertex sets, not only universal vertices.

As an immediate companion, for a fixed \(s\ge0\) and connected \(G\), the join \(H=G\vee K_s\) satisfies
\[
    \frac{\tau(G)+1}{s+1}\le \tau(G\vee K_s)+1
       \le \tau(G)+s+1.
       \tag{4}
\]
The lower inequality is (1). For the upper, take an optimal subgraph-indexed decomposition of \(G\), keep its indexing tree (still a subgraph of \(H\)), and add all \(s\) new universal vertices to every bag. This covers all new graph edges, keeps old occurrence subtrees and adds only \(s\) vertices per bag. Note (4) does not claim the bounds are numerically optimal for all graphs.

## 4. Application to the two source questions

The original paper's Theorem 2 states: for each positive integer \(q\) there is a connected \(G\) of treewidth 2 such that \(\tau(G)\ge q\). We use this theorem as published prior, not as a new result. Given \(s,k\), choose such a \(G\) with \(q=(s+1)k\). Set \(H=G\vee K_s\), where the \(s\) apex vertices are universal and mutually adjacent.

Delete any set of at most \(s\) vertices of \(H\). If an apex remains, the remaining graph is connected via that apex. Otherwise the deleted set consists of all \(s\) apex vertices, and the remaining graph is exactly the connected \(G\). Since \(\operatorname{tw}(G)=2\), \(G\) has at least three vertices, so \(H\) has more than \(s+1\) vertices; this is genuine \((s+1)\)-connectivity.

Take an ordinary width-2 decomposition of \(G\), and add all apex vertices to every bag. The resulting width at most \(s+2\) decomposition has every bag inducing a connected subgraph (each contains a universal apex, and the apex set forms a clique). Thus \(\operatorname{ctw}(H)\le s+2\). Since \(G\) has treewidth 2, it contains a cycle and hence a \(K_3\) minor (forests have treewidth at most1, and contracting a cycle yields a triangle). Joining the mutually adjacent apex vertices to the three disjoint triangle branch sets gives a \(K_{s+3}\) minor of \(H\). Treewidth is minor-monotone and \(\operatorname{tw}(K_{s+3})=s+2\), so
\[
   s+2\le\operatorname{tw}(H)\le\operatorname{ctw}(H)\le s+2.
\]
This establishes exact equality.

Finally (1) gives
\[
  \tau(H)+1\ge \frac{\tau(G)+1}{s+1}
    \ge \frac{(s+1)k+1}{s+1} = k+\frac1{s+1}.
\]
The integral quantity \(\tau(H)+1\) is at least \(k+1\); hence \(\tau(H)\ge k\), completing (2). A single apex gives both source questions simultaneously at ordinary/connected width exactly3. No counterexamples at treewidth2 with 2-connectivity are asserted. That stronger extremal variant does not follow from this construction.

## 5. Exact sources and priority gate

**Primary.** P. Blanco, L. Cook, M. Hatzel, C. Hilaire, F. Illingworth, R. McCarty, *On tree decompositions whose trees are minors*, J. Graph Theory (2024), DOI [10.1002/jgt.23083](https://doi.org/10.1002/jgt.23083), [arXiv:2302.12106](https://arxiv.org/abs/2302.12106), [published PDF](https://discovery.ucl.ac.uk/id/eprint/10187457/1/Journal%20of%20Graph%20Theory%20-%202024%20-%20Blanco%20-%20On%20tree%20decompositions%20whose%20trees%20are%20minors.pdf). Published PDF physical p2 after Theorem2 explicitly raises connected treewidth variant (bags induce connected graphs) and then the 2-connected variant, noting the exhibited counterexamples are not 2-connected. Question1 and Theorem2 same page; Lemma2.5 p4. The main theorem and equivalence of minor, subgraph and spanning-tree index are credited prior. The source explicitly credits Hickingbotham's thesis Lemma 7.2.1 for the latter equivalence; our direct presentation is the same argument, not a new reduction.

**Later genuine pathwidth resolution.** R. Bourneuf, G. Joret, P. Micek, M. Milanič, M. Pilipczuk, *Tree decompositions whose trees are subgraphs: An application of Simon's factorization*, [arXiv:2602.24270](https://arxiv.org/abs/2602.24270), Theorem1, February 2026, proves affirmative bounded-function answer for the distinct pathwidth question, even spanning tree with every vertex in own bag. This was directly checked, not overlooked; neither proof nor claim here concerns a pathwidth bound. The paper's full accessible PDF search for connected treewidth and 2-connected yielded no mentions. No improved pathwidth bound is addressed.

**Distinct ghost-edge resolution.** R. Chen and E. Liao, *On tree decompositions whose trees are subgraphs*, [arXiv:2605.01685](https://arxiv.org/abs/2605.01685), May 2026, disproves Hickingbotham's conjecture for \(k\)-ghost-free graphs for all \(k\ge3\); their full accessible text similarly had no connected-treewidth or 2-connected phrase. We do not claim ghost-free counterexamples or repeat that result.

**Direct gates (25 December 2026).** Internal GitHub exact arXiv2302.12106 zero hits; exact source name only irrelevant broad keyword hits; Dvořák connected treewidth no hit. WRS full-text index https://worldresearchstate.com/research/text/docs.json (12,635 versions); exact source identifier, six-author conjunction, source-title phrase terms and Dvorak connected subgraph yielded zero. Connected treewidth decomposition apex returned two unrelated articles (WRS-P002920 and WRS-P006245); both later exact arXiv identifiers zero. Hexagon direct catalog queries exact source ID, connected treewidth, tree decompositions whose trees all zero; Blanco one unrelated entropy paper 2612.02918v2. Evidence Press direct structured catalog https://evidencepress.org/api/papers.json exact IDs, Blanco, Dvořák, source-title phrase and connected treewidth all zero. Project Diderot homepage serialized catalog data (301-paper label, 304 title fields including metadata) had zero exact ID, Blanco, Dvořák, tree decomposition phrase, and four unrelated treewidth occurrences in a rook-graph paper. This is catalog-text screening only; embedded batch archive supplements cannot be exhaustively cleared by a catalog search. Indexed site-scoped Diderot, EvidencePress, Hexagon, certXiv exact source queries returned zero. General conventional searches with source title and 2-connected/connected treewidth/universal vertex retrieved the original paper and the two separate 2026 works above, no exact solution. Historical priority provisional; no external review or accepted claim. The deletion-transfer construction has a separate actual Lean author-local verification; independent public replay is still required.

The new contribution is the general deletion-transfer lemma (1), including explicit bag-repair construction; it shortens the simultaneous answers (2) to an elementary reduction from established prior. The question of an arbitrarily hard 2-connected family at treewidth exactly2, bounded maximum degree, exact \(\tau\) for particular graphs, and a sharper pathwidth bound remain outside this proof.

## 6. Internal mathematical review

- Geometry2 independent cold audit: Blanco-et-al-Tree-Indexed-Connected-Treewidth-Deletion-Geometry-Independent-Cold-Audit-20261225.md, 4306 bytes, SHA aa2cecbe38f8ff26ee19a983ffdde3d58284e3bb2a40f699ea7ca6187633aa41.
- Director independent cold audit: Blanco-Connected-Treewidth-Fixed-Connectivity-Deletion-Director-Independent-Cold-Audit-20261225.md, 1469 bytes.

Both audits confirm the graph and bag transfer and the simultaneous negative answers. Original exact mathematics unchanged. No claim of independent human validation.