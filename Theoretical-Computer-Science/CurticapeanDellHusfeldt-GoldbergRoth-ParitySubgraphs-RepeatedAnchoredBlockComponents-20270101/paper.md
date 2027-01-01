# Parity subgraph counting with repeated 2-connected-block components

Blake Stone — January 1, 2027

## Abstract

We establish a new class of hardness cases in the matching-splittable conjecture of Curticapean, Dell and Husfeldt (ESA 2021). Let \(F\) be any fixed connected graph with a 2-connected block containing three vertices that are not cut vertices of \(F\). If a recursively enumerable pattern class contains graphs with arbitrarily many components isomorphic to \(F\), then parity subgraph counting on that class is \(\oplus\mathrm W[1]\)-complete, regardless of all other components of its graphs. In particular, the matching-splittable dichotomy holds unconditionally as a complexity classification for arbitrary recursively enumerable classes whose connected components belong to a fixed finite collection of 2-connected graphs, single edges and isolated vertices (and more generally the indicated anchored-block graphs). Under randomized ETH the hard cases are not FPT. We use the fractured-graph framework of Goldberg and Roth and their triangle-packing construction as antecedents. The new mechanism is an equality of binary cycle spaces for small-component fractures of high-girth assemblies, which forces every anchored block to survive and prohibits spurious recombinations. The arbitrary-pattern conjecture remains open.

## 1. Source problem and precise scope

All graphs in this paper are finite, undirected and simple. A copy of \(H\) in \(G\) means a subgraph isomorphic to \(H\), not an embedding counted with labels, and need not be induced. Write \(\operatorname{Sub}(H,G)\) for their number. For a pattern class \(\mathcal H\), \(\oplus\operatorname{Sub}(\mathcal H)\) asks for this number modulo two with parameter \(|V(H)|\). The matching-split number of \(H\) is the minimum number of vertices whose deletion leaves maximum degree at most one.

Curticapean–Dell–Husfeldt [CDH] leave the classification of arbitrary pattern classes open; their matching-splittable conjecture is stated as Conjecture 1 of Goldberg–Roth [GR]. The latter prove the conjecture for hereditary classes and recursively enumerable classes of trees, and [GR, §5] explicitly leaves the general case open. Their Theorem 4 uses the hereditary class containing all disjoint unions of two-edge paths or all disjoint unions of triangles in the nontrivial packing cases. Their Lemma 21 proves the triangle-packing hardness by fusing triangles on cubic bipartite expanders, and Lemmas 24–26 treat two-edge path packings by counting an odd number of fractures. We generalize the triangle mechanism using exact cycle-space control.

A block called 2-connected below has at least three vertices and is 2-vertex-connected; bridges are treated separately. Say that a connected graph \(F\) admits an anchor if it has a 2-connected block \(B\) with three distinct vertices \(a_1,a_2,a_3\) that are not cut vertices of the entire \(F\). Every 2-connected graph of order at least three admits an anchor. The condition also allows graphs with extra blocks and branches attached at other vertices of \(B\).

**Theorem 1.** Let \(\mathcal H\) be recursively enumerable. Suppose there exists a fixed anchored graph \(F\) such that the number of connected components isomorphic to \(F\) is unbounded over \(H\in\mathcal H\). Then \(\oplus\operatorname{Sub}(\mathcal H)\) is \(\oplus\mathrm W[1]\)-complete under FPT Turing reductions. In particular it is not FPT unless randomized ETH fails.

**Corollary 2.** Let \(\mathcal F\) be any fixed finite set of anchored connected graphs. For a recursively enumerable class \(\mathcal H\) whose connected components are all in \(\mathcal F\cup\{K_1,K_2\}\), the matching-splittable conjecture holds: if matching-splittable, parity counting is FPT; otherwise it is \(\oplus\mathrm W[1]\)-complete. The same conclusion holds if \(\mathcal F\) additionally includes the two-edge path \(P_2\) (using [GR, Lemma 26] with the padding argument in §5 below). In particular the entire finite 2-connected-type setting, without hereditary closure, is classified.

This is not a classification of all connected-component types, all bounded-component-size classes, or all pattern graphs. The theorem permits any other components when one anchored component type repeats unboundedly; the corollary is what follows when the possible types are finitely many.

## 2. The fractured-graph tools

We state the exact consequences of [GR, §2, Theorem 12, Lemmas 14–15, and equation (3) in Lemma 21] used here. Let \(Q\) be a simple graph without isolated vertices. A fracture \(\rho\) partitions the set of incident edges at each vertex \(v\) into nonempty blocks \(\rho_v\). In \(Q\#\rho\), split each vertex into one vertex per block and assign each incident edge to the corresponding split endpoint. There is a canonical projection \(Q\#\rho\to Q\), bijective on edges. The trivial fracture \(\top\) does not split anything. A \(Q\)-coloured graph is a graph with a specified homomorphism \(c:G\to Q\); its edges have induced colours \(E(Q)\). A colour-prescribed homomorphism from a fracture preserves the projected vertex colours.

For a graph \(J\) with no isolated vertices and \(|E(J)|=|E(Q)|\), let \(\operatorname{ColSub}(J,G,c)\) count subgraphs isomorphic to \(J\) using exactly one edge of each of those colours. The fractured homomorphism expansion has integer coefficients, and the coefficient of the colour-prescribed homomorphism count from \(Q=Q\#\top\) is
\[
 a_J(\top)=
 \sum_{\rho:\ Q\#\rho\simeq J}
 \prod_{v\in V(Q)}(-1)^{|\rho_v|-1}(|\rho_v|-1)!.
 \tag{1}
\]
This is the general identity used by [GR, Eq. (3)] for \(J=kK_3\). It can also be derived directly: an edge-colourful edge set determines at each colour \(v\) the partition of the incident \(Q\)-edges by their actual endpoint in \(G\). Homomorphisms from \(Q\#\rho\), respecting colours, count edge sets whose actual partitions are coarsenings of \(\rho\); no orientation or automorphism factor occurs, because the edge colours distinguish every edge and its two endpoint colours are distinct. Möbius inversion on the product of partition lattices extracts exact actual partitions. Summing over \(\rho\) giving \(J\) yields (1), since the interval from a partition with \(r\) blocks to its one-block coarsening has Möbius value \((-1)^{r-1}(r-1)!\).

If \(a_J(\top)\) is odd, [GR, Lemma 14] recovers the colour-prescribed \(Q\)-homomorphism parity from oracle access to \(\operatorname{ColSub}(J,\cdot)\) modulo two, using FPT time and queries of size at most a parameter-only multiple of the input size. The edge-coloured counts in turn reduce to uncoloured \(\operatorname{Sub}(J,\cdot)\) ones by inclusion-exclusion over edge-colour sets [GR, Lemma 15]: there are \(2^{|E(Q)|}\) queries, and requiring every colour to occur forces exactly one of each. There is no division by \(|\operatorname{Aut} J|\), even when it is even.

Finally [GR, Theorem 12] asserts that colour-prescribed homomorphism parity for a recursively enumerable graph class of unbounded treewidth is \(\oplus\mathrm W[1]\)-hard. Membership of parity subgraph counting in \(\oplus\mathrm W[1]\) for arbitrary patterns is from [CDH] and [GR, §2.3]. These are the only modular-complexity ingredients needed.

## 3. High-girth assemblies

Fix \(F\) as in Theorem 1, write \(f=|V(F)|\) and \(m=|E(F)|\), and fix an anchor block \(B\) with the three designated ports \(a_1,a_2,a_3\).

Use a recursively enumerable class of connected simple graphs \(X\) of maximum degree at most three, unbounded treewidth, and girth strictly greater than \(m\). For example, take the cubic expander family used in [GR, §3.1] and subdivide every edge into a path of \(m+1\) edges. The original graph is a minor of its subdivision, so the treewidth remains unbounded, and girth increases by a factor of \(m+1\). Alternatively one may use all suitably subdivided connected simple cubic graphs, an effective class of unbounded treewidth. Only maximum degree three, high girth and unbounded treewidth are required.

For every \(x\in V(X)\) take a separate copy \(F_x\) of \(F\). Assign the edges incident with \(x\) injectively to its three ports; unused ports remain unshared. For every edge \(xy\in E(X)\), identify its assigned port in \(F_x\) with its assigned port in \(F_y\). No other vertex identifications are made. Denote the assembly by \(Q=Q(X)\) and write \(k=|V(X)|\).

These identifications have the following properties:
1. Every edge of \(Q\) belongs to exactly one designated gadget \(F_x\). Each gadget embeds as a copy of \(F\). Distinct gadgets share one vertex exactly when adjacent in \(X\), otherwise are disjoint. Every shared vertex belongs to exactly two gadgets. The graph \(Q\) is simple and connected. Indeed each local port is used at most once, and two copies share at most one vertex, so no loop or duplicate edge is created.
2. The total edge count is \(km\), and the graph obtained by splitting each shared vertex into its original two gadget incidences is \(kF\), a union of \(k\) vertex-disjoint copies.
3. The family of assemblies has unbounded treewidth. To see this, take any tree decomposition of \(Q\), and replace every bag by the set of labels \(x\in V(X)\) of gadgets intersecting that bag. Since each vertex is in at most two gadgets, the enlarged-label bag has cardinality at most twice the original bag cardinality. Each base edge \(xy\) is covered, because at least one bag contains the shared port of \(F_x,F_y\); each label is present. For a given gadget \(F_x\), the union of the running-intersection bag subtrees of its vertices is connected, because \(F_x\) is connected and every gadget edge has a bag containing its two endpoints. Thus the new bags form a tree decomposition of \(X\). In particular
\[
     \operatorname{tw}(X)+1\le 2(\operatorname{tw}(Q)+1).
     \tag{2}
\]
The class of assemblies is recursively enumerable. Given \(Q\) from this class one can find a construction representation by effective enumeration, in time bounded by a computable function of \(|Q|\): there are finitely many base graphs of size at most \(|Q|\), since each gadget contributes at least one private vertex or, without that, the count of all vertices is at least \(kf/2\ge k\). Assignments of ports and isomorphism tests are finite parameter-size operations. Any consistent choice of representation suffices.

## 4. Exact cycle-space rigidity and the unique fracture

All binary cycle spaces are viewed inside the same edge-coordinate vector space \(\mathbf F_2^{E(Q)}\). The cycle space of a graph is the even-degree subspace, equivalently the span of its simple cycles. Its dimension is \(|E|-|V|+c\), where \(c\) is the number of connected components. This follows by choosing spanning trees of components: each nontree edge gives one independent fundamental cycle and any even edge set is determined by its nontree edges.

Let \(\rho\) be **any** fracture of \(Q\) such that \(Q\#\rho\simeq kF\). No two-block restriction is imposed in this part. Let \(Z_\rho\) be its cycle space, projected by the edge bijection into \(\mathbf F_2^{E(Q)}\). Let
\[
                  Z_0=\bigoplus_{x\in V(X)}Z(F_x).
\]
The direct sum is over disjoint edge sets. Since both graphs \(Q\#\rho\) and the disjoint union of the gadget copies are isomorphic to \(kF\),
\[
              \dim Z_\rho = k(m-f+1)=\dim Z_0. \tag{3}
\]

**Lemma 3.** \(Z_\rho\subseteq Z_0\), and hence \(Z_\rho=Z_0\).

**Proof.** Consider a simple cycle \(C\) of \(Q\#\rho\). It lies in a single connected component isomorphic to \(F\), so has at most \(m\) edges. Its projected edge set is still an even-degree edge set of \(Q\): merging vertices sums their even degrees modulo two, and edge labels are preserved. At most \(m\) designated gadgets contain an edge of this set. Let \(T\) be their label set. Since the base graph \(X\) has girth greater than \(m\), its induced graph \(X[T]\) is a forest.

We show that any even edge set supported on the gadgets with labels in a forest is even separately within each participating gadget. Induct on the number of labels. A leaf (or isolated vertex) gadget \(F_x\) shares at most one vertex with the other participating gadgets. All other vertices of \(F_x\) have even degree in its local edge set, since they have no incident selected edge in other gadgets. The handshaking identity forces even degree at its possible one shared vertex as well. Remove that even edge set; the remainder is still even and supported on the smaller forest. Induction proves the claim, with the zero case immediate. In particular \(C\) projects into \(Z_0\). The simple cycles span \(Z_\rho\), proving the inclusion; (3) gives equality. \(\square\)

This step is stronger than a statement about simple cycles in \(Q\) alone. A fracture can split a shared port and create a simple cycle passing through different gadgets twice via the two split copies of that same port. The parity-of-degrees argument, not an assumption that such cycles are impossible, is what controls every cycle vector.

**Lemma 4.** Every designated gadget anchor block \(B_x\) stays connected as an edge set in \(Q\#\rho\), and indeed every designated block of \(F_x\) remains connected as an edge set.

**Proof.** A nonzero binary cycle-space vector minimal under support inclusion is precisely the edge set of a simple cycle. This follows by decomposing any nonempty even edge set into simple cycles. Thus equality of cycle spaces in Lemma 3 preserves each such minimal vector, not just its parity degree. In any 2-connected block, its edges are in one equivalence class under the transitive closure of the relation “lie on a common simple cycle.” For completeness, the standard ear-decomposition characterization of finite 2-connected graphs gives this fact: start with a cycle, and add ears whose endpoints are already in the connected accumulated subgraph. Every new ear lies on a cycle consisting of that ear and a simple path between its endpoints in the accumulated subgraph, so all its edges join the same equivalence class. Remaining unused edges can be added as one-edge ears. Equivalently this is the classical identification of nontrivial connected components of the graphic matroid with the graph's 2-connected blocks. Each simple cycle of \(B_x\) is a minimal vector in \(Z_0\), hence also a simple cycle in \(Q\#\rho\). Chaining these cycles shows that all \(B_x\) edges are connected there. The same applies to every 2-connected block; a bridge block consists of a single edge. \(\square\)

**Lemma 5.** The only fracture \(\rho\) satisfying \(Q\#\rho\simeq kF\) is the original two-gadget splitting of the shared ports with no private vertex splits.

**Proof.** Fix \(x\) and consider the connected component of \(Q\#\rho\) containing the edge set of its anchor \(B_x\), which exists by Lemma 4. Every designated port of \(F_x\) belongs to \(B_x\) and is not a cut vertex of \(F_x\). Consequently **every** edge of \(F_x\) incident with any port is an edge of \(B_x\): a vertex shared by different blocks is a cut vertex, and in a connected graph of at least three vertices a non-cut vertex in a nontrivial block cannot have an additional bridge. Thus all routes from an edge of \(F_x\) to edges belonging to any other gadget must pass through incidence with an edge of \(B_x\), also in the fractured graph; splitting vertices never creates incidences between previously nonincident edges.

Suppose some edge of \(F_x\) is in a component not containing \(B_x\). By the preceding observation this component has no edge outside \(F_x\). Its edge count is strictly smaller than \(m\), because it omits all edges of \(B_x\). This is impossible: each component of \(Q\#\rho\simeq kF\) has exactly \(m\) edges. Therefore every edge of \(F_x\) lies in the component containing \(B_x\). There are \(m\) such edges, so no edge of any other gadget lies in that component. This proves that the components of the fractured graph are precisely the designated edge sets.

Each such component contains the split copies of all the original \(f\) gadget vertices incident to its edges (each original vertex has positive degree). Different original vertices of \(F_x\) remain distinct under any fracture. If the incidence edges of some original gadget vertex were split into two distinct nonempty local groups, its component would have at least \(f+1\) vertices, contradicting its being isomorphic to \(F\). Therefore every original gadget vertex has its full local incidence in one single partition block. At a private vertex this means no split at all. At a shared port, the two original gadget incidence blocks must be distinct, since otherwise their components meet. There are no other edges at the vertex. Hence every partition is exactly the prescribed one. Conversely that prescribed fracture yields \(kF\) by construction. \(\square\)

Consequently (1), with \(J=kF\), has exactly one term. Each partition of that unique fracture has one block or two blocks. It follows that
\[
                 a_{kF}(\top)=(-1)^{|E(X)|},
                 \tag{4}
\]
which is odd. In particular the argument works for every fixed anchored \(F\), even when its automorphism group has even cardinality. For triangles it specializes to the construction and coefficient criterion already established in [GR, Lemma 21], but for general anchored blocks the equality of cycle spaces in Lemma 3 is the decisive additional step.

## 5. Hardness and padding into arbitrary pattern classes

By (2) and [GR, Theorem 12], colour-prescribed homomorphism parity for the assembly class is \(\oplus\mathrm W[1]\)-hard. By (4) and the reductions in §2, it reduces to parity subgraph counting for copies of \(kF\), where \(k\) is the number of base gadgets. The required parameter-size dependence is effective. In particular parity counting for the class of all disjoint unions of \(F\) is hard. We now explain why no assumption of hereditary closure or availability of every multiplicity in \(\mathcal H\) is necessary.

Let a query ask for \(\operatorname{Sub}(kF,G)\bmod2\) with \(k\ge1\). By recursive enumerability and the unbounded-\(F\)-multiplicity assumption, we can find effectively \(\widehat H\in\mathcal H\) with at least \(k\) connected components isomorphic to \(F\). The search time and \(|V(\widehat H)|\) are bounded by some computable function of \(k\): use a fixed enumeration and stop at its first qualifying graph. Denote by \(R\) the graph consisting of all connected components of \(\widehat H\) with at least one edge other than \(k\) chosen components isomorphic to \(F\), and let \(I\) count the isolated vertices of \(\widehat H\). Thus \(\widehat H=kF\sqcup R\sqcup I K_1\); \(R\) may include further components isomorphic to \(F\) as well as any other nontrivial connected graphs.

Take the disjoint union of \(G\), a single copy \(R_0\) of \(R\), and some additional isolated vertices. Consider only copies of \(\widehat H\) using **every** edge of \(R_0\). Such a copy contains each connected component of \(R_0\) exactly as a component of its nonisolated part: the host has no other edge incident to those components or to vertices outside their copies. Since \(\widehat H\) has exactly \(kF\sqcup R\) as its nonisolated part, the remaining nonisolated components are precisely \(kF\) in \(G\). This holds also when component types repeat, because subgraphs count actual vertex-and-edge sets, not choices of labels for identical components. Conversely every \(kF\)-subgraph in \(G\), combined with all \(R_0\) edges and the desired isolated vertices, gives a qualifying copy of \(\widehat H\).

Write \(M=|V(G)|\). If \(M<kf\), the original query is zero and can be answered directly. Otherwise choose the number \(b\) of additional isolated vertices so that
\[
 M-kf+b\equiv I\pmod{2^\ell},
 \qquad 0\le b<2^\ell,\qquad 2^\ell>I.
 \tag{5}
\]
One may take the least such exponent \(\ell\ge0\). If necessary add one further multiple \(2^\ell\) to ensure \(M-kf+b\ge I\); in fact the congruence in (5) and nonnegativity already ensure this. For any remaining \(kF\)-subgraph, there are exactly \(\binom{M-kf+b}{I}\) choices of isolated vertices of the selected subgraph, because **all** vertices of \(R_0\) are used by its forced edges. Some chosen vertices in \(G\) may have host edges to each other or to the selected nonisolated part; these edges are omitted in the subgraph and pose no restriction. Lucas's binary binomial identity implies that this binomial coefficient is odd: the low \(\ell\) bits equal those of \(I\), and \(I<2^\ell\) has no higher one-bits. For \(I=0\) the conclusion is the elementary identity \(\binom N0=1\).

Hence the number of copies of \(\widehat H\) using all the forced edges of \(R_0\) equals \(\operatorname{Sub}(kF,G)\) modulo two. Compute it by inclusion-exclusion over the edge subsets of \(R_0\): for each \(S\subseteq E(R_0)\), query \(\oplus\operatorname{Sub}(\widehat H,G\sqcup (V(R_0),S)\sqcup bK_1)\). The modulo-two sum cancels each copy missing any forced edge and retains those using all of them. All vertices are retained when deleting edges. There are at most \(2^{|E(R)|}\) queries to an allowed pattern \(\widehat H\); size increase and work are parameter-only apart from fixed polynomial host cost. This proves the FPT Turing reduction for every \(kF\) query, with no assumption on the other components of \(\widehat H\).

Combining with the assembly hardness yields Theorem 1; membership and the randomized-ETH FPT exclusion are the standard consequences quoted in §2.

For Corollary 2, deletion of at least one vertex is necessary in each anchored component (since it contains a nontrivial 2-connected block), and enough to delete all vertices of each such component. Because the component types form a fixed finite set, there is a uniform bound on the matching-split number exactly when the total number of such components is uniformly bounded. The same holds if the two-edge path is included. If matching-splittability fails, at least one fixed nontrivial type has unbounded multiplicity. Apply Theorem 1 when anchored; for \(P_2\) use the already proved parity hardness of all \(kP_2\) in [GR, Lemma 26], followed by the exact padding reduction above. If matching-splittable, the FPT algorithm of [CDH] (as invoked in [GR, Theorem 4]) applies. This completes the stated classification.

## 6. Limits and novelty

The source conjecture is a general-pattern statement and is not resolved here. In particular the proof does not assert that every connected graph of order at least three admits an anchor. For a graph whose blocks all have fewer than three globally non-cut vertices, gadget attachments at cut vertices can migrate across ports or split internally. Even for repeated tree components, the cycle-space argument alone has no leverage because the original cycle space is zero. Such cases require additional arguments and are left open except for previously proved results such as \(P_2\) packing and classes of connected trees.

The triangle construction, the parity-aware fracture expansion, and the complexity monotonicity theorem are directly due to Goldberg and Roth (building on the fractured graph machinery cited there). We claim neither their structural results nor the full CDH conjecture. Our extension is the cycle-space equality and exact rigidity for arbitrary fixed anchored block types, together with forcing/padding that handles unbounded arbitrary multiplicity and unrelated components in a recursively enumerable class.

Priority checks: actual source [GR] journal full text, §1.1 Conjecture 1, §3.1 Lemma 21 Eq. (3), §3.2 and §5 are directly verified. Current broad searches for matching-splittable parity counting, fixed-graph packing hardness, and 2-connected or fractured pattern classes returned these prior papers and no matching general anchored-block theorem. Raw WRS index (14,045 records) and AIRR index (5,021 records) were searched by exact source IDs (2107.00629, 2301.01696), journal DOI, authors and matching-splittable/fracture/parity-packing variants; no matching record appeared. Independent mathematical review confirmed the proof.

## References

[CDH] Radu Curticapean, Holger Dell, Thore Husfeldt, *Modular Counting of Subgraphs: Matchings, Matching-Splittable Graphs, and Paths*, ESA 2021, LIPIcs 204, article 34. https://doi.org/10.4230/LIPIcs.ESA.2021.34 ; https://arxiv.org/abs/2107.00629 .

[GR] Leslie Ann Goldberg, Marc Roth, *Parameterised and Fine-Grained Subgraph Counting, Modulo 2*, Algorithmica 86 (2024), 944–1005. https://doi.org/10.1007/s00453-023-01178-0 ; https://link.springer.com/article/10.1007/s00453-023-01178-0 ; https://arxiv.org/abs/2301.01696 . In particular Theorem 12, Lemmas 14–15, Lemma 21 and equation (3), and §5.
