# All complete multipartite global coalition numbers: an exact star resource proof of Conjecture 54

Independently internally audited mathematical theorem, 28 December 2026; external priority provisional.

## Source and theorem

Marcin Anholcer, Nazli Besharati, Doost Ali Mojdeh, Mohammad Reza Samadzadeh, *Global coalitions in graphs*, current arXiv:2509.15386v4 (25 October 2026), https://arxiv.org/abs/2509.15386v4 and https://arxiv.org/pdf/2509.15386v4. This is the restored current four-author version; v1 had three authors and another title, and v3 withdrew v2 due to reported incorrect results. Use only exact v4 here. PDF p.29, §7, Conjecture 54 explicitly says that for every complete multipartite graph with ordered positive part sizes, the global coalition number equals the lower bound in Proposition 6. Proposition 6 pp.4–5 and Theorem 7 p.5 give the general lower bound and exact three-part case. The conjecture also asks equivalently for the ordinary coalition number of every disjoint union of complete graphs (at least two components), using the source complement-invariance and Corollary 18. Current direct PDF rendered lines1535–1541 and 140–177 contain exact claims.

Let G=K_{n_1,...,n_m}, where n_1≥...≥n_m≥1 are integers and m≥2. A global dominating set dominates G and its loopless complement. A global coalition partition is a partition into nonempty vertex classes, none globally dominating, each having a distinct partner class whose union with it globally dominates. Let GC(G) be its maximum number of classes (source Definitions 1–2).

**Theorem.** For every m≥2 and every such integer tuple,
```
GC(K_{n_1,...,n_m}) =
  max_{1≤t≤min(m,n_m)} [ t + Σ_{i=1}^t (n_i−t+1) ]
 =max_{1≤t≤min(m,n_m)} [ Σ_{i=1}^t n_i +2t−t² ].
```
In particular, Conjecture 54 is true in its entire stated scope. The same formula gives C(⊔_{i=1}^m K_{n_i}), where C means ordinary coalition number and m≥2. The formula and optimal partition can be computed in O(m) after sorting the part sizes and O(n+m) to output the partition on explicit vertices. For the separate m=1 case with n≥2, GC(K_n)=2 (ordinary C(K_n)=n); do not extend m≥2 formula there.

## Reduction to types

The complement of G is the disjoint union of its m complete partite cliques. A set dominates this complement iff it meets every part V_i. For m≥2, such a set also dominates G (every vertex has a neighbor in any other met part). Hence global dominating sets are exactly the transversals in the sense of meeting every part at least once, not necessarily exactly once. In particular a vertex class A is admissible in a gc-partition iff its support S(A)={i:A∩V_i≠∅} is a proper nonempty subset of [m]. A pair are partners iff S(A)∪S(B)=[m]. The complement graph has no universal vertex since m≥2, so its ordinary coalition partitions have no singleton dominating exception and they are exactly the gc-partitions just described.

## Source lower bound, reproduced with credit

Fix 1≤t≤min(m,n_m). Construct t distinguished classes A_1,...,A_t. Class A_i meets all parts except i. For each j≤t, use exactly one vertex of V_j in each A_i, i≠j, a total t−1, which is possible as n_j≥t. Put every remaining vertex of these first t parts into its own singleton class. For each j>t, split its n_j≥t vertices into t nonempty groups and give one group to each A_i. This is a true partition of all vertices. Each A_i is proper, and each singleton in V_i has partner A_i, whose support is all indices except i. Every A_i has at least one such singleton partner, since n_i−t+1≥1. Thus all classes have partners. The number is t+Σ_{i=1}^t(n_i−t+1). This is precisely the authors' Proposition 6 construction and bound, not new.

## Upper bound: minimal edge cover and resource charging

Let π be any global coalition partition, with k classes. Form its coalition graph on these classes, edges the partner pairs. It has no isolated vertices by definition. Select an inclusion-minimal edge cover: a set of edges incident to every vertex, with no edge removable while preserving that property. It exists for every finite graph without isolated vertices, by deletion from the full edge set. Every selected edge has at least one endpoint of degree one in the selected subgraph: otherwise deleting it would still cover each endpoint and all other vertices. Therefore each connected component of this spanning edge-cover subgraph is a star (including K_2). To see this directly, a component with all degrees one is K_2; if a vertex has degree≥2 all its neighbors have degree one, so they exhaust the connected component, a star. No claim that the original coalition graph itself is a star forest is made.

Label the star components j=1,...,r, r≥1, and choose a central class A_j in each (either endpoint in a two-vertex star), with leaf classes B_{j,1},...,B_{j,ℓ_j}, ℓ_j≥1. The stars are disjoint as sets of partition classes; all classes occur exactly once as a center or leaf. Thus
k=Σ_j (1+ℓ_j)=2r+Σ_j(ℓ_j−1).

Write T_j=[m]\S(A_j) for the nonempty set of indices missing from the center. Because each of the ℓ_j leaves is a partner of that center, each leaf must meet every part indexed by T_j. Conversely the center meets every part indexed outside T_j. Therefore for any fixed part V_i, star j consumes at least one vertex if i∉T_j and at least ℓ_j vertices if i∈T_j; this counts disjoint classes, even if there are other unused incidences within a star. Summing over stars,
```
n_i ≥ r + Σ_{j:i∈T_j}(ℓ_j−1)    for every i∈[m].
```
In particular r≤n_m. For each j choose arbitrarily one representative i_j∈T_j. Charge its ℓ_j−1 excess leaves to that label. For each label i the total charge is at most n_i−r by the preceding inequality. The number of distinct charged labels is at most min(r,m); this remains true if zero charges are counted. All n_i−r are nonnegative, and sorted in nonincreasing order. Hence
```
Σ_j(ℓ_j−1) ≤ Σ_{i=1}^{min(r,m)}(n_i−r).
```
This yields
```
k ≤ 2r+Σ_{i=1}^{min(r,m)}(n_i−r).
```
If r≤m, then r≤min(m,n_m), and the RHS is exactly the candidate expression at t=r. If r>m, write n=Σ_i n_i. The RHS becomes n−(m−2)r, which is ≤n−(m−2)m (including equality for m=2). Since r≤n_m, t=m is admissible and its candidate expression equals the latter bound. Thus k is at most the maximum candidate value in every case. Take the maximum over π and combine with source lower bound. QED.

## Algorithmic and structural consequences

Sort part sizes (or use their given sorted order), compute prefix sums, and scan t through min(m,n_m); return the greatest value. The explicit lower partition above is an optimal one, constructible by allocating vertices to its t distinguished classes and singleton remainder. The difference between adjacent objective values is n_{t+1}−2t+1, strictly decreasing in t since n_i sorted. Thus the maximizer set has at most two consecutive integers, with tie precisely where this difference is zero; choose any optimum. This gives an O(m) formula after sorting and linear output in n. No general graph coalition complexity claim.

The proof is a resource argument on transversal types; the edge-cover star decomposition is elementary graph theory, not claimed new. It holds for every m and all unequal sizes, not only balanced/fixed m.

## Current prior and scope

Exact ID 2509.15386 and title default-branch blakestone-x/math search gave no matches. Direct source current v4 page and full source checked; source itself explicitly labels this theorem conjectural. Indexed exact title, Conjecture 54, multipartite formula and disjoint union of cliques searches across arXiv, GitHub, Diderot, Left to Solve, WRS/Hexagon/AIProofWatch/TrueTuring/certXiv/Zenodo returned source or neighboring coalition literature. A directly located TrueTuring entry does concern **different source Problem 58** (global coalition graph universality, negative due to isolated targets), https://the-omega-institute.github.io/trureturing-mdbook/Problems/anholcer-2025-global-coalition-universality.html; no Conjecture 54 match in that page or focused exact query. This prior distinction is mandatory: do not present Problem58 as a new first disproof. The authors' lower bound, special cases and complement transfer are their prior, explicitly credited. Earlier ordinary coalition upper bounds such as C(G)≤n−γ(G)+2 and exact two-component cases do not imply the general sorted formula. The new proof is the matching upper via minimal star edge-cover and type resource charges. Direct modern novelty is provisional and requires independent audit; no claim of external acceptance.

This answers only Conjecture 54 in its full scope, and its source-stated equivalent ordinary cluster graph formula. Other source problems (e.g. general complexity Problem59, unicyclic families Problem55/Conjecture56, arbitrary graph operations) are not resolved here.
