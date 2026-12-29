---
title: "Sharp degree thresholds for clique-factor blow-up spectra"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "Every additive submonoid of the nonnegative integers is a triangle-factor blow-up spectrum of a connected balanced tripartite graph of maximum degree four, and degree three does not suffice. For general clique size r, a tree of occurrence groups gives an affine integer-point-preserving polytope reduction at maximum degree 2r−2. A positive-support equivalence argument gives a stronger universal lower bound 2r−1−floor(r/3). Weighted clique substitution attains it whenever r is divisible by three or congruent to two modulo three, and also at r=4; a one-degree gap remains for other clique sizes. The original all-spectrum construction is credited. Internal audit only; priority provisional."
---

# 1. Statements and compression

For a finite simple graph G, let G(t) replace each vertex by t independent clones, with all edges between clone classes corresponding to original edges. A clique factor partitions its vertices into cliques of a fixed size r. The spectrum consists of all nonnegative integer clone sizes admitting such a factor, including the vacuous size zero.

Let C be the family of r-cliques of G. For real t ≥ 0, its nonnegative multiplicity polytope is

$$
P_G(t)=\{z\in\mathbb{R}^{C}:z_C\ge0,\ \sum_{C\ni v}z_C=t\ \text{for all }v\}.
$$

For integral t, integer points correspond to projected multiplicity types of factors: every lifted clique projects to distinct original vertices, and any admissible multiplicities can be lifted by assigning the t incidence slots at each vertex bijectively to its t clones. We do not identify counts of labelled clone partitions.

**Theorem 1.** For every r ≥ 3 and finite G, there is a simple H of maximum degree at most 2r−2 with affine bijections between the two polytopes for every real t ≥ 0, preserving integer points when t is integral. If G is r-partite, H is r-partite; if G is balanced, H is balanced. If all vertices of G are covered by cliques and its nonempty vertex-clique incidence graph is connected, H is connected.

**Theorem 2.** At maximum degree at most r, the only spectra for r ≥ 3 are the zero monoid, all nonnegative integers, and the multiples of r. For r-partite graphs the last possibility is excluded.

**Corollary.** The least universal maximum-degree bound for connected balanced tripartite triangle-factor spectra is exactly four.

For r ≥ 3 let D(r) denote the least universal maximum-degree bound among connected balanced r-partite graphs. **Theorem 3.** D(r) ≥ 2r−1−floor(r/3). Moreover D(3k)=5k−1, D(3k+2)=5k+3 for k ≥ 1, and D(4)=6. For k ≥ 2, D(3k+1) is either 5k+1 or 5k+2.

# 2. Construction and exact clique enumeration

For each vertex v incident to d ≥ 1 original cliques, take a tree with d leaves indexed by those cliques and every nonleaf of degree three. At d=1 use one node as a leaf; at d=2 use one edge. Larger trees exist by subdividing an edge and adding a new leaf. For every node g create a complete group of r−1 ports, one per layer 0,...,r−2. For every tree edge add one new link vertex adjacent precisely to both endpoint groups. For each original clique C and every layer, join its r corresponding leaf ports to form an external clique. Uncovered original vertices contribute r−1 isolated ports. There are no other edges. The empty graph stays empty.

Every link belongs to exactly the two intended r-cliques: its endpoint groups have no edges between them, so it must use one whole group. Links are pairwise nonadjacent. A port-only clique using different layers must stay within one group, since cross-layer edges occur only inside groups. This group is too small. In one layer the external cliques are pairwise disjoint, and internal group ports have no same-layer port neighbors. Hence every r-clique of H is exactly one external clique or one link together with an endpoint group.

# 3. Affine and integer-point correspondence

Write the external multiplicities as e(C,l) and the two endpoint multiplicities for link edge gh as f(g,gh), f(h,gh). The link equation is their sum equal to t. The equation for each layer port in group g is its external multiplicity (zero for an internal node) plus the sum of incident endpoint multiplicities equal to t.

Comparing those equations across the layers of a leaf forces all e(C,l) to have the common value z(C). Summing the group equations in the whole tree and subtracting its link equations gives the original vertex equation: its leaf loads sum to t, since the number of nodes exceeds the number of edges by one.

To determine the f variables, delete tree edge gh and call the component at g W(g). Summing group equations over that component and subtracting internal link equations forces

$$
f(g,gh)=t-\sum_{C\text{ at leaves in }W(g)}z_C.
$$

This equals the sum of leaf loads on the opposite component, hence is nonnegative. Conversely, start with any original feasible z, set every external multiplicity to z(C), and define all f by these cut sums. The two sides of an edge partition its tree, so the two f values sum to t. At group g the opposite components of its incident edges partition all other tree nodes, and their load totals sum to t minus g's own leaf load. Every group equation follows. Thus extension and restriction are unique affine inverses with integer coefficients at integer t.

An uncovered vertex forces t=0 in both systems. At zero all clique multiplicities vanish. At d=1 the lone group equation is exactly its leaf load t; for empty G both polytopes have the single empty vector. This completes the correspondence.

# 4. Degree, coloring and connectivity

A leaf port has r−2 neighbors in its group, r−1 in its external clique, and at most one link neighbor. An internal port has r−2 group neighbors and three link neighbors. Every link has 2r−2 neighbors. Thus the maximum degree is at most the larger of r+1 and 2r−2, equal to 2r−2 for r ≥ 3.

For an original proper coloring modulo r, a layer l port from vertex v receives color c(v)+l modulo r; the link receives the unique missing color c(v)−1. This is proper on all edges. Write Q for the total number of groups, n(j) for original part sizes, q(j) for uncovered counts and q for their sum. If Q(j) counts groups from original part j, then the new part k receives ports from every original part except k+1, and Q(k+1)−n(k+1)+q(k+1) links. Counting ports including isolates therefore gives exactly Q−n(k+1)+q vertices. Balance is preserved.

Each tree of groups is connected through its links, and external cliques connect these trees along the original incidence graph. Hence nonempty connected covered incidence implies connectivity.

# 5. Classification at low degree

Suppose G has maximum degree at most r. Two distinct overlapping r-cliques sharing k vertices force a common vertex to have degree at least 2r−k−1. Hence k=r−1. Their union is either the complete graph on r+1 vertices or that graph missing the edge between two tips. The shared vertices have exhausted their degree budgets. In the incomplete union any additional clique sharing a common vertex must be one of the two original cliques; a clique meeting just a tip would need r−1 outside neighbors, while the tip has at most one. In the complete case all degrees are exhausted.

Consequently the components formed by overlapping cliques are isolated r-cliques, two-clique diamonds, or complete graphs on r+1 vertices. Edges unused by cliques do not change the multiplicity system. Uncovered vertices force t=0. In a diamond each tip forces its own clique count to be t, so each common vertex would receive 2t instead of t; positive t is impossible. A single clique has count t. In a complete graph of order r+1, write z(i) for the clique omitting vertex i; total Z minus z(i) equals t for all i. All z(i) are then t/r, integral exactly when r divides t.

This proves Theorem 2. All three general spectra occur (isolated vertex, single r-clique, complete graph of order r+1). The complete case cannot occur in r-partite graphs.

# 6. Universal sharpness and attribution

Every additive submonoid of the nonnegative integers has finitely many positive generators unless it is zero: choose its smallest positive element m, and a least element in every represented residue class modulo m. Subtracting the least representative leaves a nonnegative multiple of m.

The canonical Magyar-Martin spectrum extension [2] realizes any such nonzero monoid generated by m(1),...,m(s) in a connected balanced r-partite graph. Briefly, use r hubs h(k), one per color. For each generator m create r−1 families indexed j=1,...,r−1, each of m rows indexed i modulo m, each row having positions k=0,...,r−1. Add the row cliques and spokes consisting of h(k) and the family-j vertex at row i+(j−1)k, position k, for each j. Color that vertex k+j modulo r. These are all r-cliques: a hub forces a single spoke; peripheral vertices of different positions force a single row; equal positions alone have at most r−1 mutually adjacent peripheral vertices. Every peripheral vertex lies in a unique row and spoke. Its equation is their counts summing to t. Families 1 and 2 at positions 0 and 1 force all row counts in a cyclic block equal; its spoke count s(j) is then constant throughout the block. Every hub imposes the identical equation

$$
\sum_{j=1}^{s}m_j s_j=t,\qquad s_j\ge 0.
$$

Conversely all nonnegative integral representations give valid row counts t−s(j) and spoke counts s(j). Balance, coverage and connected incidence are immediate from the rows and spokes: each row touches every hub via a spoke. Thus Theorem 1 maps this prior realization to maximum degree 2r−2. For the zero monoid use a cycle of length 2r with cyclic r-coloring: connected, balanced, and without an r-clique. For r=3 the bound is four; Theorem 2 forbids any nontrivial spectrum such as even nonnegative integers at maximum degree three. The universal threshold is therefore sharp.

# 7. Stronger lower bound through positive support classes

Suppose an r-partite graph has a nonnegative real uniform clique solution at some t>0; scale to t=1. Every vertex then belongs to a positive clique. In every other color a vertex v has at least one neighbor. If s of the r−1 other colors contain exactly one neighbor, its degree is at least s+2(r−1−s). Thus s ≥ 2(r−1)−Δ.

Let u be the unique neighbor of v in any such color. Every positive clique containing v contains u. Since the total positive weight at both v and u is one, the reverse implication holds: any positive clique through u but not v would increase the total above one. Therefore their positive clique incidence supports coincide.

Partition all vertices by identical positive clique-incidence supports. Each equivalence class contains at least 2r−1−Δ vertices and has no repeated color, since every positive clique through one class member contains every member. Each positive clique is a union of complete classes.

When Δ ≤ 2r−2−floor(r/3), every class has size strictly greater than r/3, so a positive clique has at most two classes. A class of size r is itself its unique clique, and is covered immediately. For all remaining classes form an auxiliary graph whose edges are the unions of two classes that appear as positive cliques. Such edges join classes with complementary nonempty, proper color subsets. Hence the auxiliary graph decomposes into bipartite graphs indexed by complementary color masks. The given positive weights form a fractional perfect matching in each: each class has weight sum one. For any subset of one shore, its unit row weights all enter its neighbor set, whose vertices have total weight one each. This is Hall's inequality; total weight also gives equal shore sizes. Hall's theorem yields a perfect matching in each component. Its edges give disjoint positive cliques covering every remaining class.

Thus any positive fractional factor is already an ordinary clique factor below this threshold. An r-partite graph there has only the zero spectrum or the whole nonnegative monoid; in particular it cannot realize the even monoid. This proves the stated lower bound for D(r). The same argument before the last step shows that each positive clique consists of at most floor(r/(2r−1−Δ)) positive-support classes whenever the denominator is positive.

# 8. Weighted clique substitution

Take a fully covered, balanced, connected tripartite maximum-degree-four realization X of any nonzero monoid, as above. Assign its three colors positive integer weights a,b,c with sum r. Replace each vertex of color i by a complete block of w(i) vertices, each with its distinct assigned subcolor; every old edge gives all cross-block edges. Color palettes for the three old colors are disjoint.

This preserves balance, because every new subcolor appears once for every vertex of its old color, and connectivity, because the blocks are connected and adjacent precisely along X. A clique can use at most one block in each old color (same-color distinct old vertices are nonadjacent). An r-clique must use all three full blocks, hence corresponds exactly to one old triangle. Its vertex-incidence equations are identical copies of the original triangle equations. This gives another exact integer-preserving polytope bijection, without scaling t.

For an old vertex of color i, let d(j) be its neighbor count in color j. Every such vertex is in a triangle, so both other neighbor counts are positive and their sum at most four. The degree of each new block vertex is

$$
w_i-1+\sum_{j\ne i}w_jd_j.
$$

For r=3k choose (k,k,k), giving degree at most 5k−1, exactly the lower bound. For r=3k+2 choose (k,k+1,k+1). A light vertex has degree at most k−1+4(k+1)=5k+3. For either heavy color, at least one neighbor is light, giving degree at most k+k+3(k+1)=5k+3, again matching the lower bound.

For r=3k+1 choose (k,k,k+1). A heavy vertex has degree at most 5k, and a light vertex has at least one light neighbor, so its degree is at most k−1+k+3(k+1)=5k+2. The lower bound is 5k+1. For k=1 the original tree splitter achieves six, the lower bound. At all remaining k ≥ 2 we leave the one-degree gap open. The zero monoid uses the same balanced cycle as above.

# 9. Verification, context and limitations

This proof compresses the full uniform multiplicity polytope, not just its nonemptiness. It improves the earlier Kelvin cap of 3(r−1) [3]. The degree-three diamond discussion has local precedents in triangle partition algorithms [4]; their complexity results are not the universal spectrum classification. Targeted source checks on 29 December 2026 covering bounded degree, uniform blow-up spectra, positive-support classes and weighted substitutions did not locate an identical threshold theorem. Hall’s theorem and clique substitution as graph operations are classical; priority remains provisional. The original Magyar-Martin consecutive-blow-up conjecture [1] was already refuted by TrueTuring [5]. This paper does not claim that disproof, nor first priority for the new theorem.

Two internal referees independently reconstructed all substantive claims. One checked 189 exact integer-multiplicity-count comparisons and 8,706 low-degree feasibility decisions. A second checked 972 tree construction cases, 1,006 expanded solution vectors, 12,339 layer equalities, 59,588 tree cut equations, and exhaustively classified 12,912 labelled graphs of order at most six with maximum degree three (64,560 feasibility decisions). The author checked 384 seeded graph feasibility comparisons. The higher-r argument was independently reconstructed by two additional cold audits. An executable standard-library verifier independently enumerated all actual cliques after weighted substitution for r=3 through 11, verified identical incidence rows, degree arithmetic, balance and connectivity, tested direct r=4 cap six, and reran 8,706 low-degree feasibility comparisons and 108 seeded tree feasibility comparisons. It passed. These are additional finite corroboration, not replacements for the proofs. No Lean formalization or external expert acceptance is claimed. The uniform degree threshold is exact in the stated congruence classes. The only remaining gap is one degree for r=3k+1 with k≥2.

# References

[1] C. Magyar and R. Martin, Tripartite version of the Corrádi-Hajnal theorem, arXiv:1605.06647, section 5.

[2] Exact spectra of uniform blow-ups admitting clique factors, canonical math repository, 26 December 2026, blob 525b42baac91a1d0512bcd3063e85784d82fec1f.

[3] Kelvin, Bounded-degree clique-factor polytopes and universal spectra, canonical math repository, commit 385c10dd1dd6ec599aa33646e0b8553acbe4c743, 29 December 2026.

[4] J. M. M. van Rooij, M. E. van Kooten Niekerk, H. L. Bodlaender, Partition Into Triangles on Bounded Degree Graphs, Theory Comput. Syst. 52 (2013), 687-718. DOI 10.1007/s00224-012-9412-5.

[5] TrueTuring, Magyar-Martin consecutive blow-up triangle factors, trureturing.org/research/magyar-martin-consecutive-blow-up-triangle-factors/.
