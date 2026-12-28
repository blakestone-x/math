# Reversible one-step critical sets: an approximation-preserving compiler for all monotone formulas, and a converse to monotone circuits

Candidate result answering a substantial portion of the approximation question in Thiago Marcilon and Murillo Inácio da Costa Silva, *Parameterized complexity of the f-Critical Set problem*, Discrete Applied Mathematics 388 (2026), 222–236, DOI [10.1016/j.dam.2026.03.040](https://doi.org/10.1016/j.dam.2026.03.040), latest [arXiv:2511.11546v4](https://arxiv.org/html/2511.11546v4), Section 5 (final paragraph, HTML lines 482–483). The paper leaves the existence of efficient approximation algorithms as a research direction. We prove a strong negative result for uniform approximation even on connected bipartite graphs of diameter at most four with thresholds between one and the degree. More generally, ordinary minimum monotone satisfying assignment for every explicitly represented monotone formula reduces to reversible critical-set minimization with arbitrarily small multiplicative loss, and critical-set minimization reduces exactly to minimum monotone satisfying assignment for polynomial-size monotone circuits.

Mandatory previous priority: Zixuan He, [WRS-P005017-v1, 10 Dec 2026](https://worldresearchstate.com/research/papers/WRS-P005017/v/1/), already proves the source's separate no-polynomial-kernel question, via a small-universe Set Cover support gadget, with thresholds at most degree, connected bipartite diameter at most four and vertex cover number at most twice the seed budget. The author independently rediscovered that exact mechanism and discarded it as a novelty claim. Internal repository Dec22 commits [7b7e835](https://github.com/blakestone-x/math/commit/7b7e835afe9c70854aab3ce1f2648c8149d59548) and [8bf9289](https://github.com/blakestone-x/math/commit/8bf928905bd0303ce743d56e5da12d2920e971be) prove related quadratic FPT/ETH and kernel lower bounds; the kernel claim must credit the earlier He result. Neither their inspected proofs nor He contain the present all-formula approximation compiler. The irreversible treewidth problem in the same source is already an immediate prior consequence of Vector Dominating Set hardness (Betzler–Bredereck–Niedermeier–Uhlmann, [DOI 10.1016/j.dam.2011.08.013](https://doi.org/10.1016/j.dam.2011.08.013), Corollary 1, 2012), because one-round irreversible activation is exactly vector domination. None of these earlier results is claimed here.

## 1. Exact source dynamics and theorem

Given a finite simple graph G=(V,E), with integer thresholds f(v)≥1, update every vertex simultaneously by flipping its binary state precisely when at least f(v) of its neighbors have the opposite state. A seed set S is an f-critical set if all vertices are active at time at most one and thereafter remain active. This is exactly the source Rule R1 and critical-set definition in Section 1. Positive thresholds imply the all-active state is fixed. Consequently the necessary and sufficient local condition is

    v∉S: |N(v)∩S| ≥ f(v);
    v∈S: |N(v)\S| < f(v).                            (1)

The second inequality is not optional: reversing dynamics may turn initially active vertices off. Write OPT_R(G,f) for the least |S|. For positive thresholds this optimum is finite, since S=V always works.

A monotone formula is a finite explicitly given rooted syntax tree with AND and OR internal gates, positive-variable leaves, and nonempty gate fan-ins. Variables may repeat arbitrarily; internal gates are occurrences, not shared DAG nodes. Write OPT_F(Φ) for the minimum number of distinct variables assigned one to make its root true. Constant inputs can be simplified, irrelevant variables discarded, and constant or single-variable formulas handled separately in polynomial time; consider any nonconstant formula with at least one internal gate and OPT_F≥1.

Theorem 1 (formula compiler). For every fixed δ>0 there is a polynomial-time transformation from each such formula Φ to a connected finite simple bipartite graph with diameter at most four and thresholds 1≤f(v)≤deg(v). Every critical seed set S in the output can be mapped in polynomial time to a satisfying assignment A, and

    |A| / OPT_F(Φ) ≤ (1+δ) |S| / OPT_R(G,f).

The construction permits a distortion 1+δ with input rational δ∈(0,1] and size polynomial in the formula length and 1/δ. There is no claim here of a polynomial dependence on log(1/δ).

Corollary 2. For every fixed ε∈(0,1), unless P=NP there is no polynomial-time algorithm approximating reversible f-critical-set minimization within factor 2^[(log_2 N)^(1−ε)] on this graph class, where N=|V(G)|. In particular no polylogarithmic or constant-factor polynomial-time approximation exists unless P=NP. This transfers the known MMSA3 hardness and is not a new PCP lower-bound theorem. No claim of a sharp matching general approximation ratio.

Theorem 3 (converse). For arbitrary finite simple graphs and positive thresholds normalized to 1≤f(v)≤deg(v)+1, one can build an explicit polynomial-size monotone AND/OR circuit C(x_v:v∈V) such that C accepts exactly those subsets T containing a critical set. Its minimum satisfying weight equals OPT_R(G,f). Every accepting T can be decoded in polynomial time to a critical set S⊆T, so this reverse reduction introduces no approximation loss. This theorem is about circuits (shared subgates allowed), not a polynomial-size formula expansion.

## 2. Graph compiler for all formula depths

All vertices in the following construction are distinct except that every occurrence of the same variable uses a single corresponding variable vertex. Let g be an internal gate at depth d(g) (the root has depth zero). Let b_g=d(g)+1. If g is an AND gate it has m_g=1 permissible proof option, containing all its children. If it is an OR gate it has m_g equal to its number of children and one permissible proof option per child.

For each internal gate create a left-side gate vertex g. For each distinct variable create a left-side variable vertex x. For every proof option of g create b_g distinct right-side witness vertices, its witness bundle. Each witness vertex is adjacent to g and to every child in that option (internal child gate vertex or corresponding variable vertex); repeated appearances of the same variable in an AND option add just one edge from a witness to that vertex. Each witness also has one neighbor h described below, a common left-side hub. Give every witness threshold f=1. Call the witnesses belonging to g's own options outgoing from g, and witnesses belonging to its parent's option incoming to g. A nonroot internal gate occurs in a unique parent option, because its parent is an AND (one option containing it) or an OR (its individual option) on an explicit syntax tree. Hence it has exactly b_parent=d(g)=b_g−1 incoming witness vertices. The root has zero incoming, likewise b_root−1. Every g has exactly b_g m_g outgoing witness vertices. Give it threshold

    f(g)=b_g m_g.                                         (2)

For a variable x let d_x denote the number of incident witness vertices, counting distinct witness vertices, not leaf occurrences. Put D=max_x d_x. Give each variable x threshold f(x)=d_x+1.

Let L=max{1, max_g b_g m_g, max_x(d_x+1)}. Create L distinct right-side hubs h_1,...,h_L and a single left-side hub h. Join h to every h_i. Join every gate and variable vertex to every h_i. Attach one private leaf to each hub (opposite part), with threshold one, and set the hub's threshold equal to its final degree, including this leaf. The hub threshold is positive and does not exceed degree. Every witness's previously specified neighbor h is now defined.

Attach a private right-side degree-one leaf z to the root gate, with threshold one. It will enforce activation of the output.

Let W be the number of witness vertices, I the number of internal gates, H=L+1 the number of hubs, and C=I+W+H+1. Let

    B = ceil[2(C+D+1)/min{δ,1}].

For every distinct variable x create B private right-side clone vertices, each adjacent to x and h, with threshold one. This finishes construction; there are no other edges. The root leaf and hub leaves are distinct from clones and witnesses. Thresholds on every gate and variable meet the degree bound because they have L right-hub neighbors. All witness/clone/pendant thresholds are one and every such vertex has neighbors. Thus all thresholds lie in [1, degree], stronger than the source's allowance of degree+1.

The graph is simple and bipartite by explicit left/right assignment. Every vertex except the root leaf is a hub or adjacent to a hub (left nonhubs to right hubs, right nonhubs to h; each hub leaf belongs to the appropriate opposite side). The hub subgraph is complete bipartite. Consequently any two vertices other than the root leaf are at distance at most four (same side at most four via opposite hubs, opposite side at most three). The root leaf z is adjacent to a left root gate adjacent to all right hubs. It can reach any left vertex adjacent to a right hub in three steps, and any right vertex adjacent to h in four steps via a right hub and h. Hubs and the root itself satisfy the same or shorter bound. Thus the graph is connected of diameter at most four.

Polynomial size: let M be the number of nodes including all leaf occurrences of the explicit syntax tree. Sum of m_g over internal gates is at most M (each AND contributes one≤ its positive number of children; each OR contributes its fan-in; sum of child counts M−1). Depth at most M, so W=Σ b_g m_g=O(M²), D≤W, L=O(M²). There are at most M distinct variables, and B=O(M²/min{δ,1}). Thus N=O(M³/min{δ,1}), with explicit edges polynomial (even O(N²) suffices). Thresholds are integer, representable in O(log N) bits. No exponential expression expansion of a circuit has been used.

## 3. Soundness: every critical set gives a satisfying assignment

First each hub and the root gate must belong to every critical S. More generally if a vertex p has a private leaf z of degree one and threshold one, p must be seeded: if p is not seeded, then z, regardless of its initial state, violates condition (1). If z is not seeded it has zero active neighbors; if seeded it has one inactive neighbor and flips off. This proves mandatory seeding for all hubs and root.

For a witness w with threshold one, if w is in S then every neighbor of w must be in S by (1). In particular its parent gate g and all option children are seeded. If g∈S, at least one of its outgoing witnesses must be in S: otherwise all b_g m_g outgoing witnesses are inactive, already reaching the threshold f(g) in (2), contrary to stability. Thus every seeded internal gate has a seeded witness proving one permissible option, all of whose children are seeded.

Start from the necessarily seeded root and descend inductively in the formula syntax tree. At leaves value one is assigned exactly when the corresponding variable vertex is seeded. For an AND gate the only permissible option includes all children, so they are all seeded and evaluate true recursively. For an OR gate some permissible option's single child is seeded and evaluates true recursively. Thus the root evaluates true on the set A of seeded variable vertices. This deduction uses no assumption about the auxiliary seed pattern.

To compare cardinalities, if a variable x belongs to S, its threshold f(x)=d_x+1 permits at most d_x inactive neighbors. In particular at most d_x of its B private clones can be inactive, so at least B-d_x≥B-D of its clones belong to S. The variable vertices and their clone collections are disjoint. Therefore

    |S| ≥ (B−D+1)|A|.                                    (3)

No other vertices are needed in the recovered satisfying assignment. The bound is valid for every feasible S without imposing a budget or forbidding any auxiliary seeds.

## 4. Completeness and approximation ratio

For every satisfying assignment A pick a proof subtree of Φ: include the root, include all children of each included AND internal gate, choose one satisfied child of each included OR gate and recurse. Every included leaf corresponds to a variable of A. Define the seed set as follows:

* seed all hubs and not their private leaves;
* seed all variables in A and their B private clones, and no other variables or clones;
* seed all internal gates included in the proof subtree and every witness in the single chosen outgoing proof-option bundle of each of those gates, and no other gates or witnesses;
* seed the private root leaf z.

Check every vertex type against (1). Each hub has a selected opposite-side hub neighbor, hence with threshold its degree it has strictly fewer than degree inactive neighbors; it stays active. Each private hub leaf turns on because its hub is active. The root leaf remains active because its root gate is seeded. Every unseeded internal gate or variable has L active right-hub neighbors, enough for its own threshold. Every unseeded witness or clone has the active left hub h, sufficient at threshold one.

A seeded witness has all its neighbors seeded: h, the included proof gate and all option children (included internal gates or variables in A). Thus it stays active. Likewise a seeded clone sees h and its selected variable, both active. A seeded variable has all its B clones and all right hubs active; its at most d_x inactive witness neighbors cannot reach threshold d_x+1.

Finally for a seeded internal gate g, a whole outgoing bundle of b_g witnesses is active. Its remaining outgoing neighbors number (m_g−1)b_g, and it has at most b_g−1 inactive incoming witnesses. All right hubs are active, and the extra root leaf, when present, is also active. Thus its possible inactive-neighbor count is bounded by

    (m_g−1)b_g+(b_g−1)=m_g b_g−1 < f(g).

Every vertex has therefore met the exact two local inequalities. This constructs a critical set of size at most (B+1)|A|+C, since seeded auxiliary vertices excluding clones are at most I+W+H+1. In particular

    OPT_R ≤ (B+1)OPT_F+C ≤ (B+1+C)OPT_F,

where OPT_F≥1. Combining with (3), for every feasible S decoded to A,

    |A|/OPT_F ≤ (B+1+C)/(B−D+1) · |S|/OPT_R
             = (1+(C+D)/(B−D+1)) · |S|/OPT_R
             ≤ (1+δ) |S|/OPT_R.

The chosen B ensures the last inequality (B≥2(C+D+1)/min{δ,1}, and D≤C+D+1). This proves Theorem 1. The construction works at all explicit formula depths, not just three; a shared internal gate in a circuit can have multiple parents and the incoming-witness bound would fail. No formula compiler claim for arbitrary circuit DAGs.

## 5. Strong hardness with only P≠NP assumption

The minimum monotone satisfying assignment problem on AND–OR–AND depth-three formulas is MMSA3, a classical NP-hard optimization problem. Dinur and Safra, *On the hardness of approximating label-cover*, Information Processing Letters 89(5) (2004), 247–254, [DOI 10.1016/j.ipl.2003.11.007](https://doi.org/10.1016/j.ipl.2003.11.007), Theorem 3, [author PDF indexed page 6](https://www.wisdom.weizmann.ac.il/~dinuri/mypapers/lcover.pdf#page=6), establishes NP-hardness within a factor of the form 2^[(log m)^(1−1/(log log m)^c)] for a fixed 0<c<1/2 and suitable instance size m. The original direct PDF endpoint was temporarily unavailable on the current server, but its exact theorem is indexed and independently corroborated by the author's ECCC report [TR99-015](https://eccc.weizmann.ac.il/report/1999/015/download/#page=3) and the primary contemporary work Chlamtáč–Makarychev–Vakilian, [arXiv:2302.00213v2, Section 1.1 lines 64–68](https://arxiv.org/html/2302.00213v2), which restates the factor in terms of the number m of sets and even for Red-Blue Set Cover with each set containing one blue and two red elements. Those bounded-size sets translate to explicit depth-three formulas of O(m) nodes (after removing unused elements). Thus the required hardness is indeed with respect to explicit polynomial-size formulas, not only the number of input variables of an arbitrarily long formula. See also Guruswami–Lin–Ren–Zheng, [arXiv:2607.06852v1, Section 1 lines 37–43](https://arxiv.org/html/2607.06852v1), defining MMSA3 with top AND and citing the Dinur–Safra factor. The exact PCP hardness is prior, not a theorem claimed here.

It follows in particular that for every fixed ε'>0, no polynomial-time 2^[(log_2 M)^(1−ε')] approximation exists for these explicit formulas unless P=NP (varying the base is harmless after reducing ε'). Fix δ=1 in our compiler; N≤C0 M³. If there were a polynomial-time algorithm of factor 2^[(log_2 N)^(1−ε)] for the target graph class, then our decoder gives a source approximation of factor 2·2^[(log_2(C0 M³))^(1−ε)]. For all sufficiently large M this is less than 2^[(log_2 M)^(1−ε/2)], because the ratio of corresponding exponents tends to zero. Boundedly small source inputs can be handled by exhaustive search. This contradicts the known MMSA3 NP-hardness under P≠NP, proving Corollary 2.

An alternative direct source is classical MinRep (a special depth-three formula whose AND options each have two labels), Kortsarz Algorithmica 30 (2001), 432–450 [DOI 10.1007/s00453-001-0021-y](https://doi.org/10.1007/s00453-001-0021-y). Its standard quasi-polynomial complexity assumption also transfers, but the above Dinur–Safra restriction yields the stronger P≠NP conditional result, so do not impose an unnecessary quasi-polynomial assumption. Later Hirahara [ECCC TR22-119, Lemma 5.5](https://eccc.weizmann.ac.il/report/2022/119/download/#page=20) records depth-three MMSA hardness n^{1/(log log n)^O(1)} under P≠NP; we do not require this strengthening or make a sharper explicit exponent claim with its potentially different size convention.

## 6. Exact reverse reduction using monotone circuit pruning

Take an arbitrary graph and normalized positive thresholds 1≤f(v)≤d(v)+1. Let a_v=d(v)-f(v)+1≥0. Condition (1) for a seeded vertex is equivalent to requiring at least a_v seeded neighbors. Given a proposed allowed set T (not necessarily itself critical), define a decreasing sequence

    R_0=T;
    R_{j+1}={v∈R_j : |N(v)∩R_j|≥a_v}.

It stabilizes after at most N=|V| rounds, since any strict round deletes at least one vertex. Let R*=R_N. For any critical set S⊆T, induction gives S⊆R_j for all j, because every v∈S has at least a_v neighbors in S. Hence S⊆R*. Every vertex of R* satisfies its selected inequality by stabilization. If there exists v outside R* with fewer than f(v) neighbors in R*, no critical set supported in T can exist: every possible S is contained in R* and v is outside S too, so unselected activation fails. Conversely, if no such v exists, then R* satisfies both inequalities (1), and is a critical set contained in T. Thus R* is the unique largest subset of T satisfying selected stability, and it is critical exactly when T contains some critical subset.

The map T↦R* is monotone under inclusion. More strongly it can be evaluated by a polynomial-size monotone Boolean circuit on input bits (x_v): define y_{0,v}=x_v and

    y_{j+1,v}=y_{j,v} AND THR_{a_v}(y_{j,u}:u∈N(v)),

where THR_a is a positive threshold test (THR_0=1). Any such threshold gate on d bits can be expressed by O(d²) AND/OR gates and constants, e.g. dynamic programming for at least r of the first i bits via T(i,r)=T(i-1,r) OR (z_i AND T(i-1,r-1)) with the standard boundary constants. After N stages output

    AND_{v∈V} [ y_{N,v} OR THR_{f(v)}(y_{N,u}:u∈N(v)) ].

A threshold greater than its number of inputs is identically zero. This circuit has polynomial size by explicit wiring (a crude O(N^4) bound suffices) and accepts exactly the T containing a critical subset. Constants can be folded out if one requires constant-free formulas or circuits, with trivial instances handled separately. The optimum Hamming weight among accepted T equals OPT_R: each minimum critical set is accepted, while every accepted T contains the critical R* of no larger size. Running the pruning decoder is polynomial and introduces no loss for any approximate minimum satisfying input. This proves Theorem 3.

In particular the increasing closure of the feasible critical sets has a polynomial-size monotone circuit representation. The result is not a claim that critical sets themselves are upward closed (this can fail because selected vertices may flip), nor that monotone circuit MMSA reduces back at arbitrary depth with shared gates. Together the two reductions place the approximation complexity between formula MMSA and circuit MMSA and give an explicit broad mechanism rather than only a threshold Set Cover reduction.

## 7. Priority and limitations

Original source latest v4 April 7 2026 Section 5 explicitly asks the approximation question and still lists the separate kernel and irreversible treewidth directions. Direct WRS live archive, 13,749 papers at check: exact ID 2511.11546 yielded precisely He WRS-P005017-v1 on the kernel question; broad reversible critical yielded 13 matches of which only that one is relevant. The full source summary reproduces exactly the shared-support small-universe Set Cover proof; no approximation/compiler statement. Project Diderot 330 papers, reversible critical query zero. Conventional exact source/author + approximation searches produced original and general TSS/Vector Domination literature, no matching reversible all-formula compiler. Internal exact source query 2511.11546 returned zero (commit indexing incomplete), author Marcilon zero, but reversible critical returned the two exact Dec22 parameter complexity commits cited above, inspected directly; no approximation theorem/compiler found there. This records live bounded checks, not comprehensive novelty or external validation.

Standard critical-set FPT in the seed budget remains compatible with our negative polynomial-time approximation result: the compiler increases the seed optimum by a factor depending polynomially on the full formula length, not on the source optimum parameter only. No FPT-inapproximation claim. No conclusion about fixed or majority thresholds, planar graphs, or narrow graph classes beyond connected bipartite diameter at most four. No full sharp approximability threshold. Independent mathematical and prior cold reviews required before release.
