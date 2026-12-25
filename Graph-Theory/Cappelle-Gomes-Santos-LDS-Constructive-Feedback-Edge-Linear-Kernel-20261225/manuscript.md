# A uniform constructive linear kernel for Locating-Dominating Set parameterized by feedback edge set

**Candidate complete proof, December 25, 2026 (v2, prior-scope clarification only).** Independent mathematical and priority review required. The existence of a linear kernel is already known and is explicitly credited. The contribution is a uniform effective representative construction and explicit computable (very large) bounds; this is not a claim of a small practical gadget table.

## Abstract

Cappelle, Gomes and dos Santos (Theoretical Computer Science 1060, January 2026, 115641) identify a constructive kernel for Locating-Dominating Set parameterized by feedback edge set number as their primary open problem, acknowledging the existence proof of Chakraborty, Foucaud, Majumdar and Tale. We give a self-contained effective representative construction. For a graph piece with one or two boundary vertices, define its response to each exterior graph with fixed selected interior vertices and possibly forced selected boundary vertices. The response is a minimum number of selected vertices in the piece. Each response is either infinite or at most a constant above a common baseline. Moreover every exterior configuration is equivalent to one of explicitly bounded order: only equality classes of its interior selected-neighborhood sets, distinguished at the boundary, are relevant. Normalized response equality is exactly a context congruence up to additive cost shifts and is thus stable under the operations generating one- and two-rooted trees. A terminating finite saturation computes representatives and their transition offsets without an unknown nonempty-class oracle. Decomposing a spanning forest around the endpoints of its removed feedback edges gives O(fes) rooted pieces; replace them with the computed representatives and adjust the target. This is a uniform polynomial kernelization with an explicitly computable complete table and explicit computable constants. The prior finite-class description also permits enumeration until a representative of a given realized type is found; our contribution is not a claim that no prior input-specific uniform algorithm could exist.

## 1. Problem, prior and theorem

All graphs are finite, simple and undirected. A locating-dominating set (LDS) of a graph G is a vertex set S such that for each v outside S its set N_G(v)∩S of selected neighbors is nonempty, and these sets are pairwise distinct for distinct vertices outside S. Write gamma(G) for the minimum |S|, with gamma(empty graph)=0. The decision problem asks whether gamma(G)≤k, where k is a nonnegative integer. Adding any vertices to an LDS preserves the property: a formerly distinguished pair still outside the larger set retains the same distinguishing selected neighbor, and domination is also preserved. This elementary monotonicity will be used in a local partial version.

The feedback edge set number r of G is the minimum number of edges whose removal leaves a forest. It equals m−n+c where n,m,c are vertex, edge and component counts. A minimum such set is found by taking the complement of any spanning forest.

Márcia R. Cappelle, Guilherme C. M. Gomes and Vinicius F. dos Santos, *Parameterized algorithms for locating-dominating sets*, Theoretical Computer Science **1060** (18 January 2026), 115641, DOI https://doi.org/10.1016/j.tcs.2025.115641, abstract and Introduction, explicitly name a constructive kernel by feedback edge set as their primary open problem. Their 2021 predecessor is arXiv:2011.14849.

The existence of a kernel with O(r) vertices and edges is already Theorem 2 of Dipayan Chakraborty, Florent Foucaud, Diptapriyo Majumdar and Prafullkumar Tale, *Structural Parameterization of Locating-Dominating Set and Test Cover*, arXiv:2411.17948v1, November 26, 2024. In §4 they classify one-rooted and doubly-rooted tree gadgets by normalized local optimization vectors. Their Definition 23 chooses the smallest representative in each nonempty class, but does not enumerate all the realized classes or give a terminating precomputation of a complete representative table; the paper explicitly calls this part nonconstructive. A subtle distinction is that the computable signatures and finiteness of the realized classes can also justify a uniform algorithm that, for each input's realized type, enumerates rooted trees in increasing order until it finds a match. The search terminates for each realized type and finiteness bounds its maximum search size by an unknown absolute constant. We do not assert that such input-specific uniform algorithms were impossible or absent. The 2026 TCS article acknowledges that existence proof and retains constructive kernelization as an open target. We do not claim the first existence theorem. Our different contextual equivalence gives a direct finite-generation algorithm and an explicit upper bound on the order of all needed representatives.

**Theorem 1 (effective linear kernel).** There is a single specified deterministic algorithm, with no supplied finite-gadget oracle, which on every instance (G,k) computes an equivalent instance (G',k') of Locating-Dominating Set with at most C(r+1) vertices and edges, for an explicit computable absolute constant C. It runs in polynomial time, including the uniform generation of its constant-size representative tables. Apart from that fixed preprocessing, it can be implemented using O(n+m) constant-size table operations and polynomial bit arithmetic. The output is an ordinary unweighted simple graph, not a weighted problem or annotated compression. For r=0, the algorithm decides the forest instance and outputs a constant yes/no instance.

## 2. Pieces and contexts

For b∈{1,2}, let B be a set of b distinguished, labeled boundary vertices. A piece P is any simple graph containing B. A context C is another graph on vertices B∪W with W disjoint from V(P). Their union identifies their common labeled boundary and takes the union of edges, suppressing any duplicate edge. Thus there are no edges between V(P)−B and W. Boundary edges may be present in either or both graphs.

A fixed exterior configuration is a pair (C,Y), where Y⊆W is the fixed set of selected exterior vertices. We additionally specify R⊆B, a set of boundary vertices required to be selected; boundary vertices not in R remain free. Define

    f_P(C,Y,R) =
        min { |X| : X⊆V(P), R⊆X,
                    X∪Y is an LDS of P∪C },              (1)

with infinity if no such X exists. Thus boundary selections are counted once, in X; Y never contains boundary vertices. This is not an annotated LDS hypothesis on the final output: response questions are an intermediate finite signature.

Define the interior baseline a(P) as the minimum |X| over X⊆V(P) satisfying the following partial property: every vertex of V(P)−(B∪X) has a nonempty neighbor set in X in P and these neighbor sets are pairwise distinct. The boundary vertices are not required to be dominated or located. Adding vertices to a partial solution preserves this property. The full set V(P) is feasible, so the baseline is a finite nonnegative integer.

**Lemma 2 (bounded additive response range).** For every P with b boundary vertices, every response f_P is either infinity or satisfies

    a(P) ≤ f_P(C,Y,R) ≤ a(P)+c_b,
    c_b=b+2^b−1.                                           (2)

In fact infinity occurs exactly when some two exterior unselected vertices remain indistinguishable, or one remains undominated, even if all boundary vertices are selected.

*Proof.* The lower bound holds because selected neighbors of an interior unselected vertex inside P cannot lie in W; hence a full solution restricts to a partial solution in P. For an exterior unselected vertex w, its selected neighbors consist of N_C(w)∩Y plus its neighbors in the selected boundary subset. By monotonicity, if these outside vertices are undominated or not pairwise distinct when the entire boundary B is selected, no smaller boundary selection can repair them. Thus the asserted failure condition implies infinity.

Conversely suppose that selecting all of B gives nonempty distinct selected-neighbor sets for all w∈W−Y, using Y∪B. Choose a partial baseline set X_0 and add the entire B, at cost at most b. This preserves domination and location of the still-unselected piece interior. Call the resulting set X_1. Among its unselected interior vertices, mark those whose selected-neighbor set is a nonempty subset of B, so they have no selected interior neighbor. Since these sets are nonempty and pairwise distinct, there are at most 2^b−1 marked vertices. Add all marked vertices to obtain X_2. Monotonicity preserves all earlier interior distinctions, and every still-unselected piece-interior vertex has at least one selected neighbor in the piece interior: it was not marked and cannot lose previously selected neighbors. Every exterior vertex is nonadjacent to the piece interior, so no still-unselected vertex on opposite sides can have identical selected-neighbor sets. All boundary vertices are selected and hence impose no additional domination or location tests. The exterior vertices retain their assumed nonempty distinct selected-neighbor sets, and no exterior selection was altered. Therefore X_2∪Y is an LDS in the union and it contains R. Its piece cost is at most a(P)+c_b. This proves both the upper bound and the asserted exact finiteness criterion. ∎

**Lemma 3 (baseline is a response).** There is a fixed context C_base, with one new private selected leaf attached to each boundary vertex, and Y all those leaves, R=empty, such that f_P(C_base,Y,R)=a(P) for every P.

*Proof.* Any partial solution X in P becomes a full LDS when united with those prescribed selected leaves: each unselected boundary vertex has its own selected exterior neighbor that no other unselected vertex has. This dominates it, distinguishes it from every other unselected boundary vertex, and distinguishes it from all unselected piece-interior vertices, whose neighborhoods are unchanged. There are no unselected exterior vertices. The response lower bound is Lemma 2, so equality holds. ∎

## 3. An explicit finite set of exterior test configurations

It is essential to obtain a computably bounded list of contexts that captures every possible exterior configuration. We next show that such a list can be chosen using only elementary set-equality and truncated counts; no undecidable finite-model question is used.

Fix b and (C,Y) on boundary B. For each boundary vertex z define A_z=N_C(z)∩Y. For each unselected exterior vertex w∈W−Y let

    A_w=N_C(w)∩Y,             D_w=N_C(w)∩B.

The sets A are subsets of the fixed exterior selected vertices Y. Group the unselected exterior vertices by equality of A_w. Distinguish the empty set A=empty and each of the at most b distinct sets A_z; these are distinguished groups even if no unselected exterior vertex belongs to one. For each such group, record its identity relative to the distinguished sets (which boundary vertices z share its A_z, whether it is the empty group); also record the vector

    v_A(D)=min(2, |{w∈W−Y : A_w=A, D_w=D}|),
       for every D⊆B.                                     (3)

For an undistinguished group (nonempty A distinct from every A_z), keep only the vector (3), retaining one group of each different vector if that vector occurs. The number of retained undistinguished groups is at most 3^{2^b}, since each coordinate is 0,1,2. Also record the graph C[B] induced on the boundary. Call this finite data the summary of (C,Y).

**Lemma 4 (summary suffices).** If two exterior configurations have identical summaries, then for every piece P and every boundary requirement R they have identical response f_P.

*Proof.* Fix a candidate X⊆V(P), write M=X∩B, and suppose R⊆X. The graph union determines the selected-neighbor sets of all unselected vertices. We check that the truth of the LDS condition is a function of P,X and the exterior summary only.

1. For a piece-interior vertex its selected neighborhood depends entirely on P,X. Thus its domination and comparisons to other piece-interior vertices are independent of C,Y.
2. An unselected exterior vertex with group A and boundary type D has selected neighborhood A∪(D∩M). It is empty precisely if A=empty and D∩M=empty. For two unselected exterior vertices, equality of selected neighborhoods holds precisely if they are in the same A group and D∩M agrees. In a group, a collision is present if there are at least two vertices in one such intersection-pattern fiber. Counts capped at two suffice to test this. Different groups can never collide because their exterior selected subsets are distinct. Consequently the exterior-only domination/location condition is determined by the distinguished group vectors and the collection of undistinguished group vectors; repeated copies of an identical undistinguished vector do not change the Boolean condition.
3. A piece-interior and an exterior unselected vertex can have equal neighborhoods only if both have no selected neighbor on their own side, because their interior selected-vertex sets are disjoint. Then equality is exactly their selected boundary subset equality. This uses only the empty-A exterior group vector and P,X.
4. For an unselected boundary vertex z, its selected-neighbor set has three disjoint contributions: P-selected interior neighbors A_z^P=N_P(z)∩(X−B), exterior selected neighbors A_z, and selected boundary neighbors H_z=(N_{P[B]}(z)∪N_{C[B]}(z))∩M. The emptiness of A_z and the boundary graph are recorded, so domination is determined. Two unselected boundary vertices have equal neighborhoods precisely when each of these three contributions agrees. The A_z equality pattern is recorded explicitly.
5. The neighborhood of an unselected boundary vertex z can coincide with that of an unselected piece-interior vertex only if A_z is empty. Then compare their piece-selected interior sets and boundary masks directly. It can coincide with that of an unselected exterior vertex w only if A_z^P is empty and A_w=A_z, and the boundary masks H_z and D_w∩M agree. The vector of the corresponding distinguished A_z group suffices to test existence of such a w. These conditions cover every cross comparison.

There are no other required comparisons because LDS only locates vertices outside the selection. Selected vertices themselves have no constraints. Edges among exterior unselected vertices are immaterial, and edges between selected exterior vertices are also immaterial. Therefore compatibility of the same candidate X depends only on the summary. Taking the minimum over X proves the response equality. ∎

**Lemma 5 (explicit order bound on equivalent contexts).** Every exterior summary is realized by an exterior configuration with at most

    M_b = (b+1+3^{2^b})(1+2·2^b)                         (4)

vertices outside B.

*Proof.* Construct a new context with the recorded boundary adjacency C[B]. Retain the at most b+1 distinguished group identities and at most 3^{2^b} undistinguished group identities, one per recorded vector. For each nonempty retained group introduce a distinct new selected vertex y_A, and for the empty group introduce none. For each boundary z with nonempty designated A_z, connect z to the selected vertex of its designated group; when its A_z is empty add no such edge. Finally, for each retained group A and every D⊆B, introduce exactly v_A(D) new unselected vertices, all adjacent to precisely the boundary subset D and, when A is nonempty, its unique selected vertex y_A. Add no other edges.

The new sets A_w of different retained nonempty groups are distinct singletons. Equality to each A_z is exactly preserved; emptiness is also preserved. Their vectors have the same capped counts, boundary adjacencies and distinguished labels. Hence the constructed context has the same summary. At most one selected and 2·2^b unselected vertices per retained group gives (4). ∎

In particular M_1=(2+9)·5=55 and M_2=(3+81)·9=756 are explicit bounds. They are intentionally crude.

Let L_b be the finite exhaustive list of all simple exterior graphs on boundary B plus 0,...,M_b labeled exterior vertices, with every possible selected subset Y of the exterior, and every possible required subset R of B. It is computable by straightforward enumeration of edge masks and subsets. Its cardinality is

    ℓ_b = sum_{s=0}^{M_b} 2^{C(s+b,2)+s+b}.              (5)

The labels can be fixed abstract symbols 1,...,b for the boundary and b+1,...,b+s outside; isomorphism of equally labeled exterior configurations does not change response. The list includes C_base from Lemma 3. Lemmas 4–5 show that determining every response in this finite list determines the response to every possible exterior configuration.

## 4. Normalized response signatures and the crucial congruence

For P with labeled boundary of size b, define its finite signature sigma_b(P) by taking, for each test (C,Y,R) in L_b,

    sigma_b(P)[C,Y,R] =
        f_P(C,Y,R)−a(P),    if f_P finite,
        infinity,           otherwise.                   (6)

By (2) its entries lie in {0,...,c_b}∪{infinity}. Hence at most

    N_b=(c_b+2)^{ℓ_b}                                      (7)

different signatures exist. The signature and a(P) are directly computable for any explicit finite piece by enumerating all subsets X of its vertices and testing the specified graph unions. This may be expensive in piece size; at preprocessing we only evaluate constant-size pieces, and the actual algorithm below uses transitions.

**Lemma 6 (signature iff exact response shift).** Two b-boundaried pieces P,Q have identical signatures if and only if there is an integer δ such that for every exterior configuration and every R,

    f_P(C,Y,R)=f_Q(C,Y,R)+δ,                               (8)

where infinity+δ is interpreted as infinity. In that case δ=a(P)−a(Q).

*Proof.* Equality of (6) implies (8) for every bounded test, and the summary compression extends it to all configurations. Conversely (8) for the particular baseline test gives δ=a(P)−a(Q) by Lemma 3. Subtracting this common shift on all tests gives identical signatures. ∎

This stronger equivalence avoids the potential trap of saturating arbitrary compressed DP tables that are not closed under gluing.

**Lemma 7 (substitution congruence).** Suppose P and Q are b-boundaried and obey (8) with shift δ. Let W_P be a larger piece with boundary B' of size one or two that is made from P and some fixed graph J by gluing to P only along its old labeled boundary B. Specifically, P∩J⊆B, every edge connecting a vertex of P to a vertex outside P must touch B at its P endpoint, and B'∩V(P)⊆B (no P-interior vertex is newly exposed as a boundary). Define W_Q by replacing P with Q, identifying the old boundary labels and preserving the same new boundary labels elsewhere. Then W_P,W_Q obey the same response relation for their new boundaries, with shift δ. In particular they have identical new signatures and

    a(W_P)−a(W_Q)=δ.                                      (9)

*Proof.* Fix any exterior graph C' on B' with its selected exterior vertices Y', and new required boundary R'⊆B'. It glues to either larger piece only along B', so no edge from its interior enters the old P-interior. In the larger union, optimize over every fixed choice of selected vertices in V(W_P)−V(P), respecting R' outside P. This choice corresponds identically in W_Q. Combine these fixed selections with Y' into the exterior selection for the old boundary problem. Its context graph consists of all vertices and edges of the larger union outside the interior of P (including B), together with any edges on B coming from the rest. Boundary selections in B are not fixed by this exterior selection, which excludes B, and the required old subset is exactly R'∩B. All remaining choices are precisely choices X inside P with that requirement. Thus the cost being minimized is the fixed contribution from selected vertices of the larger piece outside P plus f_P for this particular exterior configuration. No shared boundary is double-counted because each vertex of B is counted in f_P and never in the fixed outside cost. By (8) every such minimum, finite or infinite, shifts by the same δ under replacement with Q. Taking their minimum shifts the full new response by δ. Since this holds for every new exterior test, Lemma 6 gives the new signature equality and (9). ∎

Lemma 7 holds when some of the old boundary is forgotten (not exposed in B'), when graphs have additional edges between boundary vertices contributed by the context, and when multiple such replacements are applied successively. The exact cost shifts then add by repeated use of (8). It does not assume that boundary vertices are always selected; the free boundary choice and forced-subset parameter R are essential.

## 5. Finite constructive generation of all required tree replacements

We now restrict P to finite trees with either one labeled root or two distinct labeled root vertices (ordered if two). The following finite grammar generates all such trees:

- Start from a single vertex with one root.
- Given two disjoint one-rooted trees, add one edge between their roots. Regard the result either as a one-rooted tree (root the first root, forgetting the second label), or as a two-rooted tree (label the two root endpoints first and second).
- Given a two-rooted tree with ordered roots (s,t) and a disjoint one-rooted tree root u, add edge tu. Retain roots (s,u), forgetting the old t label.

Generation of any one-rooted tree follows by decomposing at its root into child branches, constructing each child rooted tree recursively, and adding their root edges one at a time. For a two-rooted tree let its unique s-to-t path have vertices v_0=s,...,v_h=t, h≥1. Delete the path edges to obtain a sequence of rooted trees, each containing the corresponding path vertex as root. Glue the first two by the second rule and successively extend along the path with the third rule. This recovers the original tree with exact ordered roots. Every grammar operation is a substitution context as in Lemma 7 for each operand; no internal vertex of an operand is exposed as a new boundary.

**Construction of tables.** For b=1,2 maintain a dictionary of signatures and one actual rooted tree representative for every signature encountered. Initially insert the one-vertex rooted tree. Repeatedly apply all three grammar operations to every appropriate ordered tuple of currently stored representatives. Compute the resulting tree's signature by the finite explicit test enumeration of §3 and subset minimization; if new, insert that actual tree as its representative. Continue until one complete pass adds nothing. No test of whether an unseen signature is realizable is performed, and unseen signatures are not separately searched. Let N=N_1+N_2 from (7). There can be at most N insertion events, so the process necessarily stops after at most N+1 full passes (or earlier). Each new tree is the union of two previously stored trees with an edge added and no new vertices beyond those two operands. Starting at one vertex, the largest stored representative has order at most

    M = 2^N.                                               (10)

Any candidate for testing during final saturation has at most 2M vertices. All parts of the procedure are finite specified enumeration with bounds (4)–(7),(10), so the total time is a computable absolute constant depending on no input graph. The constants are astronomically large; no practical claim is made.

Upon closure, for every allowed grammar operation and tuple of representative signatures, store the signature of its output and its exact baseline offset relative to the canonical stored representative of that output signature:

    Delta_rule = a(tree constructed from operand reps)
                 − a(stored output rep).                 (11)

All these offsets are explicitly computable by subset enumeration on the constant-order graphs. The table construction is uniform and included in the algorithm. It is not a finite oracle assumed to exist, nor enumeration until an unknown set of nonempty classes is exhausted.

**Lemma 8 (complete tables, runtime parsing).** Every one- or two-rooted tree T is equivalent to a stored representative T_0 of the same boundary size, with shift δ=a(T)−a(T_0). From an explicit tree, its signature and δ can be computed by a bottom-up grammar parse using O(|V(T)|) constant-size table lookups and elementary integer arithmetic.

*Proof.* Parse by the grammar as described above. The singleton start is present. Inductively assume the actual operands of an operation have known representatives and shifts δ_1,δ_2. Replacing them in turn by those representatives shifts all responses for the output by δ_1+δ_2 by Lemma 7, regardless of the exterior. The table is closed, so the constructed representative-pair output has some stored representative and shift Delta_rule from (11). Apply Lemma 6 to that equality of signatures; its shift is exactly (11). The true resulting tree therefore has the stored output signature and combined shift δ_1+δ_2+Delta_rule. This establishes the induction, including equality to its true baseline shift by (9). Each grammar operation adds one tree edge, and rooted child decomposition and the unique boundary path use O(|V(T)|) operations. Offsets stay at most O(|V(T)|+M) in absolute value because a(T) is between zero and |V(T)| and the final representative cost is at most M; the intermediate sums likewise have polynomial bit length. ∎

Thus there is no need to evaluate enormous test lists on large input pieces. Only the once-generated finite table is used on the variable-sized input. One could instead use polynomial-time bounded-width optimization to evaluate the finite tests individually; the grammar parsing gives an elementary algorithm and avoids this additional dependency.

## 6. Feedback edge decomposition and replacement

Let G be arbitrary. Compute a spanning forest F of G and removed feedback set E(G)−E(F), of size r. Let Z be the set of endpoints of all removed edges, so |Z|≤2r. Work separately in each tree component T of F.

If T contains no vertex of Z, then T is itself a whole component of G (every edge not in F has endpoints in Z). There are no cross-component LDS constraints beyond nonempty neighborhoods: selected neighborhoods of unselected vertices in different components are disjoint nonempty sets and hence distinct. Thus gamma is additive over connected components. Compute gamma(T) exactly and remove T, subtracting that optimum from the budget. This can be done using the rooted-tree table: root T at any vertex, parse it to representative T_0 with shift δ, and use the exterior test with just its boundary vertex (no outside vertices or edges and no forced selection). The full LDS minimum is that response, so gamma(T)=gamma(T_0)+δ, with representative optimum precomputed. A classical tree LDS algorithm could also serve, but is not needed.

For a component T with at least one Z vertex, let U=Z∩V(T). Let K be the minimal connected subtree of T containing all vertices of U. If |U|=1, take K to be that singleton. Otherwise every leaf of K belongs to U, because a nonterminal leaf could be deleted while preserving connectivity of U. Mark all vertices of U and all vertices of degree at least three in K. Let B_T be the set of marks. In a finite nontrivial tree with L leaves the number of vertices of degree at least three is at most L−2 (sum the degrees minus two, or use sum(deg−2)=−2). Hence if |U|≥2,

    |B_T| ≤ |U|+(|U|−2) ≤ 2|U|,

and for |U|=1 the same final inequality holds. Every vertex of K not marked has degree exactly two. Suppressing these nonmarked vertices gives a tree whose vertices are the marks and whose edges correspond to internally disjoint paths in K; it has |B_T|−1 edges if nontrivial. No loops or parallel edges arise from suppressing a tree.

Every component of T−K (if any) attaches along exactly one edge to exactly one vertex of K, since T is a tree: two different attachments would create a cycle. Partition the forest edges into the following rooted pieces. Each marked vertex v is the root of a one-rooted tree consisting of v and all subtrees outside K attached to v. For each path in K joining consecutive marks v,w, form a two-rooted tree with distinct labeled roots v,w, consisting of that path and all subtrees outside K attached to its internal vertices. Do not include the off-K subtrees at endpoints in the two-rooted piece. The interiors of all these pieces are pairwise disjoint; their overlaps, if any, are only the marked boundary vertices. All feedback edges of G have endpoints in Z and therefore endpoints among the marks. No feedback edge enters a piece interior. Thus every piece attaches to the rest of the original graph exclusively through its specified boundary vertices, exactly as in §2.

Over all such forest components, the number of marks is at most 2|Z|≤4r. There is at most one one-rooted piece per mark, and at most one two-rooted piece per edge of the suppressed skeleton trees, totaling at most 8r pieces. Their total input order summed with boundary multiplicity is O(n+r). The forest components with no endpoints were handled separately.

For each remaining piece, parse it via Lemma 8, compute its stored representative and shift δ. Replace it by a fresh copy of its representative with the same boundary labels, using disjoint new internal vertices; keep all exterior edges and all removed feedback edges (those between marks). Duplicate edges, if any, are suppressed. Although two pieces may share a boundary vertex, sequential replacement is valid: after each replacement every later piece still meets its exterior only at its retained boundary, and any additional edges between those boundary vertices are part of the exterior context permitted in §2. The union remains a simple graph. For each replacement, equality (8) holds for every fixed exterior selected set and R=empty, hence minimizing over all exterior selected sets gives

    gamma(before replacement)
      = gamma(after replacement) + δ.                    (12)

This equality counts each shared boundary vertex exactly once as in (1). The fixed exterior contribution is |Y| on both sides. No assumption about the state of neighboring pieces is needed.

Subtract each δ from the budget (δ may have either sign). Let G' be the final replaced graph and k' the adjusted budget after all forest removals and replacements. By additivity for deleted components and (12),

    gamma(G)≤k  iff  gamma(G')≤k'.                         (13)

If k'<0, output a fixed no-instance, e.g. one isolated vertex and budget zero. If k'≥|V(G')|, output a fixed yes-instance, e.g. one isolated vertex and budget one. Otherwise the adjusted budget is between zero and |V(G')|, so its ordinary binary encoding has at most O(log(|V(G')|+1)) bits. In particular huge original binary budgets do not survive the kernel. These trivial decisions also handle the empty final graph and r=0.

## 7. Kernel size and algorithmic complexity

Each of the at most 8r pieces is replaced by a tree of at most M vertices and at most M−1 edges. The boundary marks are already included in these counts; any overlap reduces total count rather than increases it. Exactly r original removed feedback edges are retained (some could coincide with a replacement boundary edge, which only reduces the simple edge count). Consequently

    |V(G')| ≤ 8r M,
    |E(G')| ≤ 8r M + r,                                  (14)

before optional constant yes/no reduction. We may take C=8M+2 in Theorem 1, with M=2^N, N=N_1+N_2, and all N_b,ℓ_b,M_b,c_b defined explicitly in (2),(4),(5),(7). The output parameter r' (its feedback edge set number) is also O(r) since r'≤|E(G')|. The usual linear vertex/edge kernel interpretation is attained, rather than a claim of O(r) bits under arbitrary graph encodings (an edge-list representation uses O(r log(r+1)) bits with this fixed constant).

The finite table generation terminates in a bounded computable number of passes, evaluating only explicitly bounded graph orders, independent of G,k,r. Its enormous but constant time is part of the polynomial algorithm, not an advice oracle. A spanning forest and the minimal subtrees connecting marked vertices can be found by linear traversals (prune leaves not in U, then mark and traverse maximal paths). Rooted tree grammar parsing uses linear operations in input order by Lemma 8 and each piece is processed once; shared boundary incidences add only O(r) operations. Building the new simple graph using adjacency sets or sorting is polynomial. All offsets have polynomial bit length, and input budget arithmetic is polynomial in its bit encoding. Thus the algorithm as a whole is polynomial in input length, and (14) gives the claimed kernel size.

## 8. Scope, limitations and prior work

The existence of the linear feedback-edge kernel itself is prior: Chakraborty–Foucaud–Majumdar–Tale arXiv:2411.17948v1, Theorem 2 and §4. Their decomposition into rooted and doubly-rooted trees, and the insight that normalized local optimum profiles can take finitely many values, are major prior ingredients. Their §4 Definition 23 chooses a smallest representative per realizable 25-coordinate class and explicitly leaves it existential. Our different response signatures are designed to be an exact congruence under boundary forgetting. The added contributions are: an explicit bounded catalogue of all relevant exterior selected configurations; a uniform additive response bound and baseline test identifying the shift; an effective closed grammar saturation that halts without determining whether unused abstract classes are realizable; exact offset computation by the same table; and an explicit computable global size constant. The simpler forest-endpoint skeleton avoids some bookkeeping about loops in the prior decomposition but is not claimed as new on its own.

The January 2026 TCS source specifically acknowledges the prior existence result and retains a constructive kernel as the primary open question. Our result addresses this constructive target in the specific stronger sense of an explicit deterministic precomputation of a complete representative catalogue, with a proved, computable global size bound, rather than claiming the first conceivable uniform polynomial procedure. The prior input-specific signature enumeration discussed in §1 may already yield a uniform procedure whose absolute representative-size bound is not given effectively. The constants are vastly too large for practical use; obtaining a small direct collection of reduction rules, a small gadget catalogue, or sharp kernel size remains of interest. We do not claim a practical implementation or any computed full representative table. No formal proof or external peer review yet.

Prior checks December 25, 2026: inspected the primary TCS DOI abstract and Introduction with explicit constructive target, and arXiv:2411.17948v1 §4 (Lemma 21, Definition 23, Reduction Rule 24, Lemma 25 and Theorem 2). Targeted indexed searches for “locating-dominating feedback edge set constructive kernel” and related phrases return these works and their reviews, including language that concrete constructive rules remain a goal, but no distinct explicit effective saturation construction. Exact identifier/keyword GitHub repository searches for 2011.14849, 2411.17948 and locating dominating feedback edge were empty. Direct WRS exact source identifiers 2011.14849 and 2411.17948, targeted title query and fulltext query returned no matching works; direct LeftToSolve searches yielded fuzzy results but no exact matching question in inspected results. Novelty remains provisional, no first-existence claim and no assertion that a literature search proves absence.

## References

1. Márcia R. Cappelle, Guilherme C. M. Gomes, Vinicius F. dos Santos. Parameterized algorithms for locating-dominating sets. Theoretical Computer Science 1060 (2026), 115641. DOI 10.1016/j.tcs.2025.115641. Earlier preliminary arXiv:2011.14849.
2. Dipayan Chakraborty, Florent Foucaud, Diptapriyo Majumdar, Prafullkumar Tale. Structural Parameterization of Locating-Dominating Set and Test Cover. arXiv:2411.17948v1 (2024), Theorem 2 and §4.
