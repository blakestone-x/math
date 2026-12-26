# Sharp asymptotic density of generalized k-cacti: closing the Huang–Zhang logarithmic gap by sparse cycle survival

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [prior-audit.md](prior-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 08d9ddccf5002427920477143d8fa06d43b89372b42bd42685c1500e4d991be9. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). The displayed exact clique cycle factorial formula is for clique order at least three; the two-vertex graph contains no cycles. No change to stated asymptotics.

Private candidate, 26 December 2026. No claim of settled novelty, external acceptance, or exact finite extremal classification.

## Source and result

Licheng Zhang and Yuanqiu Huang, *On the sizes of generalized cactus graphs*, Discrete Applied Mathematics 348 (2024), 184–191, DOI 10.1016/j.dam.2024.01.043, arXiv:2307.08039, https://arxiv.org/abs/2307.08039, Problem 1 asks for a tight size bound on a connected n-vertex graph in which each edge belongs to at most k simple cycles (a k-cactus). They solve the exact finite problem for k≤4 and prove every 2-connected k-cactus on v vertices has at most v+k−1 edges.

Their subsequent Yuanqiu Huang and Licheng Zhang, *On the maximum number of edges of k-cacti*, arXiv:2606.06298v2 (23 July 2026; v1 title *The density of k-cacti via excluding minors*), https://arxiv.org/pdf/2606.06298, Theorem 1.1/Corollary 1.2 and Proposition 4.2, prove the upper order n log k / sqrt(log log k) and lower order n log k / log log k for infinitely many n. The exact remaining question is stated explicitly by the author in the MathOverflow follow-up https://mathoverflow.net/questions/425622/the-upper-bound-of-edges-of-the-generalized-cactus-graphs/463573: whether the lower order is correct for all n-vertex k-cacti. They conjecture that it is. Their v2 introduction also expressly leaves the power of log log k undetermined. We give a positive answer, with a constant on the upper leading coefficient and a forbidden-subgraph strengthening.

All graphs finite, undirected, simple, cycles simple, logarithms natural. Let

D(k)=sup_{G connected, |V(G)|≥2, G a k-cactus} |E(G)|/(|V(G)|−1).

**Theorem 1.** As integer k→∞,

(1/2−o(1)) log k/log log k ≤ D(k) ≤ (2+o(1)) log k/log log k.     (1)

Thus the asymptotic order is exactly log k/log log k, uniformly over graph sizes. In fact for all connected n≥2, with absolute positive constants for sufficiently large k,

max_{G} |E(G)| = Θ((n−1) min{n, log k/log log k}).     (2)

The analogous extreme over disconnected graphs has the same order for n≥2, since disjoint components separately satisfy the upper and connected examples give the lower. The coefficient 2 in (1) is an upper bound, not a claim that 2 is optimal; the lower constant is 1/2. Exact finite optimum, exact leading coefficient and classification of extremizers for general k are not claimed.

**Theorem 2 (forbidden subgraphs).** Fix a finite family H of connected graphs each containing a cycle (empty family allowed), and let n_H(t) be the smallest order of an H-free finite simple graph of average degree at least t, if it exists. For sufficiently large D=|E(G)|/(|V(G)|−1) of any connected H-free k-cactus, one has

n_H(c D) log D ≤ C log k,     (3)

where c,C>0 depend at most on the family and chosen fixed long-cycle constants. In particular, if G has no C_{2r}, fixed integer r≥2, then

|E(G)| ≤ C_r (n−1) (log k/log log k)^{1/r}     (4)

for sufficiently large k. The same holds for girth >2r. For C4-free k-cacti the exponent is sharp: the supremum of density over connected C4-free k-cacti is Θ((log k/log log k)^{1/2}), witnessed by finite projective-plane incidence graphs glued at a vertex. No general lower matching (4) for every r is asserted.

## 1. Prior and independent gates

Live repository searches 2606.06298, 2307.08039, generalized cactus Huang Zhang k-cacti all returned zero, main 7f70efcbfa2e905e6eed864e8ec5ead34ae29756 at freeze. Direct primary source v2 July 2026, older paper, and author's recent MathOverflow page all inspected. Current conventional searches for k-cactus percolation, cycles, sharp density, citation 2606.06298 found only the two source versions and the author's follow-up (still explicitly conjectural), no exact resolution. This is provisional prior screening: no aiXiv archive check claimed, since that endpoint previously denied access. No priority language beyond the exact comparison with verified sources.

The proof uses as black boxes two important established theorems about long cycles in random subgraphs; they are fully credited.

* M. Krivelevich, C. Lee, B. Sudakov, *Long paths and cycles in random subgraphs of graphs with large minimum degree*, Random Structures & Algorithms 46 (2015), 320–345, arXiv:1207.0312, https://arxiv.org/pdf/1207.0312, Theorem 1.3 (printed p3): if finite graph has minimum degree at least integer d→∞, p≥ω(d)/d with ω→∞, then for fixed ε>0, with probability tending to one the independent-edge sample contains a cycle of length at least (1−ε)d. The paper explicitly states the quantification over arbitrary sequences of finite graphs with minimum degrees tending to infinity; n is not tied to d. We use p=(log d)/d. This exact theorem is directly verified, not inferred from their path theorem.
* M. Krivelevich, W. Samotij, *Long paths and cycles in random subgraphs of H-free graphs*, arXiv:1303.1066v2, https://arxiv.org/pdf/1303.1066, Theorem 1.1 (printed p2) and Corollaries 1.2, 1.3 (p3): for fixed ε>0 there is δ>0 so that for every sufficiently large integer d and every finite H-free graph with minimum degree ≥d (H a good family as above), p≥(1+ε)/d gives probability at least 1−exp(−δd) of a cycle of length at least n_H(δd). For H empty this gives a cycle of length ≥δd; for no C_{2r}, the Bondy–Simonovits extremal theorem gives length ≥δ_r d^r. This is also stated in the paragraph following Corollary 1.3. We use p=2/d. No new result about random subgraph long cycles themselves.
* Zhang–Huang 2024 block cyclomatic bound and source complete-graph lower construction 2026 are credited. We give simple explanations below so the geometric reduction is clear. The H-free application uses standard Bondy–Simonovits ex(n,C_{2r})=O_r(n^{1+1/r}) (also cited and explicitly applied in KS Corollary 1.3) and the classical finite projective-plane incidence graphs.

The new connection is that the local cycle-count bound allows one to select a single dense block that has at most O(k) edges, regardless of global n. Sparse percolation then retains a cycle of length comparable to the density (or larger under forbidden subgraphs), whose survival probability is exponentially small in its length times log density, while there are at most O(k²) candidate cycles. This bypasses the earlier complete-minor density gap.

## 2. Dense-block reduction and cycle count

Let G connected, n≥2, m edges, D=m/(n−1). Its blocks B_i (single edges or maximal 2-connected subgraphs) satisfy

Σ_i (v_i−1)=n−1,   Σ_i m_i=m.

This follows from the block-cut tree, or by recursively splitting at cut vertices. All cycles lie in single blocks, so every B_i is itself a k-cactus. The displayed identities imply D is a weighted average of the block ratios D_i=m_i/(v_i−1), with positive weights v_i−1. Choose a block B with D_B≥D.

The only nontrivial case for large k bounds is D≥2, so B is not a single edge. The credited 2-connected cyclomatic bound is

m_B−v_B+1≤k.     (5)

For completeness, one standard proof: fix an edge e in B and start an open ear decomposition from a simple cycle containing e (such a decomposition exists for every finite 2-connected graph, starting with any chosen cycle). Each ear, including a length-one chord, increases the cyclomatic number by one and leaves the partial graph 2-connected. In every 2-connected graph any two edges lie on a common simple cycle: subdivide each of the two edges and use the elementary fact any two vertices lie on a common cycle, applying it to the new subdivision vertices. Therefore each successive ear supplies a new cycle containing e and an edge of that ear; this cycle is distinct from all chosen earlier. The initial cycle plus the ears supplies at least m_B−v_B+1 distinct cycles through e; hence (5). This is precisely the previously known source estimate; the proof above is not claimed original.

Since m_B=D_B(v_B−1), for D_B≥2 we have

m_B−v_B+1=m_B(1−1/D_B)≥m_B/2.

Consequently m_B≤2k. Count cycle-edge incidences: each edge belongs to ≤k cycles, so the total number T(B) of simple cycles satisfies

3 T(B) ≤ Σ_{C simple cycle of B} |E(C)| = Σ_{e∈E(B)} c_B(e) ≤ m_B k ≤ 2k².
 
In particular T(B)≤2k², uniformly in n. Any subgraph H'⊂B has no more cycles, since each is also a simple cycle of B.

Extract a nonempty subgraph F⊂B with minimum degree at least d=floor(m_B/v_B). This follows by deleting vertices of degree <d; if all were deleted then each edge would be counted once in the deletion order, giving m_B < d v_B ≤ m_B, impossible (for d≥1). Because B is simple, D_B≤v_B/2. Hence

m_B/v_B =D_B(1−1/v_B)≥D_B−1/2, so d≥D_B−3/2≥D−3/2.     (6)

Thus d→∞ whenever D→∞. Both F and B are finite simple graphs with all cycles in B; F need not be connected, which is permissible in the cited random subgraph theorem.

## 3. Exact order and coefficient bound

Let F_p retain each edge of F independently with p=(log d)/d; d sufficiently large to make 0<p<1. For every fixed ε∈(0,1), the probability of a retained simple cycle of length at least (1−ε)d is at least 1/2 whenever d is sufficiently large, by KLS Theorem 1.3. This threshold may be taken uniformly over graphs F: otherwise a sequence of increasing d and counterexample F would contradict the arbitrary-sequence theorem. Independence of edge retentions gives for any particular original ℓ-cycle probability p^ℓ. By the union bound over all original simple cycles,

1/2 ≤ P(F_p contains a cycle of length ≥(1−ε)d)
 ≤ T(B)p^{(1−ε)d} ≤ 2 k² (log d/d)^{(1−ε)d}.

Equivalently,

(1−ε)d (log d−log log d) ≤ 2 log k+log 4.     (7)

No cycle independence is assumed; only the single-cycle survival probability and the union bound. This is valid for every k-cactus with unbounded d, and bounded d trivially gives a bounded D by (6).

Now (7) implies d=O(log k/log log k). For a fully explicit inversion: for all large d, log d−log log d≥(1/2)log d, so d log d≤C log k. If d≤sqrt(log k), then d/g(k)→0 uniformly where g(k)=log k/log log k. Otherwise log d≥(1/2)log log k and d≤2C g(k). Once d≤C' g(k), consider any sequence with d/g(k) bounded below by some positive constant. Along it, log d/log log k→1 and log log d/log log k→0. Divide (7) by log k to obtain limsup d/g(k)≤2/(1−ε). Sequences with d/g(k)→0 already satisfy the desired bound. Since ε arbitrary and D≤d+3/2, this proves

limsup_{k→∞} D(k)/g(k)≤2.

To justify the supremum precisely, the first uniform O(g(k)) bound ensures D(k)<∞ for large k; if limsup exceeded 2 there would be connected k-cacti with ratios approximating the supremum along a subsequence and exceeding 2+δ times g(k), and the preceding sequence argument would give a contradiction. Taking ε↓0 is after the limsup, avoiding any uniform convergence in ε claim.

## 4. Credited clique lower, all n and disconnected graphs

For complete K_s every edge lies in Σ_{j=1}^{s−2} (s−2)!/(s−2−j)! = floor(e(s−2)!)−1 simple cycles, as counted in source Huang–Zhang 2026 Lemma 1.5. In particular the simple bound ≤s^s suffices here. Choose s=s(k)=floor((1−η)g(k)) for any fixed η∈(0,1). Then s log s ≤(1−η/2)log k for k sufficiently large, so K_s is a k-cactus. Its density in ratio m/(n−1) is s/2. Thus liminf D(k)/g(k)≥(1−η)/2; send η↓0 to give the lower of (1), as already implicit in source's complete graph construction.

For all n≥2, if n≤s, the complete graph K_n supplies density n/2. If n>s, write n−1=q(s−1)+r with q≥1, 0≤r<s−1. Glue q disjoint copies of K_s at a common vertex, and append a K_{r+1} at the same vertex if r≥1. This graph has n vertices and all its simple cycles stay inside one constituent clique (a cycle cannot revisit the common vertex), so is a k-cactus. It has at least q s(s−1)/2 edges. Since q(s−1)>(n−1)/2 or ≥ at boundary, density at least s/4. Taking η=1/2 fixed gives uniform lower of (2), while (1) and complete-graph bound give upper. Constants absolute for k sufficiently large and all n≥2. A disconnected graph with component sizes n_i≥1 has edges sum of component edge counts; components with n_i=1 give zero. Hence the same upper grows at most C(n−1)min{n,g(k)} (if at least one component) and connected lower examples remain available. For n=1 the edge count is zero. No claim of finite exact maximization.

## 5. H-free strengthening

For a fixed good family H, any subgraph of an H-free graph is H-free, so B and F from §2 inherit the exclusion. If H-free graphs do not exist at arbitrarily high min degree, the density is uniformly bounded and (3) for sufficiently large D is vacuous. Otherwise use KS Theorem 1.1 with ε=1 (or ε=1/2 and p=2/d) to obtain constants δ>0 and probability at least 1−exp(−δd)≥1/2 of a retained cycle of length ≥n_H(δd). As p=2/d, the same cycle count yields

n_H(δd)(log d−log 2)≤2 log k+log 4.     (8)

Since d≥D−3/2 and n_H(t) nondecreasing, for D sufficiently large we may replace δd by δD/2 in the left and log d−log 2≥(1/2)log D. This proves (3).

For exclusion of C_{2r}, KS Corollary 1.3 and its following remark state directly that no C_{2r} suffices for a cycle of length ≥δ_r d^r after percolation at p=2/d. Equivalently apply Bondy–Simonovits: if F is C_{2r}-free on N vertices with average degree≥δd, then δd N/2≤ex(N,C_{2r})≤C_r N^{1+1/r}, so N≥c_r d^r. Hence (8) implies d^r log d≤C'_r log k. For large k, split at d=(log k)^{1/(2r)}: below it d=O(g(k)^{1/r}), above it log d≥(1/(2r))log log k and get same bound. Then (6) yields (4), including bounded D by adjusting constants. The girth condition is stronger than excluding C_{2r}. This is an upper bound for every such graph, not a claim of the optimal exponent in arbitrary H-free families for which Turán or cage behavior is unresolved.

## 6. Sharp C4-free example

Let q be any prime power, and use the bipartite point-line incidence graph of the finite projective plane PG(2,q). Explicit construction: points are 1-dimensional subspaces of F_q³, lines 2-dimensional subspaces, edges when point contained in line. There are q²+q+1 points and the same number of lines. Each point lies on q+1 lines (the 1-dimensional subspaces of the 2-dimensional quotient); each line contains q+1 points. Two distinct points determine their unique spanning 2-dimensional subspace, so there cannot be a C4. Connectivity follows from every two points sharing a line and each line containing a point. Thus N=2(q²+q+1), M=(q+1)(q²+q+1), M/(N−1)≥(q+1)/2.

The number of simple cycles containing a fixed edge in ANY N-vertex graph is bounded by the complete-graph count and hence by N^N. Set g(k)=log k/log log k and choose q the largest power of 2 not exceeding sqrt(g(k))/4. For k sufficiently large, q≥sqrt(g(k))/8 and N≤g(k)/4, since N=2(q²+q+1) and lower terms are o(g(k)). Therefore N log N≤(1/4) g(k) log g(k)<log k for sufficiently large k. Hence the incidence graph is a k-cactus as well as C4-free. Its density is at least c sqrt(g(k)). Together with (4) for r=2 this proves sharp order for the supremum over connected C4-free k-cacti. As with cliques, coalescing any number of copies at one vertex creates no new simple cycle crossing different copies, so examples of arbitrarily large order exist while preserving density. This does not rely on a conjectural projective-plane construction: fields of order 2^j exist for every integer j≥1.

## 7. Scope and release

This gives the positive answer to the authors' explicit latest asymptotic-order conjecture, closing their √(log log k) gap, by using old random-subgraph cycle theorems on a block of bounded edge count. All known prior ingredients are credited. No exact finite f(n,k) formula, exact leading coefficient, new KLS/KS theorem, or unrestricted H-free matching lower claim. Independent source and mathematical audits required; priority provisional.
