# No-clique-separator graphs still obstruct perfect partitions: bounded-clique-deletion robustness

Candidate mathematical result, 27 December 2026; independent mathematical and priority audit needed. No public repository edits, no Lean claim.

## 1. Exact source and earlier theorem credited

David R. Wood, 2024 Barbados Graph Theory Workshop, **Problem 38**, source PDF maintained by Tung H. Nguyen, p9, https://people.maths.ox.ac.uk/nguyent/2024bbd.pdf. Earlier same exact question, MATRIX–IBS Structural Graph Theory Downunder III 2023 open-problem proceedings, **Problem 21.1**, p16, https://dimag.ibs.re.kr/home/cook/wp-content/uploads/sites/14/2023/04/Open_Problems_Matrix_IBS_2023-10.pdf. Wood asks whether every graph with no clique separator admits a partition into connected induced bipartite subgraphs whose quotient is perfect. He explicitly notes that a fixed c-colourable bound on parts instead of bipartite would remain interesting. The 2024 problem is not the original unrestricted Reed–Seymour question, which was already disproved; the extra no-clique-separator hypothesis is central.

Scott, Seymour, Wood, *Bad news for chordal partitions*, J. Graph Theory 90 (2019) 5–12, DOI10.1002/jgt.22363, arXiv:1707.04964v2 (11 April 2018), direct https://arxiv.org/pdf/1707.04964. Their Theorem 3 proves unrestricted perfect-quotient partition obstruction, their Theorem 4 gives an arbitrary quotient forbidden-graph obstruction, and Lemmas 5 and 8 provide the precise clique-interface and inductive construction we extend below. They explain earlier application to Hadwiger near-linear colouring. Their actual construction relies on clique interfaces which may be clique separators; we do not claim novelty for that construction or the unrestricted counterexample. The new step is making the inductive statement robust to deleting an arbitrary bounded-clique induced subgraph, then adding mutually nonadjacent universal-to-old-core vertices to remove all clique separators. This also handles arbitrary fixed connectivity and any fixed per-part clique bound.

Pre-investment conventional targeted primary search for Wood Problem 38, MATRIX–IBS Problem 21.1, no-clique-separator perfect partitions and clique separators in Bad News for Chordal Partitions found the source and the 2018 unrestricted prior, not the exact extra-hypothesis solution. Current David Wood publication page https://davidwooddavid.github.io/publications.html inspected by search, no exact follow-up identified. Live repository code search exact 1707.04964 and "Barbados Problem 38" returned no files and broad "clique separator perfect partition" only unrelated files. Direct specialist registry search should be separately checked before public novelty claim; hosted aiXiv and Left to Solve direct search endpoints generally returned inaccessible, and negative conventional searches do not establish priority.

## 2. Statement

All graphs finite and simple. A connected partition is a partition of the vertex set into nonempty parts inducing connected subgraphs. Its simple quotient has a vertex per part and an edge iff there exists an original edge between the parts. A clique separator is a clique whose removal disconnects the graph. A perfect graph has no induced odd hole (in particular no induced C5).

**Theorem.** Given integers b>=1, t>=2 and q>=1, there exists a finite graph G with no clique separator and vertex connectivity at least q, such that for every connected partition P of G with clique number of every part at most b, the quotient contains every graph on t vertices as an induced subgraph.
In particular take b=2, t=5, q=1: every connected partition into bipartite induced subgraphs has an induced C5 in its quotient, hence no perfect quotient is possible. This gives a negative answer to both named source questions. More generally for any fixed c>=1, choosing b=c excludes all perfect-quotient partitions into c-colourable connected induced parts. Also, for any proper hereditary class C of quotient graphs, choose a graph H outside C and t>=max(2,|H|); every capped-clique connected partition quotient contains an induced copy of H, hence lies outside C.

The proof is constructive, but the sizes are not optimized. No assertion of new Hadwiger chromatic bounds, bounded degree, fixed minor exclusion, or polynomial construction size is made.

## 3. Standard interface lemma (Scott–Seymour–Wood Lemma 5)

Let A be an induced subgraph of F such that the neighborhood in A of every outside component of F-V(A) is a clique. Given a connected partition P of F, restricting each part to A and discarding empty intersections gives a connected partition P_A of A, and its quotient is the induced subgraph of F/P indexed by parts intersecting A.

Proof: any path within one part between vertices in A can have its outside excursions replaced by the edges between their A endpoints, since those endpoints lie in the common outside component's clique neighborhood. Thus each nonempty intersection is connected. If two distinct parts intersect A and are adjacent in the larger quotient, their union induces a connected subgraph; its intersection with A is connected by the same argument. Since it is the union of the two disjoint nonempty intersections, some edge connects the intersections. The reverse implication is immediate as A is induced. This proves exact equality of both quotient adjacencies and nonadjacencies. The lemma applies equally after any vertex deletion: each surviving outside component lies in an old outside component, and its surviving neighborhood lies in the old clique, hence remains a clique. This hereditary interface observation is the place where bounded-clique deletion can be incorporated without creating spurious quotient edges.

## 4. Robust induced-universal alternative (extension of SSW Lemma 8)

Fix c>=0. Write G(k,t,r;c) for a finite graph, to be constructed for all k,t,r>=1, satisfying the following statement:

For every vertex subset S with clique number omega(G[S])<=c, and every connected partition P of G-S, at least one of:
(A) G-S contains a clique of size kr, intersecting r distinct parts of P in k vertices each;
(B) the quotient (G-S)/P contains every graph on t vertices as an induced subgraph;
(C) one part contains a clique of size k+1.

The c=0 case is the earlier SSW Lemma 8 (with empty deletion set). We prove the robust version by exactly specifying modifications and verifying survival of every step. Induct first on k+t and then on r. Throughout, attach a copy on new vertices disjoint from the old graph and from other attached copies; no edges between distinct attached copies unless explicitly stated. All copies get the same graph parameters and the property holds for every deletion set satisfying clique cap c.

### Base t=1

Take G=K_(c+1). At most c vertices of this clique may be removed, so at least one vertex survives. Any partition has nonempty quotient and (B) holds. This works for every k,r.

### Base k=1, t>=2

Take G=K_(r+c). At least r vertices survive. If any part contains two vertices, (C) holds. Otherwise any r surviving vertices form a clique in r distinct parts, giving (A). This works for every r.

### General r increment at fixed k,t

Assume k,t>=2 and r>=2. Let A=G(k,t,1;c), B=G(k,t,r-1;c), both known at smaller r. For every k-clique C_0 of A attach a fresh copy B_C0 of B, with all its vertices adjacent to every vertex of C_0 and no other old vertex. Let G be their union with A.

Given S and P as in the robust property, restrict P to A-S using the interface lemma: every outside component is contained in an attached copy and its surviving neighborhood lies in a clique C_0-S. The deletion restricted to A has clique number at most c. Induction for A therefore gives (B) or (C), which lift to G-S (induced quotient restriction exact), or (A) with r=1, a surviving k-clique C contained in some part P0.

The attached copy B_C was created for this particular C in original A. If P0 meets B_C-S, then its k-clique C together with any such new vertex gives (C), since all new vertices are complete to C. Otherwise no part meeting B_C-S can meet the remainder of G-S: any path between them must pass through C, all of which lies in P0. Therefore its parts are contained entirely in B_C-S, their restrictions are genuine connected partitions, and their quotient is the corresponding induced subgraph of the full quotient. Apply induction B with its restricted deletion (clique number <=c). If (B) or (C), lift directly. Otherwise we obtain a clique of size k(r-1) across r-1 distinct parts in B_C-S, all distinct from P0; adjoining C gives (A) with exactly r parts. This finishes all r>=2 given the base r=1 at these k,t.

### General r=1 at fixed k,t>=2

Use the smaller-k or smaller-t robust statement. Let B=G(k,t-1,1;c), n=|V(B)|, and enumerate all 2^n subsets of V(B) in any fixed order S_1,...,S_(2^n). Let A=G(k-1,t,2^n;c). For every ordered collection (C_1,...,C_(2^n)) of disjoint (k-1)-cliques in A whose union is a clique, attach a fresh copy B_C of B. For each i join every vertex of C_i to every vertex in the copy of subset S_i in B_C, and to no further vertices of that copy. Include all such ordered collections, so no orientation/order issue. No other edges from B_C to A or between copies.

Given S and P, use the interface lemma to restrict to A-S: every outside component's neighbors lie in a surviving subset of the clique union C_1 union ... union C_(2^n), so exact induced quotient. A induction yields (B), which lifts, or its (C) giving a k-clique in one part, which is our (A) for r=1. Otherwise A induction yields a surviving clique intersecting 2^n distinct parts P_i in (k-1)-cliques C_i. These are actual original A cliques, none deleted. So the corresponding ordered attached copy B_C was created.

If some vertex in B_C-S adjacent to C_i lies in part P_i, that part contains K_k and yields (A). Otherwise no P_i can meet B_C-S: a path from C_i to any new vertex entering B_C-S must pass through the surviving boundary clique C_j for some j. A part P_i contains none of C_j for j different from i. Thus its last step before entering B_C-S would be from C_i to a neighbor in P_i, excluded by assumption. This reasoning is unaffected by vertex deletions, since no additional entry edges are created. Every part meeting B_C-S is then fully contained there, by the same boundary path argument, and its quotient is induced inside the full quotient.

Apply induction B to B_C-S with restricted deletion, again clique number <=c. Its (A) or (C) yields our (A) or (C), respectively. In the other case its quotient contains every (t-1)-vertex graph induced. Let T be an arbitrary t-vertex graph and v any one vertex of T. Choose t-1 parts of the copy B_C-S inducing T-v in its quotient. Among them let Q_1,...,Q_d denote precisely the parts corresponding to neighbors of v in T. Their vertex union is a subset of the surviving B_C-S, and hence the copy of some S_i in original B_C (the enumeration included every subset of original B, not merely surviving vertices). By definition C_i is adjacent in B_C exactly to this union. We must check full part P_i, which may contain other old vertices or vertices of other attached copies, creates no extra adjacency to the selected t-1 parts. No part meeting B_C-S meets outside it; only old boundary vertices in the C_j have edges to B_C, and P_i contains exactly C_i among the boundary clique union (all vertices of each other C_j are in the distinct P_j). Other attached copies have no edges to B_C. Hence P_i in full quotient is adjacent exactly to the selected neighbor parts, and nonadjacent to all remaining selected t-1 parts. It is distinct from them. Together they induce T. Since T was arbitrary, this gives (B).

This completes the lexicographic induction: smaller k+t gives A and B needed for r=1, then r increment gives all r. The graph is finite at every step because the number of cliques, ordered clique collections, and subsets is finite. The entire proof handles every deletion S of bounded clique number simultaneously, without choosing the graph after S is known. No bound on |S| or chromatic number is required. This is the substantive robustness extension, not an invocation of the unrestricted theorem after deletion.

## 5. Remove clique separators and enforce connectivity

To prove the theorem, set h=max(2,q), k=b+1, c=max(q,h(b-1)). Let A=G(k,t,1;c) from Section 4. Add a stable set U of h new vertices, each complete to all of A and with no edges to each other. Put G=A join U.

First A has more than c vertices: else its whole vertex set would have clique number <=c and could be deleted, violating all alternatives in the empty graph (k,t>=2). Thus |A|>c>=q. Also A is not complete. Indeed, with S empty and singleton partition of A, (A) and (C) are impossible for k>=2, so (B) requires the quotient A to contain every t-vertex graph induced, including the edgeless graph of order t>=2. That would be impossible for a complete graph. Thus A has at least two nonadjacent vertices.

For any clique C in G, it contains at most one vertex of U (since U stable of size h>=2), so U-C is nonempty. Since A is noncomplete, C cannot contain all its vertices, so A-C also nonempty. All surviving old and new vertices are joined across these two nonempty sets, and G-C is connected. Therefore no clique separator exists. Also removing fewer than q vertices, even without clique restriction, leaves at least one vertex of U (size>=q) and at least one of A (size>q), hence leaves a connected graph. This gives vertex connectivity at least q. We do not need a claimed exact connectivity.

Consider any connected partition P of G, each part with clique number <=b. Remove every part that meets U. Let S be the set of removed old vertices of A. There are at most h such parts. Since every part meeting U contains at least one vertex complete to all of its old vertices, its intersection with A has clique number at most b-1: a b-clique of old vertices plus a hub would violate the cap. Every clique in S has at most b-1 vertices in each removed part, hence clique number of A[S] is at most h(b-1)<=c. This is true even if such a part contains several new vertices, and does not assume the old-vertex intersections are connected. The remaining parts form an actual connected partition of A-S: none contains any new vertex, their induced graphs have not changed, and their pairwise quotient adjacencies/nonadjacencies are unchanged because quotient edges depend only on edges between their own vertices, not paths through deleted parts. Thus the remaining quotient is an induced subgraph of G/P.

Apply Section 4 robust statement to A-S with r=1. Alternative (A) would require a (b+1)-clique inside a part; (C) a yet larger clique. Both violate the assumed part cap b. Therefore (B) holds: the remaining quotient and hence the original quotient contains every t-vertex graph induced. This establishes the theorem.

For the named perfect-quotient problem, b=2 permits every bipartite induced connected part, and t=5 forces an induced C5 which has chromatic number three and clique number two, so the quotient is not perfect. For a fixed c-colourable bound on parts use b=c. The construction is even an atom (connected with no clique cutset), arbitrarily highly vertex connected if chosen q. No statement excludes small separators which are not cliques.

## 6. Audit boundaries

The central credited prior is SSW Lemmas 5 and 8, arXiv:1707.04964v2, JGT 2019. The novel deduction is stronger quantifier robustness under bounded-clique deletions and nonadjacent hub completion. Direct source Problem 38 and Problem 21.1 are precisely the extra no-clique-separator question. Check that every restricted partition really remains connected and all desired quotient nonedges survive, including copy boundaries and arbitrary deletion, and check cases t=1, k=1, r=1, c=0. Check no clique separator survives added nonadjacent hubs even if a proposed separator includes hubs or all old vertices. The argument does not rely on deleting only a bounded number of vertices or on a conjectured hereditary property of arbitrary partitions. No claim of a new obstruction to original unrestricted Reed–Seymour theorem, no separate named count for workshop renumberings, no arXiv or external submission.
