# A word-representable tensor product of two non-word-representable graphs

Candidate answer to Alshammari Problem 5.4 and the remaining half of Kitaev–Lozin Problem 7.2.5. 26 December 2026. Independent internal mathematical audits passed; broader priority remains provisional. Prior existence of non-word-representable graphs of arbitrary girth is credited; the refinement here is equality of girth and chromatic number and the tensor-product parity construction.

## 1. Source and theorem

Nawaf Alshammari, *On the Word-Representability of Tensor Product Graphs*, arXiv:2609.20881v1 (16 September 2026), https://arxiv.org/html/2609.20881v1, §1.2 and §5, Problem 5.4, explicitly asks whether the tensor product of two non-word-representable graphs can be word-representable. The paper identifies this as the remaining undecided case of Problem 7.2.5 from S. Kitaev and V. Lozin, *Words and Graphs*, Springer, 2015. The source gives examples of products of two non-word-representable graphs that are non-word-representable, and asks for the opposite possibility.

For simple undirected graphs G,H, the tensor/direct/categorical product G×H has vertices (x,y) and edges when both corresponding coordinate pairs are edges. We use exactly this product, not the Cartesian or strong product.

**Theorem 1.** For every odd integer k≥5 and every integer ℓ>k, there exist finite connected non-word-representable simple graphs G,H with

girth(G)=χ(G)=k,  girth(H)=χ(H)=ℓ

such that G×H is word-representable. In fact it is the cover graph (undirected Hasse diagram) of a finite partial order, and is connected. The factors can individually have arbitrarily large orders. Thus the source's Problem 5.4 has an affirmative answer, and in particular there exist connected non-word-representable factors of girth 5 and 6 whose tensor product is word-representable.

The proof uses the following refinement of known high-girth non-word-representability.

**Theorem 2.** For each integer k≥4, there exists a finite k-partite graph with girth exactly k and no semi-transitive orientation, and its chromatic number is exactly k. More precisely, every total vertex ordering has an induced k-cycle x_1,...,x_k appearing in increasing order around that cycle (the final edge closes x_k to x_1).

This refinement is convenient because Halldórsson–Kitaev–Pyatkin (2016), Proposition 11, gives word-representability when girth is strictly larger than chromatic number. Thus the equality case in Theorem 2 is the smallest possible chromatic number for non-word-representability at this girth, and allows the parity separation in Theorem 1.

## 2. Orientation framework and old results

A word-representable graph is one whose adjacency is encoded by alternation of pairs of letters in a word over its vertices. We use the established characterization of Halldórsson, Kitaev and Pyatkin: a finite simple graph is word-representable iff it has a semi-transitive orientation. Such an orientation is acyclic, and for a directed path x_1→...→x_t, t≥3, if the endpoints are adjacent then the path vertices must induce a transitive tournament (every x_i→x_j present for i<j). An acyclic orientation having no edge joining the endpoints of any directed path of length at least two is in particular semi-transitive; in that case the unoriented graph is exactly the cover graph of the partial order defined by reachability.

Hefty, Horn, Muir and Owens, *Word-Representable Graphs: Orientations, Posets, and Bounds*, Electron. J. Combin. 31(4) (2024), #P4.2, DOI 10.37236/12806, https://www.combinatorics.org/ojs/index.php/eljc/article/download/v31i4p2/pdf/, Theorem 6 already establishes non-word-representable graphs of arbitrary girth. Their method invokes the oriented Ramsey threshold for a consistently oriented path with endpoint edge closing a cycle, followed by a high-girth intersection argument; it does not demand a k-partite host or chromatic number exactly k. We do not claim their theorem anew. Our proof takes a restricted random multipartite model and forces a monotone cycle in all total orders, not in arbitrary orientations. This suffices since only acyclic orientations can be semi-transitive. The k-partite restriction is key to the product proof.

## 3. Random multipartite host with robust transversal cycles

Fix k≥4. Choose a real ε satisfying 1/k<ε<1/(k−1), and a constant a=1/(100k²). Let the random graph X_n have vertex parts V_1,...,V_k, each of size n. No edges lie within a part; all pairs of vertices in different parts are independent edges with probability p=n^(−1+ε). Its chromatic number is at most k.

We prove that with probability tending to one the following property holds simultaneously for every ordering (V_{σ(1)},...,V_{σ(k)}) of the parts and every choice of sets A_i⊆V_{σ(i)} of size at least an:

(P) There exist x_i∈A_i such that x_i x_{i+1} are edges for 1≤i<k, and x_kx_1 is an edge.

Fix the permutation and one choice of subsets. For each tuple x=(x_1,...,x_k)∈∏A_i, let E_x be its set of k cycle edges and let I_x be the indicator that all those edges are present. The sets E_x are distinct for distinct tuples: every vertex part occurs exactly once in the tuple, so its unique cycle vertex determines that coordinate. All cycle edges are allowed interpart edges. Let X=Σ_x I_x. Then

μ=E X=(∏|A_i|)p^k≥a^k n^(kε),  and μ≤n^(kε).

Use the standard Janson lower-tail bound for indicators requiring independent Bernoulli coordinates to all be present. With Δ the sum of E[I_x I_y] over ordered distinct pairs x≠y for which E_x∩E_y≠∅, it gives

P(X=0)≤exp(−μ²/[2(μ+Δ)]).

The exact factor 2 is immaterial here. We now bound the entire dependency sum, not just single-edge overlaps.

Given distinct tuples sharing at least one edge, let their common edge set, viewed in the first cycle, have t edges and c nonempty connected components. Because they are distinct, it is a proper subgraph of a cycle, hence a union of disjoint paths, with t+c vertices. Here 1≤t≤k−1 and c≥1 (some combinations might be impossible, which only improves an upper bound). For any specified proper nonempty subset of the k cycle positions, the number of ordered pairs of tuples sharing exactly those edges is at most n^(2k−t−c): choose the first tuple in ≤n^k ways, then at least the t+c coordinate vertices of the other are forced, leaving at most k−t−c free choices of ≤n each. Extra shared isolated vertices would only decrease this count. The common-edge positions are well-defined because edges between successive pairs of distinct planted parts have distinct part-pair labels for k≥4, and the two tuples use the same fixed cyclic part ordering.

For such a pair the joint indicator has expectation p^(2k−t). Therefore its type's total contribution divided by μ² is at most

a^(−2k)n^(−t−c)p^(−t)=a^(−2k)n^(−c−εt)≤a^(−2k)n^(−1−ε).

Summing over the finitely many subsets of cycle positions gives a constant C=C(k,a) such that Δ/μ²≤C n^(−1−ε). Also μ/μ²=1/μ≤a^(−k)n^(−kε). Consequently

P(X=0)≤exp(−c_0 n^b),  b=min(kε,1+ε)>1,

where c_0 depends only on k,a,ε. This bound is uniform over all permutations and all chosen subsets of the indicated sizes. There are at most k!·2^(kn) such choices; multiplying by this count still gives o(1), since b>1. This proves (P) simultaneously.

The expected total number Y of simple cycles of lengths 3 through k−1 in X_n is

E Y≤Σ_{s=3}^{k−1}(kn)^s p^s ≤C_k n^((k−1)ε)=o(n).

By Markov's inequality Y≤n/4 with probability tending to one. Thus for sufficiently large n there exists a realization satisfying (P) and Y≤n/4. Delete one vertex from each originally occurring cycle of length <k (a vertex chosen repeatedly is deleted just once), obtaining G'. At most n/4 vertices total are deleted, so each planted part still contains at least 3n/4 vertices. No short cycle remains; any such cycle would have been an original one containing a deleted vertex. Furthermore property (P) continues to hold for subsets A_i chosen within the remaining vertices, since the original property applied to these exact subsets and the guaranteed cycle uses no vertex outside them. In particular G' is a k-partite graph of girth at least k, with robust transversal k-cycles.

## 4. From robust transversal cycles to all-order obstructions

Consider any total ordering of V(G'). Split this linear list into consecutive blocks each of size at most m=⌊n/(4k)⌋, taking blocks of size m except possibly the last. For n large, m≥n/(5k)>0, and the total number of blocks is at most ceil(kn/m)≤5k²+1.

Call a block good for a planted part if it contains at least an vertices of that part. The vertices of a given part lying in blocks not good for it number less than (5k²+1)an<n/10. That part has at least 3n/4 remaining vertices, so more than n/2 of them lie in good blocks. Each block contains at most m≤n/(4k) vertices of any particular part. Hence every part has at least k good blocks (indeed more than 2k).

Choose one good block for each of the k parts, with distinct chosen blocks. This is possible greedily because when choosing the block for any part at most k−1 blocks have previously been chosen, and each has at least k available choices. Sort these chosen blocks along the linear order, giving a permutation σ of the parts. For the i-th block take A_i to be its vertices belonging to its chosen part V_{σ(i)}. All |A_i|≥an and every vertex of A_i precedes every vertex of A_{i+1}. Property (P) supplies a cycle x_1x_2...x_kx_1 with precisely x_i∈A_i. Its vertices occur in increasing order, and because G' has no cycle of length <k and k≥4, it has no chord (any chord would split the simple cycle and create a shorter cycle of length ≥3).

Every acyclic orientation is induced by some total topological ordering of its vertices. In that order the cycle just constructed is oriented x_1→x_2→...→x_k with also x_1→x_k. The cycle is chordless and k≥4, so the induced orientation on these vertices is not a transitive tournament. This violates semi-transitivity. Since the order was arbitrary, G' has no semi-transitive orientation.

Moreover G' has a k-cycle, by (P) or by the order argument, so its girth is exactly k. Its chromatic number is precisely k: it has a proper k-coloring by the planted parts, while a proper coloring with at most k−1 colors, ordered by color levels, would yield an acyclic orientation with every directed path of length at most k−2. The all-order result yields a directed path of length k−1 in this very orientation, contradiction. This completes Theorem 2. It also gives a direct elementary proof of this equality case, rather than assuming an upper bound on the chromatic number of earlier unrestricted orientation-Ramsey hosts.

If a graph decomposes into connected components, a semi-transitive orientation exists precisely when one exists on every component (combine those orientations; directed paths remain within components). Thus some connected component of G' is non-word-representable. Its girth is at least k and χ≤k. For a proper coloring with χ<k, or for girth>k, the color-order orientation has no shortcut: any directed path and endpoint edge would supply a simple cycle of length at most χ. This would be semi-transitive, contradiction. Hence this connected non-word-representable component also has girth=χ=k. This proves existence with connectivity, which is the only extra feature needed in Theorem 1.

## 5. Odd-girth separation in the tensor product

We prove a general observation.

**Lemma.** Suppose k=2r+1≥5 is odd. Let G be any finite simple graph of chromatic number at most k and girth at least k, and let H be any finite simple graph with no odd cycle of length at most k. Then G×H has a semi-transitive orientation with no adjacent endpoints of any directed path of length at least two.

Choose a proper k-coloring c of G (unused colors permitted). Orient every edge between (x,y) and (x',y') from the one with lower c-value in its first coordinate toward the one with higher c-value. They cannot have the same first-coordinate color because x and x' are adjacent in G. This strictly increasing integer value along directed edges makes the orientation acyclic. A directed path of L edges has L≤k−1, and its first-coordinate sequence x_0,x_1,...,x_L is a path of distinct vertices in G, since their colors strictly increase.

Suppose L≥2 and the product path's endpoints are adjacent. Then in G the projected path together with its endpoint edge is a simple cycle of length L+1. The girth assumption forces L+1≥k. Coupled with L≤k−1, this requires exactly L=k−1. On the H coordinate, the sequence y_0,y_1,...,y_L is a walk of length L (repeated vertices allowed); the endpoint edge supplies a closed walk of length L+1=k, which is odd. Every odd closed walk contains an odd simple cycle of length at most its length: if a vertex repeats before closure, split the walk at two occurrences into two shorter closed walks, one of odd length since their total is odd, and iterate; the terminal odd closed walk has no repeated internal vertices and is a simple cycle (a loop is excluded by simplicity). This contradicts the odd-cycle assumption on H. Therefore no directed path of length≥2 has adjacent endpoints.

This proves the lemma and gives the promised cover graph interpretation. Define a strict partial order on the finite product vertices by directed reachability. Acyclicity makes this relation a strict partial order; add equality to obtain its reflexive version. Each oriented edge is a cover relation, as any intermediate comparable vertex would yield a directed path of length≥2 with adjacent endpoints, forbidden. Conversely any cover relation is an edge: reachability is realized by a directed path, and if its length≥2 an intermediate path vertex prevents the relation from being a cover. Thus the graph is exactly the undirected Hasse diagram.

Apply the lemma to the connected non-word-representable graph G of girth=χ=k from §4 and to another from the same theorem with parameter ℓ>k. The latter graph H has girth ℓ and therefore no odd cycle of length at most k. This proves Theorem 1. Both G and H themselves cannot be bipartite, since bipartite graphs admit a semi-transitive orientation by orienting all edges across the bipartition, or simply because χ≥4. The factors are connected by construction. Their tensor product is connected too: in connected nonbipartite graphs, any prescribed pair of vertices can be joined by walks of both parities (insert a walk to an odd cycle, traverse it and return), and by arbitrary larger lengths of the same parity (insert backtracking on an incident edge). Thus there exist same-length walks in the two factors between any respective starting and ending vertices, which lift synchronously to a walk in the product.

Finally, adjoining any number of pendant vertices at a single fixed vertex of either connected factor preserves connectivity, girth, and the chromatic number ≥4. It preserves non-word-representability because an induced subgraph of a word-representable graph is word-representable (delete other letters from a representing word), so the original induced non-word-representable graph remains an obstruction. The lemma then applies to all enlarged factors. Consequently the theorem yields families with arbitrarily large orders, not just a single existence instance.

## 6. Prior work, exact scope and limits

Horace Dong’s adjacent work on Problems 5.1–5.3 is separately recorded in [Lean Pool](https://trough.jackmccarthy.org/roadmap/lean-pool/part-01/05-combinatorics/part-04/index.html) and the [linked proof note](https://github.com/Horace-Maxwell/ai4math-results/blob/65dd8899dfe1abf289282f141222057d5593ca02/papers/wordrep-tensor/note.pdf). Its stated results concern non-word-representability of specified odd wheel/Mycielski products, not the existential affirmative Problem 5.4 addressed here. Those adjacent results are not claimed.

- S. Kitaev and V. Lozin, *Words and Graphs*, Springer (2015), Problem 7.2.5, as cited by the primary Alshammari source. That source already answers its other cases and gives tensor products of two non-word-representable factors which remain non-word-representable. No claim is made to those earlier parts.
- M. M. Halldórsson, S. Kitaev and A. Pyatkin, *Semi-transitive orientations and word-representable graphs*, Discrete Appl. Math. 201 (2016), 164–171, https://www.sciencedirect.com/science/article/pii/S0166218X15003868 . The orientation characterization and Proposition 11 (girth strictly exceeding chromatic number implies WR via a color orientation) are classical prior and credited. The product parity argument extends that color-orientation mechanism.
- Z. Hefty, P. Horn, C. Muir, A. Owens, cited in §2. Their Theorem 6 already constructs high-girth non-WR graphs; our k-partite equality refinement and tensor combination use only acyclic orientation orders. Their Theorem 4 on random graphs is prior, not claimed anew. See the actual primary Theorem 6 and proof, pp.6–8 printed of that article.
- Standard Janson inequality used in §3, e.g. Janson–Łuczak–Ruciński, *Random Graphs*, Wiley, 2000, Theorem 2.14; equivalently the lower-tail form with distinct ordered dependent pairs as stated. Only elementary cycle counting in the multipartite independent edge model is specific to our construction.

Conventional title, exact Problem 5.4, tensor/direct-product, girth, and non-word-representability searches on 26 December 2026 located the source, older high-girth and orientation results, but no exact prior affirmative solution to the tensor-product question in the returned results. Exact repository source-ID search 2609.20881 returned zero. Specialist archive access was not available for this audit, so there is no assertion of a comprehensive priority gate or first discovery. The source is recent, the original book question is from 2015, and the theorem answers exactly the remaining yes/no question for finite simple graphs. It does not settle the separate Problems 5.1–5.3 about particular wheel and Mycielski factors. The factors are existential through a finite random model (which can be converted to exhaustive deterministic search), not claimed to be small explicit examples nor computationally efficient constructions.
