# An aperture bound from eight, nine, or ten connected diameter edges

Under the 17-point forest assumptions in [batch 779](seven-edge-window-packing-779.md), let a connected diameter support have $m$ edges, $7\le m\le10$. As before, $d$ is the largest nonunit distance after normalization, $k$ counts nontrivial diameter components, $Q=2\arccos((1+d)/2)$, and $H=2\arccos d$. Then
$$
          A Q+(k+B)H<\pi
$$
with the following universal charges. The decimal cutoffs are illustrative; the inequality is exact.

| Edges $m$ | $(A,B)$ | Approximate cutoff for $d$ at $k=1$ |
|---:|---:|---:|
| 7 | (2,0) | 0.793580 |
| 8 | (1,1) | 0.835731 |
| 9 | (0,2) | 0.866025 |
| 10 | (2,1) | 0.895640 |

In particular, if all ten diameter edges belong to a single tree, $2Q+2H<\pi$. The statement itself also allows a selected connected subset of a larger component, just as in batch 779. It does not exclude the full 17-point residual.

## Finite combinatorial proof

The selected edges form a staircase by the same bank monotonicity and connectivity argument at any size $m$. There are $m-1$ positive gaps, labeled $L$ or $R$, with no run of length 3 by the degree bound. A disjoint packing carrying $(a,b)$ two-gap switch windows and two-or-more-switch windows, respectively, contributes at least $aQ+bH$ to the span. The circular seam charge is $kH$. Batch 779 proves $2/3<Q/H<1$.

Enumerate words of length $m-1$. For a fixed word, a forward dynamic program records for every prefix end and every attainable pair $(a,b)$ the minimum number of gaps used by a disjoint packing. Its state $(0,0)$ at the empty prefix has cost 0. From a prefix end, either skip the next gap, or consume an eligible interval beginning there, incrementing the appropriate charge and adding the interval length. Keeping the least cost is sound, since further intervals begin at the new prefix end independent of earlier gaps. Every interval packing is represented by its gaps skipped and intervals taken in order.

An exact target pair $(A,B)$ with cost below $m-1$ gives strictness from an unused positive gap. A distinct pair $(a,b)$ also suffices if $\Delta a=a-A,\Delta b=b-B$ satisfy $2\Delta a+3\Delta b\ge0$ and $\Delta a+\Delta b\ge0$. The affine function $\Delta a(Q/H)+\Delta b$ is then strictly positive in $(2/3,1)$, since it is nonnegative at both endpoints and not identically zero. This supplies strictness even for a packing that uses every gap. The [standalone replay](verify-large-component-window-packing-780.cjs) verifies one of these alternatives for each word, with counts in the [output](large-component-window-packing-780.out). No configurations or real-angle feasibility are enumerated in this step. In the two least-charged length-eight words, the target pair $(0,2)$ itself is attainable using six of the eight gaps.
