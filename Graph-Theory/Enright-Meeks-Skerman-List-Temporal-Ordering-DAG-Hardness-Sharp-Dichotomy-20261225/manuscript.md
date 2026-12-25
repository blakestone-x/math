# List-constrained singleton temporal ordering is NP-complete even on tiny directed paths: a sharp two-versus-three list threshold

Candidate manuscript, Blake Stone, December 25, 2026. Independent audit and priority required.

## 1. Exact source question and theorem

Enright, Meeks and Skerman, *Assigning times to minimise reachability in temporal graphs*, J. Comput. System Sci. 115 (2021), 169–186, DOI 10.1016/j.jcss.2020.08.001, arXiv:1802.05905v4, Section 4 final discussion (https://arxiv.org/pdf/1802.05905, p.24), explicitly propose a list version in which each edge-class has permitted times, and ask whether the singleton version can be solved efficiently even on DAGs under arbitrary lists. Their Theorem 3 proves the unlisted singleton problem trivial on any DAG: minimum possible maximum reachability is maximum outdegree plus one. The present result proves the list extension NP-complete, and locates a sharp list-size threshold even on a particularly restricted family.

Let G=(V,E) be a finite simple digraph, m=|E|. Each arc e has a nonempty list L(e)⊆[m] of allowed times. Seek a bijection t:E→[m] with t(e)∈L(e) such that for every starting vertex v, at most k distinct vertices including v are reachable by a strict temporal directed path: its vertices are distinct and arc times strictly increase. The bijection is precisely the distinct-class-time convention of the source. The NP-hardness also applies if arbitrary distinct times from lists are permitted instead of a prescribed complete interval, since our lists lie in [m] and there are m arcs.

**Theorem.** For k=2, the list-constrained singleton temporal ordering problem is NP-complete even for a disjoint union of consistently oriented directed paths, each with at most six arcs, each list has at most three times, and each time belongs to at most three lists. For k=2 with lists of size at most two, the problem is polynomial-time solvable on every simple digraph (including cycles). Thus the list size threshold is exactly between two and three on the very restricted directed-path family. In particular the problem does not admit an FPT algorithm by treewidth, maximum reachability, maximum component size, and maximum list size combined unless P=NP, since all these parameters are bounded in the reduction.

No claim for unlisted singleton ordering, or for ordinary intervals of permissible times, is made. Our hardness uses lists that need not be intervals.

## 2. Directed paths and chains of unit jobs

For a directed path u_0→u_1→…→u_s with arcs e_i=u_{i−1}→u_i, the reachable set of every vertex has size ≤2 if and only if
t(e_1)>t(e_2)>…>t(e_s).
If some neighboring pair t(e_i)<t(e_{i+1}), then u_{i−1},u_i,u_{i+1} are three distinct reachable vertices. Conversely if all neighboring times descend, no temporal path has two arcs, so at most the starting vertex and its immediate successor are reachable. A single arc and an isolated vertex satisfy this condition automatically. As components are disjoint, the condition on a disjoint union is the conjunction of these decreasing orders.

Equivalently, given a set of m unit jobs partitioned into disjoint chains with each chain specifying an increasing required order of positions, and each job allowed a list of slots in [m], create one directed path per chain, with its arcs in reverse chain order. Each job becomes the corresponding arc and retains its list. A feasible schedule assigning all jobs distinct allowed positions and respecting the chain precedence orders has an exactly corresponding temporal time bijection with maximum reachability ≤2. Thus it suffices to construct an NP-hard unit-job list-scheduling problem with chain lengths ≤6 and lists ≤3. We give the reduction explicitly, without relying on weighted scheduling hardness.

## 3. Reduction from (3,4)-SAT

Use Tovey, *A simplified NP-complete satisfiability problem*, Discrete Applied Mathematics 8 (1984), 85–89, DOI 10.1016/0166-218X(84)90081-7: 3-SAT remains NP-complete when each clause consists of exactly three distinct variables and each variable occurs in at most four clauses (counting positive and negative occurrences). This is also the (3,4)-SAT starting problem in the source's Theorem5. Given such a formula with clauses C_1,…,C_M, discard variables not appearing. Every remaining variable x has an occurrence count r_x between one and four. Enumerate its occurrences in any fixed order, with each literal occurrence distinguished even if the same variable occurs in another clause.

### Variable gadget

For variable x create q=r_x+2 ordered pairs of distinct slots, written
ℓ_0<ℓ_1<…<ℓ_{r_x+1}<h_0<h_1<…<h_{r_x+1}.
All slots of one variable are distinct from slots of other variables; for example allocate contiguous blocks of length 2q, the ℓ-slots first then h-slots. Pair i consists of ℓ_i,h_i. Pairs i=0 and i=r_x+1 are anchors; intermediate pairs correspond one-to-one to the variable's occurrences.

Create a chain A_0≺A_1≺…≺A_{r_x+1} of q jobs, where A_i has list {ℓ_i,h_i}. Create a separate chain B_0≺B_1 of two jobs with lists {ℓ_0,h_0} and {ℓ_{r_x+1},h_{r_x+1}} respectively. These jobs use no other slots. No other job in the instance will be allowed any anchor slot.

For each A job, record bit a_i=0 if it takes ℓ_i, and a_i=1 if it takes h_i. In any feasible schedule, the required A chain order implies a_0≤a_1≤…≤a_{r_x+1}: all low slots occur before all high slots, so a 1→0 transition violates precedence, and the positions within each equal-bit track are ordered. Conversely every nondecreasing bit sequence respects the A chain order. At the first anchor, the two jobs A_0,B_0 have the same pair of distinct slots and each must use one; therefore B_0 has bit 1−a_0. At the last anchor B_1 analogously has bit 1−a_{r_x+1}. Since B_0≺B_1, their bits must be nondecreasing as well, so 1−a_0≤1−a_{r_x+1}, i.e. a_0≥a_{r_x+1}. Together all A bits are equal. Conversely either constant bit choice yields consistent A and B placements, with B using complementary anchor slots.

Declare x=true exactly when A uses the low track (bit 0); x=false when it uses the high track (bit 1). Every anchor pair is completely filled. For every occurrence pair, exactly one of its two slots is filled by its A job and the other remains available: h_i is available iff x=true, and ℓ_i is available iff x=false. For occurrence of a positive literal x, designate h_i its satisfaction slot; for negative literal not x, designate ℓ_i. Then the satisfaction slot is free of variable jobs exactly if that literal is true. This establishes a binary choice shared consistently across all occurrences without unbounded chain length (A length ≤6, B length2).

### Clause gadget with lists at most three

For clause C_j with three occurrences i=1,2,3 (from distinct variables), let {ℓ_{j,i},h_{j,i}} be their associated occurrence slots and s_{j,i} their designated satisfaction slots. Add three new dummy slots d_{j,1},d_{j,2},d_{j,3}, distinct from all variable slots and all other dummy slots; append all dummy slots after the variable blocks in any order.

Create six jobs, each a singleton precedence chain:
- one Clause job Q_j with list {s_{j,1},s_{j,2},s_{j,3}};
- three local filling jobs F_{j,i}, with list {ℓ_{j,i},h_{j,i},d_{j,i}} for i=1,2,3;
- two dummy filling jobs D_{j,1},D_{j,2}, each with list {d_{j,1},d_{j,2},d_{j,3}}.

All lists have exactly three positions in this gadget. An occurrence belongs to just one clause, and the clause jobs use no occurrence slots outside their own clause. After variable jobs are placed, exactly one slot of each occurrence pair is free and all three dummy slots are free. Thus precisely six local slots remain, for precisely six local jobs.

If the clause is true, choose an index i with true literal, place Q_j at its free satisfaction slot, and F_{j,i} at d_{j,i}. Place the other two local filling jobs at their respective free occurrence slots, and the two dummy filling jobs at the remaining two dummy slots bijectively. This fills all six slots consistently. If the clause is false, every satisfaction slot is occupied by an A job; Q_j has no available slot, so no full schedule exists. There is no possibility of choosing a different variable assignment for different clauses because anchor gadgets enforce constant bits. This suffices for both directions; no assumption about how other fillers might be placed in a general feasible schedule is needed.

## 4. Exact size, restricted graph class, correctness

For each variable x, there are 2(r_x+2) slots and r_x+4 variable jobs, leaving exactly r_x unused occurrence slots. Since each clause has three occurrences, Σ_x r_x=3M. Every clause adds 3 dummy slots and 6 jobs. The total slot count is
Σ_x 2(r_x+2)+3M = 9M+4v,
where v is the number of used variables. Total job count is
Σ_x(r_x+4)+6M = 9M+4v
as well. Thus the slots can be numbered exactly 1,…,m with no extra times or gaps and polynomial encoding length, and the construction uses O(M+v) jobs and slots. Every schedule using distinct allowed slots automatically fills the whole set; both forward and backward arguments refer to a bijection.

List size≤3 as shown. Every anchor slot appears in the two lists for its A and B jobs and nowhere else. Every intermediate occurrence slot appears in its A-job list and its local filling-job list, and at most one additional clause-job list if it is that occurrence's satisfaction slot. Each dummy slot appears in its local filling-job list and both dummy filling lists, exactly three. Thus every slot is in at most three lists, as claimed.

If the input formula is satisfiable, use the satisfying Boolean assignment to choose each A track and complementary B anchors, then place all clause gadgets locally by the explicit recipe in §3. This is a bijective allowed-slot schedule respecting the chains. Conversely from any feasible schedule, the A and B anchors determine a Boolean assignment as proved. Each Q_j is assigned one of its satisfaction slots, which would have been occupied by its A job if that literal were false; because times are distinct the literal must be true. Thus every clause is satisfied.

Translate the job chains to directed paths exactly as in §2. Each A chain has r_x+2≤6 arcs, each B has two arcs, each filling or clause chain has one arc. The resulting digraph has maximum indegree and outdegree at most one, underlying graph a forest of paths with treewidth at most one and maximum component size at most seven vertices. No edges connect components. All jobs and slots remain identical to scheduling instance. Therefore the temporal graph is a yes-instance at k=2 if and only if the Boolean formula is satisfiable. 

Membership in NP is immediate: a time bijection is a polynomial-size certificate, check lists, distinctness and strict decreasing order per directed path (or compute reachability by processing time-ordered arcs from each source in an arbitrary digraph). The reduction establishes NP-completeness on this subclass with fixed k, bounded components and sparse permitted-time lists. It is not a reduction to the unlisted problem (which is easy on DAGs as source Theorem3).

## 5. Polynomial boundary at two allowed times

For any finite simple digraph G and k=2, first reject if some vertex has at least two distinct out-neighbors because starting vertex plus those neighbors are always reachable. Otherwise every vertex has at most one outgoing arc. Under this restriction the maximum reachability exceeds 2 exactly when there exist consecutive arcs e=(u,v), f=(v,w), with u,v,w pairwise distinct, and t(e)<t(f). The forward implication: any violation requires a reached vertex other than the starting vertex and its at most one immediate successor, so there exists a simple temporal path of length at least2 and its first two arcs witness the increasing pair. The reverse implication is direct. If a 2-cycle exists, its two arcs do not produce a simple path through three distinct vertices, so they are not erroneously forbidden; since outdegree≤1 there is no longer exit path from that cycle. In the original DAG/subclass every directed path of two consecutive arcs has distinct vertices automatically.

Assume every list has at most two allowed slots. Empty lists immediately reject; singleton lists fix their choice. For each two-element list introduce a single Boolean variable indicating which slot is chosen. For each pair of distinct arcs, forbid every pair of choices selecting equal slots. A forbidden pair of Boolean literals (or fixed choices) is a 2-CNF clause, a unit clause, or an immediate contradiction. For each consecutive composable arc pair with three distinct vertices, forbid every pair of choices with increasing times t(e)<t(f), using likewise 2-CNF clauses. These are all constraints. With m arcs and at most two choices each, there are O(m²) pair-choice checks, easily polynomial. By the exact reachability characterization, a satisfying 2-SAT assignment is precisely a valid temporal ordering with k=2; equal-slot clauses ensure injectivity, and times in [m] ensure bijection. If lists instead lie in a larger permitted domain and only distinct times required, the same clauses enforce injectivity and the argument is unchanged.

Standard 2-SAT can be decided with witness in polynomial time, completing the sharp two-versus-three threshold. This is a routine positive boundary argument, not a general list-size-two result for larger k.

## 6. Prior, independent regressions and limitations

Primary source exact final question verified in journal Section4, explicit arbitrary permitted lists on DAGs, and unlisted singleton DAG result Theorem3. Source also says the tree FPT algorithm might adapt to lists; our hard examples have multiple disjoint directed path components and global distinct allowed times, so any such adaptation claimed for this exact directed forest model with all parameters fixed would contradict NP-completeness unless P=NP. We do not claim hardness for connected undirected trees in the list model. The earlier conjecture without lists is distinct and treated separately.

Tovey 1984 (3,4)-SAT primary DOI10.1016/0166-218X(84)90081-7 established bounded-occurrence NP-completeness. Related scheduling prior: Markó Horváth and Tamás Kis, *Polyhedral results for position-based scheduling of chains on a single machine*, Ann. Oper. Res. 284 (2020), 283–322, DOI10.1007/s10479-019-03180-8, §5.2 Theorem4, prove strong NP-hardness of position-weighted unit-job scheduling even for two-job chains. Their proof uses costs to enforce independent-set size and track consistency; this does not directly yield zero-cost feasibility with lists of at most three positions. Here we explicitly prove the unweighted list feasibility reduction with bounded chains and bounded list/slot incidence, rather than claiming general precedence-scheduling hardness for the first time. Standard 2-SAT and direct temporal path equivalence are elementary tools. 

Indexed exact source and list-ordering searches on December 25, 2026 found original paper and related scheduling work, no matching list temporal ordering hardness proof. Direct LeftToSolve source ID1802.05905 and title/name queries (recorded in companion) no exact match. Direct independent WRS special query title and fulltext 'Enright temporal ordering list permitted times' zero matches among 12,635 indexed PDF versions; exact source ID and title also zero in companion gate. Priority provisional; registry coverage not exhaustive. 

An independent small exact Python checker compares exhaustive truth table SAT with a generic chain-list constraint solver using finite domain propagation, branching on chain jobs, and bipartite matching for remaining singleton jobs. It passed 101 instances including the unsatisfiable eight-clause full truth assignment obstruction on three variables (unbounded occurrence test), plus seeded random formulas. This is supplemental evidence; the reduction proof works symbolically for all (3,4)-SAT, no finite experiment needed for hardness. Checker available separately. No formal or outside expert verification claimed.
