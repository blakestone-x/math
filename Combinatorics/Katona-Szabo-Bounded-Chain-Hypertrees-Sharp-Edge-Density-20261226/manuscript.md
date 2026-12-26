# Sharp asymptotic edge density of every fixed-uniformity bounded-chain hypertree

Research manuscript, 2026-12-26. Independent internal mathematical reconstruction and director review passed. This proof is not formally machine-verified or externally peer-reviewed; priority remains provisional.

## Abstract

The Katona–Szabó upper bound for a k-uniform l-hypertree on n vertices is (k−l+1)^{-1} binom(n,k−1), for 1≤l≤k. Its asymptotic sharpness for intermediate chain bounds was explicitly open in two 2016 papers. We establish it simultaneously for all fixed integers k≥3 and 2≤l≤k, with constructions for every sufficiently large n, not merely a subsequence. Our proof lifts a known dense l-uniform l-hypertree by adjoining a common core of size k−l, packs near-disjoint copies of its (k−1)-shadow using the Pippenger–Spencer theorem, and adds a separate small-core connecting star. The construction transfers the optimal diagonal (l,l) edge/shadow ratio to every (k,l) with k≥l. The already known l=1 cases are also recalled; the literal k=2,l=1 endpoint is exceptional because such hypertrees do not exist for n>2.

## 1. Primary sources and main statement

G. Y. Katona and P. G. N. Szabó, *Bounds on the number of edges in hypertrees*, Discrete Mathematics 339 (2016), 1884–1891, DOI 10.1016/j.disc.2016.01.004, arXiv:1404.6430, published author PDF https://real.mtak.hu/39327/1/katona_szabo_jav4_u.pdf. Definition 5 and Theorem 3 give the l-hypertree bound; Section 4 third bullet asks whether it is asymptotically sharp for all k and l. P. G. N. Szabó, *Bounds on the number of edges of edge-minimal, edge-maximal and l-hypertrees*, Discussiones Mathematicae Graph Theory 36 (2016), 259–278, DOI 10.7151/dmgt.1855, arXiv:1406.2714, Section 6 repeats this question. Theorem 4 and the remark following its proof (arXiv v1 PDF p7, lines 490–499) establish the diagonal l=k; their Section 3 contains partial intermediate results, e.g. 4-uniform 2-hypertrees of density 2/7 relative to binom(n,3), compared to the upper 1/3. The later Y. Lin, L. Kang, E. Shan, *Asymptotic sharpness of bounds on hypertrees*, Discussiones Mathematicae Graph Theory 37 (2017), 789–795, DOI 10.7151/dmgt.1947, also supplies a short proof of the diagonal case. Both the diagonal theorem and Keevash's existence of Steiner systems (the l=1 case for k≥3) are credited. The new mathematical content is the general intermediate range and the unrestricted large orders for 2≤l≤k.

Definitions: k-uniform hypergraphs are simple, every edge has exactly k vertices. In the source, a chain uses a vertex sequence with distinct consecutive k-element windows as edges and distinct endpoints; a semicycle has identical endpoints, with all its consecutive k-element windows still distinct. A semicycle necessarily has at least 3 edges (Definition 2 in the original published paper; review also source arXiv 1406.2714, p2). Chain-connected means every pair of vertices is contained in a chain. A hypertree is chain-connected and semicycle-free. An l-hypertree is a hypertree in which every chain has length (number of edges) at most l. The construction below satisfies the stronger connectedness convention that each pair can be chosen as the endpoints of a chain.

Let A_{k,l}(n) be the maximum number of edges among k-uniform l-hypertrees on n vertices whenever this class is nonempty.

**Theorem.** For all fixed k≥3 and 2≤l≤k,
  lim_{n→∞} A_{k,l}(n) / binom(n,k−1) = 1/(k−l+1).
The class is nonempty for all n≥k. The analogous formula holds for k=l=2 exactly up to lower-order correction (A_{2,2}(n)=n−1). For l=1,k≥3, the upper bound 1/k·binom(n,k−1) is achieved for infinitely many n by known Steiner designs, and hence gives the sharp limsup; we do not assert existence of 1-hypertrees at every n, since design constraints can prevent that. For k=2,l=1, no such graph exists for n>2, so no unbounded asymptotic family can exist. These boundary distinctions reconcile the literal source wording with its definitions. For any fixed l>k, the original unrestricted upper bound binom(n,k−1), together with the theorem for l=k, is also asymptotically sharp.

## 2. Prior upper bound and diagonal seed

The Katona–Szabó Theorem 3 gives
  |E(H)| ≤ binom(n,k−1)/(k−l+1)                         (1)
for every k-uniform l-hypertree with 1≤l≤k. This upper bound is prior and is all we need for the final squeeze. It in fact results from an injection assigning k−l+1 distinct private (k−1)-subsets to each edge via longest chains and edge deletion; we do not reprove it.

The prior Szabó theorem supplies, for each integer l≥2, a sequence B_j of l-uniform l-hypertrees on v_j→∞ vertices with
  e(B_j) / binom(v_j,l−1) → 1.                            (2)
For l=2 this is simply a graph star. For l≥3 use arXiv:1406.2714, Theorem 4 plus the final remark of Section 2: the construction there contains no chain of length at least k+1, hence is a k-hypertree. Lin–Kang–Shan 2017 gives an alternate proof. We use (2) as an established theorem, not as an unproven assertion. We will not pack these growing objects directly; first fix a sufficiently large finite seed B=B_j at any desired tolerance, then let the host order grow.

## 3. The core lift and its shadow

For a finite l-uniform hypergraph B, set c=k−l and adjoin c new vertices C (empty if c=0), disjoint from V(B). Define the k-uniform lift G with vertex set V(B)∪C and edges C∪e, e∈E(B). Every lifted edge is distinct. Let ∂_{r}G denote its r-shadow consisting of all r-element subsets of some edge.

**Lemma 1.** If B is semicycle-free and every chain in B has length at most l, then G has these same properties.

Proof. Consider any consecutive-window sequence in G with t≥2 distinct k-element edges E_1,...,E_t, realized by vertices x_1,...,x_{k+t−1}. In passing from E_i to E_{i+1} one vertex x_i leaves and one x_{i+k} enters. Each window contains every vertex of C and contains k distinct vertices. If the departing vertex lay in C, the entering vertex would have to equal it, making E_{i+1}=E_i, a contradiction. Likewise the arriving vertex cannot lie in C: it would have to replace the same departing vertex of C, since every element of C is required in both windows and already appears exactly once. Thus all departing and arriving vertices are outside C, and every c-core symbol stays in the intersection of all windows, occurring once in the entire sequence (it occurs once in the first window, and none ever arrives). In particular the first and last symbols of the sequence lie outside C. Delete the c core symbols from the sequence. The remaining l+t−1 symbols are vertices of B, with the projected windows precisely the consecutive l-element sets E_i\C, in order. These are distinct edges of B, and the initial and terminal vertex symbols are unaltered. Consequently a semicycle in G would project to a semicycle in B, and a chain in G of length >l would project to a chain of equally large length in B. Both are impossible by hypothesis. The case t=1 trivially obeys the bound and cannot be a semicycle. This proves the lemma, including c=0.

**Lemma 2.** The exact number of (k−1)-shadow elements is
  s(G):=|∂_{k−1}G| = c·e(B)+|∂_{l−1}B|.                (3)

Proof. Deleting a core vertex from C∪e leaves a set containing c−1 core vertices and all l vertices of the specific base edge e. These c·e(B) sets are distinct, indexed uniquely by the missing core vertex and e. When c=0 this family is empty. Deleting a base vertex leaves C together with an (l−1)-shadow element of B, giving exactly |∂_{l−1}B| such sets. Their core intersections have size c, so the two families are disjoint.

By (2) and |∂_{l−1}B_j|≤binom(v_j,l−1), for each η>0 there is a finite B with
  e(G)/s(G) = e(B)/(c e(B)+|∂_{l−1}B|)
             ≥ 1/(c+1+η).                              (4)
Indeed choose j large enough that binom(v_j,l−1)/e(B_j)≤1+η. The precise lower bound |∂B|≥e(B) is not needed. We may choose j further so that G and its shadow have no isolated vertex, the vertex count of G exceeds k−1, and the shadow has at least two distinct edges; these follow directly from a nontrivial chain-connected seed and any k-edge supplying k distinct shadow elements.

## 4. Packing arbitrary fixed shadows

We use the following standard corollary of the Pippenger–Spencer chromatic-index theorem (N. Pippenger, J. Spencer, *Asymptotic behavior of the chromatic index for hypergraphs*, JCTA 51 (1989), 24–42, DOI [10.1016/0097-3165(89)90074-5](https://doi.org/10.1016/0097-3165(89)90074-5)). We state and derive the corollary to make the precise applicability transparent.

**Approximate packing lemma.** Let F be any fixed simple r-uniform hypergraph with v vertices, no isolated vertices, and s≥2 edges. Then for every sufficiently large N, the r-sets of an N-element set W contain a family of pairwise edge-disjoint copies of F covering at least (1−o(1)) binom(N,r) r-sets, where the error tends to zero as N→∞ with F fixed.

Proof. Define an auxiliary s-uniform simple hypergraph P_N whose vertices are the r-subsets of W, and whose edges are the edge-sets of all distinct copies of F in W. Distinct embeddings defining the same edge-set are counted only once. Each copy has s r-sets, and v is the size of their union because F has no isolates. The auxiliary hypergraph is regular by permutation symmetry of W. Its degree at a fixed r-set is
  D_N= [s r! (N−r)_{v−r}]/|Aut(F)|,
where (x)_j denotes the falling factorial: there are s choices of the source r-edge, r! assignments of this edge onto the fixed r-set and injective assignments of the remaining v−r vertices, and each embedded copy is counted |Aut(F)| times. Hence D_N=Θ_F(N^{v−r})→∞ (v>r follows from s≥2). For two different r-sets X,Y, their union has at least r+1 points. To count copies containing both, choose two distinct base edges corresponding to them and the bijections onto X and Y (at most a constant depending on F); the remaining vertices of F admit at most N^{v−|X∪Y|} injections, or none if the map is inconsistent or |X∪Y|>v. Their codegree is therefore O_F(N^{v−r−1})=o(D_N), uniformly over pairs. P_N is an exactly regular, fixed-rank hypergraph with vanishing relative maximum codegree and increasing degree. The Pippenger–Spencer theorem gives chromatic index (1+o(1))D_N, i.e. a partition into that many matchings. Since |E(P_N)|=D_N binom(N,r)/s, one class has size at least (1−o(1))binom(N,r)/s, by averaging. Its pairwise disjoint auxiliary edges correspond to F-copies sharing no r-sets; their union covers s times that many distinct r-sets. This is the desired packing. There are no multiplicity, divisibility or growing-gadget assumptions; the rank s is fixed before the limit.

Apply this lemma with r=k−1 and F=∂_{k−1}G, where G is the fixed lifted hypergraph chosen for (4). Each F-copy can be realized by an embedding of the vertex set of G because F is exactly its shadow on the same vertex set; choose one embedding for each copy. Transport the k-edges of G under that embedding. They have exactly the packed shadow. Let H_0 be the union of all transported k-edges on W. There is no duplicate k-edge across different copies because a duplicate would share all its (k−1)-subsets with both shadows; moreover every pair of k-edges belonging to different copies intersects in at most k−2 vertices. Hence consecutive distinct edges of any chain or semicycle cannot switch copies at all (each consecutive pair overlaps k−1). By Lemma 1, H_0 is semicycle-free and every chain has length ≤l, though H_0 need not be chain-connected. Its edge count is at least
  (1−o(1))· [e(G)/s(G)] · binom(N,k−1).                 (5)

## 5. Chain-connectedness without interference

Take k≥3 and l≥2. Add a fresh set C_* of k−1 vertices outside W, and add the k-uniform tight star
  S_*={C_*∪{w}:w∈W}.
Let H have vertex set W∪C_* and edge set E(H_0)∪S_*. Every star edge intersects any old edge in at most one vertex, and 1<k−1. Therefore no consecutive edge windows can move between H_0 and S_*. The star itself has no semicycle and no chains of length ≥3: the common k−1 core is retained between consecutive windows, because removing it and restoring the same vertex would repeat the edge. A sequence of three consecutive distinct windows would need to remove two different noncore symbols from the first k-window, which has only one such symbol. The star is chain-connected, since any two vertices of W are joined by the explicit sequence w_1, c_1,...,c_{k−1}, w_2 and any pair involving a core vertex occurs in a star edge. Thus H is a hypertree, every chain has length ≤max(l,2)=l, and no k-edge was removed from H_0. The new order is n=N+k−1, so for fixed k,
  binom(N,k−1)/binom(n,k−1) → 1.
Take arbitrary n→∞, N=n−k+1; for the fixed chosen seed, (4)–(5) imply liminf_n A_{k,l}(n)/binom(n,k−1)≥1/(k−l+1+η). Since η>0 was arbitrary, liminf≥1/(k−l+1). The prior upper bound (1) gives limsup≤that value, proving the asserted limit.

For exact endpoint k=2,l=2 a graph star has n−1 edges and all ordinary trees have n−1 edges. For l=1,k≥3, the source explicitly observes that S(k−1,k,n) designs are 1-hypertrees (every pair lies in a (k−1)-set inside a unique edge, and no two edges share k−1 vertices), and Keevash's existence theorem yields infinitely many admissible n with |E|=binom(n,k−1)/k, exactly the upper bound. The literal k=2,l=1 endpoint would require every pair to be contained in a one-edge chain, so a complete graph and cycle-free simultaneously; this is impossible on n≥3. The statements in the source concerning all k,l should therefore be read with this trivial feasibility exception. For l>k, use the known unrestricted upper binom and inclusion of the constructed k-hypertree family (no new asymptotic constant).

## 6. Prior art, scope and verification

Conventional searches 2026-12-26 combining exact source IDs, authors, “l-hypertrees”, asymptotic sharpness, stars, packing and Rödl returned the original two papers, Lin–Kang–Shan 2017 diagonal theorem, and unrelated hypertree notions. The author PDF of original Section 4 and Szabó's arXiv Section 6 explicitly give the intermediate question. The 2017 paper's abstract and proof describe k-uniform k-hypertrees, i.e. the credited diagonal case. No exact theorem in the intermediate range was located by this conventional literature search; it is not exhaustive. Novelty remains provisional and no first-priority assertion is made.

The general matching/packing theorem and diagonal hypertree construction are prior, explicitly credited. The new structural mechanism is that the core lift gains c private shadow elements per base edge, improving the edge-to-shadow efficiency to the exact desired constant, and that disjoint-shadow packing localizes all chains and semicycles while a fresh connecting star restores global connectivity. It solves the asymptotic sharpness question for all feasible pairs, not exact finite-n maxima or the separate edge-minimal/edge-maximal/isolated-hypertree conjectures. It is also distinct from the first open question regarding the maximal order of few-edge counterexamples.

Independent internal review checked the precise diagonal theorem, core-symbol deletion, endpoint projection, exact shadow decomposition, auxiliary regularity and codegree, chain localization, fresh connector, fixed-seed quantifier order, and feasibility exceptions. The proof uses no numerical calculation. These checks do not constitute external peer review.

## References

1. G. Y. Katona, P. G. N. Szabó, *Bounds on the number of edges in hypertrees*, Discrete Mathematics 339 (2016), 1884–1891, [DOI:10.1016/j.disc.2016.01.004](https://doi.org/10.1016/j.disc.2016.01.004).
2. P. G. N. Szabó, *Bounds on the number of edges of edge-minimal, edge-maximal and l-hypertrees*, Discussiones Mathematicae Graph Theory 36 (2016), 259–278, [DOI:10.7151/dmgt.1855](https://doi.org/10.7151/dmgt.1855), [arXiv:1406.2714](https://arxiv.org/abs/1406.2714).
3. Y. Lin, L. Kang, E. Shan, *Asymptotic sharpness of bounds on hypertrees*, Discussiones Mathematicae Graph Theory 37 (2017), 789–795, [DOI:10.7151/dmgt.1947](https://doi.org/10.7151/dmgt.1947).
4. N. Pippenger, J. Spencer, *Asymptotic behavior of the chromatic index for hypergraphs*, Journal of Combinatorial Theory A 51 (1989), 24–42, [DOI:10.1016/0097-3165(89)90074-5](https://doi.org/10.1016/0097-3165(89)90074-5).
5. P. Keevash, *The existence of designs*, [arXiv:1401.3665](https://arxiv.org/abs/1401.3665).

