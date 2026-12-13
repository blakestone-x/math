# A vanishing upward boundary need not control deletions

## Statement

For a permutation on $m$ positions, choose the lexicographically earliest increasing **position tuple** realizing each distinct standardized subsequence pattern, including empty. Write $\mathcal R$ for these canonical masks, $d=2^{-m}|\mathcal R|$, and $E_\uparrow,E_\downarrow$ for the numbers of one-bit additions and deletions, respectively, from $\mathcal R$ to its complement. At each gap $g=0,\ldots,m$ let $A_g$ count pattern types whose occurrence masks give at least two different counts of selected positions among the first $g$ positions. Put $S=\sum_g A_g$.

[Batch 2338](https://github.com/blakestone-x/math/tree/258f4f6750031a3254eaee6f0367dd7f5a565014/OEIS/A371823-canonical-upward-boundary-2338) shows $E_\uparrow\le S$. There is **no fixed constant** $C$ with $E_\downarrow\le CS$ for every permutation. In fact there are permutations of linear Manhattan breadth $L\to\infty$ for which
$$
 d\to1,\qquad
 2^{-m} E_\uparrow\sim 2^{-m} S\sim 1/L,\qquad
 2^{-m} E_\downarrow\to1.
$$
Thus even $S=o(2^m)$ with breadth tending to infinity and score density tending to one does not force an $o(2^m)$ reverse boundary. Equivalently in this example the mean length of a uniform distinct pattern exceeds $m/2$ by a quantity tending to $1/2$, by the edge identity in 2338.

These are arbitrary hosts, **not** a greedy trajectory. No claim is made against the [A371823 conjecture](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq), a possible stronger bound using the greedy history, or the possibility that greedy scores tend to density one.

## 1. Host with separated high slots

Fix integers $L\ge2$, $K\ge1$, put $H=KL$, take any integer $t\ge16H$ and put $n=4t^2$. Use the grid of [Albert, Coleman, Flynn and Leader, §2](https://arxiv.org/abs/math/0609771) with the low-block encoder of [batch 1359, §§2–3](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-breadth-three-global-obstruction-1359/theorem.md). Namely $U$ reads columns $c=0,\dots,2t-1$ in order, with rows $r=1,\dots,2t$ in order within each column, and value $2tr-c$. Form the low permutation $A$ by concatenating four copies of $U$ shifted by $n,3n,0,2n$, respectively.

The $H$ new high labels are $4n+1,\ldots,4n+H$ in $K$ successive groups of $L$ consecutive values each. In increasing group order, allocate $L-1$ gaps per group, using successively the gaps immediately after the first $K(L-1)$ columns of the **first** copy of $U$. In its first gap put the group's least label $x$ then its greatest $y$ adjacent, and place its $L-2$ remaining labels in increasing order one per subsequent allocated gap. Let $p$ be this word of length $m=4n+H$.

Its breadth, the minimum over distinct entries of position distance plus absolute value difference, is exactly $L$. The adjacent pair in each group gives equality. Different high gaps are separated by at least $2t$ low positions. High points are far in value from the first low block (its maximum is $2n$), and far in position from all later low blocks since $2tH\le n/32$. Within one copy, positions before insertion are $2tc+r$. In the same column, distinct rows differ in value by at least $2t$; in the same row, distinct columns differ in position by at least $2t$. With both coordinates different, consecutive columns give value difference at least $2t-1$, and columns at distance at least two give position difference at least $2t+1$. Adjacent low blocks have value separation at least $n+1$ and nonadjacent blocks are at least as far in position. Inserting highs does not contract old distances.

## 2. Recovering good masks

A low mask is good if, in each grid, every row and column of each of its four $t$-by-$t$ quadrants is met, and each of the first two grids has at least $n/4$ selected entries. Write $\delta$ for the fraction of bad low masks, also the fraction of bad full masks since high bits are free. By a union bound and the fair-bit lower tail,
$$
 \delta \le 32t\,2^{-t}+2e^{-n/8}.
$$

For any good full mask the selected highs are exactly those among the first $n/8$ selected entries whose ranks are among the largest $H$. Indeed, all highs lie within the first $2tH+H<n/8$ host positions. The first $n/8$ selected entries contain no lows from a later block, and every first-block low is below all the at least $n/4>H$ selected second-block lows.

Remove these tagged entries and standardize. For completeness, the remaining pattern recovers the precise low mask:

* Its four selected blocks are the maximal proper intervals (an interval is contiguous in both positions and value ranks). Any interval meeting two or three consecutive blocks would skip a nonempty block whose values lie between two it meets, by block order $2413$. One meeting all four contains both middle blocks, hence both extreme ranks and therefore all entries.
* In each grid the column boundaries in the selected pattern are exactly its descents, since each selected column meets both row halves. Reading the selected positions in increasing value order, row boundaries are exactly ascents: within each row columns run backwards, and each row meets both column halves. This recovers column and row of every selected entry.

Each designated high gap is therefore recognized by the number of preceding selected lows: every intervening column has a selected point. The selected intermediate labels of each group are recovered individually. In the first gap of a group, zero or two selections are unambiguous. A single selection is distinguished by comparison with any selected intermediate of that group; if none is present, the two singleton choices $x$-only and $y$-only have the same pattern in every exterior context. No comparison with another group distinguishes them because the groups occupy disjoint value intervals. All these swaps act independently. The choice $x$-only is earlier in positions. Swapping one singleton changes the prefix count **only** at the gap between $x$ and $y$, not at any distant gap.

## 3. Counting and controlling the errors

On all masks define the ideal family $\mathcal I$ by forbidding the $y$-only string in each high group. Restricted to good masks, this is exactly the lexicographic family if only good realizations are allowed. Put
$$
 u=2^{-L},\qquad s=Ku(1-u)^{K-1}.
$$
The ideal normalized size is $(1-u)^K$. Its upward and downward boundaries divided by $2^m$ are respectively $s$ and $(L-1)s$. Indeed one can enter a forbidden string from the empty group by one addition, or from one of $L-1$ two-element strings by one deletion; every other group must be allowed. For the good-only types, the **sum of gap ambiguities**, divided by $2^m$, is exactly $(1-\delta)s$: each group has $2^L-1$ types in the recovered slots, precisely one with an ambiguous gap. A type with several ambiguous groups contributes once for each corresponding distinct gap.

On restoring the bad masks, the sum of ambiguities can increase by at most $m$ per restored mask, since only its type is affected and the endpoints $0,m$ are never ambiguous. The true and ideal representative families differ on at most $2\delta 2^m$ masks: at most all bad masks, plus at most one formerly chosen good mask displaced per bad mask. Changing membership of one cube vertex can affect at most $m$ edges of either directed boundary, since all affected edges are incident to it. Hence
$$
\begin{aligned}
 |d-(1-u)^K|&\le 2\delta,\\
 (1-\delta)s\le 2^{-m}S&\le (1-\delta)s+m\delta,\\
 |2^{-m}E_\uparrow-s|&\le 2m\delta,\qquad
 |2^{-m}E_\downarrow-(L-1)s|\le 2m\delta.
\end{aligned}
$$
Take $K=\lfloor 2^L/L\rfloor$ and $t=16KL$. Then $Ku\sim1/L$, so $(1-u)^K\to1$ and $s\sim1/L$. Here $m=16t^2+H$ and $L\le H\le t$, so $Lm\delta\to0$ by the displayed exponential bound. This proves all assertions.

## Reproduction and scope

Run `python3 -I -B verify.py` with assertions enabled; compare `replay.txt`. The finite checks exhaust small separated-slot models, the $t=2$ single-grid decoder and perturbations of small cube families. They supplement the analytic construction; there is no full enumeration of the growing hosts and no novelty or external-review claim.
