# Multipacking on monotone graph classes: a nowhere-dense tractability dichotomy and W[2]-completeness

Private review candidate, December 25, 2026. The planar solution-size FPT result is an explicit corollary of established model checking; the stronger hardness theorem adapts the original Hitting Set reduction to an exact prescribed subdivision of every edge. Priority screening provisionally clear, independent exact-source audits required. This v3 explicitly credits the earlier directed nowhere-dense question in Foucaud et al. 2021; v2 connectedness padding, completed broader prior gate and mathematics are unchanged, and earlier frozen sources are preserved.

## 1. Scope and statements

Let G=(V,E) be a finite undirected simple graph, and B_r(v) its closed ball for graph distance (distance infinity between components). A multipacking is a subset M of V with |M ∩ B_r(v)| ≤ r for every vertex v and every positive integer r. Multipacking asks whether one of size at least k exists, parameterized by k.

Primary source: Sandip Das, Sk Samim Islam and Daniel Lokshtanov, *On the Complexity of Multipacking*, ESA 2026, LIPIcs 388, Article 152, DOI 10.4230/LIPIcs.ESA.2026.152, https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.152/LIPIcs.ESA.2026.152.html and current full version https://arxiv.org/pdf/2602.07982. Their §6 question 1 asks for planar FPT by solution size, as well as the unparameterized planar complexity. Lemma 4 and Claim 4.1 already prove W[2]-hardness on general graphs via a Hitting Set reduction, with a clique of set vertices and one tail per universe element. We credit that reduction and adapt it explicitly to every prescribed subdivision. The standard structural theorem about somewhere-dense classes, first-order model-checking theorem, and W[2] complete source problems are not claimed novel.

**Theorem.**
(a) Multipacking belongs to W[2], hence is W[2]-complete on general graphs.
(b) On each fixed effectively nowhere-dense graph class it is fixed-parameter tractable by k; for every fixed ε>0 time f_C(k,ε)n^(1+ε) follows from first-order model checking with computable f_C. This resolves the planar solution-size FPT clause and also covers every fixed excluded-minor class, bounded-degree classes and effectively bounded-expansion classes. The same positive theorem applies to digraphs with underlying effectively nowhere-dense graphs for directed out-distance multipacking.
(c) For every fixed positive integer L, Multipacking restricted to graphs obtained by replacing every edge of an arbitrary finite simple graph by an internally vertex-disjoint path of exactly L edges is W[2]-hard, even with connected output graphs and k increased by a bounded additive constant depending only on L from the Hitting Set parameter.
(d) Consequently on every fixed monotone (subgraph-closed) somewhere-dense class Multipacking is W[2]-complete on promised class inputs, with parameterized reductions producing graphs in the class. Unless ETH fails, there is no algorithm of time f(k)n^{o(k)} on that class, for any computable f.

Thus within monotone classes with effective nowhere density on the sparse side, the tractability frontier is exactly nowhere density unless FPT=W[2]. We do not assert a uniform computable model-checking time bound on a noneffectively specified nowhere-dense class, nor class recognition for arbitrary promised classes. The hardness is valid without any effectiveness hypothesis on the fixed somewhere-dense class. The theorem does not decide planar NP-hardness/polynomial time without parameterization, FPT by treewidth alone, subexponential 2^{o(n)} time in arbitrary graph size, or approximation ratios.

## 2. W[2] membership via slots

If k=0 accept, and if k>|V| reject. Otherwise some multipacking of at least k vertices exists iff one of exactly k exists, because the constraint is hereditary under taking subsets. For such a set every radius r≥k imposes no constraint. Compute graph distances and the balls for radii 1,...,k−1 in polynomial time (BFS from every vertex suffices).

Introduce Boolean variables x_{i,v} for slots i=1,...,k and vertices v∈V, and ask Weighted CNF Satisfiability with total weight exactly k. This is the standard W[2]-complete problem. Include a clause \(\bigvee_{v\in V}x_{i,v}\) for each i; the weight restriction then forces exactly one true variable in every slot. For every v and distinct slots i,j include \(\neg x_{i,v}\vee\neg x_{j,v}\), so the chosen vertices are distinct.

For each center z∈V, radius r=1,...,k−1, and subset I of exactly r+1 slots, include the clause
\[
 \bigvee_{\substack{i\in I\\v\in V\setminus B_r(z)}}x_{i,v}.
\]
An empty such clause is unsatisfiable, exactly as required. Because every slot chooses one vertex, this clause says at least one of those r+1 slots selects a vertex outside the ball. Taken over all r+1-subsets, this is equivalent to the ball containing at most r selected vertices. Thus the weighted CNF instance is satisfiable iff a multipacking of size k exists. There are at most n2^k of these distance clauses, each length at most kn; other clauses and BFS are polynomial in n times a function solely of k. This is an FPT reduction with unchanged parameter k. It avoids enumerating n^{r+1} subsets of vertices, which would not yield an FPT reduction. Standard yes/no instances handle trivial k. This proves (a)'s membership; the corresponding hardness is already source Lemma 4, and is generalized below. This membership argument also works with directed distances if desired.

## 3. The sparse side: exact first-order sentence

In the ordinary graph language, for each r define the formula δ_r(u,v) asserting a walk of length at most r between u,v: the disjunction u=v and, for each ℓ=1,...,r, existence of ℓ−1 intermediate vertices with adjacent consecutive pairs. By deleting repetitions, a walk exists iff a path of length at most r exists. This is an effectively constructible formula of length depending only on r.

For k≥1 use the sentence
\[
 \exists x_1\cdots\exists x_k\left[
 \bigwedge_{i<j}x_i\ne x_j
 \;\land\;\forall v\bigwedge_{r=1}^{k-1}
 \bigwedge_{\substack{I\subseteq\{1,\ldots,k\}\\ |I|=r+1}}
 \neg\bigwedge_{i\in I}\delta_r(v,x_i)
 \right].
\]
For k=1 the inner conjunction is empty, and this just tests existence of a vertex. For general k its ball clauses are exact for every r<k; r≥k automatic. Disconnected graphs are handled by δ_r being false between components. Formula length is a computable function of k alone.

Apply Grohe–Kreutzer–Siebertz, *Deciding first-order properties of nowhere dense graphs*, J. ACM 64(3), Article 17 (2017), arXiv:1311.3899, https://arxiv.org/pdf/1311.3899, Theorem 1.1 and Remark 3.2 on effectivity. On an effectively nowhere-dense class the algorithm's running-time factor is computable in formula length and fixed ε>0, times n^(1+ε). Fixing the class and substituting the formula yields (b). Planar and all fixed excluded-minor classes effectively exclude a fixed complete graph as every depth minor. For the directed out-distance version replace consecutive adjacent pairs in δ_r by arcs directed from u toward v. The relational extension of the GKS theorem is explicitly described in its introduction, and the Gaifman graph of a digraph's arc relation is its underlying undirected graph. Theorem 14 and Corollary 15 of Foucaud–Gras–Perez–Sikora, *On the Complexity of Broadcast Domination and Multipacking in Digraphs*, Algorithmica 83 (2021), 2651–2677, arXiv:2003.10570, use the same underlying-nowhere-dense bounded-distance FO model-checking method for Broadcast Domination; this is relevant credited prior, not the present Multipacking statement. Their arXiv:2003.10570 §5 Conclusion (PDF p.17) also explicitly leaves the nowhere-dense directed Multipacking FPT question open; the directed version of our theorem answers that question as well, with the effective-class qualification. The directed FPT conclusion does not claim hardness for classes restricted to antisymmetric orientations.

For completeness, the planar implication also has a simple alternative using existing tools. A connected component of diameter at least 3(k−1) contains a geodesic with k positions spaced by three edges. Every radius-r ball intersects that geodesic in a set of index span at most 2r, since it is isometric and two ball points are at distance at most 2r. Thus at most floor(2r/3)+1≤r selected positions lie in every ball of positive integer radius r, giving a size-k multipacking. Otherwise every component has diameter less than 3(k−1). The planar diameter/treewidth theorem bounds each component's treewidth by O(k), and disjoint union preserves the component maximum; standard FPT treewidth algorithms plus first-order model checking on bounded treewidth apply to the same sentence. This route does not address parameterization by treewidth alone.

## 4. Hardness on a fixed exact subdivision class

Fix L≥1; it is a constant, not part of the instance. We reduce from Hitting Set, parameter k: universe U, family F of subsets of U, asks if some at most k universe elements intersect every member of F. We may restrict to 1≤k≤|U| and F nonempty, as all other cases are directly decidable; these restrictions leave W[2]-hardness intact. For instance trivial cases can be mapped to fixed yes/no instances, and refusing trivial cases would immediately yield an algorithm for the unrestricted source from any algorithm on the restricted instances. Empty sets in nonempty F may either be ruled out as trivial or handled without difficulty below.

Choose K to be the smallest integer at least max(k+2,2L+1) with K≡1 mod L (for L=1 congruence imposes no restriction). Then K−k is bounded by 2L+1 independently of the instance. Append K−k fresh elements w to the universe and a singleton set {w} for each. Old sets remain unaltered, not containing any fresh element. Let U',F' denote the padded universe and family. Hitting Set with threshold K is equivalent to the original with threshold k: all fresh elements are forced, and removing them from a padded hitting set leaves at most k old elements hitting each old set. Moreover |U'|≥K. A padded hitting set of size ≤K may be enlarged to exactly K distinct elements.

Construct an unsubdivided base graph G₀ as follows, adapting source Lemma 4.

* For every S∈F' give one set vertex s_S, all these set vertices forming a clique. If the family has repeated sets, treat them as individually indexed vertices; this is harmless.
* For every u∈U' create its own root vertex a_u. Do not join distinct roots directly. Join a_u to s_S iff u∉S.
* Attach to each a_u a disjoint pendant path of h=(K−1−L)/L edges with endpoint b_u. Here h is a positive integer because K≡1 mod L and K≥2L+1. All its internal and terminal vertices are new and have no other neighbors.

Take G to be the exact L-edge subdivision of G₀: replace every original edge by a path of L edges whose L−1 interior vertices are new and disjoint from every other such path. In particular each element's tail in G is an actual pendant path from a_u to b_u of length
\[
 t=Lh=K-1-L.
\]
Call these the tails, including their root and terminal vertices. Every other vertex of G is a core vertex: a set vertex or an interior vertex of a subdivided set-clique edge or set–root incidence edge. There is no vertex belonging to two distinct tails. The target Multipacking threshold is K.

Since K−k≥2, every old element misses every appended singleton and every fresh element misses at least one other appended singleton. Thus every root is attached to the set clique, so G is connected. We prove the exact equivalence; the distance arguments would also work for disconnected outputs if connectivity padding were not imposed.

### 4.1. Forward direction

Suppose H⊆U' is a hitting set of exactly K elements. Set M={b_u:u∈H}. Distinct element roots have distance at least 2L (or infinity), because in the base graph there are no root–root edges and any route between two roots traverses at least two edges. Subdivision scales distances between all base vertices by L. Hence distinct selected tail endpoints are at distance at least 2t+2L=2(K−1) (or infinity); any radius-r ball with r<K−1 contains at most one selected endpoint, since any pair in it has distance≤2r. For positive r<K−1 this satisfies the required capacity. All r≥K also automatically satisfy it.

It remains to check radius K−1. A center on any tail (including its root) is at distance at least 2L+t=K−1+L from every endpoint of a different tail, since all routes from that tail into the rest of the graph must pass through its own root. Thus such a center contains at most one chosen endpoint.

For any core center v, the distance to endpoint b_u is d_G(v,a_u)+t, because the tail is pendant. Therefore b_u lies in B_{K−1}(v) iff d_G(v,a_u)≤L.

* If v is an interior vertex of a subdivided edge between two set vertices, any path from v to any root exits that subdivided edge through one of its endpoints, spending a strictly positive length; a set vertex is at distance at least L from every root. Thus d_G(v,a_u)>L for every u.
* If v is an interior vertex of a subdivided incidence edge between s_S and a_u, it can be within L of a_u. A route to any other root a_w exits through s_S, spending positive length followed by at least L, or exits through a_u, spending positive length followed by at least 2L. Thus all other roots have distance greater than L.
* If v=s_S is an original set vertex, d_G(s_S,a_u)≤L iff its base edge to a_u exists, iff u∉S. In the nonadjacent case no path of length L or less is possible between base vertices; disconnected cases also obey the assertion.

Consequently only an original set vertex could cover every selected endpoint at radius K−1 (since K≥3), and that happens precisely if its set S misses H, which is excluded. Thus every such ball contains at most K−1 elements of M. This completes the forward direction.

### 4.2. Reverse direction

Suppose G has a multipacking M of size at least K. Restrict to exactly K vertices. Form H⊆U' consisting of those elements whose tails contain at least one selected vertex (the root counts as part of its own tail). Ignore selected core vertices. The size of H is at most K, even if several selected vertices lie on one tail.

If H fails to hit F', take S with H∩S empty. For every element u∈H the original incidence edge s_S— a_u exists, now a path of length L. Every vertex on its tail is at distance at most L+t=K−1 from s_S. Every core vertex is also at distance at most 2L from s_S: for a set vertex use the subdivided clique distance (0 or L); for an interior vertex of any core subdivided edge use a set endpoint of that edge (one exists by construction), at distance at most L from s_S, and then a segment of length at most L. Since 2L≤K−1, all selected core vertices are inside B_{K−1}(s_S) as well. Hence M⊆B_{K−1}(s_S), giving K selected vertices in a radius-(K−1) ball, a contradiction. Thus H hits every padded set, and removing the forced singleton elements yields an original hitting set of size at most k.

This argument does not require selected vertices to be tail endpoints in the reverse direction; the new core subdivision vertices are explicitly controlled. Every possible radius-(K−1) center was considered in the forward direction, including the new internal incidence vertices.

### 4.3. Complexity and class consequence

The reduction is polynomial in the source instance size for fixed L, because K≤k+2L+1, and k≤|U|. It has an additive O(L) parameter increase and |V(G)|≤f_L(k)(|U|+|F|+1)^2 for a computable function f_L; the clique and incidences use at most quadratic many base edges, and each tail O(K) length. This proves W[2]-hardness of Multipacking on the fixed exact L-edge subdivision class.

A standard characterization of monotone somewhere-dense classes states that there is a fixed nonnegative integer r such that the class contains the r-subdivision of every finite graph (r new vertices per edge, so L=r+1 edges). See Bressan–Goldberg–Meeks–Roth, *Counting Subgraphs in Somewhere Dense Graphs*, SIAM J. Comput. 53(5) (2024), Lemma 2.9 in the journal; arXiv:2209.03402 https://arxiv.org/pdf/2209.03402 Lemma 16, explicitly attributed to Adler and Adler Remark 2 with earlier implicit proof by Nešetřil and Ossona de Mendez. Since each exact L-edge subdivided output is in the fixed class, our reduction gives W[2]-hardness on promised instances of that class. The reduction may hardcode L; no algorithm to find L from a class description is needed. Membership for promised inputs follows Section 2. We do not require class recognition or effective enumeration of the class.

The standard ETH lower bound for Hitting Set by solution size is no f(k)(|U|+|F|)^{o(k)} algorithm, as also stated in Das–Islam–Lokshtanov following Lemma 4. Our output size bound and K=k+O_L(1) transfer it directly: a hypothetical f'(K)|V(G)|^{o(K)} algorithm would compose into f''(k)(|U|+|F|+1)^{o(k)} time, including reduction overhead. This contradicts the stated source lower bound. That establishes (c),(d), and together with Section 3 the claimed tractability frontier (qualified for effectively nowhere-dense sparse classes).

## 5. Independent checks and prior scope

For supporting computation, exact graph construction and integer BFS distances were independently tested in JavaScript on 125 deterministic-seed random padded Hitting Set instances (L=1,...,5, 25 each) with the connectedness padding. Connectivity was checked for every output. Every reverse containment property for each potential missed set and every eligible vertex was checked (468,867 checks), as were all endpoint pair-distance bounds, all non-set center constraints, and 10,759 set–endpoint incidences. All 30,908 size-K endpoint selections were checked against the hitting-set condition using their exact radius-(K−1) balls; all agreed. The smaller radii follow from checked pair distance and the larger are automatic. This is a supporting finite check, not a proof of the theorem; no exhaustive arbitrary packing search is asserted.

Primary ESA 2026 and current arXiv:2602.07982 §6 retain planar FPT solution-size question; primary Lemma 4 is explicitly W[2]-hardness general (not the subdivision-adapted dichotomy); source cites the Hitting Set parameter lower bound. The original reduction is credited; the new candidate ingredient is the fixed-prescribed-subdivision adaptation with congruence-forced padding and internal-center/extra-core-vertex controls, plus the weighted-slot CNF membership argument. The FO tool and relation extension are standard, and Foucaud et al. 2021's adjacent Broadcast Domination FO method is credited. Foucaud et al. §5 Conclusion explicitly asks the directed nowhere-dense Multipacking question, not merely an adjacent Broadcast Domination result. No novelty claim for these previously established techniques or the general Hitting Set reduction. Direct conventional searches for exact source ID, title, authors, multipacking/planar/first-order/nowhere-dense and fixed subdivision monotone class hardness had no matching explicit theorem. Separate direct WRS search exact ESA DOI10.4230/LIPIcs.ESA.2026.152, 'multipacking planar parameterized solution size' title/summary/fulltext, and 'multipacking nowhere dense first order' fulltext returned zero matches. Additional direct WRS search exact arXiv2602.07982, fulltext 'multipacking somewhere dense subdivision' and 'multipacking monotone classes hitting set' also returned zero matches across the catalogue. This supplemental gate is complete and provisional; priority not guaranteed. No formal proof-system or external peer review is asserted.
