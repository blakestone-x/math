# Exact polynomial algorithms for cycle-convex exchange and Carathéodory numbers on all chordal graphs

Internally audited theorem, 28 December 2026; two independent cold mathematical/source reviews and director reconstruction passed. Not an externally established resolution. Source Nair, Anand and Nascimento, *Computing the Exchange Number in Graphs with respect to Cycle Convexity*, arXiv:2604.20787v1 (22 April 2026), https://arxiv.org/html/2604.20787v1, §6 concluding remarks, lines 492–494; explicitly proposes investigating complexity on **all chordal graphs** after their exact formulas for blocks in a single chain. Source §2 lines 56–61 gives connected simple graph convention and exact exchange/Carathéodory definitions. The unversioned arXiv abstract currently lists v1 only. This result answers the full chordal computational-complexity question with a polynomial-time exact algorithm, not merely another block arrangement.

## 1. Theorems

Let G be a finite simple chordal graph on n vertices and m edges. Both its cycle-convex exchange number and cycle-convex Carathéodory number, and corresponding extremal witnesses, can be computed in O(n²(n+m)) elementary arithmetic operations on O(log n)-bit integers (or O(n(n+m)) for Carathéodory alone). This includes disconnected graphs and all cut-vertex configurations. For n=0 use both numbers 0; for n=1 both 1.

More generally these algorithms work on any graph each of whose blocks is either chordal or an induced cycle. Blocks of order two are permitted. More generally still, an exact polynomial algorithm results whenever, for each block B and root r in V(B), the inclusion-minimal subsets U of V(B)\{r} generating r in the cycle hull inside B can all be listed in polynomial total time (in the input graph size). This final criterion is a conditional algorithm theorem, not a claim that arbitrary blocks have a polynomial list.

For chordal graphs these numbers are also the triangle-convex exchange and Carathéodory numbers. Thus the theorem simultaneously extends the exact block-graph and two-connected cases of the triangle-convex literature.

## 2. Local block triggers

Write h(X) for the closure obtained by repeatedly adding a vertex which is the only missing vertex of some simple cycle. This is exactly the cycle-convex hull. The analogous triangle closure restricts to 3-cycles.

For a chordal G, every cycle addition can be performed immediately by a triangle addition: if r lies on a cycle whose other vertices are present, there are two distinct neighbors of r in the same connected component of the induced graph on present vertices. Choose a shortest path between two distinct such neighbors, minimizing over all pairs in that component. It is induced, and no internal vertex is a neighbor of r, since that would give a strictly shorter path between two such neighbors. If path length were at least 2, adjoining r produces a chordless cycle of length at least 4, contradiction. Thus the path is one edge, yielding a triangle with r. The hulls coincide.

A 2-connected chordal block B of order >=3 has the edge-hull property: every adjacent pair generates V(B). Indeed, every edge belongs to a maximal clique, filled by any two adjacent present vertices. A clique tree of the connected chordal graph has the running-intersection property. Every separator between adjacent distinct maximal cliques has size at least two, as a separator of size one would disconnect B upon deleting its unique vertex (each of the two sides has a vertex outside the separator, since cliques maximal). Propagate filled cliques along this tree. This property is already explicit in Kumar–Sankarnarayanan, arXiv:2609.34441v1 Appendix 0.C Lemma 0.C.1, lines 576–586. The above argument reproduces the elementary reason, not a novelty claim.

Fix a vertex r of a block B. A *trigger* for (B,r) is an inclusion-minimal subset U of V(B) minus {r} with r in h_B(U), where h_B uses cycles in B only. For a chordal block of order >=3 the triggers are exactly the endpoint pairs {x,y} of edges of B not incident to r. One direction is edge-hull; conversely an independent set in B cannot trigger any triangle and hence has trivial closure. For B=K2 there are no triggers (no cycles). For a simple cycle C_l the unique trigger is V(B) minus {r}, since the only cycle of B is itself. These lists take time O(|V(B)|+|E(B)|) per root. A singleton never generates a different vertex in any graph's cycle convexity.

## 3. Exact tree formula with no circular activation

Take one connected component and make its incidence tree of all vertices and blocks (including every bridge as a K2 block). Vertices which are not cut vertices are leaves. This is a tree by classical block-cut decomposition; a singleton component is one vertex. Root at an arbitrary target vertex q.

For a vertex node v let D_v be the set of original vertices below v, including v, and let F_v(X)=1 if v can be generated from X intersect D_v in the induced descendant graph. For a block node B, its parent is a vertex r, the child vertices x range over V(B) minus {r}. Their descendant sets D_x are disjoint, and D_B is their disjoint union, omitting r. Define F_B(X)=1 if r can be generated in the descendant graph consisting of B and the descendants of its child vertices, starting only at X intersect D_B. These are monotone Boolean functions of the indicated seed variables. Define F_v and F_B recursively by

 F_v(X) = [v in X] OR (OR over child blocks B of F_B(X));
 F_B(X) = OR over triggers U for (B,r) of AND over x in U of F_x(X).

An empty OR is false. There are no empty triggers because the empty hull is empty.

Proof of the first identity: if v not initially present and is first generated via a cycle, that cycle lies in one child block (all simple cycles lie in a block). Prior to v being generated, the descendants of different child blocks cannot exchange any new vertex: their induced subgraphs intersect only in v, and a cycle cannot cross this separator. Thus that child block subtree alone generates v. The reverse direction follows by monotonicity.

Proof of the second identity: consider a first-generation history which stops when r first appears, sequentially adding one vertex using a cycle. If a block vertex x≠r is initially present or is first generated via its external descendant graph, it belongs to h_desc(X∩D_x): no previous generation in B can have entered that descendant graph through x before x itself was present, because x is the single attachment and every generating cycle is in one block. Formally any earlier generation of a strict descendant uses only descendant cycles; if those cycles contain x, they would require x already present, which has not yet occurred. Hence all such x were obtainable from their own descendant seeds even if the other subtrees are deleted. Let A={x:F_x(X)=1}. All B vertices first produced externally are in A; all others before/at r are produced by cycles entirely within B, and their first-production sequence is allowed starting at A. Consequently r∈h_B(A), equivalent by finiteness to A containing a trigger. Conversely, first generate the members of a trigger U using their respective independent descendant subgraphs, then generate r inside B. This does not use seed r or any ancestor. The recurrences are exact; in particular they are not an assumption that information can never flow back down the tree after a block activates. Downward flow can take place, but cannot create the first appearance of the attachment vertex.

At the root, F_q(X)=[q∈h_G(X)]. If G disconnected only the component containing q matters, and extra roots are handled separately.

## 4. Unrestricted minimal witnesses

A set T of seed vertices is minimal for a node F if F(T)=1 and F(T\{a})=0 for each a in T. This is inclusion-minimal by monotonicity. Its members must lie in the node's domain; an outside seed is irrelevant. Every nonempty monotone witness contains at least one seed.

Let C_v,C_B be the maximum cardinality of such a set (−∞ if impossible). At a vertex node,
 C_v=max(1,max over child blocks B of C_B).
At a block with triggers U,
 C_B=max over U of sum_{x∈U} C_x.
Use empty maximum −∞; any sum with −∞ is −∞.

Proof: whenever F_v(T)=1 a single operand of its OR holds; use only that operand's seed set to generate v, so minimality forces all T to lie therein (or singleton {v}). At a block, pick one satisfied trigger U; all T must lie in the child domains indexed by U, and each restriction T∩D_x must be inclusion-minimal for F_x. Otherwise an irrelevant seed could be deleted while preserving this trigger. Conversely, disjoint union of minimal witnesses in exactly those children generates the block root; deleting any seed makes precisely one of these children unavailable and no originally unused child becomes available. The active-child set is now a proper subset of U, which cannot be a trigger or contain another trigger because U inclusion-minimal. Thus the resulting witness is minimal. Induction proves recurrence and reconstructs a witness by retaining maximizing choices. Global c_cc(G)=max_q C_q, exactly by source definition lines 60–61.

## 5. Pivot-resistant minimal witnesses (exchange)

Fix distinct original vertices p,q. Vertex p is the prospective pivot, q anti-pivot. For every node F consider sets T in its domain excluding p such that
 F(T)=1,
 F((T\{a})∪{p})=0 for every a∈T.
Here a pivot outside the node domain is ignored. These are the *resistant* witnesses. Monotonicity implies ordinary minimality. In particular T is nonempty. For q=p there is no such nonempty witness because every deleted-set hull still contains p; omit this case. Let R_v(p),R_B(p) denote the maximum cardinalities, using −∞ when no witness.

Vertex node v:
 - If v=p, set R_v(p)=−∞ (adding pivot immediately gives v).
 - Otherwise set R_v(p)=max(1,max over child blocks B of R_B(p)).
The singleton {v} is always resistant since p alone cannot generate v≠p. For the child option, ordinary minimality forces all T into one satisfied child block. If p alone is in another child block it cannot generate v, since a singleton cannot generate a distinct vertex; this also follows directly from the tree formula, since all triggers have size at least two. Thus resistance for the chosen operand is necessary and sufficient.

Block node B with parent r: for a trigger U, define an extra-pivot allowance test:
 - if p is not an immediate child vertex z outside U, allow U;
 - if p=z∈V(B)\({r}∪U), allow U iff for every x∈U, r∉h_B((U\{x})∪{z}).
Equivalently none of these latter sets contains a trigger. In chordal blocks, U={x,y} is an edge, so this means z adjacent to neither x nor y. For cycle blocks there is no unused immediate child. The recurrence is
 R_B(p)=max over allowed triggers U of sum_{x∈U} R_x(p).

Proof of necessity: resistant T is ordinary minimal; pick a satisfied trigger U. All T must lie in U child domains and the restrictions are ordinary minimal witnesses. Fix x∈U. If deleting a∈T∩D_x and adding p can still give F_x=1, then all other children of U stay active, hence F_B remains true, contradiction. Each restriction is therefore resistant. If p is unused immediate child z, it makes z available by being a seed. For each x choose any a in its nonempty witness; all other members of U remain available, so the allowance test is necessary.

Proof of sufficiency: take maximizing resistant witnesses in all children indexed by U, union them. They are disjoint and exclude p; they make U available. Deleting any seed from the x side and adding p leaves x unavailable by local resistance, and other chosen children remain available. Any outside child z has no original seed and at most the singleton p; its root is available **only if p=z**. This follows from no singleton closure growth, even when p is a deeper vertex of that child's subtree. Thus the active-child set is exactly U\{x}, or (U\{x})∪{p} if p is unused immediate child. In the former case U minimal, in the latter the allowance rule, prevents any trigger. Therefore F_B fails after each such deletion. This establishes the recurrence.

No assumption about p being outside all chosen descendant subtrees is made. If p is deep inside a selected child, its ability to repair the child's own witness is handled recursively by R_x(p). If p equals a selected child vertex its R_x is −∞, correctly ruling it out. If p is a strict ancestor or in another component, it is ignored. At a vertex parent r=p, the vertex-node rule handles direct availability; block functions themselves exclude r from their domains.

Finally, for n≥2,
 e_cc(G)=max(1, 1+max_{q≠p} R_q(p)).
Indeed every exchange-independent S with ≥2 vertices admits pivot p and anti-pivot q as in source §2. Writing T=S\{p}, the exact required conditions are precisely the resistant-witness definitions at root F_q. Necessarily q≠p. Conversely such a T gives exchange-independent T∪{p}. A singleton witnesses value 1; q seed singleton with distinct p yields value ≥2. If p outside q component, resistance reduces to ordinary minimality, included in formula.

## 6. Implementation, complexity, extensions

Compute blocks via depth-first articulation decomposition. For any root q orient the incidence tree. The total number of its vertices plus blocks and incidences is O(n+m), and the total block edges is m; blocks partition edges. One pass in reverse traversal computes C. For fixed p,q a second pass computes R by scanning edges x,y with endpoints distinct from the parent r in each chordal block and testing the unused-pivot adjacency rule (an adjacency matrix provides O(1) tests, O(n²) initialization, or equivalent adjacency hashing/marking). The lists of vertices in blocks and their edges can be retained from decomposition; cycle block recognition scans degrees. For cycle blocks sum all child scores in linear time. A vertex or bridge's empty options use −∞. Consequently each pass is O(n+m); n passes C, n(n−1) passes R. Witness reconstruction retains maximizing children and triggers and outputs seed vertices together with (p,q). Return exact optimization and threshold answer, no decision oracle. The O(n²) pair enumeration can be shared across components but is already polynomial.

For a graph with general block triggers supplied as a list, the same proof holds without chordal assumptions. The allowance test uses ordinary polynomial-time cycle hull inside B (iteratively check whether two neighbors of a missing vertex lie in the same connected component of present induced subgraph), or scan the trigger list. Total list size polynomial implies exact polynomial computation. For fixed b this includes arbitrary blocks with at most b vertices by local subset enumeration, mixed freely with chordal and unbounded cycle blocks. For all chordal graphs triangle hull equals cycle hull by §2, so the result applies to both convexities. No claim for all graph classes, arbitrary Cartesian products, or NP-hard general block families.

## 7. Source and priority

Primary Nair–Anand–Nascimento https://arxiv.org/abs/2604.20787 and https://arxiv.org/html/2604.20787v1 (single v1). §6 gives explicit all-chordal computational-complexity open direction; separate Cartesian-product upper bounds left untouched. §2 source connected graph; we state stronger disconnected extension. §4 previous chain-of-blocks formulas credited. Lemma 4 source says pivot-deleted hull connected; our proof does not require that lemma or rely on its potentially stronger phrasing about seed set connectivity.

Direct later adjacent Kumar–Sankarnarayanan *Tight bounds on the Carathéodory and exchange numbers in triangle-convexity*, arXiv:2609.34441v1, https://arxiv.org/html/2609.34441v1 (28 Sep 2026), establishes corrections and exact formulas for **block graphs** (all cliques joined at cut vertices), k-trees and 2-connected chordal local characterization (Appendix 0.C Lemma 0.C.1). Their proof trees are relevant prior; the present contribution is one uniform trigger-tree and resistant DP for arbitrary chordal blocks, arbitrary incidence trees, and mixed block-trigger families. Do not claim first block-graph formula, first edge-hull property, or first proof-tree method. Araujo et al., *On the hull number on cycle convexity of graphs* IPL 183 (2024) 106420, DOI 10.1016/j.ipl.2023.106420, treats hull number, distinct from exchange and Carathéodory. 2025 *Some complexity results on cycle-convex partitions*, DOI 10.1016/j.procs.2025.10.320, treats convex partitioning, again distinct.

Current GitHub blakestone-x/math connector exact source ID 2604.20787 and author query Nair Anand Nascimento zero matches. Direct WRS public research archive (13,646 papers, 13,839 versions, Dec 28) exact ID 2604.20787 zero; alias "cycle convexity" 22 matches, all other topics including WRS-P009494 two-jump circulants and WRS-P001308 distance-critical graph geodesic convexity; no chordal exchange title. Direct Luminary catalogue query cycle convexity one item LO-2026-0268v2 Schubr distance-critical graph, distinct. Web searches source ID and chordal exchange complexity, APW/Hexagon/Diderot/Left-to-Solve indexed and broad author terms, no direct matching later proof; these non-WRS/Luminary specialty archives have not been exhaustively interactively searched here. Priority provisional, request independent direct registry/source check. Source companion Carathéodory paper arXiv:2604.20097 is related; §6 of that separate paper also explicitly asks for broader chordal results, independently checked. This is one research program addressing both directions, not separate solve-count inflation.

Proof is self-contained apart from standard graph-theory chordal clique-tree and block-tree facts. Exhaustive small-graph checker optional and not a proof dependency. Two independent cold mathematical/source reviews and director reconstruction passed. Author separately checked all 1,099 labeled simple graphs through n=5 and 1,058 masks through n=6; DP agreed with brute force on the tested mixed chordal/cycle-block family. This is an author sanity check, not an independent computational audit. No Lean claim.

## Lean exact finite trigger gate

[TriggerWitness](TriggerWitness-Lean/README.md) checks ordinary/resistant witness decomposition, exact Option score and reconstruction with cardinality. Independently replayed 42 declarations, 84 standard-only reports. Chordal graph reduction and graph runtime remain prose.

## Sharp P4-tidy bounds and explicit few-P4 algorithm

[Sharp P4-tidy characterization](P4-Tidy.md) answers the explicit Carathéodory bound question: c≤4, e≤5, exact C5 component criterion. [Direct few-P4 algorithm](Few-P4-FPT.md) proves 2^q n^{O(1)} on the promised (q,q−4) class; generic FPT follows from prior clique-width/MSO machinery. Both passed two cold mathematical reviews. No general unrestricted graph classification or sharp q bound.
