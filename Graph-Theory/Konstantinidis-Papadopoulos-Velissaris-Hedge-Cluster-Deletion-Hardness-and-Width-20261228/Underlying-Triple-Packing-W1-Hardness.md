# Hedge Cluster Deletion is W[1]-hard for underlying triple-packing size

Internally audited proof, superseded in structural scope by the [simpler forest construction](Quadratic-Forest-W1-Hardness.md). Both passed two independent mathematical/source audits. External review and historical priority remain provisional.

## Source and exact problem

A. L. Konstantinidis, C. Papadopoulos, G. Velissaris, *Algorithms and Complexity of Hedge Cluster Deletion Problems*, arXiv:2511.10202v2, https://arxiv.org/html/2511.10202v2 . Theorem3.3 lines269–293 gives an XP algorithm n^{O(δ)} where δ=δ_max(G) is maximum cardinality of a collection of vertex-disjoint connected 3-vertex subgraphs of the underlying simple graph, not necessarily induced (P3 or triangle). Publisher final ISAAC2026 DOI10.4230/LIPIcs.ISAAC.2026.47, https://drops.dagstuhl.de/storage/00lipics/lipics-vol399-isaac2026/LIPIcs.ISAAC.2026.47/LIPIcs.ISAAC.2026.47.pdf , Theorem5 physical p.6 states polynomial time for bounded δ_max; the preprint gives its explicit XP dependence. This companion closes the natural FPT-versus-XP question for THAT structural parameter, not FPT parameterized by deletion budget (which source already gives) and not hedge intersection treewidth (different FPT result). Source exactly minimizes number of removed hedges whose deletion leaves cluster graph. We restrict to simple graphs and unweighted nonempty hedges.

Exact repository arXiv ID search empty; independent Prior direct WRS13,749 source2511.10202, hedge cluster deletion and hedge deletion all zero and Diderot330 hedge cluster zero. Conventional exact aliases returned source and unrelated problems. Conventional Multicolored Clique W[1]-completeness, standard parameterized complexity prior (e.g. Cygan et al., Parameterized Algorithms, Springer 2015) explicitly credited. Priority provisional, no first claim pending review.

## Result

Hedge Cluster Deletion is W[1]-hard parameterized by δ_max(G), even with a supplied vertex set X such that G−X is a disjoint matching (and isolated vertices). Thus also W[1]-hard parameterized by the minimum cardinality of such X. In particular the source's XP algorithm cannot be upgraded to f(δ) n^{O(1)} unless FPT=W[1]. The reduction has |X|=2(k+1) binom(k,2)=O(k³) for Multicolored Clique parameter k, and all nontrivial labels are explicit edge subsets. No assertion of W[1] membership; no bound on deletion budget parameter.

## Construction

Input a simple k-partite graph J with specified nonempty color classes V_1,…,V_k, k≥2. Edges within each class can be ignored. Ask for exactly one vertex from each class forming a k-clique. If some pair of classes has no edge, answer is trivially no and output a constant no-instance of HCD (e.g. underlying P3 with both edges in one hedge and deletion budget0; supply its vertex set as X). Thus assume each pair has at least one edge. Let P=binom(k,2), R=k+1, and denote cross-color edge set of J by E*. 

For each pair i<j make two disjoint core cliques L_{ij},Q_{ij}, each of R vertices indexed t=1,…,R. All their internal clique edges receive distinct fresh core-hedge labels, each such hedge just that single edge. No edges between core cliques of any kind.

For each original cross-edge e=uv with u∈V_i,v∈V_j, create two fresh leaves l_e and q_e belonging to the pair ij (one per side) and two further fresh vertices l'_e,q'_e, their private mates. Put edges from l_e to EVERY vertex of L_{ij}, and from q_e to EVERY vertex of Q_{ij}. Put the two private edges l_e l'_e and q_e q'_e. No other edges. In particular all leaves are mutually nonadjacent, each mate adjacent only to its leaf, and distinct edge candidates have distinct leaves even if they use the same input endpoint. All vertices/edges here are simple and explicit; no incidence duplication.

For each (e,t), put the two spokes from the t-th vertex of L_{ij} to l_e and from the t-th vertex of Q_{ij} to q_e in one shared fresh hedge S_{e,t}. These are two distinct edges in different core blocks. For each input vertex u appearing as an endpoint of at least one cross-edge e, create one endpoint hedge H_u consisting of ALL private matching edges at leaves corresponding to u (on either side over all pairs). Empty endpoint hedges are omitted. All H_u labels distinct, and distinct from every core or spoke label. By construction every underlying edge belongs to exactly one nonempty hedge.

Let C=2P binom(R,2) be number of single-edge core hedges; M be number of nonempty endpoint hedges. There are exactly R|E*| spoke hedges. Total hedge count C+R|E*|+M. Put deletion budget

D=R(|E*|−P)+k≥0.

Equivalently we require at least C+RP+M−k hedges retained. This budget need not be bounded in k, which is why the result concerns δ, not solution size. Number of vertices, edges, and explicit labels polynomial in input size and k. Let X be union of all core vertices, |X|=2RP. Outside X the graph is exactly the private matching edges, disjoint. Every connected 3-vertex subgraph of G must use a vertex of X; a vertex-disjoint collection has size at most |X|. Thus δ_max(G)≤2RP.

## Completeness

Suppose u_i∈V_i form a clique. For each pair i<j select its unique input edge e=u_i u_j and retain exactly all R spoke hedges S_{e,t}, t=1,…,R, omitting spokes belonging to every other candidate in that pair. Retain every core hedge. Delete exactly the k endpoint hedges H_{u_i}; these exist because k≥2 and each clique vertex incident to another clique vertex. Retain all other endpoint hedges.

Then each original core clique in pair ij is joined to exactly one selected candidate leaf; the resulting R+1 vertices form a clique (all core edges and all R spokes retained). That leaf's mate is isolated because H_{u_i} or H_{u_j} deleted. Each unselected leaf has no spoke and is either isolated along with its mate or forms its own two-vertex clique, according to whether its endpoint hedge deleted. There are no other edges between components. Thus resulting graph is a cluster graph. Deleted spoke hedges number R(|E*|−P), and endpoint hedges exactly k, core none, giving budget D exactly.

## Soundness

Suppose a deletion set of size at most D yields a cluster graph. First bound retained spoke hedges per pair ij: for any t, its left core vertex cannot retain two spokes to distinct candidate leaves l_e,l_f. Those leaves are nonadjacent in the underlying graph, so the two spokes would form an induced P3 in the residual graph. Hence at most one S_{e,t} is retained for a fixed (pair,t), independent of which internal clique edges are kept. Summing t, each pair has at most R retained spoke hedges. Total retained spokes ≤RP. Also at most C core and at most M endpoint hedges can be kept.

Second, retaining S_{e,t} for e=uv necessarily deletes both H_u and H_v. If one corresponding private matching edge were kept, the spoke's core vertex, its leaf and that leaf's mate would be an induced P3, since the core vertex is not adjacent to the mate. This argument uses only those two retained edges, regardless of other deletions. Let A be union of all input endpoints of edges whose at least one spoke hedge is retained; then at least |A| endpoint hedges are deleted.

If a pair ij has NO retained spoke, total retained count is at most C+RP−R+M strictly less than required C+RP+M−k because R=k+1. So every pair has some retained spoke and at least one corresponding original cross-edge. This implies A contains at least one input vertex from every class, since k≥2. More globally total retained hedges ≤C+RP+M−|A|, and the threshold implies |A|≤k. Therefore A consists of exactly one vertex u_i from each class. For every pair i<j some retained spoke encodes an original edge e whose endpoints both belong to A, necessarily u_i,u_j. Thus all u_i pairwise adjacent, a multicolored k-clique. No claim that every optimum retains all core edges or all t-spokes is needed.

The reduction proves exact decision equivalence for all inputs, with parameter of output bounded solely by k. W[1]-hardness from standard Multicolored Clique follows. The proof also establishes hardness parameterized by the size of a supplied deletion modulator X to a matching; both δ and optimum modulator size ≤|X|. If a hypothetical FPT dependence on either is not monotone, replace f(w) by max_{j≤w}f(j).

## Scope

This is a structural-parameter lower bound complementing the source XP algorithm and distinct from prior-derived tractability in hedge-intersection treewidth. It does not contradict source's deletion-budget FPT because D can grow with input edge count, and endpoint hedges can be large. It is not a path graph reduction; underlying graph has large independent sets of leaves attached to bounded-size core blocks. No assertion of W[1] completeness, ETH n^{Ω(δ)} sharp exponent, polynomial kernel, or bounded-size hedges here. No public submission or external communication.


[Formal lane audit](Audit-Formal.md) · [Energy audit](Audit-Energy.md).
