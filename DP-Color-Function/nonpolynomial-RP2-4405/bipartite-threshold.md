# No polynomial threshold for the bipartite DP forest polynomial: linear optimality, arbitrary-cover superpolynomial lower bound, and positive planar/minor-free classes

Dec22/next checkpoint. Priority ~85/100: answers part of an explicit threshold question in very recent primary research, substantial structural improvement, short exact proof.

Primary target: Kaul, Mudrock, Sharma, Ullyot, *The DP Color Function of Bipartite Graphs*, arXiv:2608.02335v1, https://arxiv.org/html/2608.02335v1. Question 2 general eventual-polynomial still open; Theorem 3 proves the bipartite case for q≥m+2^m, m=|E|, via cycle-shattering covers (Lemma 11 uses power-of-two shift labels q≥2^m). Paragraph after Theorem 5 explicitly asks whether threshold can be reduced to O(n) or even polynomial in n=|V(G)|. The result below separates optimality and existence, reducing optimality threshold to linear. It yields the full forest polynomial already for q≥2m on planar bipartite graphs, and a sharp conceptual equivalence for a general polynomial threshold, with an obstruction to ordinary abelian-gain constructions.

## Statement

For any finite bipartite simple graph G with n vertices and m≥1 edges, define
 \[
 F_G(q)=\sum_{A\subseteq E(G),\ A\text{ forest}}(-1)^{|A|}q^{n-|A|}
 =(-1)^{n-c}q^cT_G(1-q,1),
 \]
 where c=component count. For every full q-fold cover H and q≥2m,
 \[
 P_{DP}(G,H)\ge F_G(q),
 \]
 and equality holds iff H is cycle-shattering, i.e. no simple cycle has an anti-coloring (choices in its vertex fibers joined across each cycle edge). Consequently, for q≥2m, P_DP(G,q)=F_G(q) iff there exists a cycle-shattering full q-cover. For planar bipartite G, such a cover exists whenever q≥2m, so this gives a linear bound for the full forest-polynomial identity on this class.

For edgeless G all covers give q^n. Full covers suffice for the DP minimum because any partial edge matching can be extended to a perfect matching without increasing number of colorings.

## Proof: broken-circuit grouping by earliest matched cycle

Fix any total order on edges and any total order on simple cycles. For a simple cycle C let B_C be its broken circuit, obtained by deleting its largest edge in the first ordering. A transversal T chooses one color from every vertex fiber. Its conflict graph G_T is the spanning subgraph of G whose edges are those for which the chosen pair in T belongs to the edge matching of H. The usual Whitney broken-circuit expansion of the chromatic polynomial of G_T at 1 gives
 \[
 \mathbf1_{\{E(G_T)=\varnothing\}}=\sum_{A\subseteq E(G_T),\ A\text{ contains no broken circuit of }G_T}(-1)^{|A|}.
 \]
 This identity follows directly by pairing bad edge subsets: choose the smallest edge e (in the fixed edge order) that is the largest edge of a cycle in G_T whose broken circuit is contained in the subset, and toggle e. The broken circuit for e contains only smaller edges and is unchanged; any qualifying status of a still smaller edge also depends only on smaller edges, so the selected e is unchanged and the involution cancels signs. Each surviving set is a forest. Importantly the edge order is restricted from G, so broken circuits of G_T are precisely B_C for cycles C⊂G_T.

Sum over all T and compare with F_G(q): for each forest A the number of transversals with A⊂E(G_T) is q^{n-|A|}, by independent choices at one root per tree component and propagation through perfect matchings. Thus the difference equals the sum over bad pairs (A,T) where A forest, A⊂E(G_T), and at least one C⊂G_T has B_C⊂A, with sign (-1)^{|A|+1}. Assign each such pair to the earliest such cycle C under the fixed cycle order.

Let ℓ=|C|; it is even because G bipartite. Define a_C as number of local anti-colorings of C for which no earlier cycle C' with B_C'⊂B_C is entirely matched. These tests depend only on the chosen colors at vertices of C: the vertices of any simple cycle equal the vertices incident with its broken circuit; if B_C'⊂B_C, all those vertices belong to C. The base forest A=B_C contributes exactly a_C q^{n-ℓ} assigned pairs, each positive because |A|=ℓ−1 odd.

Any extension forest A⊃B_C with |A|=ℓ−1+s assigned to C necessarily restricts to those same a_C choices on C, because earlier broken cycles already contained in B_C would also be present in A. Since A is a forest, the connected subtree B_C already spans C; extension vertices in its component have uniquely forced colors, and each other component has q choices. Thus assigned count for each such A is at most a_C q^{n-ℓ-s}; no additional assumptions on edge-match consistency. At most binom(m,s) extension edge sets exist. Discard all positive contributions and bound all nonbase negative contributions by this envelope (even s positive could harmlessly be overcounted). The total assigned to C is therefore at least
 \[
 a_C q^{n-ℓ}\left[1-\sum_{s=1}^m\binom ms q^{-s}\right]
 =a_C q^{n-ℓ}[2-(1+1/q)^m].
 \]
 For q≥2m this bracket is strictly positive since (1+1/q)^m≤exp(1/2)<2. Summation proves lower bound, with strict inequality whenever any a_C>0.

If H is shattering then no bad pair exists and equality holds (also via ordinary inclusion-exclusion). If H is not shattering, take a local anti-coloring of some cycle and extend arbitrarily to a global transversal T; among all cycles fully matched by T choose earliest C. Its restriction is among a_C, so at least one is positive. This proves the iff. All estimates deterministic; no quantitative random assumption.

## Planar linear threshold

Embed each connected planar component; form its planar dual multigraph with outer face designated root. Choose a dual spanning tree (bridges of primal correspond to dual loops, unused). Assign oriented primal integer weights w such that each bounded face has signed boundary sum +1 and the outer face sum −(f−1), f number of faces. Explicitly send one unit from each bounded-face dual vertex to the outer root along the dual tree; give each primal edge the signed flow across its dual edge, with sign convention chosen so positive divergence at a face equals positive oriented boundary circulation; give all other edges zero. This is well-defined including repeated bridge boundaries that cancel. For any simple primal cycle, orient it as boundary of its interior; summing the face boundary circulations inside telescopes and gives exactly number of enclosed bounded faces, an integer between 1 and f−1≤m. Hence every simple cycle has nonzero circulation mod q when q>m.

Use the full q-cover with color labels in Z_q at each vertex, where oriented edge u→v matches a to a+w(u,v) mod q (reverse gives minus sign). A cycle anti-coloring would require zero circulation mod q. This gives a shattering cover for every q≥2m, and optimality theorem above now gives exact formula. For forests no cycle condition needed. This proof of planar nonzero circulation weights is established in deterministic matching isolation work, e.g. Gurjar et al., arXiv:1411.7614, https://arxiv.org/abs/1411.7614 (face circulation lemma and broader polynomial-weight constructions for K_{3,3}-minor-free or K_5-minor-free bipartite graphs). The new contribution is the linear optimality threshold and consequence for DP formula, not planar circulation itself.

## Why the general existence threshold cannot simply be repaired by abelian shifts

Kane, Lovett, Rao, *The Independence Number of the Birkhoff Polytope Graph, and Applications to Maximally Recoverable Codes*, arXiv:1702.05773, establishes exponential chromatic lower bound for the graph of permutations of n elements adjacent when their difference is a single cycle. For any cycle-shattering abelian translation labeling of K_{n,n} in an additive group of size q, color every perfect matching by the sum of its edge labels (oriented from left to right). Adjacent matchings differ by one alternating simple cycle; equality of sums is zero circulation, forbidden. Thus these q colors properly color the Birkhoff graph and q≥2^{Ω(n)}. This already excludes polynomial-size abelian translation constructions. The following arbitrary-permutation argument goes further and excludes all polynomial thresholds. The argument extends to arbitrary finite abelian regular gain groups, not arbitrary permutation covers.

The threshold equivalence above is substantive: for q≥2m, a full minimizing cover has exactly the forest polynomial iff it shatters, and every nonshattering cover is strictly worse. The arbitrary-permutation lower bound below resolves the general polynomial threshold question negatively. The separate ordinary eventual-polynomial question is addressed by the [RP² counterexample](theorem.md); the bipartite eventual-polynomial theorem is established prior.

Prior-art gate: targeted exact-title and DP cycle-shattering threshold searches December22 found primary 2608.02335 and no matching linear optimality/planar DP formula threshold result. Standard Whitney NBC theorem and planar circulation are credited; no exhaustive novelty claim. Independent internal audits passed.

## General lower bound for arbitrary permutation covers: superpolynomial threshold is necessary

**Theorem (new).** Let H be any cycle-shattering full q-fold cover of K_{d,d} with d≥1. Put N=2dq, the total number of cover vertices. Then
 \[
 d\le e^2(1+\tfrac12\ln N)^2,\qquad
 q\ge \frac{\exp((2/e)\sqrt d-2)}{2d}.
 \]
 More cleanly, for every integer k≥2,
 \[
 q\ge \frac{d^{k-1}}{2k!(k-1)!},
 \quad\text{so }q\ge\tfrac12 4^{\lfloor\sqrt d/2\rfloor-1}\quad(d\ge16).
 \]
 This does not assume translation/gain covers, abelian labels, or a common group law. Consequently the explicit polynomial-threshold question following Theorem 5 of Kaul–Mudrock–Sharma–Ullyot arXiv:2608.02335v1 has a negative answer: for G=K_{d,d}, m=d², the threshold for equality with the forest polynomial grows at least exp(Ω(m^{1/4})) / polynomial. In particular choose q polynomial in m, ≥2m and sufficiently large d; there is no shattering cover, so the proven strict optimality theorem gives P_DP(G,q)>F_G(q). This resolves that threshold question. The separate unrestricted eventual-polynomial question is resolved negatively by the [RP² counterexample](theorem.md), not by this lower bound. Bipartite eventual polynomial itself remains true by their original theorem.

**Proof of the arbitrary-cover bound.** The cover graph H is d-regular and bipartite, with 2d fiber classes of size q. Color its vertices by their base vertex (fiber). Every vertex has exactly one neighbor in each opposite-side fiber, owing to perfect matchings. Thus vertices of the same fiber have no common neighbor, and the fiber colors distinguish bipartite sides. Let A be the real symmetric adjacency matrix, M=A² positive semidefinite. For each fiber class C let P_C be its diagonal orthogonal projector. The local injectivity property is exactly
 P_C M P_C = d P_C;
 diagonal entries are degree d, off-diagonal same-fiber entries are common-neighbor counts zero.

For integer k≥2, the closed 2k-walk count is W=tr(A^{2k})=tr(M^k)≥d^{2k}, because the regular graph has eigenvalue d and every even eigenvalue power is nonnegative. Assume H shatters. Every closed 2k-walk has some repeated fiber color among positions 0,…,2k−1; otherwise those positions are distinct vertices with distinct base vertices and the walk projects to a simple cycle with an anti-coloring, contrary to shattering. For any two positions with odd separation, repeated fiber impossible by bipartite color sides. For separation 2r with 1≤r≤k−1, cyclic symmetry reduces number of closed walks with matching colors at those positions to
 \[
 B_r=\sum_C\sum_{x,y\in C}(A^{2r})_{xy}(A^{2k-2r})_{yx}
 =\sum_C\operatorname{tr}(P_C M^rP_C M^{k-r}P_C).
 \]

We bound each term by a PSD compression inequality. Let U=M^{1/2}P_C/\sqrt d, regarded as an isometry from the subspace ran P_C into the full space (U*U=I on that subspace by P_C M P_C=dP_C). Thus
 P_C M^r P_C=d U^* M^{r-1} U
 on that space, and similarly for k−r. For any PSD matrix M, isometry U, and real nonnegative exponents a,b (with exponent zero meaning identity even on nullspace),
 \[
 \operatorname{tr}[(U^*M^aU)(U^*M^bU)]\le \operatorname{tr}(U^*M^{a+b}U).
 \]
 Indeed Q=UU* is an orthogonal projection. In an orthonormal eigenbasis of M with μ_i≥0 the left side equals Σ_{i,j} μ_i^a μ_j^b |Q_{ij}|². Since μ_i^a,μ_i^b are monotone together, symmetrization uses μ_i^a μ_j^b+μ_j^a μ_i^b≤μ_i^{a+b}+μ_j^{a+b}. The resulting upper bound is Σ_i μ_i^{a+b} Σ_j|Q_{ij}|²=Σ_i μ_i^{a+b}Q_{ii}, exactly the right side.

Take a=r−1,b=k−r−1. Each class contribution ≤d² tr(U* M^{k-2} U)=d tr(P_C M^{k-1}P_C). Sum all fiber classes (the P_C partition identity):
 B_r ≤ d tr M^{k-1}.
 By union bound over exactly two groups of k positions of the same parity, there are 2·binom(k,2)=k(k−1) possible same-color pairs. Thus W≤k(k−1)d tr M^{k-1}. Hölder on nonnegative eigenvalues gives tr M^{k-1}≤N^{1/k}(tr M^k)^{(k−1)/k}, hence W^{1/k}≤k(k−1)d N^{1/k}. Since W^{1/k}≥d², divide by d>0:
 \[
 d\le k(k-1)N^{1/k}.
 \]
 Choose k=max(2,ceil((ln N)/2)). For N≥e², k≤1+(ln N)/2 and N^{1/k}≤e². For smaller N the claimed bound is trivial since d≤N/2<e²/2. Thus d≤e²(1+(ln N)/2)^2, giving the first stated q lower bound. A cleaner recursion uses the pre-Hölder inequality W_k≤k(k−1)d W_{k−1} for W_k=tr M^k, all k≥2. Iterate from W_1=Nd=2d²q to get W_k≤2d^{k+1}q k!(k−1)!. Comparing W_k≥d^{2k} gives q≥d^{k−1}/[2k!(k−1)!]. For d≥16 choose k=floor(√d/2)≥2 and use k!(k−1)!≤k^{2k−2}, so q≥(d/k²)^{k−1}/2≥4^{k−1}/2. QED.

This proof is a vertex-color analogue of rainbow-cycle homomorphism inequalities, with the key exact compression P_C A²P_C=dP_C replacing proper edge-color conditions. Closest general primary literature: Kim–Lee–Liu–Tran arXiv:2211.03291, *Rainbow cycles in properly edge-colored graphs*, obtains O(log² N) average-degree threshold for proper EDGE colorings; their edge-colored theorem cannot directly be substituted here because we need distinct vertex-fiber colors in a locally injective vertex coloring, not merely distinct matching edge colors. No matching DP-cover lower bound was found in targeted searches. The elementary PSD compression is independently auditable. The result supersedes the abelian-only obstruction for the question of polynomial vs exponential-type threshold (the abelian lower bound exp(Ω(d)) is stronger within its narrower class). No claim of sharp asymptotic threshold or external peer review. Cold internal audit of the grouping/planar proof and arbitrary-cover trace proof passed by root and tree worker; exact source checks passed. No external peer review.

Minor-free polynomial corollary: Arora–Gupta–Gurjar–Tewari, arXiv:1411.7614, Lemmas 14–15 (source checked independently by root), construct nonzero-circulation skew-symmetric edge weights of polynomially bounded integer absolute value M on K5-minor-free or K3,3-minor-free bipartite graphs. Every simple cycle's absolute circulation is at most nM and nonzero. Thus any q>nM gives a cycle-shattering translation cover; together with q≥2m the forest-polynomial identity follows at a polynomial threshold in both minor-free classes. For simple planar bipartite graphs of n≥3, m≤2n−4, so q≥4n−8 is a sufficient linear bound (more precisely q≥2m). The negative arbitrary-cover lower bound applies to unrestricted bipartite graphs, not these classes.
