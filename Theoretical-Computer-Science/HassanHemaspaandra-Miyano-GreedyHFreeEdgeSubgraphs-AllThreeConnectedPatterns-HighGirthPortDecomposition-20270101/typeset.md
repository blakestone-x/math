# Greedy forbidden-subgraph edge selection for every three-connected pattern

Blake Stone — 1 January 2027

## Abstract

Hassan and Hemaspaandra's MFCS 2026 work settles the P/CC/L trichotomy for ordered greedy \(H\)-free edge-induced subgraphs when \(H\) is a tree, and explicitly leaves the general fixed-pattern classification for future work. We prove P-completeness for every finite simple three-vertex-connected graph \(H\) (in particular, every clique on at least four vertices), even on input graphs of maximum degree at most \(3\Delta(H)-2\). The reduction uses high-girth lexicographically first maximal independent set instances and one private copy of \(H\) for each source adjacency, attached along two disjoint signal edges. The high-girth condition turns the support of any candidate copy of \(H\) into a tree of modules; three-connectivity then forces it to lie inside a single module. We also give two exact transfer principles: from a unique subgraph-maximal two-connected block of a connected pattern, and from a subgraph-maximal connected component of a disconnected pattern. Finally the leaf-trimming construction of Hassan–Hemaspaandra extends directly to connected patterns with nonempty cyclic core. These yield broad additional pattern classes, but not the full all-\(H\) trichotomy.

## 1. Source and scope

All graphs here are finite, simple and undirected. Fix a graph \(H\). An input consists of a graph \(G=(V,E)\), a total order on \(E\), and one designated edge. Starting from an empty selected edge set, process the edges in their given order, selecting an edge unless its inclusion completes a not-necessarily-induced copy of \(H\) in the selected graph. The decision problem \(LFM(H)\) asks whether the designated edge is selected. We retain all original vertices, including isolated ones, while viewing the graph of selected edges. For patterns having no isolated vertices this convention makes no difference; we explicitly discuss isolated vertices in the disconnected extension.

The modern source is Z. R. Hassan and E. Hemaspaandra, *The Complexity of Edge-Induced Greedy Subgraph Building Algorithms Within P*, MFCS 2026 [HH], Problem 1, Theorem 2 and Section 5. Their Theorem 2 classifies all tree patterns into P-complete (contains \(P_4\)), CC-complete (a nontrivial star containing \(P_3\)), and trivial logarithmic-space cases. They credit Miyano [M] for cycle-pattern P-completeness. Section 5 explicitly identifies the all-pattern trichotomy as future work. We do not reprove their tree results or claim a first cycle classification. Our theorem treats all three-connected patterns and extends particular compatible larger families.

For fixed \(H\), membership of \(LFM(H)\) in P is immediate: one can enumerate all injections of \(V(H)\) into the input vertex set and test their edge incidences after each tentative edge insertion. The exponent is a fixed constant depending only on \(H\).

**Theorem 1.** Let \(H\) be any fixed three-vertex-connected simple graph, so in particular \(|V(H)|\ge4\). Then \(LFM(H)\) is P-complete under deterministic logarithmic-space many-one reductions, even on input graphs of maximum degree at most
\[
 3\Delta(H)-2 .
 \qquad \text{(1)}
\]
If \(H\) is bipartite the hardness also holds on bipartite input graphs with this same degree bound.

The theorem applies, for example, to \(K_t\) for every \(t\ge4\), wheels that are three-connected, every three-connected bipartite graph, and all higher vertex-connectivity classes. It does not assume that \(H\) is induced. The source's open general classification includes these patterns. The theorem is unconditional; only the interpretation of P-completeness as an obstruction to efficient parallel algorithms depends on P unequal to NC.

## 2. High-girth ordered maximal independent set

Write \(LFMIS(G,\prec,v_*)\) for the classical vertex-ordered greedy maximal independent set decision problem. In increasing order \(\prec\) of the vertices retain a vertex if and only if none of its earlier retained neighbors exists. The decision asks whether the designated vertex \(v_*\) is retained.

It is classical (Cook, Miyano [M]) that \(LFMIS\) is P-complete under logspace reductions, already for simple graphs of maximum degree three. The directly consulted monograph [GHR, Appendix A.2.1, printed p.128] records this restricted result (as well as bipartite and planar restrictions). We use this established source, and not any unresolved assumption about general maximum independent set.

**Lemma 2.** For every fixed integer \(g\ge3\), \(LFMIS\) remains P-complete on simple graphs of maximum degree three and girth strictly greater than \(g\) (allowing forests, whose girth is infinite).

**Proof.** Let \(B\) be an ordered subcubic source instance with vertices indexed in increasing order. Choose a fixed odd integer \(\ell>g\). Replace every edge \(uv\) with \(u\prec v\) by a private path of length \(\ell\), with endpoints \(u,v\) and \(\ell-1\) private internal vertices. Order all original vertices as before. Immediately before each original vertex \(v\), insert, for every original edge from an earlier vertex \(u\) to \(v\), the internal vertices of its path in their order from \(u\) toward \(v\), taking the paths in any fixed deterministic order. These paths are private, so no internal vertices of different paths are adjacent.

When an internal vertex is processed, its only earlier neighbor is the previous vertex of that path. Its retained indicator is therefore one minus that earlier indicator. Since \(\ell-1\) is even, the last internal vertex before \(v\) has exactly the indicator of the earlier source vertex \(u\). For a path from \(v\) to a later original endpoint, none of its internal vertices has been processed when \(v\) is considered. Hence, by induction over original vertices, \(v\) is retained if and only if none of its earlier original neighbors was retained, precisely the old ordered independent-set rule. The designated original vertex is unchanged.

Subdivision preserves maximum degree three. Every cycle in the subdivided graph follows full subdivided edge paths, because each internal vertex has degree two and belongs only to its own path. Contracting the paths gives a cycle in the original graph; thus every cycle has length at least \(3\ell>g\). Forests remain forests. This is a logspace reduction: paths have constant length and their vertex labels are tuples of the source edge and path index; the ordering is generated by scanning the earlier neighbors of each original vertex. The proof even preserves planarity or bipartiteness of a source already having that property, although we do not need these restrictions in Theorem 1. \(\square\)

## 3. Port-copy construction and exact localization

Fix the pattern \(H\) of Theorem 1. Let \(h=|V(H)|\), \(m=|E(H)|\), and \(D=\Delta(H)\). Choose two vertex-disjoint edges \(ab,cd\) of \(H\), called its ports. They exist: minimum degree is at least three; after choosing \(ab\), there are at least two other vertices, and if no edge joined any two of the remaining vertices each would have degree at most two. The edges \(ab\) and \(cd\) are fixed for the entire reduction. If \(H\) is bipartite choose and fix its bipartition and orient the endpoints of both ports from the first color to the second.

Apply Lemma 2 with \(g>m\) to the ordered subcubic source instance and denote the resulting high-girth graph by \(B\). For every vertex \(v\in V(B)\), introduce two new vertices \(v_0,v_1\) and the signal edge \(e_v=v_0v_1\). All these endpoint pairs are disjoint. For every edge \(uv\in E(B)\), take one private copy \(Q_{uv}\) of \(H\). Identify the endpoints of its first port with \(u_0,u_1\) and the endpoints of its second port with \(v_0,v_1\), retaining just the single global signal edge at each port. Use a fixed orientation of \(uv\), for instance the order of its endpoints in the input labels, to assign the two ports. All the other \(h-4\) vertices of \(Q_{uv}\) remain private to that module, even when \(h=4\) so this number is zero. Distinct modules can meet only in the pair of vertices of one common signal edge (if the two source edges share an endpoint). Call every edge outside the set of global signal edges a *filler edge*. Each filler edge belongs to exactly one module.

The resulting graph \(\mathcal G(B,H)\) is simple. Inside a module all its vertices are distinct, since its port endpoint sets for \(u,v\) are disjoint. Duplicated edges across different modules can occur only if both endpoints are the same common port pair, namely the already identified signal edge. The source graph has no parallel edges, so distinct modules cannot share both port pairs. Private vertices cannot create duplicate edges across modules. Isolated source vertices contribute just their isolated signal edge components.

The crucial property is the following.

**Lemma 3 (no cross-module \(H\)-copy).** If \(B\) has girth greater than \(m\), then every not-necessarily-induced copy of \(H\) in \(\mathcal G(B,H)\) is wholly contained in one module \(Q_{uv}\), and uses every edge of that module.

**Proof.** Let \(J\) be a subgraph isomorphic to \(H\) in the full constructed graph, before any greedy choices. Let \(\mathcal F\subseteq E(B)\) be the set of source edges whose corresponding modules contribute at least one filler edge of \(J\). As every filler edge uniquely belongs to one module and \(J\) has \(m\) edges, \(|\mathcal F|\le m\). The graph with edge set \(\mathcal F\) in \(B\) is therefore a forest, by the girth assumption. 

First \(\mathcal F\ne\varnothing\): if \(J\) used only signal edges it would be a subgraph of a disjoint matching, impossible for the connected graph \(H\) of minimum degree at least three. Since \(J\) is connected, all its used modules belong to one connected component of the forest \(\mathcal F\). Here is an explicit justification of that projection: a walk in \(J\) may traverse filler edges of one module and change modules only at a global signal endpoint. Any consecutive pair of used modules connected via a signal edge or a shared signal endpoint must correspond to source edges sharing that source vertex. A signal edge at a vertex not incident to any used module cannot be reached along such a walk: it is disjoint from all used modules and all other signal edges. Thus a connected \(J\) with fillers cannot traverse between different components of the forest's used-edge graph, nor contain a disconnected signal-only component. 

Suppose the connected tree of used source edges contains at least two edges. Choose a source vertex \(v\) whose deletion separates these used edges into two nonempty sides, with edges incident to \(v\) regarded as belonging to the side of their other endpoint. Such a vertex exists in every tree with at least two edges: take an internal vertex of a path of length at least two, or any vertex incident to at least two tree edges. Let \(S_v=\{v_0,v_1\}\). In the graph consisting of only the used modules plus their signal edges, removing \(S_v\) separates the vertices on the two indicated tree sides. Indeed each module has private vertices and two port pairs; modules from different tree sides can meet only in \(S_v\) (if they meet at all). There are no edges between the remaining vertices of different sides, because every filler edge is internal to its module and every signal edge is internal to its own pair. Unused modules do not matter, since by definition no filler edge of \(J\) occurs there. 

Each side contains at least one filler edge of \(J\); such an edge cannot have both of its endpoints in \(S_v\), because the only edge with those endpoints is a signal edge. Hence each side contains at least one vertex of \(J\) outside \(S_v\). Consequently removing \(V(J)\cap S_v\), a set of at most two vertices, disconnects \(J\). This contradicts three-vertex-connectivity of \(H\), which by definition leaves the graph connected after deleting any set of at most two vertices and has at least four vertices. Thus exactly one module is used.

All filler edges of \(J\) now lie in that one module. A signal edge outside the module's two port pairs is disjoint from its vertices. Since \(J\) is connected and every vertex is incident to an edge, no such outside signal edge or outside isolated vertex can occur. Thus \(J\) is wholly contained in \(Q_{uv}\). Both have \(h\) vertices and \(m\) edges, so an injective embedding of \(J\) into this module necessarily uses all its vertices and all its edges. This holds for an arbitrary automorphism or non-induced embedding, not only for the obvious labeled copy. \(\square\)

The lemma is an assertion about the full graph. It therefore automatically excludes every cross-module forbidden copy in *every* intermediate selected subgraph. The use of a high-girth source is essential to ensure that the supporting modules of a small candidate copy form a tree; no assumption that all modules of the entire construction form a tree is made.

## 4. Greedy simulation, degree bound and logspace

Give \(\mathcal G(B,H)\) the following edge order. Process every filler edge before any signal edge, taking fillers in any fixed deterministic order. By Lemma 3 no copy of \(H\) is complete in the filler-only graph, since every module's two port edges are absent. Thus all fillers are accepted.

Next process the signal edges \(e_v\) in the increasing order of source vertices \(v\) of \(B\). When \(e_v\) is considered, every filler edge has been accepted. By Lemma 3, a forbidden \(H\)-copy can become complete at this step only in a module incident to \(v\). Such a module \(Q_{uv}\) has all of its edges present after the proposed insertion if and only if its other signal edge \(e_u\) has already been accepted. Modules not incident to \(v\) cannot change when \(e_v\) is inserted. Before this step no forbidden copy is present, as follows inductively from the greedy rule. Therefore
\[
 e_v\text{ is accepted}
 \quad\Longleftrightarrow\quad
 \text{no earlier neighbor }u\text{ in }B\text{ has }e_u\text{ accepted}.
 \qquad \text{(2)}
\]
This is precisely the lexicographically first maximal independent set recurrence, so the signal edge of the designated source vertex is accepted if and only if that vertex is retained by the source algorithm. This proves correctness of the reduction.

At either endpoint of a signal edge \(e_v\), every module incident to the source vertex \(v\) supplies at most \(D-1\) additional neighbors (one of its incident \(H\)-edges is the common port edge). Including the single common signal edge itself, its degree is therefore at most
\[
 1+\deg_B(v)(D-1)\le1+3(D-1)=3D-2 .
\]
Private vertices have degree at most \(D\le3D-2\), since \(D\ge3\). This proves (1). If \(H\) is bipartite, color all global endpoints \(v_0\) with its first color and \(v_1\) with its second color, and color private vertices of each module by the fixed bipartition of \(H\). Our port identification uses consistent endpoint colors separately at each port, so even if \(B\) is nonbipartite the resulting graph is bipartite. No planarity claim follows from this construction.

Finally the graph and order are generated in logarithmic space. Use labels \((v,0),(v,1)\) for signal endpoints and \((uv,i)\) for private vertices of the module on the source edge \(uv\), where \(i\) is one of the fixed \(h-4\) indices. A logarithmic-space transducer scans the source edges, emits all edges of the fixed pattern \(H\) except its port edges using the corresponding endpoint labels, and then emits the signal edges in source vertex order. It emits the designated signal edge using the designated source vertex label. This uses only vertex and edge indices and a constant template; the graph size is linear in the high-girth source graph size. Composition with Lemma 2 and the classical subcubic \(LFMIS\) hardness gives a logarithmic-space many-one reduction. No source values need to be computed by the transducer. Together with membership in P this proves Theorem 1.

## 5. Extensions by trimming and block/component padding

We record broad extensions that require no new logic gadget. The original results for trees, stars and cycles are credited where used.

### 5.1 Leaf trimming for arbitrary connected cyclic patterns

For a graph \(H\) containing at least one cycle, define \(\operatorname{trim}(H)\) by deleting exactly one leaf adjacent to each vertex that has one or more leaf neighbors. The resulting unlabeled graph is independent of which such leaf is deleted at a given vertex. If \(H\) is connected and cyclic, every leaf-support vertex has degree at least two, all such vertices survive, and the trimmed graph is still connected and cyclic.

**Lemma 4.** For a connected cyclic \(H\), \(LFM(\operatorname{trim}(H))\) logspace reduces to \(LFM(H)\). The construction preserves planarity and bipartiteness of a source graph and increases maximum degree by at most one.

**Proof.** For every vertex \(u\) of a source graph \(G\), add one new private leaf \(\ell_u\) adjacent to \(u\), giving \(G^\star\). Process all new pendant edges before the old graph edges, in any fixed order. The graph of new edges alone is a disjoint union of independent pendant stars of one edge each; in particular it has no cycle and cannot contain the cyclic \(H\). Hence all new edges are accepted.

For every spanning subgraph \(F\subseteq G\) consider its counterpart \(F^\star\) that includes all added leaf edges. We claim
\[
 F^\star\text{ contains }H
 \quad\Longleftrightarrow\quad F\text{ contains }\operatorname{trim}(H).
 \qquad \text{(3)}
\]
For the reverse implication, extend an embedding of the trimmed pattern by adjoining the private leaf of each vertex that lost a leaf. The vertices losing a leaf all survive in the trimmed pattern, their images in \(F\) are distinct, and their new private leaves are also distinct and outside \(F\). This gives \(H\).

For the forward implication, take a copy of \(H\) in \(F^\star\). Every new vertex \(\ell_u\) used in this copy is a leaf of the copy (the pattern is connected with at least one edge). Its supporting vertex is \(u\). Since there is exactly one new leaf at each \(u\), when selecting which single leaf to trim at each support vertex of this copy, always choose the new leaf if one is present. Choices at different support vertices do not conflict; the original pattern has a cycle and thus no leaf can simultaneously be a leaf-support vertex of degree one. After the trimming all newly added vertices have been removed. The remaining graph is an embedding of the unlabeled \(\operatorname{trim}(H)\) into \(F\). This proves (3).

Consequently the old edge-by-edge greedy decisions are exactly the source forbidden-\(\operatorname{trim}(H)\) decisions. The pendant attachments are constant per source vertex and can be emitted in logarithmic space, with edge order preserved after them. They preserve planarity/bipartiteness and add only one to each old vertex degree. \(\square\)

[HH, Definition 15, Lemmas 16 and 17] prove this same construction for trees, using the earliest pendant edge as the chosen trimmed leaf. The proof above is the cyclic version of their exact argument, and is explicitly credited as such. Repeated trimming terminates at the nonempty 2-core of a connected graph containing a cycle: each round removes at least one leaf if any is present, all removed vertices are outside the 2-core and when none remain the resulting connected cyclic graph has minimum degree at least two. Thus Theorem 1, or Miyano's cycle hardness, transfers to every connected graph whose 2-core is three-connected or a single cycle. Because \(H\) is fixed, the number of trimming rounds is a constant and the degree bounds remain bounded for the three-connected-core class. This is not a classification of all possible 2-cores.

### 5.2 A unique subgraph-maximal two-connected block

We use the conventional block decomposition of a connected graph: each maximal two-connected subgraph with at least three vertices is a block, each bridge with its endpoints is a block, and any two blocks share at most one vertex. The incidence graph of blocks and cut vertices is a tree. In particular every two-connected subgraph with at least three vertices lies in one block. These elementary statements follow as well from the fact that pieces joined at one cut vertex cannot jointly contain a two-connected subgraph with vertices on both sides.

**Lemma 5 (block padding).** Suppose a fixed connected graph \(H\) has a two-connected block \(A\) on at least three vertices such that \(A\) does not embed as a subgraph in any of the other blocks of \(H\). If \(LFM(A)\) is P-hard, then \(LFM(H)\) is P-hard. A bounded-degree source reduction for \(LFM(A)\) gives a bounded-degree source for \(LFM(H)\), and a bipartite source reduction gives bipartite targets whenever \(H\) is bipartite.

**Proof.** Delete all edges of the block \(A\) from \(H\), keeping all vertices. The components are rooted graphs \(T_a\), one for each \(a\in V(A)\), rooted at \(a\); a component may be just its root. This is a direct consequence of the block-cut tree: every edge outside the block \(A\) connects to it through exactly one of its vertices, while any path outside that block connecting two of its distinct vertices would put that path and \(A\) into a larger two-connected subgraph. No extra component disjoint from these occurs since \(H\) is connected. Each \(T_a\) is \(A\)-free, because a two-connected copy of \(A\) in it must lie in a block of \(H\) other than \(A\).

Given source \(G\), for each vertex \(u\in V(G)\) and each \(a\in V(A)\), attach a fresh copy of the rooted graph \(T_a\) at \(u\) (identify only its root with \(u\); all its other vertices are private). A trivial \(T_a\) requires no additional vertices or edges. Let \(G^+\) be the enlarged graph, and process all its attachment edges before old \(G\)-edges. The attachment-only graph has no copy of \(A\), since any such two-connected copy lies inside an individual attachment: any two pieces meet in at most the root and have no other connecting edges. Therefore this graph has no \(H\), which contains \(A\), and all attachment edges are accepted.

For any selected old-edge subgraph \(F\) of \(G\), a copy of \(A\) in its enlargement \(F^+\) must lie in the old graph \(F\); otherwise it lies entirely in one rooted attachment, impossible. To justify this even with many attachments per root and arbitrary \(F\), a two-connected subgraph containing a private vertex of some rooted attachment and a vertex outside that attachment would be disconnected by deleting its root. Hence if it is not wholly outside all attachment interiors, it is contained in one attachment. Thus if \(F^+\) contains \(H\), the embedded block \(A\) lies in \(F\).

Conversely any embedding of \(A\) into \(F\) extends to an embedding of \(H\) in \(F^+\): to the image of each vertex \(a\) attach the designated private copy of \(T_a\), which is already present. All these roots are distinct and attachment interiors are independent, so the embedding is injective. Extra edges of \(F\) do not matter since copies need not be induced. This proves
\[
 F^+\text{ contains }H\quad\Longleftrightarrow\quad
 F\text{ contains }A.
 \qquad \text{(4)}
\]
Thus the old edge decisions after the attachment prefix agree exactly with those for \(LFM(A)\). The construction is logspace, since the pattern attachments are fixed-size named rooted graphs and their edges are emitted for each \(u,a\) by fixed templates. Each old vertex gains a fixed number of neighbors (depending on \(H\) only), and private degrees are fixed, so boundedness of input degree is preserved. If \(H\) and \(G\) are bipartite, orient the bipartition of each attachment to match the color of its unique root in \(G\), giving a bipartite enlargement. \(\square\)

Thus any connected \(H\) possessing a block \(A\) that is three-connected or a cycle, with no embedding of \(A\) in any other block of \(H\), has P-complete \(LFM(H)\). This covers, in particular, any such block with arbitrary tree appendages, and more general block-tree extensions where one designated hard block is unique in this explicit subgraph sense. It does not cover arbitrary repeated hard blocks. The condition is not merely that \(A\) has the largest number of edges: the precise no-embedding hypothesis is sufficient and used in the proof.

### 5.3 A subgraph-maximal connected component

**Lemma 6 (component padding).** Let \(H\) be a fixed possibly disconnected graph with a connected component \(A\) containing at least one edge. Suppose every connected component of \(H\) containing \(A\) as a subgraph is isomorphic to \(A\) itself; equivalently, the isomorphism type \(A\) is maximal in the finite partial order of component types under subgraph embedding. If \(LFM(A)\) is P-hard, then \(LFM(H)\) is P-hard.

**Proof.** Let \(k\) count the components of \(H\) isomorphic to \(A\). As a fixed disjoint scaffold take \(H\) with one of these \(k\) components removed. In the scaffold, a copy of \(A\) must lie in one of its connected components by connectedness of \(A\). By the maximality hypothesis any such component is isomorphic to \(A\) and so contains at most one vertex-disjoint copy of \(A\). The scaffold therefore contains at most \(k-1\) mutually vertex-disjoint copies. This is also true in every subgraph of the scaffold. 

Take the disjoint union of the input graph \(G\) for \(LFM(A)\) and this scaffold. Order all scaffold edges first. Before processing any old edge, the old graph has only isolated vertices, none containing \(A\), and there are at most \(k-1\) disjoint copies of \(A\) in the scaffold. Since \(H\) contains \(k\) pairwise vertex-disjoint such components, there cannot be a copy of \(H\), and all scaffold edges are accepted. Isolated vertices, whether belonging to the scaffold or the unprocessed input graph, do not change this argument because \(A\) contains an edge.

For any selected-edge subgraph \(F\) of the old graph, if it is \(A\)-free, then the whole disjoint union still contains at most \(k-1\) disjoint copies of \(A\) and cannot contain \(H\). If \(F\) contains \(A\), combine that copy disjointly with the entire scaffold to obtain \(H\) (including any isolated vertices in the scaffold). Hence the existence of \(H\) in the enlarged graph is equivalent to the existence of \(A\) in \(F\). The two greedy decisions are identical on the old edges. The scaffold is fixed finite size and its ordered edges can be emitted first using constant extra space. This proves the reduction. \(\square\)

Combined with Theorem 1 and the previous transfer lemmas (and the known tree/cycle hard families), this includes every disconnected \(H\) with a subgraph-maximal component in one of those hard families. Other disconnected cases, including systems consisting only of star components, are not classified here.

## 6. Scope, sources and references

This is a broad P-hard pattern class and exact transfer mechanisms for the all-\(H\) question raised by Hassan–Hemaspaandra, not a complete P/CC/L trichotomy. We claim no first tree or cycle classification, no general planar restriction of Theorem 1, and no theorem for arbitrary two-connected graphs of vertex-connectivity two not falling into the stated transfers. The central localization proof uses three-connectivity in an essential way: for example, a diamond (two triangles sharing an edge) can be assembled across a common signal edge from fragments of separate modules. Such cross-module copies are precisely what Lemma 3 excludes for the present class.

[HH] Z. R. Hassan and E. Hemaspaandra, *The Complexity of Edge-Induced Greedy Subgraph Building Algorithms Within P*, MFCS 2026, LIPIcs 386, 92:1–92:17, DOI [10.4230/LIPIcs.MFCS.2026.92](https://doi.org/10.4230/LIPIcs.MFCS.2026.92), [actual full text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.92/LIPIcs.MFCS.2026.92.html). Problem 1 precisely defines \(LFM(H)\), Theorem 2 is tree-only, Section 5 expressly announces the general pattern trichotomy as future work. Their exact leaf-trimming Lemmas 16–17 and proof in Appendix A are credited for our cyclic variant.

[M] S. Miyano, *The lexicographically first maximal subgraph problems: P-completeness and NC algorithms*, Mathematical Systems Theory 22 (1989), 47–73, DOI [10.1007/BF02088292](https://doi.org/10.1007/BF02088292). Classical ordered independent set and ordered fixed-cycle avoidance hardness credited.

[GHR] R. Greenlaw, H. J. Hoover, W. L. Ruzzo, *Limits to Parallel Computation: P-Completeness Theory*, Oxford University Press (1995), [direct author-hosted PDF](https://homes.cs.washington.edu/~ruzzo/papers/limits.pdf), Appendix A.2.1 p.128 directly confirms LFMIS P-complete on subcubic graphs, A.2.21 p.143 summarizes Miyano's fixed-cycle cases.

The direct primary MFCS 2026 body and monograph source were checked. Current exact searches for three-connected forbidden patterns, clique-free greedy edge selection, and the general LFM \(H\)-free problem yielded the tree result and old cycle/vertex-induced results, not the theorem here. Broad WRS/AIRR title and metadata checks found no precise three-connected greedy edge-subgraph result, and cached own-tree searches likewise found no exact match. Two independent internal cold mathematical reviews checked the whole proof, including block and component padding, without identifying a gap. An accompanying exact finite diagnostic independently enumerated all K4 or K3,3 copies in six module graphs on tree, forest, and high-girth cycle sources and found precisely the intended module copies; all 120 tested edge-order simulations matched the source independent-set recursion and the degree/color constraints. Root independently cold-reviewed the complete proof with no gap. Fresh full own recursive tree 4554a0cd and raw WRS 14,045/AIRR 5,212 checks found no exact match. Diagnostic: `HassanHemaspaandra-ThreeConnectedGreedyHFree-ExactModuleCertificate.js`. This completes the scoped gate without an absolute priority claim.
