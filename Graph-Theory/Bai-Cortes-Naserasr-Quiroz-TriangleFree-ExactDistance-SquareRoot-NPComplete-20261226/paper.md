# Triangle-free exact-distance square-root recognition is NP-complete

Mathematical manuscript, December 26, 2026; two independent internal cold mathematical and source audits passed. Primary Yandong Bai, Pedro P. Cortés, Reza Naserasr, Daniel A. Quiroz, *Characterizing and recognizing exact-distance squares of graphs*, Discrete Mathematics 347(8) (2024), 113493, DOI10.1016/j.disc.2023.113493, arXiv:2211.02699v2, https://arxiv.org/pdf/2211.02699 and published https://www.sciencedirect.com/science/article/pii/S0012365X23001796. Immediately after Theorem 1.2, p2 of the preprint and the published introduction, the authors explicitly leave open NP-completeness for triangle-free roots. The paper proves bipartite root NP-completeness, and Theorem 3.3 gives a triangle-free root characterization, but not its computational complexity.

Our proof is a strengthening of their existing clique edge cover reduction, not a new hardness reduction from scratch: the key is a structural lemma that every triangle-free root of their special instances is automatically bipartite, even if disconnected roots are permitted. We also remove the input connectivity requirement and explicitly ensure a polynomial many-one reduction when the cover budget is in binary.

Conventional exact source, title, authors and problem queries through 2026 found the source and follow-up on exact cubes of trees (A polynomial-time algorithm recognizing exact cubes of trees, Procedia Computer Science 273 (2025),86–93, DOI10.1016/j.procs.2025.10.284), not a matching triangle-free recognition theorem. Specialist direct web queries aiXiv and LeftToSolve search URLs were not accessible through the search interface, so no exhaustive priority claim. Live repository commit search before investment and immediately before freeze for exact source ID, exact-distance square, and triangle-free square root yielded no matches. No external writes.

## Definitions

All graphs finite, undirected and simple. E_2(H) is the exact-distance square of H: same vertex set, edges exactly pairs of distinct vertices at shortest-path distance two. A root of G is a graph H on V(G) with E_2(H)=G. In particular E(H)∩E(G)=∅, unlike ordinary graph squares.

For triangle-free H, distinct vertices are adjacent in E_2(H) precisely when they share an H-neighbor. This follows because a common neighbor makes distance at most two, and their adjacency in H would form a triangle. Thus every H-neighborhood is a clique in G. No connectedness assumption is made for H.

## Structural lemma

If G is a disjoint union of a nonempty connected graph A and a complete graph C on k≥2 vertices, then every triangle-free exact-distance square root H of G is bipartite with the two specified parts V(A) and V(C).

Proof. There is no H-edge within V(C), since every distinct such pair is an edge of G and the root and its exact-distance square have disjoint edges. As k≥2, some pair of vertices c,c'∈V(C) is adjacent in G and therefore has a common H-neighbor a. That neighbor lies in V(A), since H[V(C)] is edgeless.

Let S be the set of a∈V(A) with at least one H-neighbor in V(C); the preceding fact shows S≠∅. For each a∈S pick such a neighbor c. If a also had an H-neighbor a'∈V(A), then c and a' would share H-neighbor a. Triangle-freeness would make c,a' adjacent in G, contradicting disjointness of the two components. Consequently every H-neighbor of a∈S is in V(C).

If a∈S and a' is any G-neighbor of a within A, then a,a' share an H-neighbor. Since all H-neighbors of a lie in V(C), this witnesses a'∈S. Thus S is nonempty and closed under neighbors in connected A, so S=V(A). All edges of H go between V(A) and V(C). This proves the lemma, including the case |V(A)|=1. ∎

This is a local common-neighbor propagation fact, not an assumption that the root is connected. In fact on these instances any root is connected: all vertices of each connected E_2(H) component lie in one H-component, and an H-edge between the two exists, as just shown. That observation is optional for the argument.

## Theorem and reduction

The decision problem of whether a finite simple graph admits a triangle-free exact-distance square root is NP-complete, even restricted to input graphs with exactly two connected components, one complete and the other containing a universal vertex.

Membership in NP is immediate: supply the root's adjacency matrix, test triangle-freeness by triples and compare exact-distance-two adjacency for every unordered pair in O(n³) elementary operations. Distinct self/nonadjacent cases are handled by requiring both nonadjacency and a common neighbor for distance two; disconnected pairs are not edges.

For NP-hardness use Edge Clique Cover (ECC), NP-complete by Kou, Stockmeyer and Wong, *Covering edges by cliques with regard to keyword conflicts and intersection graphs*, Communications of the ACM 21 (1978), 135–139, and Orlin, *Contentment in graph theory: Covering graphs with cliques*, Proc. Koninklijke Nederlandse Akademie van Wetenschappen Ser.A 80 (1977),406–424, cited as [16],[25] by Bai et al. ECC asks if every edge of an input graph F lies in at least one of at most k cliques. Isolated vertices can be deleted without affecting ECC; after doing this, each surviving vertex lies in some clique of every edge cover. No assumption that F is connected is necessary.

We may restrict to 2≤k≤|E(F)|, with F nonempty and without isolated vertices. Indeed edgeless inputs are trivial YES for nonnegative budget; k≥|E(F)| trivially YES by individual edges; k=0 trivially NO if nonempty; k=1 iff F with isolates deleted is complete. A many-one reduction decides these easy cases and maps them to fixed YES and NO instances of the promised target class (examples below). Binary budget issue disappears on remaining inputs, so the output order O(|V(F)|+|E(F)|) is polynomial.

Build A by adjoining one universal vertex u to F, and construct G=A⊔K_k on disjoint labels c_1,...,c_k for the complete component. This is exactly the construction of Bai et al. Theorem 1.2 proof, with input preprocessing above. We show

  F admits at most k edge-covering cliques
  iff G admits a bipartite exact-distance square root
  iff G admits a triangle-free exact-distance square root.

If an edge cover B_1,...,B_s (s≤k) exists, pad to k by repeating one clique (F has an edge), or use empty extra sets. Construct H bipartite with parts V(F)∪{u} and {c_i}: add u-c_i for all i; add x-c_i precisely when x∈B_i. Then:

- x,y∈V(F), x≠y, share an H-neighbor iff some B_i contains both. By clique property and edge covering, exactly iff xy∈E(F).
- u,x∈V(F) share some c_i, since every x has an incident edge of F and the cover contains that edge.
- every pair c_i,c_j shares u.
- cross-part pairs share no neighbor in bipartite H.

Each same-part pair sharing a neighbor is a genuine distance-two pair because no H-edge within a part. These statements verify E_2(H)=A⊔K_k. H is bipartite, hence triangle-free.

Conversely suppose H is any triangle-free root of G. The structural lemma applies because A is connected and k≥2, so H has exactly the allowed bipartite parts. Define B_i=N_H(c_i)\{u}. Since neighbors of c_i form a clique in E_2(H), B_i is a clique of F, possibly empty or singleton. Every edge xy of F is a G-edge, hence x,y have a common H-neighbor c_i in the opposite part, so x,y∈B_i. Omitting empty sets gives at most k cliques covering edges. No assumption that u is adjacent in H to every c_i was used in reverse; one could normalize to that by adding those cross edges without altering E_2(H), because u is already universal in A and C complete in G.

Fixed YES instance: A=K3 and C=K2, whose root is K_{3,2}. Fixed NO instance: A consists of a universal u joined to three disjoint edges and C=K2. The lemma forces a bipartite root, whose two neighbor cliques in the three-edge graph cannot cover all three independent components. Both have exactly the promised components. This covers all preprocessing branches and establishes polynomial Karp reduction.

Thus the complexity question is answered affirmatively at its full stated scope by a new forced-bipartiteness lemma applied to the original authors' reduction. ∎

## Immediate generality and limits

For any fixed graph class C with all bipartite graphs contained in C and C contained in the triangle-free graphs, the same reduction is valid verbatim; if membership in C is polynomial-time decidable, its exact-distance square-root recognition is NP-complete. This follows since every candidate root for the constructed instances belonging to C is forced bipartite, and the YES witness is bipartite. E.g. forbidding additional fixed odd cycle lengths beyond triangles does not alter hardness, if those are subgraph or induced-subgraph restrictions. No separate novelty claim for this immediate implication.

This does not claim hardness for connected *target* graphs, planar roots, girth ≥5 roots, ordinary square roots, or arbitrary root classes lacking the bipartite inclusion. The source's unrestricted exact-distance-root polynomial algorithm is unaffected because allowing triangles invalidates the common-neighbor implication crucial to the lemma. The original bipartite hardness and its construction are credited in full; the added structural lemma answers the larger triangle-free class left explicitly open.
