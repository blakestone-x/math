---
title: "Exact Hadwiger number and edge sensitivity for complements of paths and cycles"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For every finite graph H of maximum degree at most two, we give an exact formula for the Hadwiger number of its complement, with eight explicit exceptional component templates. The formula characterizes every noncomplete graph in this class for which adding any missing edge increases the Hadwiger number, and those that are simultaneously chromatically vertex-critical. The proof uses maximum independent singleton sets and a matching of dominating pairs."
---

# Problem and prior

Van der Zypen's MathOverflow questions [1,2] ask for noncomplete vertex-critical graphs whose Hadwiger number strictly increases on adding any missing edge. Ming-Chih Kao and other recent work already give the complement of a nine-cycle and the infinite family of single antiholes of length 4k+1 for k≥2; an independent C9 proof was also reported in Left to Solve. We do not claim first existence or that family as new. The larger edge-sensitivity characterization question [3] is distinct. Prior special-case formulae include Howroyd's complement-path result, Fowler–Li–Pavelescu's complement-wheel result (implying the cycle formula for lengths at least five), and Ivančo's complete multipartite formula, which handles unions of P2, C3 and isolated vertices. These are credited. Our contribution is the full disjoint path/cycle classification and eight explicit exceptional templates; a second scoped prior-art search found no matching full classification. Priority provisional.

Throughout P_j,C_j denote the path and cycle on j vertices, respectively; a disjoint sum refers to components in the complement H. The Hadwiger number is the largest complete graph minor size.

# Theorem

For finite simple H with Δ(H)≤2, let G=complement of H, n=|V|≥1, a=α(H) maximum independent set size, m=n−a. Write P_j,C_j for path/cycle on j vertices. In all component templates below arbitrary additional isolated vertices of H allowed (and no other components).


**1. Hadwiger number.**

$$
h(G)=\lfloor(n+a)/2\rfloor-\varepsilon(H),
$$

where ε(H)=1 exactly for P4, P5, C3, C4, C5+P2, C5+P3, C6+P2, C6+P3 (and arbitrary isolates), and ε(H)=0 otherwise.

**2. Edge sensitivity.** For noncomplete G, edge-adding-sensitivity h(G+e)>h(G) for every missing e holds exactly when H fits one of:

(i) P4; C3; C5+P2; C6+P2 (arbitrary isolates);

(ii) every nontrivial component is P2 or an odd cycle (including C3), m odd, and the nontrivial-component list is NOT one of C5; C3+P2; C5+2P2; C3+C5.
Complete G vacuously sensitive. Equivalently, these are exactly the K_(h(G)+1)-minor-saturated graphs in this dense class.

**3. Vertex-critical conjunction.** Noncomplete G is both chromatically vertex-critical and edge-sensitive iff H consists of isolated vertices and odd cycles C_(2r_i+1), r_i≥2, with an odd number of cycles of length 1 mod4, excluding the single C5 (plus isolates) template. Such G automatically connected. This includes prior single odd antihole C_(4k+1), k≥2, and many mixed-length joins.
Not a full arbitrary Δ(complement)≥3 classification or new solution to Hadwiger conjecture.

# Proof 1: exact minor formula

Any K_h minor model of G consists of disjoint nonempty connected branch sets pairwise touching by edges. Singleton sets form clique in G, independent set in H, so at most a. Each other uses at least two vertices. Thus 2h≤n+a, upper bound U=floor((n+a)/2). If m even and U attained, equality forces exactly a singleton sets forming maximum independent I of H, with all remaining R=V\I in pairs (no spare vertices/larger branch sets). This equality rigidity crucial for exceptions.

Since Δ(H)≤2 each component is path/cycle/isolated vertex. Choose I explicitly per component alternating vertices: P_j choose positions1,3,5,...; C_(2r) choose even alternate; C_(2r+1) choose r alternating with one extra gap. Includes C3 r1. This is maximum I (standard no adjacent chosen, maximum size ceil(j/2) in P_j, floor(j/2) in C_j). Let F be graph on remaining R of m vertices with edge if distance in H ≤2 (distance∞ between components). On each path remainder vertices occur every two positions, so F path on floor(j/2) vertices (including zero/one). On even cycle remainder every two, so F cycle on r vertices (r=2 means one edge). On odd cycle remainder alternate except one consecutive R pair, so F cycle on r+1 vertices (r=1 means one edge; r=2 triangle). Thus Δ(F)≤2, disjoint paths/cycles.

Any pair of R vertices adjacent in complement of F has distance≥3 in H; hence edge in G and no common H neighbor, so it is a dominating edge in G (each outside vertex adjacent in G to at least one of its endpoints). Consequently a matching in complement of F gives pairwise touching two-vertex branches each touching all singleton I, which themselves form clique. A matching of floor(m/2) suffices for U.

For m≥5, complement F has min degree ≥m−3. A maximum matching leaving ≥2 unmatched u,v would have those unmatched vertices nonadjacent (all unmatched independent). For each matched edge xy, there are at most two edges from {u,v} to {x,y}; three or four would allow augmenting by replacing xy with ux and vy, or swapped. Thus d(u)+d(v)≤2|matching|≤m−2, contradict ≥2m−6>m−2 for m≥5. So matching saturates all but parity. For m=0,1, no matching needed. For m=3, complement F has a pair unless F=triangle, i.e. H has single C5 or C6 plus isolates. In these cases R has three vertices, G[R] connected (C5 remainder has two G edges forming path; C6 remainder clique). This triple branch dominates all vertices outside it because maxdeg(H)≤2. Gives a+1=U anyway.

For m=2, complement F has one pair unless F=edge, i.e. H has single P4/P5/C3/C4 plus isolates. In that case U=a+1, but equality requires maximum independent singleton set and one pair of remaining vertices. For every max independent set in these components, remaining pair either adjacent in H (not connected G) or shares common H-neighbor in I (then fails touch that singleton). Verify for P4: maximum I choices {1,3},{1,4},{2,4}; remainders respectively distance2 via I, adjacent, distance2. P5 max I unique {1,3,5}, remainder distance2 via3. C3 remaining pair adjacent. C4 remaining opposite pair shares common neighbor in I. Additional isolates must be in maximum I. Thus impossible U; clique I gives a=U−1.

For m=4, complement F fails perfect matching iff it is exactly star K1,3 (min degree≥1). Proof if no two disjoint edges then all edges pairwise intersect; either common endpoint (star) or triangle (at least one isolated vertex, impossible min degree1). Hence F=C3+I1, exactly H with C5/C6 plus component P2/P3, additional isolates. (Only cycles C5,C6 give triangle on remainder; only P2,P3 give single remaining vertex.) Equality at U=a+2 requires all a singleton max independent and two pairs. For any maximum I, in C5 remainders three points pairwise at H distance≤2 (cycle diameter2), and any nonadjacent pair has shared H-neighbor in I: if common middle were also R then R would be a path of length2 of consecutive cycle vertices, leaving complement I two adjacent vertices, impossible. In C6 every maximum I alternating (only two choices), remaining pairs distance2 via I. Thus no pair within those three R can be a valid branch touching all I. There is only one R outside that component, so impossible to make two pairs. One cross-component pair dominates, gives a+1=U−1. All eight exceptions exact. This resolves whole max-degree-two complement class not a finite case check.

# Proof 2: complete edge-sensitivity classification

Adding missing edge to G means deleting an edge e of H. Let a′=α(H−e), either a or a+1 (independent set in H−e if not already independent in H contains both endpoints; remove one to recover). Define ε(H)=1 exactly eight exception templates, else0. From theorem h(G+e)−h(G)=floor((n+a′)/2)−floor((n+a)/2)+ε(H)−ε(H−e).

First H not exceptional. To increase requires m=n−a odd (same parity n+a), every edge deletion increases α by1, and H−e never exceptional. Characterize independence-critical connected path/cycle components: P2 yes; odd cycles yes (remove edge gives odd path with one more independent vertex); even cycles no (path even same α); odd paths P_(2r+1), r≥1 no (delete endpoint edge leaves isolate + even path, independence unchanged); even paths P_(2r),r≥2 no (delete edge between vertices2 and3, leaves P2 and even P_(2r−2), sum independence unchanged). Isolates irrelevant. Thus components P2 or odd cycles. Within these, deletions either remove P2 to two isolates or turn C_(2r+1) into P_(2r+1). Compare with exception templates: H−e exceptional iff H nontrivial-component list one of C5 (→P5); C3+P2 (→C3); C5+2P2 (→C5+P2); C3+C5 (→P3+C5). These four forbidden exactly; others impossible because C4/C6 even and P4 even not arising under allowed operation. This proves (ii).

For exceptional H (eight templates), direct deletion analysis using formula:

- P4: deleting middle edge yields P2+P2, a unchanged, no longer exceptional; deleting end edge yields P3+isolates, a increases, no exception. Both give +1 (m even, floor unchanged even if a increases). C3 deletion P3 gives +1.

- P5 fails via removing endpoint edge leaving P4+isolate, a unchanged, ε unchanged. C4 fails by deleting any edge giving P4, a unchanged, exception persists.

- C5+P2 and C6+P2: delete cycle edge gives P5/P6+P2 (nonexception), or isolated P2 edge gives C5/C6+isolates (nonexception); m even, any a′ gives same U, ε drops so +1.

- C5+P3 and C6+P3 fail via deleting P3 end edge, leaving P2+isolate, a unchanged, ε persists.
Therefore exactly (i) among exceptions. Additional isolates leave m unchanged, shift h and a by same, no effect on anything.

# Proof 3: vertex-critical classification

H components decompose G into join of complements; chromatic number additive across join, so each component complement must vertex-critical. Isolated H vertex contributes one color and is critical. H=C3 complement independent3 is not critical (removing any vertex leaves chromatic1). All other path/cycle components triangle-free, hence each color corresponds H-clique of size≤2, so χ(Gcomponent)=j−ν(Hcomponent), max matching matching color pairs. Vertex deletion reduces χ iff matching number unchanged. Even order path/cycle perfect matching ν=j/2, deletion necessarily reduces matching by1, so not critical. Odd path P_(2r+1), r≥1, deleting second vertex leaves isolate plus odd path P_(2r−1), matching r−1 <r; not critical. Odd cycle length≥5, removal leaves even path with perfect matching preserving r, so critical. Hence all critical H components exactly isolates and odd cycles≥5. Apply theorem2: such H cannot be any exception; all edges independence-critical; m=Σ(r_i+1) odd iff odd number of r_i even, i.e. odd count cycle lengths1 mod4. Of four forbidden (ii), only single C5 fits all critical components. This proves formula. Connectedness: any noncomplete critical H has n≥5 and G min deg≥n−3, any disconnected comp needs ≥n−2 vertices and two impossible for n≥5. All cases preserve scope.


# Independent exact tests

One exact bitmask search enumerates all connected branch sets with possible omissions, tests disjointness and pairwise adjacency, and directly checks the existence of K_h and nonexistence of K_(h+1). The attached code enumerates every complement-component multiset through n=11: 451 types, 440 noncomplete types, and 2,775 missing-edge additions. An independent contraction recursion in the degree-two complement class covered 6,407 graph types through n=18, 693,478 contraction transitions and 72,850 edge deletions. A separate connected-partition search, with unused vertices absorbed into branch sets, covered 683 graph types through n=12 and 4,701 missing-edge additions. All checks matched the formulas. Independent chromatic computations verified vertex-criticality. Two cold referees reconstructed the eight exceptions and the entire analytic proof, so the finite checks supplement rather than replace it.

The class Δ(H)≤2 is essential to the proof. No all-graphs classification, first existence claim, general Hadwiger conjecture, machine-formal proof or external referee acceptance is asserted.

# References

[1] D. van der Zypen, Increasing the Hadwiger number by making any pair of non-adjacent points adjacent, MathOverflow 381998 (2021). https://mathoverflow.net/questions/381998.

[2] D. van der Zypen, Vertex and minor critical graph, MathOverflow 514277 (2026). https://mathoverflow.net/questions/514277. See Ming-Chih Kao's C9 and single-antihole family, PALOMAR-2026-11-30-000035, DOI 10.5281/zenodo.24622339; independent C9 proof https://lefttosolve.com/p/mo-514277.

[3] Finite graphs such that adding an edge increases the Hadwiger number, MathOverflow 513867 (2026). https://mathoverflow.net/questions/513867.

[4] Fowler, Li and Pavelescu, arXiv:2204.10134v1 (2022), Theorems 3 and 5, complement-wheel Hadwiger number. https://arxiv.org/abs/2204.10134.

[5] Howroyd, complement path formula; OEIS A353212. https://oeis.org/A353212. Cycle sequence A057353; see [4] for proof rather than finite enumeration.

[6] Ivančo, On the Hadwiger number of a graph, Mathematica Slovaca (1988), complete multipartite Hadwiger formula.

