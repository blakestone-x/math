# Hardness of parity counting for fixed path, star and pendant-chain block packings

Blake Stone — January 1, 2027

## Abstract

The matching-splittable conjecture of Curticapean, Dell and Husfeldt is known for hereditary graph classes and classes of connected trees. We prove its hard direction for any recursively enumerable class containing patterns with arbitrarily many components equal to any one fixed path of at least two edges, or any one fixed star of at least two edges, regardless of the remaining components. In particular parity counting arbitrary disjoint packings of each such fixed path or star is \(\oplus\mathrm W[1]\)-complete. We also cover every fixed connected graph with three eligible pendant chains, including every connected graph with at least three leaves and no degree-two vertices and every uniform subdivision of one. The key for paths of length \(L\ge3\) is a two-switch connector that forces the lengths of the three constituent arms at every vertex of an underlying cubic graph. This creates exactly one fracture with nonzero parity Möbius weight, including odd path lengths. Stars admit a simpler forced-degree subdivision construction. A degree-histogram and exact sum-of-squares argument establishes the more general pendant-chain criterion. The two-edge path is already covered by Goldberg–Roth's 2024 Lemma 26 and is credited. Together with the preceding anchored-block result, these constructions classify all recursively enumerable pattern classes whose components lie in a fixed finite collection of the covered types, isolated vertices, and single edges. The full conjecture remains open.

## 1. Scope

We use the same terminology and modular complexity tools as [GR] and our companion [S]. All graphs are finite, simple and undirected. \(P_L\) denotes the path with \(L\) edges and \(L+1\) vertices, and \(S_r=K_{1,r}\) denotes the star with \(r\) edges. Counting subgraphs means unlabelled copies as actual vertex-and-edge sets, not induced copies. \(\oplus\operatorname{Sub}(\mathcal H)\) is subgraph counting modulo two, with pattern \(H\in\mathcal H\) and arbitrary host, parameterized by pattern size.

**Theorem.** Fix \(L\ge2\) or \(r\ge2\). If a recursively enumerable pattern class \(\mathcal H\) contains graphs with arbitrarily many connected components isomorphic to \(P_L\) or \(S_r\), respectively, then \(\oplus\operatorname{Sub}(\mathcal H)\) is \(\oplus\mathrm W[1]\)-complete under FPT Turing reductions. In particular it is not FPT unless randomized ETH fails.

**Pendant-chain extension.** The same theorem holds when the repeated component type is any fixed connected graph \(F\) with at least three distinct leaf-to-branch chains having lengths \(\ell_1,\ell_2,\ell_3\) such that none of \(2\ell_1,2\ell_2,2\ell_3\) is the length of a branch-to-branch chain in \(F\). A branch vertex has degree at least three. A chain here has internal vertices of degree exactly two and endpoints of degree unequal to two; the two branch endpoints of a branch-to-branch chain may coincide if the chain makes a closed loop at one branch. The three leaf-to-branch chains are completely specified by their respective leaves, and are distinct. This includes every fixed connected graph with at least three leaves and no degree-two vertices, as well as every uniform subdivision of such a graph.

An immediate corollary is the matching-splittable dichotomy for arbitrary recursively enumerable classes whose connected components are drawn from a fixed finite set consisting of paths, stars, graphs satisfying the pendant-chain extension, graphs with an anchored block as in [S], isolated vertices, and single edges. The anchored block condition means a 2-connected block containing at least three vertices that are not cut vertices of the entire connected graph; every 2-connected graph of order at least three qualifies.

The positive direction uses the existing FPT algorithm of Curticapean–Dell–Husfeldt [CDH]. The hardness of \(kP_2=kS_2\) is [GR, Lemma 26], and does not require our new path connector. This is a statement about disconnected packing-type patterns, not the problem of counting a single long path or a single large star; the earlier connected-tree theorem [GR, Theorem 5] is a different result.

## 2. Fractured complexity monotonicity criterion

We need precisely the following established facts from [GR, Theorem 12, Lemmas 14–15 and Eq. (3)]. A fracture \(\rho\) of a simple graph \(Q\) partitions the incident edges of each vertex \(v\) into nonempty blocks \(\rho_v\). The graph \(Q\#\rho\) is obtained by splitting \(v\) into one vertex for each part with its corresponding incidences. Edges remain individually distinguished. For a nonisolated pattern \(J\) with \(|E(J)|=|E(Q)|\), the coefficient of the ordinary colour-prescribed homomorphism term from \(Q\) in the colour-prescribed fractured homomorphism expansion for edge-colourful copies of \(J\) is
\[
 a_J(\top)=\sum_{\rho:\ Q\#\rho\simeq J}
       \prod_{v\in V(Q)}(-1)^{|\rho_v|-1}(|\rho_v|-1)! . \tag{1}
\]
Here \(\top\) is the unsplit fracture. The identity results from Möbius inversion on the product of partition lattices, and is also proved directly in [S, §2]. In particular it counts prescribed partitions of distinguished incident edges, not labellings of identical components.

Modulo two, only fractures with at most two blocks at every vertex contribute to (1). Each such fracture contributes one modulo two. If the coefficient is odd, the complexity monotonicity result [GR, Lemma 14] gives an FPT Turing reduction from colour-prescribed homomorphism parity from \(Q\) to the edge-colourful copy count for \(J\); and [GR, Lemma 15] removes edge colours by inclusion-exclusion in \(2^{|E(J)|}\) ordinary parity subgraph counting queries. Colour-prescribed homomorphism parity for a recursively enumerable class of graphs of unbounded treewidth is \(\oplus\mathrm W[1]\)-hard [GR, Theorem 12]. These reductions do not divide by an automorphism-group order.

It therefore suffices to construct an effectively described unbounded-treewidth family of graphs \(Q\), together with a parameter-size \(k(Q)\), such that exactly one fracture with **at most two blocks per vertex** yields \(k(Q)F\) for the specified fixed connected target \(F\). Fractures with three or more parts may exist; (1) eliminates them automatically.

## 3. All path lengths \(L\ge3\): a two-switch connector

Fix \(L\ge3\). Use a recursively enumerable family of connected simple cubic graphs \(X\) of unbounded treewidth; the cubic bipartite expander family used in [GR, §3.1] is one option. Each original cubic vertex \(v\) will be called a root. Assign its three incident base edges bijectively the arm-length prescriptions
\[
                         L,\quad 1,\quad L-1. \tag{2}
\]
There is no need for these assignments to agree across the two endpoints of an edge.

For an original edge \(uv\), let \(a_{u,e}, a_{v,e}\in\{L,1,L-1\}\) be its endpoint prescriptions. Introduce two distinct new switch vertices \(A_e,B_e\). Replace the base edge by a simple path of three successive segments
\[
                u \longrightarrow A_e
                  \longrightarrow B_e
                  \longrightarrow v.
\]
The central segment \(A_eB_e\) has length \(3L\). The other two segments have lengths \(s_{u,e}\) and \(s_{v,e}\), respectively, where for \(w=u,v\) set
\[
 s_{w,e}=3L+[(a_{w,e}+L-1)\bmod L], \tag{3}
\]
using the least nonnegative residue. In particular \(3L\le s_{w,e}\le4L-1\). Finally append one private leaf and its incident edge to each switch. All segment internal vertices and all leaves are new and distinct. Denote the resulting graph by \(Q_L(X)\).

The graph is a subdivision of \(X\) with additional leaves, so \(X\) is a minor of \(Q_L(X)\) and the assembly class has unbounded treewidth. All non-leaf vertices are either degree-three roots/switches or degree-two segment interiors. Its size is \(O(L|V(X)|)\), linear for fixed \(L\). The segment lengths are chosen explicitly; the graph is simple. Its construction representation can be found in computable parameter-only time by enumerating base graphs with at most \(|V(Q)|\) vertices and finitely many assignments (2), testing graph isomorphism.

### 3.1 Arm and segment constraints

Consider any fracture \(\rho\) with at most two blocks per vertex such that every component of \(Q_L(X)\#\rho\) is a path of exactly \(L\) edges. A degree-three vertex must split into exactly one part of size one and one of size two, since the only allowed degrees in these paths are 1 and 2. A degree-two vertex either stays intact or splits into two singletons; a leaf cannot split.

For each long segment incident to a root or switch \(w\), call its arm length at \(w\) the number \(d\) of segment edges from \(w\) up to the first split internal vertex along that segment. Such an internal split occurs: the segment has length at least \(3L>L\), so a path component of length \(L\) cannot traverse the complete unsplit segment. Every arm has length in \(\{1,\ldots,L\}\) because it is an interval of one path component. When the incidence at \(w\) is a singleton, its path component terminates at the split copy of \(w\); the arm itself is the entire component, hence has length \(L\). When two incidences are paired at \(w\), the corresponding arms form one path component and their lengths sum to \(L\). For a pendant leaf edge at a switch, the arm consists of just that edge, with length one. These statements use only the fact that the other end of every long-segment arm is a split internal vertex, whose two copies are both degree one.

Consider one long segment of length \(s\ge3L\). Its two end arms of lengths \(d,d'\le L\) occupy strictly disjoint intervals; between them there are at least \(L\) remaining edges. These middle edges must be partitioned into successive path components of length \(L\), exactly as determined by moving from one arm's terminal split towards the other. Therefore necessarily
\[
                         d+d'\equiv s\pmod L. \tag{4}
\]
Conversely, for arm lengths \(1\le d,d'\le L\) obeying (4), the middle length \(s-d-d'\) is positive and a multiple of \(L\), and there is exactly one choice of internal splits: split at the outer-arm endpoints and at every next \(L\)-edge boundary in the middle, and nowhere else. Thus the complete interior fracture of the segment is uniquely determined by its two arm lengths.

### 3.2 The two switches pin both main arms

At a switch the pendant arm has length one. Since \(L\ge3\), this arm cannot be the singleton part of the switch, as a singleton arm must have length \(L\). Its incidence must be paired with one of the two main-segment incidences. That paired main arm has length \(L-1\), and the other main arm, a singleton, has length \(L\). There are two a priori possibilities for which main arm is paired with the pendant.

The central segment \(A_eB_e\) has length \(3L\). By (4), its two arms, each chosen from \(\{L-1,L\}\), must sum to zero modulo \(L\). Their possible sums are \(2L-2,2L-1,2L\). When \(L\ge3\), only \(2L\) is divisible by \(L\). Hence both inner arms are forced to have length \(L\). They are both singleton parts at their switch, and each outer arm has length \(L-1\), paired with its pendant leaf. This explicitly resolves the two switch possibilities at each end without a choice of signs or orientations. The same calculation fails for \(L=2\), because \(2L-2\) is then another multiple of \(L\); that case is the earlier [GR, Lemma 26].

For the outer segment at root \(w\), the switch arm is now pinned to \(L-1\). Equation (3) and congruence (4) force the root arm length \(d\) to satisfy
\[
                      d\equiv a_{w,e}\pmod L.
\]
Since both \(d\) and \(a_{w,e}\) belong to \(\{1,\ldots,L\}\), this forces \(d=a_{w,e}\) (residue zero means length \(L\)). Thus every prescribed root arm is forced in every valid contributing fracture. At each root the lengths are exactly \(L,1,L-1\); since \(L>1\), exactly one has length \(L\). No pair involving that arm can sum to \(L\) with another positive arm. The singleton part must therefore be that incidence, and the other two incidences form one pair whose lengths sum to \(L\). This is one partition of the three distinct incidences, even when the prescribed lengths coincide in the special prior case \(L=2\), which we do not use in this construction.

Every root and switch partition is now uniquely determined, and all long-segment interiors are uniquely determined by (4). Leaves have only their single incidence. Conversely make exactly these partitions and internal splits: every root/switch singleton is one \(L\)-edge path, every pair is one \(L\)-edge path (a pendant switch pairing has lengths \(1,L-1\)), and every middle segment interval is one \(L\)-edge path. Distinct components do not share a fractured vertex, because cuts and root/switch parts have become different vertices. No cycle component remains, since every long segment has cuts separating the branching vertices. Every edge belongs to one of these paths, as the segments, pendant edges and local arm pieces exhaust the graph. This constructs the unique contributing fracture and in particular proves that the total number of edges of \(Q_L(X)\) is a multiple of \(L\). Set
\[
                           k(Q)=|E(Q)|/L .
\]
The resulting graph is exactly \(k(Q)P_L\), with no isolated vertices. Applying (1) gives \(a_{kP_L}(\top)=1\bmod2\).

This argument is uniform in every fixed \(L\ge3\), and in particular does not distinguish odd and even path lengths. Its essential arithmetic feature is the two-switch central congruence, which selects a unique pair rather than summing an even family of possible circuit phases.

## 4. Fixed stars with \(r\ge3\)

For completeness the fixed stars admit an elementary distinct degree-forcing construction. Fix \(r\ge3\). Take a recursively enumerable family of connected simple \(r\)-regular graphs \(X\) of unbounded treewidth. Such a family can be obtained from any infinite cubic expander family by taking the Cartesian product with \(K_{r-2}\): each vertex has degree \(3+(r-3)=r\), with the original graph as a subgraph on a fixed complete-graph coordinate, and \(r=3\) simply uses \(K_1\). The product is simple and connected.

Subdivide every edge once to obtain \(Q_r(X)\). It retains unbounded treewidth since \(X\) is a minor. Its base vertices have degree \(r\); the new subdivision vertices have degree 2. Consider a fracture \(\rho\) with at most two blocks per vertex for which every component is isomorphic to \(S_r\). Its only possible positive vertex degrees are 1 and \(r\).

Every degree-\(r\) base vertex must remain unsplit: if it split into two nonempty parts, their sizes would be positive elements of \(\{1,r\}\) summing to \(r\), impossible for \(r\ge3\). Every degree-two subdivision vertex must split into two singleton parts, because degree 2 is neither 1 nor \(r\). These forced partitions indeed leave one \(S_r\) rooted at each base vertex, with all its formerly shared subdivision neighbors split apart. Thus the unique contributing fracture gives \(k(Q)S_r\), where \(k(Q)=|V(X)|=|E(Q)|/r\), and (1) is odd. For \(r=2\) the two-edge path case is already proved in [GR, Lemma 26].

## 5. Pendant-chain extension

Fix a connected graph \(F\) with a branch and three eligible leaf-to-branch chains as in §1. Since \(F\) is connected and has a branch, every maximal chain whose interior has degree two ends at a branch or leaf. The chains have disjoint edge sets and interiors, may share branch endpoints, and cover all edges. There is no branchless cycle component or chain joining two leaves without a branch, since \(F\) is connected and has a branch. These assertions follow by starting from an incidence at a branch or leaf and following successive degree-two vertices until reaching another non-degree-two vertex. A return to the same original branch is allowed, and contributes one branch-to-branch chain. Let \(D_F\) be the finite set of lengths of the branch-to-branch chains. By hypothesis \(2\ell_i\notin D_F\) for each selected pendant length \(\ell_i\).

Take the connected cubic bipartite expander family of [GR, §3.1] with unbounded treewidth. Every such cubic bipartite graph \(X\) has a proper 3-edge-colouring, obtained by iterating Hall's perfect matching theorem in regular bipartite graphs. Take a designated copy \(F_x\) for each base vertex \(x\), label the three chosen leaves by \(1,2,3\), and identify the two leaves with label \(i\) in \(F_x,F_y\) for each base edge \(xy\) of colour \(i\). No other identifications are made. These identifications join the chosen pendant-chain pairs into shared branch-to-branch segments of length \(2\ell_i\) having their shared leaf as the midpoint. All private original branch-to-branch chains and unshared pendant chains keep their original lengths. The graph \(Q\) is simple, edge sets of copies remain disjoint, and different copies meet only at a unique leaf when adjacent. As in [S, §3], any tree decomposition of \(Q\) gives one of \(X\) by replacing each bag by the labels of gadgets meeting it, with at most twice the bag size. Indeed each vertex belongs to at most two gadgets and the bag sets for each gadget form a connected subtree because the gadget is connected. Therefore \(\operatorname{tw}(X)+1\le 2(\operatorname{tw}(Q)+1)\). The assembly is effective with parameter-only representation search, just as in §3.

Let \(k=|V(X)|\). Consider any fracture \(\rho\) for which \(Q\#\rho\simeq kF\). First we show that **every branch vertex of \(Q\) remains unsplit**, without any two-block restriction. The original branch vertices are private (only leaves were merged), and the entire degree histogram for degrees at least three in \(Q\) is precisely \(k\) times that of \(F\). A fracture cannot increase any original vertex degree, and each split of a vertex into several nonempty pieces produces pieces of strictly smaller degrees. Descend from the maximum degree to degree three: at the largest degree, the required number of such vertices in \(kF\) is exactly the number originally present, so none can split. Given persistence at all larger degrees, no larger degree can furnish a new vertex of the present degree, and no smaller degree can increase to it. The same exact count then forces all vertices of the present degree to stay unsplit. This proves the assertion by induction.

Every chain in \(Q\) consequently begins and ends at unsplit branches or fixed leaves, and its only possible cuts occur when a degree-two vertex is split into two singleton parts. If a branch-to-branch chain is cut, its original branch-to-branch connexion is lost, and the pieces containing its branch endpoints terminate at new degree-one vertices. If the chain was a loop at one branch, the same conclusion holds: a cut creates two distinct leaf arms at that branch. If a branch-to-branch chain is cut twice or more, the interval between consecutive cuts is a component consisting entirely of a path, with no branch. This cannot occur because every component of \(Q\#\rho\simeq kF\) contains a branch.

A shared segment of length \(2\ell_i\) cannot remain uncut: it would produce a branch-to-branch chain of length \(2\ell_i\) between two different unsplit branches, with degree-two internal vertices, but this length is absent from \(D_F\) and hence from every component of the fractured graph. Thus each shared segment is cut exactly once. There are no other new branch links: cuts introduce leaves and cannot create incidences; the only chain connections not private to the original copies could have arisen by leaving these shared segments uncut. The total number of branch-to-branch chains of the resulting \(kF\) equals \(k\) times the original number in \(F\), precisely the number of private original branch chains already present in \(Q\). Since none of the shared segments survives uncut, this exact count forces every private original branch-to-branch chain to survive uncut also. This argument counts chains by edge intervals with their endpoints, so multiple chains or loops between the same branches pose no difficulty. Every unshared pendant chain must stay uncut, since a cut there would detach a terminal interval ending at the original leaf and containing no branch, again impossible.

It remains to identify the position of the single cut on each shared segment. For a segment of length \(2\ell_i\), its two pendant arms in the fractured graph have positive integral lengths \(d,d'\) with \(d+d'=2\ell_i\). The multiset of all pendant-chain lengths of the fractured graph is exactly the multiset for \(kF\). The private unshared pendant chains retain their original lengths and can be subtracted from this multiset identity. The remaining lengths are exactly the two arms on every shared segment, and their squared sum equals the original squared sum of the designated pendant-chain pairs:
\[
        \sum_{\text{shared }e}(d_e^2+(d'_e)^2)
         =\sum_{\text{shared }e}2\ell_{i(e)}^2 . \tag{5}
\]
But for each segment,
\[
 d_e^2+(d'_e)^2-2\ell_{i(e)}^2
       =2(d_e-\ell_{i(e)})^2\ge0 .
\]
Equality of the total in (5) forces equality in every segment. The cut is therefore exactly at its shared-leaf midpoint, where the original two copies were joined. We have shown that every original private incidence remains unsplit and every shared vertex is split into its original two parts. Conversely these partitions give exactly the disjoint union \(kF\). This is a unique fracture, with all partitions of size one or two, so (1) is odd.

For a connected graph without degree-two vertices and with at least three leaves, all pendant-chain lengths are one and all branch-to-branch chains have length one, if any; so the criterion follows from \(2\ne1\). If every original edge is uniformly replaced by a path of fixed length \(s\ge1\), then all these chain lengths become \(s\), so \(2s\ne s\) proves the criterion for its uniform subdivision. The stars in §4 are a special case, but their simple degree-forcing construction works without explicitly gluing only three of their leaves.

## 6. FPT hardness and arbitrary multiplicity

By §2, the unbounded-treewidth path-connector, star-subdivision and pendant-chain families establish \(\oplus\mathrm W[1]\)-hardness for all \(kP_L\), \(kS_r\) and \(kF\) for the corresponding fixed types, respectively. The parameters \(k(Q)\) and sizes depend only on the source pattern, and the construction representation is effective in pattern size; the GR reductions consequently meet the required parameterized time and query-size bounds. The harder conclusion for arbitrary recursively enumerable pattern classes follows by the padding argument, included here to make the proof self-contained.

Fix a nontrivial connected graph \(F\) of one of the covered types and suppose the multiplicity of \(F\) in \(\mathcal H\) is unbounded. On an oracle query \(kF\) in a host \(G\), search a fixed enumeration of \(\mathcal H\) until a graph \(\widehat H\) with at least \(k\) connected components isomorphic to \(F\) appears. Its size and the search time are bounded by a computable function of \(k\). Write its disjoint-union decomposition as
\[
                  \widehat H=kF\sqcup R\sqcup I K_1 ,
\]
where \(R\) includes all remaining nonisolated components (including possible further copies of \(F\)) and \(I\ge0\) counts isolates. Put \(f=|V(F)|\). If \(|V(G)|<kf\), return zero. Otherwise form a disjoint-union host of \(G\), a copy \(R_0\) of \(R\), and \(b\) new isolated vertices, where \(b\) is chosen to satisfy
\[
          |V(G)|-kf+b \equiv I\pmod{2^\ell},
          \qquad 2^\ell>I,\quad 0\le b<2^\ell
\]
using the least admissible \(\ell\). The expression on the left is nonnegative and at least \(I\) by the congruence.

Among subgraphs of this host isomorphic to \(\widehat H\), force every edge of \(R_0\) to be used (by ordinary inclusion-exclusion over deleted edge subsets of \(R_0\), keeping their vertices). The forced nonisolated components consume exactly \(R\), since no outside host edges meet \(R_0\) and every edge of its components is forced. The remaining nonisolated components must be \(kF\) in \(G\). Every such subgraph extends in exactly \(\binom{|V(G)|-kf+b}{I}\) ways by choosing its isolated vertices from unused \(G\) vertices and new isolates. As subgraphs need not be induced, actual host edges on those unused vertices pose no issue. The binomial coefficient is odd by Lucas's binary identity, since its lower argument is below \(2^\ell\) and the lower \(\ell\) bits of the upper argument equal those of \(I\). Thus this forcing operation recovers precisely the required parity. It uses \(2^{|E(R)|}\) queries with pattern \(\widehat H\) and parameter-only host-size overhead. Repeated isomorphic components introduce no labels or multiplicities in this subgraph-set argument.

This yields the asserted hardness on any such \(\mathcal H\). Parity subgraph counting belongs to \(\oplus\mathrm W[1]\) for arbitrary patterns by [CDH] and [GR, §2.3], and randomized ETH rules out an FPT algorithm for its hard problems ([GR, §2.3]). The dichotomy corollary follows as in [S]: with finitely many eligible nontrivial connected types, unbounded matching-split number is equivalent to unbounded multiplicity of at least one of them. Indeed every connected component of order at least three requires at least one deletion to become a matching, and deleting all its vertices is an upper bound; the maximum size of the finitely many types is a fixed constant. A fixed eligible type with unbounded multiplicity gives hardness by the theorem or [S]. In the matching-splittable case the existing [CDH] FPT algorithm applies.

## 7. Scope and attribution

The open conjecture is that matching-splittability characterizes FPT parity subgraph counting on arbitrary pattern classes, stated explicitly in [GR, Conjecture 1 and §5] and originating [CDH]. The hard direction has already been proved for all hereditary classes and all recursively enumerable classes of single connected trees by [GR]. Those results, and the two-edge path packing hardness from [GR, Lemma 26], are prior. Neither the fracture expansion nor complexity monotonicity is new here. The contribution is the unique contributing fracture for each of the other fixed path lengths and fixed stars via the explicit bounded-degree constructions above and the broader pendant-chain family via degree histograms and exact length rigidity, and its application to repeated components. The result does not address every finite collection of connected types (arbitrary trees not satisfying a covered structural condition are not covered merely by being trees), and does not claim the full conjecture.

Primary current searches for matching-splittable parity counting, parity fixed path packing (including length-three and arbitrary-length variants), and parity fixed star packing yield the cited general prior studies and unrelated packing decisions. The raw source-author and exact-title/ID gates of [S] also find no matching WRS/AIRR or own source-title result. Independent mathematical and source-specific checks confirm the stated scope.

## References

[CDH] Radu Curticapean, Holger Dell, Thore Husfeldt, *Modular Counting of Subgraphs: Matchings, Matching-Splittable Graphs, and Paths*, ESA 2021, LIPIcs 204, article 34. https://doi.org/10.4230/LIPIcs.ESA.2021.34 ; https://arxiv.org/abs/2107.00629 .

[GR] Leslie Ann Goldberg, Marc Roth, *Parameterised and Fine-Grained Subgraph Counting, Modulo 2*, Algorithmica 86 (2024), 944–1005. https://doi.org/10.1007/s00453-023-01178-0 ; https://link.springer.com/article/10.1007/s00453-023-01178-0 ; https://arxiv.org/abs/2301.01696 . Theorem 12, Lemmas 14–15, Eq. (3), Lemma 26 and §5 directly relevant.

[S] Blake Stone, *Parity subgraph counting with repeated 2-connected-block components*, January 1, 2027, companion manuscript. In particular cycle-space rigidity (§4) and arbitrary multiplicity padding (§5). https://github.com/blakestone-x/math/blob/571639ea7811c65ed6b7530fca5fe01cacca4a61/Theoretical-Computer-Science/CurticapeanDellHusfeldt-GoldbergRoth-ParitySubgraphs-RepeatedAnchoredBlockComponents-20270101/paper.md
