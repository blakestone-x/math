# Two rare distances from six long lengths

**Theorem.** Every set of $n\ge10^{182}$ distinct points in the Euclidean plane determines at least two positive distances each realized by at most $n$ unordered pairs.

This improves the sufficient cutoff $10^{933}$ in [batch 1596](../effective-normalized-frames-and-ring-energy-1596/theorem.md), using [variable-length anchors](variable.md), [rigid triples and farthest-order incidence counting](triples.md) and the resulting [outer-layer theorem](layers.md). It does not prove the conjecture at all smaller sizes. This is a classical proof, not a new Lean verification. No claim of priority is made.

**Proof.** Suppose there is at most one such distance. The diameter is rare by Hopf–Pannwitz, so all other distances are rich (more than $n$ unordered pairs). As in [batch 1215, §1](../effective-opposite-bins-1215/theorem.md) let $B_i$ be the first $i$ extreme-vertex peeling layers. Use $J=6$, $I=2$, $h=1/6000$. The top $J$ distances exist because $t$ distinct distances permit at most $2t^2+2$ sites by two circle centers. Each of the top lengths is at least half the diameter: otherwise the circles of these radii about the two diameter endpoints would cover $A$ by the triangle inequality, violating the [circle estimate in batch 1596, §2](../effective-normalized-frames-and-ring-energy-1596/theorem.md) at $Q=12$.

By [Mehta's layer lemma](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Layers.lean#L142-L144), the second-largest distance retains all its pairs in $B_2$, and is still second-largest there. [Vesztergombi's theorem](https://doi.org/10.1016/0012-365X(87)90027-6) bounds this multiplicity by $3|B_2|/2$. Thus $|B_2|>2n/3$.

Let $T$ be the set of endpoints of minimum-distance pairs. Minimum-distance degrees are at most six by angular separation, so $|T|>n/3$. Each of the first six layers is covered by six chains of angle width $\pi/3$, by grouping by supporting normals as in [the layer theorem, §2](layers.md). The marked subsequence on each chain has common anchor length equal to the minimum distance, and a subchain of length at most that distance contains at most two points. The [common-length anchor bound in batch 1596, §4](../effective-normalized-frames-and-ring-energy-1596/theorem.md) at $b=1$, $q=216000$ gives
$$
|T\cap B_J|<36 n/216000=hn,\qquad
|B_J|<(2/3+h)n,\qquad |B_J\setminus B_2|<hn .
$$

Let $F$ be the graph of the top six lengths. Five are rich, so $e(F)>5n$. Discard one longest incident edge per nonisolated vertex, at most $n$ edges overall. The remaining protected graph has more than $4n$ edges. By [the layer theorem (L')](layers.md), discarding all boundary vertices of the first six layers costs at most $576J^4$ further edges, and the remaining maximum degree is at most $\Delta=2J^2=72$. All endpoints lie in $B_J$. Deleting the remaining sites outside $B_2$ therefore leaves more than
$$
(4-72h)n-576J^4
$$
edges in $B_2$.

Apply (L') with $q=7200$, $R=2^{11}6^9$ and $W=(J-1)\Delta+2(2J-1)=382$. The upper bound for these edges is
$$
5|B_2|+12Wn/7200 < \big(5(2/3+h)+12W/7200\big)n.
$$
The difference of the lower and upper linear coefficients is $103/6000$, and $576J^4<(103/6000)n$. This is impossible.

The required size bounds $128$, $2^{96}12^6$, $2^{168}216000^{18}$, and $2^{168}7200^{18}(2^{11}6^9)^6$ are each below $10^{182}$. **Run python3 verify.py** for exact numerical checks, including the even median in the degree bound. The checker does not verify the geometry, the imported results or the formalization.
