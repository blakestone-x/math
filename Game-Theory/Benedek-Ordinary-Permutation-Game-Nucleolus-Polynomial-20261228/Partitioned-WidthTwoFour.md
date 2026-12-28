# Sharp weighted width-two hardness and stronger unweighted width-four hardness for partitioned permutation-game nucleolus

Frozen candidate extension of independently cold-reviewed width-six unweighted theorem exact17,019 B `Benedek-Biro-Csaji-Johnson-Paulusma-Ye-PartitionedPermutationGameNucleolus-OpenProblem1-StrongNPHard-WidthSix-Unweighted-UnanimityCloneChains-EqualAllocation-Companion-20261229.md`, and ordinary poly theorem20,729 B. Primary Benedek–Biró–Csáji–Johnson–Paulusma–Ye EJOR333(2) (2026) 567–586 DOI10.1016/j.ejor.2025.12.046 §5 OP1 asks both models; final PDF https://real.mtak.hu/237467/1/1-s2.0-S0377221725010136-main.pdf. Their Theorem3 proof pp571–572 (arXiv2312.16653 lines170–277) supplies width2 graph hard family for core membership, not nucleolus, and nonempty core every partitioned game. New result below alters source tested allocation to force a strictly positive proper-coalition slack gap on NO Exact 3-Cover instances; this eliminates privileged bonus and permits lower width.

Theorem: exact nucleolus NP-hard for **positive integer weighted directed-graph partitioned permutation games of width exactly two** (polynomial magnitude utilities), yielding sharp weighted P vs NP-hard width1/2 (ordinary weighted width1 polynomial in separate manuscript). For unweighted directed-graph partitioned permutation games, exact nucleolus NP-hard already width at most4, with no claim for unweighted widths2–3. Equal-nucleolus decision coNP-hard and non-equal NP-hard; FP^NP upper and polynomial Turing completeness inherited from width-six manuscript. Source original unweighted branch already addressed by width-six, improved here; not another named solve count. No medical or physical application claim. Weighted model is a graph with a specified directed arc set and positive arc utilities; missing arcs forbidden and zero dummy loops for unmatched only. We explicitly avoid confusion with complete utility matrices where putting zero on a missing arc permits its use; ordinary complete matrix width1 theorem separately covers that convention. Priority provisional, parent source gate same, no first general clone technique claim or public edits.

## 1. Strict core-gap refinement of the source X3C construction

Use the SAME source graph from restricted Exact 3-Cover (3m elements, 3m triple sets, each element belongs to exactly three sets). Owners A_i (3m) each own a_i and b_i; X_j (6m) each own x_j and y_j; T_j^l (9m) each own s_j^l and t_j^l. Arc sets: b vertices single 3m-cycle, x vertices single 6m-cycle, t triples separate directed 3-cycles, s↔a bipartite occurrence edges (each s adjacent only its designated element a), and all s↔y complete bipartite opposite arcs. No other arcs. All unweighted, original width2. P=18m owners, grand value V=36m (source proof full coverage via choose one distinct occurrence per a_i, then remaining s pair with y, and b/x/t cycles). Source prior hard graph not new. Modify tested allocation to

    ε0=1/(18m),
    x_A=3−(1/3+ε0)/(3m)=3−(6m+1)/(54m²),
    x_X=3−(2/3−ε0)/(6m)=3−(12m−1)/(108m²),
    x_T=1+1/(9m).

Common denominator D=108m². All x_i∈(1,3) for m≥1, x(N)=36m since aggregate A/X deficits total1 and T excess1. Unlike source's original x, the modified values have strict gap on all nonempty proper coalitions in NO instances.

**Lemma.** If Exact 3-Cover YES, some proper coalition has slack −ε0. If NO, every nonempty proper coalition S has x(S)−v(S)≥1/D. In either case efficient x.

YES: choose all A owners, no X, and all 3m T owners for chosen m triples of exact cover. Its a/s two-cycles cover all selected a,s, all b cycle, all its t cycles; v(S)=12m, x(S)=12m−ε0, as source graph argument.

NO: let a,b,h denote numbers of A,X,T owners in S respectively (b is count, not vertex symbol). Let z=a+b. The b_i cycle is wholly present only if a=3m, and the x_j cycle only if b=6m. All covered t vertices at most h, and remaining a_i,y_j,s_j^l bipartite portion has at most 2min(z,h) covered vertices because on a directed cycle in that bipartite part equal numbers on both sides. Consequently

    v(S) ≤ 3m·1_{a=3m}+6m·1_{b=6m}+h+2min(z,h).             (1)

Set

    d= −[(1/3+ε0)/(3m)]a −[(2/3−ε0)/(6m)]b + h/(9m).

Then x(S)=3z+h+d, with d≥−1 and d>−1 whenever at least one of a,b not full. We check every proper nonempty S.

* Neither block full: slack ≥3z−2min(z,h)+d≥z+d. If z≥1, d>−1 makes strictly positive; if z=0 then h>0, d=h/(9m)>0.
* Both full: z=9m, h≤9m−1 since proper; lower 18m−2h+d≥1.
* X full, A not full: lower 3z−6m−2min(z,h)+d≥a+d. If a≥1, positive. If a=0 then z=6m. For h≤6m−1 lower≥2+d>0. For h≥6m, lower equals d≥−(2/3−ε0)+6m/(9m)=ε0>0.
* A full, X not full: lower 3z−3m−2min(z,h)+d≥b+d. If b≥1 positive. If b=0 then z=3m. For h≤3m−1 lower≥2+d>0. If h≥3m+1 lower equals d≥−(1/3+ε0)+(3m+1)/(9m)=ε0>0. Only h=3m remains, where (1) gives v≤12m. Equality would require all t vertices covered, hence selected T owners are whole triples (every t vertex can only be covered by its own entire 3-cycle), exactly m triples. It also requires all 3m a vertices matched into the 3m selected s vertices; each s corresponds to its designated element only, so all elements are covered without overlap by the selected m triples: exact cover. Under NO this impossible, hence integer v≤12m−1 and slack≥1−ε0>0.

These exhaust all proper nonempty cases. Every slack is rational with denominator dividing D, so strict positivity implies ≥1/D. This proves lemma with independent explicit case check; no inference of strictness from old source equivalence. In both YES and NO grand efficiency and core nonemptiness of the game itself still hold.

## 2. Weighted width exactly two construction (sharp)

Choose K=D. Create k_i=K x_i integer clones of each original owner i, each k_i≥2 and k_i<3K. For each of the EXACTLY TWO original vertices u owned by i create directed chain of k_i nodes, one assigned to each of i's clones. Every internal chain arc has positive integer utility 1. For every original arc u→v, add link from last node of u-chain to first of v-chain with integer utility

    4K − (k_i−1) > K > 0                                     (2)

(where i is owner of u). No other arcs; simple loop-free weighted digraph. Every clone owns exactly one node in each of the two chains of i, width2 precisely. Number of expanded nodes and arcs polynomial: K=O(m²), k_i<3K, P=O(m), original graph O(m²) arcs, expanded chains O(m³), and weights ≤4K polynomial, so even unary-magnitude utilities acceptable. No zero actual arcs.

For new coalition T, S(T) are fully represented original owners (all their clones present), r(T) number of partial-owner clones in T. Missing a clone makes EACH of its owner's two chains incomplete; any directed cycle meeting chain must traverse it entirely, since only first node gets external incoming and last external outgoing links. Conversely all chains of full owner present. Contract chains in any directed simple cycle packing; gives original packing on S(T), and vice versa. Each visited original u contributes its chain internal utility k_i−1 plus one outgoing link utility 4K−(k_i−1), exactly 4K. Thus

    v_new(T)=4K v(S(T)).                                      (3)

Equal payoff y=4 per clone efficient because total 4Σk_i=4K V. Singletons worth0 because k_i≥2 and no bonus vertices; proper T cannot have S(T)=N. For X3C NO, every nonempty proper T with S nonempty has slack 4K[x(S)−v(S)]+4r≥4K/D=4; if S empty slack 4r≥4. All singleton slacks4, so by efficiency every allocation has minimum proper slack≤4, equality forces all identical4. Hence y uniquely maximizes minimum nonconstant slack and is nucleolus. For YES, take full clone sets of violating exact-cover coalition S, no partial owners. Its slack 4K(−ε0)<0; y not core, while weighted partitioned game core nonempty via assignment dual on graph vertices then aggregation to clone owners. Thus y not nucleolus. One exact oracle query and equality check decides X3C. Weighted width2 NP-hard, strongest sharp fixed-width distinction against ordinary weighted width1 polynomial algorithm.

## 3. Unweighted width-at-most-four construction

Still use strict-gap modified x of Section1. Add to each original T owner a disjoint private directed 2-cycle on two NEW vertices of that same owner, no other arcs incident to them. This changes T owner width from2 to4; A/X unchanged width2. For any original-owner coalition S, value increases exactly 2·(#T owners in S) by independent private cycles; shift tested x_T by2, leave A/X untouched. Denote augmented graph value v' and allocation x'. Every coalition slack unchanged, so strict core-gap lemma exactly preserved, grand efficiency holds. Now

    x'_T=t=3+1/(9m),  x'_A=x_A<t,  x'_X=x_X<t.

t positive rational, D common denominator. Let K=D t=324m²+12m integer and let k_i=D x'_i integer. Then k_i≤K, every k_i≥2, and k_T=K. Also for A/X, t≤2 x'_i (both x_A,x_X>2 and t≤28/9<4). For each augmented original vertex of owner i, expand into directed chain of COMMON length K, all actual arcs unit weight, original arcs linking chain exits to entries as earlier. For T owner (four vertices, four chains), each chain has exactly k_T nodes; assign one node per clone in every chain, width exactly4. For A/X owner (two vertices), assign at least one node of each chain to every clone, then distribute 2(K−k_i) extras with combined extra capacity2 per clone. Feasible since 2K≤4k_i by t≤2x'_i. Thus width≤4. Every clone owns at least one node of every chain of its owner; gate exact. No supplemental privileged bonus. Graph polynomial O(m³) vertices and polynomial arcs (K=O(m²), augmented original graph O(m) vertices). All unweighted, original cycles lift and contract exactly; complete-owner value v_new(T)=K v'(S(T)).

Equal clone payoff y=t is efficient since t Σ_i k_i=t D v'(N)=K v'(N). Again singleton worth0 because k_i≥2, and proper T implies S(T) proper. If NO, S nonempty yields slack K[x'(S)−v'(S)]+t r≥K/D=t; if S empty slack t r≥t. Singleton average upper t and uniqueness gives y nucleolus. If YES, original cover coalition S has negative slack even after private-cycle augmentation; take all its clones only, obtain negative scaled slack. Core guaranteed nonempty by same assignment dual aggregation, so y not nucleolus. NP-hardness even unweighted width≤4. Padding an isolated vertex in an owner block if desired makes exactly4 (T already exactly4 here). No unweighted width2 or3 claim.

## 4. Complexity and support

Both constructions deterministic explicit graph/owner mappings from restricted X3C, using tested vector solely to choose clone counts and the exact comparison output. For each graph all coalition values computable polynomial by assignment; nonempty core by vertex-level assignment dual sum then block aggregation. Exact nucleolus in FP^NP using generic rational lex-LP stages and NP separation for violated outside-span coalition (as detailed in width-six companion). Output is rational polynomial-bit; use exact equality to known 4 or t, not rounding. Thus weighted width2 and unweighted width4 functions are FP^NP-complete under polynomial Turing reductions, no stronger functional many-one completeness asserted. Ordinary weighted width1 P remains prior-aware companion proof. Full named OP1 has P ordinary and NP-hard grouped; width-threshold distinction sharp for weighted, unweighted unknown widths2–3. No physical, medical allocation or policy claim. Cold reviews requested specifically modified strict NO-gap case split, integer positive link weights in weighted graph, clone chain capacity, exact efficiency and singleton uniqueness. No public edits.
