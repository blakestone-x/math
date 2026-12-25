# Sharp unweighted forcing-matching complexity with only four-vertex paths and disjoint forcing pairs

Mathematical proof independently checked by two internal reviewers, December 25, 2026. This is a strengthening of the recent unweighted NP-hardness theorem in the Kumar–Majumdar–Sharma preprint (23 December 2026); their general NP-hardness and 2-SAT feasibility result are credited, not claimed new.

## 1. Statement, definitions and sharp boundaries

Let G be a finite simple graph and H a finite simple graph with V(H)=E(G). A feasible matching is M⊆E(G) that is a matching of G and a vertex cover of H. The unweighted Maximum Matching with Forcing Graph problem (MMFG) asks if a feasible matching of cardinality at least k exists. It is distinct from conflict-free matching, where the constraint is to include at most one edge of each specified pair, and from weighted forcing matching (W-MMFG).

Arpit Kumar, Diptapriyo Majumdar and Shivdutt Sharma, *On Finding a Maximum Matching with Positive Disjunctive Constraints - A Parameterized Perspective*, arXiv:2612.38699v1, 23 December 2026, [1, Theorem 1 and §3], prove MMFG NP-hard when G is a disjoint union of P4 and P3 components and H is a disjoint union of components of order at most three. They also show feasibility without the cardinality constraint is polynomial-time (their Lemma 1), and credit older weighted forcing-pair hardness [2]. We sharpen the unweighted simultaneous restrictions.

**Theorem.** MMFG is NP-complete even when every component of G is a path P4 on four vertices and H is 1-regular (a perfect matching on the ground set E(G)). The corresponding maximization problem is APX-complete under L-reductions, including on promised feasible instances of this class. In contrast, if H is edgeless then MMFG is polynomial-time, and if all components of G have order at most three, then MMFG is polynomial-time for every H. Thus the component-order cutoff is exactly four for G and two for H, even simultaneously.

For precision the optimization problem may be restricted to feasible instances; feasibility is polynomial-time, the reduction below always yields a feasible instance, and the approximation analysis applies to all feasible inputs.

## 2. A variable copy and its literal ports

A copy consists of three consecutive edges a,b,c of a separate P4, with b the middle edge. Every matching on this P4 extends to one of exactly two inclusion-maximal configurations: the singleton {b}, or {a,c}. Adding edges to a feasible matching without breaking matching constraints cannot invalidate covering H, so we may always assume every P4 copy uses one of these two maximal configurations.

There are two types of copy, each with a Boolean truth value x:

- Type A: truth one selects {a,c}; truth zero selects {b}. Its designated true port is a, designated false port is b, and spare true port is c. Selection of any true port is exactly equivalent to x=1, and of the false port to x=0.
- Type B: truth one selects {b}; truth zero selects {a,c}. Its designated true port is b, designated false port is a, and spare false port is c.

Thus Type A has cardinality 1+x and Type B has cardinality 2−x. Ports simply refer to vertices of the forcing graph H corresponding to those G edges. The middle and outer patterns are the same basic variable gadget as [1, §3]; the following cycle of opposite-polarity ports is the new degree-one enforcement.

Given a finite nonempty list of copies, with truth values x_1,...,x_q, put into H for each i the edge between the designated false port of copy i and the designated true port of copy i+1 (index cyclic). Each such pair is covered iff (¬x_i)∨x_(i+1), i.e. x_i≤x_(i+1). Thus all pairs are covered exactly when all copies have the same Boolean truth value. Every designated port occurs in exactly one pair, and no spare port occurs in these cycle constraints. The pairs form a matching in H even though the implications form a directed cycle on copies: each port is a distinct H vertex. For a list of one copy, the pair connects its distinct true and false ports, and is automatically covered, as desired.

## 3. Exact optimization reduction from Vertex Cover

Given a finite simple input graph F on n≥1 vertices and m edges, let d_i denote the degree of vertex i, and let τ(F) be its minimum vertex cover size. For each vertex i make a group of d_i Type A copies and d_i+1 Type B copies, all disjoint as G components. Link this nonempty list by the cycle constraints of §2 (order arbitrary). For each edge {i,j} of F, choose one unique unused Type A spare true port in group i and one in group j and add their pair to H. This is possible because each group has exactly one Type A copy per incident F edge. Every such port is used exactly once.

In any matching maximal in each P4 and covering the cycle constraints, every group has common truth x_i. Covering the additional pair for {i,j} is exactly x_i∨x_j. Hence feasible normalized matchings correspond bijectively, via these truth values, to vertex covers C={i:x_i=1} of F. The local P4 configurations are fully specified by truth and copy type. Conversely every vertex cover defines a feasible normalized matching. In particular selecting all truth one is feasible regardless of F. The construction before additional padding has H of maximum degree one and each component of G=P4. Each group contributes

    d_i(1+x_i)+(d_i+1)(2−x_i)=3d_i+2−x_i.

The total size is therefore 6m+2n−|C|. Any non-normalized feasible matching extends within each disjoint P4 to a normalized one without losing any selected edge, preserving H coverage, and hence cannot exceed the optimal normalized value. This establishes the exact unpadded optimum 6m+2n−τ(F). The only isolated H vertices are spare false ports in Type B copies, of number Σ(d_i+1)=2m+n.

To make H 1-regular, for each isolated H vertex e append a fresh P4 component with edges f,g,h consecutively (g middle), and add two H pairs (e,f),(g,h). These pairs involve each newly introduced H vertex exactly once and the original isolate e exactly once. Taking both outer edges f,h is always feasible for these two pairs, regardless of whether e was selected, and is optimal within the added P4. No other constraint touches the new component. Thus the padding contributes exactly two to the maximum for every original feasible solution; restriction of any padded feasible solution to the old graph retains every old H constraint. The total padded optimum is

    OPT(G,H)=6m+2n+2(2m+n)−τ(F)=10m+4n−τ(F).       (1)

Every H vertex is now paired, and every G component is still exactly a P4. The total number of old copies is 4m+n; padding gives 6m+2n copies, each three G edges, a linear reduction (graph size O(n+m)). No edge weights are used.

For the Vertex Cover decision instance with nonnegative budget L≤n, set k=10m+4n−L. By (1), a feasible matching of size at least k exists exactly when τ(F)≤L. For L≥n or trivial empty input we may return a fixed yes-instance (or decide directly); restricting Vertex Cover to n≥1,0≤L≤n does not affect NP-hardness. Certificate M can be checked immediately against G matching, all H pairs, and k. This proves NP-completeness exactly on the class claimed.

## 4. Approximation and degree boundaries

Use the classical APX-hardness of Minimum Vertex Cover on graphs of maximum degree at most three (Alimonti–Kann [3]); deleting isolated vertices preserves optimum and leaves this hardness. We may assume n≥1 and no isolated vertices. Every vertex outside a vertex cover has an adjacent vertex in that cover, so any cover C dominates F and n≤4|C|; hence τ(F)≥n/4. Since m≤3n/2, the objective bound in (1) gives OPT(G,H)≤10m+4n≤19n≤76τ(F).

Given any feasible M in the constructed instance, in polynomial time extend it to a maximal matching on each old P4 and fill any remaining dummy P4 as needed. For an arbitrary selected singleton middle in a dummy P4, rather than insisting on extension, one may replace that dummy choice by both outers; the change satisfies its two constraints regardless of e and does not touch any other part of the graph. Thus one obtains a feasible normalized M' of size at least |M| and associated cover C with |M'|=10m+4n−|C|. Therefore

    |C|−τ(F)=OPT(G,H)−|M'|≤OPT(G,H)−|M|.

These are exactly the two L-reduction inequalities with constants 76 and 1, from bounded-degree minimum Vertex Cover to this maximum matching problem. Thus APX-hardness holds even on always-feasible instances.

For APX membership in the unweighted setting, feasibility is polynomial-time by [1, Lemma 1]: use a Boolean variable X_e for every G edge, clauses ¬X_e∨¬X_f for every adjacent G edge pair, and X_e∨X_f for every H edge. This is a 2-CNF whose satisfiability is equivalent to a feasible matching; a satisfying assignment yields one. Then repeatedly add any G edge whose endpoints are both unmatched until reaching a maximal matching. Each addition preserves H coverage. Every maximal matching has at least half the cardinality of a maximum unconstrained matching: every edge of a maximum matching must meet a maximal matching edge, and at most two such edges can meet a given maximal matching edge because they are mutually disjoint. Thus the returned feasible matching is at least half of the feasible optimum as well (the zero optimum trivial). This augment-to-half-size mechanism is already implicit in [1, §6 Lemma 5], and is not claimed as a new approximation theorem. Restricting to promised feasible inputs therefore lies in APX; with infeasibility allowed, recognize infeasible first. Hence the claimed APX-completeness.

If H is edgeless the problem is the standard maximum matching problem, polynomial-time even for general G. If all G components have order at most three, any component with an edge has matching number exactly one; isolated vertices have matching number zero. Starting from a feasible matching obtained by the same 2-SAT reduction, add any one edge from each unrepresented nontrivial component. This cannot violate matching (different components), and preserves every positive constraint. Its cardinality is exactly the number of nontrivial G components, the unconstrained maximum, so it is optimal. If 2-SAT infeasible then no answer regardless of k. This proof also handles triangles, not just forests. It applies to unweighted cardinality only; choices of different weights inside a small component may matter and no analogous weighted polynomial result is asserted.

Thus we have a sharp threshold in simultaneous component-order bounds, and the hard forcing graph needs no degree-two vertex, no cycle, and not even isolated vertices.

## 5. Exact finite regression and priority

The accompanying checker.js constructs the two copy types, all implication and source pairs, and the padding; checks every H vertex is paired exactly once; checks feasible truth assignments against actual vertex-cover predicate and exact cost (1). It exhausts all 1,099 labeled simple input graphs of orders 1 through 5, with 33,866 synchronized Boolean assignments. For orders up to 3 it additionally exhausts all 39,374 normalized combinations of old copy truth values without assuming synchronization, checks each actual H pair, and compares full optimum to (1); padded components are set to their independent optimal outer pair. All pass. The universal proof is above; finite regression is not a proof of hardness.

[1] Arpit Kumar, Diptapriyo Majumdar, Shivdutt Sharma, *On Finding a Maximum Matching with Positive Disjunctive Constraints - A Parameterized Perspective*, arXiv:2612.38699v1, 23 December 2026, https://arxiv.org/html/2612.38699v1 , Theorem 1, §3 and Lemma 1. Their unweighted general hardness, P4/P3 architecture, weighted parameterized results and feasibility 2-SAT are prior.

[2] A. Darmann, U. Pferschy, J. Schauer, G. J. Woeginger, *Paths, trees and matchings under disjunctive constraints*, Discrete Applied Mathematics 159(16) (2011), 1726–1735, DOI 10.1016/j.dam.2010.12.016. Direct accessible prior manuscript https://optimization-online.org/wp-content/uploads/2009/10/2422.pdf §7 Theorem12 proves weighted matching with a 2-ladder (disjoint forcing pairs) strongly NP-hard, using genuinely nonunit weights and C4/P3 gadgets. Section 6's conflict-pair hardness imposes the opposite constraint. Neither is presented as novel here. The newly unweighted paper [1] explicitly distinguishes these from its MMFG theorem; our contribution is the sharp simultaneous G=P4 union, H 1-regular refinement and exact optimization correspondence.

[3] P. Alimonti, V. Kann, *Some APX-completeness results for cubic graphs*, Theoretical Computer Science 237 (2000), 123–134, DOI 10.1016/S0304-3975(98)00158-3. Classical APX-hardness of Vertex Cover with maximum degree three, needed only for the approximation extension.

Internal GitHub exact identifier 2612.38699 zero. Conventional exact identifier/author and positive disjunctive matching/P4/matching-only forcing queries found [1], [2] and related conflict-free matching results, not the present stronger unweighted construction. Independent direct WRS exact identifier 2612.38699 and the precise phrases 'maximum matching forcing graph perfect matching disjoint P4' and 'positive disjunctive matching P4 1 regular forcing' returned zero. Priority remains provisional. No absolute novelty, formal or human expert verification claimed; both independent internal mathematical audits passed.

## 6. Exact reviewed provenance

The prior-gated mathematical candidate (13,376 UTF-8 bytes, SHA-256 `59cfe52fac4389703a185a482806d5b915368b00530e6a7595e900f156b9e83d`) passed two independent skeptical mathematical reviews. This reviewed version only updates status and precise prior attribution, with no proof changes. The accompanying receipts are `audit-geometry.md` (6,407 UTF-8 bytes, SHA-256 `02979e8fa524a9238164d482b100a71c1e6e1dc6568e20ad05cef2ae9aef63fc`) and `audit-independent.md` (6,499 UTF-8 bytes, SHA-256 `9ea351555cac78805dc97760b0f355b6fec44f6cbd032c2ad01c99658bc60a67`). The author checker.js is 2,129 UTF-8 bytes (SHA-256 `0c6def1c07207dd0286a9911a882e39b05b856dced78273a2d46af94c3822c63`). Internal review and finite regression are not formal or external validation.
