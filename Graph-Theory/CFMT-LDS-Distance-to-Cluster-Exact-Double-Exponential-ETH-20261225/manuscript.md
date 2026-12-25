# Locating-Dominating Set parameterized by distance to cluster: exact double-exponential complexity

Candidate complete conditional complexity classification, December 25, 2026. Independent mathematical and priority audits required. The lower bound assumes ETH; the upper bound and reduction identity are unconditional. Not a new claim about the feedback-edge kernel.

## Abstract

Chakraborty, Foucaud, Majumdar and Tale (arXiv:2411.17948v1, concluding §6) ask whether their slightly superexponential Locating-Dominating Set algorithm for vertex cover generalizes to distance to cluster. We show that it cannot unless the Exponential Time Hypothesis fails, by proving an optimal double-exponential time dependence. For the lower bound, encode every element of a 3-dimensional matching instance as a distinct subset of a logarithmic-size modulator; each triple is a three-vertex clique, and each modulator vertex has two private leaves. In every optimum one may select the modulator and one leaf per modulator vertex. A triple clique can then be left entirely unselected precisely when its element codes do not repeat among the other unselected cliques, yielding an exact objective identity with maximum set packing. The lower bound holds even with an optimal modulator supplied, independent modulator vertices, and remaining cliques of order at most three. For the upper bound on arbitrary cluster modulators, a dynamic program tracks the used codes of empty cliques, unresolved distinctions among the unselected modulator vertices, and a three-state status for each modulator vertex's possible cross-clique collision. This gives an algorithm of running time 2^{2^{O(k)}} n^{O(1)}, matching the ETH lower bound against 2^{2^{o(k)}} n^{O(1)}.

## 1. Source, prior and theorem

For a finite simple graph G, a locating-dominating set D is a vertex subset such that every vertex v outside D has nonempty selected open neighborhood N(v)∩D and these neighborhoods are pairwise different as v ranges over the outside vertices. Let γ_L(G) be its minimum cardinality. The decision form asks whether γ_L(G)≤d.

A cluster graph is a disjoint union of complete graphs; the distance to cluster k is the minimum cardinality of a vertex set C whose deletion leaves a cluster graph. We call C a cluster modulator. This parameter may be smaller than vertex cover.

Dipayan Chakraborty, Florent Foucaud, Diptapriyo Majumdar and Prafullkumar Tale, *Structural Parameterization of Locating-Dominating Set and Test Cover*, arXiv:2411.17948v1, November 26, 2024, Theorem 1 proves an algorithm with time 2^{O(vc log vc)} n^{O(1)} parameterized by vertex cover vc. Their §6 (Conclusion, HTML lines 616–617) asks whether this can generalize to distance to cluster, alongside the separate open issue of single-exponential dependence for vertex cover. We answer the distance-to-cluster question negatively under ETH, and provide a matching upper bound. This does not settle the single-exponential vertex cover question or the analogous number-of-items parameter for Test Cover.

Márcia Cappelle, Guilherme Gomes and Vinícius dos Santos, *Parameterized algorithms for locating-dominating sets*, arXiv:2011.14849v2, October 2023, printed pp 9–10, Theorem 8, give a kernel of order O(2^{8^k+3k}) for distance to cluster. This is **double exponential** in k, despite the section title using exponential informally. Their January 2026 journal version appears in Theoretical Computer Science 1060, article 115641, DOI10.1016/j.tcs.2025.115641, and § on distance to cluster gives the same structural parameter direction. Kernel-plus-naive enumeration gives a triple-exponential time bound, not the sharp runtime claimed here. The prior reduction groups cliques by their modulator-neighborhood profiles; that idea is credited. Our upper bound avoids enumeration of the entire kernel by tracking just the relevant intersection information globally.

Chakraborty et al., *Tight (Double) Exponential Bounds for Identification Problems: Locating-Dominating Set and Test Cover*, arXiv:2402.08346, SIAM J. Comput. DOI10.1137/24M1692009, prove a double-exponential tight treewidth bound. Since unbounded cliques can make treewidth arbitrarily large even for k=0, that algorithm does not directly give a k-only double-exponential bound, and the treewidth hardness does not by itself imply hardness for small cluster deletion. Binary-neighborhood encodings are established prior techniques in that identification literature; our particular packing-via-empty-cliques reduction and matching cluster DP are the contributions.

**Theorem 1 (exact parameter-time classification).** Given an n-vertex graph G at distance k to cluster, one can compute γ_L(G) in deterministic time
2^{2^{O(k)}} n^{O(1)}. 
Unless ETH fails, no deterministic algorithm for the decision problem has running time
2^{2^{o(k)}} n^{O(1)}.
The lower bound holds even if a minimum cluster modulator C is supplied, C is independent, and every component of G−C has order at most three.

ETH means the usual Exponential Time Hypothesis, as in Impagliazzo and Paturi, *On the complexity of k-SAT*, J. Comput. System Sci. 62 (2001), 367–375, with sparsification of Impagliazzo, Paturi and Zane, JCSS 63 (2001), 512–530.

## 2. Exact packing reduction and the lower bound

Let U be a universe of q≥1 elements and let F={F_1,...,F_m} be a family of nonempty subsets of U. We first prove a more general exact reduction identity, then specialize to three-element sets. Denote the maximum number of pairwise disjoint family members by ν(F). Repeated members can be kept as separate indices without affecting ν.

Set ℓ=ceil(log_2 q)+2 and take an independent modulator C={c_1,...,c_ℓ}. Give every u∈U a distinct subset M(u)⊆C of size at least two. Explicitly, include both c_1,c_2 and encode u's number from zero to q−1 in the remaining ceil(log_2 q) bits. Add two private leaves a_i,b_i adjacent only to c_i, for every i. For every member F_j form a clique Q_j with one vertex v_{j,u} for each u∈F_j. Add edges between v_{j,u} and exactly M(u) in C; add no edges between different cliques or to the private leaves. Let G_F be the resulting graph.

**Lemma 2.** γ_L(G_F)=2ℓ+m−ν(F). The minimum cluster deletion size of G_F equals ℓ.

*Proof.* First normalize an optimal locating-dominating set D. If c_i∉D, both its leaves must be in D to dominate them. Replace one leaf by c_i. No outside vertex other than c_i could have lost a selected neighbor (that leaf's only neighbor was c_i, now selected). Earlier outside vertices hence retain domination and all old distinctions, since adding c_i cannot remove a distinguishing coordinate. The newly outside private leaf has selected neighborhood {c_i}; every previously outside vertex distinct from c_i retains at least one old selected neighbor other than c_i and the discarded leaf, so cannot have this same singleton neighborhood. This exchange preserves feasibility and cardinality. This is the leaf-normalization principle already given in CFMT arXiv:2411.17948v1 Observation 4; the proof above supplies it directly for our paired leaves.

Apply independently at all modulator vertices to ensure C⊆D. For each i, at least one of a_i,b_i must be selected to distinguish the two leaves. If both are selected, delete one: its new row {c_i} cannot collide with a previously outside row, since all clique-vertex rows contain at least the two code bits, and private leaves of other centers have different singleton rows. Hence there is a minimizing set with exactly one private leaf selected per center, and fixed cost 2ℓ on C plus their leaves.

Consider any clique Q_j. If D contains no vertex there, each vertex of that clique has selected row exactly M(u). Within Q_j codes are distinct. Two such empty cliques can coexist in a feasible solution if and only if their set-system members have disjoint elements. Thus the empty cliques form a set packing and there can be at most ν(F) of them. Every other clique contributes at least one selected vertex. This proves γ_L(G_F)≥2ℓ+m−ν(F).

Conversely, choose a maximum set packing, omit exactly its cliques, and select one arbitrary vertex from each remaining clique, along with C and exactly one leaf per center. Every unselected vertex in a nonempty selected clique has row M(u) plus the selected vertex of that clique. These rows differ within each clique because codes differ, and across distinct nonempty cliques because the additional selected coordinates are distinct private clique labels. They cannot collide with any empty-clique row (only C labels). Empty-clique rows distinct by packing. All clique rows nonempty and none is a singleton private leaf row. This proves feasibility at the lower bound, giving equality.

Finally deleting C leaves the cliques Q_j and 2ℓ isolated private leaves, a cluster graph. Conversely the ℓ vertex-disjoint induced P_3 paths a_i,c_i,b_i each must lose at least one vertex before the remaining graph can be a disjoint union of cliques (three-vertex path is forbidden induced subgraph). Therefore any cluster modulator has size at least ℓ. ∎

Now specialize to 3-Dimensional Matching (3DM) on disjoint sets X,Y,Z each of size s, with triples F⊆X×Y×Z and U=X⊔Y⊔Z, q=3s. Every triple is a three-element set. A perfect matching exists iff ν(F)=s. By Lemma 2 this holds iff γ_L(G_F)≤2ℓ+m−s. The graph has exactly 3ℓ+3m vertices and O(mℓ+ℓ) edges, polynomial in s since m≤s³. It is constructed in polynomial time and its supplied C is minimum by the induced paths. Every remaining clique has order one or three.

Under ETH, 3DM cannot be solved in time 2^{o(s)} times a polynomial in its input size. See Lin Chen, Dániel Marx, Deshi Ye and Guochuan Zhang, *Parameterized and Approximation Results for Scheduling with a Low Rank Processing Time Matrix*, STACS 2017, LIPIcs 66, 22:1–22:14, DOI10.4230/LIPIcs.STACS.2017.22, Corollary 14 (p22:11), which explicitly records this consequence of the standard linear-universe 3SAT reduction. The universe size, not a linear bound on the number of triples, is sufficient here.

Suppose the alleged faster LDS decision algorithm ran in 2^{2^{g(k)}} n^a for a constant a and g(k)=o(k). On this reduction k=ℓ=O(log s), hence g(k)=o(log s) and 2^{g(k)}=s^{o(1)}=o(s), while n^a=s^{O(1)}. Its time is 2^{o(s)}, contradicting the cited 3DM consequence of ETH. This proves the lower bound even on the stated restricted class.

## 3. Exact upper bound: local clique options

Let C be a cluster modulator of size b, and let Q_1,...,Q_t be the clique components of G−C. We will solve the problem in 2^{2^{O(b)}} n^{O(1)}. Fix a candidate A⊆C of selected modulator vertices, and put B=C−A. For c∈B write μ(c)=N(c)∩A, the fixed modulator portion of its row. For every clique vertex v define full type τ(v)=N(v)∩C and reduced code μ(v)=τ(v)∩A.

A solution selects a subset X_Q⊆Q in each clique Q. Because Q is complete, every unselected v∈Q has row μ(v)∪X_Q. Therefore within a single clique the unselected vertices must have pairwise distinct reduced codes. In particular no more than one vertex of each full type can remain unselected; if two distinct full types give the same reduced code, they cannot both leave an unselected vertex.

Record multiplicities n_Q(T)=|{v∈Q:τ(v)=T}| for all T⊆C. Enumerate choices U_Q of full types with n_Q(T)>0 such that the reduced codes T∩A (T∈U_Q) are pairwise distinct. For each type in U_Q retain one arbitrary vertex of that type unselected and select every other clique vertex. For types not in U_Q select all vertices. These local options capture all feasible solutions up to permutation of vertices having the same full type within a clique: such vertices are interchangeable by graph automorphisms fixing C and all other cliques. The cost of an option is w_Q=|Q|−|U_Q|.

There are at most 2^{2^b} options per clique, computable by subsets of the present full types. For an option define:
- P_Q={T∩A:T∈U_Q}, its set of unselected reduced codes.
- X_Q, a fixed realization of its selected clique vertices, which may be empty.
- For each c∈B, L_Q(c)=N(c)∩X_Q.
- D_Q, the set of unordered pairs c,c'∈B for which L_Q(c)≠L_Q(c').

Discard the option if X_Q=∅ and ∅∈P_Q, because that leaves an undominated vertex. Otherwise all unselected vertices in Q are dominated and pairwise distinguished. When X_Q≠∅, P_Q itself may contain the empty code, as X_Q supplies domination.

All preceding data can be computed by counting selected multiplicities n_Q(T)−1_{T∈U_Q} or explicit chosen vertices in polynomial time per option. In particular L_Q(c)=∅ iff no selected positive-multiplicity type contains c; L_Q(c)=X_Q iff every selected positive-multiplicity type contains c; L_Q(c)≠L_Q(c') iff at least one selected positive-multiplicity type contains exactly one of c,c'. This clarifies that row tests do not require enumerating all identical actual vertices.

## 4. Dynamic program and exact collision states

Process cliques in their fixed order. A partial selection consists of A and choices in processed cliques. Its state has three components.
1. E⊆2^A: all reduced codes of unselected vertices in cliques Q with X_Q=∅ among those processed. These codes must be nonempty and pairwise distinct globally, enforced in the updates.
2. K⊆binom(B,2): pairs of unselected modulator vertices whose partial selected rows are equal. Initially K= {{c,c'}: μ(c)=μ(c')}; a pair once distinguished can never become equal upon selecting in additional disjoint cliques.
3. For each c∈B a state s(c)∈{0,1,2}. Let R_c be c's selected neighbors among the processed cliques. State 0 means R_c=∅. State 1 means R_c≠∅ and c's partial row μ(c)∪R_c equals the row of an unselected vertex in a processed clique with nonempty selected set. State 2 means R_c≠∅ and no such equality.

Why does this suffice? An unselected vertex of a processed clique Q has outside-C portion exactly X_Q. If X_Q≠∅, then a collision with modulator c occurs exactly when R_c=X_Q and μ(c)∈P_Q. At most one processed clique can contain all those nonempty neighbors, and the reduced code is unique inside that clique. If state 1 occurs, it remains a collision unless a new selected neighbor of c arrives in another clique. If state 2 occurs, c already has selected outside neighbors but cannot collide with any earlier unselected row; adding neighbors in subsequent disjoint cliques cannot create a collision with old rows, and its existing old neighbors prevent collision with any future clique row (which contains no old clique coordinates). Empty-clique rows have no outside-C coordinates; they can collide only with state 0, checked through E at the end. Importantly, intermediate state 0 may later gain a selected neighbor, so one must not discard its temporary collisions with E or temporary lack of domination.

The initial state is E=∅, K as above, and s(c)=0 for every c, at cost |A|. Store for each attainable state the minimum cardinality of its partial selection. For an admissible option of the next clique Q:
- If X_Q=∅, require E∩P_Q=∅ and update E to E∪P_Q. If X_Q≠∅, leave E unchanged.
- Update K to K−D_Q.
- If L_Q(c)=∅, keep s(c) unchanged.
- If L_Q(c)≠∅ and old s(c)≠0, set s(c)=2: selected outside neighbors now occupy at least two cliques, so cannot equal the outside part of any one clique row.
- If L_Q(c)≠∅ and old s(c)=0, set s(c)=1 exactly if L_Q(c)=X_Q and μ(c)∈P_Q; otherwise set s(c)=2.

Increase cost by w_Q and minimize for coincident next states. These are exact deterministic transitions.

To prove correctness formally, induction on the clique index shows that the stored state characterization matches every enumerated partial selection. For E, unselected rows in different cliques with nonempty X are automatically distinct because they contain distinct private selected clique labels, and any such row differs from an empty-clique row. The only new outside–outside comparison is between empty cliques (and within the new clique, already checked); thus E's disjointness criterion is necessary and sufficient. For K, selected-neighborhood sets in disjoint processed cliques appear as disjoint coordinates, so an equal pair becomes unequal exactly on an option with different L_Q rows. For s(c), the preceding row decomposition establishes all transitions and shows future relevance depends solely on s(c), not the identity of the earlier clique. Hence discarding costlier partial selections with equal state is safe, and every feasible full selection occurs in this enumeration up to interchangeability.

At the end accept a state precisely when:
- K is empty;
- no s(c)=1;
- every c with s(c)=0 satisfies μ(c)≠∅ and μ(c)∉E.

Indeed K empty is exactly every pairwise distinction within B. State 1 is a collision with an outside vertex. State 2 has at least one selected neighbor outside C (dominated), no collision with nonempty-clique rows and cannot collide with an empty-clique row. State 0 has selected row μ(c); the two conditions are respectively domination and noncollision with any empty-clique row. It cannot coincide with a nonempty-clique row. All outside–outside constraints have already been enforced. Thus accepted states are exactly the feasible locating-dominating selections for the fixed A. Minimize their costs and then over all A⊆C. The all-vertices selection is always feasible, so a finite minimum exists. Storing backpointers also reconstructs an actual optimum.

## 5. Running time and finding a modulator

For fixed A, there are at most 2^{2^{|A|}} possible E, at most 2^{binom(|B|,2)} possible K and 3^{|B|} status vectors. Consequently the number of states is at most
2^{2^b+binom(b,2)} 3^b = 2^{2^{O(b)}}.
Each clique gives at most 2^{2^b} options, and every update uses time polynomial in n, possibly with an additional O(2^b+b²) factor when explicit bitsets are used; that factor is absorbed in 2^{2^{O(b)}} n^{O(1)}. There are at most n cliques and 2^b choices of A. The complete algorithm uses time 2^{2^{O(b)}} n^{O(1)} and space bounded by the same function (polynomial in n multiplied by double exponential). Empty graph and zero modulator are included; with b=0, E can hold no nonempty code, so every nonempty clique must leave at most one unselected vertex and that vertex must be adjacent to a selected vertex, correctly including isolated vertices which must themselves be selected.

A cluster modulator of size b≤3k can be found deterministically in polynomial time even without a supplied modulator: repeatedly find an induced P_3 and remove its three vertices until no such path remains. The removed paths are vertex-disjoint in the original graph and each must intersect every cluster modulator. Therefore at most k paths are removed. A graph with no induced P_3 is a disjoint union of cliques: in a noncomplete connected component, the first three vertices of a shortest path between nonadjacent vertices form an induced P_3. Thus the remaining graph is a cluster graph and the removed set is the desired modulator. This familiar 3-approximation is already used in CGS arXiv:2011.14849v2 Theorem 8, and not claimed new. Substituting b≤3k gives the upper bound in Theorem 1. ∎

## 6. Interpretation and limitations

The lower bound rules out the direct extension of the 2^{O(vc log vc)} vertex-cover algorithm to distance to cluster, unless ETH fails; indeed it rules out any 2^{2^{o(k)}} dependence. Together with the explicit double-exponential upper bound it determines the optimal exponential-tower height under ETH for arbitrary graphs parameterized by cluster deletion. The lower result holds for very simple clusters (singletons and triangles) and a known minimum independent modulator. The exact packing identity applies to arbitrary finite families of nonempty subsets; it is not a claim about polynomial-time approximating all LDS or kernel bounds. Unlike the companion feedback-edge constructions, this theorem is a sharp conditional running-time classification and answers a separate explicitly posed open direction.

Prior gate as of December 25, 2026: CFMT arXiv:2411.17948v1 §6 and precise Theorem 1 verified; CGS arXiv:2011.14849v2 Theorem 8 double-exponential vertex-size kernel verified from PDF, and 2026 TCS version checked. Targeted indexed searches for Locating-Dominating Set distance to cluster double exponential ETH, and distance to cluster 3 dimensional matching, returned those prior works and different parameters but no exact sharp cluster-time theorem. Direct GitHub query for CFMT distance cluster locating returned no files. The supplied 3DM ETH source is exact Corollary 14. Direct WRS title/summary and fulltext queries locating dominating distance cluster double exponential and locating dominating distance to cluster dimensional matching returned zero matching works, as did the exact source identifier. LeftToSolve source 2411.17948 search had 29 fuzzy results, all inspected, no exact source candidate (same-date supplementary gate). Fresh mathematical audits required; no claim of externally settled priority.

Seeded exact checker: 1,200 arbitrary small cluster-modulator instances compared the specified DP against independent exhaustive subsets; 120 random triple packing instances compared the exact reduction identity against the DP, with small cases additionally compared against exhaustive subsets. All passed. This is a regression test, not an exhaustive theorem proof.
