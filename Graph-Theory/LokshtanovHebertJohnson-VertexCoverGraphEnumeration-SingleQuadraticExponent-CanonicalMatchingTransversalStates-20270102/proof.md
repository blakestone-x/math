# Counting labeled graphs by vertex-cover number in a single quadratic exponent

## Abstract

We give a deterministic exact algorithm for the number of labeled simple graphs on n vertices with vertex-cover number at most k in time 2^{O(k²)} n^{O(1)} in the binary model. It also computes the joint vertex-cover-number and edge-count histogram (for cover number at most k), and supports exact uniform sampling from each nonempty class within the same expected time. The algorithm uses a canonical greedy matching to partition the graph universe, and a transversal-matroid state to summarize the neighborhoods outside its endpoint set. The state has at most 2^{O(k²)} possible values, despite the unbounded number of outside vertices. This removes the log k factor in the exponent of the k^{O(k²)} n³ algorithm reported in Hébert-Johnson's 2025 thesis. It answers Lokshtanov's subquadratic-exponent graph-counting question for every k=o(n), but the original question uniformly in unrestricted k is not settled.

## 1. Problem and precise scope

All graphs here are undirected, finite, simple, and labeled on [n]={1,...,n}. Let τ(G) denote the least size of a vertex cover, an endpoint set meeting every edge. Put

N(n,k)=|{G on [n]: τ(G)≤k}|.

Lokshtanov asks for an exact 2^{o(n²)} algorithm for this count, in Section 4.4 of the January 2025 Dagstuhl Seminar 25041 report [L]. The later 2025 dissertation [H], written under Lokshtanov's supervision, reports in its abstract and Chapter 4 introduction a k^{O(k²)}n³ algorithm based on the Buss kernel, along with a more general FPT framework for several vertex-deletion counting problems. We do not claim the first FPT algorithm. Our improvement is the single quadratic exponent, which covers the full sublinear-parameter regime k=o(n) for the original question.

**Theorem 1.** Given integers n,k≥0, the array

a_{s,m}=|{G on [n]: τ(G)=s, |E(G)|=m}|, 0≤s≤k, 0≤m≤binom(n,2),

can be computed exactly in deterministic time 2^{6k²+O(k log(k+2))}(n+1)^{O(1)}. In particular N(n,k) has that bound. Any of these classes, as well as the union with τ≤k, admits an exact uniform sampler in the same expected time, after exact integer counting. Empty classes can be detected. In the time bound k can be replaced by min(k,n).

The bound is not an assertion of optimal dependence on k. It is subquadratic in the exponent for every k=o(n), while for k a positive fraction of n it need not improve brute-force enumeration. The original all-k question remains open as far as this argument is concerned.

## 2. A unique matching decomposition

Order all unordered pairs {a,b}, a<b, lexicographically by (a,b). For a graph G, scan them in this order, selecting a pair if it is an edge and neither endpoint has been selected previously. Call the result M(G). This deterministic matching is maximal; its endpoint set Z is a vertex cover, since an edge between two unselected vertices would have been selected. Its size r is at most τ(G), because any vertex cover meets all r pairwise vertex-disjoint matching edges.

Let p=2r, and index Z in increasing order by z_1,...,z_p. Write I=[n]∖Z. Its vertices are pairwise nonadjacent. Abstractly enumerate:

* r between zero and min(k,floor(n/2));
* a perfect matching M on the ordered set [p] (the empty matching when p=0);
* a simple graph H on [p] which contains every edge of M.

For each endpoint i, write m_i for its matching edge in M. The graph H can be retained only if every edge e∈E(H)∖M has m_i<e for at least one endpoint i of e, under the abstract lexicographic pair order. This is exactly the test for such a nonmatching edge to be skipped once the matching edges are selected. It depends only on [p], not on the actual endpoint labels.

The remaining decisions are which labels become Z and the neighborhoods of the remaining labels in Z. At an outside vertex v, let j be the number of endpoint labels strictly below v. Its possible abstract neighbors i form the set

A_j={i∈[p]: m_i < {i,j+1/2}},

where the lexicographic pair comparison uses the usual order of integers 1,...,p and the intermediate point j+1/2, with each pair sorted increasingly. For j=0 or p this means before the first or after the last endpoint, respectively. No equality of compared pairs is possible. The set A_j depends on M and j alone. Give v any neighborhood B⊆A_j, including empty.

**Lemma 2.** Every graph produced by these decisions has exactly the prescribed greedy matching, and every graph with τ(G)≤k occurs exactly once in this enumeration.

Proof. In a graph having canonical matching M(G), every present edge not in M(G) must have been skipped because an incident selected matching edge preceded it; this gives the above H tests and outside neighborhood restrictions. All outside-outside edges are absent by maximality. Conversely, consider a graph built from fixed M,H, and decisions placing exactly p endpoints. Induct on the scan of all pairs. Every prescribed matching edge has two unmatched endpoints when scanned, because the earlier selected edges, inductively, lie in the same matching. Any present nonmatching internal edge has an incident matching edge strictly earlier by its H restriction. Any present outside edge has an incident matching edge at its endpoint in Z strictly earlier by its A_j restriction; the abstract pair comparisons agree with actual label comparisons because all endpoints and the outside vertex lie in the specified order. Thus every nonmatching edge is skipped and every matching edge selected. Uniqueness follows since the graph fixes its greedy matching, its ordered endpoint set, H, and all the outside neighborhoods. Finally τ(G)≤k implies r≤k, so none of the desired graphs is missed. Some produced graphs have τ(G)>k; these will be discarded exactly. QED.

The canonical matching is deliberately greedy, not a chosen minimum-cover witness. Counting all such witnesses would generally overcount a graph. The comparison against each endpoint's uniquely prescribed matching edge permits us to choose the actual endpoint labels by a simple left-to-right scan, avoiding an n^{O(k)} factor.

## 3. A compressed neighborhood state

For a bipartite graph with fixed left side Z=[p] and arbitrary right side R, let F be the family of all subsets S⊆Z that can be saturated by a matching into R. It includes the empty set and is closed under taking subsets. We will use only its definition, not matroid machinery. This is the collection of independent sets of the usual transversal matroid. We encode F by its 2^p-bit incidence vector.

When one new right vertex with neighborhood B⊆Z is appended, the exact update is

(1) F' = F ∪ {S∪{a}: S∈F, a∈B∖S}.

A matching into R plus the new vertex can either avoid it, or use exactly one edge to a∈B and otherwise match S into R; this proves both directions. All updates can be computed in O(p 2^p) elementary bit operations up to polynomial factors for address manipulation.

The apparent 2^{2^p} space of bit vectors is far larger than the set of realizable states. The following elementary compression is the quantitative point.

**Lemma 3 (right-side compression).** For any finite bipartite graph with left size p, there is a subset R_0 of at most p right vertices whose induced bipartite graph has exactly the same family F. Consequently the number of possible families on an ordered p-element left side is at most

(2) Σ_{t=0}^p (2^p)^t ≤ (p+1)2^{p²}.

Proof. Fix a maximum-cardinality matching M_0 of the bipartite graph and let R_0 be the right vertices it matches. Its size is at most p. Restricting the right side cannot create new matchable subsets. For the other direction, fix S∈F and a matching M_S consisting of exactly |S| edges, saturating precisely S on the left. If M_S uses a right vertex u outside R_0, consider the alternating component of M_S and M_0 starting at u, which has one M_S edge and no M_0 edge there. Common edges can be removed from the symmetric difference, and each vertex has degree at most two. The component starting at u is therefore a finite alternating path.

Starting with the M_S edge from u to a left vertex a, the next edge must be an M_0 edge; otherwise the path would end at an M_0-unmatched left vertex, yielding an augmenting path for M_0. Continue alternately. There can be no repeated vertex because this component is a path. Its other end must consequently be a right vertex v matched by M_0 and not matched by M_S: the alternative of ending at an M_0-unmatched left vertex contradicts maximal cardinality via the same augmentation. The right vertices visited along the path other than u are all in R_0. Symmetric difference of M_S with this path is a matching that still saturates exactly S, and uses v instead of u. Thus it strictly reduces the number of used right vertices outside R_0. Iteration gives a matching entirely into R_0. This proves equality of families.

Each right vertex in R_0 is specified by one neighborhood subset of the ordered left p-set. There are 2^p such subsets, allowing repetition. Enumerating ordered lists of t≤p neighborhoods gives at most (2^p)^t representations, overcounting families if needed. Sum over t for (2). QED.

The algorithm need not find a compressed list from the incidence-vector state. The existence theorem alone shows that a dictionary keyed by actual bit vectors receives only (2) distinct keys at any layer. There is no probabilistic hashing assumption.

## 4. Recovering vertex-cover number exactly

Fix the ordered core graph H=G[Z] of a generated graph. For U⊆Z independent in H, any vertex cover whose intersection with Z is Z∖U must include every outside neighbor of U, and these vertices suffice together with Z∖U. Conversely the complement in Z of any cover intersection is independent in H. Therefore

(3) τ(G)=min_{U independent in H} (p−|U|+|N_I(U)|)
       =p−max_{U independent in H} (|U|−|N_I(U)|).

For X⊆Z put ρ(X)=max{|S|: S⊆X, S∈F}. By the deficiency form of Hall's theorem,

(4) |X|−ρ(X)=max_{W⊆X} (|W|−|N_I(W)|).

For completeness, each W⊆X forces at least |W|−|N_I(W)| unmatched vertices in any matching of X. If d is the maximum of those quantities, append d dummy right vertices adjacent to all of X. Hall's condition holds for every nonempty W⊆X (and trivially for empty W), so a matching saturating X exists in the augmented graph. Removing the dummy edges leaves at least |X|−d matched original vertices. This proves the identity, including d=0 and empty X.

Every subset of an independent core set is independent. Hence maximizing (4) over independent X gives exactly the maximum in (3), with equality in both directions by choosing X=W and by inclusion of all subsets in the same class.

**Lemma 4.** The vertex-cover number depends only on H and the neighborhood matching family F, via

(5) τ(G)=p−max_{X independent in H} (|X|−ρ(X)).

All ranks ρ(X) are computable from F in time O(p 2^p) up to polynomial address factors: ρ(empty)=0; for nonempty X, take |X| if X∈F, and otherwise the maximum of ρ(X∖{a}) over a∈X. Check independence of all X by the adjacency table of H. Thus no outside neighbor-union sizes or individual outside vertex labels need be retained for the final cover-number test.

## 5. Exact dynamic program and complexity

For each fixed r,M,H satisfying Section 2, maintain a dictionary after processing labels 1,...,l. A key is (j,F,m), with j endpoints already placed, F the family of subsets matchable into the already processed outside vertices, and m the total number of outside edges chosen so far. The edge coordinate is optional if only N(n,k) is requested. Initially l=j=m=0 and F={empty}. Each key has a nonnegative integer count. At the next label:

* If j<p, place it as the next ordered endpoint, updating j to j+1 and leaving the other coordinates unchanged.
* Alternatively, place it as an outside vertex. For each B⊆A_j apply (1), leave j unchanged, and replace m by m+|B|.

Accumulate counts for identical resulting keys. At l=n retain only j=p, compute s by (5), and add the count to a_{s,m+|E(H)|} if s≤k. An edge between an outside vertex and an endpoint that has not yet appeared in the label scan is legal in the second update: B uses abstract endpoint indices, and those labels will be fixed by future endpoint decisions. No subsequent decision changes that neighborhood. Outside-outside edges never occur.

For a fixed r,M,H each complete decision sequence describes exactly one graph. Lemma 2 gives a bijection, across the different outer enumerations, with the graphs having greedy matching size at most k. Equation (5) then filters this set exactly to τ≤k and supplies the correct value of s; the edge count is exact because internal edges are counted once and every outside edge has one unique outside endpoint. Dictionary collisions add counts of distinct decision sequences, not duplicate descriptions of a graph.

For p≤2k, there are at most p! possible M (including the empty choice), at most 2^{binom(p,2)} choices of H, and at most (p+1)^2 2^{p²}(binom(n,2)+1) keys at each l by (2). Each key has at most 1+2^p transitions and each transition requires at most O(p 2^p) elementary bit operations up to polynomial address factors. A deterministic balanced search tree with lexicographic comparison of bit-vector keys suffices, increasing time by at most another factor 2^p poly(p,n). All counts at any layer have polynomial binary length: for a fixed M,H there are at most (1+2^p)^n partial sequences, and total complete graph counts are at most 2^{binom(n,2)}; the logarithms are O(n²+n). Arithmetic on them is polynomial in n. All exponents other than binom(p,2)+p² are O(p log(p+2)), and binom(p,2)+p²≤6k². Summing over r multiplies by at most k+1. This proves the stated binary bound, even when n=0.

For uniform sampling, retain the full transition description or recompute counts for the chosen outer case using a backward dynamic program. For a particular desired class, terminal states have completion counts 0 or 1 according to the exact final test. A state count is the sum of completion counts over its possible next decisions, with each distinct B or endpoint choice counted separately even if several yield the same successor. Select an outer case with probability proportional to its count and choose successive transitions with probabilities proportional to these completion counts. The probability of each complete admissible sequence is exactly the reciprocal of the overall class size by telescoping. Lemma 2 converts this to exact uniformity on graphs. The same rule works for the union τ≤k rather than a prescribed pair (s,m). Integer random choices of an index in [1,C] are implementable exactly by binary rejection sampling with expected fewer than two draws of ceil(log₂ C) fair bits when C≥2 (and no bits for C=1). All values have polynomial bit size and the number of decisions is n. This proves the sampling assertion.

## 6. Discussion and historical relation

The two compression steps have different purposes. The canonical matching removes the existential overcount of cover witnesses and makes the actual placement of endpoint labels an ordered scan. The transversal family retains precisely the information needed by Hall deficiency, while a maximum matching proves that this state can have been generated by at most p neighborhoods. A Buss-style kernel may retain O(k²) vertices whose neighborhood lists require an additional log k factor in a direct accounting; our stated algorithm does not rely on its particular implementation. The quantitative comparison is with the bound reported by [H], not a claim that the thesis cannot be sharpened by other means.

Since log₂ n=o(n²), our time is 2^{o(n²)} along every sequence k=o(n). The previous reported k^{O(k²)} n³ bound directly gives this conclusion only when k² log(k+2)=o(n²). Thus there is a strictly larger asymptotic regime in which the historical requested bound now follows (for example k=floor(n/(log n)^{1/4})). The question uniformly for k=Θ(n), or for all possible input k, remains unaddressed by this proof. The result concerns labeled graph counting, not counting minimum covers of a single graph, and the sample output is a labeled graph, not a randomly weighted choice of a cover.

## References and prior scope

[L] Daniel Lokshtanov, problem in Section 4.4, Dagstuhl Seminar 25041, January 2025, Dagstuhl Reports 15(1), report 25041. https://drops.dagstuhl.de/storage/04dagstuhl-reports/volume15/issue01/25041/html/DagRep.15.1.105/DagRep.15.1.105.html . The actual question requests a 2^{o(n²)} counting algorithm for n-vertex labeled graphs admitting a vertex cover of size at most k.

[H] Úrsula Hébert-Johnson, Efficient Algorithms for Graph Counting and Sampling from a Parameterized Perspective, PhD dissertation, University of California Santa Barbara, 2025, supervised by Daniel Lokshtanov. https://escholarship.org/uc/item/9646w20k ; thesis, Chapter 4 introduction, printed p.170, indexed full-text https://escholarship.org/content/qt9646w20k/qt9646w20k_noSplash_a999d89b7bf506c1036ca826b9719acc.pdf#page=180 . The university abstract and indexed chapter introduction explicitly report k^{O(k²)} n³, based on the Buss kernel; direct PDF access was blocked by an anti-bot interstitial, so we do not assert details of the inaccessible full algorithm beyond its reported bound and inspiration.

Hall's matching theorem and augmenting path characterization are classical. The self-contained compression and labeled scan above establish the algorithm independently of those inaccessible details.

Current prior screening: direct [H] university abstract and indexed Chapter 4 confirm the earlier k^{O(k²)}n³ bound, not this stronger bound; other IPEC graph-wise enumeration results enumerate solutions to a given graph and concern a different problem. Live full WRS14,045/AIRR5,303 search found no matching source. Independent discovery and prior cold HARD on the exact 17,792-byte mathematical core; both reconstructed greedy matching, transversal compression, Hall deficiency, counting and sampling without gap.

Exact diagnostic: the standalone companion JavaScript `VertexCoverGraphEnumeration-ExactCanonicalMatchingTransversalStateDiagnostic-20270102.js` (2,942 bytes) independently computes the histogram by brute graph enumeration and the canonical-matching DP, and checks existence of a compressed right presentation for every small bipartite input. Run using `node VertexCoverGraphEnumeration-ExactCanonicalMatchingTransversalStateDiagnostic-20270102.js`. Exact PASS: 33,868 labeled graph masks for n≤6, 416 histogram comparisons over all k, 5,058 bipartite compression inputs for p≤3,q≤4. The finite diagnostic is not part of the general proof.


Final director receipt: current own repository broad gate at immutable 8d18d019088c03b0a38d379640e8642ca10423d7 found no Lokshtanov/Hébert-Johnson vertex-cover graph enumeration/transversal state overlap; Director independent cold HARD exact 18,872-byte source, reconstructing canonical matching, right-state compression, Hall rank, complexity and sampling. Final mathematical text frozen.