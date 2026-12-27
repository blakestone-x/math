# Arbitrarily large girth and unbounded fractional chromatic number for three-dimensional box-intersection graphs: full negative answer to CBU Problem 7

Independently internally audited theorem, 28 December 2026. New high-girth sampling companion using a recent explicit box-intersection graph of István Tomon; not a new claim for that base representation or for high ordinary chromatic number at high girth.

## 1. Source and precise priority

D. Gonçalves, V. Limouzy, P. Ochem, *Contact graphs of boxes with unidirectional contacts*, DMTCS 25:3 (2024), arXiv:2301.03865v4, https://arxiv.org/html/2301.03865v4, §4 Problem 7 asks whether, for g≥6, there is a function f_g such that every graph of girth at least g and boxicity b belongs to f_g(b)-CBU. Their §8 Theorem 39 establishes χ_f(G)<4 for all G in CBU, where χ_f is fractional chromatic number; CBU is the union over all finite dimensions of contact graphs of boxes with unidirectional contacts. Thus unbounded fractional chromatic number in ordinary box dimension 3 even at arbitrary fixed high girth is sufficient to rule out every proposed function. Theorem39 and the definition are credited prior.

Crucial recent prior: István Tomon, *Geometric triangle-free graphs of large chromatic number*, arXiv:2610.03517v2, https://arxiv.org/abs/2610.03517 and https://arxiv.org/html/2610.03517v2 (6 October 2026 latest), Theorem 3.1 and Lemma 3.6 construct the exact digit-box graph used as our base below. Its ordinary 3D box representation, its triangle-freeness and its small independence number without the high-girth requirement are entirely prior. The paper explicitly attributes the base construction to ChatGPT Astra with author guidance. Its §2 states the classical max-degree graph container algorithm; we use this same prior algorithm, not a new container theorem. Its separate high-girth Theorems 1.3, 1.5, 1.7 and 1.8 concern unit-distance graphs, intersection graphs of lines or circle tangency graphs, not our high-girth 3D box conclusion. The base geometry proof is reproduced in independently simplified form at the end to make the dependency transparent.

James Davies, *Box and segment intersection graphs with large girth and chromatic number*, arXiv:2011.14174v3, Advances in Combinatorics 2021, https://arxiv.org/abs/2011.14174, already established arbitrarily large ordinary chromatic number with arbitrarily large girth in 3D box graphs. That does not imply unbounded fractional chromatic number; indeed CBU already contains high ordinary chromatic number at fixed fraction bound. We credit Davies's exact result and claim instead simultaneous high girth and small independence fraction.

Current repository exact Tomon 2610.03517 query returned zero. Exact GLO source was empty before the separate Problem36 and Problem27 work and now contains the prior Problem36 publication. Direct source current v4 GLO and v2 Tomon checked; current conventional exact queries for high-girth box intersection graphs and independence/fractional chromatic bounds located Davies and Tomon but no exact higher-girth fractional result. The earlier GLO source specialty searches (WRS, Diderot, Hexagon and AIProofWatch) and exact Tomon indexed searches yielded no equivalent proof; priority remains provisional, and the inaccessible guessed LTS source-ID URL is not evidence of absence. The present new mechanism is the supersaturation estimate and coordinate-sensitive short-cycle count enabling sparse sampling of Tomon's known base, yielding arbitrary prescribed girth without losing its vanishing independence fraction.

## 2. Main result

**Theorem.** For every fixed integer g≥4 and every real 0<β<1/12 there is an infinite sequence of finite simple graphs H with |V(H)|=n→∞, satisfying

box(H)≤3,    girth(H)≥g,    α(H)≤C_{g,β} n (log n/loglog n)^{−β}.

In particular their fractional chromatic numbers tend to infinity, since χ_f(H)≥n/α(H) for every finite graph. For n large, χ_f(H)≥4, hence H∉CBU by the source Theorem39. Therefore for every fixed g≥6 the function f_g in Problem7 does not exist; already ordinary boxicity ≤3 is an obstruction, and no contact dimension, however large, can represent these graphs. The stronger girth≥4 assertion is also established. We do not assert that 3 is the least possible ordinary box dimension for every g, nor that β=1/12 is a sharp exponent.

## 3. Tomon's exact base graph and new supersaturation

Let large integer r tend to infinity, and s=ceil(r^C) for a sufficiently large fixed integer C>g+2. Put Q={0,…,s−1}^r, M=s^r, N=rM. The graph G has vertices (x,i) with x∈Q and i∈{1,…,r}. As in Tomon §3, for i<j put an edge between (x,i) and (y,j) precisely when x_j<y_j and x_l=y_l for every l≠j. Its boxicity is ≤3 by Tomon's explicit Lemma3.6 (also verified in Appendix). It has no triangle: if three layers i<j<k appeared in one, the first edge requires x_j<y_j, the last edge implies y_j=z_j, and the i–k edge implies x_j=z_j, contradiction. Edges within a layer are absent.

For W⊂V(G), let W_i={x:(x,i)∈W}, and write ρ=|W|/N. We prove for every ρ≥η=r^{−β}, all large r,

e(G[W])≥(ρ^4/32)r²Ms,    and hence Δ(G[W])≥(ρ³/16)rs.        (1)

Let A_ij=|W_i∩W_j| for i<j. For x∈Q write d_x=|{i:x∈W_i}|. By Cauchy–Schwarz and ρr≥ηr→∞,

Σ_{i<j} A_ij = Σ_x binom(d_x,2)
≥ (|W|²/M−|W|)/2
≥ ρ² r² M/4,

once ρr≥2. On each fiber parallel to coordinate j, every distinct pair x,y of W_i∩W_j provides exactly one edge between the i and j layers in W, choosing the smaller j-coordinate as x. If A_ij counts these points over the M/s fibers, the total contributions are at least

Σ_f binom(A_{ij,f},2) ≥ [s A_ij²/M−A_ij]/2.

All counted edges are distinct within and across layer pairs (each cross-layer i,j edge is associated with a unique ordered pair of digit vectors). Hence

e(G[W]) ≥ s/(2M) Σ_{i<j}A_ij² − 1/2 Σ_{i<j} A_ij
≥ s/(2M)·[ρ^4 r^4 M²/16]/binom(r,2) − r²M/4
≥ ρ^4 r² M s/16 − r²M/4.

Since η⁴s→∞, this is ≥ρ⁴r²Ms/32 for all sufficiently large r. Divide twice this quantity by |W|=ρ r M to deduce (1). This strengthens the prior independence-only pair-overlap calculation into quantitative supersaturation.

## 4. Coordinate-sensitive short-cycle bound

Every edge of G changes exactly one digit coordinate, the larger of its two layer indices. Along any closed walk each changed coordinate must occur at least twice: a single strict change in a digit cannot return it to the original value.

For every fixed length l≥4, the number of ordered simple l-cycles with a specified start vertex is bounded by

1_{l even} r^{l/2} s^{l−1} + r^{l−1} s^{l−2}.         (2)

The same overcount works for closed walks (not necessarily simple), but only simple cycles will be sampled.

First consider a closed walk whose edges all change only one coordinate j. Every such edge has an endpoint in layer j and another in a layer strictly below j. Thus all successive layers alternate between j and a lower layer, so l is even. If the fixed start layer equals j there are at most r^{l/2} choices of lower layer indices among the subsequent l−1 vertices. If the start layer is below j, there are at most r choices of j and r^{l/2−1} choices of the other lower layer indices; again at most r^{l/2}. All other digits are fixed by the start. The l−1 subsequent j-digit values have at most s^{l−1} choices, ignoring inequality conditions. This bounds the first term.

If the walk changes at least z≥2 distinct coordinates, first choose the l−1 intermediate layer indices (≤r^{l−1}). Those indices together with the fixed start/end layer determine the unique digit coordinate changed on each edge, because it is the max of the endpoint layers. A sequence with some consecutive equal layers is invalid and may be discarded. For each changed coordinate its last change must return it to the original starting digit value, so at most l−z of the l successive changes have free digit destinations, each ≤s choices (the remaining forced destinations may still be illegal, which only decreases the count). Therefore there are at most s^{l−z}≤s^{l−2} digit choices. This proves the second term and (2). In particular no graph-wide degree bound has been substituted for the crucial single-coordinate alternating-layer restriction.

## 5. Sparse sampling and independence containers

Choose a constant a satisfying

2/3 < a < 1−4β,

possible precisely for β<1/12. Select each vertex of G independently with probability p=r^{−a}/s, obtaining induced subgraph G[S]. Its expected order is P=pN=r^{1−a}s^{r−1}→∞ and |S|=(1+o(1))P with probability tending to one, by Chernoff or Chebyshev.

Let Z count the simple cycles of lengths <g in this induced subgraph. There are no triangles in G. For every l from 4 to g−1, the number of ordered rooted simple cycles in G is at most N times (2), an overcount of the actual unoriented cycle count. The l distinct vertices of each simple cycle are sampled with probability p^l. Thus

E Z/P ≤ Σ_{l=4}^{g−1} [1_{l even} r^{l/2−a(l−1)} + r^{(1−a)(l−1)}/s] = o(1).       (3)

Indeed for even l≥4 the ratio l/[2(l−1)] is at most 2/3 and a>2/3; the second terms vanish because s≥r^C with C>g+2. If g=4 the sum is empty and the conclusion immediate. Markov yields Z=o(P) with probability tending to one (take the square root of the deterministic upper ratio as the threshold, with a harmless vanishing adjustment when zero).

It remains to show α(G[S])≤O(η P), η=r^{−β}. Use the standard deterministic max-degree greedy container algorithm stated in Tomon §2, with Δ0=floor(η³rs/32). For an independent set I in G, start T=V and empty fingerprint F. When Δ(G[T])≥Δ0, take a maximum-degree vertex v with ties broken in a fixed vertex ordering. If v∉I remove it alone. If v∈I record v in F and remove its closed neighborhood in G[T]. Stop when Δ(G[T])<Δ0. At all times I⊂F∪T because the recorded vertex has no neighbors in I. Each addition to F removes at least Δ0+1 previously present vertices, so |F|≤K=floor(N/(Δ0+1)). Moreover T at termination is uniquely determined from F: replay the deterministic choices, using whether chosen v lies in F to decide which removal occurred. By (1), any set T with density ≥η would have max degree≥η³rs/16>Δ0, contradiction. Hence |T|<ηN and every I is contained in a container F∪T of size ≤ηN+K≤2ηN for large r (since η Δ0→∞).

There are at most Σ_{j≤K} binom(N,j) containers, by fingerprint uniqueness. For K between 1 and N/2, this is at most (K+1)(eN/K)^K, using monotonicity of binomial coefficients or the standard bound. Here K∼N/Δ0 (N grows superpolynomially compared with Δ0), and therefore its logarithm is O(N log Δ0/Δ0). Since log Δ0=O_{g,β}(log r) and pΔ0 is of order η³ r^{1−a}, we have

log(number of containers)/(ηP) ≤ O(log r/(η⁴ r^{1−a})) → 0,

by 1−a−4β>0.

For every fixed container D of size ≤2ηN, |S∩D| is binomial with mean at most 2ηP. The probability of |S∩D|≥4ηP is at most exp(−c ηP) for an absolute c>0 by the multiplicative Chernoff bound (or domination by a binomial of size floor(2ηN)). This threshold diverges. Union bound over all containers, with the preceding log count o(ηP), shows that with probability tending to one every container intersects S in fewer than 4ηP vertices. Every independent set of the induced graph G[S] is an independent set of G, hence belongs to one of the base containers. Therefore α(G[S])≤4ηP with probability tending to one.

Simultaneously choose a realization with |S|=(1+o(1))P, Z=o(P), and α(G[S])≤4ηP. Delete one selected vertex from each original short simple cycle in G[S], using the union of these selected vertices, at most Z of them. The induced graph H on the remaining vertices has girth at least g, n=(1+o(1))P, and α(H)≤α(G[S])≤4ηP≤5η n for all large r. It inherits the 3-box representation as an induced subgraph. Since s=r^{C+o(1)} and P=r^{1−a}s^{r−1}, log n=(C+o(1))r log r, so r is of order log n/loglog n. Thus α(H)≤C_{g,β} n(log n/loglog n)^{−β}. This completes the theorem.

## 6. Exact implication for source Problem 7

The fractional chromatic number χ_f(H) is at least n/α(H): any fractional independent-set covering of total weight W covers each of n vertices with weight at least one, and every independent set contributes at most α(H) times its weight, so n≤α(H)W. Consequently χ_f(H)→∞ as shown. For each prescribed g≥6 choose r large so that χ_f(H)≥4. By the source Theorem39 this H is not in CBU at all, let alone f_g(b)-CBU for its finite ordinary boxicity b≤3. Thus no such function exists for any fixed g≥6. The counterexample is geometric and has ordinary box representations already in dimension 3, not merely arbitrary high-girth abstract graphs.

## Appendix: independent verification of the exact prior digit-box realization

We credit Tomon's Lemma3.6 entirely; this appendix is an alternative short verification of its formula, not a new box construction. Set b=10s, bar(x)=Σ_{h=1}^r x_h b^{r−h}, hat_i(x)=Σ_{h=i+1}^r x_h b^{h−1}. Define the three closed intervals of (x,i) by

X=[2bar(x), 2bar(x)+b^{r−i}],
Y=[2bar(x)−(2x_i+1)b^{r−i}, 2bar(x)],
Z=[2hat_i(x)−2b^{i−1}, 2hat_i(x)+(2x_i−1)b^{i−1}].

All lengths positive. For x≠y let p be first and q last differing digit and assume i≤j. The leading digit minus tail estimate in base b shows bar(y)−bar(x) has the sign of y_p−x_p and its magnitude lies between (1−(s−1)/(b−1))b^{r−p} and s b^{r−p}. If this difference is positive, X-overlap forces p>i: otherwise 2(bar(y)−bar(x))>b^{r−i}. Y-overlap forces p≥j: if p<j the same difference exceeds (2y_j+1)b^{r−j} since b=10s. If the difference is negative, X-overlap forces p>j by interchanging the right endpoint bound. Thus in any possible intersection p≥j, and if p=j then i<j and x_j<y_j.

If q>j, the largest differing digit between hat_i(x) and hat_j(y) is q, and the leading reverse-base difference exceeds (1−(s−1)/(b−1))b^{q−1} in absolute value, or equals the lower bound. Lower digits, including the omitted ones of either hat, have differences at most s−1. So twice this difference is at least 1.8 b^j (indeed factor 2[1−(s−1)/(b−1)]>1.8). Intersection of the Z intervals would require twice the difference at most (2s+2)b^{j−1}, from their displayed endpoints and i≤j. This contradicts b=10s. Hence q≤j. With p≤q the only possible intersection has p=q=j, i<j and x_j<y_j, exactly an edge.

Conversely suppose i<j and x,y differ only at j with x_j<y_j. Then 2(bar(y)−bar(x))=2(y_j−x_j)b^{r−j}≤2(s−1)b^{r−j}<b^{r−i}, ensuring X-overlap, and ≤(2y_j+1)b^{r−j}, ensuring Y-overlap. Write hat_i(x)=hat_j(y)+x_j b^{j−1}+L, where 0≤L≤(s−1)(b^{j−1}−b^i)/(b−1)<b^{j−1}/10. The left endpoint of Z_x is then below 2hat_j(y)+(2x_j+1)b^{j−1}≤the right endpoint of Z_y because y_j≥x_j+1. The left endpoint of Z_y is 2hat_j(y)−2b^{j−1}, below the right endpoint of Z_x, which is at least 2hat_j(y)−b^{i−1}. Thus Z-overlap holds too. For x=y but i<j, the left Z_x minus right Z_y is at least b^{j−1}−2b^{i−1}>0, so no intersection. Same-layer distinct x,y were already excluded by the necessity p=q=j with i<j. Consequently the boxes represent exactly G, with no reliance on approximate coordinate signs or perturbation conventions. This verifies the prior base graph used throughout.
