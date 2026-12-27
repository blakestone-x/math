# Frozen colourings: deterministic two-order insertion and an improved asymptotic exponent coefficient

Private companion, December 27 2026. Independent mathematical review required. Same BBP research program; not a separate named solve. This is a stronger lower bound on log(P/F) than the all-graph finite constant, not an exact optimal leading coefficient.

## Source, prior, and dependency

Bonamy–Bousquet–Perarnau, *Frozen (Δ+1)-colourings of bounded degree graphs*, CPC30 (2021), 330–343, preprint arXiv:1811.12650v1 https://arxiv.org/pdf/1811.12650, p3 following Proposition3 explicitly identifies the remaining factor log Δ gap. Source Proposition4 (journal Proposition3.3) produces lower frozen probability exp(−3n log Δ/Δ) at arbitrarily large n for each Δ≥3, by Proposition10's F lower and P upper; its printed proof first ratio sign is typographical, statement correct. The base manuscript *Sharp rarity of frozen (Δ+1)-colourings: the missing log Δ in the exponent* separately supplies exact all-graph finite bound log(P/F)≥n log k/(64k), k=Δ+1, by bichromatic swap orbits and true-twin contiguous class ordering, and credits the earlier Graph-Theory-LLM-Proofs https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/verification/1811.12650__00.md single swap and polynomial all-degree bound for Corollary2 remark. Both base methods are credited and not claimed new here. The new step is deterministic positioning of large twin classes relative to the small-class order, doubling by reversal, yielding asymptotic coefficient 1/2. Exact source/title/exponent/twin searches and live repository query Bonamy Bousquet Perarnau frozen colouring exponent twin returned no exact overlapping theorem at freeze; direct catalog source as base, no first-priority or accepted claim.

## 1. Statements

Let G finite connected simple noncomplete, maximum degree Δ≥2, k=Δ+1. Let P,F denote proper and frozen k-coloring counts. If F=0 the statement trivial (infinite log ratio). Assume F>0, so every closed neighborhood is rainbow of size k, G is Δ-regular, and k divides n.

Let M be number of graph edges joining vertices with different closed neighborhoods. Partition vertices into true-twin classes C (equal closed neighborhoods). Set m_C=|C| and r_C=k−m_C. Every class is a clique; adjacency between distinct classes is either complete or empty; N[v] is a union of full classes. Because G connected noncomplete, no class size k. The base exact orbit argument gives
\[
 \log(P/F)\ge\frac{\log2}{2k}M,\qquad
 \sum_C m_Cr_C=2M.
\tag{1}
\]
Here log denotes natural logarithm. Write H_j=Σ_{i=1}^j1/i. We improve the base greedy ordering bound to the exact structural estimate
\[
 \boxed{\ \log(P/F)\ \ge\ \frac12\sum_{C:m_C>k/2}(H_k-H_{r_C})\ } .
\tag{2}
\]
An empty sum is zero. Together with (1) this implies
\[
 \boxed{\ \log(P/F)\ge\left(\frac12-o(1)\right)\frac{n\log k}{k}
           \quad\text{as }k\to\infty,\text{ uniformly in all such graphs and }n. \ }
\tag{3}
\]
The older exact finite all-k bound remains unchanged. Coefficient 1/2 is a universal asymptotic lower bound on rarity exponent, not a claim of optimality.

## 2. Precise greedy product and class gains

For each class C choose one vertex v∈C and let A_C=N[v]\C, size r_C. It cannot be a clique: C∪A_C would be a k-clique, all its vertices have saturated degree k−1 and thus no edges outside; by connectivity G would be complete. Pick a,b∈A_C nonadjacent, and define B_C=N[a]\C. Since a adjacent to every vertex in C, both A_C and B_C are unions of classes disjoint from C and both have size r_C. They are unequal because b∈A_C \ B_C. The witnesses depend only on graph, not on coloring.

In any total order of vertices, denote d^-(v) number of earlier graph neighbors. At every proper prefix there are at least k−d^-(v) available colors and every proper prefix extends by greed. Thus P≥∏_v(k−d^-(v)). For frozen-compatible prefixes, if a witness a adjacent to v is chosen, let e^-(v) count earlier vertices of N[a]. These all have distinct colors, distinct also from v's future color, because N[a] is rainbow in any frozen completion. Hence every frozen-compatible prefix has at most k−max(d^-(v),e^-(v)) next colors. Without a witness take e^-=d^-; all factors strictly positive since both counted neighborhoods include v and have size k. Multiplication bounds F by the corresponding product. Thus each selected vertex contributes nonnegative log gain, and others can be ignored. This is a deterministic count, not a sampling distribution.

Suppose a class C is ordered contiguously. Let U=# earlier vertices from A_C, V=# earlier vertices from B_C, D=(V−U)_+. At internal position j=0,…,m_C−1, d^-(v)=j+U and e^-(v)=j+V. Since both A_C and B_C are complete unions of classes, U,V constant through the block. The class contributes at least
\[
 \sum_{j=0}^{m_C-1}\log\frac{k-j-U}{k-j-U-D}
 \ \ge\ D\sum_{j=0}^{m_C-1}\frac1{k-j-U}
 \ \ge\ D(H_k-H_{r_C}).
\tag{4}
\]
Use −log(1−x)≥x, x=D/(k−j−U)<1 by positivity. This is the exact base greedy bound.

## 3. Large-class cuts can all be optimized simultaneously

Call C large if m_C>k/2, small otherwise. For a large class, r_C<k/2, so A_C and B_C contain no large class, since they are unions of full classes with total size r_C. Crucially, placement of any large class does not affect U,V or D for any other large class.

Choose ANY deterministic order of all the small classes. For each large C attach signed weight w_{C,J} to each small class J: +m_J if J⊂B_C\A_C, −m_J if J⊂A_C\B_C, zero otherwise. Their sum is zero since |A_C|=|B_C|, and at least one is nonzero since these sets are unequal. Let S_C(i) be partial sums through the first i small classes, including initial and final zero. If C is inserted just after the first i small classes, V−U=S_C(i). Thus place C at a cut maximizing S_C, and obtain D_C=max_i S_C(i)≥0. All large classes may be inserted at their respective optimizing cuts *simultaneously*, even if many share a cut (choose arbitrary order within that cut), precisely because other large placements cannot affect any A_C or B_C. Each entire class is then ordered contiguously. By (4),
\[
 \log(P/F)\ge \sum_{\rm large\ C}(H_k-H_{r_C})\max_i S_C(i).
\tag{5}
\]
Now choose the reverse small-class order, again optimizing every large-class cut. Since the full signed sum equals zero, reversed partial sums are negatives of the original partial sums in reverse index, so the analogous gain is (H_k−H_r)(−min_i S_C(i)). Equation (5) holds for both total orders; therefore it holds with the average of their two right-hand sides, since the left-hand side is independent of order.

The partial sums are integers and at least one weight nonzero, so max_i S_C(i)−min_i S_C(i)≥1 (indeed at least max_J |w_{C,J}|). The average bound immediately proves (2), without any random choice. An exact stronger structural form keeps the factor max−min rather than replacing it by one. There is no assumption of independence between different large classes; interference was excluded by size.

## 4. Uniform asymptotic coefficient

If M≥ n log k/log2, (1) yields log(P/F)≥ (1/2)n log k/k, already (3). Otherwise
\[
 \sum_C m_Cr_C=2M<2n\log k/\log2.
\]
Take r_0=(\log k)^2. For all sufficiently large k, r_0<k/2. Weighted Markov implies total vertices in classes with r_C>r_0 is at most 2 n/(\log2\log k). Thus at least (1−2/(\log2\log k))n vertices lie in classes r_C≤r_0, which are large. Since each class has ≤k vertices, number of these large classes is ≥(1−2/(\log2\log k))n/k. For each,
\[
 H_k-H_{r_C}\ge\log\frac{k+1}{r_C+1}
 \ge \log\frac{k+1}{(\log k)^2+1}.
\]
Applying (2), for all sufficiently large k in this regime gives exact bound
\[
 \log(P/F)\ge
 \frac{n}{2k}\left(1-\frac{2}{\log2\log k}\right)
 \log\frac{k+1}{(\log k)^2+1}.
\]
This is (1/2−O(loglog k/log k)) n log k/k, with universal error independent of n and graph. The two regimes combine to prove (3).

For completeness, a simpler improvement to the base all-class random priority argument is also immediate (not used for (3)): conditional on C priority t, choose one positive-weight difference class J of weight w≥1. Independent Bernoulli(t) previous indicators and zero total signed weights give E[V−U | B_J,t]=w(B_J−t); Jensen on positive part gives E[(V−U)_+|t]≥w t(1−t)≥t(1−t). Integrating gives 1/6 instead of 1/16. This supplies another exact structural improvement but we keep the base finite numerical statement unchanged.

## 5. Boundaries

Source lower examples yield upper possible leading exponent coefficient at most 3 in the worst-case graph family; this companion does not establish the sharp coefficient. It only gives explicit universal liminf coefficient 1/2 and exact structural bound (2), over connected noncomplete G with frozen colorings. Δ≥3 source rarity and Δ=2 counting extension properly distinguished. No mixing-time or exact extremizer claim. No external submission or settled priority.