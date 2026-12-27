# Rivera Laboy Question 5.1: screewidth has square-root order on outerplanar graphs

Independent internal mathematical and source audits passed; external priority provisional. The star-decomposition inequality and scramble-number square-root bound are existing prior; the degree-weighted tree-decomposition argument transfers the latter to the stronger screewidth invariant. No new generic star bound, no gonality upper bound, no priority certificate.

## Source and prior

Doel Rivera Laboy, *The scramble number of outerplanar graphs*, arXiv:2609.03755v2, 15 September 2026, direct latest PDF https://arxiv.org/pdf/2609.03755, physical p13 Question 5.1 asks whether outerplanar graphs' screewidth is O(sqrt n). The source assumes simple connected graphs (p2), and already proves scramble number <= (2+sqrt2)sqrt n+4 in Theorem1.1 (p2). Lemma3.1 p5 gives exact fan scramble number of order sqrt n. The source's separate Question5.2 asks gonality, not answered here.

Cenek–Ferguson–Gebre–Marcussen–Meintjes–Morrison–Ostermeyer–Ramakrishna–Weber, *Scramble number and tree-cut decompositions*, arXiv:2209.01459v1, https://arxiv.org/pdf/2209.01459, §2 physical p3 defines tree-cut decompositions: a tree with vertex bags partitioning V(G), empty bags permitted. Link adhesion counts graph edges whose endpoint bags are separated by deleting the link; node adhesion counts edges whose endpoint bags lie in different components after removing that node (edges incident to the bag itself are not counted). The width is the maximum of all link adhesions and bag sizes plus node adhesions. Screewidth scw is minimum width. Their Theorem1.1 gives scramble number sn<=scw. Published direct https://adam-journal.eu/index.php/ADAM/article/download/1792/1681 physical p5.

Important exact prior Lluis Eriksson, *Walsh-Hadamard Hyperplane Separators and Sub-Volume Collapse of Scramble Number and Screewidth on Hypercubes and Cartesian Powers*, AIRR ARR-2026-0F6MXGVEAH9YJ8AT v1 Nov28 2026, https://airr.science/papers/ARR-2026-0F6MXGVEAH9YJ8AT/versions/v1/, Theorem2.3 explicitly states the universal star-separator inequality used below. We credit it completely; repeat one-line argument for self-contained application.

Also Eriksson, *Treewidth-Packing Bounds, the Hereditary-Separator 1/(2-theta) Law, Universal O(n^(2/3)) Planar Scramble Bounds, and Exact Theta(n^(d/(d+1))) Rigidity for Apex and Minor-Free Graphs*, AIRR ARR-2026-7VSD5G2CSW93E8R4 v1 Dec5 2026, https://airr.science/papers/ARR-2026-7VSD5G2CSW93E8R4/versions/v1/, Theorem3.3 already proves sn<=max(w+1,floor sqrt(2m(w+1))) by hitting-packing and edge-budget; Corollary gives bounded-treewidth sn=O(sqrt n), including outerplanar. Theorem4.4 gives hereditary separator exponent 1/(2-theta) for sn. These scramble bounds are prior, not novel. The distinct assertion below upgrades to scw, using a constructive degree-weighted decomposition, and improves harmless small-n terms.

The live repository exact 2609.03755 yielded only Connor et al planar sharp-exponent paper and audit; direct read https://github.com/blakestone-x/math/blob/main/Graph-Theory/Connor-EtAl-Planar-Scramble-Question7-7-Sharp-Exponent-20261227/paper.md, §5 supplies separator proof of previously known upper order for sn, and gives new planar lower. The present scw extension is not contained in that explicitly sn-focused result. It is acknowledged below as a prior compatible dependency. Conventional searches for outerplanar screewidth and bounded-treewidth screewidth square-root bounds, exact source ID, indexed WRS/Hexagon/AIRR/AIProofWatch surfaced Eriksson's related two papers and source Q5.1, not the exact scw application; registry coverage incomplete, priority provisional. AIRR prior is an admitted preprint, not peer reviewed.

## General degree-weighted bound

Theorem. Let G be any connected finite loopless multigraph with n>=2 vertices, m edges counted with multiplicity, and treewidth w (treewidth of its underlying simple graph). Then
    scw(G) <= floor sqrt(2m(w+1)).
More precisely, for each integer r>=1, a star-shaped tree-cut decomposition of width at most
    max{r,(w+1) floor(2m/(r+1))}
exists, except that a one-bag decomposition is allowed as a degenerate star. The singleton graph has scw=1. In particular every connected simple bounded-treewidth graph has scw=O_w(sqrt n).

Proof. Take a finite ordinary tree decomposition (T,{B_t}) of width w, so |B_t|<=w+1, each graph vertex's set of occurrence nodes is a nonempty connected subtree, and each edge has both endpoints in a common bag. For every graph vertex v choose one occurrence node t(v). Put weight d_G(v) at t(v), where d_G(v) counts all incident edges with multiplicity; node weights add if several vertices assigned there. Total tree-node weight W=2m, and every graph vertex weight >=1 by connectivity and n>=2.

Root T anywhere. Process nodes bottom-up. Each node's provisional residual weight is its own weight plus the residual weights returned by its children. If the sum exceeds r, mark the node and return zero to its parent; otherwise return the sum. Let F be the marked nodes. The charges at marked nodes are disjoint collections of original tree-node weights: each returned residual consists of precisely the original weights not stopped at a mark below it, and each mark consumes its collected charge and sends zero. Each charge is integer >=r+1, so
    |F| <= floor(W/(r+1)).
Every component of T-F has weight <=r: the highest (closest-to-root) node of a component is unmarked, and its returned residual contains exactly the weights of that component below it, since all intervening marked child nodes return zero. This applies also to a component containing the root. If F empty the whole tree weight <=r.

Let H=union_{t in F} B_t. Thus |H|<=(w+1)|F|. For v outside H its entire occurrence subtree avoids F, hence lies within one component of T-F; in particular its assigned t(v) lies there. If uv is an edge with both vertices outside H, a common occurrence bag forces the two occurrence subtrees into the same component. Hence every connected component C of G-H maps wholly to one component of T-F, by a vertex path. Its total original graph degree sum is at most the weight of that tree component, because its vertices have assigned nodes there and all weights nonnegative:
    |C| <= sum_{v in C} d_G(v) <= r,
    |δ_G(C)| <= sum_{v in C} d_G(v) <= r.
No bound on maximum degree is assumed, and edge multiplicities cause no problem.

Apply the prior star-separator inequality of Eriksson (Nov28, Thm2.3): center bag H, leaf bags the connected components C of G-H. Their bags partition V(G). The center's node adhesion vanishes because distinct component bags have no connecting edge; all leaves have zero node adhesion. The link to C has adhesion exactly δ_G(C), and bag sizes <=max(|H|,r). Therefore this star decomposition has width <=max(|H|,r), as claimed. If H=V(G) it is the single center; if H empty and G connected, use the single bag G of size <=r (or center empty and leaf G). Empty bags permitted anyway.

Let a=w+1 and r=floor sqrt(aW), positive. Then r+1>sqrt(aW), hence a W/(r+1)<sqrt(aW), implying a floor(W/(r+1))<=floor sqrt(aW) because the left is integral. Substitution proves theorem. For connected simple graph tw<=w, standard degeneracy implies m<=wn-w(w+1)/2 when n>=w+1 (if using actual tw always), so scw<=sqrt(2w(w+1)n). For n=1 separate.

## Full answer and sharp order

For simple connected outerplanar graph n>=2, tw<=2 and m<=2n-3 (including n=2), giving
    scw(G) <= floor sqrt(12n-18).
Thus Q5.1 affirmative with explicit absolute constant, independent of maximum degree. Since fan graphs F_{n-1} are outerplanar and Rivera Laboy Lemma3.1 already gives sn(F_{n-1})=sqrt(n)+O(1), prior inequality sn<=scw yields matching lower order for the maximum scw over n-vertex outerplanar graphs. No sharp leading constant claimed. Series-parallel simple graphs follow same bound, since tw<=2. Prior Eriksson Dec5 already proved analogous inequality for sn, now a direct stronger scw certificate. The source Q5.2 gonality not addressed: inequality scw<=gon remains generally unresolved and even if true would not transfer an upper bound.

## Hereditary separator upgrade and planar scw sharpness

A second direct consequence of the prior star inequality extends the distinct graph-family upper exponent already proved for sn by Eriksson Dec5 and rederived in the repository. Suppose G belongs to a hereditary graph family where every induced graph H on s vertices has <=γs edges and a separator of size <=c s^θ whose deletion leaves components each <=αs, with 0<=θ<1, 0<α<1 fixed. (For θ=0 the following works, matching O(sqrt n).) All graphs here simple, connected or components taken separately.

Fix integer p>=1. Recursively separate each component of order s>p, stopping otherwise. The union H of separators has size
    |H| <= c n /[(1-α^(1-θ)) p^(1-θ)].
Indeed charge c s^θ/s to each vertex presently in the component, which pays actual separator. For each vertex its charged components form a descending chain with ratio <=α until the last size>p. The reverse chain therefore gives a geometric bound c p^(θ-1) sum_{j>=0} α^{j(1-θ)}. All surviving components C have |C|<=p. Every boundary edge from C goes to H, and the induced graph on H∪C belongs to the hereditary family, so |δ(C)|<=γ(|H|+p). The same star-separator bound yields
    scw(G)<=max{|H|,p,γ(|H|+p)}.
Taking p=ceil n^(1/(2-θ)) balances the scales and proves scw(G)=O_{c,α,θ,γ}(n^(1/(2-θ))). This extension uses precisely the separator charging and sparsity argument of the prior repository Connor et al §5 (planar special case), while applying the earlier Eriksson star inequality instead of only bounding sn. Generalizes the prior Eriksson Dec5 sn exponent to scw. It does not claim novel separator theorem.

Thus planar simple graphs, by classical Lipton–Tarjan separators θ=1/2 and γ=3, have scw=O(n^(2/3)). The repository Connor et al planar boundary-port graph has sn=Omega(n^(2/3)) and all-order padding, hence scw has same sharp maximum order, including maximal simple planar graphs. This is a prior-derived consequence of independently audited lower construction, not a new disproof count. Likewise any class whose sn lower matches the prior separator exponent automatically provides scw lower. These complementary statements distinguish outerplanar square-root order from genuinely planar two-thirds order.

The proof is explicit and elementary once the standard tree decomposition and prior star inequality are given. No claim new star inequality, prior sn bounds, planar lower construction, all-treewidth exact extremal constants, or outerplanar gonality.