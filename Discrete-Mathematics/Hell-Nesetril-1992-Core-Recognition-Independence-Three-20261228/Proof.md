# Core recognition with independence number three: a reduction answering the 1992 complexity question

Proof theorem; two subsequent independent audits passed (see accompanying audit files). Original source: Pavol Hell and Jaroslav Nešetřil, *The core of a graph*, Discrete Mathematics 109 (1992), 117–126, DOI [10.1016/0012-365X(92)90282-K](https://doi.org/10.1016/0012-365X(92)90282-K), Section 4, final paragraph after Theorem 9; [publisher record](https://www.sciencedirect.com/science/article/pii/0012365X9290282K), [scan with the question](https://www.academia.edu/93618979/The_core_of_a_graph), [OpenAIRE source record](https://oamonitor.ireland.openaire.eu/national/search/publication?pid=10.1016%2F0012-365x%2892%2990282-k). The paper proves polynomial-time recognition when the independence number is at most two, and asks the complexity at independence number three. This is not a new claim at independence number two. The construction below answers the stated next case, even for connected simple graphs.

## Theorem

Recognizing whether a connected finite simple graph of independence number exactly three is a core is coNP-complete. Equivalently, recognizing whether such a graph admits a nonidentity retraction onto an induced subgraph is NP-complete. The reduction gives graphs in which any proper retraction removes exactly two thirds of the variable vertices (retaining exactly one third), with a fixed additional guard overhead, and the proper retractions are in bijection with tripartite triangle factors of the padded input.

Recall that a graph is a core iff every endomorphism is an automorphism. Any noninjective self-homomorphism of a finite graph has a proper retraction as some positive power: its iterated image stabilizes at a proper subset and its action on this subset is a permutation, so take a sufficiently large exponent divisible by that permutation's order. The complement of core recognition belongs to NP by an explicit noninjective endomorphism certificate; testing the input's independence number exactly three or connectedness is polynomial, by enumeration of triples and quadruples. No promise complexity issue arises.

## Reduction source and padding

We reduce from balanced tripartite triangle partition: H0 has independent parts A0,B0,C0 of size n, and the question is whether there are n vertex-disjoint triangles covering every vertex. This is NP-complete, even under a regular tripartite restriction, by Ćustić–Klinz–Woeginger, *Geometric versions of the three-dimensional assignment problem under general norms*, Discrete Optimization 18 (2015), 38–55, Proposition 5.1, [DOI](https://doi.org/10.1016/j.disopt.2015.07.002), [arXiv:1409.0845](https://arxiv.org/abs/1409.0845), [publisher-copy PDF](https://pure.tue.nl/ws/portalfiles/portal/3926344/727891783477349.pdf).

First test whether both bipartite graphs A0–B0 and A0–C0 have perfect matchings. If either fails, return the seven-cycle C7 as the output graph G. This is a connected core of independence number three: a proper subgraph induced by a strict vertex subset of C7 is bipartite, so cannot receive a homomorphism from an odd cycle. The failed matching is a definite NO for the triangle factor.

Otherwise insert fresh dummy triples (a1,b1,c1), (a2,b2,c2), one vertex of each triple in each corresponding part. Let A,B,C denote the resulting parts, all of size t=n+2. Define a tripartite graph Hvar as follows.

* Keep all original edges and add each of the two dummy triangles.
* Add every edge from a1 to B and from A to b1.
* Add every edge from a2 to C and from A to c2.
* Add no other edges. In particular B–C has exactly its original edges plus b1c1 and b2c2.

The padded graph has a triangle factor iff H0 does. In fact no triangle in Hvar mixes original and dummy vertices. If its B–C edge is original, both B and C vertices are original. An auxiliary a1 has no original C neighbor, and a2 no original B neighbor, so its A vertex is original. If its B–C edge is auxiliary, it is b_i c_i. A real A vertex has only b1 and c2 as new neighbors, so cannot complete either auxiliary edge. The two dummy triangles themselves always provide a factor of the dummy part.

The bipartite A–B and A–C graphs satisfy strict Hall on the A side: for each nonempty proper S ⊂ A,

    |N_B(S)| > |S|,       |N_C(S)| > |S|.                     (1)

For the first, extend the prechecked A0–B0 matching by a1b1 and a2b2. If a1 belongs to S, then all B are neighbors. If not, b1 is a neighbor of all S but is not among the matched image of S. Likewise for A–C with a2 and c2. For S=A the respective neighborhoods are all B or C.

Two further properties are

    for every ab ∈ E(Hvar), a∈A,b∈B, some c∈N_C(a) is not adjacent to b;
    for every ac ∈ E(Hvar), a∈A,c∈C, some b∈N_B(a) is not adjacent to c.        (2)

For real a use c2 in the first assertion: b is either real or b1 and neither has c2 as a neighbor. For dummy a1 or a2 the A vertex sees both c1 and c2, whereas no B vertex sees both. Symmetrically the second assertion uses b1 if a is real (c real or c2), and otherwise both b1,b2. These assertions hold regardless of all original edges.

## Guard construction

Let M=6t+1. Adjoin five independent guard blocks P_0,...,P_4 of size M to Hvar, put all edges between P_i and P_{i+1 mod 5}, no other guard–guard edges. Join every B vertex to all P_0, every C vertex to all P_1, and add no other guard–variable edges. Call the resulting graph H and return G, the simple complement of H.

The triangle-free guard graph is a blow-up of C5. A single variable sees at most one guard block, which is independent; there is no triangle with two guards and a variable. The variable neighbors of a single guard are either all B, all C or empty, so there is no triangle with one guard and two variables. Therefore every H triangle is entirely within Hvar. This graph is tripartite, and an auxiliary triangle exists. Thus ω(H)=3 exactly, or equivalently α(G)=3. G is connected because its guard subgraph is a connected blow-up, with each original block a clique and edges between nonconsecutive types (the complement of C5 on the five types is C5); every variable has many guard neighbors in G. There are 5M+3t=33t+5 vertices and O(t²) explicit edges. All parameters and tests are polynomial.

## Retraction rigidity

Let f:G→G[R] be a retraction (fixing R pointwise). Call x moved when x is not in R. If x is moved to a fixed y, then xy is an H edge: otherwise the G edge would map to a loop. More generally every fiber f^{-1}(y) is a clique of H, hence has size at most three. In particular any target has at most two moved preimages.

There is another elementary necessary condition:

    moved x→fixed y, fixed z≠y, yz∈E(H)  ⇒  xz∈E(H).          (3)

Indeed if xz were a G edge then f(x)f(z)=yz would be a G edge, contrary to assumption. Everything in the rigidity proof uses this implication, not any extra preservation of nonedges.

### Lemma 1. Every guard is fixed, and no variable maps to a guard.

First rule out even a single guard→guard move. Let Y be the set of fixed guard targets receiving a moved guard preimage. Thus for y in Y some guard x moves to y, and xy is a guard edge in H. Every guard H-neighbor z of y is moved: if z were fixed then z is distinct from x and y, and (3) forces the guard triangle xyz, impossible. In particular Y is independent in the guard graph. If Y is nonempty it occupies s∈{1,2} nonadjacent guard block types; there cannot be three independent types of C5. The types neighboring these s types consist of at least s+1 distinct blocks: two blocks for s=1, three distinct blocks for s=2. Every vertex of these neighboring blocks is moved, hence at least (s+1)M guards are moved.

Each y in Y has at most one moved guard preimage, since the guard induced graph of H is triangle-free and each fiber is an H clique. Thus at most |Y|≤sM guards move to guards. At most 2·3t=6t guards move to variables, because there are only 3t variable targets, and at most two moved preimages per fixed target. These two counts imply at most sM+6t moved guards, contradicting (s+1)M>sM+6t. This proves no guard→guard move.

Consequently at most 6t guards are moved anywhere, so every block has at least one fixed guard. Suppose a variable x maps to a fixed guard y∈P_i. The latter is H-adjacent to a fixed guard in each of P_{i−1} and P_{i+1}, whereas x sees at most one guard block in H. Equation (3) gives a contradiction. Finally if a guard x maps to a variable y, the H edge xy forces y in B and i=0, or y in C and i=1. In either case choose a fixed z∈P_i. This z is not x because x moves. Then yz is an H edge and xz not an H edge, contradiction to (3). All guards therefore are fixed.

### Lemma 2. The only possible moves are B→A and C→A.

By Lemma 1 every move is between variables. Each moved x→fixed y demands xy∈E(Hvar), so the pair lies in distinct parts. Also (3), with every guard fixed, implies that the set of guard types H-adjacent to y is a subset of that for x. The three profiles are empty for A, {0} for B, {1} for C. The only nontrivial inclusions are the ones stated. In particular A is pointwise fixed.

### Lemma 3. Either all B move bijectively onto A or none do, and likewise for C.

Let T⊆A be the targets receiving moved B vertices. Fibers are H cliques, hence each such target receives exactly one moved B vertex (B is independent in Hvar). Thus |moved B|=|T|. If a∈T and b→a moves, any H neighbor b'∈B of a must be moved: if fixed, b'≠b and (3) demands the absent edge bb'. Consequently N_B(T)⊆moved B. If T is nonempty and proper, this contradicts (1). Thus T empty or all A, with the corresponding bijective movement. The same proof for C finishes the lemma.

### Lemma 4. A proper retraction moves all B and all C.

By Lemmas 1–3, a proper retraction moves at least one of the two parts in full. If B moves and C is fixed, pick any b→a. We have ab∈E(Hvar). Property (2) supplies c∈C with ac an H edge but bc absent, contradiction to (3). The C-only case is symmetric. Thus both parts move bijectively onto A.

## Equivalence and size

If a proper retraction exists, by Lemma 4 and the clique-fiber property each a receives one b and one c, and {a,b,c} is an Hvar triangle. The bijections partition Hvar into t triangles, implying the input H0 has a factor.

Conversely, given a triangle factor of Hvar, fix all guards and all A, and map each B,C vertex to its triangle's A vertex. Any G edge between two variables has endpoints in distinct triangles (each triangle of Hvar is independent in G), and maps to distinct vertices of A, which is a clique in G. A G edge joining a variable to a guard maps to an edge because every A vertex is adjacent to every guard in G. A guard–guard edge is fixed. Thus the map is a proper retraction. Its image is G[A∪P_0∪...∪P_4]. If this image were not a core, composing its proper retraction with this retraction would produce a proper retraction of G omitting some guard or A, contrary to Lemmas 1–2. Its core order is therefore 5M+t=31t+5. In a NO instance where padding was performed, G itself is a core of order 33t+5. The proof of bijection between proper retractions fixing their image and padded triangle factors follows directly: each fiber determines the triangle and conversely. No counting complexity claim is needed.

This proves the reduction to noncore recognition; NP membership and complementation prove the theorem. The same result applies to recognition on graphs with independence number at most three, and is consistent with the existing polynomial algorithm at independence number at most two. We do not assert any coloring or homomorphism classification beyond this source question.

## Scope and preliminary priority gate

The exact source question and Theorem 9 were located in the printed primary scan, not inferred from generic core complexity. General coNP-completeness of recognizing cores and the α≤2 polynomial algorithm are credited to the original Hell–Nešetřil paper. The present restriction is the next threshold and the five-block guard plus strict-Hall padding supplies the new proposed proof. The adjacent theorem for α=2 was independently rediscovered during scouting and discarded as exact prior. Triangle partition hardness is cited, not claimed.

Current preliminary gates: direct live WRS archive search (13,749 papers visible) for exact publisher PII 0012365X9290282K yielded 0; core recognition yielded 11 unrelated matches; 2-bicritical yielded one unrelated match; unretractive yielded 0. Direct live Project Diderot core recognition search no papers. Current internal repository commit searches for core recognition, Hell + Nešetřil, independence number three all zero. Conventional current searches for core recognition with independence number three / alpha three / co-tripartite and exact title found original source and general recognition but not the restriction's answer. These are bounded checks, not an exhaustive priority guarantee. Independent mathematical and further prior cold audits required before any release; no claim of external peer validation.
