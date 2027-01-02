# Exact counting acyclic parity orientations: a sharp planar subcubic bipartite threshold

## Theorem
For a finite simple undirected graph G and specified set T of its vertices, let A(G,T) count acyclic orientations whose vertices of odd indegree are exactly T. Computing A is #P-complete under polynomial-time Turing reductions, already for simple planar bipartite graphs of maximum degree three in which every vertex outside T has degree two, and with any prescribed fixed lower bound on girth (under polynomial-time Turing reductions). The direct nonplanar perfect-matching reduction is a one-query metric reduction. In contrast, on graphs of maximum degree at most two, A can be computed in linear graph operations and polynomial bit complexity.

The reduction from counting perfect matchings in simple cubic bipartite graphs is a single call, with known factor 2^n. No hardness of the decision problem is claimed: exact counting is distinct from deciding existence.

## 1. Proof of hardness
Use the #P-completeness of counting perfect matchings in simple 3-regular bipartite graphs [DL, Theorem 6.2]. Let H be such a graph with n vertices. Construct G as follows.

For each vertex v of H introduce three different port vertices p(v,e), one for every incident edge e. Put these three ports on a triangle and subdivide each of its three edges once, introducing three distinct interior vertices. Put all six vertices of this gadget in T.

For each edge e=uv of H introduce a new vertex y_e adjacent to p(u,e) and p(v,e), and to no other vertices. Put y_e outside T. There are no further vertices or edges.

The graph is simple, bipartite with the ports on one side and the subdivision and transfer vertices on the other side, and subcubic. Every port has degree three and every remaining vertex has degree two. The construction has size linear in n. All gadgets are disjoint except for their prescribed transfer connections, so connectivity is equivalent to connectivity of H.

Every internal subdivision vertex has odd indegree, hence exactly one incoming and one outgoing edge. Each subdivided triangle edge is therefore oriented as a directed path between its two ports. Each transfer vertex y_e has even indegree, hence is either a source or a sink. Define z_e=1 if y_e is a source and 0 otherwise. Each incident port receives exactly z_e incoming edges from its transfer vertex. No directed cycle can contain a source or sink, so acyclicity is equivalent to none of the directed-path triangles being a directed cycle.

At each vertex v, number its ports cyclically 1,2,3. Let x_i be 1 if the directed path from port i to port i+1 is clockwise and 0 otherwise; indices are modulo three. The internal indegree of port i is x_{i-1}+1-x_i, whose parity is 1+x_{i-1}+x_i in F_2. Since this port is in T, its required parity is equivalent to

    z_{e_i}=x_{i-1}+x_i  in F_2.                       (1)

The three right-hand sides sum to zero. Conversely, every even-parity triple z determines exactly two triples x, the two related by global bit complement. The triangle is cyclic exactly when every x_i is equal, or equivalently when the triple z is zero. Thus an acyclic orientation requires exactly two of the three z bits at every original vertex to be 1. Every such assignment realizes exactly two permissible local orientations.

Consequently, the zero-valued edges form a perfect matching M of H; conversely every perfect matching specifies all transfer orientations uniquely and gives exactly two independent choices in each triangle. All resulting orientations are acyclic because no directed cycle traverses any transfer vertex and no local triangle is cyclic. The multiplicity is exactly

    A(G,T)=2^n #PM(H).                                (2)

This proves #P-hardness under a polynomial-time metric reduction, dividing the returned integer by 2^n. The bits are polynomial since A≤2^{|E(G)|}. Membership in #P follows by guessing exactly one orientation bit per edge, testing parity at each vertex and acyclicity by a topological sort. If a connected-input oracle is used, apply the reduction separately to each component of H and multiply; this gives connected-query Turing hardness without a claim of connected-input metric hardness.

## 2. Degree at most two

Each connected component is an isolated vertex, path or cycle. An isolated vertex is feasible exactly when it is outside T. For a path (indeed every tree), orient the edge at a leaf uniquely to satisfy the leaf's prescribed parity, remove the leaf, and subtract that edge's indegree contribution from the adjacent vertex's prescribed parity modulo two. Continue until the final isolated vertex. This gives one orientation if feasible and zero otherwise; all tree orientations are acyclic. This procedure is linear.

For a simple cycle, select either direction of one edge, propagate around the cycle by the same unique parity rule at each subsequent vertex, and test the last vertex for consistency. Each of the two initial choices yields at most one orientation; exclude it if every edge is directed cyclically in one direction. Thus the exact answer is computed by at most two linear passes. Multiply the answers for separate components, including the empty graph convention A=1. The count has at most |E(G)|+1 bits, so multiplication incurs polynomial total bit complexity.

## 3. Source and scope

[DL] P. Dagum and M. Luby, Approximating the permanent of graphs with large factors, Theoretical Computer Science 102 (1992), 283–305, Theorem 6.2 (pp. 298–300), explicitly establishes #P-completeness for 3-regular bipartite graphs. A directly readable copy including the proof is https://www.academia.edu/113097708/Approximating_the_permanent_of_graphs_with_large_factors . Its regularization also yields simple graphs; our use only requires its exact #P-hardness, not a parsimonious correspondence.

[GPS] Sylvain Gravier, Matthieu Petiteau and Isabelle Sivignon, Note about the complexity of the acyclic orientation with parity constraint problem, Discrete Applied Mathematics 389 (2026), 83–91, DOI 10.1016/j.dam.2026.03.013; https://arxiv.org/html/2504.20935v2 . Their Problem 1 and Theorem 1.2 concern decision, including partially directed inputs, not this exact counting problem. The existing repository manuscripts Gravier-Petiteau-Sivignon-Arbitrary-Parity-Subcubic-Deterministic-Orientation-20261225 and GravierPetiteauSivignon-KiralySzegedy-AcyclicParityOrientations-FixedParameterExcessStarRank-BlockwiseBinaryCut-20270102 already prove deterministic decision algorithms. They are antecedents to the counting-versus-existence distinction, not results claimed here. Jaime Nistal, Deterministic Parity-Constrained Acyclic Orientations of Subcubic Graphs: An Alternative Exposition (December 31, 2026), https://conjectures.nist.al/results/subcubic-parity-orientations/ , explicitly credits Blake Stone's December 25 proof and gives a separate exposition of that deterministic decision algorithm. It is not an exact counting theorem.

Current-screen scope: exact counting acyclic parity orientations, dual-critical configurations and related terms screened in the current literature and WRS/AIRR at 09:05 UTC January 2, 2027 (14,045 and 5,368 records respectively); no exact match surfaced. Own canonical tree at 526e505b explicitly checked, including both existing deterministic papers, which contain no #P, parsimonious, counting, or split classification result. The deterministic algorithm was independently rediscovered but stopped as an exact duplicate; it is not part of this candidate theorem. The planar strengthening below uses an additional known counting antecedent.

## 4. Planarity at the sharp degree threshold

Use the Boolean symmetric arity-four Holant signature

    f=[1,0,1,0,0].

This is the function accepting exactly assignments of Hamming weight zero or two. Its partition function on a plane 4-regular multigraph H (loops contribute two incidences) is

    Z_f(H)= sum_{w:E(H)→{0,1}} product_{v∈V(H)} f(w restricted to its four incidences).

The following known result applies directly, without a new Holant dichotomy. Cai, Fu, Guo and Williams [CFGW, Lemma 2.28] show that a quaternary signature with redundant signature matrix and nonsingular compressed signature matrix is #P-hard on planar graphs. Their §2.1 explicitly permits loops and parallel edges. Their matrix conventions for a symmetric signature yield

          [1 0 0 1]                  [1 0 1]
          [0 1 1 0]                  [0 2 0]
    M_f = [0 1 1 0],   tilde M_f =  [1 0 0].
          [1 0 0 0]

The middle rows and columns agree, as required, and the compressed determinant is -2. Thus evaluating Z_f is #P-hard under polynomial-time Turing reductions. All graphs in this single-signature problem have arity four at every vertex, hence are 4-regular with loops counted by incidence. The source's actual §2.7, Definitions 2.26–2.27 and Lemma 2.28 establish the stated criterion and the compression (middle rows averaged, middle columns summed); no tractability exception should be separately checked.

Transform H exactly as in Section 1, now replacing each vertex by a four-port cycle whose four edges are subdivided once with new odd-target vertices. Each incidence (including both incidences of a loop) has its own distinct port. Attach even-target transfer vertices for all H edges using the corresponding two ports. Mark all ports odd. The same argument applies with indices modulo four: internal indegree parity is 1+x_{i-1}+x_i; the transfer-source bit z_e must equal x_{i-1}+x_i. A cyclic vector x is forbidden, so the accepted z vectors at every vertex have even positive Hamming weight, namely two or four. Conversely each such z vector has exactly two preimages x; both are nonconstant and hence produce no directed cycle in that gadget. The transfer vertex for an edge has one bit, shared between both incident ports. Setting w_e=1-z_e transforms the accepted Hamming weights into two or zero, precisely f. No directed cycle meets any transfer vertex, whether its two ports belong to different gadgets or to the same gadget.

Therefore, for every plane 4-regular multigraph H,

    A(G,T)=2^{|V(H)|} Z_f(H).                           (3)

The output G is simple even if H has loops or parallel edges: each H incidence has its own port, each transfer is a new vertex, and its two neighboring ports are distinct. Each cycle itself has at least four ports and distinct subdivision vertices. In particular, even if two ports from a loop are consecutive around the cycle, the transfer and the internal subdivision vertices are different, so there are no parallel edges. The bipartition and degree bound are exactly as before.

For planarity, take disjoint small vertex discs in a plane embedding of H and arrange the four ports on each boundary in the cyclic order of the input incidences. Join consecutive ports around the boundary slightly inside the disc, subdividing each such arc with its odd-target vertex. Outside the discs retain each edge corridor and subdivide its arc with an even-target transfer vertex. Loops have two distinct ends on the same disc, and parallel edges have disjoint corridors; the drawing creates no crossings. The result is a simple plane graph. The explicit cyclic incidence order is given by the planar signature grid or obtained by a polynomial-time planar embedding algorithm, since f is symmetric.

Equation (3) is a one-query metric reduction from the planar Holant evaluation problem. Composing it with the known hardness of that problem proves #P-completeness under polynomial-time Turing reductions on simple planar bipartite subcubic graphs. Membership in #P was proved in Section 1. Connected-query hardness follows by multiplicativity over components, using the same reduction on each component.

## 5. Arbitrarily large girth

The planar strengthening, and separately the direct cubic-bipartite reduction, remain valid with any specified fixed finite girth lower bound g. Replace each edge of G by a path of an identical odd length L≥max(1,g). Give every new internal vertex odd target and retain the old targets. Every degree-two new vertex must have indegree exactly one, so the entire path is oriented consistently from one endpoint to the other. There is a unique extension of each old orientation and conversely a unique projection. The contribution to the indegree of each old endpoint is unchanged. A directed cycle exists in the extension if and only if one exists in the original: projection contracts the directed paths, and a directed cycle in the old graph expands to one. Thus the count is unchanged exactly. All new vertices are degree two and odd-target. Subdivision preserves simplicity, planarity, subcubic degree and connectivity; odd length preserves the old bipartition. Each cycle of the new graph is a subdivision of an old cycle, multiplying its length by L. Therefore the girth is at least g, treating forests as having infinite girth, and the construction size remains linear in |G| for fixed g (indeed polynomial for unary g). 

[CFGW] Jin-Yi Cai, Zhiguo Fu, Heng Guo and Tyson Williams, FKT is Not Universal — A Planar Holant Dichotomy for Symmetric Constraints, Theory of Computing Systems 66 (2022), 143–308, DOI 10.1007/s00224-021-10032-1, actual open full text https://link.springer.com/article/10.1007/s00224-021-10032-1 . See §2.1 for graph domain and Turing hardness, and §2.7 Definitions 2.26–2.27 and Lemma 2.28. The exact antecedent is the nonsingular compressed-matrix criterion, not a new proof of its Holant hardness.


## Verification receipt (final)
Director, prior and discovery independently reconstructed the mathematical 13,205-byte version, including the planar and girth strengthening, and returned HARD with no gap. Subsequent editorial changes corrected GPS names and title and credited the actual December 31 Nistal alternative exposition. Exact standalone diagnostic AcyclicParityOrientationCounting-LocalCycleHolantExactDiagnostic-20270102.js (1,881 bytes) checked every local bit pattern of cycle lengths 3 through 8 and the global factors on K4, K3,3, the cube, Petersen graph, octahedron, doubled triangle, loop pair and single vertex with two loops; all checks passed. Direct actual CFGW §2.1 and Lemma 2.28 and Dagum–Luby Theorem 6.2 were verified by the director. Fresh exact January 2 09:20 UTC web searches found the current deterministic Nistal exposition (explicitly crediting Stone), the original GPS decision paper and adjacent literature, not this counting theorem. Scoped novelty only; not formal verification or external referee review.
