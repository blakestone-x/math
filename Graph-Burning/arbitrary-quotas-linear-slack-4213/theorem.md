# A linear subset-slack guarantee for arbitrary fixed quotas

Let \(A=[1,n]\setminus H\) with \(h=|H|\), \(m=|A|\), and \(c\ge2\) labeled bins with integral quotas \(q_i\) and index sums \(s_i\). Assume the quotas sum to \(m\) and the sums to \(\sum A\). For \(S\) a subset of bins, write \(q_S,s_S\) for the aggregates. Let \(L(q)\) be the sum of the \(q\) least elements of \(A\), and let \(\delta(S)=s_S-L(q_S)\). Set
\[
 \ell=2048c^3,\quad R=2\ell(c-1),\quad n\ge1024c^2(h+4\ell c+4).
\]
If every nonempty proper \(S\) satisfies \(\delta(S)\ge Rn\), there is an exact integral partition attaining all \(q_i,s_i\). There is no requirement of a dominant quota, linearly sized quotas, near-central means, or laminar near-tight sets. Upper slack is accounted for by taking complements. The same result applies to shifted odd capacities \(2t+2x-1\), for any nonnegative integer \(t\), using the affine mass formula \((2t-1)q_i+2s_i\).

## Find a safe reserve for all near cuts, including crossing cuts

Let \(a\) be a maximum-quota bin, so \(q_a\ge n/(2c)\). Since consecutive values in \(A\) increase by at least one, for any subsets \(S,T\),
\[
 \delta(S)+\delta(T)-\delta(S\cup T)-\delta(S\cap T)
 \ge q_{S\setminus T}q_{T\setminus S}.
\]
Indeed the count gaps are the increments \(q_{S\setminus T}\) and \(q_{T\setminus S}\) above \(q_{S\cap T}\), and adding the second increment to the base raises each of the first increment's order statistics by at least that much. Call a cut near when \(\delta(S)\le n^2/(32c^2)\), including the empty and full sets. For a near \(S\) excluding \(a\) and a near \(T\) including \(a\), both intersection and union have nonnegative slack. Thus \(q_{S\setminus T}\le n/(8c)\) and
\[
 q_T-q_S\ge q_a-q_{S\setminus T}\ge 3n/(8c).
\]
This separates the **counts** of the two types of near cuts, not the sets under inclusion.

Write \(K=\max q_S\) over near cuts excluding the anchor and \(J=\min q_T\) over those including it. Place a consecutive window of width \(W=\lfloor n/(64c^2)\rfloor\) starting at the \((K+1)\)-st live integer. Its last index is at most the \(J\)-th live integer by the rank gap and the unit lower bound on spacings. Preassign the window to the anchor except for \(2\ell\) central guards per nonanchor, using positions within \(W/8\) of the midpoint. Nonanchor quotas are at least \(R\) by \(\delta(\{i\})\le s_i\le q_i n\); the upper bound uses the nonnegative slack of the complementary set. The anchor quota exceeds the entire window. Availability follows from the size guard.

For a near cut without the anchor, the original low prefix misses the window. Remove from that prefix as many positions as the guards assigned to the cut; together with its guards this gives an exact-count trial at cost at most \(Rn\) above the old low sum. For a near cut with the anchor, its prefix includes the entire window. Keep the exterior prefix, keep the window elements assigned to the cut, and fill the missing count with at most \(R\) exterior integers outside the prefix. Enough exist since the residual quotas outside the cut are nonnegative. The resulting total is again at most the original low sum plus \(Rn\). For a non-near cut of count \(q\), start from its old prefix, remove any window entries and restore its residual count; together with the preassigned entries this costs at most \(Wn\) above the old low sum. More precisely, if the window removes \(k\) prefix items and the cut receives \(r\) preassigned items, at most \(r+\max(k-r,0)\le W\) new items are included. Since \(Wn<n^2/(32c^2)\), every cut still satisfies its fractional lower guard after reservation; complement subtraction gives the upper ones.

## Repair and algorithms

The fractional quota inequalities suffice by the sorted consecutive-chunk maximization and separation argument of [Hoory–Kotlar](https://arxiv.org/abs/2605.06071) and [4205](../bounded-ratio-exact-4205/theorem.md). A basic feasible assignment has at most \(2c-2\) split items. Integral flow on their support preserves counts and leaves at most \(2cn\) signed sum error in any bin. Break each error into \(\ell\) pieces of magnitude at most \(\lfloor W/4\rfloor\) (the size guard ensures \(\ell\lfloor W/4\rfloor\ge2cn\)). For each original guard pair, replace it with an unspent pair from the anchor window having the sum adjusted by one such piece. At least \(W/4-2\) disjoint candidate pairs of that sum exist before excluding holes, original guards and spent positions; at most \(h+4\ell c\) positions are excluded, strictly fewer by the size guard. Hence all corrections are achievable as in 4205, with exact anchor sum by conservation.

For explicit inputs, the window can be found without enumerating all subsets: in each of the anchor-in/anchor-out cases use the quota-sum DP up to \(m\) to compute the smallest \(s_S\) at each \(q_S\), and compare it to \(L(q_S)\). Flow, fractional LP and repairs are polynomial in the explicit pool. In the guarded fixed-quota bit model of [4210](../dominant-quota-linear-slack-4210/theorem.md), branch on each extreme's rank relative to each hole and use fixed-dimensional ILP; here no dominant-quota inequality is needed. Failure of the guards is not a decision of general infeasibility.

For a crossing example take five bins with three equal constant quotas \(8R\) and two equal nearly half-size quotas, no holes. Give each small bin mean \(n/4\) and split the remaining total as evenly as possible. For sufficiently large suitable \(n\), the cuts \(\{1,2\},\{2,3\}\) are both near and cross. The small-only lower slack is \(\Theta(n)\), the upper likewise, and the cuts containing exactly one large bin have \(\Theta(n^2)\) slack. None needs to be dominant. Conversely linear-order slack cannot in general be replaced by \(o(n)\) when singleton quotas are allowed: give two singleton bins the same middle integer and two roughly half-size bins half of the remaining total each. Every proper subset then has slack at least \(n/2-O(1)\) for large \(n\), but the singleton constraints are incompatible. This does not settle the best guard for growing minimum quota.

**Independent internal audit.** Reconstructed the four-set inequality, safe rank window for arbitrary crossing cuts, and the fractional and pair repair witnesses. Companion exact replay: 30 large instances, 900 crossing near-cut witnesses, 8,196 guard and reserve tests, and 354,416 depth inequalities. The previous \(O_c(n\log n)\) certificate [4192](../interior-unequal-partitions-4192/theorem.md) and dominant-count linear result 4210 are the comparisons; no claim of unrestricted exact allocation or external peer review.
