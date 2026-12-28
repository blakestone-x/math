# Bonnet's Hamiltonian side-step problem: hardness at a fixed positive fraction of n

Internally audited theorem, December 28, 2026. Two independent cold mathematical/source audits and director reconstruction passed. Main theorem determines the asymptotic order of the edge-edit hardness/tractability radius, not its best linear constant. In the author's formal exponent convention it reaches exponent one. It also refutes his specifically asked universal tractability at all radii n/k unless P=NP.

## 1. Exact source and priority gate

Édouard Bonnet, *Answering Related Questions*, arXiv:2501.10633, final ESA 2026, LIPIcs 388, 73, DOI 10.4230/LIPIcs.ESA.2026.73. Direct current publisher full text https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.73/LIPIcs.ESA.2026.73.html . Its §1.2 Table 1 lines163–175 lists Hamiltonian Cycle total edge-edit easy n/3 and hard n^{1/2-o(1)}; §1.3 Question 1 lines178–186 asks for hardness radius and explicitly whether FP at n/k for every positive k. §1 lines56–66 defines function problem, §1 metrics lines69–79 same labeled vertex set and cardinality symmetric difference, hardness via polynomial-time Turing reductions lines82–94. §3 treats Hamiltonian cycle as function problem: output actual cycle or nil for a non-Hamiltonian graph. Theorem 2 gives existing FP radius n/3; Theorem 3 gives earlier hardness at n^{1/2-beta}, beta>0. The source also describes analogous Hamiltonian Path. Earlier exact same open question is §4.1 of Dagstuhl 25041, direct https://drops.dagstuhl.de/storage/04dagstuhl-reports/volume15/issue01/25041/html/DagRep.15.1.105/DagRep.15.1.105.html lines323–334, DOI 10.4230/DagRep.15.1.105. We use the final published formulation rather than preliminary source.

Current GitHub connector searches repository blakestone-x/math for "Sidestep Hamiltonian" and exact source "2501.10633" produced zero results. Direct WRS live library (13,646 papers, 13,839 versions) exact ID 2501.10633 zero, keyword Sidestep exactly one title, WRS-P005447 Dec 10 2026 (Dominating Set sidestep is NP-hard at a linear total edge-edit radius) on distinct Q2, https://worldresearchstate.com/research/papers/WRS-P005447/ . Direct Luminary Research Archive (802 papers) https://research.luminaryoddities.org/all-research?q=sidestep returns zero. Indexed exact phrase search across Hexagon, AIProofWatch, LeftToSolve, Project Diderot returned no matching Hamiltonian result; direct Diderot (330 papers) title/ID/sidestep also returned zero; other indexed gates not exhaustive. Direct primary literature for dense TSP and linear-forest gap is acknowledged below. No assertion of globally exhaustive priority. The new contribution is a simple robust reduction from an established APX gap to close the exponent gap for Hamiltonian Cycle; no claim to have originated the source (1,2)-TSP gap or ordinary Hamiltonian hardness.

## 2. Main theorem

There is an absolute explicit constant c=1/100000 such that the following promise problem is NP-hard. Given a finite simple undirected graph G on N vertices, distinguish:

YES: Every graph G' on the same labeled vertices with |E(G) triangle E(G')| ≤ floor(cN) has a Hamiltonian cycle.

NO: No such G' has a Hamiltonian cycle (in fact not even a Hamiltonian path).

This is strictly stronger than NP-hardness of Bonnet's Sidestep(Hamiltonian Cycle, dist_e, floor(c n)): a single call to any valid solver on this promise gives the correct YES/NO by whether or not it returns nil. The same promise yields a Hamiltonian Path analogue, since a cycle contains a spanning path.

Combining with Bonnet Theorem 2 gives NP-hardness at a positive linear edit radius and FP at n/3; thus the radius has exact order Θ(n), meaning linear lower and upper bounds, unless P=NP for the usual exclusivity. It determines the power exponent 1, and answers negatively the follow-up "at n/k for every positive k" (take fixed k=100000). It does not determine the best coefficient or exclude a possible intermediate band between c and 1/3. No conflict with dist_Delta=1 tractability because total budget and per-vertex budget are very different.

## 3. Gap input, all constants

For H on m≥3 vertices, let p(H) be the minimum number of pairwise vertex-disjoint paths (singletons allowed) partitioning its vertices. Define the symmetric complete (1,2)-TSP instance with weight 1 iff edge in H and weight 2 otherwise; let OPT(H) be its minimum tour cost. Then

OPT(H)−m ≤ p(H) ≤ OPT(H)−m+1.

Proof: given p paths, orient and join cyclically using at most p weight-2 edges. One path may be closed by one edge (m≥3), and if two path components with a singleton, the distinct endpoints of the nonsingleton give distinct joining edges. If ≥3 components the cyclic concatenation is a simple Hamiltonian cycle. Hence OPT≤m+p. Conversely remove every weight-2 edge from an optimal tour of cost m+q. If q>0 the residual graph is precisely q disjoint paths including isolated vertices; if q=0 remove one more weight-1 edge to get one path. This gives p≤max(1,q)≤q+1.

We rely on the standard NP-hard gap of symmetric (1,2)-TSP with input integer threshold T: distinguish OPT≤T from OPT>(1+epsilon)T for fixed epsilon=1/1000. The existence of this gap with efficiently supplied thresholds follows from Karpinski–Schmied, *On Approximation Lower Bounds for TSP with Bounded Metrics*, arXiv:1201.5821 (APPROX 2012), direct https://arxiv.org/pdf/1201.5821, Theorems 1 and 6(i), Corollary 4, pp.5 and 9–10, symmetric cost gap 535/534 in the limit. Specifically Theorem 1 gives hybrid instances with ≤eta nu or ≥(1−eta)nu unsatisfied, Theorem 6(i) maps to symmetric (1,2)-TSP with base cost 8m2+27m3+3s+1 and one incremental cost per unsatisfied equation, m2=60nu,m3=2nu, s circle count; Corollary 4 obtains explicit gap larger than 1+1/1000 by choosing parameters. This is a gap reduction, not a mere assumption that approximation hardness implies value hardness. Original MAX-SNP hardness Papadimitriou–Yannakakis, *The Traveling Salesman Problem with Distances One and Two*, Math. Oper. Res. 18 (1993) 1–11 DOI10.1287/moor.18.1.1 (general established APX gap). Dense (1,2)-TSP approximation hardness known by de la Vega–Karpinski, *On the approximation hardness of dense TSP and other path problems*, Information Processing Letters (1999), https://www.sciencedirect.com/science/article/pii/S0020019099000484 ; this does not state our robust YES/NO threshold. Weight-two tour/path cover equivalence well-known (Berman–Karpinski SODA2006, ECCC https://eccc.weizmann.ac.il/report/2005/069/ and subsequent literature); we include direct elementary proof.

We may restrict to arbitrary sufficiently large m, say m≥10000, since finitely many smaller instances can be decided by constant-time table/enumeration. We may assume m≤T≤2m: T<m gives immediate NO to the threshold test and T>2m immediate YES. Those trivial inputs need not call the sidestep oracle; if insisting on a promise many-one reduction one can map them to fixed sufficiently large complete/empty YES/NO examples (the complete graph robust by Dirac or direct deletion union bound, empty robust because <N added edges). Set integer

r=4m, t=T−m+floor(m/2000), d=floor(m/10000).

Here 0≤t<r and r≥3. YES implies p(H)≤T−m+1, and p(H)+d≤t for m≥10000 because floor(m/2000) ≥1+floor(m/10000). NO implies p(H)>T−m+epsilon T≥T−m+m/1000. Hence p(H)>t+d+1 since floor(m/2000)+floor(m/10000)+1 <m/1000 for m≥10000. These margins suffice.

## 4. Construction

Let A be r new vertices forming a clique; B be r−t new vertices forming an independent set; H the given original graph on disjoint m vertices. Join every vertex of A to every vertex of H∪B. No B–H edges, no other edges. Output G. Vertex count N=m+2r−t≤9m, with N≥m. Polynomial size (at most binomial(N,2) edges). Note minimum degree is at least r, except this also holds for A since they see all N−1, so instances are dense. The dense reservoir cannot freely solve a hard input because B occupies most of A's available cycle incidences. Prove the following exact deterministic robust path-cover bridge in §§5–6 for arbitrary m≥1,r≥3,0≤t≤r, nonnegative d with 2d<r−1. A,B disjoint from H, A size r, B size r−t. The only requirements for the bounds are the listed sizes and graph structure.

## 5. Robust YES

Assume p(H)+d≤t. Consider ANY G' within at most d total edge additions/deletions of G on same vertices. Take a minimum path cover of H, using only original H–H edges. Remove any of these edges absent in G'. Each removed edge splits exactly one path into two, so the remaining cover P uses H−deleted edges only, with p'≤p(H)+d≤t. All vertices of H are still covered by disjoint paths, singletons allowed. Let blocks be these p' paths, in any orientation, and all r−t singleton vertices of B. There are q=p'+r−t≤r blocks. Form a cyclic sequence of r A-slots and r gaps between successive slots (including wraparound). Place each block in its own distinct gap, leave others empty. Each gap joins the A-slot on its left to the A-slot on its right using either the path/singleton in it, or a direct A–A edge if empty. Every placement of distinct A labels produces a simple Hamiltonian cycle in G containing all chosen path edges. (Since r≥3, A slots and adjacent unordered slot pairs are all distinct; this avoids two-slot degeneracy.) Need show some placement avoids all edges removed from G outside H.

Permute A uniformly over the r slots. A particular deleted A–H or A–B edge can occur only if its non-A endpoint is one of the boundary vertices of its unique block and the A endpoint lies in one of at most two slots adjacent to that block. Thus probability ≤2/r, even for a singleton. A deleted A–A edge can occur only if its two A labels lie in consecutive slots across an empty gap; probability ≤2/(r−1), as a fixed slot has exactly two cyclic neighbors. Other original removed edges are in H; those used in P were already excluded. No original B–B or B–H edges. There are at most d deleted edges in total. The union bound for a bad cycle is at most 2d/(r−1)<1. Hence at least one A permutation gives a Hamiltonian cycle entirely in G'. Inserted edges are irrelevant. This reasoning is valid separately for every G' (we need not construct a single cycle surviving every attack). The reduction is deterministic; the random permutation is solely an existence argument. Under our constants r=4m, d≤m/10000 this inequality holds. A spanning cycle also supplies spanning path.

## 6. Robust NO, including Hamiltonian Path

Assume p(H)>t+d+1. Suppose for contradiction some graph G' within d edits has a Hamiltonian cycle C. Count edges of C by endpoint classes, writing for example e_AB, e_AA, e_HB. The cycle degree identities are

2r = 2e_AA+e_AB+e_AH,
2(r−t) = 2e_BB+e_AB+e_BH.

Subtract and rearrange:

e_AH+e_BH = 2t+2e_BB+2e_BH−2e_AA ≤2t+2e_BB+2e_BH.

Because H and A are nonempty, the cycle restricted to H breaks into q maximal nonempty H runs, i.e. disjoint paths (including singleton runs), each with exactly two crossing edges to A or B. Consequently 2q=e_AH+e_BH and q≤t+e_BB+e_BH. All BB and BH cycle edges are new insertions relative to G. Remove additionally every H–H edge used in a run that was not originally in H. If a of these are used, the runs split into q+a paths in H covering all H vertices. Therefore

p(H)≤q+a≤t+e_BB+e_BH+a≤t+d.

The last sum counts distinct newly inserted edges of G' on disjoint endpoint types, no double-count, and is ≤d. Contradiction even under p(H)>t+d.

The path case has only endpoint effects. Let s_A,s_B,s_H be counts of the two endpoints of a Hamiltonian path in the corresponding classes, so sum=2. The class degree sums become 2r−s_A and 2(r−t)−s_B. The H-run identity becomes 2q−s_H=e_AH+e_BH (endpoint H-runs each miss one crossing count). The same rearrangement gives

2q ≤ 2t+2e_BB+2e_BH+s_B−s_A+s_H ≤2t+2e_BB+2e_BH+2.

Cut added HH edges as before, obtaining p(H)≤t+d+1, contradiction. No claim of exact threshold in the one-unit path boundary; this extra unit is absorbed by input APX margin.

## 7. Hardness transfer and scope

Since floor(N/100000)≤floor(9m/100000)≤floor(m/10000)=d, any legally returned sidestep graph on the constructed input is covered by robust YES/NO. A correct answer is a spanning cycle/path in YES and nil in NO; even the weaker boolean version distinguishes. Thus one polynomial oracle call solves the known NP-hard gap. This proves a robust promise result, not merely optimization hardness or average-case hardness. In Bonnet's convention function problem NP-hard via polynomial Turing reductions, the conclusion applies directly; the reduction's single-call form is stronger than necessary. Hence Hamiltonian Cycle has total edge-edit hardness/tractability radius of exact linear order, and the analogous Hamiltonian Path hardness radius also has linear order (trivial FP via adding ≤N−1 edges along arbitrary vertex order is enough for path upper); upper n/3 for cycle credited to Bonnet. More precisely, for any function d0 eventually ≤floor(N/100000), sidestep is NP-hard by the same argument after handling finitely many small cases. There exists fixed k=100000 at which proposed universal FP fails unless P=NP. No exact leading linear radius constant, no result for edit metrics preserving graph components, no graph isomorphism distance and no per-vertex edit claim. No empirical or numeric dependency. All sharp construction steps elementary, independent of hard APX gap's proof beyond citation.

## 8. Independent review checklist

Confirm exact current final source Q1/Table1 and integer rounding monotonicity; verify Karpinski–Schmied symmetric gap source (not asymmetric) and supplied threshold; edge count and all-path residual relation including singletons; random A permutation per perturbation and union bound; degree identities and distinct inserted edges; endpoint correction for paths; explicit constants and N size; priority via live WRS, Luminary, Diderot and other current archives before any public novelty claim. Internal audits passed; not represented as externally accepted.
## Related Question 6: robust clique factors

[All fixed clique factors](All-Clique-Factors.md) extends the controlled-reservoir technique to triangle partition and every fixed clique size, proving linear total-edge-edit hardness order. Two cold audits; perfect-completeness packing gap prior credited. Not a per-vertex bound.

## Question 4: simultaneous primal/dual certificate planting

[All five exact optimization variants](All-Five-Optimizations.md) match the power exponents of the prior decision lower bounds; the constructive upper for max-degree metric has factor two, and total unit-budget n^(4/3) holds eventually. Not exact critical coefficients.

## Question 3: robust dominating-set twin amplification

[Dominating set under maximum-degree edits](Dominating-Set-MaxDegree.md) is hard at every fixed power n^(1−β), versus source tractability at every fixed positive linear fraction. This is an exponent result, not hardness at n/log n or every sublinear function. He’s exact total-edit Q2 prior is distinct and credited.

## Lean exact finite graph certificates

[SidestepPlant](SidestepPlant-Lean/README.md) independently kernel-checks actual graph operations for all five optimizations, exact edit counts, balanced partitions and numerical bounds: 42 declarations, 84 standard-only reports. Complexity and decision lower-bound transfer remain prose.

## Lean robust split-graph domination

[RobustDomination](RobustDomination-Lean/README.md) verifies the actual graph construction and both adversarial gap implications using deterministic clone averaging, actual edit-neighbor charging and explicit floor power budgets; independently replayed 25 declarations with 50 standard-only reports. The underlying Gap Set Cover and complexity transfer remain prose.
