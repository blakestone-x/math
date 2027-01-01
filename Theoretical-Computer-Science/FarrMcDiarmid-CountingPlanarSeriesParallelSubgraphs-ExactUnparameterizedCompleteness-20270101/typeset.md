# Counting planar and series-parallel subgraphs: the Farr–McDiarmid questions

Blake Stone — January 1, 2027

## Abstract

Farr's 1986 thesis, in its joint-work section with McDiarmid, asks for the complexity of counting planar subgraphs and of counting series-parallel subgraphs. We prove that both problems are #P-complete under polynomial-time counting reductions, even when the supplied host is simple and bipartite. The proof uses a two-level integer radix encoded by even subdivisions: a single unweighted subgraph-count query recovers the coefficient counts with designated edges required to be present. Joining a graph to two adjacent apices then makes planarity equivalent to the retained original edges being a linear forest; its top-edge-count coefficient counts Hamiltonian paths. Joining to one apex makes series-parallelness equivalent to the original edges being a forest, whose total count is the classical hard Tutte evaluation (2,1). The same result holds whether subgraphs are encoded by edge sets alone or by both vertex and edge sets, including separately chosen isolated vertices. Consequences include every fixed positive bound on treewidth, every fixed orientable genus bound, and the exact counts of cactus and outerplanar subgraphs. Outerplanarity requires a distinct full-subdivision characterization rather than a false edge-subdivision invariance assumption. The older parameterized edge-subgraph results and classical forest-counting theorem are credited and distinguished.

## 1. Exact historical questions and statements

In Graham Farr, *Topics in Computational Complexity*, DPhil thesis, University of Oxford (1986), §2.4, printed p.52 (PDF p.57), after Corollary 2, the author asks about the complexity of counting planar subgraphs or series-parallel subgraphs of a graph and explicitly records both as open. The section credits joint work with Colin McDiarmid, most published in their 1985 article *The complexity of counting homeomorphs*, Theoretical Computer Science 36, 345–348. The scanned primary thesis is available from [Oxford](https://ora.ox.ac.uk/objects/uuid%3Aad3ed1a4-fea4-4b46-8e7a-a0c6a3451325), and the exact page is [here](https://files01.core.ac.uk/download/pdf/29739414.pdf#page=57). Their immediately preceding result counts minimal nonplanar and minimal non-series-parallel subgraphs, a different predicate. In particular the series-parallel convention in that section is exclusion of a subdivision of K_4 (their Corollary 2(5)), not a specified two-terminal construction.

A graph here is finite, simple and undirected. For a property P let

    Edge_P(G)= #{A ⊆ E(G): (V(G),A) satisfies P}.

For the variant counting all subgraphs, let

    Sub_P(G)= #{(U,A): U ⊆ V(G), A ⊆ E(G[U]), (U,A) satisfies P}.

There is no quotient by graph isomorphism. These are ordinary exact binary-output integer counting problems, with no parameter restriction on the number of retained edges. Series-parallel means K_4-minor-free, equivalently no K_4 subdivision; equivalence follows because K_4 is subcubic (a minor model of a subcubic graph can be converted to a topological-minor model by taking minimal connecting trees in the branch sets).

**Theorem 1.** Both Edge_P and Sub_P are #P-complete under deterministic polynomial-time Turing counting reductions, already on simple bipartite host graphs, for each of:
* P = planar;
* P = series-parallel (K_4-minor-free).

The hardness transformations from the corresponding classical source counting functions below each use only one exact oracle query and deterministic polynomial-time integer postprocessing. Thus the conclusion does not require polynomially many interpolation evaluations of the target function. We use the conservative Turing-completeness convention for the overall complexity claim, since the classical hard source theorems are stated under counting reductions.

**Theorem 2.** The same conclusion holds for cactus graphs and outerplanar graphs, and for any fixed integer k≥1 when P is treewidth at most k; and for any fixed integer g≥0 when P is embeddability in a closed orientable surface of genus g (equivalently orientable genus at most g). In the special case k=1 this is the classical forest-counting problem, not a new hardness claim; g=0 and k=2 are the cases of Theorem 1.

Membership in #P in each case is immediate from guessing an edge mask (or a vertex mask and a compatible edge mask) and using a deterministic polynomial-time recognition algorithm. The polynomial algorithms for planarity, cactus blocks and outerplanarity are classical; for fixed treewidth use Bodlaender's theorem [B], and for fixed surface embeddability use Mohar's theorem [M]. All vertices and edges are labelled by their input positions, so there is exactly one accepting computation per counted choice.

## 2. A one-query radix lemma for properties stable under subdivision and attaching forests

Call a graph property P path-and-leaf invariant if subdividing any edges, adding or removing isolated vertices, and attaching a path at one of its endpoints to an existing vertex all preserve P in both directions. The last operation allows arbitrary finite disjoint path components as well, by attaching paths to new isolated vertices. Planarity, K_4-minor-freeness, treewidth at most k≥2, and fixed orientable genus bounds have this invariance. For planarity and genus it follows by insertion/removal of vertices on arcs and drawing trees in a small neighborhood of their attachment points. For K_4-minor-freeness it follows equally from exclusion of K_4 subdivisions: an internal vertex of degree at most two cannot be a branch vertex, and a path component attached at just one endpoint cannot participate in a subdivision of a 2-connected minimum-degree-three graph. For treewidth we give a separate explicit verification in §5.

**Lemma 2.1 (two edge classes).** Let P be path-and-leaf invariant, let H=(V,E) be a simple graph, and partition E into mandatory edges D and free edges F. Write b=|D|, m=|F|, M=b+m. Given one oracle value Edge_P(H') on a polynomial-size simple bipartite graph H' obtained solely by subdividing H, one can compute the complete list

    a_j = #{A ⊆ F : |F\A|=j, (V,D∪A) satisfies P},   0≤j≤m.

**Proof.** Choose positive even integers l and L with

    l ≥ M+2,   L ≥ lm+M+2.

For example choose the least even integers meeting the displayed bounds, increasing to at least two if necessary. Subdivide each edge of F into a private path of length l (number of edges), and each edge of D into a private path of length L. All interior vertices are new and pairwise distinct across paths. Let H' be the resulting graph. Since every path length is even, assign all original vertices to one bipartition class and color successive new vertices alternately. Thus H' is simple and bipartite, regardless of the original H. Its number of edges ml+bL and vertices are polynomial in |V|+M.

For any edge subset B of H', record the subset A_H of original edges for which the entire corresponding path is retained. The fully retained paths form a subdivision of (V,A_H). A path that is not fully retained consists of disjoint retained intervals; each such interval meets at most one original endpoint. Thus these incomplete paths contribute only paths attached at one endpoint to a former vertex and isolated path components and vertices. By invariance,

    (V(H'),B) satisfies P  if and only if  (V,A_H) satisfies P.   (1)

For a retained original edge there is exactly one choice of its full path. For a missing original free edge there are W=2^l−1 choices of a proper subset of its path edges. For a missing original mandatory edge there are Z=2^L−1 choices. The choices for different original paths are independent.

Let c_{ij} count those edge subsets A_H satisfying P which omit i mandatory and j free edges. Equation (1) gives the exact integer identity

    Edge_P(H') = Σ_{i=0}^b Z^i Σ_{j=0}^m c_{ij} W^j.      (2)

In particular 0≤c_{ij}≤2^M<W and, more strongly,

    0≤ Σ_{j=0}^m c_{0j}W^j ≤ 2^M W^m < 2^{M+lm} < Z.   (3)

The last inequality follows from L≥M+lm+2. Taking (2) modulo Z therefore recovers exactly Σ_j c_{0j}W^j. Its ordinary base-W digits are c_{0j}=a_j, with no carries by c_{0j}<W. (The case m=0 simply uses the sole constant digit.) The query answer has at most ml+bL+1 bits, and l,L,W,Z and all divisions require polynomial bit operations. This is a single exact query, and no randomized rounding or floating arithmetic is used. QED.

The distinction between the two edge classes is material. A univariate size count does not by itself force every designated edge to remain. The large second radix removes every term with even one missing mandatory edge, irrespective of the number of missing free edges.

## 3. Planarity: adjacent double apex and linear forests

A linear forest is a graph whose connected components are paths (allowing single vertices).

**Lemma 3.1.** For every simple graph X, its join with an adjacent pair K_2 is planar if and only if X is a linear forest.

**Proof.** Write u,v for the two new adjacent vertices, both adjacent to every vertex of X. If X contains a cycle, contract edges of that cycle until it is a triangle; the two apices and the triangle then form a K_5 minor. Planar graphs are closed under edge contractions and subgraphs, so the join is nonplanar. If a vertex x of X has three distinct neighbors y_1,y_2,y_3, the join contains a K_{3,3} subgraph with part {u,v,x} opposite {y_1,y_2,y_3}, by discarding any additional edges. Again it is nonplanar. Thus planarity forces no cycle and maximum degree at most two, which is exactly being a linear forest.

Conversely order the vertices of X by listing each component path along its own order and concatenating these lists. Its edges are then a subset of the edges of the path P_n on the whole ordered vertex set (n=|V(X)|). The join K_2+P_n is planar: for n=1 start with the planar triangle u,v,x_1; recursively insert x_{j+1} in the triangular face u,v,x_j and join it to the three boundary vertices. This produces exactly the desired graph and leaves a triangle u,v,x_{j+1} for the next insertion. For n=0 only the edge uv remains. Since every subgraph of a planar graph is planar, the join with X is planar. QED.

Now take any simple n-vertex graph G with m edges. The computational source is the number HP(G) of undirected Hamiltonian paths with paths counted as edge sets, for n≥2; equivalently one half the number of oriented Hamiltonian vertex orders. This is the classical #P-hard counting problem [V79]; the specified-endpoint version also suffices, because adding private degree-one leaves at the two distinct specified endpoints makes the unspecified Hamiltonian paths precisely the extensions of those paths, with no orientation multiplicity if counted as edge sets. For the usual n=0,1 cases the answer is trivial. If m<n−1, return zero directly.

Form H=K_2+G. Let D consist of the edge uv and all 2n edges from the apices to G. Let F=E(G). For every A⊆F,

    (V(H),D∪A) planar  ⇔  (V(G),A) a linear forest

by Lemma 3.1. Lemma 2.1 applied with P=planar gives all coefficients a_j. Since a forest on n vertices has n−c edges where c is its number of components, a linear forest with exactly n−1 edges has exactly one component and is a Hamiltonian path. Therefore

    HP(G)=a_{m−(n−1)}.                                      (4)

This is a deterministic polynomial-time single-query metric reduction from the hard Hamiltonian path count to the planar edge-subgraph count, on a simple bipartite host. Note that the host itself is not asserted planar; that would make every edge subset planar and the count trivial. The host is bipartite solely by even subdivision, which does not erase the planarity obstructions of a fully retained path.

## 4. Series-parallel graphs: a single apex and forests

**Lemma 4.1.** For every simple graph X, its join with a single universal vertex is K_4-minor-free if and only if X is a forest.

**Proof.** If X contains a cycle, contract it to a triangle and keep the universal apex, giving a K_4 minor. If X is a forest, root each nontrivial component, and attach successive tree vertices to the apex and their tree parents. More explicitly a width-two tree decomposition consists of a bag {a} for the apex, a bag {a,r} for each root r attached to this central bag, and one bag {a,p,x} for every parent-child tree edge p→x, attached to the corresponding bag for p (or its root bag). This covers all vertices and edges and each vertex's bags form a connected subtree. A graph of treewidth at most two has no K_4 minor: minors do not increase treewidth and tw(K_4)=3. The explicit decomposition therefore certifies series-parallelness. QED.

Use the same original graph G, form H=K_1+G and designate all n apex edges mandatory, all original edges free. Then

    (V(H),D∪A) series-parallel ⇔ (V(G),A) is a forest.

Lemma 2.1 yields all counts a_j, hence their sum equals the number of spanning-vertex forest edge subsets of G. This classical function is exactly T_G(2,1). To see the identity directly, write the Tutte rank expansion

    T_G(x,y)=Σ_{A⊆E(G)} (x−1)^{r(E)−r(A)}(y−1)^{|A|−r(A)}

where r(A)=|V|−c(V,A). At (2,1), a term contributes one if |A|=r(A), i.e. A is acyclic, and zero otherwise. Here a zero exponent means the value 1 even at the base zero. The #P-hardness of the evaluation at (2,1) is the classical Jaeger–Vertigan–Welsh theorem [JVW90], an antecedent expressly credited. The bipartite case of the Tutte dichotomy was also established by Vertigan–Welsh [VW92]; thus there is no new forest-counting claim. Equivalently if the classical input convention permits multigraphs, one can first discard loops (never in a forest) and subdivide each nonloop edge into a private even path of common length l; the forest analogue of (2) then recovers all coefficient counts on simple bipartite hosts. This last reduction also works for arbitrary finite loopless multigraphs, since private internal vertices keep all paths separate and contraction recovers parallel edges.

This gives the single-query reduction from the known hard forest function to the desired series-parallel subgraph count. This finishes the edge-set form of Theorem 1.

## 5. Two uniform consequences

### 5.1. Any fixed positive treewidth bound

For a nonempty graph X and any integer s≥0,

    tw(K_s+X)=s+tw(X).                                      (5)

For the upper bound, append all s clique vertices to every bag of a tree decomposition of X. For the lower bound, take any tree decomposition of the join, and associate to each vertex the nonempty subtree of decomposition nodes whose bags contain it. The s clique subtrees have a nonempty common intersection T_0 by the Helly property for subtrees of a tree. For any vertex x of X, its subtree meets every clique subtree, because it is adjacent to each clique vertex. Helly implies its intersection with T_0 is nonempty. The same applies simultaneously to the two subtrees of each edge xy of X, because they also intersect each other. Restrict the tree decomposition to the connected subtree T_0 and delete the s clique vertices from every bag. Every X vertex and X edge is still covered and vertex connectivity follows from intersecting subtrees. Thus this is a tree decomposition of X whose width is at most the original width minus s. For s=0 take T_0 to be the entire tree. This proves (5).

For k≥2, form H=K_{k−1}+G with all clique and join edges mandatory. For any retained A of original edges, (5) implies tw(H_A)≤k exactly when tw(G_A)≤1, i.e. G_A is a forest (for n≥1). The fixed-treewidth property is path-and-leaf invariant for k≥2. Indeed tw cannot increase when taking minors; and replacing any edge xy by a path preserves the bound k by adjoining a chain of bags of size at most three to a bag containing x and y. Concretely if the new path is x=z_0,z_1,...,z_l=y, adjoin bags {x,z_i,z_{i+1}} for i=l−1,l−2,...,0, omitting repeated vertices. Attach the first to the xy bag and attach each next to its predecessor. This covers the path, retains connectedness of bags of x,y and of every new vertex, and uses width≤2. The old bags can remain; a tree decomposition is allowed to contain endpoints of deleted edges. Attached paths and separate path components can be added with bags of size at most two, as can isolated vertices with singleton bags. Taking minors gives the reverse implication for subdivisions and attachments. Lemma 2.1 therefore applies, recovering the forest count in one query. The case k=1 is classical [JVW90,VW92]; treewidth≤0 would, by contrast, have only the empty edge subset, and is trivial.

### 5.2. Every fixed orientable genus

Orientable genus is additive over disjoint components [BHKY62]. A fixed graph of genus exactly g is the disjoint union of g copies of K_5: K_5 is nonplanar and embeds in the torus (it is a subgraph of the toroidal embedding of K_7, or can be embedded by resolving one crossing of the usual one-crossing K_5 drawing using a handle). For g=0 use the empty graph. Given any H from the planar reduction, adjoin this fixed graph as separate components and designate all its edges mandatory in addition to the previous mandatory edges. Then the resulting retained graph has orientable genus≤g if and only if its H-part is planar. Genus bounds are path-and-leaf invariant, so Lemma 2.1 and (4) prove the required hardness for each fixed g. The recognition theorem [M] gives #P membership. We make no variable-genus or nonorientable-genus complexity claim here.

### 5.3. Cactus and outerplanar subgraphs: a different subdivision transfer

A cactus is a graph whose blocks are edges, cycles or isolated vertices; no edge belongs to two distinct simple cycles. Equivalently a cactus contains no theta subgraph, that is, three distinct internally vertex-disjoint paths between two distinct vertices. For the equivalence, if a two-connected block is not a simple cycle, choose a cycle in it. Either a chord is present, or some component off the cycle has paths to two distinct cycle vertices by two-connectivity, supplying an ear whose interior lies off the cycle. In either case the ear and the two arcs along the cycle form a theta. Conversely a theta has two cycles sharing an edge. This characterization applies to disconnected graphs component by component.

The cactus property is path-and-leaf invariant: subdivisions preserve whether an edge belongs to two cycles, and pendant paths or separate path components add no cycles.

**Lemma 5.2.** Let X be a simple graph, and let X' be obtained by subdividing every edge into a path of length at least two. Then X' is outerplanar if and only if X is a cactus.

**Proof.** If X is a cactus, so is its subdivision. Every cactus is outerplanar: recursively glue the natural outerplane embeddings of its individual cycle and edge blocks at their shared cut vertices in the block forest, keeping all vertices on the outer face. The disjoint components can be placed separately. Conversely if X is not a cactus, it contains a theta. After all edges are subdivided, each of that theta's three internally disjoint branches between its common endpoints has length at least two, even if it was initially a single edge. Each branch can be contracted to a two-edge path, giving a K_{2,3} minor. Outerplanar graphs cannot contain K_{2,3} as a minor, by the classical forbidden-minor characterization [CH67]. Thus X' is not outerplanar. QED.

**Lemma 5.3.** The join K_1+X is a cactus if and only if E(X) is a matching.

**Proof.** If two edges of X meet at x with other endpoints y,z, the cone contains the two triangles axy and axz (a is its apex) sharing ax. This violates the cactus condition irrespective of other retained edges. Conversely if E(X) is a matching, the cone consists of triangles axy for matching edges and pendant apex edges for unmatched vertices. These triangles share only their apex, so distinct cycles lie in distinct triangle blocks and no edge belongs to two cycles. QED.

Now choose an input graph G for counting perfect matchings, for which ordinary exact hardness is Valiant's permanent theorem [VP79]. If n is odd or m<n/2 the answer is zero. Form H=K_1+G, with all apex edges mandatory and original edges free. With P=cactus, Lemmas 2.1 and 5.3 recover all matching-size coefficients. Their sum is the total number of matchings, but for hardness it is enough to read the coefficient a_{m−n/2}, the number of perfect matchings. The known unweighted total matching hardness [J87] is independent prior and is not needed for this reduction.

For outerplanarity, use exactly the same subdivided host H' and lengths l,L from Lemma 2.1, but ask for Edge_outerplanar(H'). For any choice of retained path edges B, its complete original paths form a subdivision of the corresponding (V,A_H) in which EVERY original edge is subdivided at least once. All remaining pieces are attached paths or isolated path components, which can be added to an outerplane drawing without affecting outerplanarity. By Lemma 5.2,

    (V(H'),B) outerplanar ⇔ (V,A_H) a cactus.                (5a)

The same coefficient identity (2) therefore holds, with c_{ij} counting cactus original subsets. The same integer modulus and radix read the perfect matching coefficient. This proves both cactus and outerplanar hardness on simple bipartite hosts without asserting that outerplanarity itself is subdivision-invariant. Both classes admit polynomial-time recognition (block decomposition for cactus; forbidden minors or standard algorithms for outerplanarity), hence their edge-set counts are in #P. Both also have the leaf invariance required in §6.

## 6. Counting all vertex-and-edge subgraphs, not just spanning ones

Historical usage of subgraph can include isolated vertices that are chosen independently of the edge set. If isolated vertices are ignored in the encoding, then for all properties here the edge-set count already answers the question because adding isolated vertices does not change membership. The following argument handles even the more expansive ordinary convention.

**Lemma 6.1.** Suppose P is invariant under adding or removing isolated vertices and attaching leaves. Then Edge_P on simple bipartite graphs reduces by a single deterministic polynomial-time metric query to Sub_P on simple bipartite graphs.

**Proof.** Given a simple bipartite H with N vertices and M edges, attach t new private leaves to each original vertex, with t=3(N+M+2). Call this enlarged graph J. Each original vertex and its leaves are in opposite parts, so bipartiteness and simplicity are preserved. A subgraph of J has a restriction (U,A) to H. For each leaf of an original vertex in U there are exactly three possibilities: the leaf is absent; it is present but isolated; it is present and its incident edge is retained. For each leaf of an original vertex not in U there are exactly two possibilities: absent or present isolated. By the invariance assumption, all of these extensions satisfy P exactly when their restriction does. Thus

    Sub_P(J)=Σ_{(U,A) admissible} 3^{t|U|}2^{t(N−|U|)}.     (6)

Divide (6) by 3^{tN}. The terms U=V(H) sum to Edge_P(H) exactly. All other terms are nonnegative and their total is bounded by

    2^{N+M}(2/3)^t < 1.

Indeed (2/3)^3=8/27<1/2 so the choice of t as a multiple of three gives a bound <1/4. The factor 2^{N+M} bounds the number of possible vertex/edge masks. Taking the integer quotient by 3^{tN} therefore returns precisely Edge_P(H). The division is exact integer arithmetic and the numerator and denominator have polynomial bit lengths in the size of H. QED.

All the properties of Theorems 1–2 satisfy these invariances, including treewidth≤1. Compose Lemma 6.1 with the prior one-query reductions by constructing J directly from H' and using the single Sub_P oracle count to obtain Edge_P(H') before radix decoding. This proves both historical interpretations. Nothing assumes the target subgraph must be connected; the source question concerns all subgraphs satisfying the stated property.

## 7. Scope relative to later work

The new reduction counts all edge subsets without an input cardinality parameter. Roth–Schmitt–Wellnitz [RSW] establish parameterized #W[1]-hardness and ETH lower bounds for the number of fixed-cardinality edge-subgraphs satisfying many properties, including planarity and suitable minor-closed properties; this is direct important prior art, but their parameterized classification alone does not supply an ordinary polynomial-time #P reduction to the unweighted total count. We explicitly credit that work. Farr–McDiarmid's minimal-homeomorph counts likewise have a different object from the total planar or series-parallel counts. The present proof settles the literal two ordinary counting questions, with a single-query coefficient decoder and a restricted simple bipartite host. The same method should not be silently extended to all hereditary graph classes. In particular outerplanarity is not closed under arbitrary subdivision: subdividing the shared edge of two triangles in the diamond K_4−e gives K_{2,3}. The separate cactus-to-outerplanar transfer in §5.3 deliberately uses a fully subdivided graph, not subdivision invariance. The cactus and outerplanar variants are additional conclusions; the literal two 1986 questions are planarity and series-parallelness.

## Exact finite diagnostics

The accompanying standalone Node.js file `FarrPlanarSeriesParallelCountingDiagnostic.js` exhaustively checks the two apex equivalences on all labelled graphs with at most five vertices using explicit minor contraction and subgraph tests; the cone-cactus equivalence is independently tested by counting distinct cycles through each edge, and the fully subdivided outerplanar equivalence uses both forbidden minors on all labelled graphs with at most four vertices. Small labelled instances also check exact integer radix decoders and the leaf-extension identity. It reports `PASS apex minor equivalences: 2198 ; exact two-radix decoders: 22 ; leaf-floor identities: 11 ; cone cactus: 1099 ; fully subdivided outerplanar: 75`. This is a finite regression diagnostic, not a substitute for the proofs.

## References

[F86] Graham Farr, *Topics in Computational Complexity*, DPhil thesis, University of Oxford, 1986, DOI 10.5287/ora-o5pjpjbkm. [Actual thesis metadata and PDF](https://ora.ox.ac.uk/objects/uuid%3Aad3ed1a4-fea4-4b46-8e7a-a0c6a3451325); [printed p.52, §2.4](https://files01.core.ac.uk/download/pdf/29739414.pdf#page=57). Both ordinary counting problems explicitly open. [FM85] Graham Farr and Colin McDiarmid, *The complexity of counting homeomorphs*, TCS 36 (1985), 345–348, DOI 10.1016/0304-3975(85)90053-2. Prior minimal obstruction counting.

[V79] L. G. Valiant, *The complexity of enumeration and reliability problems*, SIAM J. Comput. 8 (1979), 410–421, https://www.math.cmu.edu/~af1p/Teaching/MCC17/Papers/enumerate.pdf . Classical Hamiltonian and path-counting complexity; we use ordinary exact hard Hamiltonian path counting under counting reductions. The actual Michael Thomas 2010 Hannover thesis, *On the Complexity of Fragments of Nonmonotonic Logics*, §6.3, Lemma 6.3.2 proof, printed p.78, [PDF p.92](https://www.thi.uni-hannover.de/fileadmin/thi/abschlussarbeiten/thomas-diss.pdf#page=92) explicitly records the specified-endpoint undirected Hamiltonian-path count as #P-complete under parsimonious reductions, citing Valiant. See also Masaki Yamamoto, *Approximately counting paths and cycles in a graph*, Discrete Appl. Math. 217 (2017), 381–387, DOI 10.1016/j.dam.2016.09.002.

[VP79] L. G. Valiant, *The complexity of computing the permanent*, Theoretical Computer Science 8 (1979), 189–201, DOI 10.1016/0304-3975(79)90044-6. The number of perfect matchings of a simple bipartite graph is exactly the permanent of its zero-one bipartite adjacency matrix. [J87] Mark Jerrum, *Two-dimensional monomer-dimer systems are computationally intractable*, J. Stat. Phys. 48 (1987), 121–134. Classical prior even planar total matching hardness; we instead reduce from the perfect matching coefficient. [CH67] G. Chartrand and F. Harary, *Planar permutation graphs*, Annales de l'I.H.P. Section B 3 (1967), 433–438. Classical forbidden-subdivision characterization of outerplanar graphs by K_4 and K_{2,3}; in particular the latter is a forbidden minor, equivalent here since both obstructions are subcubic.

[JVW90] F. Jaeger, D. L. Vertigan, D. J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Math. Proc. Cambridge Philos. Soc. 108 (1990), 35–53, DOI 10.1017/S0305004100068936. Its exact graph Tutte dichotomy includes the hard forest point (2,1). [VW92] D. L. Vertigan and D. J. A. Welsh, *The computational complexity of the Tutte plane: the bipartite case*, Combinatorics, Probability and Computing 1 (1992), 181–187. Prior bipartite forest hardness.

[RSW] Marc Roth, Johannes Schmitt and Philip Wellnitz, *Detecting and Counting Small Subgraphs, and Evaluating a Parameterized Tutte Polynomial: Lower Bounds via Toroidal Grids and Cayley Graph Expanders*, arXiv:2011.03433, https://arxiv.org/abs/2011.03433 ; includes classification for minor-closed graph properties and explicit parameterized planarity. This is not a claim of first parameterized hardness.

[B] Hans L. Bodlaender, *A linear-time algorithm for finding tree-decompositions of small treewidth*, SIAM J. Comput. 25 (1996), 1305–1317, DOI 10.1137/S0097539793251219.

[M] Bojan Mohar, *A linear time algorithm for embedding graphs in an arbitrary surface*, SIAM J. Discrete Math. 12 (1999), 6–26, DOI 10.1137/S089548019529248X.

[BHKY62] J. Battle, F. Harary, Y. Kodama and J. W. T. Youngs, *Additivity of the genus of a graph*, Bull. Amer. Math. Soc. 68 (1962), 565–568. The standard component additivity of orientable genus, used only for §5.2.

The broad own-repository searches for Farr–McDiarmid, planar subgraph counting, series-parallel subgraphs and apex linear forest found no matching result; the recent Pak spanning Hamiltonian-subgraph work counts a different property. A targeted current/historical search found the historical explicit open question and the credited parameterized results, but no direct matching ordinary total-count classification. The historical planar/series-parallel and fixed-width/genus statements were independently mathematically audited. The current, own and raw priority scope for these variants was checked, including refreshed WRS14,045 and AIRR5,174. The additional cactus and outerplanar results were independently reconstructed, and broad current and historical comparisons found no direct matching total-count theorem in the checked sources.
