# Two-cactus thickness is NP-complete and its exact partition count is #P-complete: four-port cycle synchronization

January 2, 2027.

## 1. Source, exact scope and theorem

Pin-Hsian Lee, Te-Cheng Liu and Meng-Tsung Tsai, *Determining the Outerthickness of Graphs Is NP-Hard*, ICALP 2026, LIPIcs 374, article 137, DOI 10.4230/LIPIcs.ICALP.2026.137, actual proceedings HTML https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.137/LIPIcs.ICALP.2026.137.html [LLT], Table 1 lists cactus thickness as polynomial at k=1, NP-complete for each fixed k≥3, and leaves its k=2 entry blank. Their Theorem 3 is the cited general k≥3 result for fixed proper topological-minor and 1-sum closed classes containing a triangle. Section 5 reports separately that they subsequently obtained NP-hardness of 2-OuterThickness; we credit that result as theirs, not ours. The fixed cactus case is the remaining blank entry addressed here. The accessible arXiv record 2602.07607v1 (7 Feb 2026) presents the k≥3 framework; the later outerplanar result is explicitly reported by the proceedings, regardless of repository version availability.

By a cactus we mean an arbitrary disjoint union of connected cactus graphs: every edge lies in at most one simple cycle. Equivalently a simple graph contains no theta subgraph, that is, three internally vertex-disjoint paths joining the same two distinct vertices. Equivalently the diamond K4 minus one edge is not a topological minor. A theta has at most one length-one path in a simple graph; smooth one path to length one and the other two to length two to obtain the diamond. Conversely an edge in two distinct cycles produces a theta: take a nonshared segment from one cycle between two distinct consecutive intersection vertices, and the two paths between its endpoints in the other cycle. These equivalences prove cactus recognition by block decomposition.

For a fixed graph class F, let N_F(G) denote the number of maps from E(G) to {0,1} for which both color classes, with all vertices retained, are in F. This is a labeled edge partition; the two colors may be empty. For monotone F the decision problem is exactly the two-cover problem in [LLT], since overlaps can be assigned to either side.

**Theorem 1.** It is NP-complete to determine whether a connected simple graph admits an edge partition into two cacti. Counting such labeled edge partitions is #P-complete under polynomial-time one-query metric reductions; the same is true of the unordered partition count. Thus for cactus thickness the fixed positive-k complexity dichotomy is P at k=1 and NP-complete at every fixed k≥2, closing the k=2 entry in [LLT].

**Theorem 2 (general fixed class).** Let F be a fixed decidable class closed under topological minors and 1-sums, containing C4 and not containing the diamond. Then existence of an edge partition into two F graphs is NP-hard, on connected simple graphs. Counting labeled partitions is #P-hard under one-query metric reductions. If membership in F is polynomial-time decidable these are respectively NP-complete and #P-complete. For example the theorem applies to cactus graphs with cycle length restricted to at most any fixed integer l≥4. It does not extend to arbitrary [LLT] classes merely containing C3, and does not claim a first result for outerplanar thickness. The exclusion of the diamond, not merely of K2,3, is necessary for the particular synchronization argument used below.

The source problems are Monotone 1-in-3 SAT (positive exact-one clauses of three distinct variables), NP-complete by Schaefer's classical Boolean satisfiability dichotomy, and its counting variant #P-complete by Creignou and Hermann, *Complexity of generalized satisfiability counting problems*, Information and Computation 125 (1996), 1–12, Theorem 4.3, actual source https://www.lix.polytechnique.fr/~hermann/publications/satcount.pdf#page=5 [CH]. Their explicitly printed reduction's four clauses have distinct variables. The exact positive planar antecedent Hunt, Marathe, Radhakrishnan, Stearns, *The complexity of planar counting problems*, SIAM J. Comput. 27 (1998), 1142–1167, arXiv:cs/9809017, Theorem 3.8 and Corollary 3.11 as printed, is also available, but planarity of the input formula is not needed for this reduction and no planarity of the output graph is claimed.

## 2. Fixed anchor framework (credited to LLT)

Fix F as in Theorem 2. In particular it is monotone, contains all trees, and permits adding isolated vertices: attach pendant edges by 1-sums and delete their edges. The same operation joins two F graphs by a bridge and then deletes the bridge, so disjoint unions stay in F.

We use the actual [LLT] Lemma 13 and Observation 15, now with k=2. They apply for every positive k in their statements. In this special case one can explicitly construct an edge-maximal H and compute the exact number of its partitions, eliminating any brute-force precomputation of a large constant graph.

Every F graph is a cactus since F excludes the diamond. On C vertices a cactus has at most 3(C−1)/2 edges: in each connected block tree every bridge adds one vertex and edge, every cycle of length l≥3 adds l−1 vertices and l edges. Summing over components proves the bound, including isolated components. Equality implies connectedness and that every block is a triangle. Consequently any graph with 3(C−1) edges and a two-cactus partition is already edge-maximal for two F colors whenever its partition belongs to F.

Define H0 on vertices 0,...,8 by the union of the following eight triangles (indicated by their vertex triples):
\[
A=(012,234,456,678),\qquad B=(047,257,358,136).
\]
The triangles are edge-disjoint; each of A and B gives a spanning triangle chain, i.e. consecutive triangles meet in one vertex and nonconsecutive triangles are disjoint. Since C4∈F and F is closed under topological minors, C3∈F; the two chains lie in F by 1-sums. Thus H0 has 24=3(9−1) edges and is edge-maximal.

For exact counting, every valid two-cactus partition of H0 must give two connected 12-edge triangle cacti. Its underlying triangle decomposition is unique, as verified by the following short forcing table. Successively use the displayed edge, whose possible triangles in the original graph are listed. After previously forced triangles have had their edges deleted only the last listed triangle remains possible.

| Edge | All triangles containing it |
|---|---|
|01|012|
|04|024,047|
|27|027,247,257|
|23|123,235,234|
|45|245,345,457,456|
|67|467,567,678|
|58|568,578,358|
|13|123,136|

The eight forced triangles are exactly those of A and B. For completeness their only possible two-color assignments into two spanning triangle cacti are A versus B and its swap. Number these triangles T0,...,T7 in the order of A followed by B. Fix the color of T0 to 0. Vertices 0 and 1 belong respectively to just (T0,T4) and (T0,T7), hence T4=T7=1: both colors must span every vertex. Vertex 8 belongs to (T3,T6), hence they have opposite colors. If T3=0,T6=1, vertices 3,2,5, in order, force T1=0, T5=1, T2=0. This gives exactly A versus B. If T3=1,T6=0, vertices 7,2,4 in order force T5=0,T1=1,T2=0, and vertex 5 then belongs only to color 0, a contradiction. Thus N_F(H0)=2 for every class in Theorem 2.

Take H to be the 1-sum of 23 separate copies of H0, identifying their vertex 0 into a single common vertex and making no other identifications. It has C=185 vertices and 552=3(C−1) edges, hence is edge-maximal for two F colors. It is connected and explicit. Select vertex 1 of each copy as one of the 23 independent roots. Each copy of H0 has independently its two valid labeled partitions: restriction to each copy is necessary by monotonicity, and combining them is sufficient by 1-sums. Hence
\[
h_F=N_F(H)=2^{23}.
\]
This exact anchor graph works for every fixed F in the theorem and does not require a membership oracle to construct or count its partitions.

Call 23 distinct vertices of this independent set roots. Their edges to new vertices will be the only attachment of the reduction to H. The following is [LLT] Observation 15 directly: in any valid two-color partition of our supergraph, there is no monochromatic path between two distinct roots whose interior lies outside H. If such a path existed, restrict its color to the edges of H and the path, and smooth all internal path vertices to get the same H color class with the missing edge between those independent roots. Keep the other H color class. This gives a 2-F partition of a proper edge extension of H, contradicting maximality. This argument needs no choice of preferred partition of H.

## 3. Four-port constraint and synchronization

The external part of the supergraph will be bipartite between two sorts of vertices, anchors and centers. Each anchor a has two distinct H roots L(a),R(a), its two stub edges to these roots, and exactly two edges to distinct centers. Each center has precisely four distinct anchor neighbors. Until Section 6, think of root names as abstract symbols, all distinct unless explicitly identified.

In a valid partition the two stubs of any anchor are opposite colors by the no-path property. For any anchor-center edge of color j, the anchor has precisely one root of color j; call this the root selected by that edge.

**Four-port lemma.** At every center c, exactly two anchor-center edges have each color. The two edges of each color select the same root. Furthermore the two center edges of any anchor have opposite colors.

Proof. Two center edges of the same color selecting distinct roots give the four-edge monochromatic path root-a-c-b-root between distinct independent H roots, forbidden. Thus all edges of a fixed color at c select the same root. If three or more are that color, their three length-two paths from c to their common root form K2,3. This contains a diamond topological minor and hence is forbidden. With four edges total there are exactly two of each color. In each color the center and its two anchors form, with their common root, a simple cycle of length four. If an anchor has both its center edges the same color, the two four-cycles at its two different centers share its stub in that color. They are distinct cycles since each contains its own center and only one center. This contradicts the cactus property. Equivalently the corresponding theta contains a diamond topological minor. This proves the lemma.

Conversely suppose the four-port conditions hold in both colors and each anchor uses one of its two roots in each color, the color of its center edge being that of the corresponding stub. Then each color of the whole external graph is exactly a collection of four-cycles, each attached by its single root to H. Every external vertex lies in just one of these cycles in a given color: at a center exactly two edges of that color occur, and at an anchor exactly one center edge plus its corresponding stub occur. Thus no two cycles in a color share any external vertex. They may share root vertices, which is permitted. For every valid partition of H, attaching the cycles consecutively by 1-sums preserves membership in F, since C4∈F. In particular the two colors are cacti for the cactus choice of F.

The consequence is a precise Boolean interpretation. At each center, choose one root for two of its incident edges and another root for the other two, or the same root if it occurs on all four; the pairs have opposite colors. Across an anchor joining two centers its incident center edges must have opposite colors, and it selects its two different roots.

## 4. Balanced occurrence preparation and clause centers

Let the input formula have three distinct variables in every positive exact-one clause. We may assume at least one clause, every variable occurs, and count unused variables separately by multiplying by a power of two. The trivial empty formula can be answered directly in the metric reduction; for the decision source NP-hardness holds on the specified nonempty occurring-variable subset.

Introduce a single reference variable r not occurring in the input. Replace each clause (x,y,z) by an exact-two clause (x,y,z,r). If r=1, the condition is x+y+z=1; if r=0, it is x+y+z=2, and simultaneous complementation of x,y,z makes an exact-one assignment of the original. Consequently the new positive exact-two formula has exactly twice as many satisfying assignments as the old formula.

Duplicate every new clause twice, regarding the copies as distinct occurrences, not as additional constraints on the variable set. For each resulting positive clause create a second complementary clause on the same four variables with all literals negated. An exact-two condition on four bits is invariant under simultaneous negation, so these new constraints do not change the solution set. Now variable x has d_x positive and exactly d_x negative occurrences, with d_x≥2. Distinct occurrences are distinguished even where clauses are duplicated.

Make one clause center per positive or negative clause copy. It will have four anchor neighbors, one for every distinct literal occurrence. At the clause-center end all four anchors have the same intended root symbol R. At their other ends each receives its own variable-center pair symbol as specified in Section 5. These four other symbols must be pairwise distinct and distinct from R; Section 6 ensures this, even when clauses are copies. Thus R is the only symbol that occurs at least twice among the two-symbol sets of different neighboring anchors at this center.

By the four-port lemma, every center edge of a clause center selects R, and exactly two edges have each color. Define a literal's Boolean value to be 1 precisely when its adjacent clause-center edge has color 1. Its four values satisfy the required exact-two relation. Conversely each choice of four values with exactly two ones gives a unique permitted pattern at that center and its adjacent anchor stubs.

## 5. Variable synchronization with one occurrence per center

For each variable with d positive and d negative occurrences create 2d variable centers P_1,...,P_d,N_1,...,N_d. Join them in the cyclic order P_1,...,P_d,N_1,...,N_d,P_1, and also add the perfect matching P_i N_i for i=1,...,d. This auxiliary graph on the centers is simple, connected and 3-regular: d≥2, so a matching edge is not an adjacent pair of the cycle, including d=2 where the auxiliary graph is K4. It is used only to specify one distinct internal anchor for every auxiliary edge; in the actual output graph no direct edge joins centers. Additionally connect each variable center P_i or N_i to its corresponding positive or negative literal clause center by a private occurrence anchor. Thus every variable center has four neighboring anchors, three internal and one occurrence, while each anchor joins distinct centers. Every auxiliary pair of variable centers has at most one common internal anchor.

We first specify one template coloring of the four center incidences. At each P_i the occurrence incidence has color 0, and at each N_i color 1. This convention makes the adjacent positive clause literal edge 1 and negative literal edge 0 because opposite colors are required across an anchor. On each internal cycle edge assign its two center incidences opposite colors: orient the cycle, use color 1 at the head and color 0 at the tail. Every center then has one internal incidence of each color from its cycle. On matching edge P_i N_i assign color 1 at P_i and color 0 at N_i. Thus every center has two incidences of each color, and every internal anchor's two center incidences are opposite colors. This is the template for truth value 1 of the variable.

At each variable center c create two distinct pair symbols B(c,0),B(c,1), distinct across centers and distinct from R before compression. Assign symbol B(c,j) to each of its two incidences of template color j. The two root symbols of any internal anchor joining c,c' are the assigned symbols at its two endpoints. An occurrence anchor joins such a symbol at its variable center with R at its clause center. These are always distinct symbols.

At any variable center, the only symbols repeated on two or more of its anchors are B(c,0) and B(c,1). Each occurs exactly twice. Indeed the other symbols come from three different neighboring variable centers and one clause occurrence. The three symbols from other variable centers are distinct by their center identities, and distinct from R; neither is a local symbol of c.

By the four-port lemma each same-color pair must select a common symbol. Consequently the two pairs at a variable center are exactly the template pairs B(c,0),B(c,1), with color 0 on the first and 1 on the second, or the reverse. Let f_c∈{0,1} be whether the template colors are flipped. An internal anchor joins two template incidences of opposite colors, and its actual two incidences must be opposite colors too. Hence f_c=f_c' for every auxiliary edge, so connectivity implies a single global flip for the entire variable. Its occurrence clause edges are the complements of their variable-center incidences. With no flip, the positive literal edges have value 1 and the negative ones value 0; with a flip they have value 0 and 1 respectively. These are precisely the two possible variable assignments. For each assignment, the colors of all its center incidences are uniquely prescribed. No other degrees of freedom exist in the variable gadget.

Conversely these two colorings are valid four-port patterns and selecting the assigned endpoint root for every center edge ensures that both center edges of any anchor use distinct roots and have distinct colors. This also uniquely prescribes the two stub colors.

## 6. Compressing symbols to a fixed finite anchor set

We must not use a separate anchor infrastructure of exponential size for arbitrarily many abstract symbols. The following bounded coloring is sufficient.

For each center, form the set of all abstract symbols appearing on its four anchor neighbors, including both symbols of each anchor. The set has at most eight elements. Add a conflict edge between every pair of distinct symbols in this set. Leave R as a special symbol and do not give any other symbol its final root label. Each variable pair symbol B(c,j) occurs in its own center's context and possibly the contexts of the two centers on the other ends of its two assigned anchors. Therefore each symbol other than R lies in at most three context sets and its degree within the conflict graph after deleting R is at most 3·7=21. Greedy vertex coloring uses at most 22 labels. Add label 23 for R. Assign each label to a distinct fixed root of H.

This process is polynomial time and preserves all equality and inequality relations between symbols in every individual center context: repeated equal symbols stay equal, distinct symbols in a common context receive distinct labels. In particular the two symbols of each anchor are distinct (both appear in either adjacent center context), every variable center has exactly the two intended repeated symbols, and at each clause center R is the sole repeated symbol. No step of the four-port, clause or synchronization proof uses distinctions between symbols not appearing together in a center context. Distinct centers may now share roots freely, because in a fixed color their new cycles intersect only at root vertices, and these are 1-sums. This verifies exactly why compression is safe.

The output graph consists of H, all centers, all anchors, their center incidences, and each anchor's two stubs to its assigned roots. It is simple: every anchor has two different center neighbors and two distinct root neighbors, no two vertices of different sorts have been identified, and H is simple. It is connected since H is connected and all anchors have stubs into H, and each center has four anchors. The numbers of centers and anchors are linear in the formula occurrence count; H has fixed size. All auxiliary coloring and construction steps are polynomial.

## 7. Decision and exact counting equivalence

Restrict any valid labeled edge partition of the output G to H. By monotonicity it is one of h_F valid partitions of H. The four-port lemma applies to the remaining edges regardless of this particular partition. At each variable, the synchronized flip is uniquely determined and determines a truth assignment. Each clause is exact-two, hence gives a satisfying assignment of the positive exact-two formula, including the reference bit. All center incidence colors and all stubs are uniquely determined by this assignment, not merely determined up to a local symmetry.

Conversely choose any valid labeled partition of H and any satisfying assignment of the positive exact-two formula. Color the variable centers as in Section 5 according to that assignment, and the clause center incidences by their literal values. Across every anchor the two center incidences have opposite colors and choose distinct roots; assign each stub to the color of the center incidence selecting its root. At each variable center, its two intended pairs have opposite colors. At each clause center, exactly two 1 and two 0 incidences choose the unique root R. The converse four-port lemma shows this entire coloring belongs to F in each color; there are no extra component-level requirements because the cycles attach by 1-sums separately in each color. Thus the mapping is a bijection between all valid partitions of G and the product of the h_F valid labeled partitions of H and the satisfying assignments of the prepared positive exact-two formula.

If s is the number of satisfying assignments of the original occurring-variable exact-one formula, the exact identity is
\[
N_F(G)=2 h_F s. \tag{1}
\]
The graph has at least one edge, so swapping its two color labels acts without fixed points. The unordered partition count is h_F s. In particular G has a 2-F partition if and only if the input is satisfiable. The factor h_F=2^{23} is explicit, so division by 2^{24} for labeled counts and by 2^{23} for unordered counts gives a one-query metric counting reduction with polynomial bit length (N_F(G)≤2^{|E(G)|}). There is no parsimonious claim for the unpinned labeled count. Unused input variables, if allowed, contribute the known power-of-two multiplicity to recover the original count. Nonempty input restriction for counting is harmless: on a zero-clause formula the answer is directly known.

For cactus classes recognition is polynomial by a block decomposition: each nontrivial biconnected block must be either a cycle or a single edge. Thus a proposed partition is an efficiently checkable certificate, giving membership in NP, and a unique binary edge guess per labeled partition gives membership in #P. For unordered partitions fix one existing edge color to 0; if the graph has no edges, the answer is 1. For general F with polynomial membership the same arguments apply. Theorem 2 follows, and Theorem 1 follows by choosing F to be cacti.

The k≥3 decision statement uses [LLT] Theorem 3 directly, with cactus closure under topological minors and 1-sums and C3. For k=1 use recognition, and k=0 if allowed admits exactly edgeless graphs. No new first claim for k≥3, the outerplanar k=2 case, the general three-condition LLT framework at k≥3, or arbitrary allowed classes at k=2. In the new argument the four-edge center paths use their edge-maximal anchor obstruction, while the absence of theta subgraphs yields the new arity-four cycle constraint and the balanced occurrence fanout network.

## 8. Source and audit receipt

Actual [LLT] proceedings contents reopened, Table 1, §4 Lemma 13 and Observation 15, Theorem 3 and §5 read. Actual [CH] Theorem 4.3 and four distinct-variable formula clauses directly inspected at the linked primary PDF page. The whole own-repository tree at 08ec9b6 was screened by the Director for cactus-thickness and Lee–Liu–Tsai aliases, no matching prior work. Independent current novelty and mathematical cold audits pending.

## Final verification receipt
The Director and two independent peers reconstructed all of the integrated proof (HARD), including the explicit exact anchor count, unique four-port realizations, variable synchronization, conflict compression, and labeled/unordered count transfers. The prior-art agent screened the actual Lee–Liu–Tsai proceedings and current follow-ups, and fresh WRS 14,045 and AIRR 5,372 records at 10:20 UTC, 2 January 2027: no matching two-cactus partition complexity/count result surfaced; known outerplanar k=2 and general k≥3 results are explicitly credited. Independent standalone exact JavaScript diagnostic `CactusThicknessTwo-ExactAnchorAndPortSynchronizationDiagnostic-20270102.js` (5,611 bytes): PASS explicit H0 with 23 possible triangles, exactly one triangle decomposition and two labeled cactus partitions; 71,680 local four-port assignments, 22 valid full external color decompositions across five formulas including an infeasible case. The exact proof does not depend on finite experimental extrapolation. No external referee or full general F claim.
