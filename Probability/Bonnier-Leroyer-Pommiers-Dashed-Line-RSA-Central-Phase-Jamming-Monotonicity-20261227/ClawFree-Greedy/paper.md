# Sharp hereditary monotonicity and comparison factor for ordered greedy independent sets

Internally audited mathematical structural companion to the 20663-byte exact SHA-256 cb26c330481b27bce2e284d5677214efedc7ac8751d3b2448583ed7eb83a5cc5 Bonnier–Leroyer–Pommiers dashed-line RSA central phase theorem. The proof extracts its deterministic conflict graph mechanism to all finite graphs. No separately new named-problem count and no first priority claim. Related primary: *Greedy maximal independent sets via local limits*, Random Structures & Algorithms DOI 10.1002/rsa.21200, discussion around Lemma 8.1 explicitly warns that the expected-size monotonicity under edge deletion is false for general graphs (a tree counterexample). That general nonmonotonicity is prior; our claim is the exact hereditary restricted regime and comparison factors.

Let H be a finite simple graph. For a total order π of its vertices and a spanning subgraph G⊂H, greedily accept each vertex in π order if no previously accepted neighbor in the respective graph; write A_k and B_k for accepted sets in G and H after k steps. Define m(H)=max_{v∈V(H)} α(H[N_H(v)]) (open-neighborhood independence number), including m=0 for edgeless graphs.

**Theorem.** The following are equivalent:
(i) H is claw-free (no induced K_{1,3});
(ii) for every spanning subgraph G⊂H, every common order π, every prefix k, |B_k|≤|A_k|.
More generally for m=m(H)≥2 and each k with at least one accepted vertex,

|B_k|≤(m−1)|A_k|−(m−2)c_k,

where c_k denotes number of connected components of the cross-conflict bipartite graph below. For m=0 both sets are the whole prefix; for m=1 the same monotonicity holds as in m≤2. In particular factor m−1 for m≥2 is universally sharp in the asymptotic multiplicative sense for every fixed integer m≥2. The prefix qualifier is essential to the exact converse; no classification of graphs satisfying only full-order inequality asserted.

The result also holds for any nonincreasing nonnegative vertex weights along π: weighted B prefix sum≤weighted A prefix sum when claw-free, and ≤(m−1) times weighted A for m≥2. Random common ordering or general coupled priority laws inherit the pointwise inequality and hence expectation/stochastic domination.

## Proof

For any fixed prefix let A=A_k, B=B_k. Build a finite bipartite graph Γ with disjoint copies of A,B, placing an edge if the underlying vertices are equal or adjacent in H. B independent in H implies for each A-copy not in B, its degree in Γ is at most m. A shared vertex A∩B has exactly degree one on its A-side, because B is independent. Each component has a shared vertex (indeed its pair of copies): a nonshared accepted vertex in A was rejected in H by an earlier B vertex which is adjacent in H; a nonshared accepted B vertex was rejected in G by an earlier A vertex adjacent in G⊂H. These edges lie in Γ. Following them gives strictly decreasing chronological indices until a shared vertex, necessarily in the same component. Consequently every component with a A vertices, b B vertices, g shared vertices (g≥1) and e edges satisfies

a+b−1≤e≤m(a−g)+g.

For m≥2 this implies b≤(m−1)a+1−(m−1)g≤(m−1)a−(m−2). Summing yields the theorem. For m≤1 the degrees on A side are all ≤1, so e≤a and b≤1≤a in every nonempty component. In particular for m≤2 we have b≤a. Claw-free exactly means m≤2: an independent triple in an open neighborhood, together with its center, is an induced claw.

Conversely if H contains an induced claw with center v and leaves u,w,z, choose G by deleting only edge uv. Begin common total order u,v,w,z. In G accept u and v only (both accepted, and they block w,z); in H accept u,w,z (u blocks v, leaves pairwise nonadjacent). Thus at prefix 4 the inequality fails, with no dependence on rest of graph or order. This proves the stated equivalence.

Sharpness for m≥3: let H be a rooted tree whose root has one child and each subsequent nonleaf vertex has m−1 children, truncated at even depth 2j. Thus maximum degree m and an induced m-leaf star exists, so m(H)=m. Delete the root-to-child edge to obtain G and inspect vertices in increasing depth, ties arbitrary. In H the root and precisely even-depth vertices are accepted. In G root and precisely odd-depth positive vertices are accepted, by induction because each child's only earlier possible neighbor is its parent (root edge removed). Level d≥1 has (m−1)^{d−1} vertices. Consequently

|A|=1+Σ_{i=0}^{j-1}(m−1)^{2i},
|B|=1+Σ_{i=0}^{j-1}(m−1)^{2i+1},

so |B|/|A|→m−1. In fact |B|=(m−1)|A|−(m−2), and cross graph connected (all tree edges plus the root-copy shared edge). Hence bound sharp exactly on these examples. For m=2 ratio one attained by G=H and e.g. any 3-vertex path, or corresponding degree-2 tree example showing equality. No analogous positive monotonicity in general claw-containing graphs.

If weights w_1≥...≥w_k≥0 along the order, let U_i,V_i denote prefix counts. Discrete summation by parts gives sum accepted A weights = w_k U_k + Σ_{i<k}(w_i−w_{i+1}) U_i, and similarly B. All coefficients nonnegative; apply prefix comparisons to get weighted results.

## Applications beyond dashed-line RSA

For ordinary one-dimensional hard-core sequential point packing, place any deterministic input coordinates on line. The larger exclusion-distance conflict graph is a unit interval graph (equal centered interval lengths), hence claw-free: among three points each within distance r of a given center, two on the same side must themselves conflict. Therefore the number accepted at every prefix is pathwise nonincreasing when exclusion radius grows, even with arbitrary arrival order and repeated candidates at the same spatial point (distinct candidate vertices). Boundary restriction does not affect. The same applies on a cycle if a conflict neighborhood cannot contain three pairwise compatible candidates, and to any nested conflict graph family whose stricter graphs are claw-free. Examples include greedy matching under addition of conflicts when resulting graph is a line graph; no claim about adding edges to the underlying matching graph with different vertex-candidate sets.

For dashed-line model the strict conflict graph need not itself be claw-free on *all* attempted candidate vertices? It is in fact claw-free by the same neighbor-degree proof on any strict-independent subset of candidates (at most one at each site, with same-site neighbor logic). Thus the structural theorem gives its deterministic monotonic comparison exactly. The source-specific strict jamming and kinetic asymptotics remain in the parent manuscript.

Priority check: exact searches for greedy independent set same-order monotonicity under edge addition claw-free, deterministic monotonicity one-dimensional packing, and related terms retrieved general greedy MIS results including the above article's counterexample and classical claw-free maximum-weight algorithms, but no exact theorem located. Claw-free independent-set exchange arguments are classical; no novelty claim on such structural ideas without a more exhaustive review. The precise contribution is the short prefix collision/chronological anchor theorem and sharp bounded-neighborhood factor; no external edit/publication.
