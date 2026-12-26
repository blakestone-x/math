# Singleton temporal ordering is FPT by treewidth and maximum permitted reachability: a local-order MSO construction

Mathematical manuscript, 26 December 2026; two independent internal cold mathematical and source audits passed. No external priority certification.

Primary Jessica Enright, Kitty Meeks, Fiona Skerman, *Assigning times to minimise reachability in temporal graphs*, Journal of Computer and System Sciences 115 (2021),169–186, DOI10.1016/j.jcss.2020.08.001, https://www.sciencedirect.com/science/article/pii/S0022000020300799, author copy https://eprints.gla.ac.uk/222185/7/222185.pdf, arXiv:1802.05905 https://arxiv.org/pdf/1802.05905. Conjecture 1 after Theorem4 explicitly asks fixed-parameter tractability of Singleton Min-Max Reachability Temporal Ordering by treewidth and the maximum permissible reachability set size. The source model includes each singleton edge class once; the paper notes repeated singleton classes can be grouped consecutively without worsening reachability. We treat the reduced singleton problem with a bijection t:E→[|E|]. The strict path definition includes each vertex reaching itself. Directed and undirected graphs are both discussed in the source (Observation3/4 and Theorem3 for DAGs). The solution here handles both undirected graphs and simple digraphs, by somewhat different sparse local comparison structures.

The standard algorithmic ingredients are prior: Courcelle, *The monadic second-order logic of graphs. I. Recognizable sets of finite graphs*, Inform. Comput. 85 (1990),12–75 (bounded-treewidth MSO); finite relational Gaifman-graph version as in Kneis, Langer, Rossmanith, *Courcelle's theorem—A game-theoretic approach*, Discrete Optimization 8 (2011),568–594, arXiv1104.3905; Bodlaender, *A linear-time algorithm for finding tree-decompositions of small treewidth*, SIAM J Comput 25 (1996),1305–1317, DOI10.1137/S0097539793251219. The new application is the sparse encoding of the unknown time permutation via *acyclic local pair comparisons* and bounded-length reachability witnesses. MSO itself, the bounded-degree consequence of a reachability cap, and the source's earlier FPT tree algorithm are not new.

Conventional exact source/title/Conj1/author and temporal ordering MSO/Courcelle searches found the source and temporal-graph surveys, not a matching proof of its conjecture. Direct aiXiv and LeftToSolve search URLs were inaccessible through available search interface, so priority incomplete. Live blakestone-x/math commit queries 1802.05905, Enright temporal ordering, reachability temporal ordering, temporal ordering treewidth gave zero matches twice, at start and immediately before freeze. No purported resolution of separate source Open Problem2 (trees unbounded k).

## 1. The theorem

For a finite simple undirected graph or finite simple loopless directed graph G, let w be treewidth of its underlying undirected graph. Each edge or arc is assigned a distinct integer time between 1 and m=|E|. A strict temporal path is a path along edges or arcs in increasing time order, respecting orientation in the directed case. Every vertex reaches itself.

There is a deterministic algorithm, with running time f(w,k)(n+m)^O(1) for a computable function f, that decides if some assignment has every temporal reachability set of size at most k. If the answer is YES, it produces such an ordering. Thus the source Conjecture1 holds, including its undirected version. The directed proof does not require bounded indegree.

## 2. Necessary degree bound and relevant comparisons

Trivial cases: if k≥n, every ordering works; if graph empty, convention maximum reachability zero; otherwise k≥1 by source. Every vertex reaches each neighbor along a single edge, so for undirected graph reject if Δ(G)>k−1. For a simple digraph reject if maximum outdegree>k−1. These tests are necessary (source Observations3,4).

Only local comparisons of consecutive edges can affect temporal paths. Define an unordered pair of distinct edges relevant if they are incident for an undirected graph. For a digraph, define a pair relevant if its arcs compose in at least one direction: the head of one is tail of the other. This includes reciprocal arcs, but irrelevant pairs need not be compared. Include one comparison object for each of the two possible directions of each relevant pair, even if just one direction of composition is possible. The directed interpretation concerns the time ordering, not an artificial graph arc.

A choice of exactly one comparison object per relevant unordered pair defines a directed relation P on edge objects: P(e,f) means e is earlier than f. Every global bijective ordering of E induces such a choice and P is acyclic. Conversely if P is acyclic, take any topological ordering of directed graph (E,P), assigning its ranks as timestamps. It realizes every chosen comparison. The comparisons of irrelevant pairs can be arbitrary because consecutive steps of any actual temporal path use relevant pairs. In particular acyclicity must be global; merely checking each local order transitive would not suffice on a graph containing cycles.

This gives exact equivalence between time assignments for temporal reachability and chosen acyclic local comparisons. No total order relation is added to the width-bounded structure; only local comparison objects are stored.

## 3. A fixed-signature bounded-treewidth comparison structure

Represent G by a finite relational structure with disjoint sorts of original vertices V, edge objects E, and comparison objects C. Unary predicates identify the sorts. Binary Inc(e,v) marks original undirected incidence; for directed graphs use binary Tail(e,v),Head(e,v) on original arcs. Each comparison c has unique binary PreTail(c,e) and PreHead(c,f), where the intended comparison is e earlier than f. There is exactly one c=c_(e,f) for each ordered direction of each relevant pair, and no other comparison objects. This fixed signature has only unary and binary relations. Use one MSO set variable S⊂C to select orientation choices, and define

  P_S(e,f) := ∃c [C(c) ∧ S(c) ∧ PreTail(c,e) ∧ PreHead(c,f)].

No binary relation is quantified: P_S is an abbreviation for that first-order formula with the unary parameter S. The Gaifman graph only has incidence edges and comparison-to-edge edges; pairs relevant may have multiple witnesses in a general graph, but each unordered pair of actual distinct edges has exactly two comparison objects by construction.

Construct an explicit bounded-width decomposition. Start with any tree decomposition of the underlying undirected G of width w. For an undirected G, expand each bag B by adding every edge object incident to any v∈B. The bag size is at most (w+1)(1+Δ)≤(w+1)k. For an individual edge e=uv, its bags are the union of subtrees containing u or v, which intersect because original uv is an edge; therefore connected. Each Inc tuple is covered. For every comparison object c_(e,f), choose a common endpoint v of e and f and one original bag containing v; its expansion contains e and f. Attach a fresh leaf bag {e,f,c} to that bag. This covers both comparison relations, maintains connectedness for edge objects and gives one occurrence for c. Overall Gaifman treewidth at most max((w+1)k−1, 2). The number of comparison objects is ≤2Σ_v binom(deg v,2)=O(n k²), so the representation size is FPT-linear in input size. A direct polynomial construction is also enough for the claim.

For a directed G, a naive expansion at both endpoints would fail when indegree unbounded. Instead expand each original bag B by adding every outgoing arc object from each vertex in B. Every arc e now appears precisely on the original tail's connected subtree. Its head relation is covered in some original bag containing both endpoints, and its tail relation in every bag with tail. Again bag size at most (w+1)(1+Δout)≤(w+1)k. If e=(u,v) and f=(v,z) are composable, an original bag containing u and v expands to contain e and f, because the two tails are u,v. Thus attach {e,f,c_(e,f)} and {e,f,c_(f,e)} leaf bags to such an expansion. For pairs composable in reverse choose that witness instead; reciprocal arcs are handled by one pair. Width bound unchanged. Number of comparison objects at most 2Σ_v indeg(v) outdeg(v) ≤2m(k−1), hence also FPT-linear. High indegree only increases number of attached bounded-size leaves, not width.

All relations of the structure are explicitly covered, and all objects have connected bag occurrences. Original graph edge adjacency need not itself be included as a relation; keeping it as an optional binary relation would not affect the bound.

## 4. An MSO sentence of size depending only on k

Define Rel(e,f) to mean there exists comparison c with PreTail(c,e) and PreHead(c,f). All quantifications below over vertices/edges/comparisons are shorthand for first-order sort restrictions. Use existential monadic S and assert:

(A) S is a subset of C, and for every relevant ordered pair e,f, exactly one of P_S(e,f),P_S(f,e) holds. XOR is an ordinary Boolean abbreviation.

(B) Every nonempty subset X⊂E has an element e with no predecessor in X:

  ∀X [((∀x(X(x)→E(x))) ∧ ∃x X(x)) →
       ∃e (X(e) ∧ ∀f(X(f)→¬P_S(f,e)))].

This uses only monadic set quantification. On finite graphs it is equivalent to acyclicity: a directed cycle's vertex set has no source, and if no cycle there is a source in every induced nonempty subgraph by tracing predecessors finitely.

(C) Define a formula R_{≤k,S}(u,v) as the disjunction over l=0,...,k of increasing simple paths of length l. The l=0 clause is u=v. For l≥1, existentially quantify original vertex sequence v_0,...,v_l with v_0=u,v_l=v, pairwise distinct, and edge objects e_1,...,e_l. Assert for each i the two endpoints incidence Inc(e_i,v_(i−1)),Inc(e_i,v_i), or Tail(e_i,v_(i−1)),Head(e_i,v_i) in directed case; e_i are pairwise distinct (automatic for simple paths but harmless). Assert P_S(e_i,e_(i+1)) for i=1,...,l−1. This is a finite FO formula once k specified. It checks exact actual path continuity and original direction, not merely a path in the line graph, which would not suffice. The full cap condition is

  ¬∃u,v_0,...,v_k [
     all are original vertices ∧ v_0,...,v_k pairwise distinct
     ∧ ∧_{j=0}^k R_{≤k,S}(u,v_j)].

No distinctness requirement between u and the v_j is imposed; u counts as reachable from itself. For k≥1 the formula checks at most k reachable vertices including self.

Why length bound k is exact: if some actual temporal reach set exceeds k, either an actual simple path of length at least k exists from that u, yielding k+1 distinct vertices from its first k edges, or every vertex reachable from u has a path of length <k, yielding k+1 distinct witnesses. Thus >k full reachable iff >k reachable via paths of length≤k. If paths are allowed as walks, deletion of any repeated-vertex closed segment leaves increasing time subsequence and correct endpoint, so simple path witnesses still suffice. Under bijective edge times, weak and strict path order are identical for simple paths, so source's stated equivalent weak convention also covered.

The final sentence existentially quantifies S and conjoins (A),(B),(C). Every symbol is in the fixed finite relational signature or a first-order/monadic abbreviation, and the formula's length is a function only of k (explicit naïve expansion polynomial in k). This is an ordinary MSO model-checking instance on the actual sparse comparison structure, not an existential quantification of a total binary order or an unbounded second-order relation.

## 5. Correctness and complexity

If a valid temporal edge ordering exists, choose S according to its comparisons. (A),(B) hold because the global ordering is strict and total; (C) holds by reach set cap. Conversely, from any satisfying S, acyclic chosen comparisons have a topological order. Assign edge times according to it. Every consecutive pair on an actual temporal path is relevant, hence comparison is exactly the one tested by formula. By finite path witness equivalence (C), no temporal reach set exceeds k. So yes/no equivalence exact.

Apply bounded-treewidth MSO model checking (Courcelle) to the relational structure with Gaifman treewidth at most max((w+1)k−1,2), and formula size g(k). Since the structure signature is fixed and relations at most binary, running time f(w,k)(n+m)^O(1), even FPT-linear for decision with efficient decomposition implementation. If no decomposition supplied, obtain one by fixed-parameter treewidth algorithm (Bodlaender; increment width guesses at most actual w), then expand explicitly as above, or directly decompose comparison Gaifman graph. There is no dependence on an input binary k larger than n because that case was trivial. Thus correctness does not require w supplied.

A witness S can be recovered even from just a decision model checker: process all comparison objects sequentially, adding two fixed unary predicates F_in,F_out to the signature. Add the fixed clauses all F_in⊂S and F_out disjoint S. At each step tentatively force the current object in; call decision procedure; if NO force it out instead (an existing witness is preserved). Unary labels do not change Gaifman width, and formula size remains bounded as before. After at most |C| extra calls, S is determined and valid. Build P_S and output its topological ordering in polynomial time. This explicit polynomial overhead preserves the FPT bound; one can instead use standard constructive automata if desired. If source input contains repeated singleton times, use its consecutive grouping reduction first and expand each resulting edge time to the corresponding consecutive block.

This completes proof of the literal source Conjecture1. The directed version additionally shows that unbounded indegree is not an obstruction at fixed maximum reachable size and fixed underlying treewidth.

## 6. Further scope and limitations

Undirected optimization version can recover the optimum in FPT parameterized by (w,Δ): source Lemma5 already supplies an ordering achieving at most 2^χ'(G)≤2^(Δ+1) reachable vertices, so search k≤min(n,2^(Δ+1)) using this decision procedure. This is an immediate prior-derived consequence of the source upper bound and present FPT result, not a separate claimed breakthrough. No claim FPT by w alone, no efficient elementary dependence (Courcelle may be enormous), no solution to unbounded-k complexity on trees (source Open Problem2), and no general simultaneous edge classes or repeated-edge temporal model beyond the source's singleton preprocessing. No first-priority claim over specialist archive material not inspected directly.
