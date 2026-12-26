# Sivaraman's perfect-chromatic-number problem: sharp logarithmic asymptotic and arbitrary line graphs

Two independent internal mathematical audits passed; priority provisional. The exact finite problem is NOT fully resolved.

## Source and prior

Vaidy Sivaraman, Some problems on induced subgraphs, arXiv:1612.09349v1 (2016), https://arxiv.org/pdf/1612.09349, §3, Problem 16 in the preprint (p5); published Discrete Applied Mathematics 236 (2018), 422–427, DOI 10.1016/j.dam.2017.10.021, indexed journal version Problem 18 (search result; direct ScienceDirect full text inaccessible via find). Problem asks to determine the perfect chromatic number of L(K_n). The source defines χ_p as the least number of vertex parts each inducing a perfect graph. Its Theorem 13 proves χ_p(L(K_n)) unbounded by multicolor Ramsey C5; no sharp logarithmic rate there.

Direct repository search for exact arXiv ID and Sivaraman/perfect chromatic source returned no existing program. Conventional searches on source ID/author, perfect chromatic line graph of complete graph, and class Ramsey numbers for all odd cycles from length five onward did not find a matching asymptotic. This is provisional, not exhaustive or priority-established. Ordinary multicolor Ramsey of a single odd length differs: one may permit longer monochromatic odd cycles, unlike line perfection. Day–Johnson, Multicolour Ramsey numbers of odd cycles (2017), explicitly credits the binary bipartition-signature upper for the family of all odd cycles; our proof uses this classical signature mechanism with a bounded residual edge allowance. No new claim for that binary mechanism.

Classical structural prior is explicit: Trotter (1977), line perfect iff no odd cycle of length≥5 as an edge subgraph; Maffray (1992), Kernels in perfect line-graphs, JCTB 55, 1–8, block characterization. Direct primary modern theorem citation: Stephan Dominique Andres and Wai Lam Fong, Line game-perfect graphs, arXiv:2301.00932v4, DMTCS (2024), https://dmtcs.episciences.org/articles/14205/download page2, Theorems 2 and 3 credit both originals and state the precise characterization: each block is bipartite, K4, or triangular book K_{1,1,m} (m≥1). We rederive needed direction below to make proof elementary and independently checkable. No claim for prior structure.

## Theorem

For every integer n≥2 write k=χ_p(L(K_n)). Then
n ≤ (1 + 4k/3) 2^k,
and k ≤ max{1, ceil(log₂ n)−1}.
In particular k=log₂ n−O(log log n), more precisely
log₂ n−log₂(1+(4/3)ceil(log₂ n)) ≤ k ≤ max{1,ceil(log₂ n)−1}.
Thus χ_p(L(K_n))/log₂ n→1.

Equivalently if N(k) is the maximum n admitting a k-edge-coloring of K_n with no monochromatic odd simple cycle of length≥5, then for all k≥1,
2^{k+1} ≤ N(k) ≤ floor((1+4k/3)2^k),
so lim N(k)^{1/k}=2. The finite exact N(k) remains open here.

More generally for every finite simple graph G with at least one edge and r=χ(G), k=χ_p(L(G)),
r≤2k·2^k and k≤ceil(log₂ r).
Consequently χ_p(L(G))/log₂ χ(G)→1 along ANY sequence with χ(G)→∞. This is a uniform generalization not restricted to complete graphs. No claim when χ(G) bounded except inequalities.

## Proof

1. Necessity of odd simple cycle obstruction and block structure.

A color class of edges E_i of G corresponds exactly to an induced subgraph of L(G), isomorphic to L(G_i) for G_i=(V(G), E_i), since adjacency is shared endpoint independent of other edges. If G_i contains any simple cycle C_l with odd l≥5, its l edge-vertices induce exactly a chordless l-cycle in L(G_i): distinct edges of a simple cycle intersect iff consecutive. Chords of the original graph are other vertices of the line graph and do not matter. This induced odd cycle has clique number2, chromatic number3; L(G_i) is not perfect. Thus every color graph of a valid perfect partition has no odd cycle≥5.

The converse is classical Trotter (and is useful to identify N(k)); our lower/upper χ_p proof needs only this necessity and bipartite/K4 examples. We give the structural implication even without using Trotter/Maffray. Each nonbipartite 2-connected block contains an odd cycle and hence a triangle. Start an open-ear sequence at that triangle. To avoid invoking a full ear decomposition theorem, whenever the current connected subgraph S has at least a triangle and lies in a 2-connected block B, if some vertex of B not in S remains, some connected component of B−V(S) attaches to at least two distinct vertices of S (one attachment would be a cut vertex), and has a simple path joining two distinct S endpoints through internal vertices outside S. Such an ear has length L≥2. If all vertices of B are in S, any missing edge is an ear of length1. Repeat; each step adds an edge and either a vertex or a missing edge, hence terminates in finite B.

If S is a one-page book (triangle), every endpoint pair has paths in S of lengths1,2. Any ear length L≥3 plus one of these paths makes an odd cycle of length≥5. Thus the only nontrivial ear length is2, producing a two-page triangular book with the selected pair as spine.

If S is a book with m≥2 pages, write spine vertices u,v, pages w_1,...,w_m, all spine-page edges plus uv and no page-page edge. For endpoints both spine, paths of lengths1,2 prohibit L≥3; length2 adds a page. For spine-page endpoints there are paths of lengths1,2,3 (the length3 route through a different page and other spine); L=2 completes odd5 with the length3 path, and any L≥3 yields odd≥5 from length1 or2. For two distinct page endpoints there are paths of lengths2 and3 through spine vertices. Any L≥2 gives odd≥5 by choosing one of those two paths. A length1 missing page-page edge yields K4 when m=2. If m≥3 that same missing edge together with page2-spine1-page3-spine2-page1 makes an odd5. Thus a nonbipartite block can grow only as a book or by completing its two-page book to K4. Once S=K4, endpoint paths of lengths1,2,3 prohibit any ear L≥2, and no missing edge among vertices. Hence B is K4 or book. Single-edge blocks are bipartite; isolated vertices require no analysis. This reconstructs Maffray's known needed direction.

2. Bipartition with a small residual.

For each block of a color graph choose a two-coloring of its vertices. In a bipartite block choose its proper bipartition, leaving no monochromatic-in-this-two-coloring edges. In a book, put both spine vertices on one side and pages on the other, leaving exactly the spine edge. For K4 split 2+2, leaving two disjoint edges. Combine local assignments consistently: each connected component's block-cut incidence is a tree (classical elementary block decomposition); root it at a block, use its chosen assignment, and when entering a new block through its unique previously assigned cut vertex flip all bits if necessary. Isolated vertices arbitrary. The residual edges R_i are the monochromatic two-coloring edges. They form a forest, because within each block they are empty, one edge, or two disjoint edges, and every cycle of G_i lies wholly in a block. Their cardinality is at most
Σ_blocks (2/3)(|B|−1) = (2/3)(n−components(G_i)) ≤ (2/3)n.
Indeed K4 contributes2=(2/3)(4−1); book with m≥1 has m+2 vertices and contributes1≤(2/3)(m+1); bipartite contributes0. The block-size identity follows by adding the blocks in block-cut tree order, each adds |B|−1 new vertices. This bound does not assume 2-connected color graphs. Every induced subgraph of the residual forest has at most |S|−1 edges on a nonempty set S.

3. Signature collision.

For a valid k-edge partition, assign to each vertex its k-bit string from the cuts of the k color graphs. Every edge whose endpoints have identical strings must belong to one of the residual forests, namely the forest of its own edge color. On K_n let s_σ count vertices of each of 2^k strings, including zero counts. Then by Cauchy–Schwarz,
Σ binom(s_σ,2) = (Σ s_σ²−n)/2 ≥ n²/(2·2^k)−n/2.
On the other hand all these edges belong to the k residual sets, whose total count is ≤2kn/3. Rearrangement gives n≤(1+4k/3)2^k. This is a full all-k upper bound and leading exponential base2. It also implies the displayed lower k bound after substituting k≤ceil(log₂ n) proved next.

For arbitrary G instead, inside each signature fiber S the induced graph G[S] is a union of k forests restricted to S. Every nonempty U⊆S has at most k(|U|−1) edges, so its average degree is strictly less than2k. Repeatedly remove a vertex of degree≤2k−1, then greedily color in reverse to color G[S] with 2k colors. Distinct signatures may use disjoint palettes, yielding χ(G)≤2k·2^k. No assumption of dense or complete G is required.

4. Explicit upper construction and line perfection.

For arbitrary G, give its r proper vertex-color classes distinct binary strings of length ceil(log₂ r). For each edge choose the first coordinate where its endpoints differ, using that coordinate as its edge color. Each color graph is bipartite by its chosen bit. Every bipartite graph's line graph is perfect: for every edge-subgraph H, Kőnig edge-coloring theorem gives χ'(H)=∆(H), and every set of mutually adjacent distinct edges in a simple triangle-free graph is a star, so the line-graph clique number is ∆(H). Empty edge-subgraphs vacuous. Thus χ_p(L(G))≤ceil(log₂ r).

For K_n and given k≥1, split at most 2^{k+1} vertices into 2^{k−1} clusters of size≤4, each cluster assigned a distinct (k−1)-bit string. Edges between clusters get first differing coordinate (bipartite, as above); each cluster's interior edges get the kth color. The kth color graph is a disjoint union of K_s, s≤4. Its line graph is perfect because L(K4) is the complete tripartite graph with parts of size2 (each pair opposite edges); every induced subgraph of a complete multipartite graph is perfect, and L(K_s) is an induced subgraph of L(K4). Disjoint unions preserve perfection. This proves k-color feasibility for all 2≤n≤2^{k+1}, giving the claimed bound. Combined with classical Trotter converse, N(k) equivalence holds. In all asymptotic statements logarithmic errors follow by taking logs and substituting k≤ceil(log₂ r) or ceil(log₂ n).

## Scope and limitations

This achieves the exact leading-logarithm asymptotic for the full source family, a sharp base for its equivalent Ramsey growth, and a uniform extension to arbitrary line graphs by their underlying graph's ordinary chromatic number. It does not determine every finite k or close the loglog gap. The characterization of line-perfect graphs, Kőnig theorem, block decomposition and the elementary binary signatures are classical; only combination with bounded residual forests and application to the asymptotic source problem is candidate contribution. No formal proof or external review has occurred; prior status provisional. No claim for fixed-length odd-cycle multicolor Ramsey asymptotics.

