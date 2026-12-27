# Weighted fault-tolerant spanning on truncated partition matroids is strongly NP-complete

Internally independently audited theorem; external priority provisional. This answers the remaining arbitrary-capacity truncated partition complexity question in the source, conditional on P≠NP for its wording asking whether a polynomial algorithm exists. It is separate from the already-known general transversal/gammoid hardness and our stronger bicircular minimal-excess companion.

## 1. Exact source, prior, and scope

M. Bentert, F.V. Fomin, P.A. Golovach, L. Morelle, *Fault-Tolerant Matroid Bases*, arXiv:2506.22010v1 (27 June 2025), https://arxiv.org/abs/2506.22010 and https://arxiv.org/pdf/2506.22010; ESA2025 DOI 10.4230/LIPIcs.ESA.2025.83, https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ESA.2025.83. Both arXiv §7 physical p13 and conference §7 p83:13 explicitly leave open whether weighted fault-tolerant basis on truncations of arbitrary-capacity partition matroids can be solved in polynomial time. The paper already proves arbitrary-k polynomial algorithms for unit capacities (arXiv Proposition2, conference Proposition5) and ordinary untruncated partitions. The exact weighted problem has nonnegative integer weights, selected ground subset B, and requires rank(B minus F)=rank(M) for every selected failure set F of size at most k. We use precisely this model, all elements vulnerable, no nonuniform safety or external failure scenarios.

Kundu–Nandi–Saurabh, *When Elements Fail: Weighted Fault-Tolerant Matroid Bases*, arXiv:2611.16333v1 (12 November 2026), https://arxiv.org/pdf/2611.16333, resolves source's weighted FPT for rank+failure and safe/vulnerable, explicit scenarios, and §6 Theorem8 broad transversal/gammoid NP-hardness from Adjiashvili–Bindewald–Michaels robust assignment, as previously credited. Direct PDF searches for partition matroid/truncation gave no matching coverage of the present question. It does not settle arbitrary-k complexity for explicitly listed arbitrary-capacity truncated partitions. Separate exact k-only FPT loss-profile companion Bentert-Fomin-Golovach-Morelle-Kundu-Nandi-Saurabh-TruncatedPartition-Matroid-AllCapacities-SafeVulnerable-Exact-SingleExponential-FailureBudget-FPT-LossProfile-Companion-20261228.md is independently cold PASS; compatible with present hardness for variable k growing polynomially with source size. Direct indexed searches for weighted fault-tolerant truncated partitions, Sidon matroid reduction, and NP-hardness returned the original open question and unrelated work, no exact later resolution. Current repo exact source search had unrelated Bentert et al. four-layer fault-tolerant path, not this matroid problem; other same-program new manuscripts already tracked. Recheck live main before release, priority remains provisional. No claim of novelty for Vertex Cover hardness, Sidon sequences, or robust feasibility verification.

## 2. Statement

Let P be a partition matroid on explicitly listed ground set E with nonempty disjoint classes P_j and capacities c_j≤|P_j|. Truncate it to rank R≤Σ_j c_j, giving M with
 rank_M(X)=min(R,Σ_j min(c_j,|X∩P_j|)).
Given integer k≥0 and nonnegative integer element costs, decide whether there exists B⊆E of cost at most b with rank_M(B minus F)=R for every F⊆B, |F|≤k.

**Theorem.** This decision problem is strongly NP-complete, even if costs belong to {0,1}, every partition class has size either 2c_j or 2c_j+1, there is at most one cost-1 element per class, and all other elements are free. Moreover hardness persists with strictly positive polynomially bounded integer costs taking only two values. The reduction is objective-preserving from minimum Vertex Cover: the minimum robust cost equals the source graph's minimum vertex cover size for the {0,1} formulation. No approximation or unweighted-cardinality hardness claim.

Together with the known unit-capacity and untruncated polynomial algorithms, this is a negative answer to the exact remaining source question unless P=NP. It uses polynomially bounded capacities, failure budget, rank and explicit item list; no pseudo-polynomial or succinct-ground-set loophole. The proof works with at-most-k failures rather than exact-k.

## 3. NP membership by adversarial rank-loss DP

Given a proposed B, put x_j=|B∩P_j|, r_j=min(c_j,x_j). Before truncation rank is C_B=Σ r_j. If a deletion budget t is assigned to class j, maximum rank loss there is
 g_j(t)=r_j−min(c_j,x_j−min(t,x_j)).
It is achieved by deleting min(t,x_j) arbitrary selected elements of that class. For the first j classes define f_j(t) as their maximum total rank loss with at most t deletions. Start f_0(t)=0 and recursively compute
 f_j(t)=max_{0≤u≤t} (f_{j−1}(t−u)+g_j(u)).
Every actual deletion set splits into two disjoint parts of the indicated budgets, and conversely their individually maximizing choices join into a legal failure set; hence exact. Worst remaining pretruncation rank C_B−f_last(k), so test C_B−f_last(k)≥R. Replace k by min(k,|E|), giving polynomial time O(number of classes·(k+1)^2) ≤O(|E|³), or just certify by shortest-loss DP. Exact cost sum and comparison polynomial bit complexity. Thus the decision problem is in NP, despite its apparently universal condition over deletions. Failure-only FPT for finding B, as in the separate loss-profile theorem, is stronger than this verification and not needed in the reduction.

## 4. Polynomial Sidon capacities encoding all graph edges as exact sums

Take a finite simple undirected graph H=(V,F), vertices numbered 1,...,v, and Vertex Cover budget b. Vertex Cover remains NP-complete restricting to v≥2 and at least one edge: the excluded empty-edge cases are trivial and if necessary can be sent to fixed yes/no examples with edges, so we assume this. We may also assume 0≤b≤v (otherwise trivial).

Set
 B0=2v+1,   s_i=i+B0 i²,   S=s_v,
 A=4S+1,   L=5A.
All positive integers, S,A,L=O(v³). The s_i are Sidon for unordered pairs of distinct vertices. Indeed if s_i+s_j=s_h+s_l then reducing modulo B0 gives i+j=h+l because both integer sums lie between 2 and 2v<B0. Subtracting and dividing by B0 gives i²+j²=h²+l². The equality of sums and squares implies products ij=hl (square the sums), so the two unordered pairs are identical as roots of the same monic quadratic polynomial. This proof even covers repeated indices; actual chosen groups are distinct.

For each vertex i create a class V_i of capacity c_i=A+s_i. For each edge e={i,j} create a distinct filler class E_e of capacity c_e=3A−s_i−s_j. All positive since A>4S. These capacities satisfy precisely the exact-target relation:

**Capacity triple lemma.** A subset U of the collection of vertex and filler classes has summed capacity exactly L if and only if U consists of V_i,V_j,E_{ij} for some edge {i,j} of H.

Proof. With two or more filler classes, sum≥2(3A−2S)=6A−4S>5A=L, excluding this case. With no fillers, at most four vertex classes give sum≤4(A+S)<5A, while five or more give sum≥5(A+1)>5A. With exactly one filler E_{hl}, the remaining target is L−c_{hl}=2A+s_h+s_l. One or zero vertex classes sum≤A+S<2A; three or more give sum≥3A>2A+2S. Thus exactly two vertex classes V_i,V_j must occur, and their capacity sum gives s_i+s_j=s_h+s_l. Sidon identity forces unordered pair equality. Conversely the indicated triple has sum L by construction. All inequalities strict because A=4S+1. This works regardless of isolated vertices of H. End proof.

No extra classes, no accidental exact-sum combinations. This elementary numerical encoding is the only use of Sidon numbers; it converts arbitrary graph edges into a one-dimensional exact sum family without exponentially large integers.

## 5. Truncated partition instance

In each vertex class V_i place exactly 2c_i free items and one paid item e_i of cost 1. In each filler E_e place exactly 2c_e free items and no paid items. Each item is a distinct ground label; the ordinary partition matroid capacity of the class is the stated c. Let C be sum of all class capacities. Because H has at least one edge, the lemma gives a triple with sum L and therefore C≥L. Set truncation and failure budget
 R=C−L+1,     k=2L.
Since C≥L≥1, R≥1 and R≤C. Each class has at least c_j elements, so parent partition rank C and truncated rank exactly R. Ground set size 2C+v≥2L=k, so the at-most deletion budget is not automatically all elements. Set matroid cost budget equal to b.

All free items may be added without loss to a feasible selection: if B is robust and B'⊇B then for any F⊆B' with |F|≤k, B minus (F∩B)⊆B' minus F, and by rank monotonicity the latter still spans. Adding free items preserves budget. Consequently it suffices to analyze B consisting of every free item and paid items e_i for some vertex subset X⊆V. Such B has initial pretruncation rank C, and cost |X|.

## 6. Exact relationship between rank damage and uncovered graph edges

Write u_j=1 if class j is vertex class V_i with i∈X, else u_j=0. Selected class size is 2c_j+u_j, rank c_j. For any actual deletion F let f_j be its count in class j and ℓ_j=c_j−min(c_j,2c_j+u_j−f_j) its rank loss. Thus 0≤ℓ_j≤c_j, and when ℓ_j>0 one has exactly
 f_j=c_j+u_j+ℓ_j.
For loss zero f_j may be 0 or wasted deletions; only positive-loss classes matter to lower bound. Let T={j:ℓ_j>0}. If rank of B minus F drops below R=C−L+1, then total pretruncation loss ℓ=Σℓ_j≥L. This forces Σ_{j∈T}c_j≥ℓ≥L. Moreover
 |F|≥Σ_{j∈T} f_j
      =Σ_{j∈T}(c_j+u_j)+ℓ
      ≥ 2L+Σ_{j∈T}u_j.
As we allow at most k=2L, every inequality must be equality. Therefore necessarily
 (a) Σ_{j∈T}c_j=L,
 (b) Σ_{j∈T}u_j=0,
 (c) ℓ=L and each ℓ_j=c_j (since sum of capacities equals sum of losses).
By the capacity triple lemma, T is exactly the triple V_i,V_j,E_{ij} of some graph edge. Condition (b) means neither i nor j in X. In particular if X covers every edge, no such rank-decreasing deletion can exist, so B robust.

Conversely if some edge {i,j} has neither endpoint in X, both its vertex classes have exactly 2c free selected items, and its filler exactly 2c. Delete all selected items in these three classes and no others. Their capacity sum L makes total deletion size exactly 2L=k and loss exactly L. Remaining rank before truncation C−L=R−1, a genuine contradiction to robust spanning. This proves equivalence:
 all-free-plus-X selection B is robust iff X is a vertex cover of H.

This verifies adversary's universal condition exactly, including possible partial deletions, multiple-class interactions, overkill attempts and deletion of paid items themselves. We did not merely use a necessary knapsack condition; the inequalities force full class deletion and exact-sum triples at the failure threshold.

For arbitrary robust B before adding freebies, its paid subset X is unchanged by free augmentation and must be a vertex cover. Thus cost≥OPT_VertexCover. Conversely an optimal cover X gives robust B of cost |X|. The decision bound b is preserved and optima exactly equal, not just a gap-preserving reduction.

## 7. Complexity, positive weights, verification

There are v+|F|=O(v²) classes, each capacity ≤3A=O(v³), so C=O(v^5) and explicitly listed number of items 2C+v=O(v^5). Input and output arithmetic polynomial bits; rank and failure budget ≤number of elements, costs {0,1}, decision budget b≤v. Therefore strong NP-hardness, even if capacities, rank, failures, costs and budget are encoded in unary and all ground elements individually listed. No reliance on weak subset-sum with exponentially large numbers. Together with §3 gives strong NP-completeness.

If strictly positive weights are desired (source already allows 0), let n0=2C be number of free items and K=n0+1. Replace free cost by1, paid cost byK, and set new budget b'=n0+Kb. A robust weighted solution within b' can select at most b paid items, since K(b+1)>b'. Add all previously-free items for purposes of rank test (not as a budget assertion), and previous equivalence proves its paid subset covers H. Conversely cover X of ≤b yields all free and corresponding paid, with cost n0+K|X|≤b'. Thus strong NP-hardness also for exactly two strictly positive polynomially bounded cost values. No claim the positive-cost objective is identical to Vertex Cover since some free items may be omitted.

Independent exact smoke test: all nonempty-edge labeled simple graphs on v=2,3,4, every paid subset, generated capacities and tested against a separate minimum-deletion-cost DP (not the exact-sum triple check). For class loss ℓ∈[1,c], minimum deletes c+u+ℓ, 0 for ℓ=0; convolve min-plus to find minimal deletion count to lose exactly L. DP evaluated with sliding-window minimum of previous array minus index, and arbitrary losses beyond L omitted because one deletion reduces rank by at most1, so minimal budget for loss≥L equals exactly-L budget. 71 graphs, 1,068 paid subsets, 21,418,500 integer state updates, zero discrepancies with vertex cover equivalence. The analytic argument is self-contained and does not depend on this diagnostic.

## 8. Interpretation

This closes the literal weighted arbitrary-capacity truncated-partition complexity question of ESA2025 §7 (NP-completeness; no deterministic polynomial algorithm unless P=NP), while known unit-capacity truncations and ordinary untruncated partitions remain polynomial. The separate single-exponential k-only FPT companion gives a matching qualitative distinction between fixed k tractable and variable k NP-hard, including safe/vulnerable generalization, but this theorem needs no safe items. No claim of hardness for unweighted-cardinality truncated partition selection (weights matter), constant k, constant capacities, or arbitrary open matroid problems. The broader transversal/gammoid hardness is prior and independently acknowledged; our earlier minimal-excess stronger theorem is a separate strengthening, not needed here. Two independent mathematical and source audits passed.