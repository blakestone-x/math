# Sharp sparse-edge contiguity and maximum encoding separation; arbitrary bipartite row-side compression
Companion candidate, 27 December 2026. Main Crespelle–Le–Perrot–Phan OpenQuestions1,2 candidate exact20,055 bytes SHA66bca785a8c26c66c278bd5d5d35ae5c658eb6b21723caf73dc33fb883435f88, ../paper.md. Independent audit required, no public edit.

## 1. Source and statements

Original arXiv1803.05414 §5 asks unrestricted worst-case contiguity, linearity and ratio. Later Christophe Crespelle HDR 2017, *Structures of Complex Networks and of their Dynamics*, direct https://webusers.i3s.unice.fr/~ccrespelle/publications/T03_HDR.pdf, printed p107 (PDF p119), explicitly asks how the parameters behave depending on both vertex and edge counts, whether encodings are efficient for sparse graphs, and whether contiguity and linearity can be very different for sparse graphs. These are genuinely additional source questions; we answer the sharp two-parameter contiguity and maximum ratio questions, not the entire two-parameter worst-case linearity. Direct author list and current prior search documented in parent; newly searched exact “Crespelle graph contiguity number edges sparse” and “linearity graph encoding bipartite” results not establishing exact overlap. No first-priority claim.

Use closed contiguity and linearity as in parent; always lin>=1. Let n>=1, 0<=m<=binom(n,2), s=min(m,binom(n,2)−m), B=min(n, 1+s/log(s+2)). Absolute constants below. Define

 C(n,m)=max_{|V(G)|=n, |E(G)|=m} cont(G),
 R(n,m)=max_{|V(G)|=n, |E(G)|=m} cont(G)/lin(G).

**Theorem A (exact density).** Uniformly in n and m,
 C(n,m) = Θ(B),   R(n,m) = Θ(B log log(B+e^e)/log(B+2)).
Likewise for graphs with at most m edges, replace s by m (still 0<=m<=binom(n,2)). All logarithms natural. At endpoints empty/full closed cont=lin=1. The bounded modifications inside positive logs ensure a constant scale at B=1.

**Theorem B (bipartite line model).** For every finite bipartite graph with one side of r>=1 vertices (other side arbitrary), its open and closed linearity are O(1+r/log(r+2)), with absolute constant independent of other side cardinality. A common family of O(1+r/log(r+2)) partitions on the r-element side can be chosen to represent **every subset** of that side as union of at most one block per partition. This stronger set representation is sufficient for explicit construction of simultaneous actual vertex orders. No claim of sharp worst-case linearity on sparse arbitrary graphs. In fact the direct counting of a bipartite graph with all 2^r distinct patterns shows the order in B is sharp uniformly over unbounded other side (see §5).

## 2. Sharp budget upper contiguity, and compressed effective vertex count

First let G have at most m edges. For m bounded, there are at most 2m nonisolated vertices and cont<=2m+1, so absolute constant handles all small m; suppose m large. Set
 D=ceil(8m/log(m+2)).
Declare vertices with degree at least D heavy, H. Then r=|H|<=2m/D<=log(m+2)/4. Give each vertex v its binary signature (1_{v∈N[h]})_{h in H}, using any fixed ordering of H. Sort ALL vertices lexicographically by this signature, equal-signature vertices consecutive. Each heavy row is constant on each of at most 2^r signature blocks, so requires at most 2^r<=exp((log2)/4 log(m+2))<=D runs for sufficiently large m. (If H empty there are no such rows.) Every other row is size at most D, hence has at most D runs in any order. Also cont<=ceil(n/2) trivially. Thus for budget m,
 cont(G)<=C min(n,1+m/log(m+2)).

For exact m high density, apply budget to complement with s missing edges. For any order, binary complement changes ones-run count by at most 1, and flipping the diagonal membership between open and closed neighborhood changes it by at most 1. In particular cont(G)≤cont(complement G)+2, since N_G[v] is complement of open N_{complement G}(v). Hence exact m has upper cont≤C B. (Reverse inequality up to 2 also true.) No assumption about connectedness.

Closed parameters are unchanged by removing repeated universal vertices except one, or by removing isolated vertices when at least one nonisolated remains. For isolates, concatenating separate orders and singleton neighborhoods gives max of individual component parameters, while restriction provides lower bound. For universal vertices, all closed neighborhoods include all of them, and their closed rows are entire vertex set. In a line model on a graph retaining one universal representative, replace its occurrence in every order by the consecutive block of all original universal vertices; replace selected interval by its natural block expansion (if it includes the representative, include the whole block). For nonuniversal rows, union recovers exactly original closed neighborhood. Universal rows choose entire order as one interval. Thus same p suffices, and restriction gives equality. Identical argument for a single order and at most k intervals per row, using expansion or entire order for universal rows. This is an exact simultaneous model extension, including all complete/empty graphs when one representative retained.

It follows that for exact m we may represent both invariants on an induced equivalent closed model graph of n' vertices with
 n'<=min(n,2s+1),
by deleting isolates when m=s and repeated universal vertices when missing edges s are smaller. Take one vertex if no others. For at most m edges use n'<=min(n,2m+1). For B→∞,
 n'<=C B log(B+2).
Indeed if B=n then n'≤B; otherwise B=1+s/log(s+2) and log(s+2)≤C log(B+2). This compression matters for the sparse ratio upper even when the exact graph has almost n²/2 edges.

## 3. Sharp ratio upper

Let p=lin(G)≥1; apply the parent's rank-bin lemma to the compressed graph of n' vertices. Then cont(G)/p<=7(n')^{1−1/p} <=7(C B log(B+2))^{1−1/p}. Also by §2 it is <=C B/p. If B bounded, both imply O(1) as desired. If B large write l=log B and l_2=log log B. For p>= l/(3 l_2), the latter bound gives O(B l_2/l). For p< l/(3 l_2), the first is at most

 7(C B log(B+2)) exp(−log(C B log(B+2))/p)
 <= C' B log B exp(−3 log log B)
 = O(B/(log B)^2),

taking C≥1. This is smaller. Thus max ratio upper O(B loglog(B+e^e)/log(B+2)). Same proof with budget variable m. The bound uses model compression via isolates/universals explicitly, not the false claim that dense graphs automatically have the same linearity as their sparse complement.

## 4. Universal row-side compression, all 2^r patterns simultaneously

This also yields the needed efficient dense and sparse witness models without imposing a special complement-friendly code. Fix r sufficiently large, write L=log r. We construct partitions P_1,...,P_P of a fixed r-element ground set X such that for EVERY A⊆X, there are choices C_i(A) each either empty or an entire block of P_i with union A. Choices differ with A. A particular partition can have many blocks but A uses at most one.

Let J=ceil(log_2 L), thresholds m_j=ceil(r/2^j), j=0,...,J, so m_J lies between r/(2L) and r/L+1. At phase j=0,...,J−1, use chunk length
 ℓ_j=floor(L/(4 log(3r/m_{j+1}))).
Uniformly ℓ_j>=1 for large r, ℓ_j≤L, and ℓ_j≥L/(8 log(3r/m_{j+1}))≥c L/(j+2). For each phase choose T_j=2ceil(m_j/ℓ_j)+2 independent uniform permutations of X, partition each into consecutive blocks of length ℓ_j and a possible shorter last block. All stages independent. These are genuine partitions, independent of A.

Given an individual A, process phases in order, carrying uncovered U. In phase j starting |U|≤m_j (prior phase successful), whenever |U|>m_{j+1} use one available full chunk contained in U, removing it; if none, mark failure in that trial. Once ≤m_{j+1}, use empty choices for all remaining trials of this phase. The source of probability is only the fresh partition, not A. While target not reached, |U|=u≥m_{j+1}≥r/(2L). As in parent fresh-run argument, expose the first q=floor(u/(4ℓ_j)) full blocks sequentially. Previously exposed plus any current successful-prefix positions can use at most u/2 selected elements (for large r). Conditional probability of a wholly selected block is at least

 (u/(3r))^{ℓ_j} ≥ (m_{j+1}/(3r))^{ℓ_j} ≥ r^{−1/4}.

Here q≥u/(8ℓ_j)≥r/(16L²). Thus conditional trial failure probability ≤
 η_r=exp(−r^{3/4}/(16L²)),
uniformly over all previous choices and current U, so long as phase active. No independence of success events assumed.

If phase not successful after T_j trials, each successful trial removed ℓ_j elements, and there cannot be ceil(m_j/ℓ_j)+1 successes (would exceed initial available size). In particular at least T_j/2 failures occurred. For any fixed set of failure trial indices, the probability of failure at all those indices, conditional on prior phases' history, is <=η_r to that cardinality by iterative conditioning; after reaching target define all later failures false. Hence

 P(phase j fails | prior phases succeeded, previous history) ≤ 2^{T_j} η_r^{T_j/2}.

Also T_j≥r/(L²) up to absolute constant uniformly in j, from m_j≥r/(2L), ℓ_j≤L. For large r, the last bound is ≤exp(−c r^{7/4}/L^4). Thus for one fixed A the probability a phase fails is at most J exp(−c r^{7/4}/L^4), first failing phase union. Now union over all 2^r subsets A works: r^{7/4}/L^4≫r. With probability tending to one every A can complete every phase (choices may be deterministic first favorable chunk per fresh order; verification may enumerate A, but construction of orders for any finite matrix only needs actual patterns).

Finally append m_J copies of the partition into all singletons. Any A has ≤m_J remaining uncovered elements, so use one per additional partition, padding empties. Exactly all chosen blocks in A and union A, no false positives. Total partitions

 P=∑_{j=0}^{J−1} T_j + m_J
 ≤ C ∑_{j=0}^{J−1} (r 2^{-j}(j+2)/L + (j+2)/L + 1) + O(r/L)
 = O(r/L).

The geometric weighted sum converges, ceiling errors and J=O(log L) negligible. For small r use r singleton partitions. This is a stronger simultaneous all-pattern representation than parent shared order for n rows (where only n subsets needed), and the slack plus conditional failure exponential is crucial: cannot directly union the parent's single-trial failure probability over 2^r subsets. Construction is randomized polynomial size with success probability→1; for a particular input bipartite graph, verifying assigned blocks for its actual right-side words is polynomial in its size. No efficient certificate for all 2^r at once needed for theorem.

## 5. Convert partition representation to genuine common vertex orders

For arbitrary bipartite G on X∪Y with |X|=r, each y∈Y has pattern A_y=N(y)⊆X. Choose C_i(A_y) as above. In i-th shared order of all vertices, first put X grouped block by block according to P_i. Then put Y grouped by their chosen C_i(A_y), with the empty-choice group last, arbitrary ties. For any y, its selected X-block is exactly one interval in the i-th order. For any x∈X, the Ys assigned the unique block of P_i containing x form exactly one interval, or empty. The union over i of these intervals recovers N(x): x belongs to A_y iff x belongs to at least one chosen block of y. This proves genuinely simultaneous open model, one shared order per partition for BOTH sides. A further arbitrary order with singleton {v} per row yields closed model. In particular applies to ANY graph of this bipartite size, including bipartite complement across its two sides. To turn bipartite complement into full graph complement of a bipartite graph, also add same-side adjacency: in the closed version each full side is one interval in one extra order listing X then Y, and cross intervals supply the cross edges. Thus closed linearity of full complement is O(1+r/log(r+2)) too.

Sharpness of B uniformly over right side: take right vertex for every subset A⊆X, so all 2^r distinct patterns represented. In any actual p-line model, restrict each left row's selected intervals to the right vertices along that order. There is at most one interval in each order for each left row; the vector of membership in all r selected intervals thus takes at most 2r+1 possible values as one traverses the right side in that order (each interval changes membership at at most two endpoints). For each right vertex y, its overall left-neighborhood pattern is OR of the p order-specific membership vectors. Therefore there are at most (2r+1)^p distinct patterns in any p-line model. Closed neighborhoods have same cross rows; open conclusion too. Necessarily (2r+1)^p≥2^r, i.e. p≥r log2/log(2r+1)=Ω(r/log r). This shows the order is optimal independent of other side size, not an assertion all sparse bipartite sizes attain it.

## 6. Matching exact-density and edge-budget lower witnesses

Let s=min(m,totalPairs−m), B as above. For at most m replace s by m and do not need exact-density filler/complement. B bounded is immediate closed cont≥lin≥1 and scale Θ(1); consider B→∞. Choose
 N=floor(c B),  M=ceil(64 log N),
for fixed sufficiently small absolute c, so N→∞, M=o(N), and N+M≤n/4 for large B. Construct bipartite graph H with N point vertices and M test vertices by independent fair edge bits. For any two distinct points, their test-neighborhood difference count is Bin(M,1/2); Hoeffding or Chernoff gives P(distance<M/4)≤exp(−M/16). Union over N choose 2 yields o(1), hence fix any H with every point-pair test distance≥M/4. Yes actual m of H random; we only require the deterministic edge bound e=|E(H)|≤NM. Since B≤1+s/log(s+2), N M≤s for sufficiently small c (e.g. c=1/1000 and B sufficiently large) by log N≤log(s+2)+O(1). Thus uses at most s edges.

In any single order of H vertices, restrict to N point vertices, exchanging sums of transitions exactly as parent §6 gives ∑_{tests} T_y≥(N−1)M/4, so some test has at least (N−1)/8 ones-runs. The full closed row can only have at least as many, because restriction cannot increase runs. Therefore cont(H)≥(N−1)/8=Ω(B). Same exact argument for full complement H^c: on point positions each test's bits are flipped, pairwise distances and transitions unchanged. Both H and H^c have closed lin≤O(M/log M)=O(log B/log log B) by Theorem B and the one-extra same-side interval for H^c.

For exact m with m=s, fill disjointly on the remaining k=n−(N+M) vertices a graph F with exactly s−e edges and closed cont(F)=lin(F)=1. It exists at any integer e' between 0 and binom(k,2): take maximal j≤k with binom(j,2)≤e', and if j<k take an extra vertex adjacent to the first e'−binom(j,2)<j vertices of the clique K_j, adding remaining vertices as isolates. Order the extra vertex first, then its clique neighbors, then remaining clique vertices, then isolates. Closed neighborhoods of extra, adjacent clique vertices, nonadjacent clique vertices, and isolates are each contiguous. If j=k no extra needed. Capacity enough because k≥3n/4 and s≤binom(n,2)/2; binom(k,2)≥s for all large n (9n²/32 beats n²/4). This creates exact graph G=H⊔F. Its cont≥cont(H), and closed lin=max(lin(H),lin(F)) by restricting and concatenating piece order models (disjoint union). Hence ratio≥c' B loglog B/log B.

For exact dense m=totalPairs−s, instead form G=complement(H⊔F), the complete join of H^c and F^c. Restriction gives cont(G)≥cont(H^c)=Ω(B). Since cont(F)=1, closed cont(F^c)≤3 by the complement argument §2, so lin(F^c)≤3. A join of finitely many graphs has closed linearity at most max_i lin(piece_i)+2: concatenate each piece's padded model orders to cover internal neighborhoods exactly, then two extra copies of one common order listing piece blocks. For every vertex, all vertices in earlier blocks form one prefix interval, all later one suffix interval, adding all cross adjacency. This applies here, yielding lin(G)=O(log B/loglog B). Thus both required lower orders match even in high density. No inference that an arbitrary complement preserves linearity; the special bipartite model proves it for this witness and threshold filler only.

For at most m, choose H with N based on B= min(n,1+m/log(m+2)), add isolated vertices to reach n, and no filler edges; all prior lower calculations hold. At very large m still N<=c n and M=o(N), capacity fits. Endpoints s=0 are achieved trivially by all-isolated or complete graph; integer small n,m absorbed by absolute constants. This completes exact and budget theorems.

## 7. Scope

These answer the HDR sparse two-parameter contiguity and maximal relative separation questions, not all of its sparse-linearity questions. Sharp bipartite row-side compression is an additional structural theorem useful for both primal and dual incidence matrices; no sharp two-parameter worst-case linearity is asserted. Open-neighborhood analogues of Theorem A hold up to constants away from edgeless degenerate ratio (use 1+cont for zero count; source Lemma1 and differing diagonal by one provide comparability); explicit theorem is closed. Proofs are independent of outside unverified numerical results. Seek independent verification of all-pattern partition union, phase ceilings, exact edge budget and complete-join model. Publication prior remains provisional.
