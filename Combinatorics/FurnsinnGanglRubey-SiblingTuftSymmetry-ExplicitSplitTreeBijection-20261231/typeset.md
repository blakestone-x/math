# Explicit reduction-preserving sibling–tuft involution on connected unlabeled graphs

## Abstract and source

Fürnsinn, Gangl and Rubey proved joint symmetry of the largest true-twin class minus one and the largest number of leaves at a common neighbor in connected unlabeled graphs, including conditional on their iterated leaf/twin reduction. They left an explicit exchanging involution open. This is also qtBench Problem 26, for which the October 2026 frontier-model proposal was assessed as rank matching rather than a mathematical construction. We give an all-size structural involution, not using graph-fiber enumeration or the known symmetry to choose a map. The construction uses canonical rooted clique–star split trees, two explicit local multiset bijections, inductive bijective subtraction, and tree dissymmetry on an intrinsic subtree of admissible roots.

For finite simple connected graphs up to isomorphism, write
$$s(G)=\max_v(|\{u:N[u]=N[v]\}|-1),\qquad
t(G)=\max_v |\{u\sim v:\deg u=1\}|.$$
Vertices with equal closed neighborhoods are siblings or true twins. The source's reduction of G other than K2 repeatedly removes all leaves then contracts each maximal sibling class to one vertex, until no rule applies. Set red(K2)=K2 under the benchmark's explicit convention. The statistics of K1 are (0,0) and of K2 are (1,1).

**Theorem.** There is an explicit involution I of the unlabeled simple connected graphs satisfying
$$|I(G)|=|G|,\quad \mathrm{red}(I(G))\cong\mathrm{red}(G),\quad s(I(G))=t(G),\quad t(I(G))=s(G).$$
All choices are structural and invertible; no enumeration or relative ranking of graph fibers occurs. We do not assert a polynomial runtime bound on cancellation paths.

The exact primary source is F. Fürnsinn, M. Gangl and M. Rubey, *Unexpectedly, a symmetry on unlabeled graphs*, Electronic Journal of Combinatorics 33(4) (2026), P4.32, https://www.combinatorics.org/ojs/index.php/eljc/article/view/v33i4p32, arXiv:2505.03665v2 (17 October 2026), https://arxiv.org/pdf/2505.03665v2. Theorems 1 and 3 establish the joint symmetry and its reduction-fiber refinement by enumerative species. Section 10, pp.23–24, explicitly seeks the reduction-equivariant exchanging involution, discussing the failure of simply swapping sibling/tuft tags. We do not claim the optional additional requirement of preserving valid naive tag swaps.

The same task is qtBench Problem 26, E. Cainelli, L. Luccioli, A. Iraci and G. Paolini, *AI Discovery in Combinatorics: From Problems to Solutions and Back to Bigger Problems*, arXiv:2610.16555v1, Appendix B Table 2, and its primary benchmark statement https://github.com/SwagCai/qtBench/blob/main/problems/exchanging_bijection/graph_sibling_tuft_exchange/problem.md. The prior proposal is assessed there as not mathematically meaningful under its no-rank-matching criterion. Our mathematical map does not rely on its finite target tables and satisfies the all-size exchange requirement. We make no claim that an implementation has passed the separate benchmark resource limits.

## 2. Explicit bijective subtraction

We recall a constructive principle. All classes below are sets of isomorphism types graded by nonnegative integer size, finite in each size. A product retains its factor structure and the size is additive. Suppose explicit bijections with known inverses
$$ f:A\sqcup B\to C\sqcup D,\qquad g:B\to D $$
preserve size. Starting at a∈A, apply f; stop if its value lies in C, else return through g^{-1} from D to B and apply f again. This path terminates at C: restrict to the finite given size. If a vertex repeated, injectivity of f and g would force a cycle containing the initial vertex in A, impossible because returns through g^{-1} land in B. The inverse starts in C, follows f^{-1} and then g when necessary, stopping in A. This proves an explicit bijection A↔C. We will specify both f and g in every application. Thus cancellation is not deduced from equal cardinalities and does not require enumerating a class. This is the elementary bijective subtraction (Garsia–Milne involution principle) construction.

For positive-size object types A, write M(A) for their finite unordered multisets including empty; M_+(A) for nonempty; M_j(A) for cardinality j; and D_2(A) for unordered pairs of distinct objects. A bijection induces a pointwise multiset bijection. The identities
$$M(A\sqcup B)\simeq M(A)\times M(B),\qquad
A\times A\simeq M_2(A)\sqcup D_2(A)$$
are actual bijections. In the latter, identical pairs go to the repeated pair of M_2, distinct pairs go to M_2 or D_2 according to whether their ordered entries are increasing or decreasing in any fixed injective encoding of object types; the inverse restores the indicated order. For trees a recursively sorted parenthesis encoding suffices. This is not ranking statistic fibers. Write 1 for the empty object and X for a sole atom of size one. A dummy type of weight d is just one object contributing size d; its multiset is parametrized by an integer repetition count.

## 3. Canonical pruning and attachment decomposition

### 3.1 Pruning

The source, after Theorem 25, notes that single leaf removals and single sibling removals in any order give the same reduction. Here is a direct argument, including the convention needed below. Allow deletion of a leaf or either of two distinct true twins. When K2 occurs internally, either deletion produces K1. For an initially given K2 keep the problem's exceptional convention. These operations preserve connectedness and strictly reduce order.

They have a unique irreducible normal form up to isomorphism. Indeed local confluence follows as follows. Distinct leaves are nonadjacent unless G=K2 (then either deletion gives K1); otherwise both can be deleted in either order. Two sibling deletions from different classes commute as deleting other vertices preserves the closed-neighborhood equality. If in the same class, the two single-deletion results are isomorphic by transposing twins. In a connected graph of order at least three, a leaf cannot be a true twin and no true twin has a leaf neighbor (that neighbor would have to be adjacent to both twins). Thus a leaf deletion commutes with a sibling deletion. Termination plus local confluence proves uniqueness, by inducting on order and using the common next deletion for each local pair. For an initial G≠K2, this terminal graph is the source's reduction: execute the source's simultaneous leaf removals sequentially and contract sibling classes by single deletions; if leaf removal gives K2, the following sibling contraction gives K1.

The reverse operations are pendant addition to one existing vertex, and adding a new true twin of one existing vertex. Any graph reducing to a fixed irreducible H is obtained by these expansions from H. Conversely these expansions preserve that terminal reduction, by confluence and reversing the expansion sequence, apart from the initial K2 convention.

### 3.2 Nontrivial irreducible cores

Fix a connected irreducible H of order greater than one; its minimum degree is at least two and it has no distinct true twins. Define an attachment to be a connected graph B with a nonempty accessible vertex subset A, generated from one accessible vertex by the two expansions. A pendant addition creates a nonaccessible vertex; a twin addition copies its parent's accessible status. A core substitution replaces each v∈H by an attachment (B_v,A_v), keeps its internal edges, and joins all vertices of A_v to all vertices of A_w exactly when vw∈E(H). This is exactly expansion from H with each new vertex assigned to its parent's ancestral core vertex.

We prove the attachment decomposition is canonical and covers the entire reduction fiber, not just some graphs. In the source reduction of any G with final core H, map a removed leaf to its unique neighbor, a contracted sibling class to its quotient vertex, and compose these maps over the rounds. No intermediate graph is K2 in this nontrivial fiber, and simultaneously removed leaves are nonadjacent so their neighbors survive that round. This is a canonical map to H up to isomorphism. Reverse rounds by first expanding sibling classes into cliques of true twins and then reattaching the deleted leaves. Each new vertex inherits the final core vertex of its parent. Thus the preimages of the canonical map are exactly attachments with the stated cross edges.

Conversely start with arbitrary substituted attachments. An accessible vertex has at least two external neighbors, because every core vertex has at least two neighbors and each neighbor attachment has a nonempty accessible set. It is never a leaf; a nonaccessible vertex has no external neighbor. Twins from distinct attachments would be adjacent, hence accessible and belong to adjacent distinct core vertices. Some third core vertex distinguishes those adjacent vertices, as H is true-twin-free, and its nonempty accessible set distinguishes the alleged twins. Therefore no cross-attachment twin or leaf removal occurs. These properties persist after every individual pruning: a removed leaf is nonaccessible with its neighbor in its own attachment, a removed accessible twin leaves another accessible twin partner, and each attachment remains internally connected.

To see exactly how a substituted attachment prunes, adjoin a formal boundary vertex p adjacent to A and never prune p. If B has at least two vertices, every accessible vertex has an internal neighbor by connectedness and hence is not a leaf in this marked graph either. Inaccessible leaf status is identical here and in the full substitution. Twin equality among B vertices is equivalent to same internal closed neighborhoods and accessible status, hence is also identical. We only use twin partners in B. The local confluence proof of §3.1 holds with p protected: twin transpositions of B fix p, and every removable leaf has its neighbor in B. If B is a singleton it is left. The normal form of a marked attachment is one accessible vertex, by reversing its construction and confluence. As no cross-attachment deletion or merger can occur, the full canonical reduction must leave one vertex in each attachment; any other terminal form would have a locally available deletion. Therefore the original partition is recovered as the preimages of the canonical reduction map. An isomorphism of full graphs induces an isomorphism of cores and marked attachments, and conversely these data yield a graph isomorphism.

The statistics of the substituted graph are the maxima of the local statistics among its attachments. The local sibling statistic is computed from closed-neighborhood classes of B vertices in the marked graph (p is not counted). The local tuft statistic counts degree-one B vertices attached to the same B vertex. For a singleton attachment the formal leaf adjacent only to p is not counted as a tuft. These local quantities agree exactly with the global statistics by the preceding facts. We next give their canonical rooted-tree description.

## 4. Split trees and rooted attachment grammar

### 4.1 Classical tool

We use Cunningham's canonical split decomposition in graph-labeled-tree form, directly stated as Theorem 2.9 in E. Gioan and C. Paul, *Split decomposition and graph-labelled trees: Characterizations and fully dynamic algorithms for totally decomposable graphs*, Adv. Appl. Math. 49 (2012), 260–287, arXiv:0810.1823, https://arxiv.org/pdf/0810.1823. Their Figure 6 gives the exact insertion rules below. We use precisely this classical result.

The leaves of a graph-labeled tree represent graph vertices. Internal nodes have a label graph on the ports corresponding to incident edges. Leaves x,y are adjacent exactly when the two path ports at every internal node on their tree path are adjacent in that label graph. Here internal labels are cliques (all distinct ports adjacent) or stars (one center port adjacent to every other ray port, but no ray–ray adjacency), and all internal degrees are at least three. A reduced clique–star tree forbids neighboring clique nodes and star edges joining the center of one star to a ray of another. Those pairs may be joined into a clique or star respectively without changing accessibility (the star's remaining center is the other original center). The canonical split theorem gives uniqueness up to isomorphism of the reduced tree having prime or clique/star labels for each connected graph with at least three vertices. Thus the reduced clique–star trees that we use are themselves canonical. For K2 use an edge between two leaves, and for K1 a leaf. No general graph is assumed to have only clique/star split labels.

To add a true twin y of graph leaf x, insert a degree-three clique node in the tree edge to x, with y the new leaf. To add a pendant y of x, insert a degree-three star node with center facing x, rays facing y and the old tree direction. These rules follow directly from accessibility, and are the stated Figure 6 rules. Normalize by the forbidden joins.

### 4.2 Rooted grammar

For an attachment B with marker p start from p–v, expand only nonmarker vertices, root the split tree at p and remove that boundary leaf retaining its stem direction. Every new star faces its center away from p. Both joins preserve this property: clique joins retain a clique; a star parent joined across its center to a child star's ray keeps the child's center, farther from p. With all centers pointing away from p these are the only possible star joins. Canonical uniqueness therefore gives the following rooted grammar; size is the number of actual branch leaves excluding the marker.

* X: one leaf.
* C: clique root, unordered multiset of at least two children, each X or star-rooted subtree S. A clique child would be a forbidden join.
* S: star root with incoming port a ray, its distinguished center child X or C, and a nonempty unordered multiset of other ray children, each any rooted subtree. A star center child would give a forbidden center–ray join; a star ray child is allowed.

Conversely any tree of this grammar is canonical with the formal marker appended. For C, starting with one initial accessible vertex construct a clique of k vertices (k is the number of children) by true-twin additions, recursively expand its child leaves as prescribed. For S, start with a center and k pendant vertices, recursively expand its center and ray leaves. By accessibility these are precisely the indicated compositions, and the final tree is reduced by the grammar. The entire process is a sequence of allowed expansions not involving p. Thus the rooted grammar is a bijective structural representation of attachments, not merely an enumeration.

### 4.3 Local statistics

In a reduced clique–star tree, true twins must be leaf ports of the same clique node, and all such leaves are true twins. For necessity consider the path of two adjacent leaves. If a star occurs on it, the two path ports are center and ray, and there is an additional off-path ray (degree at least three). It leads to a leaf accessible along that branch: at each successive connected label some outgoing port is adjacent to the incoming port, so a finite non-backtracking path reaches a leaf. Such a leaf is adjacent to one path endpoint and not the other, distinguishing them. Thus the path of true twins has only clique nodes. Reducedness precludes adjacent cliques, so they share one clique. Conversely leaves of a common clique have equal closed neighborhoods by accessibility. The argument allows the formal boundary itself to distinguish two branch leaves, but the boundary is not counted as a sibling.

A branch leaf at a clique node, or a center leaf at a star, has degree at least two in the marked graph: at least two other adjacent ports each lead to a reachable leaf. A ray leaf of a star sees exactly the accessible leaves of its center branch. If the center branch is X, it sees that one center vertex and is a graph leaf. Otherwise the center child is C, so at least two child directions give distinct accessible leaves; it is not a graph leaf. A formal boundary p is not counted. In a nontrivial branch its only possible contribution to degree is through accessibility, which is correctly tracked by the marked graph. The singleton branch contributes zero to both local statistics.

It follows that the local sibling statistic is the maximum of the numbers of X children of clique nodes minus one (truncated at zero), and the local tuft statistic is the maximum of the numbers of X ray children at star nodes whose center child is X. Empty maxima are zero. This specifically does not count ray leaves at stars with internal center as graph leaves.

Fix nonnegative bounds s,t. Denote by R=R_{s,t} the rooted attachment class with local statistics at most s,t, and by C,S its two nonleaf types. Its exact grammar with bounds is
$$ R=X\sqcup C\sqcup S. $$
At C choose a multiset of X and S of cardinality ≥2 with at most s+1 X entries. At S choose center X or C and a nonempty multiset of R rays; if the center is X, at most t ray entries may equal X. If the center is C, there is no such ray-leaf bound. Each child obeys the same recursive grammar. The classes are unambiguous up to rooted-tree isomorphism.

## 5. Explicit rooted bound exchange by two multiset bijections

Use primed letters for the swapped bounds t,s. Construct mutually inverse size-preserving maps R_m↔R'_m by induction on size m, along with one auxiliary map. Introduce a dummy symbol B_t of weight t+2, distinct from all trees, and set S*=S⊔{B_t} (primed auxiliary (S')*=S'⊔{B_s}).

### 5.1 First local map

There is an explicit bijection
$$F:R\times M_+(R)\longleftrightarrow S^*\times M(R).\tag{1}$$
For input (r,L) with L nonempty:
* if r is S, return (r,L) as an actual S* item and retained nonempty bag;
* otherwise r=X or C can be a star center. If r=C or r=X and L contains at most t copies of X, form the S tree centered at r with rays L, and pair it with the empty bag;
* otherwise r=X and L has ≥t+1 copies of X. Remove exactly t+1 X copies from L and return (B_t,residual bag). The center plus these rays make weight t+2.

Inverse: for a dummy item restore r=X and append t+1 X copies to the bag. For an actual S with nonempty bag restore unchanged. For actual S with empty bag split off its center and nonempty rays. These cases are disjoint, exhaustive, size-preserving and mutual inverses. This uses no arithmetic count of trees.

### 5.2 Second local map

An object of 1⊔R is uniquely represented by a multiset of X and S with bounded X count a≤s+1: empty represents the separate empty symbol, one entry represents that X or S tree, and two or more entries form a C root. Conversely decode by these three cases. Introduce a dummy A_s of weight s+2 distinct from B_t (even if weights agree). There is then an explicit bijection
$$
 (1\sqcup R)\times M(\{A_s\})\times M(\{B_t\})
 \longleftrightarrow M(\{X\})\times M(S^*). \tag{2}
$$
Replace the first factor by its bounded leaf count and real S bag. Add s+2 X entries for each A_s copy, and add dummy B_t entries for each B_t copy. Invert by division with remainder of the X count by s+2, extracting B_t from the S* bag, and decoding the bounded leaf count plus real S bag to 1⊔R. All transformations are literal multiset transformations with known inverses.

### 5.3 Recursive subtraction

Inductively suppose the maps f_j:R_j↔R'_j and g_j:S^*_j↔(S')^*_j with their inverses are constructed for every j<m.

First use (1) in both families at total size m. The left-hand pairs R×M_+(R) consist entirely of strictly smaller positive-size factors. Apply the known f_j to the first factor and to each bag entry. Conjugate this through the two explicit bijections (1), obtaining an explicit bijection of the size-m right-hand products S*×M(R) and (S')*×M(R'). Separate from each product the objects with an empty bag. Each complementary object with nonempty bag consists of a smaller S* item and smaller R bag entries, so there is an explicit bijection of the complements using the already given g_j,f_j. Subtract those complements by §2. This constructs g_m between the remaining S* items with empty bag.

Next use (2), restricted to size m. On its right-hand side leave the X multiplicity unchanged and apply g_j to every S* entry; g_j is now available for every j≤m. Transport this map through (2) and its swapped inverse. Isolate on each left-hand side the objects (r,empty,empty) with r∈R_m. For m>0 their complements have at least one nonempty dummy bag, so the first factor has size <m or is the empty symbol. These complements have explicit bijection: apply f_j to the smaller first factor (leave empty fixed); send A_s copies to the primed B_s copies, and B_t copies to the primed A_t copies. This exchanges two types of equal weight and preserves nonemptiness of the two-bag pair. Subtract these complementary classes by §2. This yields f_m on R_m.

At m=1 in the first step the products are empty, so g_1 is empty; the second step maps the sole leaf to itself. The induction thus begins. It constructs inverses at each stage by reversing the same paths and steps. Every subcall is on a smaller positive size except the already completed g_m in the second step, and every subtraction path is finite by §2. Object sets are finite at each size because each internal rooted tree node has ≥2 children and all dummy sizes are positive. No processing step of the mathematical bijection lists a tree or graph fiber, counts its members, or pairs their ranks. This proves explicit size-preserving exchange of all pairs of rooted simultaneous upper bounds.

## 6. Nontrivial reduction fibers

For H irreducible of order greater than one, use the canonical preimage attachment partition of §3.2. A graph satisfying s(G)≤s,t(G)≤t has each attachment in R_{s,t}, by §4.3. Apply f_m of §5 to each individual marked attachment of size m and reassemble at the same H. The local maxima now satisfy the swapped bounds. The marked isomorphism-type map works pointwise, so this is independent of labelings of H, and commutes with core automorphisms. The result has the same total size and reduction. The inverse re-extracts the same core and output attachments by the canonical reduction property and applies f_m^{-1}. This is the required upper-bound bijection on every nontrivial irreducible core.

## 7. Single-vertex reduction: unrooted trees without arbitrary rooting

We address H=K1 separately; a fictitious outside boundary, or an arbitrary root subsequently forgotten, would not give an invertible map here. Instead we use dissymmetry on an intrinsic subtree of the canonical split tree.

### 7.1 Rootable split trees are exactly this fiber

Call a reduced unrooted clique–star tree rootable if there is a root position such that every star's center points away from it. For each star node v, delete the open tree component across its center edge from v, retaining the side containing v; write K_v for that allowed subtree. Their intersection T_0 is itself a connected subtree or empty, because subtrees in a tree contain the unique paths between their vertices. If there are no stars, T_0 is the full tree. Rootability means T_0 is nonempty. Its vertices are precisely the possible vertex roots, and edges with both endpoints in it may be rooted in their middle. These are intrinsic and isomorphism invariant.

For order ≥3 the rootable trees encode exactly the graphs reducing to K1. Forward: by §3.1 construct the graph from K1 by pendant/twin additions. Start with K2, placing an auxiliary root in the middle of its sole tree edge. Under the local insertions of §4.1 all new stars point away from that root, and forbidden joins within either side preserve the property, as in §4.2. Across the root edge, two star ports both point toward the root as rays and hence are not joinable; two clique nodes may merge across the root edge, in which case retain the merged clique node as root. Subsequent joins keep some root position with every star center pointing away: clique joins keep the clique root if involved, and a parent center to child ray star join retains the child's farther center. No star center is at the auxiliary root edge because all point away from it. Thus the final canonical tree is rootable.

Conversely choose any allowed root vertex of a rootable tree. If it is a leaf, build K2 with that leaf retained and expand the opposite branch according to §4.2. If it is a clique node, start with the clique on its incident ports made into graph leaves (built by true-twin additions), recursively expanding each incident branch. If it is a star, start with its star on its incident ports made into leaves (built by pendants) and expand its center and ray branches. The root condition and reducedness ensure exactly the rooted child grammar of §4.2 on every branch, without statistic bounds, including no star-rooted center child. The local insertion/adjacency rule recovers the original tree, already reduced. The resulting graph is built by the two expansions from K1 and so reduces to K1. This proves the asserted correspondence by canonical split-tree uniqueness.

### 7.2 Statistics on an unrooted rootable tree

As in §4.3, siblings occur exactly as leaf ports at the same clique node. A leaf port of a clique or a center leaf of a star has degree at least two (other appropriate ports each lead to accessible leaves). A ray leaf of a star sees only the accessible leaves of its center branch. If the center leads to an actual leaf, that center vertex's ray leaf ports are its tuft. Otherwise the center branch must start with a clique: a center–ray star edge is forbidden by reducedness, and a center–center star edge would make T_0 empty, since the allowed sides K_v and K_w of its two endpoints are disjoint. A clique starting that center branch provides at least two reachable leaves via its other distinct ports. Thus the ray leaf is not a graph leaf. These exhaustive cases give the exact two unrooted local bounds: at each clique node at most s+1 adjacent tree leaves; at each star with its center an actual tree leaf, at most t incident ray-leaf ports. All other ray-leaf counts at stars are unrestricted.

### 7.3 Rootings and dissymmetry

Fix s,t and size n≥3. Let U=U_{s,t,n} be the unrooted rootable class obeying the above local bounds. In this section all displayed classes are restricted to total size n; X counts actual graph leaves, and R,C,S use the grammar of §4.3.

Let V mark a vertex of T_0, E an unoriented edge of T_0, D an oriented edge of T_0. There is the classical explicit tree dissymmetry bijection
$$U\sqcup D\simeq V\sqcup E.\tag{3}$$
For clarity, center T_0 by removing its pendant vertices repeatedly until a vertex or an edge remains. From V⊔E, the center-marked object maps to U. If the center is a vertex, any other vertex mark maps to the incident edge toward the center oriented that way, and any edge mark maps to the edge oriented away from the center. If the center is an edge, every other edge mark maps to its orientation away from the center; a vertex mark not incident to the central edge maps to its first edge toward the center oriented that way, and either endpoint mark of the central edge maps to the central edge oriented towards its opposite endpoint. All oriented edges are covered exactly once, so the inverse selects the corresponding endpoint or edge (and selects the center for an unrooted tree). These transformations are isomorphism invariant even under automorphisms exchanging the central-edge endpoints. Only the canonical subtree T_0 is used.

Write V_C for marks at clique nodes, V_S for marks at star nodes, and L for marks at tree leaves of T_0. A clique mark is the same rooted C structure with at least three children, instead of at least two: all branches away from the marked node have stems as in the grammar. Let C_2 be the C cases with exactly two children. Likewise a star mark is S with at least two ray children instead of at least one; let J_1 be the omitted one-ray cases of S. At a marked clique or star the same bounds on actual incident leaves are exactly the grammar bounds. Thus V_C⊔C_2$\cong$C and V_S⊔J_1$\cong$S, by literal decomposition.

Split an internal edge of T_0 into its two rooted branch sides. Both ends are internal so the stem does not lead directly to a leaf on either side; the grammar bounds on actual adjacent tree leaves are unchanged on gluing. Both sides are C or S; C–C forbidden and S–S allowed because both stem ports are rays by T_0. Mixed C–S allowed as well. All such gluings have the edge in T_0, since centers face away from it. Hence the internal-edge mark classes have direct descriptions
$$
 E_{II}\simeq (C\times S)\sqcup M_2(S),\qquad
 D_{II}\simeq (C\times S)\sqcup(S\times C)\sqcup(S\times S).\tag{4}
$$
For different types the unoriented pair is automatically ordered by its types; for S–S use unordered pair including repeats. Oriented marks order the sides.

Every other edge of T_0 meets a unique leaf since n≥3. Every tree leaf in T_0 has its incident edge in T_0: its neighbor cannot be excluded by a forbidden center side without also excluding the leaf, since the leaf itself is not a star. Thus its leaf mark corresponds canonically to its incident unoriented edge mark, and the leaf-edge oriented marks have two copies corresponding to the two directions. Therefore E_{LI}$\cong$L, D_{LI}$\cong$L⊔L. We do not assume that an arbitrary rooted branch can be glued to an actual leaf without adjusting its statistics: any additional bound at that port is already contained in this very same L class. It cancels with itself by the literal leaf-edge correspondence.

Substitute these decompositions in (3) to get the explicit bijection
$$ U\sqcup D_{II}\sqcup L\sqcup L\simeq V_C\sqcup V_S\sqcup E_{II}\sqcup L\sqcup L.$$
Subtract the two matching L copies by §2. Add C_2⊔J_1 to both sides and identify V_C⊔C_2 with C and V_S⊔J_1 with S:
$$ U\sqcup D_{II}\sqcup C_2\sqcup J_1\simeq C\sqcup S\sqcup E_{II}.\tag{5}$$
The explicit A×A↔M_2(A)⊔D_2(A) map from §2, applied to S, and the orientation tag for mixed C,S give
$$D_{II}\simeq E_{II}\sqcup(C\times S)\sqcup D_2(S).$$
For the mixed pairs retain one orientation as the unoriented edge and send the other to the extra product; for S×S use the ordered-to-unordered bijection. Cancel the E_{II} summands in (5) by §2:
$$U\sqcup(C\times S)\sqcup D_2(S)\sqcup C_2\sqcup J_1\simeq C\sqcup S.\tag{6}$$
No inference from equal counts occurs here; every canceled class is identified by a supplied bijection.

### 7.4 The remaining summands give R×R

At size n≥3 a C with two children has either one X and one S, or an unordered pair of S children. The two-X case has size two, irrespective of the bound. Hence C_2$\cong$(X×S)⊔M_2(S). An S with just one ray has either center X and a non-X ray, or center C and an arbitrary R ray; center X with ray X has size two. Therefore J_1$\cong$(X×C)⊔(X×S)⊔(C×R). Reunite D_2(S) and M_2(S) into S×S via §2, expand C×R into C×X,C×C,C×S. The remaining terms are precisely the ordered product-type pairs of (X⊔C⊔S)×(X⊔C⊔S), except for X×X (which has size two): identify the two copies X×S as X×S and S×X by transposing one, and similarly two copies C×S as C×S,S×C; X×C,C×X already have their respective orders. This is a prescribed relabeling/transposition of factors. The right side of (6) is R at n≥3 because X has size one. Thus the explicit chain of maps proves
$$
\boxed{U_n\sqcup(R\times R)_n\longleftrightarrow R_n\qquad(n\ge3).}\tag{7}
$$
Equation (7) summarizes the dissymmetry, decompositions, and path-following cancellations just specified; it is not an asserted bijection obtained by cardinality comparison.

### 7.5 The unrooted exchange

Use (7) for bounds s,t and t,s. The rooted bijection f_n of §5, conjugated by these actual (7) bijections, gives an explicit bijection between U_n⊔(R×R)_n and the primed set. On the product summands apply the known f maps pointwise to the two factors. Cancel these products by §2. This constructs the desired bijection of the unrooted U_n classes with inverse, with no arbitrary root selection. Decode via accessibility into graphs. The output has reduction K1 by §7.1, preserves order, and satisfies the swapped upper bounds by §7.2. For K1 itself and the exceptional K2 use identity whenever they satisfy the bounds.

## 8. Exchange exact maxima and form the involution

For every fixed n and reduction core H we have constructed explicit invertible maps F_{s,t} between graphs of size n/reduction H satisfying upper bounds s(G)≤s, t(G)≤t, and the corresponding set with bounds t,s. (Here F_{s,t} denotes the completed graph map, rather than (1).)

We must not assume that applying an upper-bound map at the actual statistics exchanges the exact values. Instead cancel the smaller subsets explicitly. For s≥1 the source subset s(G)≤s−1 already has the specified bijection F_{s−1,t} to the target subset t(G')≤s−1. Subtraction by §2 from F_{s,t} gives H_{s,t} between {s(G)=s,t(G)≤t} and {s(G')≤t,t(G')=s}. For s=0 the smaller subsets are empty, so use F_{0,t}. Then, for t≥1, the source subset s(G)=s,t(G)≤t−1 has the specified bijection H_{s,t−1} onto the target subset s(G')≤t−1,t(G')=s. Subtract these via §2 from H_{s,t}; for t=0 do nothing. This gives actual mutually inverse J_{s,t} between the exact-statistic fibers (s,t) and (t,s), preserving n and H. All paths are finite by §2 and never leave that size and reduction.

For G with statistics (s,t), define I(G)=G if s=t, I(G)=J_{s,t}(G) if s<t, and I(G)=J_{t,s}^{-1}(G) if s>t. The latter two cases are inverses by exact exchange, giving the involution. All constituent algorithms are intrinsic to their isomorphism types and have explicit inverses. They use canonical structural decompositions and finite local cancellation paths, not a ranking or enumeration of graph fibers or any prior equidistribution. Thus Theorem follows.

## 9. Scope, algorithmic interpretation and attribution

We use Cunningham's classical split decomposition theorem in Gioan–Paul's graph-labeled-tree form, and their classical local expansion rules. We also use the standard tree dissymmetry principle and finite bijective subtraction; explicit algorithms are given for both. Fürnsinn–Gangl–Rubey's reduction property and joint symmetry are antecedents, not our discovery. The new mechanism is the rooted attachment grammar with exact local statistics, the two positive multiset bijections (1)–(2) that inductively exchange bounds, and use of the admissible-root subtree to remove the artificial root in K1's fiber. Combining these maps yields the requested exact all-size involution. It does not rely on the source's equidistribution to select a map, nor claim the optional direct-tag-swap refinement of §10.

Cancellation paths are guaranteed finite but may be long, so we assert no polynomial runtime bound or successful execution of the separate benchmark checker. All operations are effective on finite structures: one can compute the canonical core, extract reduced split trees by the classical algorithm, represent rooted trees by recursively sorted encodings, apply local structure maps and their inverses, and follow subtraction paths. No enumeration of graphs of the requested size or insertion of a table of target coefficients is necessary. For the uniquely paired extremes (complete and star graphs, n>2), the involution necessarily interchanges them and may directly shortcut that case. The full proof does not depend on extreme examples.

The actual latest arXiv:2505.03665v2 §10 and qtBench paper arXiv:2610.16555v1 Table 2 have been read directly. Exact own-repository searches for 2505.03665 returned no earlier work; raw WRS (14,045 entries) and AIRR (5,021 entries) source/author/sibling–tuft/qtBench scans had no matches. Earlier Kilibarda and Gessel–Li bijections and enumerations concern point-determining and leafless graphs rather than this joint-max-statistic map. Targeted current/historical searches found the original paper, its publication, and qtBench, but no matching all-size structural involution. 

## 10. Constructive finite diagnostic

We independently implemented the explicit f_m/g_m recursion and its subtraction loops, the unrooted graph-labeled-tree dissymmetry bijection (7) and inverse, the bound maps and two exact-statistic subtractions, and the final graph reconstruction. The code uses generic finite tree objects and multiset operations, not the benchmark target polynomials. For small diagnostic inputs it parses canonical split trees from the exhaustive small rooted grammar (this is only a finite substitute for the classical split-tree parser; it does not match or rank statistic fibers). It reads the published 996 input graph encodings from qtBench's public data/instances.json and computes the canonical reduction and attachment partition independently, checking the published statistics and reduction.

**All checks passed:**

- Rooted grammar sizes 1–9: 1, 2, 6, 21, 80, 327, 1395, 6167, 27967 isomorphism types, respectively. Across bounds 0≤s,t≤3, 16, 24, 64, 211, 764, 2990, 12195, 51699, 225470 valid branch cases respectively were mapped by the actual f/g algorithms and checked for inverse round-trip and swapped bounds.
- Unrooted rootable grammar sizes 3–8: 2, 5, 14, 47, 169, 668 types. Actual unrooted exchange round-trips passed 16, 41, 118, 406, 1419, 5442 bounded cases, and the actual (7) maps passed 48, 170, 646, 2584, 10776, 46257 ordered-product round-trips, respectively.
- All 996 graph-atlas input instances at n=1,...,7: 1,1,2,6,21,112,853. Every reconstructed input agreed with its original graph isomorphism type; every final output had the same canonical reduction and number of vertices, its two exact statistics exchanged, and the involution returned to the exact input type. At each size all output graph types were distinct. The respective numbers with nontrivial irreducible core (excluding exceptional K2) were 0,0,0,1,7,65,684.

These are tests of the constructive mathematical algorithm, not merely counts of each side. They do not claim that the separate qtBench submission/resource gate was passed. The diagnostic code is provided for direct replay (its small-input parser is not an efficient general split-decomposition implementation). The all-size correctness proof is §§2–8 and does not require the checks.

## References

1. F. Fürnsinn, M. Gangl, M. Rubey, *Unexpectedly, a symmetry on unlabeled graphs*, Electronic Journal of Combinatorics 33(4) (2026), P4.32, arXiv:2505.03665v2, §6, Theorem 3, Proposition 32 and §10.
2. E. Gioan, C. Paul, *Split decomposition and graph-labelled trees: Characterizations and fully dynamic algorithms for totally decomposable graphs*, Advances in Applied Mathematics 49 (2012), 260–287, arXiv:0810.1823, Theorem 2.9 and Fig.6.
3. W. H. Cunningham, *Decomposition of directed graphs*, SIAM J. Algebraic Discrete Methods 3 (1982), 214–228.
4. E. Cainelli, L. Luccioli, A. Iraci, G. Paolini, *AI Discovery in Combinatorics: From Problems to Solutions and Back to Bigger Problems*, arXiv:2610.16555v1, Appendix B Table 2; qtBench Problem 26.
5. Classical Garsia–Milne involution principle and tree dissymmetry theorem, both used with explicit finite constructions in the text.
