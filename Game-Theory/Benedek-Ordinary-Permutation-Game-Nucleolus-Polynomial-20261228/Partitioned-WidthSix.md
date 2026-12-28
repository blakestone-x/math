# Nucleolus hardness for partitioned permutation games of width at most six, even unweighted

Independent candidate, frozen for cold audits. Companion to ordinary polynomial theorem exact20,729 B `Benedek-Biro-Csaji-Johnson-Paulusma-Ye-Ebert-Ellerbrock-PermutationGameNucleolus-OpenProblem1-OrdinaryAllWeightedGames-Exact-Polynomial-SpanAvoidingDirectedCycle-LexLP-Review-20261229.md`. Together they would answer both branches of Benedek–Biró–Csáji–Johnson–Paulusma–Ye, Computing balanced solutions for large international kidney exchange schemes when cycle length is unbounded, EJOR333(2) (2026) 567–586, DOI10.1016/j.ejor.2025.12.046, §5 Open Problem 1, final primary PDF https://real.mtak.hu/237467/1/1-s2.0-S0377221725010136-main.pdf p585 lines2642–2643. Ordinary width-one branch polynomial and grouped branch NP-hard even fixed width six. No claim exact width threshold 2–5. This is purely mathematical cooperative game complexity, not actual exchange advice.

Mandatory prior: same source final Theorem3 (arXiv2312.16653 Theorem1.3), proof pp570–572, supplies coNP-hard core membership even width2 via restricted Exact 3-Cover. It also proves all partitioned permutation games have nonempty core by aggregation of ordinary permutation-game core. These are not new. Our reduction uses that particular hard family and transforms its tested allocation into the unique equal payoff achieving a positive max-min slack under a vertex-chain/player-clone construction. No claim first generic player-splitting method. Conventional exact searches partitioned permutation game nucleolus NP-hard/clone/core found source and general nucleolus hardness elsewhere, no direct same theorem. Direct WRS/Diderot source gate for ordinary companion cleared provisionally (nucleolus only unrelated weighted voting). Independent partitioned-specific confirmation requested. No public edit or external claim.

## 1. Model and hardness statement

A finite simple loop-free directed graph G=(V,A) has its vertices partitioned into nonempty owner sets V_i (players i∈N). For coalition S, v(S) is maximum number of vertices covered by a packing of vertex-disjoint directed cycles in induced graph on union_{i∈S} V_i. Equivalently maximum total arc weight of a vertex-disjoint directed cycle packing, here all actual arcs unit weight; unused vertices need not participate. Zero dummy loops for assignment computation are not actual value-bearing arcs. Width=max_i|V_i|. Unbounded cycle length exactly as source. Every coalition value polynomial via assignment with missing nonloop arcs forbidden and zero loops permitted.

Theorem: computing exact nucleolus of this unweighted partitioned permutation game is NP-hard under polynomial Turing reductions, even width≤6. More specifically the decision whether the exact nucleolus equals the all-equal efficient vector is coNP-hard, and non-equality decision is NP-hard under many-one reductions from restricted Exact 3-Cover. The construction has polynomially many unweighted vertices/arcs/owners; no large numerical weights encoded, hence strongly combinatorial hardness. Computing exact nucleolus belongs to FP^NP even for arbitrary rational-weight partitioned permutation games; consequently FP^NP-complete under polynomial-time Turing reductions (this completeness notion is weaker than metric/many-one functional reduction). No approximation hardness claimed. We do not claim width2–5 status.

## 2. The only hardness input, exact source

Use final source Theorem3 hard family (arXiv proof lines166–277 https://arxiv.org/html/2312.16653, final PDF p571 lines543–643 and following). Given restricted Exact 3-Cover on 3m elements and 3m three-element sets, each element in exactly three sets, the authors construct unweighted directed graph, P=18m owners each owning exactly two vertices, total 36m vertices, grand value V=36m. Their efficient tested allocation x has types

    x_A = 3 − (m+1)/(9m²),        3m owners;
    x_X = 3 − (2m−1)/(18m²),      6m owners;
    x_T = 1 + 1/(9m),            9m owners.

All are strictly between1 and3 for m≥1. Common denominator D=18m², so every x_i has D x_i an integer and 3−x_i≥1/D. The grand allocation sum exactly V. Their proved equivalence is X3C YES iff x is NOT in core of this game. Thus NO instances have x(S)≥v(S) all S; YES instances have a proper nonempty blocking coalition S with x(S)−v(S)≤−1/D, because v(S) integer and x efficient. We use their established theorem, not re-prove the entire source reduction. Source NP-hard family graph size polynomial, allocation fractions have polynomial magnitudes/denominator, crucial to clone counts.

## 3. New width-six construction: complete-owner chain gating and a disjoint privileged cycle

Choose integer K=3D(P+1). Then K divisible by3D, K/D>3P, K≥9. For each original owner i create

    k_i = (K x_i)/3 + 1

new players called its clones, indexed (i,1),...,(i,k_i). These are positive integers because K multiple of3D. Since x_i>1 and K≥9, k_i≥4 (indeed far larger). Because x_i≤3−1/D,

    k_i≤K−K/(3D)+1≤K,

since K/(3D)=P+1. And because x_i≥1,

    6 k_i≥2K+6.                                             (1)

For each of the exactly TWO original vertices owned by i, create a fresh directed chain of K vertices, consecutive internal arcs pointing from start to end. For each original arc u→v, add one arc from end of u-chain to start of v-chain. No other arcs in this original-graph expansion. For each i-chain assign at least one vertex to EACH of its k_i clones, possible by k_i≤K, leaving K−k_i extras per chain. Assign all those extras among the clones of i subject to combined (across both chains) capacities at most four extra vertices per clone, except three designated privileged clones whose extra capacity is three each. Such assignment is possible because total extra capacity =4k_i−3, and demand 2(K−k_i)≤4k_i−3 by (1). One can fill the two sets of extras sequentially using any remaining positive capacity; there is no per-chain upper bound beyond its exact residual length and total per-clone capacity. The only required condition is every clone represented at least once in each chain, already ensured. This constructs the partition of expanded chain vertices explicitly in linear time in output size.

Finally create one additional private vertex for EACH of the three privileged clones of EVERY original owner. Form a single directed cycle Q through exactly these 3P new vertices, in any fixed order, and keep Q completely disconnected from expanded original graph. A privileged clone owns its two mandatory chain vertices, at most three extra chain vertices, and one Q vertex, total≤6. Other clones own two mandatory +≤4 extras≤6. Width≤6, all owners nonempty. Graph is loop-free, simple (original source simple and all chains distinct); actual arcs only unit weight; Q length3P≥2. No parallel-arc or weighted gadget. This is the final construction (no reserve gadgets needed).

Polynomial size: D=18m²,P=18m,K=O(m³); k_i≤K, clone count Q_players=Σ k_i=O(m^4). Expanded chain vertices 36m K=O(m^4), bonus vertices3P=O(m). Internal arcs O(m^4), interchain arcs same count as original (O(m²) in source), bonus cycle O(m). All allocation target coordinates below constant3; output graph binary adjacency/owner map polynomial. Direct construction and recovery deterministic polynomial. Not relying on arbitrary rational x clone counts (which could be exponential); using explicit source polynomial-denominator family is essential.

## 4. Exact coalition value and all-or-none original ownership

For a coalition T of new clones, let S(T)={i∈N : all k_i clones of i belong to T}, and let r(T) count clones in T whose original owner is not in S(T) (partial-owner clone count). Define I_Q(T)=1 precisely when every privileged clone of every owner is in T.

We claim its game value is EXACTLY

    v_new(T)=K v(S(T)) + 3P I_Q(T).                           (2)

Proof for expanded original graph: a directed cycle that visits any vertex of one of the chains must visit the entire chain, because interior chain vertices have unique predecessor/successor along chain, only the first node may have external incoming arcs and only last external outgoing arcs. A directed cycle cannot stay in a proper chain segment, which is acyclic. If any one clone of owner i missing, at least one node of EACH original i-chain is absent in induced coalition graph; neither chain can participate in a directed cycle. Conversely when every clone of i present, both its chains entirely present. Thus directed cycle packing projects onto cycle packing of original graph induced by the fully-present owners S(T): each visited chain contributes one original vertex, interchain arcs precisely original arcs, a simple expanded cycle cannot project to repeated original vertex because would repeat chain, and disjoint expanded cycles project to disjoint original vertices. Conversely every original packing lifts by using each visited chain in full, weight scaled by K. This also handles cycles of length2, no zero-loop contribution, and incomplete chains adjacent to full chains cannot create new cycles because any closed cycle visiting chain must traverse it. Hence expanded part value exactly K v(S(T)), not merely lower bound.

Bonus Q is disjoint, so its cycle packing value equals 3P if all its vertices present, zero otherwise: a proper induced subgraph of a single simple directed cycle contains no directed cycle. Its vertices present iff all privileged clones in coalition, exactly I_Q(T). Combining independent components proves (2). Grand T includes all clones, so v_new(all)=K V+3P. A proper coalition cannot have S(T)=N because full ownership of all original owners means every clone included. A singleton new clone has S empty (k_i≥4), I_Q=0 (Q needs all 3P privileged distinct clones); therefore singleton value zero. Every nonempty coalition's value integer and nonnegative, by (2).

## 5. Equal allocation iff old tested allocation belongs to core

Let y be all-equal payoff 3 to EVERY new clone. It is efficient because

    Σ_i 3 k_i = K Σ_i x_i+3P = K V+3P.

All singleton values zero, so individually rational. For any T, number clones in it is Σ_{i∈S(T)} k_i + r(T). Its slack using (2) is

    e_new(y,T)=K[x(S(T))−v(S(T))]
                    +3|S(T)|+3 r(T)−3P I_Q(T).             (3)

Case old x core (X3C NO). For any nonempty proper T, original slack term≥0. If I_Q=0 then 3(|S|+r)≥3 because T nonempty either includes a complete owner or some partial clone. If I_Q=1, each original owner not in S contributes its three distinct privileged clones to T, counted among partial r, so r≥3(P−|S|). S proper implies P−|S|≥1. Thus remaining terms ≥3|S|+9(P−|S|)−3P =6(P−|S|)≥6≥3. Consequently every nonempty proper coalition slack at y is at least3; all singleton slacks exactly3. Empty/grand slack0 always for efficient allocations and can be ignored in lex order. Any efficient imputation z has average payoff 3 and singleton slack z_j since singleton worth0, so minimum nonempty proper coalition slack≤min_j z_j≤3. Equality requires every z_j≥3, hence all exactly3 by efficiency. Thus y uniquely maximizes minimum proper slack (least-core refinement even when first all-coalition minimum0 fixed due grand/empty). The nucleolus must therefore equal y. We do not merely claim equal is a core allocation; uniqueness at first nonconstant lex level is proved.

Case old x NOT core (X3C YES). Take violating proper nonempty S with x(S)−v(S)≤−1/D. Set T to all clones of owners in S and NO clones of others. Then S(T)=S, r=0, I_Q=0 because some original owner missing. By (3),

    e_new(y,T) ≤ −K/D+3 |S| <0

as K/D=3(P+1)>3P. Hence y not in new core. New core is nonempty by source Theorem3 applying to any partitioned permutation game, or the following direct proof: treat each graph vertex as a separate ordinary player, solve full assignment LP dual (nonactual edges forbidden, zero dummy loops), define per-vertex payoff a_u+b_u≥0 with sum grand optimum. Every vertex coalition value bounded by sum these payoffs via assignment constraints. Aggregate those payoffs into new clone owner blocks; arbitrary clone coalition union of vertices has value≤aggregate payoff, so core allocation exists. Thus some efficient imputation has all slacks≥0; y has negative slack and cannot be nucleolus. There is no appeal to a core existence claim for a different ownership partition; proof applies directly to constructed graph. This is also why source hard core-membership reduction suffices, rather than unsupported implication that coNP-hard membership automatically means nucleolus hardness.

We proved exact equivalence

    X3C has no exact cover  iff  nucleolus(new game)=3·1.

Given exact nucleolus oracle for width≤6 unweighted games, one call then compare all coordinates to integer3, return X3C YES iff mismatch. Thus NP-hard to compute, NP-hard non-equality and coNP-hard equality under many-one mapping of decision instances. The graph is explicit unweighted and size polynomial, no numerical approximation or hard oracle needed in reduction. Since width≤6, hardness all larger fixed upper widths and unrestricted class, but widths2–5 remain open here. If source phrase 'fixed width c' means exactly c not ≤c, pad a block with isolated dummy-unmatched vertices to achieve exactly6 (or larger c) without changing values; padding never creates cycles and all singleton values unaffected. 

## 6. Upper complexity of exact nucleolus, both weighted/unweighted grouped games

For arbitrary explicit partitioned permutation game, coalition value v(S) polynomial (assignment on union of its vertex blocks), rational with bit length polynomial in graph and utility encoding. Core nonempty by aggregation argument above. Apply same finite lexicographic stage algorithm as ordinary companion, but use NP oracle for separation rather than claimed polynomial cycle separation: for a rational candidate x, explicit feasibility and efficiency checked directly. To check core, ask whether some coalition has v(S)>x(S), an NP predicate with S as witness and value by assignment. To check any stage outside-span inequality at rational (x,t), ask whether some S with indicator outside rational span U has x(S)−v(S)<t; again NP predicate (Gaussian elimination and assignment polynomial). A violating S recovered in polynomially many such queries by standard self-reduction fixing its membership bits sequentially; then exact v(S) gives separating rational inequality. Thus deterministic polynomial-time rational LP optimization with NP oracle. At each stage use relative-interior optimal face point via polynomial LPs, select universally tight outside-span coalition by finding any minimizing slack outside U at that exact point (NP query with equality to known stage t; exists by stage optimality). Independent indicator increases rank, at most n stages. All prior span and lex correctness arguments from ordinary companion use only coalition inequalities, not graph structure, and apply here unchanged. The compact efficient nonnegative simplex, t∈[0,V], coefficient rows 0,±1, common input denominator product, and extended variables (x,t_1,...,t_j) lex vertex determinant bound give uniformly polynomial bit size for exact output and intermediate thresholds. Hence in FP^NP. Since restricted X3C NP-hard under polynomial many-one maps and one exact function query to width-six class decides X3C, every FP^NP function reduces to this function under polynomial-time Turing reductions by simulating each NP oracle query via X3C and one nucleolus call. Thus FP^NP-complete under that explicitly stated Turing reduction notion, not many-one functional completeness. Even if one prefers simply polynomial-oracle upper plus NP-hardness, no stronger conventional class equivalence needed.

## 7. Scope and priority

Both branches of source OP1 addressed: ordinary all nonnegative rational permutation games deterministic P by span-avoiding directed cycle (separate reviewed candidate), partitioned fixed width6 already NP-hard and FP^NP upper/completeness under Turing. Q076 asks ordinary only; covered by ordinary explicit LP construction, no external submission. The present proof uses prior source's own X3C core-membership theorem as hardness starting point but adds exact clone-chain + privileged cycle transformation guaranteeing equal nucleolus iff tested allocation in core. No previous hardness statement for nucleolus derived solely from coNP-hard membership. No claim width2,3,4,5 threshold or medical allocation policy; idealized graph-cooperative game mathematics. Independent reviews requested of ownership capacity, original-cycle contraction, privileged bonus partial owners, singleton criterion/core nonempty, polynomial denominator and fixed width, and oracle bit scope. No public edits.
