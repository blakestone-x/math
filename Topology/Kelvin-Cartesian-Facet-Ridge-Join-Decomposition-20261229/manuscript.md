---
title: "Cartesian factorization forces simplicial join decomposition"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "We prove that a Cartesian product factorization of the facet-ridge graph of any finite pure simplicial complex with connected facet adjacency forces a disjoint simplicial join decomposition, up to a common simplex. No matroid, manifold or polytopality assumption is needed. In the closed pseudomanifold case the common simplex vanishes. As a consequence every closed connected topological manifold with a nontrivially Cartesian-decomposable facet-ridge graph is a sphere. This settles the join-decomposable sphere case of Ceballos–Doolittle Question 7.6, restricts any counterexample to Cartesian-prime graphs, and reduces the combinatorial sphere reconstruction conjecture to Cartesian-prime factor graphs."
---

# Context and attribution

Ceballos and Doolittle [1], Conjecture 1.2 and Question 7.6, ask about reconstruction of simplicial spheres and whether a nonspherical simplicial manifold shares a facet-ridge graph with a sphere. Our result protects all join-decomposable sphere graphs; the Cartesian-prime case remains open. Pfeifle, Pilaud and Santos [2] proved the simple-polytopal product specialization. Naimi and Shaw [3] established that a Cartesian product of induced Johnson subgraphs has an induced Johnson representation, the forward direction; Maurer [4] relates basis graph products and matroid separations. The result here concerns every particular induced set representation of a product, without polytopality or matroid hypotheses. A scoped second primary-source search on 29 December 2026 did not identify the identical general result; priority remains provisional. We use classical graph product factorization and topological Poincaré theorems as standard dependencies.

# Theorem 1: all pure complexes

Let K be finite pure simplicial complex with connected facet-ridge graph FR(K) (facets are distinct r-element sets, adjacent iff intersection size r−1). Suppose FR(K) is isomorphic to G Cartesian H, where G,H both connected nontrivial finite simple graphs. Label facets F_(i,j) by coordinates of the product. Then there are pairwise disjoint vertex sets V_G,V_H,C (covering entire actual vertex set, no ghost vertices), and pure complexes K_G,K_H on V_G,V_H such that

$$
K=K_G*K_H*2^C.
$$

where C is exactly the common intersection of all facets and 2^C is full simplex (if C is empty, only empty face, neutral join). Furthermore FR(K_G) is isomorphic to G and FR(K_H) is isomorphic to H under the given coordinate labels. The active supports V_G,V_H are uniquely determined by this labeled graph factorization as all elements exchanged along edges in that direction. For pure complexes of dimension zero use empty face as ridge; FR is complete graph on singletons. Nontrivial factorization forces both active facet sizes≥1.

# Local square lemma

In an induced 4-cycle F,G0,Q,H0 of r-sets (edges differ by one exchange), let G0=F−a+x, H0=F−b+y, x,y outside F. Because G0,H0 nonadjacent and distinct, a≠b (same removal ⇒ share r−1) and x≠y (same addition with distinct removals ⇒ share r−1). Let U=F minus {a,b} of size r−2; then G0=U+{b,x}, H0=U+{a,y} with four distinct external labels. Q adjacent to each G0,H0: if Q omits any U element, its intersection with U has size≤r−3, so to meet each neighbor in r−1 it must contain both external elements from each, requiring at least r+1 elements if intersection size exactly r−3 (and impossible even to reach r−1 if intersection smaller). Contradiction. Thus Q contains U and one element from each disjoint pair {b,x},{a,y}. Possibilities:
Q=U+{a,b}=F, forbidden distinct;
Q=U+{b,y} or U+{x,a}, adjacent F, forbidden diagonal;
only Q=U+{x,y}.
Therefore directed exchanges along opposite parallel square edges identical, and the two directions' exchanged symbols disjoint. No pseudomanifold ridge condition needed. This holds for r≥2; r=1 cannot have induced square because FR complete.

# Global transport and factorization

For directed G edge i→i', compare its exchange (removed,added) at any j and j' joined by H edge. The corresponding product square is induced, so local lemma gives identical directed exchange. H connected, therefore label pair independent of j. Similarly directed H-edge labels independent of i. Let V_G union all removed/added symbols over G edges, V_H analogous. Take any directed G edge and any directed H edge, place them as outgoing legs of product square at their starting coordinate pair. The local lemma ensures their four symbols pairwise distinct; independence of transverse coordinate makes this a global disjointness proof the active sets V_G and V_H are disjoint.

Every actual vertex outside V_G∪V_H occurs in some facet and cannot be removed/added on any graph edge. Connected FR implies it occurs in every facet. Conversely, a vertex common to every facet is never exchanged. Thus complement is C exactly.
The intersection F_(i,j)∩V_G depends only on i, since H moves modify only V_H and H connected; call S_i. Likewise T_j=F_(i,j)∩V_H depends only on j. Then F_(i,j)=S_i∪T_j∪C. Each S_i has constant size r_G because G edges exchange one symbol inside V_G, and G connected; similarly r_H. Both positive since each factor has an edge. If S_i=S_i' for distinct i,i', then at fixed j original facets equal, impossible, so distinct S_i; likewise T_j. Let K_G,K_H be downward closures of these uniform facet families. Their actual vertex sets are V_G,V_H (each active element appears as added or removed in some facet), and the original complex is exactly asserted join because facets precisely all coordinate pairs. For i≠i', at fixed j, original adjacency iff |S_i∩S_i'|=r_G−1, and product says iff ij edge of G. Thus FR(K_G) is G; analogously H. Converse straightforward: disjoint join facets indexed by pairs, adjacency iff one factor equal and other adjacent; common simplex doesn't alter FR. This proves structural factorization of every induced set representation, not just existence of some product representation.

If FR(K) has more than two Cartesian factors, repeat, or apply square labels to all directions simultaneously. Pairwise active supports disjoint, frozen common simplex remains. With classical unique Cartesian-prime factorization of connected finite graphs (Sabidussi–Vizing), the graph gives canonical factor directions up to order and graph automorphisms; for any fixed realization K, active vertex partition follows. No claim that unknown Cartesian-prime component complexes are determined by graph alone.

# Theorem 2: closed pseudomanifolds / manifold sphere protection

If K is a connected closed simplicial pseudomanifold (pure, every ridge lies in exactly two facets, FR connected), then C is empty: any v common all facets, deleting v from a facet gives a ridge no second facet can contain (all would contain v and thus be original facet). Hence K=K_G*K_H. Each factor is itself connected closed pseudomanifold: for any ridge R of K_G and facet T of K_H, R∪T is ridge in K, and the only two possible incident facets correspond exactly to K_G facets extending R. Connected FR factors by hypothesis. If factor dimension zero, empty ridge lies in exactly two vertices, hence S^0. This proves exact Cartesian-product ⇔ nontrivial join decomposition in closed case.

If K is a closed combinatorial manifold, links of all faces are combinatorial spheres. Pick any facet T of K_H considered as face of K; its link in join is exactly K_G (since no larger face of K_H contains T). Similarly K_H link of any K_G facet. Thus both factors are combinatorial spheres, their join sphere. In particular no nonspherical closed combinatorial manifold has Cartesian-decomposable FR graph.

Even for finite simplicial complex K realizing a closed connected topological d-manifold, d≥2, not necessarily combinatorial, conclusion still true at the topological sphere level. Such a triangulation is pure and every ridge in exactly two facets (local manifold homology); FR connected (each FR component yields distinct nonzero mod2 top cycle, whereas connected closed manifold top mod-2 H_d has rank one). Local homology at relative interior point of a face σ of dimension s equals reduced homology of its link shifted by s+1, as neighborhood has local form R^s×cone(link). Applying to face T (facet of K_H) gives K_G integral homology S^(r_G−1), and conversely K_H homology S^(r_H−1). Individual factors need not be manifolds or spheres in topological case (double suspension of Poincaré homology sphere is standard caution). If r_G,r_H≥2 both factors path-connected by H0; if one factor has r=1 its factor is exactly S^0, other connected since d≥2. Thus their join is simply connected, by standard join connectivity or van Kampen for suspension/joins. Since K=join and factors homology spheres, reduced homology of join is homology S^d (standard suspension smash product / homology Künneth for joins, no torsion here). Equivalently use local homology and join formula. Hence closed simply connected homology d-sphere, a homotopy sphere by Hurewicz and Whitehead, and homeomorphic to S^d by generalized topological Poincaré theorem (surface classification in dimension two; Perelman, Freedman and high-dimensional Poincaré). In dimension one the connected closed manifold is already a circle. Thus any connected closed nonspherical topological manifold's facet-ridge graph Cartesian-prime, no combinatorial-triangulation loophole.

Corollaries: any closed manifold sharing FR with a nontrivial simplicial join sphere (including any suspension sphere and crosspolytope boundary) must itself be topological sphere. Any counterexample to Q7.6 necessarily has Cartesian-prime FR graph. In combinatorial category the join factors are themselves spheres; Kalai reconstruction reduces to Cartesian-prime sphere FR graphs (assuming conjecture for prime factors, graph product factorization of both spheres and corresponding factor reconstructions give join isomorphism; uniqueness similarly follows on factors). This is distinct from existing polytopal product specialization.

# Exact finite validation

Independent integer-set check exhaustively fixed F={0,…,r−1} by relabeling symmetry for all n=4,…,10 and 2≤r≤min(5,n−2). Enumerated all ordered neighbors G0,H0 with absent diagonal, then every possible Q with both adjacencies and missing F diagonal. Found 2,648 such ordered neighbor pairs and exactly one Q per, matching commuting exchanges throughout. Five product complex tests including simplex-boundary factors, cycle factors, 0-sphere factors, arbitrary pure path factor and frozen common cone/simplex sets validated extracted supports and every 1,921 ordered facet adjacency pair. The finite checks support, but do not replace, the deductive proof.


# Verification and scope

Two internal referees independently reconstructed the induced-square exchange lemma, transport along product edges, disjointness of active supports, frozen simplex and exact factor graphs. They separately checked the closed pseudomanifold link argument and topological manifold conclusion, including the danger of assuming topological factors must themselves be spheres. One independently enumerated 420 induced-square completions with fixed initial facet over sizes 2–6. The other tested 8,456 ordered induced-square configurations across 35 size pairs. Both passed. The executed author checker confirms 2,648 square configurations and 1,921 facet-pair tests, including frozen vertices. These finite checks supplement the general proof.

We do not claim to resolve Question 7.6 in general, the full Kalai reconstruction conjecture, or that arbitrary Cartesian-prime factors are reconstructible. In topological category the factors may only be homology spheres; a join of two homology spheres that happens to be a topological manifold is a sphere by the cited results. No external refereeing, first-priority or machine formalization claim is made. A separate proposed stellar-contraction argument is outside the scope of this paper.

# References

[1] C. Ceballos and J. Doolittle, Subword Complexes and Kalai's Conjecture on Reconstruction of Spheres, Discrete Comput. Geom. (2025), DOI 10.1007/s00454-025-00733-6.

[2] J. Pfeifle, V. Pilaud and F. Santos, Polytopality and Cartesian products of graphs, arXiv:1009.1499, Theorem 2.3 and Corollary 2.4 (arXiv version; journal numbering may differ).

[3] R. Naimi and J. Shaw, Induced Subgraphs of Johnson Graphs, Involve 5 (2012), arXiv:1008.0595, Proposition 7.

[4] S. B. Maurer, Matroid basis graphs II, Journal of Combinatorial Theory Series B (1973), Section 3.

[5] G. Sabidussi and V. G. Vizing, classical unique prime factorization for connected finite Cartesian product graphs.

[6] J. W. Cannon, Shrinking cell-like decompositions of manifolds. Codimension three, Annals of Mathematics 110 (1979); double-suspension example. The generalized topological Poincaré theorem is used only for the ambient manifold.

