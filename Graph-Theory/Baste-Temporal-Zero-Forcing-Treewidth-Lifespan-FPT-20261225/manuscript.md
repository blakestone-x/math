# Temporal zero forcing in single-exponential treewidth–lifespan time

Blake Stone (candidate AI-assisted research), 25 December 2026.

## 1. Main result and exact source

Julien Baste, Simon Dreyer, Clara Marcille, Mikaël Rabie and Ronan Toullec-Streicher, *Zero Forcing Sets in Temporal Graphs*, arXiv:2609.29054v1 (24 September 2026), §7 Conjecture 7.1, ask whether Temporal Zero Forcing Set is fixed-parameter tractable by treewidth of the underlying graph together with lifespan. Their Definition 2.2 uses one simultaneous propagation round per snapshot: a previously corrupted vertex forces its unique previously uncorrupted neighbor if such a neighbor exists; all eligible forces apply together. Newly corrupted vertices do not force until the next snapshot. For a sequence of edge sets E_1,...,E_T on common finite vertex set V, let A_0=S and

A_t = A_{t−1} ∪ {v : there exists u∈A_{t−1}, N_t(u)\A_{t−1}={v}},

and seek the minimum |S| with A_T=V. The underlying (footprint) graph has edge set E=∪E_t; an edge may occur in arbitrary subsets of times. Including timestamp 0 in the formal footprint as in source Def2.1 does not change the proof; it is ignored by the propagation. Source Theorem 6.1 uses bounded-degree temporal trees, Corollary 6.2 gives FPT by degree+lifespan for trees, and the sentence after Conjecture 7.1 credits Aazami thesis Theorem 4.1.8 for the static identical-snapshot case. We give a uniform explicit algorithm for all temporal graphs, with no degree restriction. It optimizes the initial set, not merely decides given size.

**Theorem 1.** Given a tree decomposition of width w of a temporal graph's footprint and lifespan T, an optimal temporal zero forcing set and its cardinality can be computed in time 2^{O((w+1)(T+1))} times a polynomial in the encoded input and decomposition size. A width-O(treewidth) decomposition can be found in single-exponential treewidth time times polynomial input size, so the same bound holds with w the actual treewidth (without a supplied decomposition). In particular Conjecture 7.1 holds. Arbitrary nonnegative rational initial-vertex costs can replace cardinality, with polynomial bit complexity.

The proof does not require Courcelle's theorem, and uses only ordinary nice tree decompositions and bounded counters. As a supplementary result answering an axis of exploration raised at the end of source §7, §5 gives FPT by treewidth plus number of snapshots for the variant running each snapshot to its full zero-forcing closure, via the standard MSO optimization theorem.

## 2. A local certificate using times and unique-neighbor counts

Put [T]={1,...,T}. For a map τ:V→{0,...,T}, define

c_t(u)=min(2, |{v : uv∈E_t, τ(v)≥t}|).

Here the cap value 2 means at least two. Call τ admissible if for every v with τ(v)=t>0 there exists u with

uv∈E_t, τ(u)<t, c_t(u)=1.                         (1)

Crucially, τ need not describe the exact greedy corruption times; it is a certificate for a possible subset of legal simultaneous forces. Since v itself is counted in c_t(u), equality to 1 means that v is the unique neighbor of u uncorrupted before the assigned time t.

**Lemma 2.** For every S⊆V, S is a temporal zero forcing set if and only if some admissible τ has {v:τ(v)=0}=S.

Proof. For necessity take actual first corruption times in the deterministic process above; each first positive corruption has the required witness by its defining simultaneous round, and every vertex is reached by T. For sufficiency write C_t={v:τ(v)≤t}. Inductively C_0=A_0=S and suppose C_{t−1}⊆A_{t−1}. For v∈C_t\C_{t−1}, witness u∈C_{t−1} has every other E_t-neighbor in C_{t−1} by (1). If v is already in A_{t−1} there is nothing to prove; otherwise u∈A_{t−1} and its only not-yet-corrupted E_t-neighbor is v, so the actual greedy process corrupts v at round t. Thus C_t⊆A_t. At T the certificate covers V and the real process succeeds. This argument explains why requiring every legal force to be executed in the certificate is unnecessary, but the actual process still follows exactly Definition 2.2. No ordering inside snapshots or same-round chaining is used. □

The witness may be an arbitrary vertex of arbitrarily large degree. We never store its identity across a separator: it suffices to remember whether some already processed incident edge certifies it, after guessing and later checking each neighbor's final unique-neighbor counts.

## 3. Explicit tree-decomposition algorithm

Root a standard nice tree decomposition of the footprint, with empty root and leaf bags, introduce-vertex, forget-vertex, join and introduce-edge nodes. Each footprint edge is introduced exactly once at a node whose bag contains both endpoints; its entire set of active times is processed together, not as duplicate footprint edges. These nodes can be inserted without increasing width. Every edge incident with a vertex forgotten in the bottom-up direction has already been introduced, since all bags containing that vertex form a connected subtree. The usual normalization creates polynomially many nodes. The graph is finite undirected simple; missing or empty snapshots are allowed.

For each bag vertex u store a state

(a(u), g_1(u),...,g_T(u), h_1(u),...,h_T(u), b(u))

where a∈{0,...,T} guesses τ(u); g_t∈{0,1,2} guesses its *final* capped count c_t(u); h_t∈{0,1,2} is the accumulated capped count from exactly those edges introduced in the subtree; and b∈{0,1} means that some introduced incident edge already witnesses u at its prescribed positive time according to (1), using the guessed final counts of the other endpoint. For time 0 the flag has no effect (can initialize it to zero uniformly). At all times guesses are immutable wherever a vertex occurs. We can discard h_t>g_t immediately, though this pruning is not needed for correctness.

The DP value of a state is the minimum total cost of vertices assigned time zero that have been forgotten within the subtree (vertices currently in the bag are not charged). An infeasible state has value +∞. The following transitions are exhaustive:

* Empty leaf: the empty state has value 0.
* Introduce vertex u: choose a and all g_t freely. Set each h_t=0 and b=0. Existing states and costs unchanged.
* Introduce edge uv: for every t in λ(uv)∩[T], replace h_t(u) by min(2,h_t(u)+1_{a(v)≥t}) and symmetrically for h_t(v). For witnessing v, if a(v)=t>0, a(u)<t, t∈λ(uv), and g_t(u)=1, set b(v)=1. Similarly witness u if a(u)=t>0, a(v)<t and g_t(v)=1. Once true a flag stays true. Do not change the time guesses or final-count guesses. These updates test witnesses using final guesses, not partial counts which could still increase.
* Forget vertex u: require h_t(u)=g_t(u) for every t∈[T] and either a(u)=0 or b(u)=1. Delete u's state and charge its weight if a(u)=0. Take the minimum over all child states giving the surviving state. Every incident edge has already been introduced, so validating the counts is now final. Witnesses may have been established by vertices which themselves were forgotten earlier, or by still-active neighbors whose guesses will be validated later.
* Join: combine two states with identical a and g entries at every common bag vertex. For each such vertex u, set each h_t(u)=min(2,h_t^{(1)}(u)+h_t^{(2)}(u)) and b(u)=b^{(1)}(u)∨b^{(2)}(u). Sum the child values and minimize over compatible pairs. Edge-introduction subtrees are disjoint on their edges, so truncated addition counts each exactly once. The sets of forgotten vertices in the two children are disjoint because of the connected-bag property; charging at forget rather than introduce prevents any double charge at a join.

At the root take the value of the empty state. With backpointers the times assigned on every vertex, and hence the optimal seed set, can be reconstructed. For T=0, no propagation occurs, so the answer is V; isolated vertices automatically must be seeded.

**Correctness invariant.** At each node consider the union of all vertices and all introduced edges in its subtree. The state value minimizes cost over assignments of times and guessed final counts to those vertices, consistent with the bag's a,g entries, such that every vertex absent from the bag already satisfies guessed counts equal to actual capped counts of its introduced incident edges and has time 0 or a valid witness edge in the introduced-edge set (the witness endpoint's assigned guesses are used). For bag vertices the h and b entries are exactly their truncated introduced-edge counts and existence of a qualifying introduced witness edge. No conditions are imposed yet on equality with final guesses or on positive-time witness existence for bag vertices. Costs only count absent vertices with time zero.

This invariant follows by induction on the nice nodes. Introduction of a vertex inserts an isolated new variable at that stage; edge introduction updates precisely the two affected vertices' counts and witnessing predicates. At forget all incidences of the removed vertex are final, so the two tests impose exactly the invariant's conditions for that vertex. Join takes the disjoint union of child introduced-edge sets and identifies exactly the common bag vertices, with identical guesses. Truncation commutes with addition because min(2,min(2,x)+min(2,y))=min(2,x+y), and witness existence is disjunction over incident edges. No vertex outside the bag lies in both child subtrees. This proves both directions of the invariant, including that every admissible full assignment induces a compatible collection of states.

At the empty root, all vertices are checked and all edges counted. Thus every surviving assignment has g_t=c_t and is admissible in the sense of Lemma 2. Conversely every admissible time assignment and the corresponding actual c_t induce all states, pass every forget test and are considered with correct initial-set cost. Minimization and Lemma 2 give exactly the optimum of the source process. Arbitrary rational weights have polynomial numerator/denominator bit complexity when summing at most |V| input weights (e.g., use their product as common denominator).

There are at most Q=2(T+1)9^T possibilities per bag vertex. A bag has ≤w+1 vertices and therefore ≤Q^{w+1} states. Even brute enumeration of pairs at joins uses Q^{2(w+1)} combinations; each transition entails O((w+1)(T+1)) capped-counter and flag operations plus polynomial cost arithmetic. All node types are polynomially many after a nice transformation. Thus the stated 2^{O((w+1)(T+1))} bound follows. For an unknown footprint treewidth, the Bodlaender–Drange–Dregi–Fomin–Lokshtanov–Pilipczuk constant-factor approximation (SIAM J Comput 45(2), 317–378 (2016), DOI 10.1137/130947374) finds a decomposition of width ≤5w+4 in time 2^{O(w)} n by increasing candidate widths until successful; width-O(w) suffices. This proves uniform FPT with actual w,T, not a fixed-w nonuniform assertion.

## 4. Logical alternative for one-round snapshots

For completeness, one can also express the original conjecture by a standard bounded-treewidth MSO1 optimization theorem. Use the relational signature with a binary adjacency predicate E_t for each t∈[T] whose Gaifman graph is a subgraph of the footprint. Existentially quantify vertex sets C_1,...,C_T; leave C_0 free as the set to minimize. Demand C_T=V and for every t and v the biconditional

v∈C_t ↔ [v∈C_{t−1} ∨ ∃u (u∈C_{t−1} ∧ E_t(u,v) ∧ v∉C_{t−1} ∧ ∀z((E_t(u,z)∧ z≠v)→z∈C_{t−1}))].

This is the actual deterministic recurrence, formula length bounded solely by T. Minimize |C_0| using standard LinEMSO optimization on bounded-treewidth finite relational structures (or replace each footprint edge by a subdividing incidence vertex bearing its timestamp unary labels, obtaining bounded treewidth and a graph MSO1 signature). This is independently a short proof of FPT; the explicit algorithm above is stronger in its transparent single-exponential parameter dependence and direct witness-count implementation. The logical machinery is standard prior, not a new general meta-theorem.

## 5. Running each snapshot to closure: a further variant

The last sentence of source §7 asks about allowing several corruption rounds in a snapshot. For prescribed repetition counts r_t with bounded total R=Σr_t, replace each snapshot by r_t copies (zero repetitions allowed). Theorem 1 applies with R in place of T.

There is also an FPT theorem for a different, natural extreme where each snapshot is iterated until no further force is possible, with no bound on rounds other than finiteness of the graph. Let cl_t(A) be the result of exhaustively applying zero-forcing in snapshot t starting from A, then proceed to snapshot t+1 from that set. The goal remains minimum initial set whose terminal full closure is V. We prove FPT by footprint treewidth plus number T of snapshots, even though R may be unbounded in terms of T.

Define the MSO formula Closed_t(D) asserting

∀u∀v[(u∈D ∧ E_t(u,v) ∧ v∉D) → ∃z (z≠v ∧ E_t(u,z) ∧ z∉D)].

This is exactly absence of a legal new force. The one-round expansion F_t(A) is inflationary and monotone under inclusion: if A⊆B and u∈A can force v in A, then either v∈B already or all its other E_t-neighbors are in B and u∈B, so v∈F_t(B). Thus iterating F_t reaches a closed set in at most |V| strict growth steps, namely the least closed superset cl_t(A): containment in any closed superset follows inductively from monotonicity, then the limit itself is closed. (Asynchronous application of all eventually enabled legal forces has the same closure for the same reason.)

Therefore B=cl_t(A) is expressed by

A⊆B ∧ Closed_t(B) ∧ ∀D[(A⊆D ∧ Closed_t(D))→B⊆D].

This uses one universally quantified monadic set and first-order predicates. Quantify C_1,...,C_T, require C_t=cl_t(C_{t−1}) by this formula and C_T=V. Formula length again depends only on T; the same bounded-treewidth MSO optimization theorem gives FPT by w+T, including weighted seeds. No single-exponential bound is claimed for this closure variant, nor do we claim FPT by w+T when arbitrary finite per-snapshot round budgets are given in binary but unbounded as functions of T. The original exact one-round case is fully resolved independently of this variant.

More generally this closure formulation applies to any inflationary monotone local expansion definable by a fixed FO formula over snapshot adjacency and current marked set, because the least-closed-superset argument is purely order-theoretic.

## 6. Priority and scope

Primary source: Baste, Dreyer, Marcille, Rabie, Toullec-Streicher, arXiv:2609.29054v1, §2 Definitions 2.1–2.2 and §7 Conjecture 7.1. https://arxiv.org/html/2609.29054v1 . The exact paper notes static identical snapshots covered by Aazami's 2008 thesis *Hardness results and approximation algorithms for some problems on graphs*, Thm4.1.8; this is credited, not a claimed new static result. Original Thm6.1/Cor6.2 bounded-degree temporal-tree algorithms are credited. Nice tree decompositions, standard MSO optimization, and single-exponential constant-factor treewidth approximation are standard machinery. The new explicit finite-state reduction uses only time labels, guessed/capped counts and existential witness flags, applies to arbitrary time patterns and unbounded degree. Source exact question is the FPT classification by tw+lifespan, not optimization of dependence on either exponent. Internal GitHub exact-ID search of blakestone-x/math returned zero results. Conventional searches exact identifier/title, "Temporal Zero Forcing" with treewidth, lifespan, Courcelle and FPT found original and derivative summaries without an exact later solution. A second worker's direct WRS search is recorded separately; priority remains provisional. No Lean proof, no external expert acceptance, no claim to settle unrelated source questions. □

### References
- Baste et al., *Zero Forcing Sets in Temporal Graphs*, arXiv:2609.29054v1 (2026).
- Aazami, *Hardness results and approximation algorithms for some problems on graphs*, 2008, Thm4.1.8 (prior as credited by Baste et al.).
- Bodlaender et al., *A c^k n 5-Approximation Algorithm for Treewidth*, SIAM J Comput 45 (2016), 317–378, DOI 10.1137/130947374, arXiv:1304.6321.
- Standard bounded-treewidth MSO linear optimization: Arnborg, Lagergren, Seese, *Easy problems for tree-decomposable graphs*, J Algorithms 12 (1991), 308–340, DOI 10.1016/0196-6774(91)90006-K. 
