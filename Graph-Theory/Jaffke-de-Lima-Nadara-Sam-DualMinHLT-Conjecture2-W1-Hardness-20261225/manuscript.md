# The dual minimum-height DFS-tree problem is W[1]-hard: an exact balanced-biclique equivalence
Candidate research manuscript, Blake Stone, December 25, 2026. Independent audits and priority review required.

## Abstract
Jaffke, de Lima, Nadara and Sam conjectured that finding a depth-first-search spanning tree of height at most n−k is W[1]-hard parameterized by k. We prove this conjecture via a parameter-preserving reduction from balanced biclique detection, using connected co-bipartite graphs with two universal vertices. The largest possible DFS-tree height deficit exactly equals the maximum balanced biclique size in the complement. On this restricted class the problem is W[1]-complete. We do not settle membership in XP or W[1] on unrestricted graphs.

## 1. Source and notation
Jaffke, de Lima, Nadara and Sam [JDNS], A Parameterized Complexity Analysis of Bounded Height Depth-first Search Trees, WG 2025, LNCS 16124 (2026), 286–301, DOI 10.1007/978-3-032-11835-6_21, arXiv:2502.16723v1, explicitly conjecture W[1]-hardness of DualMinHLT in the introduction, and separately leave open whether an XP algorithm exists and even whether unrestricted k=2 is polynomial-time solvable. Theorem 1.2 gives FPT for chordal graphs, and Theorem 1.3 FPT for k plus treewidth. We address the W[1]-hardness conjecture through a different graph class.

All graphs finite, simple, undirected. A DFS tree of a connected graph G is a rooted spanning tree T of G such that the endpoints of every edge of G are comparable (one ancestor of the other) in T. This is exactly the definition in [JDNS, §2]. Such a tree is realizable by actual depth-first search with suitable neighbor order: at every vertex place its children first before non-tree edges; induction shows exploring each child fully does not discover any incomparable vertices, which by hypothesis have no edges to that subtree. All edges to strict ancestors lead to already visited vertices. Thus the definition gives precisely possible DFS trees.

The height h(T) is the number of vertices, not edges, on a longest root-to-leaf path; a leaf has height one, matching [JDNS, §2]. Put MinHLT(G)=min h(T) over DFS trees and Δ(G)=|V(G)|−MinHLT(G). DualMinHLT asks whether Δ(G)≥k, with parameter k.

A co-bipartite graph is a graph whose complement is bipartite; equivalently its vertices are covered by two disjoint cliques, allowing empty sides. A universal vertex is adjacent to every other vertex. For a bipartite graph H with given bipartition L,R, define b(H) to be the largest t≥0 for which there exist A⊆L and B⊆R, each of cardinality t, with every cross pair an edge of H. The empty pair is allowed, so b(H)=0 if H has no edges. Lin [Lin] proves W[1]-hardness of deciding b(H)≥k, with parameter k, even on bipartite inputs with given sides (arXiv Theorem 1.1 and Corollary 1.3 explicitly construct bipartite hard instances). We use that important prior theorem.

## 2. Exact identity and reduction
**Theorem.** Let G be co-bipartite with at least two universal vertices. Regard H=G-complement as bipartite with any bipartition. Then

Δ(G)=b(H). (1)

Conversely, for any bipartite H₀=(L,R,E), one can construct in polynomial time a connected co-bipartite graph G on |V(H₀)|+2 vertices with two universal vertices and Δ(G)=b(H₀).

**Proof.** First establish the upper bound without requiring universal vertices. In a DFS tree T, any two distinct leaves are incomparable and therefore nonadjacent in G. A co-bipartite graph has independence number at most two since its vertices are covered by two cliques. So T has at most two leaves.

A rooted tree with one leaf is a simple root-to-leaf path spanning all vertices, and its height deficit is zero. If there are two leaves, let v be their last common ancestor. Every vertex has a descendant leaf, so T is the union of its two root-to-leaf paths, whose intersection is exactly a common stem ending at v. Hence after the stem there are exactly two nonempty child paths with vertex sets A,B. With s the number of vertices of the stem, a=|A| and b=|B|,

|V(G)|=s+a+b, h(T)=s+max(a,b), |V(G)|−h(T)=min(a,b). (2)

Every vertex of A is incomparable to every vertex of B; thus no edge of G joins A to B. They form a complete bipartite subgraph of H with part sizes a,b. Since both are nonempty, its two parts belong to opposite sides of any bipartition of H: choose x∈A, every vertex of B has opposite color, and then every vertex of A has the color of x. Equal-sized subsets give b(H)≥min(a,b). This proves Δ(G)≤b(H).

For the reverse inequality choose distinct universal vertices u,v of G. In H they are isolated, so no nonempty balanced biclique contains either. Let L,R be any bipartition of H. When t=b(H)≥1 choose A⊆L\{u,v} and B⊆R\{u,v} of cardinality t with all cross edges in H, i.e., anticomplete in G.

Construct a stem path by listing, in order:
- all vertices of L\(A∪{u,v}), in arbitrary order;
- u;
- all vertices of R\(B∪{u,v}), in arbitrary order;
- v.

Skip empty lists. Within each list consecutive vertices are adjacent in G because the side is a clique; across separators edges exist by universality. This path contains exactly the vertices outside A∪B and ends at v. Root it at its first vertex. Attach at v one child path listing all vertices of A and another child path listing all vertices of B. Both paths are legitimate tree edges because each side is a clique and v universal. The resulting rooted spanning tree has as its only incomparable pairs the cross pairs A×B; none are edges of G. Thus it is a DFS tree. The stem has |V(G)|−2t vertices, each suffix t, giving height |V(G)|−t.

If t=0, the upper bound gives Δ(G)≤0 and connectivity guarantees a DFS tree of height at most |V(G)|, so Δ(G)≥0. This proves (1), also for empty sides or no biclique.

For arbitrary H₀, take its ordinary graph complement on the same vertices (so each side becomes a clique and cross edges are absent cross pairs of H₀), then add two vertices u,v, adjacent to each other and every other vertex. The complement of G is H₀ with two isolated vertices added. Their presence cannot alter b. G is connected and co-bipartite; its order is exactly |V(H₀)|+2. Equation (1) gives the claimed identity. QED.

## 3. Parameterized consequences
**Corollary.** DualMinHLT is W[1]-hard parameterized by k, even on connected co-bipartite graphs with at least two universal vertices. On that class it is W[1]-complete. This proves the W[1]-hardness conjecture explicitly stated by [JDNS].

**Proof.** The theorem maps (H₀,k) to (G,k) in polynomial time, keeping k unchanged and adding exactly two vertices. Equation (1) gives equivalence of the decision predicates. Lin's W[1]-hardness supplies the lower bound. For membership on the restricted class, one checks co-bipartiteness by bipartite recognition of the complement and counts universal vertices in polynomial time, and computes a bipartition. Equation (1) reduces to balanced biclique detection, itself in W[1]: construct a 2k-partite graph, with the first k parts separate copies of L and the other k parts separate copies of R. Join two vertices in different parts representing the same side precisely when original vertices are distinct, and join vertices in opposite sides precisely when the original edge belongs to H. No edge within one part. A clique of size 2k selects one vertex per part, giving distinct k vertices from each side and every cross edge; conversely a balanced biclique yields such a clique. This is an explicit parameterized reduction to Clique with parameter 2k. The k=0 case is trivial on connected graphs. QED.

The hardness holds in dense graphs of independence number at most two and diameter at most two. This class is not necessarily chordal; e.g., the complement of H₀ consisting of a perfect matching between two vertices per side is an induced 4-cycle, still induced after adding universal vertices. Thus there is no conflict with the FPT theorem for chordal graphs in [JDNS].

The exact optimization objective is preserved. A two-leaf DFS tree of deficit t gives a balanced biclique of size t by (2); a balanced biclique of size t gives a DFS tree of exactly that deficit. Deficit zero corresponds to the empty biclique and a spanning path in the constructed graph (list both cliques separated by the universal vertices). Consequently exact and approximation algorithms for maximum height deficit on this restricted class correspond through explicit polynomial-time value-preserving transformations to maximum balanced biclique. In particular Lin's arXiv Corollary 1.8 transfers its conditional running-time obstruction f(k)n^{o(√k)} under the randomized Exponential Time Hypothesis, because our parameter k is unchanged and the graph order increases by only two. We make no unconditional claim FPT differs from W[1], no claim of unrestricted membership in W[1] or XP, and no claim about unrestricted fixed k=2.

## 4. Finite verification
We independently implemented an exact subset DP for minimum DFS tree height and enumerated all 689 bipartite graphs whose specified sides each have order between zero and three. Each b(H₀) was computed by exhaustive balanced subset selection. The DFS DP on the constructed graph uses the following exact recurrence. For a connected induced subgraph G[S] and root r∈S, every connected component K of G[S\{r}] must supply precisely one child subtree: distinct child subtrees cannot be joined by an edge, and each child subtree is connected even after removing r. Its child root must be an element of K∩N_G(r). Conversely independent DFS trees on the components attached at their respective roots give a DFS tree rooted at r. Therefore
F(S,r)=1+max_{K component of G[S\{r}]} min_{w∈K∩N_G(r)} F(K,w),
with max over empty set zero. The minimum over all roots gives exact height. All 689 cases agreed with the balanced biclique identity. This finite check verifies empty-side and height conventions, not the parameterized theorem by itself.

## 5. Sources and priority
[JDNS] Lars Jaffke, Paloma T. de Lima, Wojciech Nadara, Emmanuel Sam. A Parameterized Complexity Analysis of Bounded Height Depth-first Search Trees. Graph-Theoretic Concepts in Computer Science, WG 2025, LNCS 16124, Springer (2026), 286–301. https://doi.org/10.1007/978-3-032-11835-6_21. https://arxiv.org/abs/2502.16723. Exact conjecture in Introduction, height and DFS definitions in §2.
[Lin] Bingkai Lin. The Parameterized Complexity of the k-Biclique Problem. Journal of the ACM 65(5) (2018), Article 34. https://doi.org/10.1145/3212622. SODA 2015 conference version, https://arxiv.org/abs/1406.3700, Theorem 1.1 and Corollaries 1.3 and 1.8. Balanced biclique W[1]-hardness is credited and not claimed as new.

Indexed searches on Dec 25, 2026 used the exact source title, DualMinHLT W[1]-hard, DualMinHLT biclique, and minimum height lineal topology biclique, including GitHub/trureturing/WorldResearchState/LeftToSolve domain queries. They returned the source, publication records and related lineal topology literature but no identified matching reduction. Direct LeftToSolve source ID query returned 57 fuzzy entries without any exact source record; related title/author queries returned no matching item among retrieved records, with some timeouts. Independent direct WorldResearchState screening returned zero works for exact source ID 2502.16723 and title DualMinHLT, and zero matching pages among 12,635 PDF versions for fulltext DualMinHLT W hardness. Priority provisional, not proof of novelty. No external peer review or formal verification claimed.
